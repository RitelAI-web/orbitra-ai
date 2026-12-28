# ORBITRA checkpoint — 2026-12-28 scheduled run

## Scope
Only RitelAI-web/orbitra-ai, Supabase project drkfrxudxepyyomlqmxh, and linked Vercel project orbitra-ai.

## New code changes
- `src/components/RetailOperations.tsx`: on partial workspace query failure (locations/products/inventory movements), clear tenant-scoped arrays and selected location before showing an error. This prevents stale records remaining visible after a failed refresh.
- `test/retail-operations-partial-load-failure.test.mjs`: regression contract verifies all tenant-scoped collections and selected location are cleared.

Commits:
- `bf94992a56d1661762745848005786a41acd93ea` — tenant workspace stale-data cleanup.
- `b2e7790d88d406016192d57c32122262b978eebd` — regression test.

## Supabase read-only verification
Project: `drkfrxudxepyyomlqmxh`.
- `retail_course_chapters`: 864 rows, 54 distinct document/course IDs.
- `retail_course_chapter_quality_audit`: 864 rows.
- Structural counts: content >= 3000 chars 864; objectives 864; exercises 864; case studies 864; simulations 864; visualizations 864.
- Audit distribution: needs_revision 796; pending 68; no pass.
- Sales 0; sale_items 0; inventory_movements 0; retail_ledger_journals 0; retail_ledger_entries 0; simulation_transactions 0.
- Public tables 42; RLS enabled 42; FORCE RLS 0.
- Initial count query referenced incorrect table names and failed read-only; corrected to actual `retail_course_*` names. No data changed.

## Android evidence (previous commit e760d1c)
Workflow #710, run 52303828794: success. Application tests, web build, Android generation, deep-link, branding, splash, APK build, HTTP smoke test, package/icon/callback checks, emulator install and launch passed. Signed AAB/APK and direct signed APK publication steps skipped because release signing is not configured.
Artifact: `ORBITRA-Android-APK-debug`, ID 18052514299, 6,467,175 bytes, SHA-256 `a301710a2dfd31cdb4414ad9964df4aba4712f7394e841995be64ab76b29c7a1`. This is a debug artifact, not the required release APK.

## Vercel
Previously verified production deployment:
- ID `dpl_HE4JaBhrzkHWnfuvGaQPpMWVvraa`
- READY, production target, source SHA `e760d1cabba3aa1f46ffc8ee20bbf5451c9bf906`
- URL https://orbitra-asnuyov5y-adilesmana1207-3280.vercel.app
No deployment found yet for latest test commit `b2e7790d88d406016192d57c32122262b978eebd` at checkpoint time. No combined CI status was present for that commit.

## Open blockers
- Run CI for latest two commits and confirm regression test + build.
- Deploy latest tested commit and browser-smoke-test main flows.
- Academy semantic review and visual render evidence remain incomplete; no audit status changed.
- POS/inventory/cash/ledger integration lacks production transaction evidence.
- Subscription plan matrix, cross-tenant adversarial tests, and real Google OAuth round-trip remain unverified.
- Signed Android release, install/launch smoke test of signed build, and direct .apk download URL remain outstanding.
