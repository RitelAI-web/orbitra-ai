# ORBITRA operational checkpoint — 2026-12-28 run 18

## Scope
Only GitHub `RitelAI-web/orbitra-ai`, Supabase project `drkfrxudxepyyomlqmxh`, and connected Vercel project `orbitra-ai`.

## Changes committed
- `src/lib/finance-validation.ts`: shared `parseRupiahAmount` parser accepts positive whole rupiah only and rejects decimals, signs, exponent notation, malformed values and unsafe integers.
- `src/components/FinanceAnalytics.tsx`: expense form and write path use the shared parser before insert; existing active-organization location check and duplicate-submit lock remain.
- `test/finance-rupiah-validation.test.mjs`: positive, malformed, fractional, exponent and unsafe integer cases.
- `test/finance-active-organization-expense.test.mjs` and `test/finance-expense-guard.test.mjs`: aligned source-contract assertions with shared parser.
- `supabase/diagnostics/20261228_run18_parallel_quality_and_transaction_gates.sql`: read-only diagnostics for Academy structure, exact duplicate bodies, subscriptions, balanced retail journals, transaction volumes and tenant RLS posture.

## CI evidence and correction
- Android build run #536 (ID `52194242407`) failed at repository contract tests: two older tests asserted inline `Number.isSafeInteger` checks inside FinanceAnalytics after validation was intentionally extracted to a shared helper.
- Failure was diagnosed from job `161400848996` logs. Assertions were updated to inspect the shared helper and component integration.
- Android build #538 (ID `52194345400`) advanced past repository contract tests, web build, Android generation, OAuth deep-link registration, Capacitor sync, alternate Maven mirror, and optional signing-configuration step. APK assembly was still in progress at the final check. APK workflow #681 (ID `52194345389`) passed automated application tests, web build and Android generation; branded launcher step was still in progress. Neither workflow is complete yet.
- Prior build #532 on commit `3ad96820e8d112d631fbc7ddd1e34958c059f8a5` passed, but produced debug APK only; release signing was skipped.

## Supabase verification
- Academy rows: 864; audit rows: 864.
- Audit distribution: 796 `needs_revision`, 68 `pending`, 0 `pass`.
- Structural query by audit status: 0 chapters under 2,500 chars; 0 missing learning objectives; 0 missing exercises; 0 missing visualization values. These checks do not establish semantic correctness or render quality.
- Subscription: one organization, plan `free`, status `active`, plan catalog row active.
- Transaction volumes: sales 0, sale_items 0, inventory_movements 0, retail_ledger_journals 0, retail_ledger_entries 0, simulation_transactions 0.
- Retail ledger: 0 journals, 0 unbalanced journals (not evidence of a live transaction reconciliation).
- Twelve critical organization/retail/subscription tables have RLS enabled, FORCE RLS false; policy counts were returned. No adversarial two-tenant test executed.

## Vercel
- Project `orbitra-ai`, ID `prj_6oEPJ0PJXERp1MEsuD8JlVpTKXck`.
- Production deployment created for source commit `8ce15bb0f351ad3119465f40238afc097af57236`: `dpl_9UTpwrXrxiDZZvKY5kLkGHWt3hFJ`, URL `https://orbitra-oit517tmb-adilesmana1207-3280.vercel.app`.
- Final observed state: READY, production target. Build logs show GitHub clone at commit `8ce15bb`, `npm install` audited 344 packages with 0 vulnerabilities, `tsc -b && vite build` completed, Vite transformed 1,843 modules, and Vercel marked deployment READY. Interactive authenticated production smoke test remains unverified.
- Previous run #17 deployment `dpl_FUdL2EFUNnmyf8S3CkfgU6hv5CZV` is READY, but it predates run 18 source changes.

## Open blockers
- New CI #538 / APK #681 are still running; contract tests and web build passed in both relevant workflows, Android APK assembly and branded APK smoke stages not yet complete. Prior #536 failure from stale test assertions is corrected.
- Signed Android release APK/AAB, installation and launch smoke test not verified.
- Interactive production login and business-flow smoke tests not verified.
- Google OAuth native round-trip not verified with a real account/device.
- POS/simulator end-to-end transaction with stock, cash/bank and balanced ledger not performed in a controlled test organization.
- Tenant isolation adversarial tests and backend subscription entitlement tests incomplete.
- Academy semantic review and rendered visual evidence for all 864 chapters incomplete; audit statuses unchanged.
