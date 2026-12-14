-- Durable per-chapter quality audit ledger for the 54 x 16 ORBITRA curriculum.
-- This migration intentionally does not rewrite course content. Automated flags are
-- triage signals only; semantic_status remains pending until a human/content review passes.
create table if not exists public.retail_course_chapter_quality_audit (
  chapter_id uuid primary key references public.retail_course_chapters(id) on delete cascade,
  audit_version integer not null default 1,
  structural_checks jsonb not null default '{}'::jsonb,
  semantic_status text not null default 'pending'
    check (semantic_status in ('pending','pass','needs_revision','blocked_source')),
  reviewer_notes text,
  audited_at timestamptz,
  updated_at timestamptz not null default now()
);

alter table public.retail_course_chapter_quality_audit enable row level security;

insert into public.retail_course_chapter_quality_audit
  (chapter_id, structural_checks, semantic_status, updated_at)
select
  c.id,
  jsonb_build_object(
    'title_present', coalesce(length(trim(c.title)), 0) > 0,
    'content_present', coalesce(length(trim(c.content)), 0) > 0,
    'content_word_count', coalesce(array_length(regexp_split_to_array(trim(c.content), '\\s+'), 1), 0),
    'objectives_count', case when jsonb_typeof(c.learning_objectives) = 'array' then jsonb_array_length(c.learning_objectives) else 0 end,
    'key_terms_count', case when jsonb_typeof(c.key_terms) = 'array' then jsonb_array_length(c.key_terms) else 0 end,
    'case_study_type', jsonb_typeof(c.case_study),
    'exercises_type', jsonb_typeof(c.exercises),
    'simulation_type', jsonb_typeof(c.simulation),
    'publication_status', c.publication_status
  ),
  'pending',
  now()
from public.retail_course_chapters c
on conflict (chapter_id) do nothing;
