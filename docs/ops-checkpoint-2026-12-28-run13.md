# ORBITRA run 13 checkpoint — 2026-12-28

## Scope
Only `RitelAI-web/orbitra-ai`, Supabase project `drkfrxudxepyyomlqmxh`, and the connected Vercel team/project were inspected.

## Change committed
- Added `supabase/diagnostics/20261228_run13_verified_schema_readiness.sql`.
- Commit: `bff5e41a221b9bd3afcb5b0bd71095555a3a9cbd`.
- The SQL is read-only and uses the actual table names confirmed through `information_schema.tables`.

## Supabase evidence
- `retail_course_chapters`: 864 rows.
- `retail_course_chapter_quality_audit`: 864 rows.
- Audit: 796 `needs_revision`, 68 `pending`; no `pass` rows.
- `sales`, `sale_items`, `inventory_movements`, `retail_ledger_journals`, `retail_ledger_entries`, `simulation_ledger_journals`, `simulation_ledger_entries`: 0 rows.
- Chapter structural query: 864 chapters, 0 blank titles, 0 bodies shorter than 2,500 characters.
- No audit status was modified.
- Earlier guessed relations `academy_chapters` and `retail_sales` do not exist; corrected to verified schema names.

## GitHub CI
- Push workflow for commit `bff5e41a221b9bd3afcb5b0bd71095555a3a9cbd` queued:
  - Run ID `52158830994`, workflow `Build ORBITRA Android APK`, run number 527.
- Prior Android run on commit `134a0df34911a06ee6d72c0e68a58e87351963b7` succeeded and uploaded debug artifact `17992397355` (6,405,106 bytes; SHA-256 `af55b1064806ebeed169785f671c72182d8bf69c7eb13704929a21baddb16a9a`).
- That artifact is debug, not signed release.

## Vercel
- Team: `team_sI9SWO8IlYIrllq2KBmKWdrG`.
- Existing project: `orbitra-ai`, ID `prj_6oEPJ0PJXERp1MEsuD8JlVpTKXck`.
- Project currently reports `repo: null`, `repoType: null`; team Git-linked project list is empty.
- No deployment exists yet for commit `bff5e41a221b9bd3afcb5b0bd71095555a3a9cbd`.
- Do not claim a production deployment or smoke test for this commit.

## Remaining blockers
- Full academic semantic review and actual rendered evidence for 864 chapters.
- Real POS/simulator transaction and stock/cash/ledger reconciliation.
- Adversarial tenant isolation and real Google OAuth round-trip.
- Android release signing and direct public `.apk` URL.
- Reconnect existing Vercel project to the intended GitHub repository or otherwise establish an authorized deployment path; then production smoke test.
