# ORBITRA run 16 checkpoint — 2026-12-27

## Scope
Only GitHub repository RitelAI-web/orbitra-ai, Supabase project drkfrxudxepyyomlqmxh, and connected Vercel project orbitra-ai.

## Implemented changes
- `src/components/FinanceAnalytics.tsx`: added an in-flight lock for expense creation to prevent rapid duplicate submissions; requires a safe positive integer rupiah amount; always releases lock and busy state in finally; reports insert/network errors.
- `test/finance-expense-guard.test.mjs`: regression test checks safe integer validation, organization/location scoping, duplicate-submit lock, and finally cleanup.
- Commits:
  - `81cdf09002303dacf5a366bac776e0d68fe144e7` — finance guard implementation (followed by formatting correction).
  - `7fd0e62b018f68091da825397ab406302b355aff` — corrected source newline after immediate read-back.
  - `21ab86f6592bd5b7e339834dcefb012e6c285a8b` — finance regression test.

## Supabase evidence (read-only, 2026-12-27)
- Academy: 864 chapters, 54 distinct course documents, 0 blank titles, 0 chapters under 2,500 chars, average 7,664 chars.
- Audit: needs_revision 796 (73 timestamped, all 796 have notes); pending 68 (0 timestamped, 5 have notes); pass 0.
- Transaction counts: sales 0; sale_items 0; inventory_movements 0; ledger journals 0; ledger entries 0; simulations 1; simulation_transactions 0.
- RLS enabled on all 11 inspected tenant/transaction tables.
- RPC functions `complete_retail_sale` and `apply_simulation_transaction`: SECURITY DEFINER false; authenticated EXECUTE true.
- Policy expressions were inspected. Tenant checks include private.is_org_member / private.has_org_role for organization-owned data; simulation tables use owner_id = auth.uid() through parent simulation. This is metadata review only, not an adversarial multi-user test.
- Chapter sample (first 12 rows) has unique topical headings and 3,842–9,214 characters in the sample. Renderer source in `src/components/LearningCenter.tsx` uses React elements for headings, lists, blockquotes and tables. This does not establish all 864 visualizations render correctly.

## CI
- Push workflows triggered for commit `21ab86f6592bd5b7e339834dcefb012e6c285a8b`:
  - Build ORBITRA Android APK run `52114764880` — IN PROGRESS at checkpoint.
  - Android APK download run `52114764917` — IN PROGRESS at checkpoint.
- Job steps had reached Node setup; application tests/build not yet reported complete.
- Existing Android workflow is configured to produce debug APK when signing secrets are absent. Four owner secrets remain required for signed release:
  `ORBITRA_ANDROID_KEYSTORE_BASE64`, `ORBITRA_ANDROID_KEYSTORE_PASSWORD`, `ORBITRA_ANDROID_KEY_ALIAS`, `ORBITRA_ANDROID_KEY_PASSWORD`.

## Vercel
- Explicit production deployment created from GitHub main commit `21ab86f6592bd5b7e339834dcefb012e6c285a8b`.
- Deployment ID `dpl_GJwY16UAFaJbymbk7hqfqQSfAf81`.
- URL `https://orbitra-9x8ekydlb-adilesmana1207-3280.vercel.app`.
- State BUILDING at checkpoint; no browser interaction smoke test yet.

## Blockers / release gate
- No authenticated POS/simulator transaction evidence through stock, cash and balanced ledger; transaction tables are empty.
- Academic content review and all-chapter rendered visual verification incomplete; no audit status changed.
- Tenant cross-organization adversarial tests and real Google OAuth account round-trip remain unproven.
- Android signed release and direct downloadable .apk blocked by missing signing secrets.
- CI and Vercel build still running at checkpoint.

## Delivery refresh — 2026-12-27 20:19 Asia/Jakarta
- Android build run 52114764880: npm install and repository contract tests SUCCESS; web build SUCCESS; Android project generation, OAuth deep-link registration, Capacitor sync and signing-configuration step SUCCESS; APK build still IN_PROGRESS.
- Android APK workflow run 52114764917: npm test SUCCESS; web build SUCCESS; Android generation and OAuth deep-link registration SUCCESS; branding step IN_PROGRESS.
- Production deployment for code/test commit 21ab86f6592bd5b7e339834dcefb012e6c285a8b: dpl_GJwY16UAFaJbymbk7hqfqQSfAf81, https://orbitra-9x8ekydlb-adilesmana1207-3280.vercel.app, BUILDING.
- Production deployment for checkpoint commit 3cd8b2a470c9d85c022f4eed652c054f20e73f1e: dpl_CWpG5dhNu6RN68FDv2c2fX88gNLC, https://orbitra-mxsb09zf8-adilesmana1207-3280.vercel.app, QUEUED.
- Browser fetch of the first deployment URL returned an inaccessible URL error; no production browser smoke test claimed.
- Latest source change adds expense write locking and integer rupiah validation in FinanceAnalytics; regression test committed at 21ab86f6592bd5b7e339834dcefb012e6c285a8b.
