-- Reproducible enrichment for Semester IV — Aplikasi Statistik Bisnis Ritel.
-- This adds chapter-specific practice scaffolding without asserting academic approval.
update public.retail_course_chapters c
set learning_objectives = coalesce(c.learning_objectives,'[]'::jsonb) || jsonb_build_array(
  'Menyusun artefak analitik khusus untuk topik ' || c.title || ' serta menjelaskan asumsi, validasi, keterbatasan, dan keputusan yang didukung.'
),
exercises = coalesce(c.exercises,'[]'::jsonb) || jsonb_build_array(jsonb_build_object(
  'type','analisis_terapan',
  'prompt',coalesce(c.case_study->>'brief','Analisis penerapan '||c.title)||' Susun jawaban dengan memisahkan fakta, asumsi, bukti tambahan, metode, dan keputusan.',
  'answer','Jawaban dinilai memadai bila: (1) mendefinisikan unit analisis dan populasi yang tepat untuk '||c.title||'; (2) menunjukkan data/sumber yang diperlukan dan pemeriksaan kualitasnya; (3) memilih metode yang sesuai serta menyebut asumsi; (4) menjelaskan hasil tanpa klaim melebihi desain; dan (5) menghubungkan temuan dengan tindakan, indikator, PIC, serta batas penghentian. Angka yang tidak tersedia harus dinyatakan sebagai data yang perlu dikumpulkan, bukan direka.',
  'explanation','Pembahasan khusus bab '||c.chapter_number||': mulai dari skenario "'||coalesce(c.case_study->>'brief','kasus pada materi')||'". Uraikan bukti yang sudah tersedia, data yang masih hilang, risiko bias/kesalahan ukur, lalu pilih analisis yang cocok dengan topik "'||c.title||'". Bandingkan minimal dua opsi tindakan dan jelaskan mengapa rekomendasi dapat diuji. Lengkapi definisi KPI, baseline, target, sumber, frekuensi, serta keterbatasan inferensi.'
)),
simulation = jsonb_set(
  jsonb_set(
    jsonb_set(coalesce(c.simulation,'{}'::jsonb),'{title}',to_jsonb('Studio: '||c.title),true),
    '{description}',to_jsonb(coalesce(c.case_study->>'brief','Praktik analisis untuk '||c.title)||' Buat artefak yang dapat ditinjau dan ditelusuri.'),true
  ),
  '{outputs}',to_jsonb(array['lembar kerja dengan data dan definisi variabel','hasil analisis serta pemeriksaan asumsi','rekomendasi, KPI, PIC, dan keterbatasan']),true
),
visualization = jsonb_build_object(
  'type','process_flow',
  'title','Alur praktik: '||c.title,
  'caption','Workflow analitik berbasis kasus bab '||c.chapter_number||'; setiap tahap menghasilkan bukti yang dapat diperiksa.',
  'steps',jsonb_build_array(
    'Rumuskan keputusan yang perlu didukung oleh topik: '||c.title||'.',
    'Tinjau skenario: '||coalesce(c.case_study->>'brief','kasus ritel pada bab')||'.',
    'Tetapkan unit analisis, populasi, periode, variabel, dan sumber data.',
    'Pilih metode sesuai skala ukur dan periksa kualitas serta asumsi.',
    'Interpretasikan hasil, ketidakpastian, bias, dan batas klaim.',
    'Tetapkan tindakan, KPI, baseline, target, PIC, dan jadwal evaluasi.'
  )
),
updated_at=now()
where c.document_id='b22ac416-b42e-4258-9a65-5ab152a23055';

update public.retail_course_chapter_quality_audit a
set reviewer_notes='Perbaikan terukur: capaian terapan tambahan, latihan analisis kasus tambahan, simulasi diberi judul dan keluaran khusus bab, serta process_flow enam tahap berbasis kasus. Perlu review akademik independen dan bukti render; status tidak dinaikkan.',
updated_at=now()
from public.retail_course_chapters c
where a.chapter_id=c.id and c.document_id='b22ac416-b42e-4258-9a65-5ab152a23055';