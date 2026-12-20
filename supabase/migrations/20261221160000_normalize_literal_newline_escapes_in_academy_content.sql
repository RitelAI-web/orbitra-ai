UPDATE public.retail_course_chapters
SET content=replace(content,chr(92)||'n',chr(10)),
    updated_at=now()
WHERE position(chr(92)||'n' in content)>0
  AND position('```' in content)=0;
