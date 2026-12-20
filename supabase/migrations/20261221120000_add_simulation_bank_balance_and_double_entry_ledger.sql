ALTER TABLE public.simulations
  ADD COLUMN IF NOT EXISTS bank_balance numeric NOT NULL DEFAULT 0
  CHECK (bank_balance >= 0);

UPDATE public.simulation_transactions SET payment_method='cash' WHERE payment_method IS NULL;
ALTER TABLE public.simulation_transactions
  ALTER COLUMN payment_method SET DEFAULT 'cash',
  ALTER COLUMN payment_method SET NOT NULL,
  ADD COLUMN IF NOT EXISTS cost_amount numeric NOT NULL DEFAULT 0 CHECK (cost_amount >= 0);
ALTER TABLE public.simulation_transactions
  DROP CONSTRAINT IF EXISTS simulation_transactions_payment_method_check;
ALTER TABLE public.simulation_transactions
  ADD CONSTRAINT simulation_transactions_payment_method_check
  CHECK (payment_method IN ('cash','bank'));

CREATE TABLE IF NOT EXISTS public.simulation_ledger_journals (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  simulation_id uuid NOT NULL REFERENCES public.simulations(id) ON DELETE CASCADE,
  transaction_id uuid NOT NULL UNIQUE REFERENCES public.simulation_transactions(id) ON DELETE CASCADE,
  source_type text NOT NULL CHECK (source_type IN ('purchase','sale','expense')),
  journal_number text NOT NULL UNIQUE,
  description text NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS public.simulation_ledger_entries (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  journal_id uuid NOT NULL REFERENCES public.simulation_ledger_journals(id) ON DELETE CASCADE,
  line_number integer NOT NULL CHECK (line_number > 0),
  account_code text NOT NULL,
  account_name text NOT NULL,
  debit numeric NOT NULL DEFAULT 0 CHECK (debit >= 0),
  credit numeric NOT NULL DEFAULT 0 CHECK (credit >= 0),
  memo text,
  created_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE(journal_id,line_number),
  CHECK ((debit > 0 AND credit = 0) OR (credit > 0 AND debit = 0))
);

CREATE INDEX IF NOT EXISTS idx_simulation_ledger_journals_simulation_created
  ON public.simulation_ledger_journals(simulation_id,created_at DESC);
CREATE INDEX IF NOT EXISTS idx_simulation_ledger_entries_journal
  ON public.simulation_ledger_entries(journal_id,line_number);

ALTER TABLE public.simulation_ledger_journals ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.simulation_ledger_entries ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS simulation_ledger_journals_owner_read ON public.simulation_ledger_journals;
CREATE POLICY simulation_ledger_journals_owner_read
  ON public.simulation_ledger_journals FOR SELECT TO authenticated
  USING (EXISTS (
    SELECT 1 FROM public.simulations s
    WHERE s.id=simulation_ledger_journals.simulation_id AND s.owner_id=auth.uid()
  ));

DROP POLICY IF EXISTS simulation_ledger_entries_owner_read ON public.simulation_ledger_entries;
CREATE POLICY simulation_ledger_entries_owner_read
  ON public.simulation_ledger_entries FOR SELECT TO authenticated
  USING (EXISTS (
    SELECT 1 FROM public.simulation_ledger_journals j
    JOIN public.simulations s ON s.id=j.simulation_id
    WHERE j.id=simulation_ledger_entries.journal_id AND s.owner_id=auth.uid()
  ));

REVOKE ALL ON public.simulation_ledger_journals FROM anon,authenticated;
REVOKE ALL ON public.simulation_ledger_entries FROM anon,authenticated;
GRANT SELECT ON public.simulation_ledger_journals TO authenticated;
GRANT SELECT ON public.simulation_ledger_entries TO authenticated;

CREATE OR REPLACE FUNCTION private.assert_simulation_ledger_balanced()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $function$
DECLARE
  v_journal_id uuid;
  v_debit numeric;
  v_credit numeric;
BEGIN
  v_journal_id := coalesce(NEW.journal_id,OLD.journal_id);
  SELECT coalesce(sum(e.debit),0),coalesce(sum(e.credit),0)
    INTO v_debit,v_credit
  FROM public.simulation_ledger_entries e
  WHERE e.journal_id=v_journal_id;
  IF v_debit<=0 OR v_debit<>v_credit THEN
    RAISE EXCEPTION 'Simulation ledger journal % is not balanced (debit %, credit %)',v_journal_id,v_debit,v_credit;
  END IF;
  RETURN NULL;
END;
$function$;

DROP TRIGGER IF EXISTS simulation_ledger_entries_balance_check ON public.simulation_ledger_entries;
CREATE CONSTRAINT TRIGGER simulation_ledger_entries_balance_check
AFTER INSERT OR UPDATE OR DELETE ON public.simulation_ledger_entries
DEFERRABLE INITIALLY DEFERRED
FOR EACH ROW EXECUTE FUNCTION private.assert_simulation_ledger_balanced();

CREATE OR REPLACE FUNCTION private.post_simulation_ledger_journal()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $function$
DECLARE
  v_owner uuid;
  v_journal_id uuid;
  v_cash_code text;
  v_cash_name text;
BEGIN
  SELECT s.owner_id INTO v_owner
  FROM public.simulations s
  WHERE s.id=NEW.simulation_id;
  IF v_owner IS NULL OR v_owner IS DISTINCT FROM auth.uid() THEN
    RAISE EXCEPTION 'Simulation ledger posting requires its owner';
  END IF;
  IF NEW.payment_method NOT IN ('cash','bank') OR NEW.amount<=0 THEN
    RAISE EXCEPTION 'Invalid simulation ledger payment or amount';
  END IF;

  IF NEW.payment_method='bank' THEN v_cash_code:='1100';v_cash_name:='Bank';
  ELSE v_cash_code:='1000';v_cash_name:='Kas'; END IF;

  INSERT INTO public.simulation_ledger_journals(simulation_id,transaction_id,source_type,journal_number,description)
  VALUES(
    NEW.simulation_id,NEW.id,NEW.transaction_type::text,
    'SIM-'||to_char(now(),'YYYYMMDD')||'-'||upper(substr(replace(gen_random_uuid()::text,'-',''),1,8)),
    NEW.description
  )
  RETURNING id INTO v_journal_id;

  IF NEW.transaction_type='purchase' THEN
    INSERT INTO public.simulation_ledger_entries(journal_id,line_number,account_code,account_name,debit,credit,memo)
    VALUES
      (v_journal_id,1,'1200','Persediaan',NEW.amount,0,'Pembelian persediaan simulasi'),
      (v_journal_id,2,v_cash_code,v_cash_name,0,NEW.amount,'Pembayaran pembelian simulasi');
  ELSIF NEW.transaction_type='sale' THEN
    INSERT INTO public.simulation_ledger_entries(journal_id,line_number,account_code,account_name,debit,credit,memo)
    VALUES
      (v_journal_id,1,v_cash_code,v_cash_name,NEW.amount,0,'Penerimaan penjualan simulasi'),
      (v_journal_id,2,'4000','Pendapatan penjualan',0,NEW.amount,'Pendapatan penjualan simulasi'),
      (v_journal_id,3,'5000','Harga pokok penjualan',NEW.cost_amount,0,'HPP penjualan simulasi'),
      (v_journal_id,4,'1200','Persediaan',0,NEW.cost_amount,'Pengeluaran persediaan simulasi');
  ELSE
    INSERT INTO public.simulation_ledger_entries(journal_id,line_number,account_code,account_name,debit,credit,memo)
    VALUES
      (v_journal_id,1,'6000','Beban operasional',NEW.amount,0,'Biaya operasional simulasi'),
      (v_journal_id,2,v_cash_code,v_cash_name,0,NEW.amount,'Pembayaran biaya simulasi');
  END IF;
  RETURN NEW;
END;
$function$;

DROP TRIGGER IF EXISTS simulation_transactions_post_ledger ON public.simulation_transactions;
CREATE TRIGGER simulation_transactions_post_ledger
AFTER INSERT ON public.simulation_transactions
FOR EACH ROW EXECUTE FUNCTION private.post_simulation_ledger_journal();

REVOKE ALL ON FUNCTION private.assert_simulation_ledger_balanced() FROM PUBLIC,anon,authenticated;
REVOKE ALL ON FUNCTION private.post_simulation_ledger_journal() FROM PUBLIC,anon,authenticated;

DROP FUNCTION IF EXISTS public.apply_simulation_transaction(uuid,text,numeric,text,numeric,uuid,numeric);

CREATE OR REPLACE FUNCTION public.apply_simulation_transaction(
  p_simulation_id uuid,
  p_transaction_type text,
  p_amount numeric,
  p_description text,
  p_quantity numeric DEFAULT NULL,
  p_product_id uuid DEFAULT NULL,
  p_tendered_amount numeric DEFAULT NULL,
  p_payment_method text DEFAULT 'cash'
)
RETURNS TABLE(cash_balance numeric,bank_balance numeric,product_stock numeric)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog,public,private,pg_temp
AS $function$
DECLARE
  v_owner uuid;
  v_cash numeric;
  v_bank numeric;
  v_stock numeric := null;
  v_next_cash numeric;
  v_next_bank numeric;
  v_next_stock numeric;
  v_cost numeric;
  v_price numeric;
  v_amount numeric;
  v_cost_amount numeric := 0;
  v_kind public.simulation_tx_type;
  v_change numeric := 0;
  v_tendered numeric := null;
BEGIN
  IF auth.uid() IS NULL THEN RAISE EXCEPTION 'Authentication required'; END IF;
  IF p_transaction_type NOT IN ('purchase','sale','expense') THEN RAISE EXCEPTION 'Unsupported transaction type'; END IF;
  IF p_payment_method NOT IN ('cash','bank') THEN RAISE EXCEPTION 'Unsupported payment method'; END IF;
  IF p_transaction_type IN ('purchase','sale') AND
     (p_product_id IS NULL OR p_quantity IS NULL OR p_quantity<=0 OR p_quantity<>trunc(p_quantity)) THEN
    RAISE EXCEPTION 'Product and positive whole-unit quantity are required';
  END IF;
  IF p_transaction_type='expense' AND
     (p_amount IS NULL OR p_amount<=0 OR p_product_id IS NOT NULL OR p_quantity IS NOT NULL) THEN
    RAISE EXCEPTION 'Expense requires a positive amount and cannot reference a product';
  END IF;

  SELECT s.owner_id,s.cash_balance,s.bank_balance INTO v_owner,v_cash,v_bank
  FROM public.simulations s WHERE s.id=p_simulation_id FOR UPDATE;
  IF NOT FOUND OR v_owner IS DISTINCT FROM auth.uid() THEN RAISE EXCEPTION 'Simulation not found or access denied'; END IF;
  v_next_cash:=v_cash;
  v_next_bank:=v_bank;

  IF p_transaction_type IN ('purchase','sale') THEN
    SELECT p.stock,p.cost_price,p.selling_price INTO v_stock,v_cost,v_price
    FROM public.simulation_products p
    WHERE p.id=p_product_id AND p.simulation_id=p_simulation_id FOR UPDATE;
    IF NOT FOUND THEN RAISE EXCEPTION 'Product not found'; END IF;

    v_amount:=CASE WHEN p_transaction_type='purchase' THEN v_cost*p_quantity ELSE v_price*p_quantity END;
    IF v_amount<=0 THEN RAISE EXCEPTION 'Calculated transaction amount must be greater than zero'; END IF;
    v_cost_amount:=v_cost*p_quantity;

    IF p_transaction_type='purchase' THEN
      IF p_payment_method='cash' THEN
        IF v_amount>v_cash THEN RAISE EXCEPTION 'Insufficient cash'; END IF;
        v_next_cash:=v_cash-v_amount;
      ELSE
        IF v_amount>v_bank THEN RAISE EXCEPTION 'Insufficient bank balance'; END IF;
        v_next_bank:=v_bank-v_amount;
      END IF;
      v_next_stock:=v_stock+p_quantity;
      v_kind:='purchase'::public.simulation_tx_type;
    ELSE
      IF p_quantity>v_stock THEN RAISE EXCEPTION 'Insufficient stock'; END IF;
      IF p_payment_method='cash' THEN
        IF p_tendered_amount IS NULL OR p_tendered_amount<v_amount THEN
          RAISE EXCEPTION 'Cash tendered must cover the sale total';
        END IF;
        v_change:=p_tendered_amount-v_amount;
        v_tendered:=p_tendered_amount;
        v_next_cash:=v_cash+v_amount;
      ELSE
        IF p_tendered_amount IS NOT NULL THEN RAISE EXCEPTION 'Bank settlement must not include cash tender'; END IF;
        v_next_bank:=v_bank+v_amount;
      END IF;
      v_next_stock:=v_stock-p_quantity;
      v_kind:='sale'::public.simulation_tx_type;
    END IF;
    UPDATE public.simulation_products SET stock=v_next_stock
    WHERE id=p_product_id AND simulation_id=p_simulation_id;
  ELSE
    v_amount:=p_amount;
    IF p_payment_method='cash' THEN
      IF v_amount>v_cash THEN RAISE EXCEPTION 'Insufficient cash'; END IF;
      v_next_cash:=v_cash-v_amount;
    ELSE
      IF v_amount>v_bank THEN RAISE EXCEPTION 'Insufficient bank balance'; END IF;
      v_next_bank:=v_bank-v_amount;
    END IF;
    v_kind:='expense'::public.simulation_tx_type;
  END IF;

  UPDATE public.simulations
  SET cash_balance=v_next_cash,bank_balance=v_next_bank,updated_at=now()
  WHERE id=p_simulation_id AND owner_id=auth.uid();

  INSERT INTO public.simulation_transactions
    (simulation_id,transaction_type,description,amount,quantity,product_id,tendered_amount,payment_method,cost_amount)
  VALUES(
    p_simulation_id,v_kind,
    CASE WHEN p_transaction_type='sale' AND p_payment_method='cash'
      THEN p_description||' | Tunai diterima: '||v_tendered::text||' | Kembalian: '||v_change::text
      WHEN p_transaction_type='sale' AND p_payment_method='bank'
      THEN p_description||' | Pembayaran melalui bank'
      ELSE p_description END,
    v_amount,p_quantity,
    CASE WHEN p_transaction_type='expense' THEN NULL ELSE p_product_id END,
    v_tendered,p_payment_method,
    CASE WHEN p_transaction_type='sale' THEN v_cost_amount ELSE 0 END
  );

  RETURN QUERY SELECT v_next_cash,v_next_bank,v_next_stock;
END;
$function$;

REVOKE ALL ON FUNCTION public.apply_simulation_transaction(uuid,text,numeric,text,numeric,uuid,numeric,text) FROM PUBLIC,anon;
GRANT EXECUTE ON FUNCTION public.apply_simulation_transaction(uuid,text,numeric,text,numeric,uuid,numeric,text) TO authenticated;
