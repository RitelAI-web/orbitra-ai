create table public.retail_learning_capstone_projects (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
 title text not null default 'Rencana Bisnis Ritel Saya',
 current_stage integer not null default 1 check (current_stage between 1 and 7),
 stage_work jsonb not null default '{}'::jsonb,
 status text not null default 'in_progress' check (status in ('in_progress','submitted')),
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
create index retail_learning_capstone_projects_user_updated_idx on public.retail_learning_capstone_projects(user_id,updated_at desc);
alter table public.retail_learning_capstone_projects enable row level security;
create policy "Users manage own retail capstone projects" on public.retail_learning_capstone_projects for all to authenticated using (user_id=auth.uid()) with check (user_id=auth.uid());