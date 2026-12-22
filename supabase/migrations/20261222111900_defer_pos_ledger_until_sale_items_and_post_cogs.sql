-- POS sale ledger posting must run after sale_items have been inserted.
-- Deferring the constraint trigger until transaction commit lets the journal
-- include both revenue/cash and the matching cost-of-goods/inventory movement.
CREATE OR REPLACE FUNCTION private.post_retail_sale_journal()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO ''
AS $function$
DECLARE
  v_journal_id uuid;
  v_cash_code text;
  v_cash_name text;
  v_cogs numeric := 0;
BEGIN
  IF auth.uid() IS NULL
     OR NOT private.has_org_role(NEW.organization_id, ARRAY['owner','admin','manager','staff']::public.member_role[]) THEN
    RAISE EXCEPTION 'Sale ledger posting requires an authorized organization member';
  END IF;
  IF NEW.total_amount <= 0 THEN
    RAISE EXCEPTION 'Cannot post a zero-value sale';
  END IF;

  IF NEW.payment_method = 'bank' THEN
    v_cash_code := '1100'; v_cash_name := 'Bank';
  ELSE
    v_cash_code := '1000'; v_cash_name := 'Kas';
  END IF;

  SELECT coalesce(sum(si.quantity * p.cost_price), 0)
    INTO v_cogs
    FROM public.sale_items si
    JOIN public.products p ON p.id = si.product_id
   WHERE si.sale_id = NEW.id
     AND p.organization_id = NEW.organization_id;

  IF v_cogs < 0 THEN
    RAISE EXCEPTION 'Sale cost of goods cannot be negative';
  END IF;

  INSERT INTO public.retail_ledger_journals
    (organization_id, location_id, source_type, source_id, journal_number, description, created_by)
  VALUES
    (NEW.organization_id, NEW.location_id, 'sale', NEW.id,
     'JRN-' || to_char(now(), 'YYYYMMDD') || '-' ||
       upper(substr(replace(gen_random_uuid()::text, '-', ''), 1, 8)),
     'Penjualan POS ' || coalesce(NEW.receipt_number, NEW.id::text),
     coalesce(auth.uid(), NEW.created_by))
  ON CONFLICT (organization_id, source_type, source_id) DO NOTHING
  RETURNING id INTO v_journal_id;

  IF v_journal_id IS NULL THEN
    RETURN NEW;
  END IF;

  INSERT INTO public.retail_ledger_entries
    (journal_id, line_number, account_code, account_name, debit, credit, memo)
  VALUES
    (v_journal_id, 1, v_cash_code, v_cash_name, NEW.total_amount, 0, 'Penerimaan penjualan POS'),
    (v_journal_id, 2, '4000', 'Pendapatan penjualan', 0, NEW.total_amount, 'Pengakuan pendapatan POS');

  IF v_cogs > 0 THEN
    INSERT INTO public.retail_ledger_entries
      (journal_id, line_number, account_code, account_name, debit, credit, memo)
    VALUES
      (v_journal_id, 3, '5000', 'Harga pokok penjualan', v_cogs, 0, 'Pengakuan HPP POS'),
      (v_journal_id, 4, '1200', 'Persediaan', 0, v_cogs, 'Pengurangan nilai persediaan POS');
  END IF;

  RETURN NEW;
END;
$function$;

DROP TRIGGER IF EXISTS retail_sales_post_ledger ON public.sales;
CREATE CONSTRAINT TRIGGER retail_sales_post_ledger
AFTER INSERT ON public.sales
DEFERRABLE INITIALLY DEFERRED
FOR EACH ROW
EXECUTE FUNCTION private.post_retail_sale_journal();
