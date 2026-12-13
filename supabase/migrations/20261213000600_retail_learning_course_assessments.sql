create table public.retail_learning_assessments (
 id uuid primary key default gen_random_uuid(),
 document_id uuid not null unique references public.retail_knowledge_documents(id) on delete cascade,
 title text not null,
 questions jsonb not null default '[]'::jsonb,
 passing_score integer not null default 70 check (passing_score between 0 and 100),
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
create table public.retail_learning_assessment_attempts (
 id uuid primary key default gen_random_uuid(),
 assessment_id uuid not null references public.retail_learning_assessments(id) on delete cascade,
 user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
 answers jsonb not null default '{}'::jsonb,
 score integer not null check (score between 0 and 100),
 passed boolean not null default false,
 submitted_at timestamptz not null default now()
);
create index retail_learning_assessment_attempts_user_idx on public.retail_learning_assessment_attempts(user_id,assessment_id,submitted_at desc);
alter table public.retail_learning_assessments enable row level security;
alter table public.retail_learning_assessment_attempts enable row level security;
create policy "Published course assessments are readable" on public.retail_learning_assessments for select to authenticated using (exists(select 1 from public.retail_knowledge_documents d where d.id=document_id and d.content_kind='course_material'));
create policy "Users read own assessment attempts" on public.retail_learning_assessment_attempts for select to authenticated using (user_id=auth.uid());
create policy "Users submit own assessment attempts" on public.retail_learning_assessment_attempts for insert to authenticated with check (user_id=auth.uid());