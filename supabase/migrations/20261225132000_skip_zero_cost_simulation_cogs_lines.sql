-- A zero-cost product is valid in the simulator, but zero-value debit/credit
-- rows violate simulation_ledger_entries' one-sided-positive CHECK constraint.
-- Keep revenue/cash lines for every sale and post COGS only when it is positive.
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
  IF NEW.payment_method='bank' THEN
    v_cash_code:='1100'; v_cash_name:='Bank';
  ELSE
    v_cash_code:='1000'; v_cash_name:='Kas';
  END IF;
  INSERT INTO public.simulation_ledger_journals
    (simulation_id,transaction_id,source_type,journal_number,description)
  VALUES (
    NEW.simulation_id,NEW.id,NEW.transaction_type::text,
    'SIM-'||pg_catalog.to_char(pg_catalog.now(),'YYYYMMDD')||'-'||
      pg_catalog.upper(pg_catalog.substr(pg_catalog.replace(pg_catalog.gen_random_uuid()::text,'-',''),1,8)),
    NEW.description
  ) RETURNING id INTO v_journal_id;
  IF NEW.transaction_type='purchase' THEN
    INSERT INTO public.simulation_ledger_entries
      (journal_id,line_number,account_code,account_name,debit,credit,memo)
    VALUES
      (v_journal_id,1,'1200','Persediaan',NEW.amount,0,'Pembelian persediaan simulasi'),
      (v_journal_id,2,v_cash_code,v_cash_name,0,NEW.amount,'Pembayaran pembelian simulasi');
  ELSIF NEW.transaction_type='sale' THEN
    INSERT INTO public.simulation_ledger_entries
      (journal_id,line_number,account_code,account_name,debit,credit,memo)
    VALUES
      (v_journal_id,1,v_cash_code,v_cash_name,NEW.amount,0,'Penerimaan penjualan simulasi'),
      (v_journal_id,2,'4000','Pendapatan penjualan',0,NEW.amount,'Pendapatan penjualan simulasi');
    IF NEW.cost_amount > 0 THEN
      INSERT INTO public.simulation_ledger_entries
        (journal_id,line_number,account_code,account_name,debit,credit,memo)
      VALUES
        (v_journal_id,3,'5000','Harga pokok penjualan',NEW.cost_amount,0,'HPP penjualan simulasi'),
        (v_journal_id,4,'1200','Persediaan',0,NEW.cost_amount,'Pengeluaran persediaan simulasi');
    END IF;
  ELSE
    INSERT INTO public.simulation_ledger_entries
      (journal_id,line_number,account_code,account_name,debit,credit,memo)
    VALUES
      (v_journal_id,1,'6000','Beban operasional',NEW.amount,0,'Biaya operasional simulasi'),
      (v_journal_id,2,v_cash_code,v_cash_name,0,NEW.amount,'Pembayaran biaya simulasi');
  END IF;
  RETURN NEW;
END;
$function$;
REVOKE ALL ON FUNCTION private.post_simulation_ledger_journal() FROM PUBLIC,anon,authenticated;
