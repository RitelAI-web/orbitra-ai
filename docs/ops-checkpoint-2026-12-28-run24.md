# ORBITRA operations checkpoint — 2026-12-28 run 24

## Scope
Repository: RitelAI-web/orbitra-ai
Supabase project: drkfrxudxepyyomlqmxh
Vercel project: orbitra-ai

## Changes committed
- src/App.tsx: entitlement lookup now fetches at most two memberships and fails closed when more than one organization is attached. It no longer silently chooses the oldest membership as the active tenant.
- test/multi-organization-entitlement-isolation.test.mjs: regression contract test covers ambiguous multi-organization handling.

Commits:
- 881898d4c61c8cdf5c2273abb17e0745c73af815 — tenant entitlement fail-closed behavior
- 027bc5b4a7e0b7ca43c3226beda784afc3a4d56c — regression test

## Supabase read-only verification
Project health: ACTIVE_HEALTHY (from project connection).
- retail_course_chapters: 864
- retail_course_chapter_quality_audit: 864
- semantic_status: needs_revision=796, pending=68; no pass rows
- sales=0, sale_items=0, inventory_movements=0
- retail_ledger_journals=0, retail_ledger_entries=0
- simulations=1, simulation_transactions=0
- simulation_ledger_journals=0, simulation_ledger_entries=0
- RLS enabled on 9/9 inspected operational tables; FORCE RLS on 0/9.
- Inspected policies for memberships, sales, sale_items, inventory_movements, retail ledger, and simulation transaction/journal tables.

No production transactions or academy audit statuses were modified.

## Outstanding risks / blockers
- Multiple-organization users are safely locked out of organization-scoped modules until an explicit organization switcher is implemented; this run prevents arbitrary tenant selection but does not yet deliver the switcher.
- No real POS or simulator transaction exists to reconcile through stock, cash, and ledger.
- Academy semantic review and browser render evidence for all 864 chapters remain incomplete.
- FORCE RLS remains disabled on the nine inspected tables; adversarial cross-tenant tests have not been executed.
- Google OAuth native round-trip and leaked-password protection configuration remain unverified.
- Signed Android release APK/AAB publication and direct .apk download verification remain outstanding.
- CI and Vercel production deployment for the latest code must be checked after this checkpoint commit.

## Verification queries
```sql
select count(*) from public.retail_course_chapters;
select semantic_status, count(*) from public.retail_course_chapter_quality_audit group by semantic_status;
select count(*) from public.sales;
select count(*) from public.inventory_movements;
select count(*) from public.retail_ledger_journals;
select count(*) from public.simulation_transactions;
```

## Run-end status update (2026-12-28 14:19 Asia/Jakarta)
- GitHub Actions for code commit 027bc5b4a7e0b7ca43c3226beda784afc3a4d56c:
  - Build ORBITRA Android APK run 552: repository contract tests PASS; web build PASS; Android APK assembly still in progress at inspection.
  - Android APK download run 694: automated application tests PASS; web build PASS; Android APK assembly still in progress at inspection.
- Android release signing workflow explicitly reports signing secrets are not configured. Required repository secrets: ORBITRA_ANDROID_KEYSTORE_BASE64, ORBITRA_ANDROID_KEYSTORE_PASSWORD, ORBITRA_ANDROID_KEY_ALIAS, ORBITRA_ANDROID_KEY_PASSWORD. Workflow intentionally skips distributable signed release when these are absent.
- Vercel production deployment for checkpoint commit:
  - ID dpl_8rigxqir7qBsmnxomcFAadJk4cKT
  - URL https://orbitra-5kjyo3vpw-adilesmana1207-3280.vercel.app
  - State READY; aliases include https://orbitra-ai-six.vercel.app
  - Build logs show GitHub clone at commit 5f07339576d5df198da77737fb1ef0e4bb1a2f33, npm audit 344 packages / 0 vulnerabilities, and Vite build output.
- Browser open of the deployment URL returned an accessibility error; interactive production smoke test remains unverified.
- The latest app-code commit (881898d4...) is included in the parent history of checkpoint 5f073395... and the regression test commit is 027bc5b4....
