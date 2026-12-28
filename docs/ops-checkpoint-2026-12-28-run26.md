# ORBITRA operations checkpoint — 2026-12-28 run 26

## Scope
Repository: RitelAI-web/orbitra-ai
Supabase project: drkfrxudxepyyomlqmxh
Vercel project: orbitra-ai

## New verification in this run

### GitHub Actions
- Workflow: Build ORBITRA Android APK
- Run: 553 / 52255684609
- Source commit: 6d54a3eefeb6457e7e0f3cf11e89ae3d3d3e0ae6
- Conclusion: SUCCESS
- Contract tests and web build completed successfully.
- Android project generation, OAuth deep-link registration, Capacitor sync, APK assembly, and artifact upload completed successfully.
- Signed APK GitHub Release publication was SKIPPED because optional release signing configuration is absent.
- Artifact: ORBITRA-Android-Debug, id 18034525366, 6,405,833 bytes, SHA-256 93e3d711a74cec8ae56e2be631c9b7902c7bb4aa35a805fd698e24e3ae1430fb.
- This is a debug artifact, not a signed distributable release APK.

### Supabase read-only checks
Queries:
```sql
select 'retail_course_chapters', count(*) from public.retail_course_chapters
union all select 'retail_course_chapter_quality_audit', count(*) from public.retail_course_chapter_quality_audit
union all select 'sales', count(*) from public.sales
union all select 'sale_items', count(*) from public.sale_items
union all select 'inventory_movements', count(*) from public.inventory_movements
union all select 'retail_ledger_journals', count(*) from public.retail_ledger_journals
union all select 'retail_ledger_entries', count(*) from public.retail_ledger_entries
union all select 'simulation_transactions', count(*) from public.simulation_transactions;
```
Results: 864 chapters; 864 audit rows; 0 sales; 0 sale items; 0 inventory movements; 0 retail ledger journals; 0 retail ledger entries; 0 simulation transactions.

Audit distribution:
```sql
select semantic_status, count(*) from public.retail_course_chapter_quality_audit group by semantic_status;
```
Results: needs_revision=796, pending=68. No pass rows.

Content shape:
```sql
select count(*) as chapters,
 count(*) filter (where length(coalesce(content,'')) >= 3000) as content_at_least_3000,
 count(*) filter (where visualization is not null) as with_visualization,
 count(*) filter (where jsonb_typeof(exercises)='array') as exercises_array
from public.retail_course_chapters;
```
Results: 864 total; 864 content >= 3000 characters; 864 visualization non-null; 864 exercises arrays. These structural counts do not prove semantic uniqueness, pedagogical quality, or browser rendering.

### Vercel
Latest production deployment verified via deployment API:
- ID: dpl_FviqBQ72DZDBhbTPJ5C7DzqtGEWe
- URL: https://orbitra-5pyfz9grg-adilesmana1207-3280.vercel.app
- Alias: https://orbitra-ai-six.vercel.app
- State: READY
- Source SHA: 7eeb4890a9b38cd3eee8328902e8c976c17f3b0a
- Git source: RitelAI-web/orbitra-ai
- READY is deployment status only; interactive production smoke tests remain unverified.

## Prior code changes retained
- Academy fenced-code rendering and regression contract test.
- Simulator per-journal debit/credit balance indicator and regression contract test.
- Commits: 6d54a3eefeb6457e7e0f3cf11e89ae3d3d3e0ae6, c0e92503923b238798bfcb2c05aa613af5410879, 2889f6d6509494311a40f29a713b47ca40379282, a30248505cc532e488c56cfb5e3b6204961d4081.

## Outstanding blockers
- 796 Academy audit rows need revision; 68 pending. No pass statuses were changed. Full semantic review and browser render evidence for all 864 chapters remain outstanding.
- Simulator remains an educational sandbox. It is not connected end-to-end to operational POS, inventory, cash, and retail ledger.
- No operational sales or ledger rows exist to reconcile.
- Multi-organization users still fail closed; an explicit active-organization selector and selected-tenant propagation across modules are outstanding.
- RLS was previously observed enabled on inspected tables, while FORCE RLS was not enabled; adversarial cross-tenant tests remain outstanding.
- Google OAuth real-account native round-trip and leaked-password protection remain unverified.
- Signed release APK/AAB remains blocked by missing owner signing secrets. Do not create replacement signing keys.
- Production interactive smoke tests remain outstanding.

## Run-end status
Not production-complete. No completion notification should be sent.

## Follow-up execution — 2026-12-28 17:19 Asia/Jakarta

### Tenant-selection correction
- Updated `src/components/RetailOperations.tsx` so the workspace only auto-selects an organization when exactly one membership exists.
- Multi-organization accounts remain unselected and must explicitly choose an organization in the component selector; this removes a path that previously silently chose `rows[0]`.
- Code commit: `23a09833b790645fee0fcf148d5fff607a2b09bd`.
- Added `test/retail-operations-multi-org-selection.test.mjs` with source-contract assertions for sole-membership selection and rejection of implicit first-row selection.
- Test commit: `73a6aacc78ad8d3627c827a350106779d0f4402f`.
- The test has been committed but not executed in GitHub Actions; `fetch_commit_workflow_runs` for the new SHA returned an empty list. Do not claim CI pass.

### Fresh Supabase verification
- Correct chapter table is `public.retail_course_chapters` (not `academy_chapters`).
- Counts: chapters 864; audit rows 864; sales 0; sale_items 0; inventory_movements 0; retail_ledger_journals 0; retail_ledger_entries 0; simulation_transactions 0.
- Audit distribution: needs_revision 796; pending 68; pass 0.
- Structural checks: content length >=3000 for 864/864; visualization non-null for 864/864; exercises JSON array for 864/864. These are structural only, not semantic or render proof.
- Catalog plan/subscription query: one `free/active` organization subscription.
- `pg_class` check: RLS enabled on all 10 inspected tables; FORCE RLS false on all 10.

### Fresh Vercel deployment
- Explicitly deployed the new GitHub commit through the connected Vercel project.
- Deployment ID: `dpl_XS17QrkAzDy6W34YwbvJQr3GHeoc`.
- URL: https://orbitra-c6gblfk0j-adilesmana1207-3280.vercel.app
- Source SHA: `73a6aacc78ad8d3627c827a350106779d0f4402f`.
- State at checkpoint: INITIALIZING; production smoke test not yet run.

### Remaining blockers
- New tenant regression test has no associated GitHub Actions run yet.
- Deployment is not READY yet.
- No live POS sale, stock movement, cash reconciliation, or operational ledger entries exist.
- 796 Academy reviews need revision; 68 pending; no semantic passes.
- Full browser rendering evidence for 864 chapters is absent.
- Simulator remains separate from operational POS/ledger.
- RLS is enabled but FORCE RLS is false on inspected tables; adversarial cross-tenant tests remain outstanding.
- Signed release APK/AAB remains blocked by owner signing secrets; do not generate replacement signing keys.
- Native Google OAuth real-account round-trip and production interaction smoke tests remain unverified.
