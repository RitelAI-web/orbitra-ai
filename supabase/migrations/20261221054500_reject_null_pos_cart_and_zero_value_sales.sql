-- A SQL NULL cart previously made the combined OR expression evaluate to NULL,
-- allowing a zero-value sale to be inserted. Validate the JSON type first.
CREATE OR REPLACE FUNCTION public.complete_retail_sale(
  p_organization_id uuid,
  p_location_id uuid,
  p_items jsonb,
  p_receipt_number text DEFAULT NULL
)
RETURNS TABLE(sale_id uuid, total_amount numeric)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public, private, pg_temp
AS $function$
DECLARE
  v_sale uuid;
  v_total numeric := 0;
  v_item record;
  v_price numeric;
  v_stock numeric;
  v_line numeric;
  v_name text;
BEGIN
  IF auth.uid() IS NULL THEN
    RAISE EXCEPTION 'Authentication required';
  END IF;

  IF NOT private.has_org_role(
    p_organization_id,
    ARRAY['owner','admin','manager','staff']::public.member_role[]
  ) THEN
    RAISE EXCEPTION 'Access denied';
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM public.locations l
    WHERE l.id = p_location_id AND l.organization_id = p_organization_id
  ) THEN
    RAISE EXCEPTION 'Invalid store location';
  END IF;

  IF p_items IS NULL OR jsonb_typeof(p_items) IS DISTINCT FROM 'array' THEN
    RAISE EXCEPTION 'Cart must be a JSON array';
  END IF;
  IF jsonb_array_length(p_items) = 0 OR jsonb_array_length(p_items) > 100 THEN
    RAISE EXCEPTION 'Cart must contain 1 to 100 items';
  END IF;

  IF EXISTS (
    SELECT 1 FROM jsonb_array_elements(p_items) e
    WHERE jsonb_typeof(e.value) IS DISTINCT FROM 'object'
       OR coalesce(e.value->>'product_id','') !~* '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'
       OR coalesce(e.value->>'quantity','') !~ '^([1-9][0-9]*)([.]0+)?$'
  ) THEN
    RAISE EXCEPTION 'Each cart item requires a valid product and positive whole-unit quantity';
  END IF;

  -- Aggregate duplicate product lines before stock validation to prevent overselling.
  FOR v_item IN
    SELECT (e.value->>'product_id')::uuid AS product_id,
           sum((e.value->>'quantity')::numeric) AS quantity
    FROM jsonb_array_elements(p_items) e
    GROUP BY (e.value->>'product_id')::uuid
    ORDER BY (e.value->>'product_id')::uuid
  LOOP
    SELECT p.selling_price,p.name INTO v_price,v_name
    FROM public.products p
    WHERE p.id=v_item.product_id AND p.organization_id=p_organization_id
    FOR UPDATE;
    IF NOT FOUND THEN RAISE EXCEPTION 'Product not found'; END IF;

    SELECT coalesce(sum(im.quantity_change),0) INTO v_stock
    FROM public.inventory_movements im
    WHERE im.product_id=v_item.product_id
      AND im.location_id=p_location_id
      AND im.organization_id=p_organization_id;
    IF v_stock < v_item.quantity THEN
      RAISE EXCEPTION 'Insufficient stock for % (available %, requested %)',v_name,v_stock,v_item.quantity;
    END IF;

    v_line := v_price * v_item.quantity;
    IF v_line <= 0 THEN RAISE EXCEPTION 'Calculated transaction amount must be greater than zero'; END IF;
    v_total := v_total + v_line;
  END LOOP;

  IF v_total <= 0 THEN RAISE EXCEPTION 'Sale total must be greater than zero'; END IF;

  INSERT INTO public.sales(organization_id,location_id,receipt_number,total_amount,created_by)
  VALUES(
    p_organization_id,
    p_location_id,
    coalesce(nullif(p_receipt_number,''),'ORB-'||upper(substr(replace(gen_random_uuid()::text,'-',''),1,10))),
    v_total,
    auth.uid()
  )
  RETURNING id INTO v_sale;

  FOR v_item IN
    SELECT (e.value->>'product_id')::uuid AS product_id,
           sum((e.value->>'quantity')::numeric) AS quantity
    FROM jsonb_array_elements(p_items) e
    GROUP BY (e.value->>'product_id')::uuid
    ORDER BY (e.value->>'product_id')::uuid
  LOOP
    SELECT p.selling_price,p.name INTO v_price,v_name
    FROM public.products p
    WHERE p.id=v_item.product_id AND p.organization_id=p_organization_id;
    v_line := v_price * v_item.quantity;

    INSERT INTO public.sale_items(sale_id,product_id,quantity,unit_price,line_total)
    VALUES(v_sale,v_item.product_id,v_item.quantity,v_price,v_line);

    INSERT INTO public.inventory_movements(
      organization_id,location_id,product_id,quantity_change,reason,reference,created_by
    )
    VALUES(
      p_organization_id,p_location_id,v_item.product_id,-v_item.quantity,
      'Penjualan POS',v_sale::text,auth.uid()
    );
  END LOOP;

  RETURN QUERY SELECT v_sale,v_total;
END;
$function$;

REVOKE ALL ON FUNCTION public.complete_retail_sale(uuid, uuid, jsonb, text) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.complete_retail_sale(uuid, uuid, jsonb, text) FROM anon;
GRANT EXECUTE ON FUNCTION public.complete_retail_sale(uuid, uuid, jsonb, text) TO authenticated;
