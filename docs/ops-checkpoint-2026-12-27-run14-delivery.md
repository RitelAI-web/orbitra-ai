# ORBITRA run 14 delivery addendum — 2026-12-27

## Final code/test state at 17:20 Asia/Jakarta
- Latest code commit with source/test changes: `b35dc6f9b3558ecb66282a8a6e155c88f0e4ff46`.
- Run `52094156477` (Android APK download #659): dependency installation and `npm test` completed successfully; web build was still in progress at last check.
- Run `52094156346` (Build ORBITRA Android #510): dependency installation and repository contract tests completed successfully; web build was still in progress at last check.
- Earlier Android APK workflow `52087270582` completed successfully as debug-only. Its signed APK/AAB verification, GitHub Release publication, and direct download steps were skipped because signing secrets are absent.
- Artifact `ORBITRA-Android-APK-debug` from run `52087270582` is 6,466,367 bytes, SHA-256 `bed1e3900910d7bbd5e99da24fa18d221b35fdda3a0b18ea4c2fe7a17f4c316b`. It is not a release APK.

## Vercel deployment
- Deployment: `dpl_N23pH3U2mxpWEGdmcWdSxxs4v1T5`
- Commit: `078d573ec78749ba3d0e11ad61a0d190dfaa8930`
- URL: `https://orbitra-k9dwe9hnr-adilesmana1207-3280.vercel.app`
- State at last check: BUILDING.
- Vercel project ID: `prj_6oEPJ0PJXERp1MEsuD8JlVpTKXck`.
- Existing production alias `https://orbitra-ai-six.vercel.app` could not be opened by public web retrieval during this run. The previous Android workflow's HTTP smoke test passed against that configured alias, but that is not a browser-level interaction test.

## Supabase
- Project: `drkfrxudxepyyomlqmxh`.
- Academy structural profile: 864 chapters; 0 blank titles; 0 content shorter than 2,500 characters; minimum 3,000, average 7,664, maximum 13,571 characters; 0 missing objectives, case study, exercises, simulation, or visualization JSON.
- Audit: 796 needs_revision (73 with audited_at), 68 pending (0 with audited_at), 0 pass. No status changed.
- Transaction counts: sales 0; sale_items 0; inventory_movements 0; ledger journals 0; ledger entries 0; simulations 1; simulation transactions 0.

## Remaining blockers
- Academy structural completeness does not equal academic correctness; 864 substantive reviews and visual renderer verification remain open.
- POS/simulator to inventory/cash/ledger has no real transaction evidence in production.
- Tenant adversarial isolation and Google OAuth round-trip remain unproven.
- Owner/admin must configure all four Android signing secrets before signed APK/AAB release and direct-download verification.
