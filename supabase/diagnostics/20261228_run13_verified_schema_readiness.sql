-- ORBITRA production readiness snapshot (read-only)
-- Run against Supabase project drkfrxudxepyyomlqmxh.
-- This script deliberately does not mutate business or academic data.

select 'retail_course_chapters' as relation_name, count(*)::bigint as row_count
from public.retail_course_chapters
union all select 'retail_course_chapter_quality_audit', count(*)::bigint
from public.retail_course_chapter_quality_audit
union all select 'sales', count(*)::bigint from public.sales
union all select 'sale_items', count(*)::bigint from public.sale_items
union all select 'inventory_movements', count(*)::bigint from public.inventory_movements
union all select 'retail_ledger_journals', count(*)::bigint from public.retail_ledger_journals
union all select 'retail_ledger_entries', count(*)::bigint from public.retail_ledger_entries
union all select 'simulation_ledger_journals', count(*)::bigint from public.simulation_ledger_journals
union all select 'simulation_ledger_entries', count(*)::bigint from public.simulation_ledger_entries
order by relation_name;

select semantic_status, count(*)::bigint as chapter_count
from public.retail_course_chapter_quality_audit
group by semantic_status
order by semantic_status;

select count(*)::bigint as chapter_count,
       count(*) filter (where title is null or btrim(title) = '')::bigint as empty_titles,
       count(*) filter (where length(coalesce(content, '')) < 2500)::bigint as short_content
from public.retail_course_chapters;

select c.relname as table_name, c.relrowsecurity as rls_enabled,
       c.relforcerowsecurity as force_rls
from pg_class c
join pg_namespace n on n.oid = c.relnamespace
where n.nspname = 'public'
  and c.relname in ('organizations','memberships','locations','products',
    'sales','sale_items','inventory_movements','retail_ledger_journals',
    'retail_ledger_entries','simulations','simulation_transactions',
    'retail_course_chapters','retail_course_chapter_quality_audit')
order by c.relname;
