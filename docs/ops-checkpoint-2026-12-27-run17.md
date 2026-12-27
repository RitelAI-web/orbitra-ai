# ORBITRA run 17 checkpoint — 2026-12-27

## Scope
Only GitHub repository RitelAI-web/orbitra-ai, Supabase project drkfrxudxepyyomlqmxh, and connected Vercel project orbitra-ai.

## Changes committed
1. `src/components/FinanceAnalytics.tsx`
   - Added request sequencing to the finance report loader.
   - Captures the selected organization ID for all parallel report queries.
   - Discards responses from stale organization requests after a fast organization switch or unmount.
   - Surfaces location-query failures instead of silently presenting an empty branch selector.
   - Commit: `8d52b896c00adcfce4393647b2067de8a8d94313`.
2. `test/finance-organization-load-race.test.mjs`
   - Regression contracts for stale-response rejection, organization-scoped queries, cleanup invalidation, and location error handling.
   - Commit: `23acb700a7bf4e7b3921f2f8036990a66a10f773`.
3. `test/academy-visualization-renderer-contract.test.mjs`
   - Regression contracts for all seven explicitly supported renderer families and accessible interactive controls.
   - Commit: `0f4cdf32dbf53bf1796b4228a234afd3b60c483e`.

## Supabase read-only evidence
- `retail_course_chapters`: 864 rows.
- `retail_course_chapter_quality_audit`: 864 rows.
- `visualization` JSONB is non-null/non-empty for all 864 chapters.
- Effective renderer kind (`coalesce(kind,type)`) distribution:
  - process_flow 811
  - dashboard 18
  - audience_matrix 14
  - argument_map 6
  - customer_journey 5
  - editing_checklist 5
  - fishbone 5
- No chapter has both `kind` and `type` absent.
- Transaction counts: sales 0; sale_items 0; inventory_movements 0; ledger journals 0; ledger entries 0; simulations 1; simulation_transactions 0.
- RLS is enabled on the 10 inspected public tables: inventory_movements, locations, organizations, products, retail_ledger_entries, retail_ledger_journals, sale_items, sales, simulation_transactions, simulations.
- No audit status was modified.

## CI
- Commit `23acb700a7bf4e7b3921f2f8036990a66a10f773` triggered:
  - Build ORBITRA Android APK run 52121887118 — IN_PROGRESS at last query.
  - Android APK download run 52121887834 — IN_PROGRESS at last query.
- Commit `0f4cdf32dbf53bf1796b4228a234afd3b60c483e` is newer; its workflows were not yet queried at checkpoint creation.
- No local test execution is claimed. Automated test results must be taken from the new push workflows.

## Vercel
- Latest confirmed READY production deployment at time of checkpoint:
  - ID `dpl_EMAic7Ji2FMoC7M1cAz6gNGoQG3b`
  - URL https://orbitra-d1l6v31q5-adilesmana1207-3280.vercel.app
  - Git commit `43231df1723cfce05a0824dc3fe0885f6f03ce5`
- This deployment does not contain run 17 finance/test changes.
- Browser-level production interaction smoke test has not been evidenced.

## Blockers
- Academy content still requires substantive academic review and rendered proof for all chapters; no audit pass statuses.
- POS/simulator transaction through inventory, cash and balanced ledger not proven; transaction tables remain empty.
- Tenant adversarial tests and real Google OAuth account round-trip not proven.
- Android signed release and public direct .apk blocked by owner signing secrets:
  ORBITRA_ANDROID_KEYSTORE_BASE64, ORBITRA_ANDROID_KEYSTORE_PASSWORD, ORBITRA_ANDROID_KEY_ALIAS, ORBITRA_ANDROID_KEY_PASSWORD.
- Latest code CI and production deployment for run 17 pending.
