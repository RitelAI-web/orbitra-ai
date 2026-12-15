-- Rebuild two mismatched Bahasa Indonesia chapters with topic-specific learning assets.
-- Audit remains needs_revision until independent academic review and rendered evidence exist.

update public.retail_course_chapters
set
 content = $chapter$
# Bab 9 — Presentasi Data dan Rekomendasi

## Capaian pembelajaran
Setelah mempelajari bab ini, mahasiswa mampu:
1. Mengubah tabel operasional ritel menjadi pesan utama yang relevan bagi pengambil keputusan.
2. Memilih visualisasi berdasarkan jenis pertanyaan, skala, dan karakter data.
3. Menyampaikan konteks metrik, periode, sumber, pembanding, serta keterbatasan data.
4. Merumuskan rekomendasi yang memiliki bukti, pemilik tindakan, tenggat, dan ukuran keberhasilan.

## 1. Mulai dari keputusan, bukan dari dekorasi grafik
Presentasi data bukan kegiatan memindahkan semua angka ke slide. Presenter perlu mengetahui keputusan apa yang harus dibuat audiens. Kepala toko yang harus menentukan jadwal replenishment memerlukan informasi SKU, jam kejadian, stok tersedia, dan dampak penjualan. Manajer area yang membandingkan cabang memerlukan definisi metrik dan periode yang seragam. Karena itu, rumuskan satu pertanyaan keputusan sebelum memilih tabel atau grafik.

Gunakan pola pesan: **temuan → bukti → arti operasional → tindakan yang diminta**. Contoh: “Ketersediaan air mineral 600 ml turun pada jam makan siang; catatan stok dan penjualan per jam menunjukkan pengisian rak terlambat; jadwalkan pemeriksaan rak sebelum puncak permintaan dan ukur availability per jam selama dua minggu.” Kalimat tersebut lebih berguna daripada judul “Data Penjualan”.

## 2. Pastikan angka dapat dipercaya
Sebelum membuat visual, catat definisi metrik, unit, periode, sumber, cakupan, dan waktu ekstraksi. Bedakan omzet dari jumlah transaksi, unit terjual dari jumlah struk, serta stok sistem dari stok fisik. Nyatakan apakah angka merupakan data aktual, estimasi, atau simulasi pembelajaran. Jika ada retur, void, transaksi offline, atau stockout, jelaskan perlakuan datanya.

Perbandingan harus setara. Bandingkan hari kerja dengan hari kerja yang sebanding, bukan langsung membandingkan satu hari promosi dengan hari normal. Persentase perubahan dihitung dengan (nilai baru − nilai awal) / nilai awal × 100%; sebutkan basis pembanding dan jangan gunakan persentase jika nilai awal nol. Rata-rata dapat menutupi variasi antarcabang, sehingga tampilkan median atau rentang bila distribusi sangat berbeda.

## 3. Pilih bentuk visual yang tepat
- Grafik garis: perubahan dari waktu ke waktu, misalnya penjualan per jam selama tujuh hari.
- Batang: perbandingan kategori atau cabang pada periode yang sama.
- Batang bertumpuk: komposisi yang totalnya bermakna dan jumlah segmennya tidak terlalu banyak.
- Scatterplot: hubungan dua variabel, misalnya diskon dan unit terjual; korelasi tidak otomatis membuktikan sebab-akibat.
- Tabel: angka rinci yang perlu diperiksa atau ditindaklanjuti, bukan untuk menggantikan pesan utama.
- Kartu KPI: beberapa ukuran ringkas dengan definisi dan status target yang jelas.

Hindari sumbu terpotong yang membesar-besarkan perbedaan, warna yang tidak konsisten, label terlalu kecil, efek tiga dimensi, dan terlalu banyak seri. Beri judul yang menyatakan temuan, label sumbu, satuan, sumber, dan catatan periode. Gunakan pola atau label selain warna agar informasi tetap terbaca oleh pengguna dengan keterbatasan persepsi warna.

## 4. Bangun narasi presentasi
Susun alur singkat: konteks masalah, pertanyaan, metode dan sumber, temuan utama, implikasi, pilihan tindakan, lalu keputusan yang diminta. Letakkan kesimpulan pada bagian awal bila audiens eksekutif memiliki waktu terbatas. Simpan tabel rinci dan definisi tambahan pada lampiran. Satu slide sebaiknya memiliki satu pesan utama; setiap angka penting harus dapat ditelusuri ke sumbernya.

