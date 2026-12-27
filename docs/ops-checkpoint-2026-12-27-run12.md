# ORBITRA operational checkpoint — 2026-12-27 run 12

## Scope
- GitHub: RitelAI-web/orbitra-ai, main only.
- Supabase: drkfrxudxepyyomlqmxh only.
- Vercel: connected orbitra-ai project only.

## New change
- Added `test/subscription-entitlement-fail-closed.test.mjs`.
- Regression assertions cover fail-closed behavior when organization entitlement lookup fails, the explicit free-tier feature set for accounts without an organization membership, and waiting for entitlement verification before rendering a gated module.
- Commit: 0221742467177848db3ffafaf37f3177fd3ce4b8.
- This is a source-level regression test; it is not yet evidence that the test suite or production behavior passed.

## GitHub baseline observed before this run's change
- Latest main commit at inspection: 80de20f986a2f6a724775eb3a7d84ed504664ef0.
- The checkpoint file for run 11 records transaction-authority tests in `test/retail-transaction-server-authority.test.mjs`.
- No push workflow runs were returned for run-11 checkpoint commit 80de20f986a2f6a724775eb3a7d84ed504664ef0.
- Android release workflow is configured to run on pushes affecting `test/**`, so the new test file should trigger it; verify the actual run before claiming success.

## Supabase read-only verification
Project: `drkfrxudxepyyomlqmxh`.

Query:
```sql
select
  (select count(*) from public.retail_course_chapters) chapters,
  (select count(*) from public.retail_course_chapter_quality_audit) audits,
  (select count(*) from public.sales) sales,
  (select count(*) from public.sale_items) sale_items,
  (select count(*) from public.inventory_movements) inventory_movements,
  (select count(*) from public.retail_ledger_journals) ledger_journals,
  (select count(*) from public.retail_ledger_entries) ledger_entries;
```

Result: chapters 864; audits 864; sales 0; sale_items 0; inventory_movements 0; retail_ledger_journals 0; retail_ledger_entries 0.
- An initial query used the wrong unprefixed ledger table names and failed with relation-not-found; the corrected query above uses the confirmed `retail_ledger_*` names.
- No production data or audit statuses were modified.

## Vercel
- Latest deployment visible at inspection: `dpl_FGwg5LDgvxB2GZdKKNUEmZmcMXMz`, state READY, production target.
- Deployment commit: `378958fb91d0077e01e124eb3dfa11410601b33e`, not the run-11 checkpoint commit.
- The new test/checkpoint commits must be checked for their own deployment record and exact source SHA before calling production updated.
- Browser-level smoke test has not been established in this run.

## Remaining blockers
- Substantive review and renderer evidence for all 864 academy chapters.
- Authenticated end-to-end POS/inventory/cash/ledger proof; production transaction tables remain empty.
- Adversarial tenant isolation tests and real Google OAuth account round-trip.
- Owner/admin Android signing secrets: ORBITRA_ANDROID_KEYSTORE_BASE64, ORBITRA_ANDROID_KEYSTORE_PASSWORD, ORBITRA_ANDROID_KEY_ALIAS, ORBITRA_ANDROID_KEY_PASSWORD.
- Signed release APK/AAB, direct .apk publication, and byte-for-byte download verification.
- CI and Vercel status for the new commit 0221742467177848db3ffafaf37f3177fd3ce4b8 remain to be checked.
