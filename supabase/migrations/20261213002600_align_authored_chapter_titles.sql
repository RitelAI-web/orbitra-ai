-- Align visible chapter titles with the authored lesson headings.
update public.retail_course_chapters
set title = regexp_replace(split_part(content, E'\n', 1), '^# ', ''), updated_at = now()
where length(content) > 500 and content like E'# %';