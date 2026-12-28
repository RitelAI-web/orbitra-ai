# ORBITRA operational checkpoint — 2026-12-29 run 12

## Scope
Only `RitelAI-web/orbitra-ai`, Supabase project `drkfrxudxepyyomlqmxh`, and linked Vercel project `orbitra-ai`.

## Code changes
- `src/components/RetailOperations.tsx`: on `client` or `userId` change, invalidate pending membership/workspace requests and immediately clear prior organization, location, product, and movement state before fetching the new membership context.
- `test/retail-operations-tenant-context.test.mjs`: add regression contract asserting immediate context reset on auth context change.
- Source commit: `a8b37344eb619d5fb3becd2b15c8c74e511ae367`
- Test commit / current HEAD at checkpoint: `2f5a0b511f09bf74cc3c99e963d2e9d1fac35784`

## Supabase read-only verification
Project: `drkfrxudxepyyomlqmxh`
- `retail_course_chapters`: 864
- `retail_course_chapter_quality_audit`: 864
- `sales`: 0
- `sale_items`: 0
- `inventory_movements`: 0
- `retail_ledger_journals`: 0
- `retail_ledger_entries`: 0
- Audit distribution: `needs_revision=796`, `pending=68`; no `pass` rows.
- Public ordinary tables: 42; RLS enabled: 42; FORCE RLS: 0.
- Content hash query: 864 chapters, 864 distinct MD5 hashes. This proves no exact full-body duplicates only; it does not prove semantic uniqueness or pedagogical quality.

Queries:
```sql
select 'chapters' as item, count(*)::bigint as rows from public.retail_course_chapters
union all select 'quality_audit', count(*) from public.retail_course_chapter_quality_audit
union all select 'sales', count(*) from public.sales
union all select 'sale_items', count(*) from public.sale_items
union all select 'inventory_movements', count(*) from public.inventory_movements
union all select 'ledger_journals', count(*) from public.retail_ledger_journals
union all select 'ledger_entries', count(*) from public.retail_ledger_entries;

select semantic_status, count(*)::bigint
from public.retail_course_chapter_quality_audit
group by semantic_status order by semantic_status;

select count(*) as public_tables,
       count(*) filter (where c.relrowsecurity) as rls_enabled,
       count(*) filter (where c.relforcerowsecurity) as force_rls
from pg_class c join pg_namespace n on n.oid=c.relnamespace
where n.nspname='public' and c.relkind='r';

select count(*) as total_chapters,
       count(distinct md5(coalesce(content,''))) as distinct_content_hashes
from public.retail_course_chapters;
```

## CI evidence
- For commit `2f5a0b511f09bf74cc3c99e963d2e9d1fac35784`, GitHub Actions push workflow lookup returned an empty workflow_runs array and combined commit status returned no statuses at check time. Do not claim this commit's test/build passed.
- Prior Android build #570 for earlier commit `b2e7790d88d406016192d57c32122262b978eebd` was previously reported successful, but it does not cover this new auth-context reset change.

## Vercel
Created production deployment from exact GitHub source SHA `2f5a0b511f09bf74cc3c99e963d2e9d1fac35784`.
- Deployment ID: `dpl_2ZASCkYxFp2bwBNhAqS5Qnn8G52N`
- URL: https://orbitra-9j1ovuxvr-adilesmana1207-3280.vercel.app
- Initial state at creation: `INITIALIZING`
- Project: `prj_6oEPJ0PJXERp1MEsuD8JlVpTKXck`
- Target: production
- Must re-check deployment state and perform production smoke tests before claiming READY.

## Open blockers
1. Latest code commit CI result not yet visible.
2. Full POS → inventory → cash → ledger transaction chain has no production rows or demonstrated E2E proof.
3. Academic content requires substantive topic-by-topic review and actual renderer evidence; audit remains 796 needs_revision and 68 pending.
4. Tenant isolation still needs adversarial tests with distinct real users/organizations and review of all modules, not only RetailOperations.
5. Google OAuth round-trip on real account/device remains unverified.
6. Android signed release APK/AAB and direct downloadable `.apk` release remain unavailable.
7. Vercel deployment above is initializing; READY and interactive smoke test not yet proven.

No audit statuses were promoted, no financial transactions were fabricated, and no completion notification was sent.
