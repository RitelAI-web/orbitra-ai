CREATE OR REPLACE FUNCTION private.create_default_retail_subscription()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $function$
BEGIN
  INSERT INTO public.retail_organization_subscriptions(organization_id,plan_code,status)
  VALUES(NEW.id,'free','active')
  ON CONFLICT (organization_id) DO NOTHING;
  RETURN NEW;
END;
$function$;

DROP TRIGGER IF EXISTS organizations_create_default_retail_subscription ON public.organizations;
CREATE TRIGGER organizations_create_default_retail_subscription
AFTER INSERT ON public.organizations
FOR EACH ROW EXECUTE FUNCTION private.create_default_retail_subscription();

REVOKE ALL ON FUNCTION private.create_default_retail_subscription() FROM PUBLIC,anon,authenticated;
