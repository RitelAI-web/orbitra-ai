-- ORBITRA run 14: read-only Academy content depth and review coverage profile.
-- Run only against Supabase project drkfrxudxepyyomlqmxh. Does not change audit status.

select
  count(*)::bigint as chapter_count,
  count(*) filter (where nullif(btrim(title), '') is null)::bigint as blank_titles,
  count(*) filter (where length(btrim(coalesce(content, ''))) < 2500)::bigint as short_content_under_2500,
  min(length(btrim(coalesce(content, '')))) as min_content_chars,
  round(avg(length(btrim(coalesce(content, '')))))::bigint as avg_content_chars,
  max(length(btrim(coalesce(content, '')))) as max_content_chars,
  count(*) filter (
    where coalesce(jsonb_typeof(learning_objectives), 'null') <> 'array'
       or jsonb_array_length(case when jsonb_typeof(learning_objectives) = 'array' then learning_objectives else '[]'::jsonb end) = 0
  )::bigint as missing_objectives,
  count(*) filter (where case_study is null or case_study = '{}'::jsonb or case_study = '[]'::jsonb)::bigint as missing_case_study,
  count(*) filter (where exercises is null or exercises = '[]'::jsonb or exercises = '{}'::jsonb)::bigint as missing_exercises,
  count(*) filter (where simulation is null or simulation = '{}'::jsonb or simulation = '[]'::jsonb)::bigint as missing_simulation,
  count(*) filter (where visualization is null or visualization = '{}'::jsonb or visualization = '[]'::jsonb)::bigint as missing_visualization
from public.retail_course_chapters;

select
  semantic_status,
  count(*)::bigint as chapters,
  count(*) filter (where audited_at is not null)::bigint as timestamped_reviews,
  count(*) filter (where nullif(btrim(reviewer_notes), '') is not null)::bigint as reviewer_notes_present
from public.retail_course_chapter_quality_audit
group by semantic_status
order by semantic_status;

-- Small title sample for human review; content itself remains in the secured database.
select chapter_number, title, length(content) as content_chars,
       jsonb_typeof(visualization) as visualization_type,
       jsonb_typeof(exercises) as exercises_type
from public.retail_course_chapters
order by document_id, chapter_number
limit 24;
