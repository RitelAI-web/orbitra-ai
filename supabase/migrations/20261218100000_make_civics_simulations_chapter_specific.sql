-- Replace generic simulation shells in Semester 2 — Kewarganegaraan
-- with each chapter's existing, chapter-specific field-lab scenario.
with field_labs as (
  select
    c.id,
    c.title,
    coalesce(lab.item->>'prompt', c.title || ': analisis kasus kewarganegaraan di lingkungan ritel.') as prompt,
    coalesce(lab.item->>'answer', 'Pisahkan fakta dan asumsi, periksa aturan/SOP yang berlaku, lindungi hak pihak terdampak, dokumentasikan alasan, dan tetapkan tindak lanjut yang dapat diverifikasi.') as answer,
    coalesce(lab.item->>'explanation', 'Nilai kualitas keputusan dari bukti, proporsionalitas, batas kewenangan, perlindungan hak, dan efektivitas tindak lanjut.') as explanation
  from public.retail_course_chapters c
  join public.retail_knowledge_documents d on d.id = c.document_id
  left join lateral (
    select e as item
    from jsonb_array_elements(coalesce(c.exercises, '[]'::jsonb)) e
    where e->>'type' = 'kewarganegaraan_field_lab'
    limit 1
  ) lab on true
  where d.title = 'Semester 2 — Kewarganegaraan'
)
update public.retail_course_chapters c
set simulation = jsonb_build_object(
  'title', 'Field Lab — ' || f.title,
  'description', f.prompt || E'\n\nTugas: susun artefak keputusan untuk skenario ini. ' || f.explanation || E'\n\nPembahasan acuan: ' || f.answer,
  'inputs', jsonb_build_array(
    'Kronologi dan bukti yang tersedia untuk: ' || f.title,
    f.prompt,
    'SOP/kebijakan yang relevan, pihak terdampak, batas kewenangan, serta data yang masih perlu diverifikasi'
  ),
  'outputs', jsonb_build_array(
    'Berkas kasus: fakta, asumsi, sumber aturan, dan bukti',
    'Matriks alternatif tindakan, dampak, hak pihak, dan alasan keputusan',
    'Rencana tindak lanjut dengan PIC, tenggat, indikator, dan bukti penutupan'
  )
),
updated_at = now()
from field_labs f
where c.id = f.id;

-- Keep audit status unchanged: content enrichment is not an academic review.
