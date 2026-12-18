-- Format the appended HR practice sections as real Markdown headings for LearningCenter.
update public.retail_course_chapters
set content = regexp_replace(
  content,
  E'\\*\\*Praktikum terarah — ([^*]+)\\.\\*\\*',
  E'## Praktikum terarah — \\1',
  'g'
),
updated_at=now()
where document_id='aa8713ed-eb28-4898-9ca2-7ecaf4b55027'
  and content like '%**Praktikum terarah —%';
