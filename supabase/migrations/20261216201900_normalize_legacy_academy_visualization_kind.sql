-- Canonicalize legacy Akademi visualization metadata.
-- LearningCenter currently accepts both visualization.kind and visualization.type.
-- 19 existing records used only kind; copy that supported value into type for a
-- consistent payload contract without removing kind or changing the rendered diagram.
update public.retail_course_chapters
set visualization = jsonb_set(visualization, '{type}', visualization->'kind', true),
    updated_at = now()
where visualization->>'type' is null
  and visualization->>'kind' in ('process_flow','dashboard','customer_journey','fishbone');

comment on column public.retail_course_chapters.visualization is
'Chapter-specific JSON visualization. Legacy kind values are retained and mirrored to type for a consistent contract.';