## 5. Dari temuan ke rekomendasi
Rekomendasi yang baik menyebut tindakan spesifik, alasan berbasis bukti, PIC, tenggat, kebutuhan sumber daya, risiko, serta indikator hasil. Bedakan indikator hasil (misalnya penjualan hilang akibat stockout) dari indikator proses (misalnya kepatuhan pemeriksaan rak). Tetapkan baseline dan target sebelum uji coba. Jika bukti belum cukup, ajukan eksperimen terbatas alih-alih menyatakan kepastian.

## 6. Studi kasus: antrean kasir pada jam sibuk
Kasus simulasi: sebuah minimarket mencatat waktu tunggu median 6 menit pada pukul 17.00–19.00, sedangkan target internal simulasi 4 menit. Data observasi selama lima hari menunjukkan lonjakan transaksi pada dua interval 30 menit. Sebagian pelanggan membawa lebih dari sepuluh item, sementara satu kasir juga menangani pembatalan transaksi. Angka ini adalah data latihan, bukan hasil pengukuran toko nyata.

Presenter tidak boleh langsung menyimpulkan bahwa staf kurang cepat. Periksa jumlah kedatangan, jumlah kasir aktif, variasi ukuran keranjang, gangguan POS, dan prosedur void. Visual yang tepat adalah grafik garis waktu tunggu per interval dan batang jumlah transaksi per interval. Rekomendasi uji coba: petugas kedua disiapkan pada ambang antrean tertentu dan transaksi void dialihkan melalui prosedur bantuan yang jelas. Ukur median dan persentil ke-90 waktu tunggu, kesalahan transaksi, serta jam kerja tambahan agar perbaikan satu KPI tidak merusak kontrol lain.

## 7. Latihan dan pembahasan
**Latihan 1.** Manajer ingin mengetahui apakah penjualan meningkat sepanjang minggu. Grafik apa yang paling tepat?
**Pembahasan:** Grafik garis karena urutan waktu dan arah perubahan menjadi fokus. Cantumkan periode, satuan, dan apakah data harian lengkap.

**Latihan 2.** Dua cabang memiliki omzet berbeda, tetapi jam buka dan jumlah hari operasinya berbeda. Apakah omzet total cukup untuk menyimpulkan cabang mana lebih produktif?
**Pembahasan:** Tidak. Samakan cakupan waktu dan pertimbangkan omzet per jam operasi atau metrik yang relevan, sambil tetap menampilkan nilai total sebagai konteks.

**Latihan 3.** Diskon dan penjualan naik bersamaan. Bolehkah presenter menyatakan diskon menyebabkan kenaikan?
**Pembahasan:** Belum. Ada faktor lain seperti musim, lokasi display, ketersediaan stok, dan promosi pesaing. Gunakan desain pembanding atau uji terkontrol sebelum klaim kausal.

**Latihan 4.** Buat rekomendasi dari temuan waktu tunggu median 6 menit dengan target 4 menit.
**Pembahasan:** Usulkan uji coba penjadwalan kasir tambahan pada interval puncak selama dua minggu, tetapkan PIC kepala shift, ukur median dan P90 waktu tunggu, serta pantau kesalahan transaksi dan biaya tenaga kerja. Putuskan perluasan hanya jika guardrail tetap aman.

