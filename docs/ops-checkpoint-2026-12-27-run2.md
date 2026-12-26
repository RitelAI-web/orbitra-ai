# ORBITRA operational checkpoint — 2026-12-27

## Scope
Repository: `RitelAI-web/orbitra-ai` (main)  
Supabase project: `drkfrxudxepyyomlqmxh`  
Vercel project: `orbitra-ai` (`prj_6oEPJ0PJXERp1MEsuD8JlVpTKXck`)

## Changes in this run
- `src/App.tsx`: guard native OAuth deep-link handling with an in-memory Set so the same URL delivered through both Capacitor `appUrlOpen` and `getLaunchUrl` is exchanged only once.
- `test/native-oauth-callback-deduplication.test.mjs`: regression contract test for the duplicate-delivery guard and both Capacitor callback sources.
- Prior mobile-navigation accessibility change remains in the branch: Escape/scroll-lock/aria state coverage.

Commits:
- `f9762e5341c0f235bf9590d997c1a86f46612e33` — native OAuth duplicate callback guard.
- `0ba83ffbd85b62177b8283e6c37839e0a8fa9442` — native OAuth regression test.

## Supabase verification
Read-only queries against the specified project returned:
- `retail_course_chapters`: 864 rows across 54 course documents.
- `retail_course_chapter_quality_status`: 842 rows; 22 chapters have no quality-status row.
- Existing status distribution: 791 `needs_revision`, 51 `pending`; no pass status was introduced.
- RLS is enabled on the inspected sales, sale-items, inventory movements, ledger entries, subscription, organizations, memberships, simulation, and academy chapter tables.
- Policy inspection shows organization membership/role checks for sales, inventory, membership, organizations, and ledger reads. This is a policy inventory, not a complete adversarial tenant-isolation test.

## Build/deployment evidence
- Vercel production deployment requested for commit `0ba83ffbd85b62177b8283e6c37839e0a8fa9442`.
- Deployment ID: `dpl_Az9RC3CxcdsJjfoqzV6jcTGa5qNV`.
- Deployment URL: `https://orbitra-49huoakx3-adilesmana1207-3280.vercel.app`.
- Last observed deployment state: `BUILDING`; build logs showed repository clone completed and `vercel build` started. Production readiness and browser smoke test are not yet verified.
- GitHub Actions run 52017294266 (Android APK download) and 52017294284 (Build ORBITRA Android APK) were both `in_progress` at last observation. No release APK download/install proof is available yet.

## Open blockers
- 22 missing academy quality-status rows require substantive review; do not backfill them as pass.
- The 864 chapters still require content-quality and rendered-interaction review; row counts do not establish quality.
- Complete end-to-end simulator/POS/stock/cash/ledger tests and adversarial cross-tenant tests remain outstanding.
- OAuth callback guard has a static regression test, but native device Google sign-in/install smoke test remains outstanding.
- Android release artifact/signature/direct-download/install verification remains outstanding.
- Vercel production deployment and public-route smoke test remain outstanding until deployment reaches READY and routes are checked.
