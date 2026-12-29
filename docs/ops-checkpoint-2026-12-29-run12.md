# ORBITRA operational checkpoint — 2026-12-29 run 12 (follow-up)

## Scope
Only `RitelAI-web/orbitra-ai`, Supabase project `drkfrxudxepyyomlqmxh`, and linked Vercel project `orbitra-ai`.

## Changes in this follow-up
- Fixed `test/retail-tycoon-auth-context-reset.test.mjs` to accept the compact `useEffect(()=>{` syntax used by `RetailTycoonGame.tsx`.
- Commit: `887657ff0e2f7154eb781c40caa44c91a3f0e667`.
- Verified the updated test regex against the simulator source. The effect is found; checks for immediate game reset, cloud-ready reset, user-scoped save lookup, and stale-response guard all match.
- No production financial rows or Academy audit statuses were modified.

## CI diagnosis
- Android APK download run `52356835066` and Android build run `52356834973`, both on commit `edfac2cc89d643a46b0788bb918b0285ee16acd5`, failed at automated/repository contract tests.
- Exact failure: the new simulator auth-context test could not find the effect because the test regex required whitespace around the arrow while the source uses compact `useEffect(()=>{`.
- APK workflow: 156/157 tests passed; one failed (the new source-contract test).
- Build workflow: the same single test failed.
- Earlier simulator implementation commit `ea30291036e6a3ddb084ac8137b53b476209157f` had successful workflows `52356825149` and `52356825524`.
- The regex correction is committed. GitHub Actions for corrective commit `887657ff0e2f7154eb781c40caa44c91a3f0e667` had not appeared at the time of this checkpoint. Do not claim the corrected CI passed.

## Supabase read-only evidence
Project: `drkfrxudxepyyomlqmxh`.
- `retail_course_chapters`: 864 rows.
- `retail_course_chapter_quality_audit`: 864 rows.
- Audit `semantic_status`: 796 `needs_revision`, 68 `pending`, 0 `pass`.
- `sales`, `sale_items`, `inventory_movements`, `retail_ledger_journals`, `retail_ledger_entries`: 0 rows each.
- Subscription plans present: free, pro, enterprise; all active. Free max_locations=1, Pro=5, Enterprise unlimited.
- RLS enabled on 42/42 public tables; FORCE RLS on 0/42.
- Inspected policies: tycoon saves are user_id-scoped for SELECT/INSERT/UPDATE; simulation rows are owner-scoped; subscription reads require organization membership; published Academy chapter/audit reads are publication-gated.
- No database mutations were performed by these queries.

## Vercel
- Latest observed production deployment: `dpl_2ZASCkYxFp2bwBNhAqS5Qnn8G52N`, state READY.
- URL: https://orbitra-9j1ovuxvr-adilesmana1207-3280.vercel.app
- Source SHA: `2f5a0b511f09bf74cc3c99e963d2e9d1fac35784`.
- This deployment does not include simulator commits `ea302910`, `edfac2cc`, or regex correction `887657ff`.

## Remaining blockers
1. Confirm CI for `887657ff0e2f7154eb781c40caa44c91a3f0e667` and remediate any further failures.
2. Confirm a Vercel production deployment and interactive smoke tests for the latest source.
3. Academy needs substantive semantic review and renderer evidence; no audit status was promoted.
4. POS/simulator → inventory → cash → ledger E2E reconciliation remains unproven; current operational sales and ledger tables are empty.
5. Full real-account tenant adversarial tests and Google OAuth native round-trip remain outstanding.
6. Android release signing is not configured. Workflow logs explicitly require repository secrets `ORBITRA_ANDROID_KEYSTORE_BASE64`, `ORBITRA_ANDROID_KEYSTORE_PASSWORD`, `ORBITRA_ANDROID_KEY_ALIAS`, and `ORBITRA_ANDROID_KEY_PASSWORD`. Debug APKs are not signed release APKs.

No production-ready claim is made; no completion notification is sent.


## Follow-up — tenant loading, POS contract, and current deployment
- `src/components/RetailOperations.tsx`: membership lookup is now wrapped in try/catch/finally. A thrown network/client exception clears tenant-scoped organization/location/product/movement state, invalidates in-flight workspace requests, shows a safe error, and always releases loading.
- Source fix commit: `12b383a3378b33dccec751a290bb7437d4cce363`.
- `test/retail-operations-membership-load.test.mjs`: adds checks for membership exception cleanup and POS safe-integer/duplicate-checkout/atomic-RPC contracts. Test commit: `ac2681937f9a94b14c77a820271ed86e697ebe30`; assertion correction commit: `d3b2e13f39dd8d7d4b978b66596c446f6e065dba`.
- GitHub push workflow lookup for `d3b2e13f39dd8d7d4b978b66596c446f6e065dba` returned no runs. New changes are not CI-verified.
- Supabase current read-only counts: 42 public tables, 42 with RLS, 0 with FORCE RLS. Chapters 864; short content (<3,000 chars) 0; empty/non-array learning objectives 0. Audit: 796 needs_revision, 68 pending. Sales, sale_items, inventory_movements, retail_ledger_journals, retail_ledger_entries all 0 rows.
- Supabase advisor warning: leaked-password protection disabled. No Auth settings mutation tool is exposed in the connected toolset; requires Supabase Auth configuration access.
- Vercel production deployment requested for commit `d3b2e13f39dd8d7d4b978b66596c446f6e065dba`: `dpl_CKLtpbj6QNdbAE7Rc8Wu7rWLs9uu`, URL https://orbitra-k34e6gehk-adilesmana1207-3280.vercel.app. Last observed state BUILDING; no READY or smoke-test claim.
- Previous deployment `dpl_9sXkeWgrL8YmAHgy4bA1EDQgiQaC` is READY for commit `302337334beb5e4ee480f231528bfbfb47853cae`.
- The public web viewer returned inaccessible for the previous production URL; interactive smoke testing remains outstanding.


## CI failure diagnosis and test correction
- Two GitHub Actions runs for commit `d3b2e13f39dd8d7d4b978b66596c446f6e065dba` completed with failure: Android APK download #725 (run `52416037310`) and Android build #583 (run `52416037221`).
- Job logs show 158/159 tests passed; the only failing test was `retail operations always releases loading state when membership lookup throws`.
- Failure cause: the test's regex expected a different string shape for `setOrgId("")`; the source cleanup implementation was present. Corrected the assertion to match the exact empty-string call.
- Assertion correction commit: `84a1122befbcfd55e520e5a225dfc09be9647c5b`.
- GitHub push workflow lookup for this correction commit returned no runs. The correction is committed but still not CI-verified; do not claim test pass.
- Vercel deployment `dpl_CKLtpbj6QNdbAE7Rc8Wu7rWLs9uu` is now READY for source `d3b2e13f39dd8d7d4b978b66596c446f6e065dba`. Build log includes `✓ built in 6.00s` and `Deployment completed`.