## 8. Simulasi: Data Story Studio
Pilih satu pertanyaan keputusan dari data latihan: tren penjualan, perbandingan cabang, atau waktu tunggu. Peserta menentukan metrik, unit, periode, sumber, grafik, satu kalimat temuan, rekomendasi, PIC, dan KPI. Fasilitator mengubah satu asumsi—misalnya stok kosong atau hari promosi—lalu peserta menjelaskan apakah kesimpulan masih berlaku. Hasil akhir berupa satu slide ringkas dan catatan keterbatasan data.
$chapter$,
 learning_objectives = '["Mengubah data operasional menjadi pesan keputusan","Memilih visualisasi sesuai pertanyaan dan tipe data","Menyajikan metrik dengan konteks dan keterbatasan","Menyusun rekomendasi dengan PIC, tenggat, dan KPI"]'::jsonb,
 key_terms = '["pesan utama","baseline","metrik","visualisasi data","korelasi","kausalitas","persentil","guardrail","PIC","KPI"]'::jsonb,
 case_study = '{"title":"Antrean kasir pada jam sibuk","context":"Data simulasi lima hari: median waktu tunggu 6 menit pada pukul 17.00–19.00; target latihan 4 menit.","challenge":"Pisahkan pengaruh kedatangan pelanggan, ukuran keranjang, gangguan POS, dan ketersediaan kasir sebelum menyusun rekomendasi.","evidence":["Waktu tunggu per interval 30 menit","Jumlah transaksi per interval","Catatan void dan gangguan POS"],"decision":"Uji penempatan kasir kedua pada ambang antrean dan ukur median, P90, kesalahan transaksi, serta biaya tenaga kerja.","data_note":"Seluruh angka merupakan data simulasi pembelajaran, bukan observasi toko nyata."}'::jsonb,
 exercises = '[{"id":"bi9-q1","prompt":"Grafik apa yang tepat untuk melihat tren penjualan harian selama seminggu?","answer":"Grafik garis, dengan periode dan satuan yang konsisten.","explanation":"Urutan waktu adalah variabel utama sehingga arah dan perubahan terlihat."},{"id":"bi9-q2","prompt":"Mengapa omzet total tidak cukup membandingkan produktivitas dua cabang dengan jam operasi berbeda?","answer":"Cakupan operasi tidak setara; gunakan ukuran pembanding seperti omzet per jam operasi dengan konteks yang sesuai.","explanation":"Normalisasi membantu perbandingan, tetapi angka total tetap perlu ditampilkan sebagai konteks."},{"id":"bi9-q3","prompt":"Diskon dan penjualan naik bersamaan. Apakah itu membuktikan sebab-akibat?","answer":"Tidak; hubungan dapat dipengaruhi stok, musim, lokasi display, dan faktor lain.","explanation":"Klaim kausal memerlukan desain uji atau pembanding yang memadai."},{"id":"bi9-q4","prompt":"Rancang uji coba untuk menurunkan waktu tunggu median dari 6 ke 4 menit.","answer":"Uji kasir tambahan pada interval puncak selama dua minggu, tetapkan PIC, ukur median dan P90 serta guardrail kesalahan transaksi dan biaya.","explanation":"Rekomendasi harus dapat dijalankan dan dievaluasi, bukan hanya berupa slogan."}]'::jsonb,
 simulation = '{"name":"Data Story Studio","type":"guided_decision_lab","scenario":"Presentasikan data waktu tunggu kasir dan pilih intervensi yang dapat diuji.","inputs":["pertanyaan_keputusan","definisi_metrik","periode_dan_sumber","jenis_grafik","temuan","rekomendasi","pic","kpi","keterbatasan"],"rounds":["Pilih pertanyaan","Validasi data","Pilih visual","Susun narasi","Uji perubahan asumsi"],"success_criteria":["angka memiliki sumber dan satuan","grafik sesuai pertanyaan","rekomendasi memiliki PIC dan KPI","keterbatasan dinyatakan"]}'::jsonb,
 visualization = '{"kind":"dashboard","title":"Dari data menuju keputusan","caption":"Empat lapisan presentasi data yang dapat ditelusuri dari bukti ke tindakan.","sections":[{"label":"1 · Validasi data","items":["Definisi metrik dan satuan","Periode dan cakupan setara","Sumber dan waktu ekstraksi","Aktual, estimasi, atau simulasi"]},{"label":"2 · Pilih visual","items":["Garis untuk tren waktu","Batang untuk perbandingan","Scatter untuk hubungan","Tabel untuk rincian tindakan"]},{"label":"3 · Bangun pesan","items":["Temuan utama","Bukti yang mendukung","Implikasi operasional","Keterbatasan analisis"]},{"label":"4 · Rekomendasi","items":["Tindakan spesifik","PIC dan tenggat","Baseline dan target","KPI hasil serta guardrail"]}]}'::jsonb,
 updated_at=now()
where id='bd340992-895a-462d-964a-e83f091b4221';

update public.retail_course_chapters
set
 content = $chapter$
# Bab 10 — Negosiasi dengan Pelanggan dan Pemasok

