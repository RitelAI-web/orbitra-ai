# ORBITRA operational checkpoint — 2026-12-29 follow-up

## Scope
Repository: RitelAI-web/orbitra-ai (main)
Supabase project: drkfrxudxepyyomlqmxh
Vercel project: orbitra-ai

## Changes committed
- Simulator fix: `a08628c3e6e67d64dd2100c1b6b1ab702024956f`
  - Tracks the pending debounced cloud-save timer.
  - Clears the timer when a save effect is replaced or unmounted.
  - Cancels a pending save before the user-triggered reset waits for the write queue and deletes the cloud save.
- Regression test: `302337334beb5e4ee480f231528bfbfb47853cae`
  - Asserts timer tracking, cleanup, and reset-time cancellation.
- Current source blob SHAs observed after commits:
  - RetailTycoonGame.tsx: `72348d89556f783cbe6760450dc63247dae3c4d5`
  - retail-tycoon-auth-context-reset.test.mjs: `eb3d40540c1df25b8b4f483ef4aa5125a246dec7`

## CI evidence
- Latest prior Android APK workflow #720, run 52387983448: SUCCESS.
- Its artifact is debug only, 6,467,153 bytes, artifact 18089701131, digest sha256:fc3fbd20f160e6100de0f4d7dfd3e611f1b26e5fdeee4b655bb7c4513eb64d3d.
- The workflow explicitly skipped signed AAB, signed APK verification, direct signed APK publication, and direct-download verification.
- GitHub returned no push workflow runs for commit 302337334beb5e4ee480f231528bfbfb47853cae; therefore the latest timer-cancellation change is NOT yet CI-verified.

## Supabase read-only verification
- `retail_course_chapters`: 864 rows.
- `retail_course_chapter_quality_audit`: 864 rows.
- Relevant tables sales, sale_items, inventory_movements, retail_ledger_journals, retail_ledger_entries: 0 rows each.
- RLS enabled on the seven inspected tables.
- FORCE RLS disabled on the seven inspected tables.
- Audit columns include `semantic_status`, not `status`. No audit rows were modified.

## Vercel
- Project ID: `prj_6oEPJ0PJXERp1MEsuD8JlVpTKXck`.
- New production deployment requested for commit 302337334beb5e4ee480f231528bfbfb47853cae.
- Deployment ID: `dpl_9sXkeWgrL8YmAHgy4bA1EDQgiQaC`.
- URL: https://orbitra-rihmwaqxl-adilesmana1207-3280.vercel.app
- State at checkpoint: INITIALIZING. No production smoke-test claim.

## Remaining blockers
- Run CI against commit 302337334beb5e4ee480f231528bfbfb47853cae and fix any failures.
- Confirm Vercel READY and smoke-test the new production deployment.
- Academy substantive review and React-render evidence for all 864 chapters remain incomplete; do not mark audit pass without evidence.
- Simulator-to-operational POS/inventory/cash/ledger integration remains unproven; simulator saves are educational game state.
- Subscription matrix, adversarial tenant tests, real Google OAuth round-trip, and Android signed release remain incomplete.
- Release signing secrets are not confirmed/configured; debug artifact is not a distributable signed release.

No audit statuses or financial transaction rows were changed during this checkpoint.
