update retail_course_chapters c
set exercises = case
  when jsonb_typeof(c.exercises)='array' then coalesce(c.exercises,'[]'::jsonb)
  when c.exercises is null or c.exercises='null'::jsonb then '[]'::jsonb
  else jsonb_build_array(c.exercises)
end || jsonb_build_array(
 jsonb_build_object('type','visual_merchandising_decision_check','prompt','Sebutkan satu risiko implementasi utama pada bab ini, bukti yang harus diperiksa, dan guardrail sebelum display dijalankan.','answer','Identifikasi risiko spesifik kategori/ruang, periksa data lapangan, tetapkan PIC serta batas keselamatan, akses, harga, stok, dan margin yang relevan.','explanation','Keputusan visual harus bisa dijalankan dan dievaluasi, bukan hanya terlihat menarik.'),
 jsonb_build_object('type','visual_merchandising_measurement_check','prompt','Pilih satu metrik primer dan dua guardrail yang relevan untuk keputusan pada bab ini. Jelaskan denominator dan periode ukurnya.','answer','Metrik harus memiliki definisi operasional, sumber data, denominator, periode, pemilik, dan batas interpretasi yang jelas.','explanation','Definisi metrik yang eksplisit mencegah perbandingan tidak adil dan klaim kausal berlebihan.'),
 jsonb_build_object('type','visual_merchandising_reflection','prompt','Buat satu alternatif desain dan jelaskan kapan alternatif tersebut lebih tepat dibanding pilihan utama.','answer','Alternatif dibandingkan berdasarkan shopper mission, bukti, biaya, kemudahan eksekusi, replenishment, aksesibilitas, dan risiko.','explanation','Tidak ada satu solusi VM yang unggul di semua format dan kondisi toko.')
),
updated_at=now()
from retail_knowledge_documents d
where c.document_id=d.id and d.title='Semester 6 — Visual Merchandising' and d.content_kind='course_material';