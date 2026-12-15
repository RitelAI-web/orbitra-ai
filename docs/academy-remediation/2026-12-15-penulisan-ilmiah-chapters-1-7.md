# Akademi content remediation checkpoint — 15 December 2026

## Scope completed in this run

Semester 4 — Penulisan Ilmiah, chapters 1–7 in Supabase `retail_course_chapters` were rewritten to replace generic, repeated material with topic-specific lessons:

1. Perumusan Masalah dan Pertanyaan Riset — problem framing, neutral research questions, scope, feasibility and ethics.
2. Tinjauan Literatur dan Kerangka Teori — reproducible search strategy, critical source appraisal, thematic synthesis and conceptual framework.
3. Variabel, Definisi Operasional, dan Hipotesis — variable roles, construct operationalization, scales, validity/reliability and testable hypotheses.
4. Desain Riset dan Metode Pengumpulan Data — quantitative/qualitative/mixed methods, design strength, instrument pilot and collection protocol.
5. Populasi, Sampling, dan Bias — population/frame/unit distinctions, sampling designs, nonresponse and sample-size calculation.
6. Pembersihan Data dan Validasi Kualitas — duplicate/missing/outlier handling, referential and temporal checks, POS reconciliation.
7. Statistik Deskriptif dan Distribusi — center, spread, sample variance/SD calculation, distribution-aware visualization.

Each updated chapter now has four topic-specific learning objectives, a retail research case, three exercises with worked answers/explanations, a practice simulation, and a visual specification using renderer-supported types (`process_flow`, `dashboard`, `audience_matrix`, `fishbone`). Quantitative formulas are included only in relevant chapters (sample size and descriptive statistics) with symbols, units, calculations and assumptions.

## Database verification

Post-write Supabase query returned the following for chapters 1–7:
- 7 chapters have replaced the old generic lesson text.
- Each has 4 learning objectives and 3 reviewable exercises.
- Visual types: process_flow (1, 4, 5), dashboard (2, 7), audience_matrix (3), fishbone (6).
- Chapter content lengths: 4,073; 3,819; 3,847; 3,790; 2,942; 2,588; and 2,391 characters.

No audit status was changed. Chapters 8–16 of this course and the remaining 47 courses have not been remediated in this batch. The new content is not being represented as reviewed/passed.

## Existing renderer and Android checks

The dedicated `customer_journey` renderer is committed in `src/components/LearningCenter.tsx` at commit `810eed52e22656723c1894999b688dbf225fa282`; its production deployment commit is `07ef6d1be83df3c56b1db229a89d669f899b8c98`. The seven chapters above use visual types already handled by the renderer.

GitHub Actions for commit `810eed52e22656723c1894999b688dbf225fa282`:
- Android debug build run 49466695793: SUCCESS, artifact uploaded.
- Android release/download run 49466695806: FAILURE at `:app:mergeDebugResources`; AppCompat 1.7.0 values.xml line 213 reports `<item> must have a 'name' attribute`. AAB, APK verification, emulator install/launch and direct download steps were skipped. This failure is still open.

Vercel deployment for commit `07ef6d1be83df3c56b1db229a89d669f899b8c98` is READY:
https://orbitra-akkodf65i-adilesmana1207-3280.vercel.app

Browser-level render verification across all chapter visualizations has not been completed. No audit pass status was set.

## Remaining work

- Chapters 8–16 in Penulisan Ilmiah.
- The other 47 course documents (752 chapters).
- Browser/render checks and evidence for each supported visualization type.
- Simulator POS-to-stock/cash/ledger end-to-end proof.
- Subscription and organization authorization tests.
- Native Google OAuth device test.
- Diagnose AppCompat resource failure; release APK/AAB, package verification, emulator/device install and launch, direct download.
- Production smoke test after final code deployment.
