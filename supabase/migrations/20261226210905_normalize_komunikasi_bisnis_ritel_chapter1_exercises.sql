UPDATE public.retail_course_chapters c
SET exercises = (
  SELECT jsonb_agg(
    CASE
      WHEN jsonb_typeof(e.item) = 'array' AND jsonb_array_length(e.item) >= 4
      THEN jsonb_build_object(
        'type', e.item ->> 0,
        'prompt', e.item ->> 1,
        'answer', e.item ->> 2,
        'explanation', e.item ->> 3
      )
      ELSE e.item
    END
    ORDER BY e.ordinality
  )
  FROM jsonb_array_elements(c.exercises) WITH ORDINALITY AS e(item, ordinality)
)
WHERE c.id = 'b8488ce9-39b4-4e31-9b8e-0e44ff8688b4'
  AND EXISTS (
    SELECT 1
    FROM jsonb_array_elements(c.exercises) AS item
    WHERE jsonb_typeof(item) = 'array'
  );

UPDATE public.retail_course_chapter_quality_audit
SET reviewer_notes = concat_ws(E'\n\n', nullif(reviewer_notes,''), 'CONTENT STRUCTURE REVISION 2026-12-27: Two legacy exercise entries stored as positional arrays were normalized into named type/prompt/answer/explanation objects. No publication or semantic review status was changed. Keep needs_revision until full academic review and rendered UI evidence are complete.'),
    updated_at = now()
WHERE chapter_id = 'b8488ce9-39b4-4e31-9b8e-0e44ff8688b4'
  AND semantic_status = 'needs_revision';