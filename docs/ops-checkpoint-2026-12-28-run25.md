# ORBITRA operations checkpoint — 2026-12-28 run 25

## Scope
Repository: RitelAI-web/orbitra-ai
Supabase project: drkfrxudxepyyomlqmxh
Vercel project: orbitra-ai

## Changes committed
- src/components/LearningCenter.tsx — FormattedLesson now renders fenced Markdown code examples as readable, horizontally scrollable code blocks instead of merging them into prose.
- test/academy-fenced-code-renderer.test.mjs — contract test for fenced code block rendering.
- src/components/RetailTycoonGame.tsx — simulator journal card now compares each journal's total debit and credit and displays a warning when they differ; it no longer unconditionally labels every journal balanced.
- test/simulator-ledger-balance-indicator.test.mjs — contract test for per-journal debit/credit indicator.

Commits:
- 6d54a3eefeb6457e7e0f3cf11e89ae3d3d3e0ae6 — Academy fenced code renderer
- c0e92503923b238798bfcb2c05aa613af5410879 — simulator journal balance indicator
- 2889f6d6509494311a40f29a713b47ca40379282 — Academy renderer test
- a30248505cc532e488c56cfb5e3b6204961d4081 — simulator ledger test

## Supabase read-only verification
Project connection reports ACTIVE_HEALTHY.
Query:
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
Results: 864 chapters; 864 audit rows; sales, sale_items, inventory_movements, retail_ledger_journals, retail_ledger_entries, and simulation_transactions all 0.
Audit distribution: needs_revision=796, pending=68; no pass rows.
RLS enabled on 9/9 inspected tables; FORCE RLS enabled on 0/9.

## GitHub Actions
Prior Android workflows on commit 027bc5b4a7e0b7ca43c3226beda784afc3a4d56c completed successfully:
- Build ORBITRA Android APK run 552 (52246950844): contract tests, web build, Android project generation, deep-link registration, Capacitor sync, APK assembly, artifact upload all succeeded.
- APK download run 694 (52246950893): application tests and web build succeeded; debug APK artifact uploaded.
- Artifact 18028914481, 6,405,781 bytes, SHA-256 abef2bc83b1363869cbe300ba5bfd549680e0a26f2088714f991bf4cea335ada.
- Signed release publication was skipped because repository signing secrets are not configured. This is a debug APK, not a distributable signed release.

## Vercel
Latest previously verified production deployment:
- ID dpl_8rigxqir7qBsmnxomcFAadJk4cKT
- URL https://orbitra-5kjyo3vpw-adilesmana1207-3280.vercel.app
- State READY
- Source commit 5f07339576d5df198da77737fb1ef0e4bb1a2f33
- Git source RitelAI-web/orbitra-ai
A fresh deployment for run 25 must be checked after this checkpoint commit. READY alone is not an interactive smoke test.

## Outstanding blockers
- Academy 864 chapters remain needs_revision/pending; no audit rows were promoted to pass. Browser render evidence for every chapter is not available.
- The new code-block renderer change has not yet been validated by a new CI run or browser screenshot.
- Simulator is still an educational sandbox; no actual operational POS transaction was recorded. The new indicator only exposes an unbalanced journal if one exists; it does not connect game data to production ledger.
- No POS/inventory/cash/ledger production transaction exists for end-to-end reconciliation.
- Multi-organization accounts still fail closed; an explicit active-organization switcher and propagation of selected tenant context across modules remain to be implemented.
- RLS enabled on inspected tables, but FORCE RLS is disabled on all 9. Cross-tenant adversarial tests remain outstanding.
- Google OAuth native round-trip and leaked-password protection are unverified.
- Android signed release APK/AAB publication remains blocked by missing repository signing secrets.
- Latest production interactive smoke test remains unverified.

## Run-end status
This checkpoint records actual source changes and read-only database verification. It does not claim production completion.

## Final delivery verification (2026-12-28 15:19 Asia/Jakarta)
- GitHub Actions lookup for checkpoint commit d2ad79ee8ea94beb6b8a4217e368464b27a0d73c returned no push workflow runs. The new Academy and simulator contract tests are committed but are not yet verified by CI.
- Latest prior Android run 552 completed SUCCESS on commit 027bc5b4a7e0b7ca43c3226beda784afc3a4d56c. APK debug artifact 18028914481 is 6,405,781 bytes, SHA-256 abef2bc83b1363869cbe300ba5bfd549680e0a26f2088714f991bf4cea335ada. Release signing step was skipped; this is not a signed release.
- Created fresh Vercel production deployment from exact checkpoint SHA d2ad79ee8ea94beb6b8a4217e368464b27a0d73c:
  - ID dpl_2rpdS3Zeaducj6gFF7be7eez8sT3
  - URL https://orbitra-5igtrl8jh-adilesmana1207-3280.vercel.app
  - State BUILDING at final inspection.
- Browser open of the new Vercel URL returned an accessibility error; production UI smoke test remains unverified.
- Current public search results for “Orbitra AI” include orbitrai.com, an Istanbul-based enterprise AI automation company founded in 2026. Its own about page states it is separate from other Orbitra businesses. This is not evidence about the owner's retail app.
