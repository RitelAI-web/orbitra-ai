-- ORBITRA run 15: read-only transaction, tenant and ledger integrity diagnostics.
-- Execute only against Supabase project drkfrxudxepyyomlqmxh (drkfrxudxepyyomlqmxh).
-- No writes, DDL, or test transactions are performed.

-- 1) Confirm exposed transaction RPC security posture and authenticated execute grants.
select
  p.proname,
  p.prosecdef as security_definer,
  has_function_privilege('authenticated', p.oid, 'EXECUTE') as authenticated_execute,
  coalesce(array_to_string(p.proconfig, ','), '') as function_settings,
  pg_get_function_identity_arguments(p.oid) as arguments
from pg_proc p
join pg_namespace n on n.oid = p.pronamespace
where n.nspname = 'public'
  and p.proname in ('complete_retail_sale', 'apply_simulation_transaction')
order by p.proname;

-- 2) Verify RLS is enabled on tenant-owned transactional tables.
select
  c.relname as table_name,
  c.relrowsecurity as rls_enabled,
  count(pol.policyname)::bigint as policy_count
from pg_class c
join pg_namespace n on n.oid = c.relnamespace
left join pg_policies pol
  on pol.schemaname = n.nspname
 and pol.tablename = c.relname
where n.nspname = 'public'
  and c.relname in (
    'organizations', 'memberships', 'locations', 'products',
    'sales', 'sale_items', 'inventory_movements',
    'retail_ledger_journals', 'retail_ledger_entries',
    'simulations', 'simulation_transactions'
  )
  and c.relkind = 'r'
group by c.relname, c.relrowsecurity
order by c.relname;

-- 3) Report actual transaction footprint without creating synthetic production data.
select 'sales' as table_name, count(*)::bigint as row_count from public.sales
union all select 'sale_items', count(*) from public.sale_items
union all select 'inventory_movements', count(*) from public.inventory_movements
union all select 'retail_ledger_journals', count(*) from public.retail_ledger_journals
union all select 'retail_ledger_entries', count(*) from public.retail_ledger_entries
union all select 'simulations', count(*) from public.simulations
union all select 'simulation_transactions', count(*) from public.simulation_transactions
order by table_name;

-- 4) Detect any posted general-ledger journal that is not balanced.
select
  j.id,
  j.journal_number,
  coalesce(sum(e.debit), 0)::numeric as total_debit,
  coalesce(sum(e.credit), 0)::numeric as total_credit,
  (coalesce(sum(e.debit), 0) = coalesce(sum(e.credit), 0)) as balanced
from public.retail_ledger_journals j
left join public.retail_ledger_entries e on e.journal_id = j.id
group by j.id, j.journal_number
having coalesce(sum(e.debit), 0) <> coalesce(sum(e.credit), 0);
