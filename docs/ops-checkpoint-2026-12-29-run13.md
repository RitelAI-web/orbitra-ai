# ORBITRA operational checkpoint — 2026-12-29 run 13

## Scope
Only `RitelAI-web/orbitra-ai`, Supabase project `drkfrxudxepyyomlqmxh`, and linked Vercel project `orbitra-ai`.

## Changes committed
- `src/components/RetailOperations.tsx`: `loadWorkspace` now catches rejected/throwing Supabase requests, ignores stale request completions, clears tenant-scoped locations/products/movements/selection, and shows a safe connection error instead of leaving stale workspace data visible.
- Source commit: `1a682338cea06d8ccce1deea685fc6c98f885de9`.
- `test/retail-operations-membership-load.test.mjs`: added source-contract coverage for thrown workspace fetch cleanup and stale request guards.
- Test commit: `48b669c68c1b3017256108d544da9caf8da1f800`.

## GitHub Actions
- Push workflows for commit `84a1122befbcfd55e520e5a225dfc09be9647c5b` completed successfully:
  - Android APK download #728, run `52416176097`, all job steps succeeded except expected optional release signing/publishing steps skipped.
  - Android build #586, run `52416176091`, successful.
- Debug APK artifact: `18100922782`, size 6,467,186 bytes, SHA-256 `a2c3a0087761998aaac4cd19f2cdf2e49335440262a1fd4da92ef5df5aeb51ae`.
- New workflows triggered for commit `48b669c68c1b3017256108d544da9caf8da1f800`:
  - Android build #588, run `52424294877`: repository contract tests passed; web build was in progress at last inspection.
  - Android APK download #730, run `52424294830`: automated application tests and web build passed; Android OAuth deep-link registration was in progress.
- No final result yet for #588/#730. Signed APK/AAB and direct signed APK publishing remain unverified.

## Vercel
- Production deployment `dpl_3kSRrXWeTPqBSQU4mson61gVwZws` is READY.
- URL: https://orbitra-j5dimg7jq-adilesmana1207-3280.vercel.app
- Source SHA: `48b669c68c1b3017256108d544da9caf8da1f800`.
- Public browser open attempt failed with an inaccessible URL response; interactive browser smoke test remains unverified.

## Supabase read-only evidence
- `retail_course_chapters`: 864 rows.
- `retail_course_chapter_quality_audit`: 864 rows.
- Audit semantic status: 796 `needs_revision`, 68 `pending`, 0 `pass`.
- `sales`, `sale_items`, `inventory_movements`, `retail_ledger_journals`, `retail_ledger_entries`: 0 rows each.
- Public tables: 42; RLS enabled: 42; FORCE RLS: 0.
- `complete_retail_sale` public wrapper delegates to `private.complete_retail_sale`, which validates auth, organization role, location, payment method, cart shape/size, positive whole-unit quantities, locks product rows, checks stock, then inserts sale items and negative stock movements in the transaction.
- Ledger triggers are present:
  - inventory movements -> `private.post_retail_inventory_adjustment_journal()`
  - sales -> `private.post_retail_sale_journal()`
  - ledger entries -> deferred balanced-journal constraint.
- No production transaction rows or Academy audit statuses were modified.
- One exploratory query for `public.subscription_plans`/ `public.plans` failed because those relations do not exist; no mutation occurred. Do not infer plan state from that failed lookup.

## Remaining blockers
1. Confirm final GitHub Actions results for #588 and #730.
2. Browser-based interactive production smoke test could not be completed.
3. Academy requires substantive per-chapter review and renderer evidence; no audit status was promoted.
4. Real POS -> inventory -> cash/ledger reconciliation remains unproven because production transaction tables are empty; triggers/RPC definitions exist but have not been exercised with a real authorized tenant transaction.
5. Real-account tenant adversarial tests and Google OAuth native round-trip remain outstanding.
6. Android signed release is not confirmed; signing configuration and a direct downloadable `.apk` must be verified from final workflow/artifact evidence.

No completion notification sent; production acceptance criteria are not all met.
