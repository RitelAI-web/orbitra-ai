# ORBITRA run 17 delivery addendum — 2026-12-27

## Follow-up diagnosis and correction
- The first run 17 Android workflow attempt failed at the repository contract-test step: 125/126 passed.
- The only failure was a test expectation mismatch: the Academy renderer implements fishbone as the final fallback after excluding the other explicit visualization kinds, rather than a direct `visualType==="fishbone"` branch.
- Corrected `test/academy-visualization-renderer-contract.test.mjs` to assert the actual fishbone fallback condition.
- Correction commit: `83dc060ed4b540312326b8224074e83537ba7ad6`.
- Finance organization-load race and location-query error tests passed in that failed run.
- No application test is claimed successful until the rerun on the correction commit completes.

## Latest Vercel deployment
- Created explicit production deployment from repository RitelAI-web/orbitra-ai, branch main, commit `87a822ae4229be14f6f8792b0bbdd610b45b29dc`.
- Deployment ID: `dpl_91CXmz8PbW9vUuWSduRyiq1Tx2hh`.
- URL: https://orbitra-hijzz9s8g-adilesmana1207-3280.vercel.app
- Status at last check: BUILDING.

## Academy audit schema clarification
- Audit table columns include `audited_at`, not `reviewed_at`; a first diagnostic query using the latter failed with PostgreSQL 42703 and made no changes.
- Corrected read-only query:
  `select semantic_status,count(*) as chapters,count(*) filter (where audited_at is not null) as timestamped,count(*) filter (where reviewer_notes is not null and length(trim(reviewer_notes))>0) as with_notes from public.retail_course_chapter_quality_audit group by semantic_status order by semantic_status;`
- Result: needs_revision 796 (73 timestamped, 796 with notes); pending 68 (0 timestamped, 5 with notes). No pass rows.
- Effective visualization kinds across all 864 rows: process_flow 811, dashboard 18, audience_matrix 14, argument_map 6, customer_journey 5, editing_checklist 5, fishbone 5. No rows missing both kind and type.
- Renderer test verifies seven supported families, but the 811 process_flow visuals and remaining families still need actual browser render review; no audit status changed.

## Outstanding gates
- POS/simulator transaction tables remain empty (sales 0, items 0, inventory movements 0, ledger journals 0, ledger entries 0; one simulation, zero simulation transactions).
- RLS enabled on 10 inspected tables; tenant adversarial and real OAuth round-trip tests remain outstanding.
- Android release signing remains blocked by the four owner-managed keystore secrets documented in run 16.
- Direct signed APK download and full production browser smoke test remain unverified.
