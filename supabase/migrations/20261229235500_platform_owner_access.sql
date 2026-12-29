-- Keep the platform owner distinct from organization owners.
-- Provision the trusted owner account separately in the private allowlist.
CREATE TABLE IF NOT EXISTS private.platform_owners (
  user_id uuid PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  created_at timestamptz NOT NULL DEFAULT now()
);
REVOKE ALL ON TABLE private.platform_owners FROM PUBLIC, anon, authenticated;

CREATE OR REPLACE FUNCTION private.is_platform_owner()
RETURNS boolean
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = ''
AS $function$
  SELECT auth.uid() IS NOT NULL
     AND EXISTS (
       SELECT 1 FROM private.platform_owners po
       WHERE po.user_id = auth.uid()
     );
$function$;
REVOKE ALL ON FUNCTION private.is_platform_owner() FROM PUBLIC, anon, authenticated;

CREATE OR REPLACE FUNCTION public.current_user_is_platform_owner()
RETURNS boolean
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = ''
AS $function$
  SELECT private.is_platform_owner();
$function$;
REVOKE ALL ON FUNCTION public.current_user_is_platform_owner() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.current_user_is_platform_owner() TO authenticated;

CREATE OR REPLACE FUNCTION private.has_org_feature(p_organization_id uuid,p_feature text)
RETURNS boolean
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = ''
AS $function$
DECLARE
  v_features jsonb;
BEGIN
  IF auth.uid() IS NULL OR NOT private.is_org_member(p_organization_id) THEN
    RETURN false;
  END IF;
  IF private.is_platform_owner() THEN
    RETURN true;
  END IF;

  SELECT p.features INTO v_features
  FROM public.retail_organization_subscriptions s
  JOIN public.retail_subscription_plans p ON p.code=s.plan_code
  WHERE s.organization_id=p_organization_id
    AND s.status IN ('active','trialing')
    AND (s.current_period_end IS NULL OR s.current_period_end>now())
    AND p.is_active;

  IF NOT FOUND THEN
    SELECT p.features INTO v_features
    FROM public.retail_subscription_plans p
    WHERE p.code='free' AND p.is_active;
  END IF;

  RETURN coalesce((v_features->>p_feature)::boolean,false);
END;
$function$;
REVOKE ALL ON FUNCTION private.has_org_feature(uuid,text) FROM PUBLIC, anon, authenticated;

CREATE OR REPLACE FUNCTION private.enforce_location_subscription_limit()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $function$
DECLARE
  v_limit integer;
  v_plan text;
  v_count integer;
BEGIN
  IF auth.uid() IS NULL OR NOT private.is_org_member(NEW.organization_id) THEN
    RAISE EXCEPTION 'Organization membership required to add a location';
  END IF;
  IF private.is_platform_owner() THEN
    RETURN NEW;
  END IF;

  SELECT p.max_locations,s.plan_code INTO v_limit,v_plan
  FROM public.retail_organization_subscriptions s
  JOIN public.retail_subscription_plans p ON p.code=s.plan_code
  WHERE s.organization_id=NEW.organization_id
    AND s.status IN ('active','trialing')
    AND (s.current_period_end IS NULL OR s.current_period_end>now())
    AND p.is_active;

  IF NOT FOUND THEN
    SELECT p.max_locations,'free' INTO v_limit,v_plan
    FROM public.retail_subscription_plans p
    WHERE p.code='free';
  END IF;

  IF v_limit IS NOT NULL THEN
    SELECT count(*) INTO v_count
    FROM public.locations l
    WHERE l.organization_id=NEW.organization_id
      AND (TG_OP='INSERT' OR l.id IS DISTINCT FROM NEW.id);
    IF v_count >= v_limit THEN
      RAISE EXCEPTION 'Paket % membatasi cabang menjadi % lokasi. Upgrade paket untuk menambah cabang.',v_plan,v_limit;
    END IF;
  END IF;
  RETURN NEW;
END;
$function$;
REVOKE ALL ON FUNCTION private.enforce_location_subscription_limit() FROM PUBLIC, anon, authenticated;