## Capaian pembelajaran
Setelah mempelajari bab ini, mahasiswa mampu:
1. Membedakan posisi yang dinyatakan pihak dengan kepentingan yang mendasarinya.
2. Menyiapkan tujuan, batas kewenangan, BATNA, dan informasi sebelum negosiasi.
3. Menggunakan pertanyaan, mendengarkan aktif, parafrasa, dan konsesi bersyarat.
4. Menyusun kesepakatan yang jelas, etis, terukur, dan dapat ditindaklanjuti.

## 1. Negosiasi adalah proses mencari kesepakatan
Negosiasi terjadi ketika dua pihak memiliki kepentingan yang sebagian sama dan sebagian berbeda. Pelanggan mungkin menginginkan penggantian barang secepatnya; toko perlu memastikan bukti pembelian dan mengikuti kebijakan retur. Pemasok menginginkan volume pesanan stabil; toko perlu menjaga arus kas dan menghindari persediaan berlebih. Tujuannya bukan memenangkan percakapan, melainkan menemukan kesepakatan yang layak, dapat dilaksanakan, dan tidak melanggar aturan.

Bedakan **posisi** dan **kepentingan**. Posisi adalah permintaan yang terdengar, seperti “diskon harus 10%”. Kepentingan dapat berupa kepastian volume, risiko pembayaran, target margin, atau kecepatan perputaran stok. Bertanya tentang alasan di balik permintaan membuka ruang pilihan selain sekadar menerima atau menolak.

## 2. Persiapan sebelum bertemu
Tentukan hasil ideal, hasil minimum yang masih dapat diterima, dan batas yang tidak boleh dilampaui. Siapkan data penjualan, histori pemasok, kualitas, lead time, tingkat retur, kapasitas gudang, arus kas, serta kebijakan perusahaan. Tentukan siapa yang berwenang menyetujui harga, termin, kompensasi, atau perubahan kontrak. Jangan menjanjikan sesuatu di luar kewenangan.

BATNA (*Best Alternative to a Negotiated Agreement*) adalah alternatif terbaik jika kesepakatan tidak tercapai. Contoh toko memiliki pemasok cadangan yang memenuhi standar, atau pelanggan dapat memilih pengembalian dana sesuai kebijakan. BATNA bukan ancaman; ia membantu menilai apakah tawaran yang diterima lebih baik daripada alternatif yang realistis. Hindari mengarang alternatif atau menyampaikan data rahasia pihak lain.

## 3. Tahapan percakapan
1. Pembukaan: sepakati tujuan, waktu, peserta, dan agenda.
2. Eksplorasi: ajukan pertanyaan terbuka tentang kebutuhan, kendala, dan prioritas.
3. Klarifikasi: rangkum apa yang dipahami dan minta koreksi.
4. Pengembangan opsi: cari beberapa kombinasi harga, volume, jadwal, kualitas, layanan, dan pembayaran.
5. Pertukaran konsesi: setiap konsesi harus memiliki alasan dan imbal balik yang jelas.
6. Penutupan: rangkum butir yang disepakati, hal yang belum selesai, PIC, tenggat, dan cara konfirmasi tertulis.

Gunakan kalimat netral. Alih-alih “harga Anda tidak masuk akal”, katakan “pada volume dan termin saat ini, biaya total melampaui batas anggaran kami; opsi apa yang dapat mengubah total biaya tanpa menurunkan standar mutu?” Dengarkan tanpa memotong, catat fakta, dan pisahkan asumsi dari komitmen.

## 4. Menilai paket kesepakatan pemasok
Jangan membandingkan harga satuan saja. Pertimbangkan biaya total: harga, ongkos kirim, minimum order, diskon bersyarat, biaya penyimpanan, potensi rusak, retur, ketepatan pengiriman, dan termin pembayaran. Harga lebih murah dapat menjadi lebih mahal bila lead time panjang dan stok pengaman membengkak. Buat matriks kriteria berbobot hanya jika bobotnya disepakati dan dasar penilaiannya transparan.

Konsesi harus spesifik dan bersyarat: “Jika volume mingguan dapat dipastikan dan jadwal kirim dipenuhi, kami dapat mempertimbangkan kontrak tiga bulan.” Hindari konsesi sepihak yang tidak tercatat. Untuk pelanggan, jelaskan pilihan penyelesaian, syarat, waktu, dan bukti yang diperlukan dengan bahasa mudah dipahami.

