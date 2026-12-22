-- Pin execution rights to signed-in clients for the current transaction RPC signatures.
-- Earlier hardening covered obsolete four-argument overloads; these are the live five/eight-argument APIs.
ALTER FUNCTION public.complete_retail_sale(uuid, uuid, jsonb, text, text)
  SET search_path = pg_catalog, public, private, pg_temp;
ALTER FUNCTION private.complete_retail_sale(uuid, uuid, jsonb, text, text)
  SET search_path = pg_catalog, public, private, pg_temp;
ALTER FUNCTION public.apply_simulation_transaction(uuid, text, numeric, text, numeric, uuid, numeric, text)
  SET search_path = pg_catalog, public, private, pg_temp;
ALTER FUNCTION private.apply_simulation_transaction(uuid, text, numeric, text, numeric, uuid, numeric, text)
  SET search_path = pg_catalog, public, private, pg_temp;

REVOKE ALL ON FUNCTION public.complete_retail_sale(uuid, uuid, jsonb, text, text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.complete_retail_sale(uuid, uuid, jsonb, text, text) TO authenticated;
REVOKE ALL ON FUNCTION private.complete_retail_sale(uuid, uuid, jsonb, text, text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION private.complete_retail_sale(uuid, uuid, jsonb, text, text) TO authenticated;

REVOKE ALL ON FUNCTION public.apply_simulation_transaction(uuid, text, numeric, text, numeric, uuid, numeric, text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.apply_simulation_transaction(uuid, text, numeric, text, numeric, uuid, numeric, text) TO authenticated;
REVOKE ALL ON FUNCTION private.apply_simulation_transaction(uuid, text, numeric, text, numeric, uuid, numeric, text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION private.apply_simulation_transaction(uuid, text, numeric, text, numeric, uuid, numeric, text) TO authenticated;
