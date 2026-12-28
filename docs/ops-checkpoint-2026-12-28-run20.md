# ORBITRA Operations Checkpoint — 2026-12-28 Run 20

Scope: GitHub `RitelAI-web/orbitra-ai`, Supabase `drkfrxudxepyyomlqmxh`, and Vercel project `orbitra-ai` only.

## Changes committed
- `src/components/FinanceAnalytics.tsx`: rupiah amount field now uses text + numeric input mode, ASCII digit pattern, and 16-character cap so raw invalid input reaches the shared strict parser rather than browser number coercion. Commit: `68023d72a6c2f18cd1aba665ae08f622e4834d7c`.
- `test/finance-input-contract.test.mjs`: added regression checks for digit-only input contract and selected-organization location scoping. Commit: `f1776deb064487f859a053d1ea9894af488db3ea`.
- `supabase/diagnostics/20261228_run20_parallel_snapshot.sql`: added read-only Academy/audit, POS/inventory/ledger count, and RLS/force-RLS queries. Commit: `90d536dd334a6960fcc2e025b47a3be9850b4a2b`.

## Supabase verification
Project status: `ACTIVE_HEALTHY`, PostgreSQL 17.12, region `ap-southeast-1`.
- Academy chapters: 864.
- Audit rows: 864; `needs_revision=796`, `pending=68`; no pass rows returned.
- Sales, sale_items, inventory_movements, retail_ledger_journals, retail_ledger_entries: all 0.
- RLS enabled on 11 checked tables (organizations, memberships, locations, products, sales, sale_items, inventory_movements, retail_ledger_journals, retail_ledger_entries, retail_course_chapters, retail_course_chapter_quality_audit).
- FORCE RLS enabled on 0 of those 11 tables.
- First 8 sampled chapters had non-empty titles, 4,235–7,991 content characters, visualization JSON objects, and exercises JSON arrays. This is structural sampling, not substantive academic review or render evidence.

## GitHub Actions evidence
- Android build run #539, ID `52208699594`: SUCCESS. Repository contract tests and web build succeeded; APK assembled. Signed APK release step was skipped.
- Android APK workflow #682, ID `52208699543`: SUCCESS. Automated tests, web build, branding, OAuth deep-link registration, HTTP smoke test, emulator install/launch succeeded. Signed AAB/APK and direct signed APK publication/download steps were skipped.
- Debug artifacts: build #539 artifact ID `18015831330`, SHA-256 `4600129b12d6c6940e09fd0e2ec9eefb8bd4bc7aacecd062831b3c4aeba3564f`; APK workflow #682 artifact ID `18015967023`, SHA-256 `8bac2dcef81cc805568ec4e0b9f54863b9fbaa606eb1b97ea44fcf896baad05e`.
- A push workflow lookup for commit `90d536dd334a6960fcc2e025b47a3be9850b4a2b` returned zero runs. Do not treat the new finance input regression test as CI-passed until a run is observed for its commit.

## Vercel
- Project ID: `prj_6oEPJ0PJXERp1MEsuD8JlVpTKXck`.
- Deployment `dpl_VLPXMCHTQhoyCkDaFpE8TX1pENBQ` targets production from commit `90d536dd334a6960fcc2e025b47a3be9850b4a2b`; last observed state BUILDING. URL: https://orbitra-7h0y0g22b-adilesmana1207-3280.vercel.app
- Earlier deployment from commit `688664669af103ce5e0f0e06519227906b299ad2` is READY, but does not include the run-20 finance input change.

## Blockers / not passed
- No actual POS sale, stock movement, cash reconciliation, or ledger journal has been recorded; do not create synthetic production transactions.
- Academic content needs substantive review and render evidence across all 864 chapters; no audit status was changed.
- Tenant isolation adversarial tests and live Google OAuth round-trip remain unverified.
- Android signed release configuration is absent/inactive; debug artifacts are not release APKs.
- Latest Vercel deployment has not yet reached READY or passed independent interactive smoke tests.