## 5. Etika dan pengelolaan konflik
Jangan menggunakan tekanan palsu, informasi menyesatkan, diskriminasi, atau ancaman yang tidak dapat dijalankan. Jaga kerahasiaan harga dan data pelanggan sesuai kewenangan. Jika emosi meningkat, jeda percakapan, ulangi masalah dengan bahasa netral, dan fokus pada kriteria objektif. Bila terdapat dugaan pelanggaran, konflik kepentingan, atau permintaan di luar kebijakan, hentikan komitmen dan eskalasikan kepada atasan.

## 6. Studi kasus: negosiasi pemasok minuman
Kasus simulasi: toko memerlukan 120 karton per minggu. Pemasok A menawarkan harga Rp84.000 per karton dengan minimum 120 karton dan termin 7 hari. Pemasok B menawarkan Rp82.500 tetapi minimum 200 karton dan pembayaran tunai. Pemasok A memiliki ketepatan pengiriman historis 96% dalam data latihan; Pemasok B belum memiliki rekam jejak yang cukup. Angka merupakan skenario pembelajaran, bukan penawaran pasar aktual.

Mahasiswa harus menilai total biaya dan risiko modal kerja. Pilihan bukan hanya meminta harga turun: toko dapat menawarkan komitmen volume bertahap, jadwal pengiriman dua kali seminggu, atau evaluasi kinerja 30 hari. Kesepakatan harus memuat spesifikasi, kuantitas, harga, jadwal, toleransi kualitas, prosedur retur, termin, PIC, dan mekanisme eskalasi. Jangan menyebut pemasok B lebih baik hanya karena harga satuannya lebih rendah.

## 7. Latihan dan pembahasan
**Latihan 1.** Pemasok meminta minimum order lebih tinggi. Pertanyaan apa yang membantu menemukan kepentingannya?
**Pembahasan:** Tanyakan kendala produksi, biaya distribusi, kapasitas, dan alasan minimum order. Setelah itu eksplorasi pengiriman bertahap atau komitmen volume yang realistis.

**Latihan 2.** Mengapa BATNA perlu disiapkan sebelum negosiasi?
**Pembahasan:** BATNA memberi pembanding realistis saat menilai tawaran. Tanpanya, pihak dapat menerima kesepakatan buruk karena merasa tidak punya pilihan.

**Latihan 3.** Toko meminta diskon tambahan tanpa menawarkan imbal balik. Apa risikonya?
**Pembahasan:** Permintaan sepihak dapat merusak kepercayaan dan tidak menyelesaikan kepentingan pemasok. Gunakan pertukaran bersyarat, misalnya kepastian volume atau jadwal pesanan.

**Latihan 4.** Sebutkan butir minimum yang perlu dicatat setelah kesepakatan pemasok.
**Pembahasan:** Produk dan spesifikasi, kuantitas, harga, jadwal dan lokasi pengiriman, mutu dan retur, termin, PIC, tenggat, serta prosedur jika terjadi penyimpangan.

