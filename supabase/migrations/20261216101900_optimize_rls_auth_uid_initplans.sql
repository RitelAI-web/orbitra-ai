-- Preserve policy semantics while evaluating auth.uid() once per statement.
drop policy if exists "Users read own assessment attempts" on public.retail_learning_assessment_attempts;
create policy "Users read own assessment attempts" on public.retail_learning_assessment_attempts
for select to authenticated using (user_id = (select auth.uid()));

drop policy if exists "Users submit own assessment attempts" on public.retail_learning_assessment_attempts;
create policy "Users submit own assessment attempts" on public.retail_learning_assessment_attempts
for insert to authenticated with check (user_id = (select auth.uid()));

drop policy if exists "Users manage own retail capstone projects" on public.retail_learning_capstone_projects;
create policy "Users manage own retail capstone projects" on public.retail_learning_capstone_projects
for all to authenticated
using (user_id = (select auth.uid()))
with check (user_id = (select auth.uid()));

drop policy if exists "retail_tasks_insert" on public.retail_tasks;
create policy "retail_tasks_insert" on public.retail_tasks
for insert to authenticated
with check (
  private.has_org_role(organization_id, ARRAY['owner'::member_role, 'admin'::member_role, 'manager'::member_role])
  and created_by = (select auth.uid())
);

drop policy if exists "retail_tasks_update" on public.retail_tasks;
create policy "retail_tasks_update" on public.retail_tasks
for update to authenticated
using (
  private.is_org_member(organization_id)
  and (
    private.has_org_role(organization_id, ARRAY['owner'::member_role, 'admin'::member_role, 'manager'::member_role])
    or assigned_to = (select auth.uid())
    or assigned_to is null
  )
)
with check (
  private.is_org_member(organization_id)
  and (
    private.has_org_role(organization_id, ARRAY['owner'::member_role, 'admin'::member_role, 'manager'::member_role])
    or assigned_to = (select auth.uid())
  )
);