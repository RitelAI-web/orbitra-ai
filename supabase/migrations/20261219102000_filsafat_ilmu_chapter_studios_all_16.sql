-- Reproducible chapter-specific studio enrichment for Semester 2 — Filsafat Ilmu.
-- Does not alter lesson body, learning objectives, case study, or quality-audit status.
-- Filsafat Ilmu: chapter-specific decision studios; preserves authored lesson content and audit status.
with studio(chapter_number,scenario_title,brief,challenge,deliverable,steps) as (values
(1,'Batas pengetahuan pada klaim penjualan','Manajer menyatakan display baru menyebabkan penjualan naik 18%, tetapi periode pembanding bertepatan dengan payday dan diskon.','Pisahkan observasi POS, faktor pengganggu payday, dan klaim sebab-akibat.','Memo batas inferensi dan daftar data tambahan', '["Ambil klaim","Klasifikasikan data dan asumsi","Cari variabel pengganggu","Uji penjelasan alternatif","Tulis batas kesimpulan","Rencanakan pengukuran lanjutan"]'::jsonb),
(2,'Perubahan praktik ritel Indonesia','Cabang mengadopsi sistem antrean dari luar negeri tanpa menguji kebiasaan belanja lokal dan pola pembayaran.','Bandingkan konteks historis, infrastruktur, budaya, dan kondisi tenaga kerja sebelum transfer praktik.','Matriks konteks lokal-global', '["Susun timeline perubahan","Pilih sumber sejarah","Bandingkan kondisi Indonesia","Identifikasi asumsi transfer","Uji relevansi lokal","Rekomendasikan adaptasi"]'::jsonb),
(3,'Paradigma menjelaskan antrean','Tim berbeda pendapat: satu melihat antrean sebagai masalah kapasitas, lainnya sebagai masalah persepsi keadilan.','Bandingkan paradigma positivistik, interpretif, dan kritis pada pertanyaan yang sama.','Peta paradigma-metode-bukti', '["Rumuskan pertanyaan","Pilih paradigma","Tentukan bukti","Pilih metode","Bandingkan hasil","Nyatakan keterbatasan"]'::jsonb),
(4,'Audit istilah klaim layanan','Dashboard menyebut 95% pelanggan puas, tetapi metrik berasal dari rating transaksi dan bukan survei kepuasan tervalidasi.','Uji definisi operasional, indikator, validitas konstruk, dan penggunaan istilah.','Kamus operasional KPI', '["Temukan istilah","Definisikan konstruk","Pilih indikator","Uji validitas","Periksa interpretasi","Revisi label dashboard"]'::jsonb),
(5,'Desain riset penyebab stockout','Stockout meningkat pada akhir pekan; manajer langsung meminta tambahan stok tanpa menguji jadwal pengiriman dan pola demand.','Susun pertanyaan, hipotesis alternatif, unit analisis, dan desain pengumpulan data.','Protokol riset mini', '["Rumuskan masalah","Bangun hipotesis alternatif","Pilih unit analisis","Tentukan sampel dan periode","Pilih metode","Tetapkan batas inferensi"]'::jsonb),
(6,'Telusur asal bukti penjualan','Laporan kategori menggabungkan transaksi batal, retur, dan penjualan bersih tanpa dokumentasi transformasi.','Audit provenance, definisi data, kelengkapan, konsistensi, dan jejak transformasi.','Evidence lineage register', '["Identifikasi sumber","Periksa definisi","Telusuri transformasi","Uji kualitas","Rekonsiliasi sampel","Simpan metadata"]'::jsonb),
(7,'Keputusan berbasis bukti organisasi','Direktur meminta pemotongan jam layanan berdasarkan satu minggu data tanpa mempertimbangkan hari libur dan kebutuhan pelanggan.','Nilai relevansi bukti, pihak terdampak, trade-off, dan akuntabilitas keputusan.','Decision brief untuk direksi', '["Petakan keputusan","Periksa bukti","Identifikasi pihak terdampak","Bandingkan opsi","Catat risiko","Tetapkan evaluasi"]'::jsonb),
(8,'Kebenaran stok lintas kanal','Website menyatakan stok tersedia, sementara stok fisik sudah dialokasikan untuk pesanan click-and-collect.','Petakan entitas stok, waktu sinkronisasi, definisi available-to-promise, dan konflik kanal.','Omnichannel knowledge map', '["Petakan kanal","Definisikan stok tersedia","Lacak event","Temukan konflik data","Uji rekonsiliasi","Rancang kontrol"]'::jsonb),
(9,'Evaluasi intervensi jam sibuk','Cabang menerapkan kasir tambahan dan mengklaim antrean membaik, tetapi tidak memiliki baseline waktu tunggu.','Rancang baseline, indikator proses dan hasil, pembanding, serta siklus evaluasi.','Evaluation protocol', '["Tetapkan baseline","Pilih indikator","Rancang periode ukur","Catat intervensi","Bandingkan hasil","Putuskan lanjut atau revisi"]'::jsonb),
(10,'Briefing bukti untuk pemasok','Pemasok dan tim toko berselisih tentang keterlambatan; masing-masing memakai timestamp dari sistem berbeda.','Bangun definisi event bersama, sumber data, tingkat keyakinan, dan ruang sanggah.','Stakeholder evidence pack', '["Petakan pihak","Samakan definisi event","Validasi timestamp","Pisahkan fakta dan tafsir","Sajikan temuan","Catat sanggahan"]'::jsonb),
(11,'Etika eksperimen harga','Tim ingin menguji harga berbeda pada pelanggan tanpa transparansi dan tanpa pemeriksaan aturan promosi.','Tinjau risiko diskriminasi, transparansi, privasi, otorisasi, dan alternatif eksperimen yang etis.','Ethics review checklist', '["Jelaskan tujuan","Petakan dampak","Periksa aturan","Minimalkan data","Minta persetujuan","Tetapkan stop rule"]'::jsonb),
(12,'Dampak sistem rekomendasi AI','Sistem rekomendasi meningkatkan klik tetapi menurunkan visibilitas produk lokal dan memproses data pelanggan secara luas.','Uji manfaat, bias, kualitas data, penjelasan, pengawasan manusia, dan dampak lingkungan.','AI impact assessment', '["Petakan sistem","Identifikasi data","Uji bias","Nilai dampak","Rancang human review","Monitor metrik"]'::jsonb),
(13,'Transfer praktik lintas negara','Praktik replenishment dari jaringan global gagal di toko lokal karena lead time dan ukuran kemasan berbeda.','Bandingkan kasus dengan konteks, bukan menyalin solusi; tentukan kondisi transfer dan adaptasi.','Comparative case matrix', '["Pilih dua kasus","Samakan unit analisis","Catat konteks","Bandingkan mekanisme","Uji transfer","Tulis adaptasi"]'::jsonb),
(14,'Uji keputusan ekspansi','Tim memilih lokasi berdasarkan skor traffic dari satu hari pengamatan dan belum menguji musim serta akses pesaing.','Susun evidence-based decision, analisis sensitivitas, dan kondisi keputusan ditunda.','Decision experiment log', '["Tetapkan keputusan","Periksa kualitas data","Rancang observasi ulang","Uji sensitivitas","Pilih ambang","Dokumentasikan keputusan"]'::jsonb),
(15,'Evaluasi proyek pengurangan limbah','Pilot donasi pangan melaporkan jumlah kilogram tersalurkan tetapi tidak menghitung biaya, keamanan, dan tingkat penerimaan.','Evaluasi input, output, outcome, biaya, risiko, serta keterbatasan atribusi.','Applied project evaluation', '["Tetapkan teori perubahan","Pilih baseline","Ukur output dan outcome","Hitung biaya","Periksa risiko","Susun rekomendasi"]'::jsonb),
(16,'Sidang sintesis bukti cabang','Cabang mengalami stockout, keluhan antrean, dan penurunan margin; data dari POS, survei, dan wawancara saling berbeda.','Integrasikan bukti kuantitatif, kualitatif, nilai, dan konteks; nyatakan ketidakpastian.','Critical synthesis dossier', '["Rumuskan pertanyaan","Triangulasi bukti","Uji kontradiksi","Timbang nilai dan dampak","Tarik kesimpulan terbatas","Presentasikan refleksi"]'::jsonb)
), patched as (
 update public.retail_course_chapters c
 set simulation = coalesce(c.simulation,'{}'::jsonb) || jsonb_build_object(
   'title', s.scenario_title,
   'description', s.brief || ' Tugas: ' || s.challenge || ' Hasil kerja: ' || s.deliverable || '.',
   'inputs', jsonb_build_array('Data POS dan log sumber terkait kasus','Definisi metrik, periode, dan unit analisis','Keterangan pemangku kepentingan yang relevan','Catatan asumsi serta informasi yang belum tersedia'),
   'outputs', jsonb_build_array(s.deliverable,'Daftar bukti dan asumsi yang dapat ditelusuri','Alternatif keputusan beserta batas inferensi'),
   'scenarios', jsonb_build_array(
     jsonb_build_object('choice','Terima klaim awal tanpa pemeriksaan','impact','Keputusan rentan bias konfirmasi dan tidak dapat direplikasi.'),
     jsonb_build_object('choice','Tunda semua keputusan tanpa rencana pengumpulan bukti','impact','Ketidakpastian tetap ada dan tindakan operasional tidak terarah.'),
     jsonb_build_object('choice','Uji bukti, konteks, alternatif, dan batas kesimpulan','impact','Keputusan lebih transparan, terukur, dan terbuka untuk koreksi.')
   ),
   'facilitator_note','Nilai proses penalaran, kecocokan metode dengan pertanyaan, kualitas bukti, pengakuan ketidakpastian, dan kejelasan artefak; bukan kesamaan opini.'
 ),
 visualization = jsonb_build_object(
   'type','process_flow','title',s.scenario_title,'steps',s.steps,
   'caption',s.challenge || ' Setiap tahap menghasilkan bukti kerja yang dapat diperiksa.',
   'case_title',s.scenario_title,
   'key_terms',jsonb_build_array('klaim','asumsi','bukti','konteks','metode','validitas','inferensi')
 ),
 exercises = coalesce(c.exercises,'[]'::jsonb) || jsonb_build_array(
   jsonb_build_object('type','evidence_challenge','prompt',s.challenge,'answer',s.deliverable || ' harus menunjukkan sumber data, asumsi, alternatif penjelasan, dan batas kesimpulan.','explanation','Jawaban dinilai dari keterlacakan bukti, kecocokan metode, konteks, dan kejujuran terhadap ketidakpastian.'),
   jsonb_build_object('type','field_deliverable','prompt','Susun '||s.deliverable||' untuk kasus bab ini dan jelaskan keputusan yang masih perlu diuji.','answer','Artefak memuat pertanyaan, sumber, metode, temuan, keterbatasan, rekomendasi, dan rencana evaluasi.','explanation','Penilaian menekankan argumentasi yang dapat direplikasi, bukan sekadar kesimpulan akhir.')
 ),
 updated_at=now()
 from studio s
 where c.document_id='12a55723-4ef4-41f5-acc4-4e642c8024c7' and c.chapter_number=s.chapter_number
 returning c.chapter_number
)
select count(*) as updated_chapters from patched;
