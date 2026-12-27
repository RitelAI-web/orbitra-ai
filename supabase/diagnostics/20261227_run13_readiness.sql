-- ORBITRA run 13: read-only production readiness snapshot.
-- Run against Supabase project drkfrxudxepyyomlqmxh. No data is modified.

-- 1) Academy coverage and audit distribution.
select 'chapters' as metric, count(*)::bigint as value
from public.retail_course_chapters
union all
select 'quality_audits', count(*)::bigint
from public.retail_course_chapter_quality_audit;

select semantic_status, count(*)::bigint as chapters
from public.retail_course_chapter_quality_audit
group by semantic_status
order by semantic_status;

-- 2) Transactional evidence. Zero rows means no production transaction
-- has yet demonstrated the full POS/simulator accounting path.
select 'sales' as table_name, count(*)::bigint as rows from public.sales
union all select 'sale_items', count(*)::bigint from public.sale_items
union all select 'inventory_movements', count(*)::bigint from public.inventory_movements
union all select 'retail_ledger_journals', count(*)::bigint from public.retail_ledger_journals
union all select 'retail_ledger_entries', count(*)::bigint from public.retail_ledger_entries
union all select 'simulations', count(*)::bigint from public.simulations
union all select 'simulation_transactions', count(*)::bigint from public.simulation_transactions
order by table_name;

-- 3) RLS and policy coverage for the core transactional tables.
select c.relname as table_name,
       c.relrowsecurity as rls_enabled,
       count(p.policyname)::bigint as policy_count
from pg_class c
join pg_namespace n on n.oid = c.relnamespace
left join pg_policies p
  on p.schemaname = n.nspname and p.tablename = c.relname
where n.nspname = 'public'
  and c.relname in ('sales','sale_items','inventory_movements',
                    'retail_ledger_journals','retail_ledger_entries',
                    'simulations','simulation_transactions')
group by c.relname, c.relrowsecurity
order by c.relname;

-- 4) RPC presence only; this does not prove an authenticated end-to-end call.
select p.proname as rpc_name,
       has_function_privilege('authenticated', p.oid, 'EXECUTE') as authenticated_can_execute
from pg_proc p
join pg_namespace n on n.oid = p.pronamespace
where n.nspname = 'public'
  and p.proname in ('complete_retail_sale','apply_simulation_transaction')
order by p.proname;
