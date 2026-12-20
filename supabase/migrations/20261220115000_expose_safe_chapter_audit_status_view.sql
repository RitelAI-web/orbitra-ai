-- Expose only the minimal audit status needed by learners.
-- Reviewer notes and structural evidence remain inaccessible to authenticated clients.
CREATE OR REPLACE VIEW public.retail_course_chapter_quality_status
WITH (security_barrier = true)
AS
SELECT qa.chapter_id, qa.semantic_status, qa.audited_at
FROM public.retail_course_chapter_quality_audit AS qa
JOIN public.retail_course_chapters AS chapter
  ON chapter.id = qa.chapter_id
WHERE chapter.publication_status = 'published';

REVOKE ALL ON TABLE public.retail_course_chapter_quality_audit FROM anon, authenticated;
REVOKE ALL ON TABLE public.retail_course_chapter_quality_status FROM anon, authenticated;
GRANT SELECT ON TABLE public.retail_course_chapter_quality_status TO authenticated;
