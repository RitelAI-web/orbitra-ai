-- Backfill missing semantic-review queue rows without approving any chapter.
-- Safe to rerun: chapter_id is the audit key and existing review decisions are preserved.
INSERT INTO public.retail_course_chapter_quality_status (chapter_id, semantic_status, audited_at)
SELECT chapter.id, 'pending', now()
FROM public.retail_course_chapters AS chapter
WHERE NOT EXISTS (
  SELECT 1
  FROM public.retail_course_chapter_quality_status AS status
  WHERE status.chapter_id = chapter.id
);
