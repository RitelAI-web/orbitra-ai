ALTER TABLE public.retail_ledger_journals
  DROP CONSTRAINT IF EXISTS retail_ledger_journals_source_type_check;
ALTER TABLE public.retail_ledger_journals
  ADD CONSTRAINT retail_ledger_journals_source_type_check
  CHECK (source_type IN ('sale','purchase_receipt','expense','inventory_adjustment'));

CREATE OR REPLACE FUNCTION private.post_retail_inventory_adjustment_journal()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $function$
DECLARE
  v_cost_price numeric;
  v_amount numeric;
  v_journal_id uuid;
  v_offset_code text;
  v_offset_name text;
  v_memo text;
BEGIN
  -- POS sales and PO receipts already post their own inventory/COGS journals.
  IF NEW.reference IS NOT NULL OR NEW.quantity_change=0 THEN RETURN NEW; END IF;

  IF auth.uid() IS NULL
     OR NOT private.has_org_role(NEW.organization_id,ARRAY['owner','admin','manager','staff']::public.member_role[]) THEN
    RAISE EXCEPTION 'Inventory adjustment ledger posting requires an authorized organization member';
  END IF;

  SELECT p.cost_price INTO v_cost_price
  FROM public.products p
  WHERE p.id=NEW.product_id AND p.organization_id=NEW.organization_id
  FOR UPDATE;
  IF NOT FOUND THEN RAISE EXCEPTION 'Inventory adjustment product is outside the organization'; END IF;

  v_amount := abs(NEW.quantity_change) * coalesce(v_cost_price,0);
  IF v_amount<=0 THEN RETURN NEW; END IF;

  IF NEW.quantity_change>0 THEN
    IF lower(coalesce(NEW.reason,'')) LIKE '%awal%' OR lower(coalesce(NEW.reason,'')) LIKE '%opening%' THEN
      v_offset_code:='3000';v_offset_name:='Saldo awal persediaan';
    ELSE
      v_offset_code:='3900';v_offset_name:='Keuntungan penyesuaian persediaan';
    END IF;
    v_memo:='Penambahan stok: '||coalesce(NEW.reason,'Tanpa keterangan');
  ELSE
    v_offset_code:='5900';v_offset_name:='Kerugian/penyesuaian persediaan';
    v_memo:='Pengurangan stok: '||coalesce(NEW.reason,'Tanpa keterangan');
  END IF;

  INSERT INTO public.retail_ledger_journals(
    organization_id,location_id,source_type,source_id,journal_number,description,created_by
  )
  VALUES(
    NEW.organization_id,NEW.location_id,'inventory_adjustment',NEW.id,
    'JRN-'||to_char(now(),'YYYYMMDD')||'-'||upper(substr(replace(gen_random_uuid()::text,'-',''),1,8)),
    'Penyesuaian persediaan · '||coalesce(NEW.reason,'Tanpa keterangan'),
    coalesce(auth.uid(),NEW.created_by)
  )
  ON CONFLICT (organization_id,source_type,source_id) DO NOTHING
  RETURNING id INTO v_journal_id;

  IF v_journal_id IS NOT NULL THEN
    IF NEW.quantity_change>0 THEN
      INSERT INTO public.retail_ledger_entries(journal_id,line_number,account_code,account_name,debit,credit,memo)
      VALUES
        (v_journal_id,1,'1200','Persediaan',v_amount,0,v_memo),
        (v_journal_id,2,v_offset_code,v_offset_name,0,v_amount,v_memo);
    ELSE
      INSERT INTO public.retail_ledger_entries(journal_id,line_number,account_code,account_name,debit,credit,memo)
      VALUES
        (v_journal_id,1,v_offset_code,v_offset_name,v_amount,0,v_memo),
        (v_journal_id,2,'1200','Persediaan',0,v_amount,v_memo);
    END IF;
  END IF;
  RETURN NEW;
END;
$function$;

DROP TRIGGER IF EXISTS retail_inventory_movements_post_ledger ON public.inventory_movements;
CREATE TRIGGER retail_inventory_movements_post_ledger
AFTER INSERT ON public.inventory_movements
FOR EACH ROW EXECUTE FUNCTION private.post_retail_inventory_adjustment_journal();

REVOKE ALL ON FUNCTION private.post_retail_inventory_adjustment_journal() FROM PUBLIC,anon,authenticated;
