# ORBITRA run 15 checkpoint — 2026-12-27

## Scope
Only repository `RitelAI-web/orbitra-ai`, Supabase project `drkfrxudxepyyomlqmxh`, and its connected Vercel project `orbitra-ai`.

## Changes committed
- `supabase/diagnostics/20261227_run15_transaction_security.sql`: read-only checks for RPC security-definer posture and authenticated execute grants, tenant-table RLS/policy coverage, transaction counts, and unbalanced ledger journals.
- `test/production-readiness-diagnostics.test.mjs`: added regression coverage that requires the run 15 diagnostic to cover tenant/transaction tables, function security metadata, policy metadata, ledger imbalance detection, and to exclude write/DDL statements.

Commits:
- `3ffe9f0887ad5daa84a79f46aa87a1c8c5c67ffc` — add read-only transaction diagnostics.
- `ffebf5636b574f674676f888a791ba6542bf8722` — add regression test coverage.

## Supabase evidence
Project: `drkfrxudxepyyomlqmxh`.
- `retail_course_chapters`: 864 rows.
- `retail_course_chapter_quality_audit`: 864 rows.
- Sales 0; sale_items 0; inventory_movements 0; retail_ledger_journals 0; retail_ledger_entries 0; simulations 1; simulation_transactions 0.
- RLS enabled on organizations (3 policies), memberships (4), locations (1), products (4), sales (2), sale_items (2), inventory_movements (2), retail_ledger_journals (1), retail_ledger_entries (1), simulations (1), simulation_transactions (1).
- `complete_retail_sale` and `apply_simulation_transaction` exist, are not SECURITY DEFINER, and grant EXECUTE to authenticated.
- Unbalanced retail ledger journal query returned 0 rows (no imbalance found among current journals; there are currently no journals).

## Android CI evidence
Workflow run `52094156477` completed successfully. Automated tests, web build, Android project generation, OAuth deep-link registration, launcher/splash branding, APK build, HTTP smoke test, package/label/icon/callback checks, and emulator install/launch passed. Signed AAB/APK verification and direct signed APK publication/download were skipped because release signing secrets are absent. This is a debug APK, not a release APK.
The four owner/admin secrets still required:
- `ORBITRA_ANDROID_KEYSTORE_BASE64`
- `ORBITRA_ANDROID_KEYSTORE_PASSWORD`
- `ORBITRA_ANDROID_KEY_ALIAS`
- `ORBITRA_ANDROID_KEY_PASSWORD`

## Vercel evidence
Latest inspected production deployment:
- ID `dpl_GJs4TLcTytU6X63AS8tQH7MaCPhA`
- State `READY`
- URL `https://orbitra-gs1n2lta1-adilesmana1207-3280.vercel.app`
- Git commit `cf6775387b814eb5a9c8a13b897b5f56ce0c8fc6`
The run 15 commits are newer and require a deployment/CI result check. Browser-level production interaction has not been established by this checkpoint.

## Remaining blockers
- No real authenticated POS/simulator transaction evidence through stock, cash, and ledger; production transaction tables remain empty.
- Academy has 864 structurally populated chapters but substantive academic review and rendered visual proof remain incomplete; do not mark audit pass without evidence.
- Tenant adversarial cross-organization tests and Google OAuth account round-trip remain unproven.
- Android signed release and direct .apk download remain blocked by missing owner/admin signing secrets.
- Run 15 CI and Vercel deployment for the latest commit must be checked after this checkpoint.

## Run 15 delivery update
- CI triggered by test commit `ffebf5636b574f674676f888a791ba6542bf8722`:
  - Android build run `52100808640` — QUEUED.
  - Android APK download run `52100808715` — QUEUED.
- Vercel production deployment explicitly created from checkpoint commit `70f7fc310ab7327c63710970fa6ec6b482f10079`:
  - ID `dpl_7KBG2jP81RGBLoKdFgeMrbMnAtFt`
  - URL `https://orbitra-akwf2wuqz-adilesmana1207-3280.vercel.app`
  - Initial state `INITIALIZING`.
- The last fully inspected deployment from the previous checkpoint is READY at `dpl_GJs4TLcTytU6X63AS8tQH7MaCPhA`, but it predates run 15 changes.

## CI diagnosis and correction
- Android build workflow run `52100808640` failed in the repository contract tests: the new diagnostic test expected fully-qualified strings such as `public.organizations`, while the SQL's catalog predicate correctly lists `pg_class.relname` values without schema prefixes. The failure was in the test assertion, not in the SQL query or application.
- Corrected the assertion list to match the catalog's bare relation names in commit `725e229e253234833dbf21efbb0c3220d424c981`.
- Android APK download workflow run `52100808715` was still running tests when inspected. Its final result was not yet available.
- A fresh workflow result for the correction commit had not appeared at the time this checkpoint was updated.

## Follow-up regression isolation
- The two Android workflows triggered from the earlier test commit both failed at the same run 15 assertion before build steps. The failing assertion expected schema-qualified relation names, but the diagnostic query uses `pg_class.relname` values, which are unqualified catalog names.
- The assertion list was corrected in `725e229e253234833dbf21efbb0c3220d424c981`.
- Added a standalone regression test for catalog relation-name coverage in `c4b62c7d112d4d64de037f0eaca028cc38c15a54` to force a fresh repository test run. A new workflow run was not returned by the GitHub Actions lookup at the last check; corrected tests are therefore not yet reported as passing.
- Deployment `dpl_HH2CHjCHKTPdgrhrQBAyBzss8J8D` for commit `f90f4de698ae521567c531c5f868f41e036ebfb8` remained QUEUED at last check.


## Scheduled verification update — 2026-12-27 19:20 Asia/Jakarta

- Corrected catalog-name regression commit `725e229e253234833dbf21efbb0c3220d424c981`: Android build run `52100862951` completed SUCCESS; APK download run `52100862972` completed FAILURE because emulator install/launch failed in that attempt.
- Isolated regression follow-up commit `c4b62c7d112d4d64de037f0eaca028cc38c15a54`: Android build run `52100901810` completed SUCCESS; APK download run `52100901746` completed SUCCESS.
- Successful APK workflow job: application tests, web build, Android generation, OAuth deep-link registration, launcher/splash branding, APK build, production HTTP smoke test, package/label/icon/callback checks, emulator install/launch, and debug artifact archive all SUCCESS. Signed AAB/APK verification and direct signed APK publication/download were SKIPPED because signing is not configured.
- Artifact: `ORBITRA-Android-APK-debug`, 6,466,358 bytes, SHA-256 `fdcc7601d4b1ac70205d1b3080ca8300bcc3a31aedcfe0a7728fb0edd0d0bc49`, workflow run `52100901746`. This is not a release APK.
- Vercel deployment `dpl_DSkC6GqqDBbR9V7cVoe6Cb4vfDoD` is now READY, production target, URL `https://orbitra-323fgexcf-adilesmana1207-3280.vercel.app`, Git commit `84d71e757a60ab1cb42ade6d42254a8b99906c1b`. Aliases include `https://orbitra-ai-adilesmana1207-3280.vercel.app`. Web browser fetch of the deployment URL failed in the available public browser, so interactive browser smoke test remains unverified.
- Fresh Supabase read-only checks reconfirmed 864 chapters, 864 audit rows; audit statuses: 796 needs_revision, 68 pending, 0 pass. All 11 checked tenant/transaction tables have RLS enabled with existing policies. Transaction counts remain sales 0, sale_items 0, inventory_movements 0, ledger journals 0, ledger entries 0, simulations 1, simulation_transactions 0.
- No audit status was changed and no synthetic production transactions were inserted.
