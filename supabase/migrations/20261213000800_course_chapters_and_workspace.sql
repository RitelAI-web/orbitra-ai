create table if not exists public.retail_course_chapters (
 id uuid primary key default gen_random_uuid(), document_id uuid not null references public.retail_knowledge_documents(id) on delete cascade,
 chapter_number integer not null check(chapter_number between 1 and 16), title text not null,
 learning_objectives jsonb not null default '[]'::jsonb, content text not null default '', key_terms jsonb not null default '[]'::jsonb,
 case_study jsonb not null default '{}'::jsonb, exercises jsonb not null default '[]'::jsonb, simulation jsonb not null default '{}'::jsonb,
 publication_status text not null default 'outline' check(publication_status in ('outline','draft','review','published')),
 created_at timestamptz not null default now(), updated_at timestamptz not null default now(), unique(document_id,chapter_number)
);
create index if not exists retail_course_chapters_document_idx on public.retail_course_chapters(document_id,chapter_number);
create table if not exists public.retail_course_sources (
 id uuid primary key default gen_random_uuid(), chapter_id uuid not null references public.retail_course_chapters(id) on delete cascade,
 source_type text not null check(source_type in ('journal','book','standard','government','dataset','website')), title text not null,
 authors text, publication text, publication_year integer, doi text, url text, citation text not null, access_note text,
 created_at timestamptz not null default now()
);
create index if not exists retail_course_sources_chapter_idx on public.retail_course_sources(chapter_id);
create table if not exists public.retail_learning_chapter_progress (
 id uuid primary key default gen_random_uuid(), user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
 chapter_id uuid not null references public.retail_course_chapters(id) on delete cascade,
 status text not null default 'in_progress' check(status in ('in_progress','completed')),
 completion_percent integer not null default 0 check(completion_percent between 0 and 100),
 last_position integer not null default 0, updated_at timestamptz not null default now(), unique(user_id,chapter_id)
);
create table if not exists public.retail_workspace_items (
 id uuid primary key default gen_random_uuid(), user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
 item_type text not null check(item_type in ('file','image','dataset','simulation')), name text not null, description text,
 storage_path text, mime_type text, file_size bigint, metadata jsonb not null default '{}'::jsonb,
 created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create index if not exists retail_workspace_items_user_type_idx on public.retail_workspace_items(user_id,item_type,created_at desc);
alter table public.retail_course_chapters enable row level security;
alter table public.retail_course_sources enable row level security;
alter table public.retail_learning_chapter_progress enable row level security;
alter table public.retail_workspace_items enable row level security;
drop policy if exists "Authenticated users read course chapter outlines" on public.retail_course_chapters;
create policy "Authenticated users read course chapter outlines" on public.retail_course_chapters for select to authenticated using(exists(select 1 from public.retail_knowledge_documents d where d.id=document_id and d.content_kind='course_material'));
drop policy if exists "Authenticated users read course sources" on public.retail_course_sources;
create policy "Authenticated users read course sources" on public.retail_course_sources for select to authenticated using(exists(select 1 from public.retail_course_chapters c join public.retail_knowledge_documents d on d.id=c.document_id where c.id=chapter_id and d.content_kind='course_material'));
drop policy if exists "Users manage own chapter progress" on public.retail_learning_chapter_progress;
create policy "Users manage own chapter progress" on public.retail_learning_chapter_progress for all to authenticated using(user_id=(select auth.uid())) with check(user_id=(select auth.uid()));
drop policy if exists "Users manage own workspace items" on public.retail_workspace_items;
create policy "Users manage own workspace items" on public.retail_workspace_items for all to authenticated using(user_id=(select auth.uid())) with check(user_id=(select auth.uid()));
grant select on public.retail_course_chapters,public.retail_course_sources to authenticated;
grant select,insert,update,delete on public.retail_learning_chapter_progress,public.retail_workspace_items to authenticated;
insert into storage.buckets(id,name,public,file_size_limit,allowed_mime_types) values('orbitra-workspace','orbitra-workspace',false,52428800,array['image/jpeg','image/png','image/webp','image/gif','application/pdf','text/plain','text/csv','application/vnd.openxmlformats-officedocument.spreadsheetml.sheet','application/vnd.ms-excel','application/vnd.openxmlformats-officedocument.wordprocessingml.document','application/msword','application/vnd.openxmlformats-officedocument.presentationml.presentation','application/vnd.ms-powerpoint']) on conflict(id) do update set public=false,file_size_limit=excluded.file_size_limit,allowed_mime_types=excluded.allowed_mime_types;
drop policy if exists "Users read own ORBITRA workspace objects" on storage.objects;
create policy "Users read own ORBITRA workspace objects" on storage.objects for select to authenticated using(bucket_id='orbitra-workspace' and (storage.foldername(name))[1]=(select auth.uid())::text);
drop policy if exists "Users upload own ORBITRA workspace objects" on storage.objects;
create policy "Users upload own ORBITRA workspace objects" on storage.objects for insert to authenticated with check(bucket_id='orbitra-workspace' and (storage.foldername(name))[1]=(select auth.uid())::text);
drop policy if exists "Users update own ORBITRA workspace objects" on storage.objects;
create policy "Users update own ORBITRA workspace objects" on storage.objects for update to authenticated using(bucket_id='orbitra-workspace' and (storage.foldername(name))[1]=(select auth.uid())::text) with check(bucket_id='orbitra-workspace' and (storage.foldername(name))[1]=(select auth.uid())::text);
drop policy if exists "Users delete own ORBITRA workspace objects" on storage.objects;
create policy "Users delete own ORBITRA workspace objects" on storage.objects for delete to authenticated using(bucket_id='orbitra-workspace' and (storage.foldername(name))[1]=(select auth.uid())::text);
insert into public.retail_course_chapters(document_id,chapter_number,title,learning_objectives,publication_status)
select d.id,n,'Bab '||n||' — '||topics[n],jsonb_build_array('Menjelaskan konsep '||topics[n]||' dalam konteks mata kuliah '||d.title||'.','Menganalisis penerapan '||topics[n]||' pada organisasi dan usaha ritel menggunakan bukti yang relevan.','Menyusun keputusan atau artefak kerja terkait '||topics[n]||' serta indikator evaluasinya.'),'outline'
from public.retail_knowledge_documents d cross join generate_series(1,16) as n
cross join lateral (select array['Landasan Konsep dan Terminologi','Sejarah, Evolusi, dan Konteks Industri','Teori, Prinsip, dan Kerangka Analisis','Model, Metode, dan Alat Kerja','Pemetaan Masalah dan Kebutuhan Pemangku Kepentingan','Pengumpulan Data dan Penilaian Kualitas Bukti','Analisis, Perhitungan, dan Interpretasi','Perancangan Proses dan Standar Kerja','Penerapan pada Operasi Bisnis Ritel','Penerapan pada Pelanggan dan Pengalaman Belanja','Aspek Keuangan, Risiko, dan Kepatuhan','Teknologi, Sistem Digital, dan Integrasi Data','Studi Kasus dan Analisis Keputusan','Praktikum, Simulasi, dan Eksperimen','Proyek Terapan, Evaluasi, dan Rekomendasi','Integrasi Kompetensi dan Refleksi Profesional'] as topics) t
where d.content_kind='course_material' on conflict(document_id,chapter_number) do nothing;
