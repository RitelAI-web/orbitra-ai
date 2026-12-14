alter table public.retail_course_chapters add column if not exists visualization jsonb;
comment on column public.retail_course_chapters.visualization is 'Topic-specific educational diagram specification; must be reviewed against chapter learning objectives.';
