-- Normalize legacy Akademi visualization payloads for the React renderer.
-- The renderer dispatches on visualization.type; 19 legacy records used visualization.kind.
-- Preserve all existing keys and copy the supported kind into type.
update public.retail_course_chapters
set visualization = jsonb_set(visualization, '{type}', visualization->'kind', true),
    updated_at = now()
where visualization->>'type' is null
  and visualization->>'kind' in ('process_flow','dashboard','customer_journey','fishbone');

comment on column public.retail_course_chapters.visualization is
'JSON visualization payload; React renderer dispatches on type. Legacy kind values normalized by migration 20261216201900.';
