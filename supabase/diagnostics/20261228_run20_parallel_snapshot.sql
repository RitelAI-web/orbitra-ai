-- ORBITRA parallel readiness snapshot (read-only)
-- Project: drkfrxudxepyyomlqmxh
-- Run each SELECT independently in the Supabase SQL editor.

select semantic_status, count(*) as chapter_count
from public.retail_course_chapter_quality_audit
group by semantic_status
order by semantic_status;

select
  (select count(*) from public.retail_course_chapters) as academy_chapters,
  (select count(*) from public.sales) as sales,
  (select count(*) from public.sale_items) as sale_items,
  (select count(*) from public.inventory_movements) as inventory_movements,
  (select count(*) from public.retail_ledger_journals) as ledger_journals,
  (select count(*) from public.retail_ledger_entries) as ledger_entries;

select c.relname as table_name, c.relrowsecurity as rls_enabled,
       c.relforcerowsecurity as force_rls
from pg_class c
join pg_namespace n on n.oid = c.relnamespace
where n.nspname = 'public'
  and c.relname in (
    'organizations','memberships','locations','products','sales','sale_items',
    'inventory_movements','retail_ledger_journals','retail_ledger_entries',
    'retail_course_chapters','retail_course_chapter_quality_audit'
  )
order by c.relname;
