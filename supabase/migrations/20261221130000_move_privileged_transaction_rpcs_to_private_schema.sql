GRANT USAGE ON SCHEMA private TO authenticated;

ALTER FUNCTION public.apply_simulation_transaction(uuid,text,numeric,text,numeric,uuid,numeric,text) SET SCHEMA private;
ALTER FUNCTION public.complete_retail_sale(uuid,uuid,jsonb,text,text) SET SCHEMA private;
ALTER FUNCTION public.create_retail_purchase_order(uuid,uuid,uuid,jsonb) SET SCHEMA private;
ALTER FUNCTION public.receive_retail_purchase_order(uuid) SET SCHEMA private;

GRANT EXECUTE ON FUNCTION private.apply_simulation_transaction(uuid,text,numeric,text,numeric,uuid,numeric,text) TO authenticated;
GRANT EXECUTE ON FUNCTION private.complete_retail_sale(uuid,uuid,jsonb,text,text) TO authenticated;
GRANT EXECUTE ON FUNCTION private.create_retail_purchase_order(uuid,uuid,uuid,jsonb) TO authenticated;
GRANT EXECUTE ON FUNCTION private.receive_retail_purchase_order(uuid) TO authenticated;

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
LANGUAGE sql
SECURITY INVOKER
SET search_path = pg_catalog,public,private,pg_temp
AS $function$
  SELECT * FROM private.apply_simulation_transaction(
    p_simulation_id,p_transaction_type,p_amount,p_description,p_quantity,p_product_id,p_tendered_amount,p_payment_method
  );
$function$;

CREATE OR REPLACE FUNCTION public.complete_retail_sale(
  p_organization_id uuid,
  p_location_id uuid,
  p_items jsonb,
  p_receipt_number text DEFAULT NULL,
  p_payment_method text DEFAULT 'cash'
)
RETURNS TABLE(sale_id uuid,total_amount numeric)
LANGUAGE sql
SECURITY INVOKER
SET search_path = pg_catalog,public,private,pg_temp
AS $function$
  SELECT * FROM private.complete_retail_sale(
    p_organization_id,p_location_id,p_items,p_receipt_number,p_payment_method
  );
$function$;

CREATE OR REPLACE FUNCTION public.create_retail_purchase_order(
  p_org uuid,
  p_location uuid,
  p_supplier uuid,
  p_items jsonb
)
RETURNS TABLE(purchase_order_id uuid,total_amount numeric)
LANGUAGE sql
SECURITY INVOKER
SET search_path = pg_catalog,public,private,pg_temp
AS $function$
  SELECT * FROM private.create_retail_purchase_order(p_org,p_location,p_supplier,p_items);
$function$;

CREATE OR REPLACE FUNCTION public.receive_retail_purchase_order(p_purchase_order_id uuid)
RETURNS void
LANGUAGE sql
SECURITY INVOKER
SET search_path = pg_catalog,public,private,pg_temp
AS $function$
  SELECT private.receive_retail_purchase_order(p_purchase_order_id);
$function$;

REVOKE ALL ON FUNCTION public.apply_simulation_transaction(uuid,text,numeric,text,numeric,uuid,numeric,text) FROM PUBLIC,anon;
REVOKE ALL ON FUNCTION public.complete_retail_sale(uuid,uuid,jsonb,text,text) FROM PUBLIC,anon;
REVOKE ALL ON FUNCTION public.create_retail_purchase_order(uuid,uuid,uuid,jsonb) FROM PUBLIC,anon;
REVOKE ALL ON FUNCTION public.receive_retail_purchase_order(uuid) FROM PUBLIC,anon;

GRANT EXECUTE ON FUNCTION public.apply_simulation_transaction(uuid,text,numeric,text,numeric,uuid,numeric,text) TO authenticated;
GRANT EXECUTE ON FUNCTION public.complete_retail_sale(uuid,uuid,jsonb,text,text) TO authenticated;
GRANT EXECUTE ON FUNCTION public.create_retail_purchase_order(uuid,uuid,uuid,jsonb) TO authenticated;
GRANT EXECUTE ON FUNCTION public.receive_retail_purchase_order(uuid) TO authenticated;
