-- Repair the opening H1 of every chapter in Semester 1 — Masalah dan Inovasi Ritel.
-- The previous audit metadata showed unrelated course headings despite chapter-specific bodies.
-- Preserve all body text; only normalize the first heading to the chapter's canonical title.
update public.retail_course_chapters c
set content = regexp_replace(
  c.content,
  '^[[:space:]]*# [^\r\n]*',
  '# Bab ' || c.chapter_number::text || ' — ' || c.title,
  ''
),
updated_at = now()
where c.document_id = '092caecb-de1b-4ed6-b7fa-be2ed9343565'::uuid
  and c.content ~ '^[[:space:]]*# ';
