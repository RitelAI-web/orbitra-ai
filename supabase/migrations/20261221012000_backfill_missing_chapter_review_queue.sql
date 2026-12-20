-- Verify that every published chapter is represented in the semantic review view.
-- The view intentionally excludes unpublished chapters; never insert into the view.
DO $$
DECLARE
  published_count bigint;
  reviewed_count bigint;
BEGIN
  SELECT count(*) INTO published_count
  FROM public.retail_course_chapters
  WHERE publication_status = 'published';

  SELECT count(*) INTO reviewed_count
  FROM public.retail_course_chapter_quality_status;

  IF published_count <> reviewed_count THEN
    RAISE EXCEPTION 'Published chapter review coverage mismatch: published %, review rows %',
      published_count, reviewed_count;
  END IF;
END;
$$;
