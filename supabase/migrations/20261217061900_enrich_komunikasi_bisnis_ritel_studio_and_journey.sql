-- Reproducible enrichment for Semester I — Komunikasi Bisnis Ritel.
-- Existing live rows were enriched with chapter-specific studio content; this migration
-- applies a safe fallback only when a chapter has not yet received that enrichment.
with stage_template as (
  select jsonb_agg(jsonb_build_object(
    'name', s.name, 'action', s.action, 'touchpoints', s.touchpoints,
    'emotion', s.emotion, 'pain_point', s.pain_point,
    'opportunity', s.opportunity, 'owner', s.owner, 'metric', s.metric
  ) order by s.ord) stages
  from (values
    (1,'Sebelum interaksi','Pelanggan mencari informasi dan membentuk harapan.','Aplikasi; situs; iklan; ulasan','Ingin kepastian','Informasi tidak konsisten','Samakan fakta produk, harga, syarat, dan stok','Digital merchandising','Konsistensi informasi'),
    (2,'Kontak awal','Pelanggan bertanya atau menyampaikan kebutuhan.','Chat; staf; telepon; meja layanan','Berharap dipahami','Pelanggan harus mengulang cerita','Gunakan pertanyaan terbuka dan parafrasa','Frontliner','First-contact resolution'),
    (3,'Keputusan','Pelanggan menyetujui opsi atau transaksi.','Kasir; POS; checkout; email','Butuh kejelasan','Harga atau janji berbeda','Konfirmasi pilihan, harga, dan bukti','Store operations','Kesalahan transaksi'),
    (4,'Pemenuhan','Pelanggan menerima produk atau layanan.','Rak; pickup; pengiriman; notifikasi','Mengharapkan ketepatan','Produk/waktu tidak sesuai','Berikan status dan jalur pemulihan yang akurat','Fulfillment','Order accuracy'),
    (5,'Tindak lanjut','Pelanggan memberi umpan balik atau membutuhkan bantuan.','Retur; survei; CRM; contact center','Ingin masalah tuntas','Keluhan berulang tanpa kabar','Tutup loop dan ukur perbaikan','Customer care','Resolution time')
  ) s(ord,name,action,touchpoints,emotion,pain_point,opportunity,owner,metric)
)
update retail_course_chapters c
set content = c.content || E'\n\n## Applied Communication Studio: ' || c.title || E'\n' ||
  'Gunakan kasus bab ini sebagai simulasi kerja. Mulai dengan memisahkan fakta, asumsi, dan informasi yang belum tersedia. Telusuri kebutuhan pelanggan dan touchpoint yang terdampak; pilih kanal dan bahasa yang sesuai; tetapkan pemilik, tenggat, bukti penerimaan, serta jalur eskalasi. Hubungkan rekomendasi dengan brief kasus berikut: ' ||
  coalesce(c.case_study->>'brief','Kasus operasional komunikasi ritel perlu divalidasi dengan data lapangan.') ||
  E'\n\nArtefak yang dikumpulkan: peta audiens dan touchpoint, draft pesan, catatan keputusan, action log, serta definisi KPI (pembilang, denominator, sumber, baseline, target, periode). Tandai angka simulasi sebagai asumsi, bukan data aktual. Lakukan read-back kepada penerima dan revisi pesan bila makna belum dipahami.\n',
  exercises = coalesce(c.exercises,'[]'::jsonb) || jsonb_build_array(jsonb_build_object(
    'type','applied_studio',
    'prompt','Berdasarkan kasus "' || c.title || '", buat artefak komunikasi yang dapat dijalankan. Tentukan fakta yang harus diverifikasi, audiens, kanal, PIC, tenggat, bukti penyelesaian, dan dua KPI.',
    'answer','Jawaban harus menghubungkan fakta kasus dengan audiens dan kanal yang tepat, menyebutkan satu PIC yang akuntabel, bukti yang dapat diaudit, serta KPI dengan pembilang, denominator, sumber, baseline, target, dan periode.',
    'explanation','Penilaian menekankan ketepatan bukti, kejelasan pesan, perlindungan pelanggan, kelayakan operasi, dan keterlacakan tindak lanjut.'
  )),
  visualization = jsonb_build_object(
    'type','customer_journey',
    'title',c.title || ' — peta pengalaman komunikasi',
    'caption','Peta lima tahap untuk menelusuri harapan, hambatan, pemilik proses, dan metrik. Validasi setiap tahap dengan data pelanggan dan observasi sebelum menyimpulkan.',
    'stages',(select stages from stage_template),
    'key_terms',jsonb_build_array('touchpoint','audiens','pain point','pemilik proses','bukti','KPI')
  ),
  updated_at = now()
where c.document_id = (select id from retail_knowledge_documents where title='Semester 1 — Komunikasi Bisnis Ritel' and content_kind='course_material' limit 1)
  and not (
    jsonb_array_length(coalesce(c.exercises,'[]'::jsonb)) >= 5
    and c.visualization->>'type' = 'customer_journey'
    and c.content like '%## Applied Communication Studio:%'
  );
