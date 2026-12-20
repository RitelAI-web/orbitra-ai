-- Harden purchase-order inputs so inventory quantities are always whole units.
CREATE OR REPLACE FUNCTION public.create_retail_purchase_order(
  p_org uuid,
  p_location uuid,
  p_supplier uuid,
  p_items jsonb
)
RETURNS TABLE(purchase_order_id uuid, total_amount numeric)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'pg_temp'
AS $function$
DECLARE
  v_po uuid;
  v_item jsonb;
  v_product uuid;
  v_qty numeric;
  v_cost numeric;
  v_total numeric := 0;
  v_number text;
BEGIN
  IF auth.uid() IS NULL OR NOT private.has_org_role(
    p_org,
    ARRAY['owner','admin','manager']::public.member_role[]
  ) THEN
    RAISE EXCEPTION 'Access denied';
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM public.locations
    WHERE id = p_location AND organization_id = p_org
  ) THEN
    RAISE EXCEPTION 'Invalid location';
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM public.retail_suppliers
    WHERE id = p_supplier AND organization_id = p_org
  ) THEN
    RAISE EXCEPTION 'Invalid supplier';
  END IF;

  IF p_items IS NULL
     OR jsonb_typeof(p_items) <> 'array'
     OR jsonb_array_length(p_items) = 0
     OR jsonb_array_length(p_items) > 100 THEN
    RAISE EXCEPTION 'Purchase order must contain 1 to 100 items';
  END IF;

  IF EXISTS (
    SELECT 1
    FROM jsonb_array_elements(p_items) AS entry(value)
    WHERE jsonb_typeof(entry.value) <> 'object'
       OR COALESCE(entry.value->>'product_id','') !~*
          '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'
       OR COALESCE(entry.value->>'quantity','') !~
          '^[0-9]+([.][0-9]+)?$'
  ) THEN
    RAISE EXCEPTION 'Each purchase item requires a valid product ID and numeric quantity';
  END IF;

  FOR v_item IN SELECT value FROM jsonb_array_elements(p_items) LOOP
    v_product := (v_item->>'product_id')::uuid;
    v_qty := (v_item->>'quantity')::numeric;

    SELECT cost_price INTO v_cost
    FROM public.products
    WHERE id = v_product AND organization_id = p_org
    FOR UPDATE;

    IF NOT FOUND
       OR v_cost IS NULL
       OR v_cost < 0
       OR v_qty IS NULL
       OR v_qty <= 0
       OR v_qty <> trunc(v_qty) THEN
      RAISE EXCEPTION 'Invalid product, cost, or whole-unit quantity';
    END IF;

    v_total := v_total + (v_cost * v_qty);
  END LOOP;

  v_number := 'PO-' || upper(substr(replace(gen_random_uuid()::text,'-',''),1,10));

  INSERT INTO public.retail_purchase_orders(
    organization_id, location_id, supplier_id, order_number, total_amount, created_by
  )
  VALUES(p_org, p_location, p_supplier, v_number, v_total, auth.uid())
  RETURNING id INTO v_po;

  FOR v_item IN SELECT value FROM jsonb_array_elements(p_items) LOOP
    v_product := (v_item->>'product_id')::uuid;
    v_qty := (v_item->>'quantity')::numeric;

    SELECT cost_price INTO v_cost
    FROM public.products
    WHERE id = v_product AND organization_id = p_org;

    INSERT INTO public.retail_purchase_order_items(
      purchase_order_id, product_id, quantity, unit_cost
    )
    VALUES(v_po, v_product, v_qty, v_cost);
  END LOOP;

  RETURN QUERY SELECT v_po, v_total;
END;
$function$;
