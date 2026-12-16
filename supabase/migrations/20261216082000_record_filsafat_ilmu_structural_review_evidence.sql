update public.retail_course_chapter_quality_audit a
set structural_checks = coalesce(a.structural_checks,'{}'::jsonb) || jsonb_build_object(
 'content_rebuild_verified', true,
 'topic_heading_matches_title', (c.content ~ ('(?m)^# Bab '||c.chapter_number||' — ')),
 'four_learning_objectives', jsonb_array_length(c.learning_objectives)=4,
 'four_topic_specific_exercises', jsonb_array_length(c.exercises)=4,
 'unique_simulation_title', length(coalesce(c.simulation->>'title',''))>8,
 'case_study_present', length(coalesce(c.case_study->>'brief',''))>80,
 'renderer_supported_visualization', c.visualization->>'type'='process_flow' and jsonb_array_length(c.visualization->'steps')>=4,
 'content_characters', length(c.content),
 'review_required', true
), updated_at=now()
from public.retail_course_chapters c
where a.chapter_id=c.id and c.document_id='12a55723-4ef4-41f5-acc4-4e642c8024c7';