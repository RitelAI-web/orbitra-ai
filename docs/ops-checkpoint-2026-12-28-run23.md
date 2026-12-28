# ORBITRA operations checkpoint — 2026-12-28 run 23

Scope: GitHub RitelAI-web/orbitra-ai, Supabase project drkfrxudxepyyomlqmxh, connected Vercel project orbitra-ai. No other repository or project touched.

## Changes committed
- `src/App.tsx`: Supabase auth-state callback now defers profile synchronization with a zero-delay timer, keeping Supabase calls outside the synchronous auth notification callback and guarding the deferred call after unmount.
  - Commit: `89fd9975b63b8cf7a77c672ad595175b1cf63c0c`
- `test/auth-profile-sync-deferred.test.mjs`: regression contract checks that profile sync is deferred and not called directly from the auth callback.
  - Commit: `5898056ba6f99407d549702488a87a9f95694dc9`
- `test/academy-visualization-renderer-contract.test.mjs`: fixed over-escaped regex assertions. The previous CI run #546 failed at subtest 12 because the test expected literal backslashes in the fishbone renderer source. The assertion now matches the actual `Array.isArray(branch.causes)` and `branch.causes.length>=2` code.
  - Commit: `b0f1fd99864d1a13d36473b3a6028082c9f83824`

## Verification
- Supabase documentation search confirmed the auth-state listener is intended to be used with a synchronous callback. Profile database work is now scheduled after callback return.
- GitHub Actions run #546 (`52230865789`) failed: 142 passed, 1 failed. Failure was only the fishbone renderer contract regex escaping; exact failing assertion was `/const branchesAreValid=branches\\.length>=3/` not matching the source. Corrected in the latest test commit.
- GitHub Actions run #550 (`52238722599`) was queued at checkpoint time; no test result claimed.
- Supabase query:
  - chapters: 864
  - audit rows: 864
  - simulation transactions: 0
  - simulation journals: 0
  - operational sales: 0
  - operational ledger journals: 0
- Academy audit distribution: needs_revision 796; pending 68; pass 0. No audit status changed.
- Supabase security issue remains: leaked-password protection disabled. Supabase security issue endpoint identifies `auth_leaked_password_protection`; documentation: https://supabase.com/docs/guides/auth/password-security#password-strength-and-leaked-password-protection. No Auth configuration write action was available in this run, so this setting was not changed.
- Supabase project security/performance/health checks completed; no additional warning-level issue was returned by the security issue check.
- Prior production deployment from run 22 is READY:
  - ID: `dpl_2Sjaz7yxQs3RKKDDKTT7yDaFhFJw`
  - URL: https://orbitra-35gb2szjh-adilesmana1207-3280.vercel.app
  - source commit: `c54306957a20945c0a6d7e05c78901c68ef04b3c`
- Deployment for run 23 commits has not yet been confirmed READY.

## Remaining blockers
- Academy semantic audit remains 796 needs_revision and 68 pending; no visual browser proof for all 864 chapters.
- Simulator and operational POS remain separate; no simulation transaction, operational sale, or ledger journal exists to reconcile.
- RLS enabled on checked tables but FORCE RLS remains disabled; cross-tenant adversarial tests remain outstanding.
- Multi-organization entitlement still chooses earliest membership; a proper active-org selector must be integrated across all business modules before changing this safely.
- Leaked-password protection remains disabled and requires Supabase Auth configuration access.
- Android release signing secrets are not confirmed; debug success is not signed-release success.
- Google OAuth real-account round-trip and full production interactive smoke tests remain unverified.
