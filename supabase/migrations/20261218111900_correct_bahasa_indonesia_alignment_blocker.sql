-- Correct an over-broad course-topic blocker: retail contexts do not by themselves make Indonesian-language instruction a syllabus mismatch.
update public.retail_course_chapter_quality_audit
set reviewer_notes = replace(reviewer_notes, "BLOCKER 2026-12-18: Course-topic alignment review required. The document is titled \"Semester 1 — Bahasa Indonesia\", but its 16 chapter titles and content focus on business/retail communication (e.g. supplier correspondence, retail complaints, negotiations, operational reporting). This is a material syllabus mismatch. Keep status at needs_revision; do not publish/pass until the chapter set is rebuilt or the course mapping is corrected and verified.", "CORRECTION 2026-12-18: The prior blanket mismatch claim was not substantiated. The inspected chapters cover Indonesian professional-language skills applied in retail contexts (communication, audience analysis, argumentation, grammar, and business documents); this is not by itself proof of a syllabus mismatch. Keep needs_revision pending a chapter-by-chapter syllabus and academic review. Chapter 13 (English for products and transactions) is a specific alignment item to verify. Do not mark pass without independent review and render evidence."),
    updated_at = now()
where chapter_id in (
  select c.id from public.retail_course_chapters c
  join public.retail_knowledge_documents d on d.id = c.document_id
  where d.title = 'Semester 1 — Bahasa Indonesia'
)
and reviewer_notes like '%' || "BLOCKER 2026-12-18: Course-topic alignment review required. The document is titled \"Semester 1 — Bahasa Indonesia\", but its 16 chapter titles and content focus on business/retail communication (e.g. supplier correspondence, retail complaints, negotiations, operational reporting). This is a material syllabus mismatch. Keep status at needs_revision; do not publish/pass until the chapter set is rebuilt or the course mapping is corrected and verified." || '%';
