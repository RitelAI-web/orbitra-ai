# ORBITRA Academy quality audit — 2026-12-14

Scope: Supabase project `drkfrxudxepyyomlqmxh`, table `public.retail_course_chapters`.
Expected catalog: 54 course documents × 16 chapters = 864.

## Durable backlog

A per-chapter ledger is stored in `public.retail_course_chapter_quality_audit` (migration: `20261214092000_create_retail_chapter_quality_audit_backlog.sql`). Each row keeps structural evidence, semantic status, reviewer notes, and timestamps. Status `pending` is explicitly NOT a pass. Automated flags are triage only.

## Verified database counts

- Course documents: 54; each has exactly 16 chapter rows.
- Chapter rows: 864.
- Non-empty title: 864.
- Non-empty content: 864.
- At least 3 learning objectives: 864.
- At least 5 key terms: 849.
- First H1 exactly matches title: 769; mismatch flag: 95.
- At least one exercise lacking all answer fields supported by LearningCenter (`answer`, `answer_key`, `expected_answer`, `model_answer`): 736.
- At least one exercise lacking all explanation fields supported by LearningCenter (`explanation`, `rationale`, `discussion`): 736.
- Missing simulation description: 16.
- Course-level objective #2 is reused in as many as 16 chapters; 53 distinct objective templates are reused.
- Key-term arrays have 37 repeated signatures; the most reused signature occurs 96 times.
- Simulation descriptions have 98 repeated templates; most reused description occurs 16 times.
- A common exact answer is reused in many chapters; exercise-level prompt/answer alignment still requires manual checking. The first answer field alone is absent in 752 chapters, while 736 chapters lack any answer field recognized by the current LearningCenter renderer.

## Manual sample findings

The first eight chapters of course document `092caecb-de1b-4ed6-b7fa-be2ed9343565` were read with their objectives, case studies, exercises, and simulations. All eight were marked `needs_revision` in the audit ledger.

Examples:
- Chapter 1 title is “Pengertian Masalah dan Peluang Inovasi Ritel”, but the body begins with “Literasi digital dan arsitektur sistem”.
- Chapter 2 title is about observing store/customer experience, but the body begins with process/business information requirements.
- Chapter 3 title is Design Thinking for Retail Services, but the body begins with POS/ERP/CRM systems.
- Chapter 4 title is customer needs/Voice of Customer, but the body begins with retail database modeling.
- Chapter 5 body matches 5 Why/Fishbone, but its case study is about duplicate SKUs/data quality, not root-cause analysis; its exercise prompts and answers are also misaligned.
- Chapters 6–8 begin with API integration, spreadsheet automation, and BI dashboards while their titles concern process mapping, ideation, and prototyping respectively.

## Current ledger status

- `needs_revision`: 784 (automated flags for at least one issue: missing recognized exercise answer/explanation, missing simulation description, or first-heading mismatch; includes 8 manually reviewed sample chapters).
- `pending`: 80 (no listed structural flag, but still not semantically reviewed).
- `pass`: 0.
- `pass`: 0.

No chapter has been marked passed. The automated title-heading test is a conservative triage signal, not a semantic verdict. The 768 pending chapters have not been manually validated. This audit does not establish source authenticity or topic-specific visualization quality.

## Safe next batch

Do not mass-rewrite chapters from templates. For each small batch:
1. Read all chapter fields and the parent course outcomes.
2. Establish authoritative references for the exact topic; record unavailable sources as blocked.
3. Rewrite only when the topic and evidence are clear.
4. Validate answer keys and explanations against prompts.
5. Verify case study, simulation, and visualization correspond to the learning outcome.
6. Render the changed chapter in LearningCenter and record evidence before marking `pass`.

No game, OAuth, or unrelated product work should displace Academy quality work until all 864 chapters pass.


## Batch 1 follow-up — 2026-12-14

This run re-read the full chapter records (objectives, body, case study, exercises, simulation, and source rows) for chapters 1–5 of the first course document. All five remain non-passing.

- Chapters 1–4: topic mismatch across title, objectives, and body; case/exercise alignment also requires correction. No content was overwritten because a defensible full rewrite requires a source-backed topic outline.
- Chapter 5: main body and objectives are aligned to 5 Why/Fishbone, but the stored case and exercises were about duplicate SKU/master data. A targeted correction was applied in Supabase: retail stockout case, three distinct exercises with worked answers and explanations, a topic-specific simulation input/output set, and a chapter-specific Ishikawa diagram specification.
- Chapter 5 sources were replaced with topic-relevant official resources from ASQ (Five Whys, Fishbone, Root Cause Analysis) and AHRQ. The AHRQ material is explicitly identified as cross-sector methodology, not retail-specific empirical evidence.
- Added `retail_course_chapters.visualization jsonb` and persisted a six-branch fishbone specification for chapter 5. This is a diagram specification, not an uploaded image or an assertion that the diagram has passed visual QA.
- Updated LearningCenter to fetch the persisted visualization field and render a chapter-specific labeled diagram; removed the category-selected generic ChapterMedia fallback. No visual-device QA has yet been performed.

Verification of chapter 5 data after the change: 3 exercises; all three have non-empty `answer` and `explanation`; case title is “Rak susu kosong pada jam puncak setelah promosi”; simulation title is “Lab 5 Why dan Fishbone: investigasi rak kosong”; visualization kind is `fishbone`; 4 replacement source rows. The chapter remains `needs_revision` pending UI render verification and human review.

GitHub commits:
- LearningCenter visualization renderer: `15b10c9bb6f5bdca2c6a21e71e4e62ed9fd2c5bf`
- Visualization schema migration file: `a9527094f0dbf0bcac79759646e5f00cc1440788`

The Android/build workflows triggered by the LearningCenter commit were still `in_progress` at the time of this note (runs 49204825734 and 49204825849). No build or UI test result is claimed here.
