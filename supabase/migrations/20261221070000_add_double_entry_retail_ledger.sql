-- Append-only double-entry ledger for new POS sales, PO receipts, and expenses.
ALTER TABLE public.retail_expenses
  ADD COLUMN IF NOT EXISTS payment_method text NOT NULL DEFAULT 'cash';
ALTER TABLE public.retail_expenses
  DROP CONSTRAINT IF EXISTS retail_expenses_payment_method_check;
ALTER TABLE public.retail_expenses
  ADD CONSTRAINT retail_expenses_payment_method_check
  CHECK (payment_method IN ('cash','bank'));

CREATE TABLE IF NOT EXISTS public.retail_ledger_journals (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  organization_id uuid NOT NULL REFERENCES public.organizations(id) ON DELETE CASCADE,
  location_id uuid NOT NULL REFERENCES public.locations(id) ON DELETE RESTRICT,
  source_type text NOT NULL CHECK (source_type IN ('sale','purchase_receipt','expense')),
  source_id uuid NOT NULL,
  journal_number text NOT NULL UNIQUE,
  description text NOT NULL,
  posted_at timestamptz NOT NULL DEFAULT now(),
  created_by uuid REFERENCES auth.users(id) ON DELETE SET NULL,
  created_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (organization_id, source_type, source_id)
);

CREATE TABLE IF NOT EXISTS public.retail_ledger_entries (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  journal_id uuid NOT NULL REFERENCES public.retail_ledger_journals(id) ON DELETE CASCADE,
  line_number integer NOT NULL CHECK (line_number > 0),
  account_code text NOT NULL,
  account_name text NOT NULL,
  debit numeric(18,2) NOT NULL DEFAULT 0 CHECK (debit >= 0),
  credit numeric(18,2) NOT NULL DEFAULT 0 CHECK (credit >= 0),
  memo text,
  created_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (journal_id, line_number),
  CHECK ((debit > 0 AND credit = 0) OR (credit > 0 AND debit = 0))
);

CREATE INDEX IF NOT EXISTS retail_ledger_journals_org_posted_idx
  ON public.retail_ledger_journals(organization_id, posted_at DESC);
CREATE INDEX IF NOT EXISTS retail_ledger_entries_journal_idx
  ON public.retail_ledger_entries(journal_id, line_number);

ALTER TABLE public.retail_ledger_journals ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.retail_ledger_entries ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS retail_ledger_journals_member_read ON public.retail_ledger_journals;
CREATE POLICY retail_ledger_journals_member_read
  ON public.retail_ledger_journals
  FOR SELECT TO authenticated
  USING (private.is_org_member(organization_id));

DROP POLICY IF EXISTS retail_ledger_entries_member_read ON public.retail_ledger_entries;
CREATE POLICY retail_ledger_entries_member_read
  ON public.retail_ledger_entries
  FOR SELECT TO authenticated
  USING (
    EXISTS (
      SELECT 1
      FROM public.retail_ledger_journals j
      WHERE j.id = journal_id
        AND private.is_org_member(j.organization_id)
    )
  );

REVOKE ALL ON public.retail_ledger_journals FROM anon, authenticated;
REVOKE ALL ON public.retail_ledger_entries FROM anon, authenticated;
GRANT SELECT ON public.retail_ledger_journals TO authenticated;
GRANT SELECT ON public.retail_ledger_entries TO authenticated;

CREATE OR REPLACE FUNCTION private.assert_retail_ledger_journal_balanced()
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
  IF TG_OP = 'DELETE' THEN
    v_journal_id := OLD.journal_id;
  ELSE
    v_journal_id := NEW.journal_id;
  END IF;

  SELECT coalesce(sum(e.debit),0), coalesce(sum(e.credit),0)
    INTO v_debit,v_credit
  FROM public.retail_ledger_entries e
  WHERE e.journal_id = v_journal_id;

  IF v_debit <= 0 OR v_debit <> v_credit THEN
    RAISE EXCEPTION 'Ledger journal % is not balanced (debit %, credit %)',v_journal_id,v_debit,v_credit;
  END IF;
  RETURN NULL;
END;
$function$;

DROP TRIGGER IF EXISTS retail_ledger_entries_balance_check ON public.retail_ledger_entries;
CREATE CONSTRAINT TRIGGER retail_ledger_entries_balance_check
AFTER INSERT OR UPDATE OR DELETE ON public.retail_ledger_entries
DEFERRABLE INITIALLY DEFERRED
FOR EACH ROW EXECUTE FUNCTION private.assert_retail_ledger_journal_balanced();

CREATE OR REPLACE FUNCTION private.post_retail_sale_journal()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $function$
DECLARE
  v_journal_id uuid;
