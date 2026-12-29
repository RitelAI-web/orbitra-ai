# ORBITRA run 25 follow-up — CI diagnosis and regression repair

## Additional commits
- `276ddd7794d70c822fe61fd8d75507103ed24a75`: scope the POS cart-clear assertion to the checkout function, avoiding a false failure caused by an earlier organization-reset `setCart([])`.
- `b983078733d940c3ade3755f49d29fb21aa3ad2b`: update the repository contract test from the old line-filter implementation to the new grouped, balanced-journal restore contract.

## CI evidence
The first test run for the simulator change was not clean:
- Run `52529485737` / Android build #607 failed repository contract tests.
- 165 of 167 tests passed; 2 assertions were stale test expectations, not runtime test crashes.
- Failed test 42 searched the whole POS file and found an earlier reset `setCart([])`; it now scopes the ordering check to `async function checkout()`.
- Failed test 117 expected the previous `raw.ledger.filter(...)` implementation; it now asserts grouped ledger validation.

New workflow runs triggered by the corrected test commit:
- Android APK download #749: `52529656673` — queued at checkpoint.
- Android build #609: `52529656720` — queued at checkpoint.

## Vercel evidence
- Project `orbitra-ai` exists: `prj_6oEPJ0PJXERp1MEsuD8JlVpTKXck`.
- Existing latest READY production deployment is `dpl_6J69p28KNdeKBzeBv7Gks1cUiN5W`, source SHA `76ad0dea0928af5599428c483790a0517c1623a2`; it does not contain run 25 simulator changes.
- Vercel Git deployment context reports no linked Git projects for the account. The project deployment history does show historical GitHub metadata for `RitelAI-web/orbitra-ai`. Do not claim run 25 is deployed.
- Wait for the new CI runs before creating a production deployment from the new SHA.

## Supabase
Read-only checks remain: 864 chapters, 842 published, 0 quality-audit pass; sales, inventory movements, retail ledger journals, and retail ledger entries each have 0 rows. RLS enabled on 42 public tables; FORCE RLS on 0 tables.

## Release and remaining gates
No signed release APK/AAB was generated. The workflow runs remain queued. Android signing credentials remain owner-controlled; do not invent or expose secrets. Production smoke test, native OAuth round-trip, adversarial tenant tests, full Academy render review, and real POS-to-ledger reconciliation remain open.