## 8. Simulasi: Supplier Negotiation Room
Peserta bergantian menjadi pembeli dan pemasok. Pembeli menyiapkan target, batas minimum, BATNA, dan data biaya total. Pemasok menerima kartu kendala yang tidak seluruhnya diketahui lawan bicara. Tim melakukan eksplorasi, menyusun dua paket opsi, menukar konsesi bersyarat, lalu membuat notulen kesepakatan. Fasilitator menambahkan gangguan—keterlambatan kirim atau perubahan arus kas—untuk menguji apakah kesepakatan masih layak.
$chapter$,
 learning_objectives = '["Membedakan posisi dan kepentingan pihak","Menyiapkan target, batas, BATNA, dan kewenangan","Mempraktikkan pertanyaan dan konsesi bersyarat","Mendokumentasikan kesepakatan yang etis dan dapat dilaksanakan"]'::jsonb,
 key_terms = '["posisi","kepentingan","BATNA","reservation point","konsesi bersyarat","biaya total","termin pembayaran","notulen kesepakatan","eskalasi"]'::jsonb,
 case_study = '{"title":"Negosiasi pemasok minuman","context":"Skenario simulasi: kebutuhan 120 karton per minggu. Pemasok A Rp84.000/karton, minimum 120, termin 7 hari, ketepatan pengiriman latihan 96%. Pemasok B Rp82.500/karton, minimum 200, tunai, rekam jejak belum cukup.","challenge":"Bandingkan biaya total, kebutuhan modal kerja, risiko stok berlebih, dan keandalan pengiriman; jangan memilih hanya dari harga satuan.","options":["Komitmen volume bertahap","Pengiriman dua kali seminggu","Pilot 30 hari dengan KPI mutu dan ketepatan"],"decision":"Susun paket dengan spesifikasi, volume, harga, jadwal, retur, termin, PIC, dan eskalasi.","data_note":"Angka adalah skenario pembelajaran, bukan penawaran pasar aktual."}'::jsonb,
 exercises = '[{"id":"bi10-q1","prompt":"Pemasok meminta minimum order lebih tinggi. Bagaimana menggali kepentingannya?","answer":"Tanyakan kendala produksi, distribusi, kapasitas, dan alasan minimum order; lalu eksplorasi pengiriman bertahap atau komitmen volume realistis.","explanation":"Pertanyaan terbuka membantu menemukan opsi yang memenuhi kepentingan kedua pihak."},{"id":"bi10-q2","prompt":"Apa fungsi BATNA?","answer":"Menjadi alternatif realistis untuk menilai apakah tawaran lebih baik daripada tidak mencapai kesepakatan.","explanation":"BATNA harus nyata dan berada dalam kewenangan, bukan gertakan."},{"id":"bi10-q3","prompt":"Apa risiko meminta diskon tambahan tanpa imbal balik?","answer":"Menciptakan konsesi sepihak dan merusak kepercayaan; tawarkan pertukaran bersyarat.","explanation":"Contohnya diskon ditukar dengan komitmen volume dan jadwal yang terukur."},{"id":"bi10-q4","prompt":"Sebutkan butir minimum notulen kesepakatan pemasok.","answer":"Produk, spesifikasi, kuantitas, harga, jadwal/lokasi, mutu dan retur, termin, PIC, tenggat, dan eskalasi.","explanation":"Dokumentasi mengubah kesepahaman lisan menjadi komitmen yang dapat diperiksa."}]'::jsonb,
 simulation = '{"name":"Supplier Negotiation Room","type":"roleplay_simulation","scenario":"Pembeli dan pemasok menyusun paket pasokan minuman yang memenuhi kebutuhan stok dan batas modal kerja.","roles":["pembeli ritel","pemasok","observer kepatuhan"],"rounds":["Persiapan target dan BATNA","Eksplorasi kepentingan","Pembuatan paket opsi","Konsesi bersyarat","Notulen dan uji gangguan"],"success_criteria":["alternatif dan batas kewenangan jelas","biaya total serta risiko dibahas","konsesi memiliki imbal balik","butir kesepakatan dan PIC terdokumentasi"]}'::jsonb,
 visualization = '{"kind":"process_flow","title":"Alur negosiasi yang dapat diaudit","caption":"Setiap tahap menghasilkan bukti yang membantu pihak mencapai kesepakatan tanpa komitmen di luar kewenangan.","nodes":[{"id":"prep","label":"Persiapan target, batas, BATNA"},{"id":"explore","label":"Eksplorasi kepentingan"},{"id":"options","label":"Susun beberapa paket opsi"},{"id":"trade","label":"Tukar konsesi bersyarat"},{"id":"agree","label":"Konfirmasi dan notulen"}],"edges":[{"from":"prep","to":"explore"},{"from":"explore","to":"options"},{"from":"options","to":"trade"},{"from":"trade","to":"agree"}]}'::jsonb,
 updated_at=now()
where id='c76b8d4c-0a32-4ea4-ad71-e59b6d328e43';

update public.retail_course_chapter_quality_audit
set semantic_status='needs_revision',
 reviewer_notes='Konten direkonstruksi dengan topik, contoh, latihan, simulasi, dan visualisasi khusus; menunggu review akademik independen dan bukti render sebelum dapat dinilai lulus.',
 updated_at=now()
where chapter_id in ('bd340992-895a-462d-964a-e83f091b4221','c76b8d4c-0a32-4ea4-ad71-e59b6d328e43');
