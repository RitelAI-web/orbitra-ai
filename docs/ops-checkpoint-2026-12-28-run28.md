# ORBITRA operations checkpoint — 2026-12-28 run 28

## Scope
- GitHub: RitelAI-web/orbitra-ai (main)
- Supabase: drkfrxudxepyyomlqmxh
- Vercel project: orbitra-ai

## GitHub changes
- Added `test/retail-operations-tenant-context.test.mjs`.
- The regression test checks: (1) only a single membership is auto-selected, (2) no implicit first-row selection for multi-org accounts, (3) the organization selector is controlled by `orgId`, (4) membership query is scoped by `userId`, and (5) tenant-scoped location/product/movement collections are cleared when organization context changes.
- Test commit: `2f9bc7ace292bb194b67d5e51485963849ebe633`.
- File blob: `9fab2071d21cdb37ea960f4cd18b205df129140f`.
- GitHub Actions lookup for push runs on this exact SHA returned an empty list at checkpoint time. Test is committed, not claimed as executed or passed.
- Previously observed tenant implementation in `src/components/RetailOperations.tsx`: auto-select only when rows.length === 1; multi-org selection is explicit; organization query filters by user_id; changing org clears tenant-scoped lists before loading the selected org.

## Supabase read-only verification
Project: `drkfrxudxepyyomlqmxh`.
- Public tables discovered: 42.
- RLS enabled: 42/42.
- FORCE RLS: 0/42.
- `retail_course_chapters`: 864 rows.
- `retail_course_chapter_quality_audit`: 864 rows.
- `sales`: 0 rows.
- `sale_items`: 0 rows.
- `inventory_movements`: 0 rows.
- `retail_ledger_journals`: 0 rows.
- `retail_ledger_entries`: 0 rows.
- `simulation_transactions`: 0 rows.
- `simulation_ledger_journals`: 0 rows.
- Audit status column is `semantic_status`; prior checkpoint records 796 needs_revision and 68 pending, 0 pass. No audit statuses were changed in this run.
- An initial read-only query used the nonexistent relation `academy_chapters`; it failed with 42P01 and was corrected by discovering actual public table names. No data was modified by the failed query.

## Vercel
- Latest verified production deployment: `dpl_XS17QrkAzDy6W34YwbvJQr3GHeoc`.
- URL: https://orbitra-c6gblfk0j-adilesmana1207-3280.vercel.app
- State: READY.
- Source SHA: `73a6aacc78ad8d3627c827a350106779d0f4402f`.
- Vercel deployment lookup did not yet show the newer test-only commit `2f9bc7a`. No claim that the new test commit has been deployed.
- READY is not equivalent to interactive end-to-end production smoke-test success.

## Outstanding blockers
- The newly added tenant regression test has no associated Actions run yet.
- 796 Academy audit rows need substantive revision; 68 pending; no pass status asserted.
- Browser render evidence for all 864 chapters is absent.
- Operational sales, stock movement, and ledger data are empty; simulator-to-operational POS/stock/cash/ledger reconciliation remains unproven.
- Tenant adversarial testing across distinct authenticated users remains outstanding; RLS is enabled on all 42 public tables, but FORCE RLS is enabled on none.
- Google OAuth real-account native round-trip and leaked-password protection remain unverified.
- Signed Android release APK/AAB and direct public .apk URL remain outstanding; existing debug APK is not a release artifact.
- Production interactive smoke tests remain outstanding.

## Run-end decision
NOT production complete. Do not send completion notification.