BEGIN
  IF auth.uid() IS NULL
     OR NOT private.has_org_role(NEW.organization_id, ARRAY['owner','admin','manager','staff']::public.member_role[]) THEN
    RAISE EXCEPTION 'Sale ledger posting requires an authorized organization member';
  END IF;
  IF NEW.total_amount <= 0 THEN RAISE EXCEPTION 'Cannot post a zero-value sale'; END IF;

  INSERT INTO public.retail_ledger_journals(
    organization_id,location_id,source_type,source_id,journal_number,description,created_by
  )
  VALUES(
    NEW.organization_id,NEW.location_id,'sale',NEW.id,
    'JRN-'||to_char(now(),'YYYYMMDD')||'-'||upper(substr(replace(gen_random_uuid()::text,'-',''),1,8)),
    'Penjualan POS '||coalesce(NEW.receipt_number,NEW.id::text),
    coalesce(auth.uid(),NEW.created_by)
  )
  ON CONFLICT (organization_id,source_type,source_id) DO NOTHING
  RETURNING id INTO v_journal_id;

  IF v_journal_id IS NULL THEN RETURN NEW; END IF;

  INSERT INTO public.retail_ledger_entries(journal_id,line_number,account_code,account_name,debit,credit,memo)
  VALUES
    (v_journal_id,1,'1000','Kas',NEW.total_amount,0,'Penerimaan penjualan tunai'),
    (v_journal_id,2,'4000','Pendapatan penjualan',0,NEW.total_amount,'Pengakuan pendapatan POS');

  RETURN NEW;
END;
$function$;

CREATE OR REPLACE FUNCTION private.post_retail_sale_item_cost()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $function$
DECLARE
  v_org uuid;
  v_cost_price numeric;
  v_cost_total numeric;
  v_journal_id uuid;
  v_line integer;
BEGIN
  SELECT s.organization_id,p.cost_price
    INTO v_org,v_cost_price
  FROM public.sales s
  JOIN public.products p
    ON p.id=NEW.product_id AND p.organization_id=s.organization_id
  WHERE s.id=NEW.sale_id;
  IF NOT FOUND THEN RAISE EXCEPTION 'Sale item product is not in the sale organization'; END IF;

  v_cost_total := coalesce(v_cost_price,0) * NEW.quantity;
  IF v_cost_total <= 0 THEN RETURN NEW; END IF;

  SELECT j.id INTO v_journal_id
  FROM public.retail_ledger_journals j
  WHERE j.organization_id=v_org AND j.source_type='sale' AND j.source_id=NEW.sale_id;
  IF v_journal_id IS NULL THEN RAISE EXCEPTION 'Sale journal was not created before sale item posting'; END IF;

  SELECT coalesce(max(e.line_number),2)+1 INTO v_line
  FROM public.retail_ledger_entries e
  WHERE e.journal_id=v_journal_id;

  INSERT INTO public.retail_ledger_entries(journal_id,line_number,account_code,account_name,debit,credit,memo)
  VALUES
    (v_journal_id,v_line,'5000','Beban pokok penjualan',v_cost_total,0,'HPP item '||NEW.product_id::text),
    (v_journal_id,v_line+1,'1200','Persediaan',0,v_cost_total,'Pengurangan nilai persediaan');

  RETURN NEW;
END;
$function$;

CREATE OR REPLACE FUNCTION private.post_retail_purchase_receipt_journal()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $function$
DECLARE
  v_journal_id uuid;
BEGIN
  IF OLD.status IS DISTINCT FROM 'received' AND NEW.status='received' AND NEW.total_amount > 0 THEN
    IF auth.uid() IS NULL
       OR NOT private.has_org_role(NEW.organization_id, ARRAY['owner','admin','manager']::public.member_role[]) THEN
      RAISE EXCEPTION 'Purchase receipt ledger posting requires an authorized manager';
    END IF;

    INSERT INTO public.retail_ledger_journals(
      organization_id,location_id,source_type,source_id,journal_number,description,created_by
    )
    VALUES(
      NEW.organization_id,NEW.location_id,'purchase_receipt',NEW.id,
      'JRN-'||to_char(now(),'YYYYMMDD')||'-'||upper(substr(replace(gen_random_uuid()::text,'-',''),1,8)),
      'Penerimaan purchase order '||NEW.order_number,
      coalesce(auth.uid(),NEW.created_by)
    )
    ON CONFLICT (organization_id,source_type,source_id) DO NOTHING
    RETURNING id INTO v_journal_id;

    IF v_journal_id IS NOT NULL THEN
      INSERT INTO public.retail_ledger_entries(journal_id,line_number,account_code,account_name,debit,credit,memo)
      VALUES
        (v_journal_id,1,'1200','Persediaan',NEW.total_amount,0,'Penerimaan persediaan dari purchase order'),
        (v_journal_id,2,'2000','Utang usaha',0,NEW.total_amount,'Pengakuan utang pemasok');
    END IF;
  END IF;
  RETURN NEW;
