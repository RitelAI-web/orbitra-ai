-- Add covering indexes for the three foreign keys reported by Supabase performance advisors.
-- These indexes support joins and parent-row maintenance without changing access semantics.
create index if not exists retail_ledger_journals_created_by_idx
  on public.retail_ledger_journals (created_by);
create index if not exists retail_ledger_journals_location_id_idx
  on public.retail_ledger_journals (location_id);
create index if not exists retail_organization_subscriptions_plan_code_idx
  on public.retail_organization_subscriptions (plan_code);
