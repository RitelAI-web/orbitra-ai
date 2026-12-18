update retail_course_chapters
set content = replace(content, '## Kerangka keputusan khusus bab'||chr(92)||chr(92)||'n', '## Kerangka keputusan khusus bab'||chr(10))
where document_id='70f55885-9a6a-482a-9a1a-9b1de29492bb'
  and chapter_number between 1 and 16;