ALTER TABLE public.simulation_ledger_journals
  ALTER COLUMN transaction_id DROP NOT NULL;
ALTER TABLE public.simulation_ledger_journals
  DROP CONSTRAINT IF EXISTS simulation_ledger_journals_source_type_check;
ALTER TABLE public.simulation_ledger_journals
  ADD CONSTRAINT simulation_ledger_journals_source_type_check
  CHECK (source_type IN ('capital','purchase','sale','expense'));

CREATE OR REPLACE FUNCTION private.post_simulation_opening_journal()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $function$
DECLARE
  v_journal_id uuid;
BEGIN
  IF NEW.owner_id IS DISTINCT FROM auth.uid() THEN
    RAISE EXCEPTION 'Simulation opening journal requires its owner';
  END IF;
  IF NEW.initial_capital IS NULL OR NEW.initial_capital<=0 THEN
    RETURN NEW;
  END IF;

  INSERT INTO public.simulation_ledger_journals(simulation_id,transaction_id,source_type,journal_number,description)
  VALUES(
    NEW.id,NULL,'capital',
    'SIM-OPEN-'||pg_catalog.to_char(pg_catalog.now(),'YYYYMMDD')||'-'||pg_catalog.upper(pg_catalog.substr(pg_catalog.replace(pg_catalog.gen_random_uuid()::text,'-',''),1,8)),
    'Setoran modal awal'
  )
  RETURNING id INTO v_journal_id;

  INSERT INTO public.simulation_ledger_entries(journal_id,line_number,account_code,account_name,debit,credit,memo)
  VALUES
    (v_journal_id,1,'1000','Kas',NEW.initial_capital,0,'Modal awal simulasi'),
    (v_journal_id,2,'3000','Modal pemilik',0,NEW.initial_capital,'Setoran modal awal');
  RETURN NEW;
END;
$function$;

DROP TRIGGER IF EXISTS simulations_post_opening_ledger ON public.simulations;
CREATE TRIGGER simulations_post_opening_ledger
AFTER INSERT ON public.simulations
FOR EACH ROW EXECUTE FUNCTION private.post_simulation_opening_journal();

REVOKE ALL ON FUNCTION private.post_simulation_opening_journal() FROM PUBLIC,anon,authenticated;
