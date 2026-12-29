# ORBITRA run 26 — simulator ledger CI regression repair

Date: 2026-12-29 (Asia/Jakarta)

## Scope
Repository: RitelAI-web/orbitra-ai only
Supabase project: drkfrxudxepyyomlqmxh only
Vercel project: orbitra-ai only

## Verified CI failure and root cause
Run 52529656720 (Android Build #609) failed at repository contract tests. The job log shows 166/167 passing; test 117, "3D simulator sanitizes malformed persisted ledger lines during restore", failed because its regex literal double-escaped the square brackets and parentheses. The implementation in src/components/RetailTycoonGame.tsx contains the intended TypeScript Map declaration. This was a stale test expression, not a TypeScript/runtime defect.

The separate APK workflow run 52529656673 also failed at automated application tests and skipped Android build and artifact publication. Its log confirms release signing was not configured (RELEASE_SIGNING empty); no artifact was produced.

## Change
- Commit: 956d633ada275d28c49920acaaed006d84bdd145
- File: test/repository-contract.test.mjs
- Change: corrected the ledger restore declaration assertion to match the actual Map<string, GameLedgerLine[]> syntax. No production behavior or persisted data was changed.

## Supabase read-only verification
Executed aggregate query against project drkfrxudxepyyomlqmxh:
- retail_course_chapters: 864
- publication_status='published': 842
- not published: 22
- sales: 0
- sale_items: 0
- inventory_movements: 0
- retail_ledger_journals: 0
- retail_ledger_entries: 0

A follow-up query against audit table using guessed column quality_status failed with PostgreSQL 42703; no write occurred. Audit status column must be discovered from information_schema before further aggregation. No audit status was changed.

## Vercel
Latest verified production deployment remains READY:
- ID dpl_6J69p28KNdeKBzeBv7Gks1cUiN5W
- URL https://orbitra-26996vkk7-adilesmana1207-3280.vercel.app
- Source SHA 76ad0dea0928af5599428c483790a0517c1623a2
- Git metadata identifies RitelAI-web/orbitra-ai, branch main.
It does not contain run 25 simulator ledger changes or run 26 test correction. No claim of latest production rollout or browser smoke test is made.

## Remaining release blockers
- Wait for workflows triggered by 956d633; do not infer success from dispatch.
- Android release signing remains owner-controlled and requires all four secrets: ORBITRA_ANDROID_KEYSTORE_BASE64, ORBITRA_ANDROID_KEYSTORE_PASSWORD, ORBITRA_ANDROID_KEY_ALIAS, ORBITRA_ANDROID_KEY_PASSWORD.
- Signed APK/AAB, direct download verification, and Android release smoke test remain unproven.
- Academy semantic review and visual render evidence remain incomplete; do not mark audit pass.
- Operational POS-to-stock/cash/ledger reconciliation has no production transactions to verify.
- Native OAuth round-trip and adversarial tenant isolation remain open.
