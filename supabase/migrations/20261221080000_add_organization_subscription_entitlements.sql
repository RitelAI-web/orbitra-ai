CREATE TABLE IF NOT EXISTS public.retail_subscription_plans (
  code text PRIMARY KEY,
  display_name text NOT NULL,
  max_locations integer CHECK (max_locations IS NULL OR max_locations > 0),
  features jsonb NOT NULL DEFAULT '{}'::jsonb,
  is_active boolean NOT NULL DEFAULT true,
  created_at timestamptz NOT NULL DEFAULT now()
);

INSERT INTO public.retail_subscription_plans(code,display_name,max_locations,features,is_active)
VALUES
('free','Free',1,'{"academy":true,"basic_pos":true,"inventory":true,"procurement":true,"finance_basic":true,"simulator_basic":true,"advanced_analytics":false,"ai_workspace":false,"simulator_3d":false,"multi_location":false,"customer_marketing":false,"team_advanced":false}'::jsonb,true),
('pro','Pro',5,'{"academy":true,"basic_pos":true,"inventory":true,"procurement":true,"finance_basic":true,"simulator_basic":true,"advanced_analytics":true,"ai_workspace":true,"simulator_3d":true,"multi_location":true,"customer_marketing":true,"team_advanced":false}'::jsonb,true),
('enterprise','Enterprise',NULL,'{"academy":true,"basic_pos":true,"inventory":true,"procurement":true,"finance_basic":true,"simulator_basic":true,"advanced_analytics":true,"ai_workspace":true,"simulator_3d":true,"multi_location":true,"customer_marketing":true,"team_advanced":true}'::jsonb,true)
ON CONFLICT (code) DO UPDATE SET
  display_name=EXCLUDED.display_name,
  max_locations=EXCLUDED.max_locations,
  features=EXCLUDED.features,
  is_active=EXCLUDED.is_active;

CREATE TABLE IF NOT EXISTS public.retail_organization_subscriptions (
  organization_id uuid PRIMARY KEY REFERENCES public.organizations(id) ON DELETE CASCADE,
  plan_code text NOT NULL DEFAULT 'free' REFERENCES public.retail_subscription_plans(code),
  status text NOT NULL DEFAULT 'active' CHECK (status IN ('active','trialing','past_due','canceled','suspended')),
  current_period_start timestamptz NOT NULL DEFAULT now(),
  current_period_end timestamptz,
  provider text,
  external_subscription_id text,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

INSERT INTO public.retail_organization_subscriptions(organization_id,plan_code,status)
SELECT o.id,'free','active'
FROM public.organizations o
ON CONFLICT (organization_id) DO NOTHING;

ALTER TABLE public.retail_subscription_plans ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.retail_organization_subscriptions ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS retail_subscription_plans_authenticated_read ON public.retail_subscription_plans;
CREATE POLICY retail_subscription_plans_authenticated_read
  ON public.retail_subscription_plans FOR SELECT TO authenticated USING (is_active);

DROP POLICY IF EXISTS retail_org_subscription_member_read ON public.retail_organization_subscriptions;
CREATE POLICY retail_org_subscription_member_read
  ON public.retail_organization_subscriptions FOR SELECT TO authenticated
  USING (private.is_org_member(organization_id));

REVOKE ALL ON public.retail_subscription_plans FROM anon, authenticated;
REVOKE ALL ON public.retail_organization_subscriptions FROM anon, authenticated;
GRANT SELECT ON public.retail_subscription_plans TO authenticated;
GRANT SELECT ON public.retail_organization_subscriptions TO authenticated;

CREATE OR REPLACE VIEW public.retail_organization_entitlements
WITH (security_invoker=true, security_barrier=true)
AS
SELECT s.organization_id,s.plan_code,p.display_name AS plan_name,s.status,
       s.current_period_start,s.current_period_end,p.max_locations,p.features
FROM public.retail_organization_subscriptions s
JOIN public.retail_subscription_plans p ON p.code=s.plan_code
WHERE p.is_active;

GRANT SELECT ON public.retail_organization_entitlements TO authenticated;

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

DROP TRIGGER IF EXISTS locations_enforce_subscription_limit ON public.locations;
CREATE TRIGGER locations_enforce_subscription_limit
BEFORE INSERT OR UPDATE OF organization_id ON public.locations
FOR EACH ROW EXECUTE FUNCTION private.enforce_location_subscription_limit();

REVOKE ALL ON FUNCTION private.has_org_feature(uuid,text) FROM PUBLIC,anon,authenticated;
REVOKE ALL ON FUNCTION private.enforce_location_subscription_limit() FROM PUBLIC,anon,authenticated;

COMMENT ON TABLE public.retail_organization_subscriptions IS
  'Organization subscription state. Authenticated members can read only; plan changes are performed by trusted billing/admin backend, never by client-side writes.';
COMMENT ON FUNCTION private.has_org_feature(uuid,text) IS
  'Internal feature entitlement check for an authenticated organization member; defaults to Free when subscription is absent or expired.';
