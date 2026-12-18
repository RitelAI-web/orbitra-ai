-- Record a material syllabus mismatch without granting a pass.
update public.retail_course_chapter_quality_audit a
set semantic_status = 'needs_revision',
    reviewer_notes = concat_ws(E'\n', nullif(a.reviewer_notes,''), 'BLOCKER 2026-12-18: Course-topic alignment review required. The document is titled "Semester 1 — Bahasa Indonesia", but its 16 chapter titles and content focus on business/retail communication (e.g. supplier correspondence, retail complaints, negotiations, operational reporting). This is a material syllabus mismatch. Keep status at needs_revision; do not publish/pass until the chapter set is rebuilt or the course mapping is corrected and verified.'),
    updated_at = now()
from public.retail_course_chapters c
join public.retail_knowledge_documents d on d.id = c.document_id
where a.chapter_id = c.id
  and d.title = 'Semester 1 — Bahasa Indonesia';