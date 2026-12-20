CREATE OR REPLACE VIEW public.retail_organization_entitlements
WITH (security_invoker=true, security_barrier=true)
AS
SELECT
  s.organization_id,
  CASE
    WHEN s.status IN ('active','trialing')
      AND (s.current_period_end IS NULL OR s.current_period_end>now())
    THEN s.plan_code
    ELSE 'free'
  END AS plan_code,
  p.display_name AS plan_name,
  CASE
    WHEN s.status IN ('active','trialing')
      AND s.current_period_end IS NOT NULL
      AND s.current_period_end<=now()
    THEN 'expired'
    ELSE s.status
  END AS status,
  s.current_period_start,
  s.current_period_end,
  p.max_locations,
  p.features
FROM public.retail_organization_subscriptions s
JOIN public.retail_subscription_plans p
  ON p.code=CASE
    WHEN s.status IN ('active','trialing')
      AND (s.current_period_end IS NULL OR s.current_period_end>now())
    THEN s.plan_code
    ELSE 'free'
  END
WHERE p.is_active;
