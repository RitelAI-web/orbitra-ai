-- Normalize escaped newline sequences in the 16 updated purchasing chapters so React's Markdown renderer can parse headings, lists, and tables.
update retail_course_chapters
set content = replace(content, E'\\\\n', chr(10))
where document_id='70f55885-9a6a-482a-9a1a-9b1de29492bb'
  and content like '%\\n%'
  and chapter_number between 1 and 16;
