# ORBITRA AI — Semester I–VII Curriculum & Knowledge Blueprint

## 1. Product decision

ORBITRA AI is **one unified platform**, not separate Business and Academy workspaces. Students and lecturers use the same AI product as business users and the public. The system adapts suggested workflows, output format, and data access to role and task.

- **Student:** learning, practice, research support, analysis, and virtual business simulation.
- **Lecturer / educator:** professional teaching and knowledge support: access to retail learning content, lesson preparation, teaching materials, concept explanations, worked examples, case studies, reference discovery, and research/data-analysis assistance. ORBITRA AI does not manage student grades, lecturer grading, attendance scoring, student ranking, or academic evaluation workflows.
- **Public:** general retail knowledge and consultation.
- **Staff / Manager / Owner:** business workflows limited by organization role.
- **Consultant:** client workspace access only when explicitly granted.

A role is not a separate AI product.

## 2. Semester I–VII subject register

This register preserves the subject names supplied for the product plan. It is a coverage checklist, **not a complete syllabus**. Chapters, subtopics, learning outcomes, reading lists, formulas, and assessment criteria must be sourced from approved RPS/syllabi, lecturer materials, textbooks, and authorized references.

### Semester I
1. Pendidikan Agama
2. Bahasa Inggris
3. Pancasila
4. Pengantar Manajemen
5. Bahasa Indonesia
6. Masalah dan Inovasi Ritel
7. Ilmu Kealaman Dasar
8. Komunikasi Bisnis Ritel

### Semester II
1. Kewarganegaraan
2. Komputer Terapan
3. Bahasa Inggris Bisnis
4. Pengantar Akuntansi
5. Manajemen Pemasaran
6. Akhlak dan Etika
7. Manajemen SDM
8. Filsafat Ilmu

### Semester III
1. Manajemen Keuangan
2. Hukum Bisnis Ritel
3. Manajemen Pemasaran Ritel
4. Manajemen Operasi Ritel
5. Perencanaan Merchandise
6. Akuntansi Ritel
7. Sistem Informasi Manajemen

### Semester IV
1. Pengantar Ekonomi Mikro
2. Manajemen Pelayanan Ritel
3. Analisis Lokasi Ritel
4. Metode Riset Bisnis Ritel
5. Aplikasi Statistik Bisnis Ritel
6. Penulisan Ilmiah
7. Sejarah Pendidikan dan PGRI

### Semester V
1. Pengantar Ekonomi Makro
2. Manajemen Ekspor Impor
3. Pengantar Logistik
4. Periklanan dan Promosi Sosial
5. Pembelian Ritel dan Merchandise
6. Manajemen Hubungan Pelanggan
7. Kewirausahaan

### Semester VI
1. Retail Consumer Insight
2. Visual Merchandising
3. Manajemen Rantai Pasok
4. Ritel SIG dan Geodemografi
5. Aplikasi Kewirausahaan
6. Studi Kelayakan Bisnis Ritel
7. Matematika Bisnis Ritel

### Semester VII
1. Strategi Ritel
2. Strategi Karir Ritel
3. Manajemen Penjualan Ritel
4. Seminar Proposal
5. Ritel Omnichannel
6. Praktek Kerja Lapangan
7. Manajemen Inovasi dan Teknologi
8. Riset Ritel Terapan
9. Periklanan Digital
10. Visualisasi Data

Semester VIII / Skripsi is outside the core Semester I–VII scope. Research methodology and academic writing remain shared supporting capabilities.

## 3. Shared AI capabilities

The single AI orchestrator routes tasks to specialist capabilities without requiring users to choose agents:
1. Retail Strategic Intelligence
2. Retail Financial Intelligence
3. Supply Chain & Inventory Intelligence
4. Merchandise & Category Intelligence
5. Retail Marketing Intelligence
6. Consumer & Customer Intelligence
7. Human Capital Intelligence
8. Retail Location & Geospatial Intelligence
9. Omnichannel & Digital Retail Intelligence
10. Retail Project Management Intelligence
11. Retail Research & Data Intelligence
12. Retail Governance & Business Development

Capabilities can be shared while data boundaries remain separate. For example, students may calculate inventory turnover using a fictional case; a manager may calculate it using authorized company records.

## 4. Core workflows

