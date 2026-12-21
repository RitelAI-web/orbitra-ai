-- Keep auth.uid() as an initPlan expression instead of re-evaluating it per row.
drop policy if exists simulation_ledger_entries_owner_read on public.simulation_ledger_entries;
create policy simulation_ledger_entries_owner_read
on public.simulation_ledger_entries
for select to authenticated
using (
  exists (
    select 1
    from public.simulation_ledger_journals j
    join public.simulations s on s.id = j.simulation_id
    where j.id = simulation_ledger_entries.journal_id
      and s.owner_id = (select auth.uid())
  )
);

drop policy if exists simulation_ledger_journals_owner_read on public.simulation_ledger_journals;
create policy simulation_ledger_journals_owner_read
on public.simulation_ledger_journals
for select to authenticated
using (
  exists (
    select 1
    from public.simulations s
    where s.id = simulation_ledger_journals.simulation_id
      and s.owner_id = (select auth.uid())
  )
);
