-- ORBITRA parallel readiness diagnostics — 2026-12-28
-- Read-only. Run against Supabase project drkfrxudxepyyomlqmxh.
-- No audit status, business data, or policy is modified.

-- 1) Semantic review status (actual column: semantic_status).
select semantic_status,
       count(*)::bigint as chapter_count,
       count(*) filter (where audited_at is not null)::bigint as timestamped_count
from public.retail_course_chapter_quality_audit
group by semantic_status
order by semantic_status;

-- 2) Content shape only; these checks do not certify academic correctness.
select count(*) filter (where nullif(trim(title), '') is null) as blank_titles,
       count(*) filter (where length(trim(content)) < 2500) as short_content,
       count(*) filter (where jsonb_typeof(visualization) is distinct from 'object') as invalid_visualization_shape,
       count(*) filter (where jsonb_typeof(case_study) is distinct from 'object') as invalid_case_shape,
       count(*) filter (where jsonb_typeof(exercises) is distinct from 'array') as invalid_exercises_shape
from public.retail_course_chapters;

-- 3) Renderer distribution; review kind values against LearningCenter.tsx.
select coalesce(visualization->>'kind', visualization->>'type', '(missing)') as renderer_kind,
       count(*)::bigint as chapter_count
from public.retail_course_chapters
group by 1
order by 2 desc, 1;

-- 4) Ledger integrity. Zero rows means no unbalanced posted journal was found.
select j.id as journal_id,
       coalesce(sum(e.debit), 0) as debit_total,
       coalesce(sum(e.credit), 0) as credit_total
from public.retail_ledger_journals j
left join public.retail_ledger_entries e on e.journal_id = j.id
group by j.id
having abs(coalesce(sum(e.debit), 0) - coalesce(sum(e.credit), 0)) > 0.01;

-- 5) Tenant table RLS flags; FORCE RLS remains a separate security decision.
select c.relname as table_name,
       c.relrowsecurity as rls_enabled,
       c.relforcerowsecurity as force_rls
from pg_class c
join pg_namespace n on n.oid = c.relnamespace
where n.nspname = 'public'
  and c.relname in ('organizations','memberships','locations','products',
                    'sales','sale_items','inventory_movements',
                    'retail_ledger_journals','retail_ledger_entries',
                    'simulations','simulation_transactions')
order by c.relname;

-- 6) Business transaction counts; zero is absence of transaction evidence,
-- not proof that the end-to-end flow passed.
select 'sales' as entity, count(*)::bigint as row_count from public.sales
union all select 'inventory_movements', count(*) from public.inventory_movements
union all select 'ledger_journals', count(*) from public.retail_ledger_journals
union all select 'ledger_entries', count(*) from public.retail_ledger_entries;
