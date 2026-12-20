-- Keep privileged transaction RPCs callable only by authenticated clients.
-- Each function performs its own auth.uid() and organization-role checks;
-- SECURITY DEFINER is retained because the operation must be atomic across RLS tables.
ALTER FUNCTION public.complete_retail_sale(uuid, uuid, jsonb, text)
  SET search_path = pg_catalog, public, private, pg_temp;
ALTER FUNCTION public.create_retail_purchase_order(uuid, uuid, uuid, jsonb)
  SET search_path = pg_catalog, public, private, pg_temp;
ALTER FUNCTION public.receive_retail_purchase_order(uuid)
  SET search_path = pg_catalog, public, private, pg_temp;

REVOKE ALL ON FUNCTION public.complete_retail_sale(uuid, uuid, jsonb, text) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.complete_retail_sale(uuid, uuid, jsonb, text) FROM anon;
GRANT EXECUTE ON FUNCTION public.complete_retail_sale(uuid, uuid, jsonb, text) TO authenticated;

REVOKE ALL ON FUNCTION public.create_retail_purchase_order(uuid, uuid, uuid, jsonb) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.create_retail_purchase_order(uuid, uuid, uuid, jsonb) FROM anon;
GRANT EXECUTE ON FUNCTION public.create_retail_purchase_order(uuid, uuid, uuid, jsonb) TO authenticated;

REVOKE ALL ON FUNCTION public.receive_retail_purchase_order(uuid) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.receive_retail_purchase_order(uuid) FROM anon;
GRANT EXECUTE ON FUNCTION public.receive_retail_purchase_order(uuid) TO authenticated;
