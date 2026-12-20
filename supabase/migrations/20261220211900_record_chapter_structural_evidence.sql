-- Record measurable structural evidence for every chapter without granting semantic approval.
UPDATE public.retail_course_chapter_quality_audit AS audit
SET structural_checks = jsonb_build_object(
  'checked_at', now(),
  'content_characters', char_length(chapter.content),
  'has_title', coalesce(length(trim(chapter.title)) > 0, false),
  'has_learning_objectives', jsonb_typeof(chapter.learning_objectives) = 'array'
    AND jsonb_array_length(chapter.learning_objectives) > 0,
  'learning_objective_count', CASE WHEN jsonb_typeof(chapter.learning_objectives) = 'array'
    THEN jsonb_array_length(chapter.learning_objectives) ELSE 0 END,
  'key_term_count', CASE WHEN jsonb_typeof(chapter.key_terms) = 'array'
    THEN jsonb_array_length(chapter.key_terms) ELSE 0 END,
  'has_case_study', chapter.case_study IS NOT NULL AND chapter.case_study <> 'null'::jsonb,
  'exercise_count', CASE WHEN jsonb_typeof(chapter.exercises) = 'array'
    THEN jsonb_array_length(chapter.exercises) ELSE 0 END,
  'has_simulation', chapter.simulation IS NOT NULL AND chapter.simulation <> 'null'::jsonb,
  'has_visualization', chapter.visualization IS NOT NULL AND chapter.visualization <> 'null'::jsonb,
  'publication_status', chapter.publication_status,
  'semantic_review_required', true
) || jsonb_build_object('structural_evidence_only', true),
updated_at = now()
FROM public.retail_course_chapters AS chapter
WHERE chapter.id = audit.chapter_id;
