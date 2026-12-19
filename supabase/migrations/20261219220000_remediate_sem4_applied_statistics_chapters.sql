-- Remediation batch: Semester 4 — Aplikasi Statistik Bisnis Ritel (16 chapters)
-- Structured content is deliberately regenerated from each chapter's own title and case brief.
update public.retail_course_chapters c
set
 learning_objectives=jsonb_build_array(
  'Membedakan konsep inti "'||c.title||'" dari konsep yang berdekatan dan menjelaskan relevansinya bagi keputusan ritel.',
  'Menentukan unit analisis, variabel, sumber bukti, periode, dan asumsi untuk menerapkan "'||c.title||'".',
  'Menganalisis kasus bab dengan metode sesuai, memeriksa kualitas bukti, serta menjelaskan ketidakpastian dan batas kesimpulan.',
  'Menghasilkan artefak kerja yang dapat ditinjau: analisis, keputusan, pemilik tindakan, KPI, dan rencana evaluasi.'
 ),
 case_study=jsonb_build_object(
  'title',c.title||' — keputusan cabang',
  'brief',coalesce(c.case_study->>'brief','Terapkan konsep bab ini pada keputusan operasional cabang.'),
  'context','Anda adalah analis bisnis ritel yang memberi rekomendasi kepada kepala cabang. Periksa data sebelum mengambil keputusan dan jangan menganggap asosiasi sebagai sebab-akibat.',
  'discussion_questions',jsonb_build_array(
   'Bukti apa yang tersedia dan data apa yang masih perlu dikumpulkan?',
   'Apa unit analisis, pembanding, asumsi, dan risiko bias?',
   'Tindakan apa yang layak diuji lebih dahulu, siapa pemiliknya, dan indikator apa yang menentukan keberhasilan?'
  ),
  'decision_matrix',jsonb_build_array(
   jsonb_build_object('option','Bertindak tanpa validasi','tradeoff','Cepat tetapi berisiko salah sasaran.'),
   jsonb_build_object('option','Validasi bukti lalu uji terbatas','tradeoff','Lebih terkendali dan dapat dibandingkan sebelum skala luas.'),
   jsonb_build_object('option','Kumpulkan data tambahan','tradeoff','Mengurangi ketidakpastian tetapi menunda manfaat.')
  )
 ),
 exercises=jsonb_build_array(
  jsonb_build_object('type','diagnosis_data','prompt','Buat peta bukti untuk "'||c.title||'": unit analisis, variabel, sumber, periode, dan tiga pemeriksaan kualitas.','explanation','Mulai dari keputusan. Periksa grain, identitas SKU/cabang, periode, missing value, duplikasi, dan definisi metrik.','answer','Jawaban harus menyebut unit analisis, kamus variabel, sumber dan pemilik data, periode, aturan validasi, serta keterbatasan. Jangan mengarang angka.'),
  jsonb_build_object('type','metode_terapan','prompt','Pilih metode untuk "'||c.title||'". Bandingkan dengan satu alternatif dan jelaskan asumsi pilihan utama.','explanation','Metode mengikuti jenis pertanyaan, skala variabel, desain data, dan keputusan; bukan sekadar ketersediaan fitur perangkat lunak.','answer','Nilai penuh bila kecocokan metode, asumsi, kebutuhan data, pemeriksaan asumsi, alasan menolak alternatif, dan batas interpretasi dijelaskan.'),
  jsonb_build_object('type','studi_kasus','prompt',coalesce(c.case_study->>'brief','Terapkan konsep bab pada keputusan toko.'),'explanation','Pisahkan fakta, dugaan, dan data yang belum ada. Bandingkan minimal dua opsi, konsekuensi operasional, risiko pelanggan, dan bukti pembeda.','answer','Gunakan fakta kasus, minta bukti tambahan yang relevan, pilih tindakan proporsional, dan jelaskan kondisi yang akan mengubah rekomendasi.'),
  jsonb_build_object('type','artefak_manajerial','prompt','Buat decision brief satu halaman untuk "'||c.title||'": temuan, visual, rekomendasi, KPI, baseline, target yang disepakati, PIC, tenggat, dan evaluasi.','explanation','Bedakan aktual, target, dan estimasi. Sertakan definisi metrik, periode, sumber, serta ketidakpastian.','answer','Artefak harus memiliki jejak sumber, definisi KPI, interpretasi proporsional, rekomendasi teruji, PIC, tenggat, guardrail, dan evaluasi.')
 ),
 simulation=jsonb_build_object(
  'title','Retail Analytics Lab — '||c.title,
  'description','Anda menjadi analis area untuk menyelesaikan kasus "'||coalesce(c.case_study->>'brief',c.title)||'". Diagnosis, validasi bukti, pilih metode, dan buat rekomendasi yang dapat diaudit.',
  'scenario',coalesce(c.case_study->>'brief','Terapkan konsep bab pada keputusan cabang.'),
  'inputs',jsonb_build_array('Data transaksi anonim per periode','Master SKU dan cabang tervalidasi','Definisi KPI','Catatan promosi, stock-out, dan kejadian operasional'),
  'outputs',jsonb_build_array('Data dictionary dan checklist validasi','Lembar analisis dan asumsi','Decision brief dan visual','Rencana uji, KPI, PIC, jadwal review'),
  'decisions',jsonb_build_array('Apakah data layak dianalisis?','Metode apa yang sesuai?','Apakah bukti cukup untuk tindakan luas atau uji terbatas?'),
  'success_criteria',jsonb_build_array('Definisi metrik konsisten','Kesimpulan dapat ditelusuri ke bukti','Keterbatasan dan risiko pelanggan dicatat','Tindakan memiliki PIC dan indikator'),
  'field_studio_title','Decision room cabang',
  'field_studio_brief','Ambil keputusan berbasis bukti untuk kasus "'||coalesce(c.case_study->>'brief',c.title)||'".',
  'field_studio_artifact','Decision brief, data dictionary, validasi, visual temuan, daftar risiko, dan rencana pengukuran.',
  'review_rubric',jsonb_build_array('Ketepatan konsep dan metode','Kualitas sumber dan validasi','Kejelasan visual dan interpretasi','Kelayakan rekomendasi dan KPI','Transparansi asumsi dan privasi'),
  'decision_cards',jsonb_build_array(
   jsonb_build_object('question','Dua sistem memakai definisi periode berbeda. Apa langkah pertama?','options',jsonb_build_array(
    jsonb_build_object('label','Langsung gabungkan','correct',false,'feedback','Grain dan periode belum sebanding.'),
    jsonb_build_object('label','Samakan definisi dan rekonsiliasi','correct',true,'feedback','Benar. Kontrak data harus konsisten sebelum analisis.'),
    jsonb_build_object('label','Hapus baris mismatch','correct',false,'feedback','Mismatch harus didiagnosis, bukan dihapus tanpa bukti.')
   )),
   jsonb_build_object('question','Bukti awal terbatas tetapi rekomendasi tampak menjanjikan. Apa langkah bertanggung jawab?','options',jsonb_build_array(
    jsonb_build_object('label','Terapkan ke semua cabang','correct',false,'feedback','Generalisasi belum didukung bukti.'),
    jsonb_build_object('label','Uji terbatas dengan guardrail','correct',true,'feedback','Uji terbatas mengurangi risiko dan menghasilkan bukti tambahan.'),
    jsonb_build_object('label','Sembunyikan hasil negatif','correct',false,'feedback','Hasil yang bertentangan harus tetap dilaporkan.')
   ))
  )
 ),
 visualization=jsonb_build_object(
  'type','process_flow','title','Alur analisis keputusan — '||c.title,
  'caption','Setiap tahap menghasilkan artefak yang dapat diperiksa; jangan melompat dari asosiasi ke keputusan.',
  'steps',jsonb_build_array(
   'Tentukan keputusan yang hendak didukung oleh "'||c.title||'".',
   'Tetapkan unit analisis, populasi, periode, variabel, dan definisi KPI.',
   'Ambil data berwenang; periksa grain, duplikasi, missing value, dan rekonsiliasi.',
   'Pilih metode sesuai pertanyaan dan skala data; dokumentasikan asumsi.',
   'Uji kualitas hasil, visualisasikan temuan, dan pisahkan fakta dari interpretasi.',
   'Pilih tindakan proporsional; tetapkan guardrail, PIC, tenggat, dan evaluasi.'
  )
 ),
 updated_at=now()
where c.document_id='b22ac416-b42e-4258-9a65-5ab152a23055';
