-- ORBITRA parallel production readiness diagnostics (read-only).
-- Run against Supabase project drkfrxudxepyyomlqmxh.
-- No data, policy, subscription, or audit status is modified.

-- 1) Academy quality signals by semantic review state.
select
  a.semantic_status,
  count(*)::int as chapter_count,
  count(*) filter (where length(trim(ch.content)) < 2500)::int as short_content,
  count(*) filter (where jsonb_typeof(ch.learning_objectives) <> 'array'
    or jsonb_array_length(case when jsonb_typeof(ch.learning_objectives)='array' then ch.learning_objectives else '[]'::jsonb end)=0)::int as missing_objectives,
  count(*) filter (where jsonb_typeof(ch.exercises) <> 'array'
    or jsonb_array_length(case when jsonb_typeof(ch.exercises)='array' then ch.exercises else '[]'::jsonb end)=0)::int as missing_exercises,
  count(*) filter (where ch.visualization is null or ch.visualization='null'::jsonb)::int as missing_visualization
from public.retail_course_chapter_quality_audit a
join public.retail_course_chapters ch on ch.id=a.chapter_id
group by a.semantic_status
order by a.semantic_status;

-- 2) Exact duplicate lesson bodies; semantic similarity still requires human review.
select count(*)::int as duplicate_body_groups,
       coalesce(sum(group_size - 1),0)::int as extra_duplicate_rows
from (
  select count(*) as group_size
  from public.retail_course_chapters
  group by md5(coalesce(content,''))
  having count(*) > 1
) duplicates;

-- 3) Subscription state and plan configuration; no entitlement is inferred from UI state.
select s.status, s.plan_code, p.display_name, p.is_active,
       count(*)::int as organizations
from public.retail_organization_subscriptions s
left join public.retail_subscription_plans p on p.code=s.plan_code
group by s.status,s.plan_code,p.display_name,p.is_active
order by s.status,s.plan_code;

-- 4) Retail ledger balance by journal.
select count(*)::int as journals,
       count(*) filter (where totals.debits <> totals.credits)::int as unbalanced_journals
from (
  select j.id,
         coalesce(sum(e.debit),0) as debits,
         coalesce(sum(e.credit),0) as credits
  from public.retail_ledger_journals j
  left join public.retail_ledger_entries e on e.journal_id=j.id
  group by j.id
) totals;

-- 5) Operational volume; zero rows are reported, never backfilled with synthetic transactions.
select 'sales' as area,count(*)::int as rows from public.sales
union all select 'sale_items',count(*)::int from public.sale_items
union all select 'inventory_movements',count(*)::int from public.inventory_movements
union all select 'retail_ledger_journals',count(*)::int from public.retail_ledger_journals
union all select 'retail_ledger_entries',count(*)::int from public.retail_ledger_entries
union all select 'simulation_transactions',count(*)::int from public.simulation_transactions;

-- 6) Tenant boundary posture: RLS enabled, FORCE RLS and policy counts.
select c.relname as table_name,
       c.relrowsecurity as rls_enabled,
       c.relforcerowsecurity as force_rls,
       count(p.policyname)::int as policy_count
from pg_class c
join pg_namespace n on n.oid=c.relnamespace
left join pg_policies p on p.schemaname=n.nspname and p.tablename=c.relname
where n.nspname='public'
  and c.relname in ('organizations','memberships','locations','products','sales',
    'sale_items','inventory_movements','retail_ledger_journals',
    'retail_ledger_entries','simulations','simulation_transactions',
    'retail_organization_subscriptions')
group by c.relname,c.relrowsecurity,c.relforcerowsecurity
order by c.relname;
