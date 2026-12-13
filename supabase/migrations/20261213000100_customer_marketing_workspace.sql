-- ORBITRA customer relationship and marketing workspace
-- Additive migration: does not alter existing sales, inventory, or simulator records.

create table if not exists public.retail_customers (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  full_name text not null check (length(btrim(full_name)) between 1 and 160),
  email text,
  phone text,
  segment text not null default 'general',
  lifecycle_stage text not null default 'lead'
    check (lifecycle_stage in ('lead','prospect','active','at_risk','inactive')),
  marketing_consent boolean not null default false,
  notes text,
  created_by uuid not null default auth.uid() references auth.users(id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (id, organization_id)
);

create index if not exists retail_customers_org_created_idx
  on public.retail_customers (organization_id, created_at desc);
create index if not exists retail_customers_org_segment_idx
  on public.retail_customers (organization_id, segment, lifecycle_stage);

create table if not exists public.retail_marketing_campaigns (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  name text not null check (length(btrim(name)) between 1 and 160),
  channel text not null default 'social'
    check (channel in ('social','email','messaging','in_store','marketplace','other')),
  objective text not null default '',
  status text not null default 'draft'
    check (status in ('draft','scheduled','active','completed','paused')),
  budget numeric(14,2) not null default 0 check (budget >= 0),
  spent numeric(14,2) not null default 0 check (spent >= 0 and spent <= budget),
  starts_at timestamptz,
  ends_at timestamptz,
  created_by uuid not null default auth.uid() references auth.users(id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists retail_marketing_campaigns_org_created_idx
  on public.retail_marketing_campaigns (organization_id, created_at desc);

create table if not exists public.retail_customer_interactions (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  customer_id uuid not null,
  channel text not null default 'in_store'
    check (channel in ('in_store','phone','email','messaging','social','other')),
  interaction_type text not null default 'note'
    check (interaction_type in ('inquiry','complaint','purchase_followup','service','note')),
  summary text not null check (length(btrim(summary)) between 1 and 2000),
  occurred_at timestamptz not null default now(),
  created_by uuid not null default auth.uid() references auth.users(id),
  created_at timestamptz not null default now(),
  foreign key (customer_id, organization_id)
    references public.retail_customers(id, organization_id) on delete cascade
);

create index if not exists retail_customer_interactions_customer_idx
  on public.retail_customer_interactions (organization_id, customer_id, occurred_at desc);

alter table public.retail_customers enable row level security;
alter table public.retail_marketing_campaigns enable row level security;
alter table public.retail_customer_interactions enable row level security;

drop policy if exists retail_customers_org_read on public.retail_customers;
create policy retail_customers_org_read on public.retail_customers
  for select to authenticated
  using (private.is_org_member(organization_id));

drop policy if exists retail_customers_org_insert on public.retail_customers;
create policy retail_customers_org_insert on public.retail_customers
  for insert to authenticated
  with check (private.has_org_role(organization_id, array['owner','admin','manager','staff']::public.member_role[])
    and created_by = (select auth.uid()));

drop policy if exists retail_customers_org_update on public.retail_customers;
create policy retail_customers_org_update on public.retail_customers
  for update to authenticated
  using (private.has_org_role(organization_id, array['owner','admin','manager','staff']::public.member_role[]))
  with check (private.has_org_role(organization_id, array['owner','admin','manager','staff']::public.member_role[]));

drop policy if exists retail_customers_org_delete on public.retail_customers;
create policy retail_customers_org_delete on public.retail_customers
  for delete to authenticated
  using (private.has_org_role(organization_id, array['owner','admin','manager']::public.member_role[]));

drop policy if exists retail_campaigns_org_read on public.retail_marketing_campaigns;
create policy retail_campaigns_org_read on public.retail_marketing_campaigns
  for select to authenticated
  using (private.is_org_member(organization_id));

drop policy if exists retail_campaigns_org_insert on public.retail_marketing_campaigns;
create policy retail_campaigns_org_insert on public.retail_marketing_campaigns
  for insert to authenticated
  with check (private.has_org_role(organization_id, array['owner','admin','manager']::public.member_role[])
    and created_by = (select auth.uid()));

drop policy if exists retail_campaigns_org_update on public.retail_marketing_campaigns;
create policy retail_campaigns_org_update on public.retail_marketing_campaigns
  for update to authenticated
  using (private.has_org_role(organization_id, array['owner','admin','manager']::public.member_role[]))
  with check (private.has_org_role(organization_id, array['owner','admin','manager']::public.member_role[]));

drop policy if exists retail_campaigns_org_delete on public.retail_marketing_campaigns;
create policy retail_campaigns_org_delete on public.retail_marketing_campaigns
  for delete to authenticated
  using (private.has_org_role(organization_id, array['owner','admin']::public.member_role[]));

drop policy if exists retail_interactions_org_read on public.retail_customer_interactions;
create policy retail_interactions_org_read on public.retail_customer_interactions
  for select to authenticated
  using (private.is_org_member(organization_id));

drop policy if exists retail_interactions_org_insert on public.retail_customer_interactions;
create policy retail_interactions_org_insert on public.retail_customer_interactions
  for insert to authenticated
  with check (private.has_org_role(organization_id, array['owner','admin','manager','staff']::public.member_role[])
    and created_by = (select auth.uid()));

grant select, insert, update, delete on public.retail_customers to authenticated;
grant select, insert, update, delete on public.retail_marketing_campaigns to authenticated;
grant select, insert on public.retail_customer_interactions to authenticated;
