-- ORBITRA parallel readiness diagnostics — 2026-12-28
-- Read-only. Run against Supabase project drkfrxudxepyyomlqmxh.
-- Never promotes academic audit statuses or writes production transactions.

-- 1) Academy coverage, content depth, and exact-content duplication.
select
  count(*) as chapter_count,
  count(*) filter (where nullif(btrim(title), '') is null) as blank_titles,
  count(*) filter (where length(coalesce(content, '')) < 2500) as short_content,
  count(distinct md5(coalesce(content, ''))) as distinct_content_bodies,
  count(*) - count(distinct md5(coalesce(content, ''))) as duplicate_body_rows,
  count(*) filter (where jsonb_typeof(visualization) = 'object') as object_visualizations
from public.retail_course_chapters;

-- 2) Visualization family distribution (both supported discriminator keys).
select coalesce(visualization->>'kind', visualization->>'type', '[missing discriminator]') as visualization_kind,
       count(*) as chapters
from public.retail_course_chapters
group by 1
order by chapters desc, visualization_kind;

-- 3) Audit distribution. This query is observational only.
select semantic_status, count(*) as chapters,
       count(*) filter (where audited_at is not null) as timestamped_reviews
from public.retail_course_chapter_quality_audit
group by semantic_status
order by semantic_status;

-- 4) Ledger balance by journal. A balanced journal has equal debit and credit.
select j.id, j.journal_number,
       coalesce(sum(e.debit), 0) as debit_total,
       coalesce(sum(e.credit), 0) as credit_total,
       coalesce(sum(e.debit), 0) - coalesce(sum(e.credit), 0) as difference
from public.retail_ledger_journals j
left join public.retail_ledger_entries e on e.journal_id = j.id
group by j.id, j.journal_number
having coalesce(sum(e.debit), 0) <> coalesce(sum(e.credit), 0)
order by j.created_at desc;

-- 5) RLS status for the critical tenant and transaction tables.
-- The membership table is named "memberships" in the live schema.
select n.nspname as schema_name, c.relname as table_name,
       c.relrowsecurity as rls_enabled, c.relforcerowsecurity as rls_forced
from pg_class c
join pg_namespace n on n.oid = c.relnamespace
where n.nspname = 'public'
  and c.relname in (
    'organizations','memberships','locations','products',
    'sales','sale_items','inventory_movements',
    'retail_ledger_journals','retail_ledger_entries',
    'simulations','simulation_transactions'
  )
order by c.relname;

-- 6) Transaction RPC security posture.
select n.nspname as schema_name, p.proname as function_name,
       pg_get_function_identity_arguments(p.oid) as arguments,
       p.prosecdef as security_definer,
       has_function_privilege('authenticated', p.oid, 'EXECUTE') as authenticated_can_execute
from pg_proc p
join pg_namespace n on n.oid = p.pronamespace
where p.proname in ('complete_retail_sale','apply_simulation_transaction')
order by p.proname;