END;
$function$;

CREATE OR REPLACE FUNCTION private.post_retail_expense_journal()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $function$
DECLARE
  v_journal_id uuid;
  v_expense_code text;
  v_expense_name text;
  v_cash_code text;
  v_cash_name text;
BEGIN
  IF auth.uid() IS NULL
     OR NOT private.has_org_role(NEW.organization_id, ARRAY['owner','admin','manager']::public.member_role[]) THEN
    RAISE EXCEPTION 'Expense ledger posting requires an authorized manager';
  END IF;
  IF NEW.amount <= 0 THEN RAISE EXCEPTION 'Expense amount must be greater than zero'; END IF;

  CASE lower(NEW.category)
    WHEN 'sewa' THEN v_expense_code:='6100'; v_expense_name:='Beban sewa';
    WHEN 'gaji' THEN v_expense_code:='6200'; v_expense_name:='Beban gaji';
    WHEN 'utilitas' THEN v_expense_code:='6300'; v_expense_name:='Beban utilitas';
    WHEN 'marketing' THEN v_expense_code:='6400'; v_expense_name:='Beban pemasaran';
    ELSE v_expense_code:='6500'; v_expense_name:='Beban operasional lainnya';
  END CASE;

  IF NEW.payment_method='bank' THEN
    v_cash_code:='1100'; v_cash_name:='Bank';
  ELSE
    v_cash_code:='1000'; v_cash_name:='Kas';
  END IF;

  INSERT INTO public.retail_ledger_journals(
    organization_id,location_id,source_type,source_id,journal_number,description,created_by,posted_at
  )
  VALUES(
    NEW.organization_id,NEW.location_id,'expense',NEW.id,
    'JRN-'||to_char(now(),'YYYYMMDD')||'-'||upper(substr(replace(gen_random_uuid()::text,'-',''),1,8)),
    'Biaya '||NEW.category||': '||NEW.description,
    coalesce(auth.uid(),NEW.created_by),NEW.spent_at
  )
  ON CONFLICT (organization_id,source_type,source_id) DO NOTHING
  RETURNING id INTO v_journal_id;

  IF v_journal_id IS NOT NULL THEN
    INSERT INTO public.retail_ledger_entries(journal_id,line_number,account_code,account_name,debit,credit,memo)
    VALUES
      (v_journal_id,1,v_expense_code,v_expense_name,NEW.amount,0,NEW.description),
      (v_journal_id,2,v_cash_code,v_cash_name,0,NEW.amount,'Pembayaran biaya');
  END IF;

  RETURN NEW;
END;
$function$;

DROP TRIGGER IF EXISTS retail_sales_post_ledger ON public.sales;
CREATE TRIGGER retail_sales_post_ledger
AFTER INSERT ON public.sales
FOR EACH ROW EXECUTE FUNCTION private.post_retail_sale_journal();

DROP TRIGGER IF EXISTS retail_sale_items_post_cost_ledger ON public.sale_items;
CREATE TRIGGER retail_sale_items_post_cost_ledger
AFTER INSERT ON public.sale_items
FOR EACH ROW EXECUTE FUNCTION private.post_retail_sale_item_cost();

DROP TRIGGER IF EXISTS retail_purchase_receipt_post_ledger ON public.retail_purchase_orders;
CREATE TRIGGER retail_purchase_receipt_post_ledger
AFTER UPDATE OF status ON public.retail_purchase_orders
FOR EACH ROW EXECUTE FUNCTION private.post_retail_purchase_receipt_journal();

DROP TRIGGER IF EXISTS retail_expenses_post_ledger ON public.retail_expenses;
CREATE TRIGGER retail_expenses_post_ledger
AFTER INSERT ON public.retail_expenses
FOR EACH ROW EXECUTE FUNCTION private.post_retail_expense_journal();

REVOKE ALL ON FUNCTION private.assert_retail_ledger_journal_balanced() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION private.post_retail_sale_journal() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION private.post_retail_sale_item_cost() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION private.post_retail_purchase_receipt_journal() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION private.post_retail_expense_journal() FROM PUBLIC, anon, authenticated;

COMMENT ON TABLE public.retail_ledger_journals IS
  'Append-only double-entry journal headers. New sales, purchase receipts, and expenses are posted atomically by database triggers. Historical rows are not backfilled because prior cost/payment snapshots are unavailable.';
COMMENT ON TABLE public.retail_ledger_entries IS
  'Append-only debit/credit journal lines. Deferred constraint trigger rejects any journal that is not balanced at transaction commit.';
