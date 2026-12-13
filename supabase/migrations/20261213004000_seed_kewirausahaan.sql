-- ORBITRA teaching draft: Kewirausahaan, Semester 5.
-- Instructor and business-law review required before publication.
update public.retail_course_chapters c set title=v.title,content=v.content,key_terms=v.key_terms,case_study=v.case_study,exercises=v.exercises,simulation=v.simulation,publication_status='review',updated_at=now() from (values
(1, 'Peluang usaha dan masalah pelanggan', $lesson$# Peluang usaha dan masalah pelanggan

## Capaian pembelajaran
Mahasiswa mampu mengidentifikasi peluang, memvalidasi model bisnis, merancang operasi dan keuangan, serta menyusun rencana pertumbuhan usaha ritel yang bertanggung jawab.

## Materi inti
Kewirausahaan mengidentifikasi masalah yang cukup penting bagi pelanggan dan membangun solusi yang layak, dapat dijalankan, serta berkelanjutan. Peluang dapat muncul dari kebutuhan yang belum terpenuhi, proses yang tidak efisien, perubahan teknologi, atau pergeseran perilaku.

Bedakan ide dari peluang tervalidasi. Uji frekuensi masalah, alternatif yang digunakan, kesediaan membayar, ukuran pasar yang dapat dijangkau, dan kemampuan tim. Hindari menganggap pujian teman sebagai bukti permintaan.

## Studi kasus
Ide usaha muncul dari tren viral tetapi belum jelas masalahnya. Uji peluang.

## Praktikum
Buat opportunity map dan problem statement.

## Evaluasi mandiri
1. Pisahkan asumsi dan bukti validasi.
2. Hitung dampak ekonomi serta kebutuhan operasi.
3. Jelaskan risiko, kepatuhan, dan kriteria keputusan.

## Catatan akademik
Contoh merupakan latihan. Legalitas, pajak, dan kewajiban usaha harus diverifikasi pada sumber resmi terbaru sesuai aktivitas dan lokasi usaha.$lesson$, '["validasi pasar","value proposition","BMC","unit economics","cash flow","scaling"]'::jsonb, '{"title":"Peluang usaha dan masalah pelanggan","brief":"Ide usaha muncul dari tren viral tetapi belum jelas masalahnya. Uji peluang.","discussion_questions":["Asumsi apa yang perlu diuji terlebih dahulu?","Apa bukti permintaan dan unit economics?","Apa risiko implementasi dan kriteria go/no-go?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Ide usaha muncul dari tren viral tetapi belum jelas masalahnya. Uji peluang."},{"type":"praktikum","prompt":"Buat opportunity map dan problem statement."}]'::jsonb, '{"title":"Lab kewirausahaan ritel","description":"Buat opportunity map dan problem statement.","inputs":["masalah pelanggan","asumsi model bisnis","biaya dan kapasitas"],"outputs":["eksperimen validasi","unit economics","business plan"]}'::jsonb),
(2, 'Design thinking dan validasi masalah', $lesson$# Design thinking dan validasi masalah

## Capaian pembelajaran
Mahasiswa mampu mengidentifikasi peluang, memvalidasi model bisnis, merancang operasi dan keuangan, serta menyusun rencana pertumbuhan usaha ritel yang bertanggung jawab.

## Materi inti
Design thinking menggunakan empati, definisi masalah, ideasi, prototipe, dan pengujian untuk memahami kebutuhan. Problem statement harus berpusat pada pengguna dan konteks. Wawancara tidak boleh mengarahkan jawaban atau menjual solusi terlalu dini.

Prototipe dapat berupa sketsa, landing page, sampel produk, atau simulasi layanan. Tujuannya menguji asumsi dengan biaya rendah. Catat perilaku nyata, bukan hanya niat yang diucapkan.

## Studi kasus
Calon pelanggan mengatakan suka tetapi tidak mau mencoba. Rancang eksperimen.

## Praktikum
Rancang interview guide dan prototipe awal.

## Evaluasi mandiri
1. Pisahkan asumsi dan bukti validasi.
2. Hitung dampak ekonomi serta kebutuhan operasi.
3. Jelaskan risiko, kepatuhan, dan kriteria keputusan.

## Catatan akademik
Contoh merupakan latihan. Legalitas, pajak, dan kewajiban usaha harus diverifikasi pada sumber resmi terbaru sesuai aktivitas dan lokasi usaha.$lesson$, '["validasi pasar","value proposition","BMC","unit economics","cash flow","scaling"]'::jsonb, '{"title":"Design thinking dan validasi masalah","brief":"Calon pelanggan mengatakan suka tetapi tidak mau mencoba. Rancang eksperimen.","discussion_questions":["Asumsi apa yang perlu diuji terlebih dahulu?","Apa bukti permintaan dan unit economics?","Apa risiko implementasi dan kriteria go/no-go?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Calon pelanggan mengatakan suka tetapi tidak mau mencoba. Rancang eksperimen."},{"type":"praktikum","prompt":"Rancang interview guide dan prototipe awal."}]'::jsonb, '{"title":"Lab kewirausahaan ritel","description":"Rancang interview guide dan prototipe awal.","inputs":["masalah pelanggan","asumsi model bisnis","biaya dan kapasitas"],"outputs":["eksperimen validasi","unit economics","business plan"]}'::jsonb),
(3, 'Riset pasar dan validasi permintaan', $lesson$# Riset pasar dan validasi permintaan

## Capaian pembelajaran
Mahasiswa mampu mengidentifikasi peluang, memvalidasi model bisnis, merancang operasi dan keuangan, serta menyusun rencana pertumbuhan usaha ritel yang bertanggung jawab.

## Materi inti
Riset pasar memperkirakan segmen, ukuran pasar, alternatif, harga, tren, dan kompetisi. Bedakan TAM, SAM, dan SOM serta jelaskan metode perhitungan. Gunakan data sekunder, survei, wawancara, observasi, dan uji transaksi sesuai kebutuhan.

Validasi permintaan terbaik mengamati tindakan seperti pre-order yang sah, pembelian pilot, atau penggunaan berulang. Jangan menyamakan total populasi dengan pasar yang realistis dapat dilayani.

## Studi kasus
TAM dihitung dari seluruh penduduk tanpa segmentasi. Perbaiki ukuran pasar.

## Praktikum
Hitung TAM, SAM, SOM dengan asumsi transparan.

## Evaluasi mandiri
1. Pisahkan asumsi dan bukti validasi.
2. Hitung dampak ekonomi serta kebutuhan operasi.
3. Jelaskan risiko, kepatuhan, dan kriteria keputusan.

## Catatan akademik
Contoh merupakan latihan. Legalitas, pajak, dan kewajiban usaha harus diverifikasi pada sumber resmi terbaru sesuai aktivitas dan lokasi usaha.$lesson$, '["validasi pasar","value proposition","BMC","unit economics","cash flow","scaling"]'::jsonb, '{"title":"Riset pasar dan validasi permintaan","brief":"TAM dihitung dari seluruh penduduk tanpa segmentasi. Perbaiki ukuran pasar.","discussion_questions":["Asumsi apa yang perlu diuji terlebih dahulu?","Apa bukti permintaan dan unit economics?","Apa risiko implementasi dan kriteria go/no-go?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"TAM dihitung dari seluruh penduduk tanpa segmentasi. Perbaiki ukuran pasar."},{"type":"praktikum","prompt":"Hitung TAM, SAM, SOM dengan asumsi transparan."}]'::jsonb, '{"title":"Lab kewirausahaan ritel","description":"Hitung TAM, SAM, SOM dengan asumsi transparan.","inputs":["masalah pelanggan","asumsi model bisnis","biaya dan kapasitas"],"outputs":["eksperimen validasi","unit economics","business plan"]}'::jsonb),
(4, 'Value proposition dan model bisnis', $lesson$# Value proposition dan model bisnis

## Capaian pembelajaran
Mahasiswa mampu mengidentifikasi peluang, memvalidasi model bisnis, merancang operasi dan keuangan, serta menyusun rencana pertumbuhan usaha ritel yang bertanggung jawab.

## Materi inti
Value proposition menjelaskan pelanggan sasaran, masalah, manfaat, dan alasan solusi lebih relevan daripada alternatif. Model bisnis menjelaskan bagaimana usaha menciptakan, menyampaikan, dan menangkap nilai. Dalam ritel, hal ini mencakup kategori, kanal, lokasi, harga, pemasok, dan layanan.

Kesesuaian produk-pasar berkembang melalui eksperimen. Jangan memperluas usaha sebelum bukti retensi dan unit economics memadai.

## Studi kasus
Pelanggan menyukai fitur tetapi tidak mau membayar. Evaluasi value proposition.

## Praktikum
Susun value proposition canvas.

## Evaluasi mandiri
1. Pisahkan asumsi dan bukti validasi.
2. Hitung dampak ekonomi serta kebutuhan operasi.
3. Jelaskan risiko, kepatuhan, dan kriteria keputusan.

## Catatan akademik
Contoh merupakan latihan. Legalitas, pajak, dan kewajiban usaha harus diverifikasi pada sumber resmi terbaru sesuai aktivitas dan lokasi usaha.$lesson$, '["validasi pasar","value proposition","BMC","unit economics","cash flow","scaling"]'::jsonb, '{"title":"Value proposition dan model bisnis","brief":"Pelanggan menyukai fitur tetapi tidak mau membayar. Evaluasi value proposition.","discussion_questions":["Asumsi apa yang perlu diuji terlebih dahulu?","Apa bukti permintaan dan unit economics?","Apa risiko implementasi dan kriteria go/no-go?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pelanggan menyukai fitur tetapi tidak mau membayar. Evaluasi value proposition."},{"type":"praktikum","prompt":"Susun value proposition canvas."}]'::jsonb, '{"title":"Lab kewirausahaan ritel","description":"Susun value proposition canvas.","inputs":["masalah pelanggan","asumsi model bisnis","biaya dan kapasitas"],"outputs":["eksperimen validasi","unit economics","business plan"]}'::jsonb),
(5, 'Business Model Canvas dan unit economics', $lesson$# Business Model Canvas dan unit economics

## Capaian pembelajaran
Mahasiswa mampu mengidentifikasi peluang, memvalidasi model bisnis, merancang operasi dan keuangan, serta menyusun rencana pertumbuhan usaha ritel yang bertanggung jawab.

## Materi inti
Business Model Canvas memetakan segmen pelanggan, value proposition, kanal, hubungan pelanggan, revenue streams, key resources, activities, partners, dan cost structure. Setiap blok harus saling konsisten. Unit economics menilai kontribusi pada unit seperti pesanan, pelanggan, atau cabang.

BMC adalah hipotesis yang perlu diuji. Hitung margin kontribusi setelah biaya variabel, komisi, pengiriman, retur, dan biaya akuisisi. Volume tinggi tidak menjamin model sehat.

## Studi kasus
Usaha tumbuh omzet tetapi contribution margin negatif. Audit BMC.

## Praktikum
Isi BMC dan hitung unit economics awal.

## Evaluasi mandiri
1. Pisahkan asumsi dan bukti validasi.
2. Hitung dampak ekonomi serta kebutuhan operasi.
3. Jelaskan risiko, kepatuhan, dan kriteria keputusan.

## Catatan akademik
Contoh merupakan latihan. Legalitas, pajak, dan kewajiban usaha harus diverifikasi pada sumber resmi terbaru sesuai aktivitas dan lokasi usaha.$lesson$, '["validasi pasar","value proposition","BMC","unit economics","cash flow","scaling"]'::jsonb, '{"title":"Business Model Canvas dan unit economics","brief":"Usaha tumbuh omzet tetapi contribution margin negatif. Audit BMC.","discussion_questions":["Asumsi apa yang perlu diuji terlebih dahulu?","Apa bukti permintaan dan unit economics?","Apa risiko implementasi dan kriteria go/no-go?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Usaha tumbuh omzet tetapi contribution margin negatif. Audit BMC."},{"type":"praktikum","prompt":"Isi BMC dan hitung unit economics awal."}]'::jsonb, '{"title":"Lab kewirausahaan ritel","description":"Isi BMC dan hitung unit economics awal.","inputs":["masalah pelanggan","asumsi model bisnis","biaya dan kapasitas"],"outputs":["eksperimen validasi","unit economics","business plan"]}'::jsonb),
(6, 'Produk minimum dan pengembangan penawaran', $lesson$# Produk minimum dan pengembangan penawaran

## Capaian pembelajaran
Mahasiswa mampu mengidentifikasi peluang, memvalidasi model bisnis, merancang operasi dan keuangan, serta menyusun rencana pertumbuhan usaha ritel yang bertanggung jawab.

## Materi inti
Minimum viable product adalah versi paling sederhana yang cukup untuk menguji asumsi penting. Produk awal dapat berupa assortment terbatas, pop-up store, pre-order, atau layanan manual. Tentukan hipotesis, target pengguna, metrik, dan batas eksperimen.

Jangan menyebut produk belum aman atau tidak patuh sebagai MVP. Persyaratan keselamatan, izin, dan perlindungan konsumen tetap berlaku. Dokumentasikan feedback dan keputusan iterasi.

## Studi kasus
Produk awal belum diuji tetapi langsung diproduksi massal. Rancang MVP.

## Praktikum
Rancang MVP dan success criteria.

## Evaluasi mandiri
1. Pisahkan asumsi dan bukti validasi.
2. Hitung dampak ekonomi serta kebutuhan operasi.
3. Jelaskan risiko, kepatuhan, dan kriteria keputusan.

## Catatan akademik
Contoh merupakan latihan. Legalitas, pajak, dan kewajiban usaha harus diverifikasi pada sumber resmi terbaru sesuai aktivitas dan lokasi usaha.$lesson$, '["validasi pasar","value proposition","BMC","unit economics","cash flow","scaling"]'::jsonb, '{"title":"Produk minimum dan pengembangan penawaran","brief":"Produk awal belum diuji tetapi langsung diproduksi massal. Rancang MVP.","discussion_questions":["Asumsi apa yang perlu diuji terlebih dahulu?","Apa bukti permintaan dan unit economics?","Apa risiko implementasi dan kriteria go/no-go?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Produk awal belum diuji tetapi langsung diproduksi massal. Rancang MVP."},{"type":"praktikum","prompt":"Rancang MVP dan success criteria."}]'::jsonb, '{"title":"Lab kewirausahaan ritel","description":"Rancang MVP dan success criteria.","inputs":["masalah pelanggan","asumsi model bisnis","biaya dan kapasitas"],"outputs":["eksperimen validasi","unit economics","business plan"]}'::jsonb),
(7, 'Strategi pemasaran dan akuisisi pelanggan', $lesson$# Strategi pemasaran dan akuisisi pelanggan

## Capaian pembelajaran
Mahasiswa mampu mengidentifikasi peluang, memvalidasi model bisnis, merancang operasi dan keuangan, serta menyusun rencana pertumbuhan usaha ritel yang bertanggung jawab.

## Materi inti
Strategi pemasaran startup menghubungkan segmen, positioning, kanal, pesan, konten, dan anggaran. Pilih kanal berdasarkan tempat pelanggan mencari solusi dan biaya menjangkau mereka. Funnel mencakup awareness, consideration, conversion, retention, dan referral.

Ukur CAC, conversion, repeat rate, contribution margin, dan payback. Jangan mengoptimalkan followers jika tidak menghasilkan pelanggan yang sesuai. Pastikan klaim promosi jujur dan dapat dibuktikan.

## Studi kasus
Biaya iklan naik dan CAC melampaui margin pelanggan. Ubah strategi.

## Praktikum
Buat go-to-market plan dan funnel.

## Evaluasi mandiri
1. Pisahkan asumsi dan bukti validasi.
2. Hitung dampak ekonomi serta kebutuhan operasi.
3. Jelaskan risiko, kepatuhan, dan kriteria keputusan.

## Catatan akademik
Contoh merupakan latihan. Legalitas, pajak, dan kewajiban usaha harus diverifikasi pada sumber resmi terbaru sesuai aktivitas dan lokasi usaha.$lesson$, '["validasi pasar","value proposition","BMC","unit economics","cash flow","scaling"]'::jsonb, '{"title":"Strategi pemasaran dan akuisisi pelanggan","brief":"Biaya iklan naik dan CAC melampaui margin pelanggan. Ubah strategi.","discussion_questions":["Asumsi apa yang perlu diuji terlebih dahulu?","Apa bukti permintaan dan unit economics?","Apa risiko implementasi dan kriteria go/no-go?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Biaya iklan naik dan CAC melampaui margin pelanggan. Ubah strategi."},{"type":"praktikum","prompt":"Buat go-to-market plan dan funnel."}]'::jsonb, '{"title":"Lab kewirausahaan ritel","description":"Buat go-to-market plan dan funnel.","inputs":["masalah pelanggan","asumsi model bisnis","biaya dan kapasitas"],"outputs":["eksperimen validasi","unit economics","business plan"]}'::jsonb),
(8, 'Penjualan, negosiasi, dan channel strategy', $lesson$# Penjualan, negosiasi, dan channel strategy

## Capaian pembelajaran
Mahasiswa mampu mengidentifikasi peluang, memvalidasi model bisnis, merancang operasi dan keuangan, serta menyusun rencana pertumbuhan usaha ritel yang bertanggung jawab.

## Materi inti
Penjualan mengubah minat menjadi transaksi melalui pemahaman kebutuhan, demonstrasi, penanganan keberatan, penawaran, dan tindak lanjut. Negosiasi harus menjaga nilai dan hubungan, bukan hanya menurunkan harga. Channel strategy menentukan peran toko, reseller, marketplace, dan penjualan langsung.

Buat pipeline dengan tahap, definisi, pemilik, dan probabilitas yang realistis. Catat alasan lost deal. Hindari janji stok atau pengiriman yang tidak dapat dipenuhi.

## Studi kasus
Tim sales menjanjikan stok yang belum pasti. Buat sales governance.

## Praktikum
Buat pipeline penjualan dan script discovery.

## Evaluasi mandiri
1. Pisahkan asumsi dan bukti validasi.
2. Hitung dampak ekonomi serta kebutuhan operasi.
3. Jelaskan risiko, kepatuhan, dan kriteria keputusan.

## Catatan akademik
Contoh merupakan latihan. Legalitas, pajak, dan kewajiban usaha harus diverifikasi pada sumber resmi terbaru sesuai aktivitas dan lokasi usaha.$lesson$, '["validasi pasar","value proposition","BMC","unit economics","cash flow","scaling"]'::jsonb, '{"title":"Penjualan, negosiasi, dan channel strategy","brief":"Tim sales menjanjikan stok yang belum pasti. Buat sales governance.","discussion_questions":["Asumsi apa yang perlu diuji terlebih dahulu?","Apa bukti permintaan dan unit economics?","Apa risiko implementasi dan kriteria go/no-go?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Tim sales menjanjikan stok yang belum pasti. Buat sales governance."},{"type":"praktikum","prompt":"Buat pipeline penjualan dan script discovery."}]'::jsonb, '{"title":"Lab kewirausahaan ritel","description":"Buat pipeline penjualan dan script discovery.","inputs":["masalah pelanggan","asumsi model bisnis","biaya dan kapasitas"],"outputs":["eksperimen validasi","unit economics","business plan"]}'::jsonb),
(9, 'Operasi, pemasok, dan standar layanan', $lesson$# Operasi, pemasok, dan standar layanan

## Capaian pembelajaran
Mahasiswa mampu mengidentifikasi peluang, memvalidasi model bisnis, merancang operasi dan keuangan, serta menyusun rencana pertumbuhan usaha ritel yang bertanggung jawab.

## Materi inti
Operasi mencakup pembelian, penerimaan, stok, fulfillment, layanan, retur, dan kontrol mutu. Pemasok harus dievaluasi berdasarkan total cost, mutu, lead time, dan reliabilitas. Standar layanan memastikan pengalaman konsisten.

Mulai dengan SOP yang sederhana dan dapat dijalankan. Tetapkan pemilik, bukti, pengecualian, dan eskalasi. Jangan mengotomasi proses yang belum dipahami atau belum stabil.

## Studi kasus
Pemasok sering terlambat dan SOP belum ada. Rancang operasi awal.

## Praktikum
Susun SOP pengadaan, stok, dan layanan.

## Evaluasi mandiri
1. Pisahkan asumsi dan bukti validasi.
2. Hitung dampak ekonomi serta kebutuhan operasi.
3. Jelaskan risiko, kepatuhan, dan kriteria keputusan.

## Catatan akademik
Contoh merupakan latihan. Legalitas, pajak, dan kewajiban usaha harus diverifikasi pada sumber resmi terbaru sesuai aktivitas dan lokasi usaha.$lesson$, '["validasi pasar","value proposition","BMC","unit economics","cash flow","scaling"]'::jsonb, '{"title":"Operasi, pemasok, dan standar layanan","brief":"Pemasok sering terlambat dan SOP belum ada. Rancang operasi awal.","discussion_questions":["Asumsi apa yang perlu diuji terlebih dahulu?","Apa bukti permintaan dan unit economics?","Apa risiko implementasi dan kriteria go/no-go?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pemasok sering terlambat dan SOP belum ada. Rancang operasi awal."},{"type":"praktikum","prompt":"Susun SOP pengadaan, stok, dan layanan."}]'::jsonb, '{"title":"Lab kewirausahaan ritel","description":"Susun SOP pengadaan, stok, dan layanan.","inputs":["masalah pelanggan","asumsi model bisnis","biaya dan kapasitas"],"outputs":["eksperimen validasi","unit economics","business plan"]}'::jsonb),
(10, 'Perencanaan modal dan arus kas startup', $lesson$# Perencanaan modal dan arus kas startup

## Capaian pembelajaran
Mahasiswa mampu mengidentifikasi peluang, memvalidasi model bisnis, merancang operasi dan keuangan, serta menyusun rencana pertumbuhan usaha ritel yang bertanggung jawab.

## Materi inti
Startup ritel memerlukan modal untuk stok, deposit, renovasi, teknologi, SDM, pemasaran, dan modal kerja. Arus kas dapat negatif walaupun laporan laba menunjukkan keuntungan. Susun forecast mingguan dan bulanan serta buffer untuk ketidakpastian.

Pisahkan uang pribadi dan usaha, catat transaksi, dan tetapkan otorisasi. Uji skenario penjualan rendah, biaya naik, dan pembayaran terlambat. Jangan menggunakan proyeksi optimistis sebagai satu-satunya dasar pendanaan.

## Studi kasus
Pendiri memakai kas usaha untuk kebutuhan pribadi. Buat kontrol keuangan.

## Praktikum
Buat cash forecast 13 minggu.

## Evaluasi mandiri
1. Pisahkan asumsi dan bukti validasi.
2. Hitung dampak ekonomi serta kebutuhan operasi.
3. Jelaskan risiko, kepatuhan, dan kriteria keputusan.

## Catatan akademik
Contoh merupakan latihan. Legalitas, pajak, dan kewajiban usaha harus diverifikasi pada sumber resmi terbaru sesuai aktivitas dan lokasi usaha.$lesson$, '["validasi pasar","value proposition","BMC","unit economics","cash flow","scaling"]'::jsonb, '{"title":"Perencanaan modal dan arus kas startup","brief":"Pendiri memakai kas usaha untuk kebutuhan pribadi. Buat kontrol keuangan.","discussion_questions":["Asumsi apa yang perlu diuji terlebih dahulu?","Apa bukti permintaan dan unit economics?","Apa risiko implementasi dan kriteria go/no-go?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pendiri memakai kas usaha untuk kebutuhan pribadi. Buat kontrol keuangan."},{"type":"praktikum","prompt":"Buat cash forecast 13 minggu."}]'::jsonb, '{"title":"Lab kewirausahaan ritel","description":"Buat cash forecast 13 minggu.","inputs":["masalah pelanggan","asumsi model bisnis","biaya dan kapasitas"],"outputs":["eksperimen validasi","unit economics","business plan"]}'::jsonb),
(11, 'Harga, margin, dan titik impas', $lesson$# Harga, margin, dan titik impas

## Capaian pembelajaran
Mahasiswa mampu mengidentifikasi peluang, memvalidasi model bisnis, merancang operasi dan keuangan, serta menyusun rencana pertumbuhan usaha ritel yang bertanggung jawab.

## Materi inti
Harga harus menutup HPP, biaya variabel, komisi, retur, dan kontribusi terhadap biaya tetap. Markup dan margin memiliki denominator berbeda. BEP unit dihitung dari biaya tetap dibagi kontribusi per unit pada model sederhana.

Periksa elastisitas, posisi pesaing, nilai pelanggan, dan kapasitas. Diskon dapat meningkatkan volume tetapi menurunkan kontribusi. Jangan memperbesar penjualan dengan harga di bawah biaya variabel tanpa tujuan dan batas yang jelas.

## Studi kasus
Diskon meningkatkan transaksi namun memperbesar kerugian. Perbaiki harga.

## Praktikum
Hitung margin, BEP, dan sensitivitas harga.

## Evaluasi mandiri
1. Pisahkan asumsi dan bukti validasi.
2. Hitung dampak ekonomi serta kebutuhan operasi.
3. Jelaskan risiko, kepatuhan, dan kriteria keputusan.

## Catatan akademik
Contoh merupakan latihan. Legalitas, pajak, dan kewajiban usaha harus diverifikasi pada sumber resmi terbaru sesuai aktivitas dan lokasi usaha.$lesson$, '["validasi pasar","value proposition","BMC","unit economics","cash flow","scaling"]'::jsonb, '{"title":"Harga, margin, dan titik impas","brief":"Diskon meningkatkan transaksi namun memperbesar kerugian. Perbaiki harga.","discussion_questions":["Asumsi apa yang perlu diuji terlebih dahulu?","Apa bukti permintaan dan unit economics?","Apa risiko implementasi dan kriteria go/no-go?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Diskon meningkatkan transaksi namun memperbesar kerugian. Perbaiki harga."},{"type":"praktikum","prompt":"Hitung margin, BEP, dan sensitivitas harga."}]'::jsonb, '{"title":"Lab kewirausahaan ritel","description":"Hitung margin, BEP, dan sensitivitas harga.","inputs":["masalah pelanggan","asumsi model bisnis","biaya dan kapasitas"],"outputs":["eksperimen validasi","unit economics","business plan"]}'::jsonb),
(12, 'Legalitas, perizinan, dan tata kelola usaha', $lesson$# Legalitas, perizinan, dan tata kelola usaha

## Capaian pembelajaran
Mahasiswa mampu mengidentifikasi peluang, memvalidasi model bisnis, merancang operasi dan keuangan, serta menyusun rencana pertumbuhan usaha ritel yang bertanggung jawab.

## Materi inti
Legalitas usaha meliputi bentuk badan usaha, perizinan, pajak, kontrak, ketenagakerjaan, perlindungan konsumen, dan data pribadi. Persyaratan bergantung kegiatan, lokasi, skala, dan risiko. Periksa OSS dan instansi sektoral untuk KBLI serta dokumen yang relevan.

Simpan dokumen, pemilik kewajiban, tanggal berlaku, dan kalender pembaruan. Jangan menganggap satu NIB menyelesaikan seluruh kewajiban semua kategori. Konsultasikan kasus khusus kepada ahli berwenang.

## Studi kasus
Usaha mulai menjual kategori baru tanpa izin sektoral yang diperiksa. Buat checklist.

## Praktikum
Buat compliance checklist dan register izin.

## Evaluasi mandiri
1. Pisahkan asumsi dan bukti validasi.
2. Hitung dampak ekonomi serta kebutuhan operasi.
3. Jelaskan risiko, kepatuhan, dan kriteria keputusan.

## Catatan akademik
Contoh merupakan latihan. Legalitas, pajak, dan kewajiban usaha harus diverifikasi pada sumber resmi terbaru sesuai aktivitas dan lokasi usaha.$lesson$, '["validasi pasar","value proposition","BMC","unit economics","cash flow","scaling"]'::jsonb, '{"title":"Legalitas, perizinan, dan tata kelola usaha","brief":"Usaha mulai menjual kategori baru tanpa izin sektoral yang diperiksa. Buat checklist.","discussion_questions":["Asumsi apa yang perlu diuji terlebih dahulu?","Apa bukti permintaan dan unit economics?","Apa risiko implementasi dan kriteria go/no-go?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Usaha mulai menjual kategori baru tanpa izin sektoral yang diperiksa. Buat checklist."},{"type":"praktikum","prompt":"Buat compliance checklist dan register izin."}]'::jsonb, '{"title":"Lab kewirausahaan ritel","description":"Buat compliance checklist dan register izin.","inputs":["masalah pelanggan","asumsi model bisnis","biaya dan kapasitas"],"outputs":["eksperimen validasi","unit economics","business plan"]}'::jsonb),
(13, 'Tim, kepemimpinan, dan budaya kerja', $lesson$# Tim, kepemimpinan, dan budaya kerja

## Capaian pembelajaran
Mahasiswa mampu mengidentifikasi peluang, memvalidasi model bisnis, merancang operasi dan keuangan, serta menyusun rencana pertumbuhan usaha ritel yang bertanggung jawab.

## Materi inti
Tim awal membutuhkan pembagian peran, kompetensi, pengambilan keputusan, komunikasi, dan akuntabilitas. Pendiri harus memahami kesenjangan kemampuan dan risiko ketergantungan pada satu orang. Budaya dibentuk oleh perilaku, insentif, dan standar kerja sehari-hari.

Buat role clarity, RACI, ritme review, dan proses penyelesaian konflik. Pertumbuhan usaha tidak boleh mengabaikan keselamatan, keadilan, dan aturan ketenagakerjaan.

## Studi kasus
Pendiri memegang semua keputusan dan tim tidak jelas. Susun struktur.

## Praktikum
Susun org chart, RACI, dan ritme komunikasi.

## Evaluasi mandiri
1. Pisahkan asumsi dan bukti validasi.
2. Hitung dampak ekonomi serta kebutuhan operasi.
3. Jelaskan risiko, kepatuhan, dan kriteria keputusan.

## Catatan akademik
Contoh merupakan latihan. Legalitas, pajak, dan kewajiban usaha harus diverifikasi pada sumber resmi terbaru sesuai aktivitas dan lokasi usaha.$lesson$, '["validasi pasar","value proposition","BMC","unit economics","cash flow","scaling"]'::jsonb, '{"title":"Tim, kepemimpinan, dan budaya kerja","brief":"Pendiri memegang semua keputusan dan tim tidak jelas. Susun struktur.","discussion_questions":["Asumsi apa yang perlu diuji terlebih dahulu?","Apa bukti permintaan dan unit economics?","Apa risiko implementasi dan kriteria go/no-go?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pendiri memegang semua keputusan dan tim tidak jelas. Susun struktur."},{"type":"praktikum","prompt":"Susun org chart, RACI, dan ritme komunikasi."}]'::jsonb, '{"title":"Lab kewirausahaan ritel","description":"Susun org chart, RACI, dan ritme komunikasi.","inputs":["masalah pelanggan","asumsi model bisnis","biaya dan kapasitas"],"outputs":["eksperimen validasi","unit economics","business plan"]}'::jsonb),
(14, 'Eksperimen, metrik, dan pivot', $lesson$# Eksperimen, metrik, dan pivot

## Capaian pembelajaran
Mahasiswa mampu mengidentifikasi peluang, memvalidasi model bisnis, merancang operasi dan keuangan, serta menyusun rencana pertumbuhan usaha ritel yang bertanggung jawab.

## Materi inti
Eksperimen menguji asumsi dengan hipotesis, metode, metrik, dan aturan keputusan. North Star metric harus mencerminkan nilai pelanggan; guardrail menjaga kualitas, margin, dan kepatuhan. Pivot mengubah elemen model bisnis berdasarkan bukti, bukan hanya karena satu hasil buruk.

Catat eksperimen, hasil, ukuran sampel, dan keterbatasan. Bedakan pivot dari optimasi kecil. Jangan mengubah metrik setelah melihat hasil tanpa dokumentasi.

## Studi kasus
Metrik diubah setiap kali hasil tidak sesuai. Perbaiki disiplin eksperimen.

## Praktikum
Buat experiment backlog dan decision log.

## Evaluasi mandiri
1. Pisahkan asumsi dan bukti validasi.
2. Hitung dampak ekonomi serta kebutuhan operasi.
3. Jelaskan risiko, kepatuhan, dan kriteria keputusan.

## Catatan akademik
Contoh merupakan latihan. Legalitas, pajak, dan kewajiban usaha harus diverifikasi pada sumber resmi terbaru sesuai aktivitas dan lokasi usaha.$lesson$, '["validasi pasar","value proposition","BMC","unit economics","cash flow","scaling"]'::jsonb, '{"title":"Eksperimen, metrik, dan pivot","brief":"Metrik diubah setiap kali hasil tidak sesuai. Perbaiki disiplin eksperimen.","discussion_questions":["Asumsi apa yang perlu diuji terlebih dahulu?","Apa bukti permintaan dan unit economics?","Apa risiko implementasi dan kriteria go/no-go?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Metrik diubah setiap kali hasil tidak sesuai. Perbaiki disiplin eksperimen."},{"type":"praktikum","prompt":"Buat experiment backlog dan decision log."}]'::jsonb, '{"title":"Lab kewirausahaan ritel","description":"Buat experiment backlog dan decision log.","inputs":["masalah pelanggan","asumsi model bisnis","biaya dan kapasitas"],"outputs":["eksperimen validasi","unit economics","business plan"]}'::jsonb),
(15, 'Pertumbuhan, kemitraan, dan pendanaan', $lesson$# Pertumbuhan, kemitraan, dan pendanaan

## Capaian pembelajaran
Mahasiswa mampu mengidentifikasi peluang, memvalidasi model bisnis, merancang operasi dan keuangan, serta menyusun rencana pertumbuhan usaha ritel yang bertanggung jawab.

## Materi inti
Pertumbuhan dapat melalui cabang, kategori, kanal, kemitraan, franchise, atau ekspansi wilayah. Setiap opsi memerlukan kapasitas, kontrol, modal, dan standar. Kemitraan harus mengatur kontribusi, data, kualitas, hak, biaya, dan exit.

Pendanaan dapat berasal dari modal sendiri, pinjaman, investor, atau program yang sah. Bandingkan biaya, risiko, kendali, dan kewajiban. Jangan mengejar valuasi atau ekspansi tanpa unit economics dan tata kelola.

## Studi kasus
Permintaan meningkat tetapi kualitas layanan turun. Buat rencana scaling.

## Praktikum
Susun growth roadmap dan kebutuhan pendanaan.

## Evaluasi mandiri
1. Pisahkan asumsi dan bukti validasi.
2. Hitung dampak ekonomi serta kebutuhan operasi.
3. Jelaskan risiko, kepatuhan, dan kriteria keputusan.

## Catatan akademik
Contoh merupakan latihan. Legalitas, pajak, dan kewajiban usaha harus diverifikasi pada sumber resmi terbaru sesuai aktivitas dan lokasi usaha.$lesson$, '["validasi pasar","value proposition","BMC","unit economics","cash flow","scaling"]'::jsonb, '{"title":"Pertumbuhan, kemitraan, dan pendanaan","brief":"Permintaan meningkat tetapi kualitas layanan turun. Buat rencana scaling.","discussion_questions":["Asumsi apa yang perlu diuji terlebih dahulu?","Apa bukti permintaan dan unit economics?","Apa risiko implementasi dan kriteria go/no-go?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Permintaan meningkat tetapi kualitas layanan turun. Buat rencana scaling."},{"type":"praktikum","prompt":"Susun growth roadmap dan kebutuhan pendanaan."}]'::jsonb, '{"title":"Lab kewirausahaan ritel","description":"Susun growth roadmap dan kebutuhan pendanaan.","inputs":["masalah pelanggan","asumsi model bisnis","biaya dan kapasitas"],"outputs":["eksperimen validasi","unit economics","business plan"]}'::jsonb),
(16, 'Business plan dan pitch proyek ritel', $lesson$# Business plan dan pitch proyek ritel

## Capaian pembelajaran
Mahasiswa mampu mengidentifikasi peluang, memvalidasi model bisnis, merancang operasi dan keuangan, serta menyusun rencana pertumbuhan usaha ritel yang bertanggung jawab.

## Materi inti
Business plan menyatukan masalah, pelanggan, solusi, pasar, model bisnis, strategi, operasi, tim, proyeksi, risiko, dan kebutuhan modal. Pitch harus menjelaskan masalah, bukti, solusi, traction, ekonomi unit, dan rencana penggunaan dana.

Proyeksi harus menyebut asumsi dan skenario. Presentasi bukan pengganti data. Rencana implementasi perlu milestone, pemilik, KPI, kriteria go/no-go, dan mekanisme evaluasi.

## Studi kasus
Buat business plan usaha ritel yang dapat diuji dan dipresentasikan.

## Praktikum
Presentasikan business plan dan pitch deck.

## Evaluasi mandiri
1. Pisahkan asumsi dan bukti validasi.
2. Hitung dampak ekonomi serta kebutuhan operasi.
3. Jelaskan risiko, kepatuhan, dan kriteria keputusan.

## Catatan akademik
Contoh merupakan latihan. Legalitas, pajak, dan kewajiban usaha harus diverifikasi pada sumber resmi terbaru sesuai aktivitas dan lokasi usaha.$lesson$, '["validasi pasar","value proposition","BMC","unit economics","cash flow","scaling"]'::jsonb, '{"title":"Business plan dan pitch proyek ritel","brief":"Buat business plan usaha ritel yang dapat diuji dan dipresentasikan.","discussion_questions":["Asumsi apa yang perlu diuji terlebih dahulu?","Apa bukti permintaan dan unit economics?","Apa risiko implementasi dan kriteria go/no-go?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Buat business plan usaha ritel yang dapat diuji dan dipresentasikan."},{"type":"praktikum","prompt":"Presentasikan business plan dan pitch deck."}]'::jsonb, '{"title":"Lab kewirausahaan ritel","description":"Presentasikan business plan dan pitch deck.","inputs":["masalah pelanggan","asumsi model bisnis","biaya dan kapasitas"],"outputs":["eksperimen validasi","unit economics","business plan"]}'::jsonb)
) as v(chapter_number,title,content,key_terms,case_study,exercises,simulation) where c.document_id='e75dfd92-38a6-4d11-aab0-40da57462988'::uuid and c.chapter_number=v.chapter_number;
insert into public.retail_course_sources (chapter_id,source_type,title,authors,publication,publication_year,url,citation,access_note) select c.id,s.source_type,s.title,s.authors,s.publication,s.publication_year,s.url,s.citation,s.access_note from public.retail_course_chapters c cross join (values ('book','The Lean Startup','Eric Ries','Crown Business',2011,'https://theleanstartup.com/','Ries, E. The Lean Startup.','Entrepreneurship and validated learning reference.'),('book','Business Model Generation','Alexander Osterwalder and Yves Pigneur','Wiley',2010,'https://www.strategyzer.com/library/business-model-generation','Osterwalder, A., & Pigneur, Y. Business Model Generation.','Business model design reference.'),('book','Disciplined Entrepreneurship','Bill Aulet','Wiley',2013,'https://www.disciplinedentrepreneurship.com/','Aulet, B. Disciplined Entrepreneurship.','Entrepreneurship process reference.'),('government','Online Single Submission (OSS)','Kementerian Investasi dan Hilirisasi/BKPM','OSS Indonesia',2025,'https://oss.go.id/','OSS Indonesia. Portal Perizinan Berusaha.','Verify current business licensing requirements.')) s(source_type,title,authors,publication,publication_year,url,citation,access_note) where c.document_id='e75dfd92-38a6-4d11-aab0-40da57462988'::uuid and not exists(select 1 from public.retail_course_sources x where x.chapter_id=c.id and x.title=s.title);
update public.retail_learning_assessments set title='Evaluasi Kompetensi: Kewirausahaan',questions='[{"id":"q1","prompt":"Apa yang membedakan ide dari peluang usaha tervalidasi?","options":[{"id":"a","label":"Bukti masalah pelanggan dan perilaku nyata yang mendukung permintaan","correct":true,"explanation":"Peluang memerlukan bukti, bukan sekadar ide menarik."},{"id":"b","label":"Jumlah likes pada media sosial","correct":false,"explanation":"Likes bukan bukti kesediaan membayar."},{"id":"c","label":"Keyakinan pendiri saja","correct":false,"explanation":"Asumsi perlu diuji."}]},{"id":"q2","prompt":"Apa fungsi MVP?","options":[{"id":"a","label":"Menguji asumsi penting dengan solusi minimum yang layak dan aman","correct":true,"explanation":"MVP mengurangi biaya belajar sebelum investasi besar."},{"id":"b","label":"Meluncurkan produk tanpa standar keselamatan","correct":false,"explanation":"Persyaratan keselamatan dan kepatuhan tetap berlaku."},{"id":"c","label":"Membuat semua fitur sekaligus","correct":false,"explanation":"MVP membatasi ruang lingkup pada hipotesis utama."}]},{"id":"q3","prompt":"Mengapa unit economics penting?","options":[{"id":"a","label":"Menilai kontribusi ekonomi per unit transaksi, pelanggan, atau cabang","correct":true,"explanation":"Pertumbuhan volume tidak selalu berarti model sehat."},{"id":"b","label":"Mengukur jumlah followers","correct":false,"explanation":"Followers bukan ukuran kontribusi."},{"id":"c","label":"Menggantikan laporan keuangan","correct":false,"explanation":"Unit economics melengkapi laporan dan forecast."}]},{"id":"q4","prompt":"Apa yang harus dimasukkan dalam cash forecast startup?","options":[{"id":"a","label":"Waktu penerimaan dan pembayaran, stok, biaya, dan skenario","correct":true,"explanation":"Waktu arus kas menentukan likuiditas."},{"id":"b","label":"Omzet saja","correct":false,"explanation":"Omzet tidak sama dengan kas masuk."},{"id":"c","label":"Hanya laba tahunan","correct":false,"explanation":"Forecast kas memerlukan timing."}]},{"id":"q5","prompt":"Kapan pivot sebaiknya dipertimbangkan?","options":[{"id":"a","label":"Ketika bukti berulang menunjukkan asumsi inti tidak valid dan alternatif lebih menjanjikan","correct":true,"explanation":"Pivot perlu didasarkan pada bukti dan pembelajaran."},{"id":"b","label":"Setelah satu komentar negatif","correct":false,"explanation":"Satu komentar belum tentu mewakili pasar."},{"id":"c","label":"Tanpa mengukur hasil eksperimen","correct":false,"explanation":"Keputusan harus menggunakan bukti."}]}]'::jsonb,passing_score=70,updated_at=now() where document_id='e75dfd92-38a6-4d11-aab0-40da57462988'::uuid;