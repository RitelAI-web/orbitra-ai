# ORBITRA operations checkpoint — 2026-12-28 run 21

Scope: GitHub RitelAI-web/orbitra-ai, Supabase project drkfrxudxepyyomlqmxh, connected Vercel project orbitra-ai.

## Changes committed
- `src/components/RetailTycoonGame.tsx`: added a persistent, visible notice clarifying that the 3D tycoon cash, stock, sales, and balanced educational journal are stored as game progress in `retail_tycoon_saves` and do not mutate operational POS, inventory, cash, or organization ledger.
  - Commit: `86ac94d3cf73a19a2b72d14cb3d86b92f6fb3db7`
- `test/retail-tycoon-operational-isolation.test.mjs`: regression contract for the separation notice.
  - Commit: `b99c6e3d0def66d9723feb020ca684fc46c8d99b`

## Supabase verification
Read-only SQL against project `drkfrxudxepyyomlqmxh`:
- retail_course_chapters: 864
- retail_course_chapter_quality_audit: 864
- sales: 0
- sale_items: 0
- inventory_movements: 0
- retail_ledger_journals: 0
- retail_ledger_entries: 0
- audit semantic_status: needs_revision 796, pending 68, pass 0.
- RLS is enabled on checked operational and learning tables; FORCE RLS is false on all eight checked tables.
- `retail_tycoon_saves` policies scope SELECT/INSERT/UPDATE to `auth.uid() = user_id`.
- POS insert policies for sales and sale_items are role-scoped through `private.has_org_role`; read policies use `private.is_org_member`.
- Public RPC `complete_retail_sale(uuid,uuid,jsonb,text,text)` returns `sale_id uuid,total_amount numeric` and delegates to `private.complete_retail_sale`.

## Build/deploy evidence
- Prior checkpoint deployment `dpl_p7WM1uaDpHgyvxtp5HeJicPAbL6v` is READY for commit `58e0c8919aae4d9412cc271bdf87b349ad06e859`.
- Push workflow lookup for commit `b99c6e3d0def66d9723feb020ca684fc46c8d99b` returned no workflow runs at check time. New test has not yet been executed by CI.
- No new APK build, release signing, installation, or signed direct download was verified in this run.

## Blockers
- Game remains a cloud-saved educational sandbox, not a posting path into operational POS/inventory/ledger. The new notice prevents the UI from implying otherwise; true integration remains outstanding.
- No real POS transactions exist in the target DB, so production reconciliation cannot be demonstrated without a controlled authenticated test tenant.
- Academy review remains 796 needs_revision, 68 pending, 0 pass. No audit status changed.
- Cross-tenant adversarial tests, real Google OAuth round-trip, full visual render verification, and signed APK release remain outstanding.
