# ORBITRA operational checkpoint — 2026-12-28 run 17

## Scope
Only GitHub `RitelAI-web/orbitra-ai`, Supabase project `drkfrxudxepyyomlqmxh`, and Vercel project `orbitra-ai`.

## Fresh verification
- Supabase row counts: `retail_course_chapters=864`, `retail_course_chapter_quality_audit=864`, `sales=0`, `inventory_movements=0`, `retail_ledger_journals=0`, `retail_ledger_entries=0`.
- RLS policies inspected for memberships, locations, retail_expenses, sales, inventory_movements, ledger journals/entries, simulations and simulation_transactions. All inspected tables have RLS enabled; FORCE RLS is false. Policy expressions show expense insert requires owner/admin/manager and created_by=auth.uid(); sales insert allows owner/admin/manager/staff; inventory movement insert allows owner/admin/manager/staff. No live cross-tenant adversarial test was run.
- GitHub push workflows for test commit `3ad96820e8d112d631fbc7ddd1e34958c059f8a5`: Android build #532 and APK download #676 both completed successfully.
- Android build job steps: dependency install, repository contract tests, web build, Android generation, OAuth deep-link registration, Capacitor sync and APK build succeeded. Signed APK release step was skipped. Debug artifact ID `18004152212`, size 6,405,201 bytes, digest `sha256:16d90b4492eac00a2c72e75f350405adf05b43661e7e404aadaaaa0fc5d302e4`.
- Vercel deployment `dpl_8q8bTi2mhk46MqxYhNbDSeZMrPvu` is READY, production target, commit `3ad96820e8d112d631fbc7ddd1e34958c059f8a5`, URL `https://orbitra-jhb8x42mc-adilesmana1207-3280.vercel.app`.
- Vercel checkpoint deployment `dpl_FUdL2EFUNnmyf8S3CkfgU6hv5CZV` is READY, commit `5631c0841fcbe0189d55bfd730d249b266372475`.

## Changes in this run
- No application source or production database data was modified in this verification run.
- This checkpoint records newly verified workflow, RLS policy and deployment evidence.

## Open blockers
- Academic review and render evidence for all 864 chapters.
- POS/simulator transaction through inventory, cash/bank and balanced ledger; production transaction tables remain empty.
- Adversarial tenant-isolation and subscription authorization tests.
- Real Google OAuth round-trip on Android.
- Signed release APK/AAB, installation and launch smoke test; release publication step was skipped.
- Interactive production smoke test remains unverified; Vercel READY is deployment readiness, not proof of authenticated business flows.
