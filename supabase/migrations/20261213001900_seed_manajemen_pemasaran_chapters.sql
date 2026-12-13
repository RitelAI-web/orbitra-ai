-- ORBITRA teaching draft: Semester 2 Manajemen Pemasaran (16 chapters).
-- Academic review required before publication.
update public.retail_course_chapters c set content=v.content,key_terms=v.key_terms,case_study=v.case_study,exercises=v.exercises,simulation=v.simulation,publication_status='review',updated_at=now() from (values
(1, $lesson$# Konsep pemasaran dan nilai pelanggan

## Capaian pembelajaran
Mahasiswa mampu menganalisis pasar dan pelanggan, merancang strategi pemasaran ritel, mengelola kampanye lintas kanal, dan mengevaluasi kinerja berdasarkan bukti serta etika.

## Materi inti
Pemasaran mengidentifikasi kebutuhan pasar, menciptakan nilai, mengomunikasikan penawaran, dan membangun hubungan yang berkelanjutan. Dalam ritel, nilai pelanggan bukan hanya harga murah; nilai juga mencakup kemudahan, ketersediaan, kualitas, kecepatan, pengalaman, kepercayaan, dan layanan setelah pembelian.

Proposisi nilai harus menjelaskan segmen yang dilayani, masalah yang diselesaikan, manfaat utama, dan alasan pelanggan memilih toko. Bedakan orientasi produk, penjualan, dan pelanggan. Keputusan pemasaran harus terhubung dengan operasi agar janji promosi sesuai kemampuan stok dan layanan.

## Studi kasus
Toko menawarkan “harga termurah” tetapi tidak memiliki bukti pembanding dan stok sering kosong. Rumuskan proposisi nilai yang kredibel.

## Praktikum
Buat value proposition canvas untuk satu segmen pelanggan ritel.

## Evaluasi mandiri
1. Jelaskan segmen dan tujuan bisnis yang dipilih.
2. Tunjukkan data, asumsi, dan metrik yang digunakan.
3. Evaluasi dampak terhadap pelanggan, margin, dan risiko.

## Catatan
Contoh kasus adalah latihan. Penggunaan data pelanggan dan klaim iklan harus mengikuti kebijakan serta regulasi terkini.$lesson$, '["segmentasi","positioning","customer journey","conversion","retensi","marketing ROI"]'::jsonb, '{"brief":"Toko menawarkan “harga termurah” tetapi tidak memiliki bukti pembanding dan stok sering kosong. Rumuskan proposisi nilai yang kredibel.","title":"Konsep pemasaran dan nilai pelanggan","discussion_questions":["Apa kebutuhan pelanggan dan tujuan kampanye?","Metrik dan bukti apa yang diperlukan?","Apa risiko etika dan dampak keuangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Toko menawarkan “harga termurah” tetapi tidak memiliki bukti pembanding dan stok sering kosong. Rumuskan proposisi nilai yang kredibel."},{"type":"praktikum","prompt":"Buat value proposition canvas untuk satu segmen pelanggan ritel."}]'::jsonb, '{"title":"Lab pemasaran ritel","inputs":["segmen pelanggan","anggaran","kanal dan penawaran"],"outputs":["rencana kampanye","proyeksi KPI","evaluasi risiko"],"description":"Buat value proposition canvas untuk satu segmen pelanggan ritel."}'::jsonb),
(2, $lesson$# Perilaku konsumen dan shopper journey

## Capaian pembelajaran
Mahasiswa mampu menganalisis pasar dan pelanggan, merancang strategi pemasaran ritel, mengelola kampanye lintas kanal, dan mengevaluasi kinerja berdasarkan bukti serta etika.

## Materi inti
Perilaku konsumen mempelajari bagaimana individu mengenali kebutuhan, mencari informasi, mengevaluasi alternatif, membeli, menggunakan, dan mengevaluasi produk. Faktor budaya, sosial, pribadi, psikologis, situasional, dan digital memengaruhi keputusan. Jangan menggeneralisasi seluruh pelanggan berdasarkan satu observasi.

Shopper journey memetakan titik kontak sebelum, selama, dan setelah pembelian. Identifikasi kebutuhan, pertanyaan, hambatan, emosi, kanal, dan peluang perbaikan. Gunakan observasi, wawancara, ulasan, serta data transaksi dengan memperhatikan privasi.

## Studi kasus
Pelanggan melihat produk di media sosial tetapi membeli di toko pesaing. Petakan kemungkinan hambatan perjalanan.

## Praktikum
Buat customer journey map dari awareness hingga repeat purchase.

## Evaluasi mandiri
1. Jelaskan segmen dan tujuan bisnis yang dipilih.
2. Tunjukkan data, asumsi, dan metrik yang digunakan.
3. Evaluasi dampak terhadap pelanggan, margin, dan risiko.

## Catatan
Contoh kasus adalah latihan. Penggunaan data pelanggan dan klaim iklan harus mengikuti kebijakan serta regulasi terkini.$lesson$, '["segmentasi","positioning","customer journey","conversion","retensi","marketing ROI"]'::jsonb, '{"brief":"Pelanggan melihat produk di media sosial tetapi membeli di toko pesaing. Petakan kemungkinan hambatan perjalanan.","title":"Perilaku konsumen dan shopper journey","discussion_questions":["Apa kebutuhan pelanggan dan tujuan kampanye?","Metrik dan bukti apa yang diperlukan?","Apa risiko etika dan dampak keuangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Pelanggan melihat produk di media sosial tetapi membeli di toko pesaing. Petakan kemungkinan hambatan perjalanan."},{"type":"praktikum","prompt":"Buat customer journey map dari awareness hingga repeat purchase."}]'::jsonb, '{"title":"Lab pemasaran ritel","inputs":["segmen pelanggan","anggaran","kanal dan penawaran"],"outputs":["rencana kampanye","proyeksi KPI","evaluasi risiko"],"description":"Buat customer journey map dari awareness hingga repeat purchase."}'::jsonb),
(3, $lesson$# Riset pasar dan segmentasi pelanggan

## Capaian pembelajaran
Mahasiswa mampu menganalisis pasar dan pelanggan, merancang strategi pemasaran ritel, mengelola kampanye lintas kanal, dan mengevaluasi kinerja berdasarkan bukti serta etika.

## Materi inti
Riset pasar mengurangi ketidakpastian melalui pertanyaan, metode, sampel, pengumpulan, analisis, dan interpretasi. Data primer dapat diperoleh dari survei, wawancara, observasi, atau eksperimen; data sekunder berasal dari laporan dan sumber yang tersedia. Metode harus sesuai pertanyaan dan keterbatasan waktu serta biaya.

Segmentasi mengelompokkan pelanggan berdasarkan kebutuhan atau perilaku yang relevan, misalnya demografi, geografi, psikografi, dan perilaku. Segmen harus dapat diidentifikasi, dijangkau, cukup berarti, dan dapat dilayani. Hindari penggunaan atribut sensitif atau data pribadi tanpa dasar yang sah.

## Studi kasus
Toko ingin mengetahui mengapa pelanggan tidak kembali. Rancang riset sederhana yang tidak bias.

## Praktikum
Buat kuesioner singkat dan rencana sampling untuk pelanggan toko.

## Evaluasi mandiri
1. Jelaskan segmen dan tujuan bisnis yang dipilih.
2. Tunjukkan data, asumsi, dan metrik yang digunakan.
3. Evaluasi dampak terhadap pelanggan, margin, dan risiko.

## Catatan
Contoh kasus adalah latihan. Penggunaan data pelanggan dan klaim iklan harus mengikuti kebijakan serta regulasi terkini.$lesson$, '["segmentasi","positioning","customer journey","conversion","retensi","marketing ROI"]'::jsonb, '{"brief":"Toko ingin mengetahui mengapa pelanggan tidak kembali. Rancang riset sederhana yang tidak bias.","title":"Riset pasar dan segmentasi pelanggan","discussion_questions":["Apa kebutuhan pelanggan dan tujuan kampanye?","Metrik dan bukti apa yang diperlukan?","Apa risiko etika dan dampak keuangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Toko ingin mengetahui mengapa pelanggan tidak kembali. Rancang riset sederhana yang tidak bias."},{"type":"praktikum","prompt":"Buat kuesioner singkat dan rencana sampling untuk pelanggan toko."}]'::jsonb, '{"title":"Lab pemasaran ritel","inputs":["segmen pelanggan","anggaran","kanal dan penawaran"],"outputs":["rencana kampanye","proyeksi KPI","evaluasi risiko"],"description":"Buat kuesioner singkat dan rencana sampling untuk pelanggan toko."}'::jsonb),
(4, $lesson$# Targeting, positioning, dan brand value

## Capaian pembelajaran
Mahasiswa mampu menganalisis pasar dan pelanggan, merancang strategi pemasaran ritel, mengelola kampanye lintas kanal, dan mengevaluasi kinerja berdasarkan bukti serta etika.

## Materi inti
Targeting memilih segmen yang akan dilayani berdasarkan ukuran, potensi, kebutuhan, persaingan, kemampuan, dan kesesuaian strategi. Positioning menetapkan posisi yang ingin diingat pelanggan dibanding alternatif lain. Brand value dibangun melalui janji yang konsisten, pengalaman, bukti, dan kepercayaan.

Pernyataan positioning perlu menyebut target, kategori, manfaat pembeda, dan alasan untuk percaya. Jangan memilih target hanya karena terlihat besar; pertimbangkan kemampuan toko melayani segmen tersebut secara menguntungkan dan etis.

## Studi kasus
Dua toko menjual produk sama tetapi menyasar pelanggan berbeda. Susun positioning yang berbeda dan dapat dibuktikan.

## Praktikum
Buat positioning statement dan peta persepsi dua pesaing.

## Evaluasi mandiri
1. Jelaskan segmen dan tujuan bisnis yang dipilih.
2. Tunjukkan data, asumsi, dan metrik yang digunakan.
3. Evaluasi dampak terhadap pelanggan, margin, dan risiko.

## Catatan
Contoh kasus adalah latihan. Penggunaan data pelanggan dan klaim iklan harus mengikuti kebijakan serta regulasi terkini.$lesson$, '["segmentasi","positioning","customer journey","conversion","retensi","marketing ROI"]'::jsonb, '{"brief":"Dua toko menjual produk sama tetapi menyasar pelanggan berbeda. Susun positioning yang berbeda dan dapat dibuktikan.","title":"Targeting, positioning, dan brand value","discussion_questions":["Apa kebutuhan pelanggan dan tujuan kampanye?","Metrik dan bukti apa yang diperlukan?","Apa risiko etika dan dampak keuangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Dua toko menjual produk sama tetapi menyasar pelanggan berbeda. Susun positioning yang berbeda dan dapat dibuktikan."},{"type":"praktikum","prompt":"Buat positioning statement dan peta persepsi dua pesaing."}]'::jsonb, '{"title":"Lab pemasaran ritel","inputs":["segmen pelanggan","anggaran","kanal dan penawaran"],"outputs":["rencana kampanye","proyeksi KPI","evaluasi risiko"],"description":"Buat positioning statement dan peta persepsi dua pesaing."}'::jsonb),
(5, $lesson$# Retail marketing mix dan omnichannel

## Capaian pembelajaran
Mahasiswa mampu menganalisis pasar dan pelanggan, merancang strategi pemasaran ritel, mengelola kampanye lintas kanal, dan mengevaluasi kinerja berdasarkan bukti serta etika.

## Materi inti
Marketing mix ritel mencakup keputusan produk, harga, tempat, promosi, orang, proses, dan bukti fisik. Omnichannel menyatukan pengalaman toko, website, marketplace, aplikasi, dan layanan pelanggan. Konsistensi harga, ketersediaan, informasi, retur, dan status pesanan menjadi syarat utama.

Strategi kanal harus memperhitungkan biaya komisi, pemenuhan, retur, stok, dan kemampuan tim. Kehadiran di banyak kanal tanpa integrasi dapat menimbulkan overselling dan pengalaman buruk. Ukur hasil tiap kanal sekaligus dampak lintas kanal.

## Studi kasus
Pelanggan melihat stok tersedia online tetapi toko tidak menemukan barang. Susun perbaikan omnichannel.

## Praktikum
Rancang marketing mix untuk toko yang melayani toko fisik dan marketplace.

## Evaluasi mandiri
1. Jelaskan segmen dan tujuan bisnis yang dipilih.
2. Tunjukkan data, asumsi, dan metrik yang digunakan.
3. Evaluasi dampak terhadap pelanggan, margin, dan risiko.

## Catatan
Contoh kasus adalah latihan. Penggunaan data pelanggan dan klaim iklan harus mengikuti kebijakan serta regulasi terkini.$lesson$, '["segmentasi","positioning","customer journey","conversion","retensi","marketing ROI"]'::jsonb, '{"brief":"Pelanggan melihat stok tersedia online tetapi toko tidak menemukan barang. Susun perbaikan omnichannel.","title":"Retail marketing mix dan omnichannel","discussion_questions":["Apa kebutuhan pelanggan dan tujuan kampanye?","Metrik dan bukti apa yang diperlukan?","Apa risiko etika dan dampak keuangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Pelanggan melihat stok tersedia online tetapi toko tidak menemukan barang. Susun perbaikan omnichannel."},{"type":"praktikum","prompt":"Rancang marketing mix untuk toko yang melayani toko fisik dan marketplace."}]'::jsonb, '{"title":"Lab pemasaran ritel","inputs":["segmen pelanggan","anggaran","kanal dan penawaran"],"outputs":["rencana kampanye","proyeksi KPI","evaluasi risiko"],"description":"Rancang marketing mix untuk toko yang melayani toko fisik dan marketplace."}'::jsonb),
(6, $lesson$# Strategi produk, kategori, dan assortment

## Capaian pembelajaran
Mahasiswa mampu menganalisis pasar dan pelanggan, merancang strategi pemasaran ritel, mengelola kampanye lintas kanal, dan mengevaluasi kinerja berdasarkan bukti serta etika.

## Materi inti
Strategi produk menentukan kategori, variasi, ukuran, merek, kualitas, dan kedalaman assortment. Keputusan dipengaruhi kebutuhan segmen, ruang rak, margin, perputaran, pemasok, dan peran kategori. Produk inti, pelengkap, musiman, dan traffic driver dapat memiliki fungsi berbeda.

Evaluasi assortment dengan data penjualan, margin, stock-out, retur, dan ruang. Produk yang jarang terjual belum tentu harus dihapus jika melengkapi kebutuhan pelanggan; keputusan harus mempertimbangkan kontribusi dan substitusi. Pastikan deskripsi serta klaim produk akurat.

## Studi kasus
Kategori minuman memiliki banyak SKU lambat bergerak dan beberapa produk sering kosong. Optimalkan assortment.

## Praktikum
Buat matriks kategori dengan penjualan, margin, perputaran, dan peran produk.

## Evaluasi mandiri
1. Jelaskan segmen dan tujuan bisnis yang dipilih.
2. Tunjukkan data, asumsi, dan metrik yang digunakan.
3. Evaluasi dampak terhadap pelanggan, margin, dan risiko.

## Catatan
Contoh kasus adalah latihan. Penggunaan data pelanggan dan klaim iklan harus mengikuti kebijakan serta regulasi terkini.$lesson$, '["segmentasi","positioning","customer journey","conversion","retensi","marketing ROI"]'::jsonb, '{"brief":"Kategori minuman memiliki banyak SKU lambat bergerak dan beberapa produk sering kosong. Optimalkan assortment.","title":"Strategi produk, kategori, dan assortment","discussion_questions":["Apa kebutuhan pelanggan dan tujuan kampanye?","Metrik dan bukti apa yang diperlukan?","Apa risiko etika dan dampak keuangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Kategori minuman memiliki banyak SKU lambat bergerak dan beberapa produk sering kosong. Optimalkan assortment."},{"type":"praktikum","prompt":"Buat matriks kategori dengan penjualan, margin, perputaran, dan peran produk."}]'::jsonb, '{"title":"Lab pemasaran ritel","inputs":["segmen pelanggan","anggaran","kanal dan penawaran"],"outputs":["rencana kampanye","proyeksi KPI","evaluasi risiko"],"description":"Buat matriks kategori dengan penjualan, margin, perputaran, dan peran produk."}'::jsonb),
(7, $lesson$# Strategi harga dan elastisitas

## Capaian pembelajaran
Mahasiswa mampu menganalisis pasar dan pelanggan, merancang strategi pemasaran ritel, mengelola kampanye lintas kanal, dan mengevaluasi kinerja berdasarkan bukti serta etika.

## Materi inti
Harga memengaruhi permintaan, persepsi kualitas, margin, dan posisi bersaing. Strategi dapat berbasis biaya, nilai, persaingan, atau kombinasi. Elastisitas harga menunjukkan sensitivitas kuantitas terhadap perubahan harga, tetapi estimasinya dipengaruhi musim, promosi, ketersediaan, dan substitusi.

Hitung harga neto setelah diskon dan biaya kanal. Bedakan markup dan margin. Jangan menetapkan harga hanya dengan meniru pesaing; pertimbangkan kontribusi, tujuan kategori, dan ketentuan hukum. Uji perubahan harga secara terukur bila memungkinkan.

## Studi kasus
Harga naik 5% dan volume turun 2%. Hitung elastisitas sederhana dan jelaskan batas interpretasi.

## Praktikum
Simulasikan tiga strategi harga dan dampaknya pada margin serta volume.

## Evaluasi mandiri
1. Jelaskan segmen dan tujuan bisnis yang dipilih.
2. Tunjukkan data, asumsi, dan metrik yang digunakan.
3. Evaluasi dampak terhadap pelanggan, margin, dan risiko.

## Catatan
Contoh kasus adalah latihan. Penggunaan data pelanggan dan klaim iklan harus mengikuti kebijakan serta regulasi terkini.$lesson$, '["segmentasi","positioning","customer journey","conversion","retensi","marketing ROI"]'::jsonb, '{"brief":"Harga naik 5% dan volume turun 2%. Hitung elastisitas sederhana dan jelaskan batas interpretasi.","title":"Strategi harga dan elastisitas","discussion_questions":["Apa kebutuhan pelanggan dan tujuan kampanye?","Metrik dan bukti apa yang diperlukan?","Apa risiko etika dan dampak keuangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Harga naik 5% dan volume turun 2%. Hitung elastisitas sederhana dan jelaskan batas interpretasi."},{"type":"praktikum","prompt":"Simulasikan tiga strategi harga dan dampaknya pada margin serta volume."}]'::jsonb, '{"title":"Lab pemasaran ritel","inputs":["segmen pelanggan","anggaran","kanal dan penawaran"],"outputs":["rencana kampanye","proyeksi KPI","evaluasi risiko"],"description":"Simulasikan tiga strategi harga dan dampaknya pada margin serta volume."}'::jsonb),
(8, $lesson$# Promosi, iklan, dan komunikasi terpadu

## Capaian pembelajaran
Mahasiswa mampu menganalisis pasar dan pelanggan, merancang strategi pemasaran ritel, mengelola kampanye lintas kanal, dan mengevaluasi kinerja berdasarkan bukti serta etika.

## Materi inti
Promosi bertujuan memberi informasi, mendorong percobaan, meningkatkan kunjungan, atau memperkuat loyalitas. Bauran komunikasi mencakup iklan, promosi penjualan, hubungan masyarakat, penjualan personal, konten, dan kanal digital. Setiap pesan harus memiliki target, proposisi, bukti, kanal, periode, dan tindakan yang diminta.

Promosi harus menyebut syarat, stok, masa berlaku, pengecualian, dan batas klaim. Evaluasi incremental sales, margin setelah promo, biaya kampanye, dan efek setelah promosi. Jangan menganggap seluruh penjualan selama promo sebagai penjualan tambahan.

## Studi kasus
Diskon meningkatkan transaksi tetapi margin turun tajam. Evaluasi desain promosi dan metriknya.

## Praktikum
Buat brief kampanye dengan tujuan, audiens, pesan, kanal, biaya, dan KPI.

## Evaluasi mandiri
1. Jelaskan segmen dan tujuan bisnis yang dipilih.
2. Tunjukkan data, asumsi, dan metrik yang digunakan.
3. Evaluasi dampak terhadap pelanggan, margin, dan risiko.

## Catatan
Contoh kasus adalah latihan. Penggunaan data pelanggan dan klaim iklan harus mengikuti kebijakan serta regulasi terkini.$lesson$, '["segmentasi","positioning","customer journey","conversion","retensi","marketing ROI"]'::jsonb, '{"brief":"Diskon meningkatkan transaksi tetapi margin turun tajam. Evaluasi desain promosi dan metriknya.","title":"Promosi, iklan, dan komunikasi terpadu","discussion_questions":["Apa kebutuhan pelanggan dan tujuan kampanye?","Metrik dan bukti apa yang diperlukan?","Apa risiko etika dan dampak keuangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Diskon meningkatkan transaksi tetapi margin turun tajam. Evaluasi desain promosi dan metriknya."},{"type":"praktikum","prompt":"Buat brief kampanye dengan tujuan, audiens, pesan, kanal, biaya, dan KPI."}]'::jsonb, '{"title":"Lab pemasaran ritel","inputs":["segmen pelanggan","anggaran","kanal dan penawaran"],"outputs":["rencana kampanye","proyeksi KPI","evaluasi risiko"],"description":"Buat brief kampanye dengan tujuan, audiens, pesan, kanal, biaya, dan KPI."}'::jsonb),
(9, $lesson$# Konten digital dan social commerce

## Capaian pembelajaran
Mahasiswa mampu menganalisis pasar dan pelanggan, merancang strategi pemasaran ritel, mengelola kampanye lintas kanal, dan mengevaluasi kinerja berdasarkan bukti serta etika.

## Materi inti
Konten digital membantu pelanggan menemukan, memahami, dan mempercayai produk. Format dapat berupa video demonstrasi, foto spesifikasi, ulasan, tutorial, live commerce, dan konten edukasi. Kalender konten perlu menghubungkan tema, audiens, format, kanal, pemilik, dan jadwal.

Social commerce menggabungkan penemuan dan transaksi melalui platform sosial. Pastikan tautan, stok, harga, klaim, hak cipta, dan pengungkapan kerja sama komersial sesuai aturan. Ukur reach, engagement, click-through, conversion, biaya, dan kualitas pelanggan, bukan hanya jumlah likes.

## Studi kasus
Konten viral menghasilkan banyak klik tetapi sedikit pembelian. Cari kemungkinan masalah funnel.

## Praktikum
Buat kalender konten 14 hari untuk satu kategori produk.

## Evaluasi mandiri
1. Jelaskan segmen dan tujuan bisnis yang dipilih.
2. Tunjukkan data, asumsi, dan metrik yang digunakan.
3. Evaluasi dampak terhadap pelanggan, margin, dan risiko.

## Catatan
Contoh kasus adalah latihan. Penggunaan data pelanggan dan klaim iklan harus mengikuti kebijakan serta regulasi terkini.$lesson$, '["segmentasi","positioning","customer journey","conversion","retensi","marketing ROI"]'::jsonb, '{"brief":"Konten viral menghasilkan banyak klik tetapi sedikit pembelian. Cari kemungkinan masalah funnel.","title":"Konten digital dan social commerce","discussion_questions":["Apa kebutuhan pelanggan dan tujuan kampanye?","Metrik dan bukti apa yang diperlukan?","Apa risiko etika dan dampak keuangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Konten viral menghasilkan banyak klik tetapi sedikit pembelian. Cari kemungkinan masalah funnel."},{"type":"praktikum","prompt":"Buat kalender konten 14 hari untuk satu kategori produk."}]'::jsonb, '{"title":"Lab pemasaran ritel","inputs":["segmen pelanggan","anggaran","kanal dan penawaran"],"outputs":["rencana kampanye","proyeksi KPI","evaluasi risiko"],"description":"Buat kalender konten 14 hari untuk satu kategori produk."}'::jsonb),
(10, $lesson$# CRM, database, dan personalisasi

## Capaian pembelajaran
Mahasiswa mampu menganalisis pasar dan pelanggan, merancang strategi pemasaran ritel, mengelola kampanye lintas kanal, dan mengevaluasi kinerja berdasarkan bukti serta etika.

## Materi inti
CRM mengelola hubungan dan interaksi pelanggan sepanjang siklus hidup. Database dapat menyimpan riwayat transaksi, preferensi, layanan, dan persetujuan sesuai tujuan serta dasar yang sah. Data harus akurat, dibatasi aksesnya, dan memiliki aturan retensi.

Personalisasi dapat berupa rekomendasi, pengingat, atau penawaran relevan. Hindari penggunaan data sensitif dan segmentasi diskriminatif. Ukur manfaat melalui relevansi, conversion, retensi, dan keluhan. Berikan cara yang jelas bagi pelanggan untuk mengelola preferensi komunikasi.

## Studi kasus
Kampanye mengirim pesan berulang kepada pelanggan yang sudah berhenti berlangganan. Perbaiki tata kelolanya.

## Praktikum
Rancang segmentasi CRM berbasis perilaku yang minim data dan transparan.

## Evaluasi mandiri
1. Jelaskan segmen dan tujuan bisnis yang dipilih.
2. Tunjukkan data, asumsi, dan metrik yang digunakan.
3. Evaluasi dampak terhadap pelanggan, margin, dan risiko.

## Catatan
Contoh kasus adalah latihan. Penggunaan data pelanggan dan klaim iklan harus mengikuti kebijakan serta regulasi terkini.$lesson$, '["segmentasi","positioning","customer journey","conversion","retensi","marketing ROI"]'::jsonb, '{"brief":"Kampanye mengirim pesan berulang kepada pelanggan yang sudah berhenti berlangganan. Perbaiki tata kelolanya.","title":"CRM, database, dan personalisasi","discussion_questions":["Apa kebutuhan pelanggan dan tujuan kampanye?","Metrik dan bukti apa yang diperlukan?","Apa risiko etika dan dampak keuangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Kampanye mengirim pesan berulang kepada pelanggan yang sudah berhenti berlangganan. Perbaiki tata kelolanya."},{"type":"praktikum","prompt":"Rancang segmentasi CRM berbasis perilaku yang minim data dan transparan."}]'::jsonb, '{"title":"Lab pemasaran ritel","inputs":["segmen pelanggan","anggaran","kanal dan penawaran"],"outputs":["rencana kampanye","proyeksi KPI","evaluasi risiko"],"description":"Rancang segmentasi CRM berbasis perilaku yang minim data dan transparan."}'::jsonb),
(11, $lesson$# Loyalitas, retensi, dan customer lifetime value

## Capaian pembelajaran
Mahasiswa mampu menganalisis pasar dan pelanggan, merancang strategi pemasaran ritel, mengelola kampanye lintas kanal, dan mengevaluasi kinerja berdasarkan bukti serta etika.

## Materi inti
Loyalitas dapat muncul dari kepuasan, kepercayaan, kemudahan, kebiasaan, dan manfaat program. Retensi mengukur kemampuan mempertahankan pelanggan selama periode tertentu. Customer lifetime value memperkirakan nilai kontribusi pelanggan sepanjang hubungan, dengan asumsi yang perlu dijelaskan.

Program loyalitas harus memiliki manfaat, syarat, perlindungan data, dan biaya yang transparan. Jangan hanya mengejar pendaftaran; ukur repeat purchase, frekuensi, margin, redemption, dan biaya reward. Pelanggan yang sering bertransaksi belum tentu paling menguntungkan jika diskonnya besar.

## Studi kasus
Program poin meningkatkan pendaftaran tetapi tidak meningkatkan pembelian ulang. Evaluasi desainnya.

## Praktikum
Hitung CLV sederhana dengan asumsi frekuensi, margin kontribusi, dan retensi.

## Evaluasi mandiri
1. Jelaskan segmen dan tujuan bisnis yang dipilih.
2. Tunjukkan data, asumsi, dan metrik yang digunakan.
3. Evaluasi dampak terhadap pelanggan, margin, dan risiko.

## Catatan
Contoh kasus adalah latihan. Penggunaan data pelanggan dan klaim iklan harus mengikuti kebijakan serta regulasi terkini.$lesson$, '["segmentasi","positioning","customer journey","conversion","retensi","marketing ROI"]'::jsonb, '{"brief":"Program poin meningkatkan pendaftaran tetapi tidak meningkatkan pembelian ulang. Evaluasi desainnya.","title":"Loyalitas, retensi, dan customer lifetime value","discussion_questions":["Apa kebutuhan pelanggan dan tujuan kampanye?","Metrik dan bukti apa yang diperlukan?","Apa risiko etika dan dampak keuangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Program poin meningkatkan pendaftaran tetapi tidak meningkatkan pembelian ulang. Evaluasi desainnya."},{"type":"praktikum","prompt":"Hitung CLV sederhana dengan asumsi frekuensi, margin kontribusi, dan retensi."}]'::jsonb, '{"title":"Lab pemasaran ritel","inputs":["segmen pelanggan","anggaran","kanal dan penawaran"],"outputs":["rencana kampanye","proyeksi KPI","evaluasi risiko"],"description":"Hitung CLV sederhana dengan asumsi frekuensi, margin kontribusi, dan retensi."}'::jsonb),
(12, $lesson$# Sales funnel dan conversion optimization

## Capaian pembelajaran
Mahasiswa mampu menganalisis pasar dan pelanggan, merancang strategi pemasaran ritel, mengelola kampanye lintas kanal, dan mengevaluasi kinerja berdasarkan bukti serta etika.

## Materi inti
Funnel menggambarkan tahapan awareness, consideration, visit, purchase, dan retention. Conversion rate dihitung dari jumlah yang melanjutkan tahap dibanding jumlah yang masuk tahap sebelumnya. Analisis funnel membantu menemukan kebocoran, tetapi definisi event dan periode harus konsisten.

Optimasi konversi dimulai dengan hipotesis berbasis bukti, prioritas dampak, biaya, dan kemudahan. Perbaikan dapat berupa informasi produk, kecepatan checkout, metode pembayaran, ketersediaan, atau kejelasan promo. Ukur perubahan dengan baseline dan eksperimen yang sesuai.

## Studi kasus
Trafik toko tinggi tetapi transaksi rendah. Buat hipotesis dan data yang diperlukan.

## Praktikum
Buat funnel dan hitung conversion rate pada setiap tahap.

## Evaluasi mandiri
1. Jelaskan segmen dan tujuan bisnis yang dipilih.
2. Tunjukkan data, asumsi, dan metrik yang digunakan.
3. Evaluasi dampak terhadap pelanggan, margin, dan risiko.

## Catatan
Contoh kasus adalah latihan. Penggunaan data pelanggan dan klaim iklan harus mengikuti kebijakan serta regulasi terkini.$lesson$, '["segmentasi","positioning","customer journey","conversion","retensi","marketing ROI"]'::jsonb, '{"brief":"Trafik toko tinggi tetapi transaksi rendah. Buat hipotesis dan data yang diperlukan.","title":"Sales funnel dan conversion optimization","discussion_questions":["Apa kebutuhan pelanggan dan tujuan kampanye?","Metrik dan bukti apa yang diperlukan?","Apa risiko etika dan dampak keuangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Trafik toko tinggi tetapi transaksi rendah. Buat hipotesis dan data yang diperlukan."},{"type":"praktikum","prompt":"Buat funnel dan hitung conversion rate pada setiap tahap."}]'::jsonb, '{"title":"Lab pemasaran ritel","inputs":["segmen pelanggan","anggaran","kanal dan penawaran"],"outputs":["rencana kampanye","proyeksi KPI","evaluasi risiko"],"description":"Buat funnel dan hitung conversion rate pada setiap tahap."}'::jsonb),
(13, $lesson$# Anggaran, CAC, ROAS, dan marketing ROI

## Capaian pembelajaran
Mahasiswa mampu menganalisis pasar dan pelanggan, merancang strategi pemasaran ritel, mengelola kampanye lintas kanal, dan mengevaluasi kinerja berdasarkan bukti serta etika.

## Materi inti
Anggaran pemasaran menetapkan sumber daya untuk kanal, konten, promosi, agensi, dan pengukuran. CAC menghitung biaya akuisisi pelanggan menurut definisi biaya dan pelanggan baru yang konsisten. ROAS membandingkan pendapatan yang diatribusikan dengan belanja iklan; ROAS bukan laba karena belum mengurangi HPP dan biaya lain.

Marketing ROI perlu menjelaskan biaya yang dimasukkan, hasil tambahan, periode, dan metode atribusi. Hindari mengklaim seluruh penjualan berasal dari satu kanal jika pelanggan berinteraksi dengan banyak titik kontak. Buat skenario dan batas penghentian kampanye.

## Studi kasus
ROAS tinggi tetapi kontribusi setelah HPP dan komisi negatif. Evaluasi kampanye.

## Praktikum
Hitung CAC, ROAS, dan ROI dari dataset latihan dengan asumsi transparan.

## Evaluasi mandiri
1. Jelaskan segmen dan tujuan bisnis yang dipilih.
2. Tunjukkan data, asumsi, dan metrik yang digunakan.
3. Evaluasi dampak terhadap pelanggan, margin, dan risiko.

## Catatan
Contoh kasus adalah latihan. Penggunaan data pelanggan dan klaim iklan harus mengikuti kebijakan serta regulasi terkini.$lesson$, '["segmentasi","positioning","customer journey","conversion","retensi","marketing ROI"]'::jsonb, '{"brief":"ROAS tinggi tetapi kontribusi setelah HPP dan komisi negatif. Evaluasi kampanye.","title":"Anggaran, CAC, ROAS, dan marketing ROI","discussion_questions":["Apa kebutuhan pelanggan dan tujuan kampanye?","Metrik dan bukti apa yang diperlukan?","Apa risiko etika dan dampak keuangan?"]}'::jsonb, '[{"type":"analisis","prompt":"ROAS tinggi tetapi kontribusi setelah HPP dan komisi negatif. Evaluasi kampanye."},{"type":"praktikum","prompt":"Hitung CAC, ROAS, dan ROI dari dataset latihan dengan asumsi transparan."}]'::jsonb, '{"title":"Lab pemasaran ritel","inputs":["segmen pelanggan","anggaran","kanal dan penawaran"],"outputs":["rencana kampanye","proyeksi KPI","evaluasi risiko"],"description":"Hitung CAC, ROAS, dan ROI dari dataset latihan dengan asumsi transparan."}'::jsonb),
(14, $lesson$# Eksperimen kampanye dan A/B testing

## Capaian pembelajaran
Mahasiswa mampu menganalisis pasar dan pelanggan, merancang strategi pemasaran ritel, mengelola kampanye lintas kanal, dan mengevaluasi kinerja berdasarkan bukti serta etika.

## Materi inti
Eksperimen menguji hipotesis dengan membandingkan perlakuan dan pembanding. A/B testing dapat menguji judul, visual, penawaran, atau halaman produk. Tetapkan metrik utama, metrik penjaga, populasi, durasi, dan aturan penghentian sebelum tes dimulai.

Randomisasi dan ukuran sampel memengaruhi validitas. Jangan mengubah banyak variabel sekaligus jika ingin mengetahui penyebab. Perhatikan musim, promosi lain, dan kontaminasi antar kelompok. Hasil yang tidak signifikan bukan bukti pasti bahwa tidak ada efek.

## Studi kasus
Dua materi iklan diuji tetapi audiens dan waktunya berbeda. Jelaskan mengapa hasilnya bias.

## Praktikum
Rancang A/B test dengan hipotesis, metrik, sampel, dan kriteria keputusan.

## Evaluasi mandiri
1. Jelaskan segmen dan tujuan bisnis yang dipilih.
2. Tunjukkan data, asumsi, dan metrik yang digunakan.
3. Evaluasi dampak terhadap pelanggan, margin, dan risiko.

## Catatan
Contoh kasus adalah latihan. Penggunaan data pelanggan dan klaim iklan harus mengikuti kebijakan serta regulasi terkini.$lesson$, '["segmentasi","positioning","customer journey","conversion","retensi","marketing ROI"]'::jsonb, '{"brief":"Dua materi iklan diuji tetapi audiens dan waktunya berbeda. Jelaskan mengapa hasilnya bias.","title":"Eksperimen kampanye dan A/B testing","discussion_questions":["Apa kebutuhan pelanggan dan tujuan kampanye?","Metrik dan bukti apa yang diperlukan?","Apa risiko etika dan dampak keuangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Dua materi iklan diuji tetapi audiens dan waktunya berbeda. Jelaskan mengapa hasilnya bias."},{"type":"praktikum","prompt":"Rancang A/B test dengan hipotesis, metrik, sampel, dan kriteria keputusan."}]'::jsonb, '{"title":"Lab pemasaran ritel","inputs":["segmen pelanggan","anggaran","kanal dan penawaran"],"outputs":["rencana kampanye","proyeksi KPI","evaluasi risiko"],"description":"Rancang A/B test dengan hipotesis, metrik, sampel, dan kriteria keputusan."}'::jsonb),
(15, $lesson$# Etika data, klaim, dan perlindungan konsumen

## Capaian pembelajaran
Mahasiswa mampu menganalisis pasar dan pelanggan, merancang strategi pemasaran ritel, mengelola kampanye lintas kanal, dan mengevaluasi kinerja berdasarkan bukti serta etika.

## Materi inti
Pemasaran etis menggunakan klaim yang dapat dibuktikan, menyampaikan syarat secara jelas, dan tidak mengeksploitasi kerentanan pelanggan. Data pribadi hanya diproses sesuai tujuan, dasar yang sah, transparansi, dan kontrol keamanan. Ulasan palsu, scarcity palsu, harga referensi menyesatkan, dan klaim kesehatan tanpa dasar merusak kepercayaan serta berisiko melanggar aturan.

Pastikan materi promosi memuat syarat, masa berlaku, pengecualian, dan kontak layanan. Verifikasi aturan perlindungan konsumen, iklan, dan data pribadi yang berlaku sebelum kampanye.

## Studi kasus
Iklan menyebut “stok tinggal sedikit” padahal stok banyak. Identifikasi masalah etika dan koreksinya.

## Praktikum
Audit materi kampanye untuk klaim, syarat, privasi, dan transparansi.

## Evaluasi mandiri
1. Jelaskan segmen dan tujuan bisnis yang dipilih.
2. Tunjukkan data, asumsi, dan metrik yang digunakan.
3. Evaluasi dampak terhadap pelanggan, margin, dan risiko.

## Catatan
Contoh kasus adalah latihan. Penggunaan data pelanggan dan klaim iklan harus mengikuti kebijakan serta regulasi terkini.$lesson$, '["segmentasi","positioning","customer journey","conversion","retensi","marketing ROI"]'::jsonb, '{"brief":"Iklan menyebut “stok tinggal sedikit” padahal stok banyak. Identifikasi masalah etika dan koreksinya.","title":"Etika data, klaim, dan perlindungan konsumen","discussion_questions":["Apa kebutuhan pelanggan dan tujuan kampanye?","Metrik dan bukti apa yang diperlukan?","Apa risiko etika dan dampak keuangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Iklan menyebut “stok tinggal sedikit” padahal stok banyak. Identifikasi masalah etika dan koreksinya."},{"type":"praktikum","prompt":"Audit materi kampanye untuk klaim, syarat, privasi, dan transparansi."}]'::jsonb, '{"title":"Lab pemasaran ritel","inputs":["segmen pelanggan","anggaran","kanal dan penawaran"],"outputs":["rencana kampanye","proyeksi KPI","evaluasi risiko"],"description":"Audit materi kampanye untuk klaim, syarat, privasi, dan transparansi."}'::jsonb),
(16, $lesson$# Rencana kampanye dan evaluasi kinerja

## Capaian pembelajaran
Mahasiswa mampu menganalisis pasar dan pelanggan, merancang strategi pemasaran ritel, mengelola kampanye lintas kanal, dan mengevaluasi kinerja berdasarkan bukti serta etika.

## Materi inti
Rencana kampanye menggabungkan tujuan SMART, insight pelanggan, target segmen, positioning, pesan, kanal, kalender, anggaran, pemilik, risiko, dan KPI. Tetapkan baseline dan metode atribusi sebelum peluncuran. Buat rencana pengujian, pemantauan, dan respons jika hasil menyimpang.

Evaluasi membandingkan hasil dengan target dan biaya, memeriksa kualitas pelanggan, margin, retensi, dan efek samping. Dokumentasikan apa yang berhasil, apa yang tidak, keterbatasan, dan keputusan berikutnya. Kampanye harus selaras dengan kapasitas stok dan layanan.

## Studi kasus
Kampanye peluncuran menghasilkan omzet tinggi tetapi banyak pembatalan. Buat evaluasi menyeluruh.

## Praktikum
Susun rencana kampanye 30 hari lengkap dengan anggaran, timeline, dan dashboard KPI.

## Evaluasi mandiri
1. Jelaskan segmen dan tujuan bisnis yang dipilih.
2. Tunjukkan data, asumsi, dan metrik yang digunakan.
3. Evaluasi dampak terhadap pelanggan, margin, dan risiko.

## Catatan
Contoh kasus adalah latihan. Penggunaan data pelanggan dan klaim iklan harus mengikuti kebijakan serta regulasi terkini.$lesson$, '["segmentasi","positioning","customer journey","conversion","retensi","marketing ROI"]'::jsonb, '{"brief":"Kampanye peluncuran menghasilkan omzet tinggi tetapi banyak pembatalan. Buat evaluasi menyeluruh.","title":"Rencana kampanye dan evaluasi kinerja","discussion_questions":["Apa kebutuhan pelanggan dan tujuan kampanye?","Metrik dan bukti apa yang diperlukan?","Apa risiko etika dan dampak keuangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Kampanye peluncuran menghasilkan omzet tinggi tetapi banyak pembatalan. Buat evaluasi menyeluruh."},{"type":"praktikum","prompt":"Susun rencana kampanye 30 hari lengkap dengan anggaran, timeline, dan dashboard KPI."}]'::jsonb, '{"title":"Lab pemasaran ritel","inputs":["segmen pelanggan","anggaran","kanal dan penawaran"],"outputs":["rencana kampanye","proyeksi KPI","evaluasi risiko"],"description":"Susun rencana kampanye 30 hari lengkap dengan anggaran, timeline, dan dashboard KPI."}'::jsonb)
) as v(chapter_number,content,key_terms,case_study,exercises,simulation) where c.document_id='c9303d36-53f5-4866-b9d1-48d6ca392a68'::uuid and c.chapter_number=v.chapter_number;
insert into public.retail_course_sources (chapter_id,source_type,title,authors,publication,publication_year,url,citation,access_note)
select c.id,s.source_type,s.title,s.authors,s.publication,s.publication_year,s.url,s.citation,s.access_note from public.retail_course_chapters c cross join (values
('book','Principles of Marketing','OpenStax','OpenStax',2023,'https://openstax.org/details/books/principles-marketing','OpenStax. (2023). Principles of Marketing.','Open textbook for marketing foundations and strategy.'),
('book','Marketing Management','Philip Kotler, Kevin Lane Keller, and Alexander Chernev','Pearson',2022,'https://www.pearson.com/','Kotler, P., Keller, K. L., & Chernev, A. (2022). Marketing Management. Pearson.','Consult the edition available through institutional library.')
) s(source_type,title,authors,publication,publication_year,url,citation,access_note) where c.document_id='c9303d36-53f5-4866-b9d1-48d6ca392a68'::uuid and not exists(select 1 from public.retail_course_sources x where x.chapter_id=c.id and x.title=s.title);
update public.retail_learning_assessments set title='Evaluasi Kompetensi: Manajemen Pemasaran',questions='[{"id":"q1","prompt":"Apa tujuan utama proposisi nilai?","options":[{"id":"a","label":"Menjelaskan segmen, kebutuhan, manfaat, dan alasan pelanggan memilih penawaran","correct":true,"explanation":"Proposisi nilai menjelaskan manfaat relevan yang dapat dibuktikan."},{"id":"b","label":"Menjanjikan harga termurah tanpa bukti","correct":false,"explanation":"Klaim harus didukung dan relevan."},{"id":"c","label":"Mencantumkan seluruh fitur tanpa prioritas","correct":false,"explanation":"Pelanggan perlu manfaat yang sesuai kebutuhannya."}]},{"id":"q2","prompt":"Apa fungsi customer journey map?","options":[{"id":"a","label":"Memetakan titik kontak, kebutuhan, hambatan, dan peluang perbaikan","correct":true,"explanation":"Peta perjalanan membantu memahami pengalaman lintas tahap."},{"id":"b","label":"Menggantikan semua data pelanggan","correct":false,"explanation":"Peta perlu dilengkapi riset dan bukti."},{"id":"c","label":"Hanya mencatat transaksi akhir","correct":false,"explanation":"Journey dimulai sebelum pembelian dan berlanjut sesudahnya."}]},{"id":"q3","prompt":"Apa perbedaan ROAS dan laba kampanye?","options":[{"id":"a","label":"ROAS membandingkan pendapatan teratribusi dengan belanja iklan, bukan laba","correct":true,"explanation":"HPP dan biaya lain perlu dihitung untuk menilai kontribusi."},{"id":"b","label":"ROAS selalu sama dengan ROI","correct":false,"explanation":"Rumus dan komponen biaya berbeda."},{"id":"c","label":"ROAS mengukur jumlah followers","correct":false,"explanation":"Followers bukan pembilang ROAS."}]},{"id":"q4","prompt":"Apa prinsip penting A/B testing?","options":[{"id":"a","label":"Menetapkan hipotesis, metrik, pembanding, dan aturan sebelum eksperimen","correct":true,"explanation":"Desain awal mengurangi bias interpretasi."},{"id":"b","label":"Mengubah banyak variabel sekaligus tanpa kontrol","correct":false,"explanation":"Penyebab perubahan menjadi sulit diidentifikasi."},{"id":"c","label":"Menghentikan tes segera setelah melihat hasil yang disukai","correct":false,"explanation":"Penghentian tanpa aturan dapat menghasilkan bias."}]},{"id":"q5","prompt":"Apa yang perlu dipertimbangkan sebelum menggunakan data pelanggan untuk personalisasi?","options":[{"id":"a","label":"Tujuan, dasar pemrosesan yang sah, transparansi, minimisasi, dan keamanan","correct":true,"explanation":"Penggunaan data harus bertanggung jawab dan sesuai ketentuan."},{"id":"b","label":"Mengumpulkan sebanyak mungkin data tanpa batas","correct":false,"explanation":"Pengumpulan berlebihan meningkatkan risiko."},{"id":"c","label":"Membagikan database ke semua kanal","correct":false,"explanation":"Akses harus dibatasi sesuai kebutuhan."}]}]'::jsonb,passing_score=70,updated_at=now() where document_id='c9303d36-53f5-4866-b9d1-48d6ca392a68'::uuid;