### Student
- Learn by semester, course, topic, and learning outcome.
- Ask for beginner-to-advanced explanations and worked examples.
- Practice with quizzes, cases, and feedback that explains reasoning.
- Use formulas with variable definitions, units, and calculation steps.
- Analyze clearly labeled fictional or authorized datasets.
- Use Retail Business Simulator with virtual data isolated from real organizations.

### Lecturer / Educator
- Access the same trusted retail knowledge base and AI assistant, with professional teaching-oriented workflows.
- Draft lesson plans, teaching notes, presentations, explanations, worked examples, and case studies from approved sources.
- Discover references and research materials, summarize sources, and assist with retail research and data analysis.
- Adapt explanations for different learner levels and course topics.
- Review and edit generated teaching materials before using or sharing them.
- No gradebook, grading, attendance scoring, student ranking, or academic evaluation system is provided as part of the lecturer role.

### Public and business users
- Public users receive general explanations and public-source research.
- Staff, managers, owners, and consultants receive workflows limited by their permissions and tenant/client grants.
- Never use another organization's private data to answer an unrelated user's request.

## 5. Knowledge content model

Each knowledge item should carry:
- semester, course, topic, subtopic, and learning outcome (where applicable)
- content type: concept, procedure, formula, worked example, case study, regulation, research, or assessment
- source title, author/issuer, edition/version, publication date, page/section, URL or file reference
- copyright/licensing and permission status
- review status, reviewer, and last-reviewed date
- jurisdiction and effective date for legal/regulatory material
- tags, related subjects, and known limitations

### Ingestion sequence
1. Collect official RPS/syllabi and learning outcomes for every course.
2. Collect lecturer-approved slides, modules, books, journals, regulations, and datasets.
3. Check copyright and permission before indexing or redistributing.
4. Extract and chunk by meaningful headings/pages while retaining citations.
5. Have a subject-matter reviewer validate terminology, formulas, and examples.
6. Run course-level coverage and answer-evaluation tests.
7. Publish versioned content and schedule source reviews.

Do not invent missing chapters or claim generic model knowledge came from an institution's syllabus. If no approved source exists, label the answer as a general explanation and disclose the gap.

## 6. Academic answer standards
- Preserve terminology from the supplied course source.
- Show formulas, variable definitions, units, and calculation steps.
- Distinguish source statements from explanation, inference, and examples.
- Cite title, page/section, and date when available.
- State assumptions and missing inputs.
- Flag uncertainty, conflicting sources, and outdated regulations.
- Never fabricate references, quotations, page numbers, data, or learning outcomes.

## 7. Data boundaries and approvals
- Student learning activity is private to the student by default. ORBITRA AI does not provide gradebook or academic scoring workflows; any future institutional integration would require a separate explicit product decision and permission model.
- Lecturer materials and classes are not automatically public.
- Simulator data is separate from production business data.
- Business records are scoped by organization and role using server-side authorization and Supabase RLS.
- Consultant access is explicit, revocable, and client-scoped.
- Public users cannot access private academic, student, lecturer, or business records.
- Changes to real inventory, purchasing, payments, sales, or other consequential records require human confirmation and an audit record.

## 8. Acceptance criteria: when a course is content-ready

A course is not complete merely because its name appears in the interface. Mark it content-ready only when:
1. An approved syllabus/RPS or equivalent source is recorded.
2. Learning outcomes and topics are mapped.
3. Core concepts and terminology are sourced.
4. Relevant formulas/procedures have validated worked examples.
5. Appropriate retail cases or practice activities exist.
6. Assessments and answer explanations are reviewed by an educator.
7. Citation, freshness, and retrieval tests pass.
8. Gaps and unsupported topics are disclosed.

Track completion per course and topic. Do not display a misleading “100% mastered” indicator when evidence is incomplete.

## 9. Implementation sequence
1. Curriculum registry and knowledge metadata model.
2. Authentication and role/permission-aware unified navigation.
3. Secure document ingestion, indexing, retrieval, and citations.
4. Server-side AI orchestrator and specialist routing.
5. Student and lecturer workflows in the same app.
6. Isolated Retail Business Simulator.
7. Tenant-scoped business intelligence.
8. Security, curriculum coverage, and answer-quality validation before launch.
