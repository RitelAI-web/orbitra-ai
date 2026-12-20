-- Make the learner status view SECURITY INVOKER and grant only the three
-- non-sensitive columns needed by the learning UI.
DROP POLICY IF EXISTS retail_course_chapter_quality_status_read_published
  ON public.retail_course_chapter_quality_audit;

CREATE POLICY retail_course_chapter_quality_status_read_published
ON public.retail_course_chapter_quality_audit
FOR SELECT
TO authenticated
USING (
  EXISTS (
    SELECT 1
    FROM public.retail_course_chapters AS chapter
    WHERE chapter.id = retail_course_chapter_quality_audit.chapter_id
      AND chapter.publication_status = 'published'
  )
);

GRANT SELECT (chapter_id, semantic_status, audited_at)
ON public.retail_course_chapter_quality_audit
TO authenticated;

CREATE OR REPLACE VIEW public.retail_course_chapter_quality_status
WITH (security_invoker = true, security_barrier = true)
AS
SELECT qa.chapter_id, qa.semantic_status, qa.audited_at
FROM public.retail_course_chapter_quality_audit AS qa
JOIN public.retail_course_chapters AS chapter
  ON chapter.id = qa.chapter_id
WHERE chapter.publication_status = 'published';

REVOKE ALL ON TABLE public.retail_course_chapter_quality_status FROM anon, authenticated;
GRANT SELECT ON TABLE public.retail_course_chapter_quality_status TO authenticated;
