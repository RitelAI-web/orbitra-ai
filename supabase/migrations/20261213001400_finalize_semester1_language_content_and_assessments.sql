-- ORBITRA correction and assessment seed for Semester 1 Bahasa Indonesia and Bahasa Inggris.
-- Teaching content and question bank remain in academic review status.
update public.retail_course_chapters c set content=v.content,key_terms=v.key_terms,case_study=v.case_study,exercises=v.exercises,simulation=v.simulation,publication_status='review',updated_at=now() from (values
(1, $lesson$# Bab 1 — Dasar Komunikasi dan Konteks Profesional

## Capaian pembelajaran
Mahasiswa mampu menerapkan kaidah Bahasa Indonesia untuk komunikasi akademik dan profesional, menyusun dokumen bisnis yang efektif, dan mengevaluasi ketepatan informasi serta etika komunikasi.

## Materi pembelajaran
Komunikasi profesional selalu memiliki tujuan, audiens, konteks, kanal, dan tindakan yang diharapkan. Pesan kepada pelanggan berbeda dari laporan untuk manajer atau instruksi kepada staf. Sebelum menulis, tentukan apakah pesan memberi informasi, meminta tindakan, meyakinkan, atau mendokumentasikan keputusan. Gunakan 5W1H untuk memastikan informasi inti tidak hilang.

Komunikasi akademik menuntut klaim yang dapat dipertanggungjawabkan, definisi jelas, bukti, dan alur argumentasi. Komunikasi operasional menambahkan pemilik tugas, tenggat, standar hasil, dan jalur eskalasi. Hindari kata kabur seperti “segera” tanpa batas waktu. Informasi penting harus mencantumkan sumber, periode, satuan, dan batasan.

Contoh: “stok habis” tidak cukup untuk tim pembelian. Sertakan SKU, cabang, jumlah, waktu ditemukan, dampak, tindakan sementara, dan pemilik tindak lanjut.

## Studi kasus terapan
audiens; tujuan; konteks; 5W1H; tindakan; umpan balik

## Latihan
Buat pesan yang sama untuk pelanggan, pemasok, dan manajer. Bandingkan isi, nada, dan detailnya.

## Praktikum
Lab pesan operasional: penerima harus dapat melakukan tindakan hanya berdasarkan pesan tertulis.

## Evaluasi mandiri
1. Identifikasi tujuan, audiens, dan konteks komunikasi.
2. Susun dokumen sesuai kaidah bab dan jelaskan pilihan strukturnya.
3. Periksa akurasi fakta, ejaan, privasi, dan tindakan yang diminta.

## Catatan akademik
Untuk kaidah ejaan, periksa pedoman resmi Badan Bahasa versi terbaru. Data dan skenario latihan bukan data perusahaan nyata.$lesson$, '["Supervisor menerima pesan “barang kosong, mohon dicek”. Tulis ulang agar pembelian dapat bertindak tanpa menebak."]'::jsonb, '{"brief":"audiens; tujuan; konteks; 5W1H; tindakan; umpan balik","title":"Komunikasi akademik dan profesional","discussion_questions":["Siapa audiens dan tindakan apa yang diharapkan?","Bagian mana yang berupa fakta, asumsi, atau opini?","Bagaimana memastikan pesan jelas, etis, dan dapat ditindaklanjuti?"]}'::jsonb, '[{"type":"penulisan","prompt":"Buat pesan yang sama untuk pelanggan, pemasok, dan manajer. Bandingkan isi, nada, dan detailnya."},{"type":"praktik","prompt":"Lab pesan operasional: penerima harus dapat melakukan tindakan hanya berdasarkan pesan tertulis."}]'::jsonb, '{"title":"Lab komunikasi bisnis","inputs":["audiens","tujuan pesan","data pendukung"],"outputs":["draf dokumen","hasil penyuntingan","tindakan tindak lanjut"],"description":"Lab pesan operasional: penerima harus dapat melakukan tindakan hanya berdasarkan pesan tertulis."}'::jsonb),
(2, $lesson$# Analisis Audiens dan Tujuan Pesan

## Materi pembelajaran
Analisis audiens menentukan isi, tingkat detail, nada, istilah, dan kanal komunikasi. Identifikasi siapa pembaca atau pendengar, apa yang sudah mereka ketahui, kepentingannya, hambatan pemahaman, serta keputusan yang perlu dibuat. Pelanggan membutuhkan informasi sederhana dan transparan; pemasok memerlukan spesifikasi dan tenggat; manajer membutuhkan bukti, risiko, dan rekomendasi; staf toko membutuhkan instruksi yang dapat langsung dijalankan.

Tentukan tujuan utama: menginformasikan, meminta, meyakinkan, mengarahkan, atau mendokumentasikan. Gunakan peta pemangku kepentingan dan jangan menganggap semua audiens memiliki pengetahuan sama. Sesuaikan istilah teknis, contoh, panjang pesan, serta tingkat formalitas. Uji apakah penerima dapat menjawab: apa yang terjadi, mengapa penting, apa yang harus saya lakukan, dan kapan?

## Studi kasus
Toko mengubah kebijakan retur. Buat tiga versi pesan untuk pelanggan, kasir, dan pemasok; pastikan inti kebijakan konsisten tetapi detail sesuai kebutuhan audiens.

## Latihan
Buat matriks audiens berisi kebutuhan informasi, tingkat pengetahuan, risiko salah paham, kanal, dan tindakan yang diharapkan.

## Praktikum
Uji pesan kebijakan kepada tiga kelompok pengguna. Catat pertanyaan yang muncul dan revisi pesan agar lebih jelas.

## Evaluasi
Jelaskan perbedaan tujuan komunikasi informatif dan persuasif.$lesson$, '["Sunting pengumuman promo yang memiliki kesalahan “di jual”, huruf kapital, tanggal, dan tanda baca."]'::jsonb, '{"brief":"EYD; huruf kapital; kata depan; imbuhan; tanda baca; singkatan","title":"Ejaan dan tanda baca bahasa Indonesia","discussion_questions":["Siapa audiens dan tindakan apa yang diharapkan?","Bagian mana yang berupa fakta, asumsi, atau opini?","Bagaimana memastikan pesan jelas, etis, dan dapat ditindaklanjuti?"]}'::jsonb, '[{"type":"penulisan","prompt":"Sunting satu paragraf pengumuman toko dan catat kaidah untuk setiap perubahan."},{"type":"praktik","prompt":"Gunakan checklist ejaan untuk memeriksa pengumuman sebelum dipublikasikan."}]'::jsonb, '{"title":"Lab komunikasi bisnis","inputs":["audiens","tujuan pesan","data pendukung"],"outputs":["draf dokumen","hasil penyuntingan","tindakan tindak lanjut"],"description":"Gunakan checklist ejaan untuk memeriksa pengumuman sebelum dipublikasikan."}'::jsonb),
(3, $lesson$# Bab 3 — Struktur Informasi dan Alur Argumentasi

## Capaian pembelajaran
Mahasiswa mampu menerapkan kaidah Bahasa Indonesia untuk komunikasi akademik dan profesional, menyusun dokumen bisnis yang efektif, dan mengevaluasi ketepatan informasi serta etika komunikasi.

## Materi pembelajaran
Diksi adalah pemilihan kata sesuai makna, situasi, dan pembaca. Kalimat efektif menyampaikan gagasan secara jelas, hemat, logis, dan tidak menimbulkan tafsir ganda. Pastikan subjek dan predikat jelas, bentuk kalimat sejajar, kata tidak mubazir, dan keterangan ditempatkan secara tepat.

Gunakan kata kerja aktif ketika pelaku tindakan penting. Pecah kalimat yang memuat terlalu banyak instruksi. Dalam layanan pelanggan, bersikap sopan dan empatik tanpa menjanjikan sesuatu di luar kewenangan. “Kami akan mengonfirmasi status pesanan sebelum pukul 15.00” lebih terukur daripada “Pasti segera selesai”.

Periksa kalimat dengan tiga pertanyaan: apa maksudnya, siapa yang bertindak, dan apa tindakan pembaca? Istilah teknis harus dijelaskan jika audiens belum mengenalnya. Hindari klaim promosi yang tidak memiliki dasar atau kriteria pembuktian.

## Studi kasus terapan
diksi; kalimat efektif; kehematan; kesejajaran; ambiguitas; kalimat aktif

## Latihan
Sunting sepuluh instruksi SOP agar ringkas tanpa menghilangkan kontrol penting.

## Praktikum
Uji dua versi instruksi kasir kepada peserta dan catat perbedaan salah tafsir.

## Evaluasi mandiri
1. Identifikasi tujuan, audiens, dan konteks komunikasi.
2. Susun dokumen sesuai kaidah bab dan jelaskan pilihan strukturnya.
3. Periksa akurasi fakta, ejaan, privasi, dan tindakan yang diminta.

## Catatan akademik
Untuk kaidah ejaan, periksa pedoman resmi Badan Bahasa versi terbaru. Data dan skenario latihan bukan data perusahaan nyata.$lesson$, '["Ubah lima kalimat promosi yang berlebihan dan ambigu menjadi kalimat yang akurat."]'::jsonb, '{"brief":"diksi; kalimat efektif; kehematan; kesejajaran; ambiguitas; kalimat aktif","title":"Diksi dan kalimat efektif","discussion_questions":["Siapa audiens dan tindakan apa yang diharapkan?","Bagian mana yang berupa fakta, asumsi, atau opini?","Bagaimana memastikan pesan jelas, etis, dan dapat ditindaklanjuti?"]}'::jsonb, '[{"type":"penulisan","prompt":"Sunting sepuluh instruksi SOP agar ringkas tanpa menghilangkan kontrol penting."},{"type":"praktik","prompt":"Uji dua versi instruksi kasir kepada peserta dan catat perbedaan salah tafsir."}]'::jsonb, '{"title":"Lab komunikasi bisnis","inputs":["audiens","tujuan pesan","data pendukung"],"outputs":["draf dokumen","hasil penyuntingan","tindakan tindak lanjut"],"description":"Uji dua versi instruksi kasir kepada peserta dan catat perbedaan salah tafsir."}'::jsonb),
(4, $lesson$# Bab 4 — Tata Bahasa, Ejaan, dan Terminologi

## Capaian pembelajaran
Mahasiswa mampu menerapkan kaidah Bahasa Indonesia untuk komunikasi akademik dan profesional, menyusun dokumen bisnis yang efektif, dan mengevaluasi ketepatan informasi serta etika komunikasi.

## Materi pembelajaran
Gunakan Ejaan Bahasa Indonesia yang Disempurnakan (EYD) edisi terkini sebagai rujukan untuk huruf kapital, penulisan kata, unsur serapan, angka, singkatan, dan tanda baca. Kata depan di, ke, dan dari ditulis terpisah saat menunjukkan tempat; imbuhan di- ditulis serangkai dengan kata kerja. Huruf kapital mengikuti fungsi nama diri dan awal kalimat.

Tanda koma membantu memisahkan unsur perincian dan bagian kalimat tertentu, tetapi tidak digunakan sembarangan untuk memisahkan subjek dan predikat. Penulisan tanggal, nominal, satuan, kode barang, dan singkatan harus konsisten di seluruh dokumen. Jelaskan singkatan saat pertama kali muncul.

Penyuntingan ejaan dilakukan berlapis: ejaan, tanda baca, struktur kalimat, konsistensi istilah, lalu akurasi fakta. Koreksi otomatis dapat membantu, tetapi tidak memahami semua konteks. Untuk pengumuman harga dan informasi produk, pastikan angka dan syarat promosi tidak berubah saat disunting.

## Studi kasus terapan
EYD; huruf kapital; kata depan; imbuhan; tanda baca; singkatan

## Latihan
Sunting satu paragraf pengumuman toko dan catat kaidah untuk setiap perubahan.

## Praktikum
Gunakan checklist ejaan untuk memeriksa pengumuman sebelum dipublikasikan.

## Evaluasi mandiri
1. Identifikasi tujuan, audiens, dan konteks komunikasi.
2. Susun dokumen sesuai kaidah bab dan jelaskan pilihan strukturnya.
3. Periksa akurasi fakta, ejaan, privasi, dan tindakan yang diminta.

## Catatan akademik
Untuk kaidah ejaan, periksa pedoman resmi Badan Bahasa versi terbaru. Data dan skenario latihan bukan data perusahaan nyata.$lesson$, '["Laporan mencampur data penjualan, keluhan, dan rekomendasi dalam satu paragraf. Pisahkan dan susun ulang."]'::jsonb, '{"brief":"kalimat topik; kohesi; koherensi; transisi; sebab-akibat; kronologi","title":"Paragraf, kohesi, dan koherensi","discussion_questions":["Siapa audiens dan tindakan apa yang diharapkan?","Bagian mana yang berupa fakta, asumsi, atau opini?","Bagaimana memastikan pesan jelas, etis, dan dapat ditindaklanjuti?"]}'::jsonb, '[{"type":"penulisan","prompt":"Kembangkan data antrean menjadi paragraf temuan, analisis penyebab, dan implikasi."},{"type":"praktik","prompt":"Susun potongan paragraf acak menjadi laporan yang memiliki alur logis."}]'::jsonb, '{"title":"Lab komunikasi bisnis","inputs":["audiens","tujuan pesan","data pendukung"],"outputs":["draf dokumen","hasil penyuntingan","tindakan tindak lanjut"],"description":"Susun potongan paragraf acak menjadi laporan yang memiliki alur logis."}'::jsonb),
(5, $lesson$# Bab 5 — Dokumen Operasional dan Bisnis Ritel

## Capaian pembelajaran
Mahasiswa mampu menerapkan kaidah Bahasa Indonesia untuk komunikasi akademik dan profesional, menyusun dokumen bisnis yang efektif, dan mengevaluasi ketepatan informasi serta etika komunikasi.

## Materi pembelajaran
SOP menjelaskan cara menjalankan proses secara konsisten, aman, dan dapat diaudit. Dokumen memuat tujuan, ruang lingkup, definisi, peran, alat, langkah, kontrol, pengecualian, catatan, dan riwayat revisi.

Gunakan kata kerja spesifik: periksa, cocokkan, catat, simpan, dan eskalasi. Hindari “pastikan dengan baik”. Nyatakan kriteria penerimaan, pemilik, bukti yang disimpan, dan tindakan ketika kondisi tidak sesuai. SOP harus diuji oleh orang yang benar-benar menjalankan proses; instruksi yang tidak realistis akan gagal.

Gunakan versi terkendali, persetujuan, pelatihan, dan mekanisme pembaruan. Instruksi keselamatan dan kepatuhan harus mengikuti kebijakan serta regulasi yang berlaku.

## Studi kasus terapan
SOP penerimaan barang menyebut “cek kualitas” tanpa kriteria. Buat langkah yang dapat diamati.

## Latihan
Minta rekan menjalankan SOP tanpa penjelasan lisan, lalu revisi bagian yang ambigu.

## Praktikum
undefined

## Evaluasi mandiri
1. Identifikasi tujuan, audiens, dan konteks komunikasi.
2. Susun dokumen sesuai kaidah bab dan jelaskan pilihan strukturnya.
3. Periksa akurasi fakta, ejaan, privasi, dan tindakan yang diminta.

## Catatan akademik
Untuk kaidah ejaan, periksa pedoman resmi Badan Bahasa versi terbaru. Data dan skenario latihan bukan data perusahaan nyata.$lesson$, '["Deskripsi katalog tidak menyebut ukuran dan bahan sehingga menimbulkan retur. Tulis ulang."]'::jsonb, '{"brief":"deskripsi objektif; definisi operasional; karakteristik; spesifikasi; klaim produk","title":"Deskripsi dan definisi bisnis","discussion_questions":["Siapa audiens dan tindakan apa yang diharapkan?","Bagian mana yang berupa fakta, asumsi, atau opini?","Bagaimana memastikan pesan jelas, etis, dan dapat ditindaklanjuti?"]}'::jsonb, '[{"type":"penulisan","prompt":"Buat definisi operasional untuk transaksi, pelanggan aktif, retur, stock-out, dan keterlambatan."},{"type":"praktik","prompt":"Susun deskripsi produk dari spesifikasi dan tandai informasi yang belum diketahui."}]'::jsonb, '{"title":"Lab komunikasi bisnis","inputs":["audiens","tujuan pesan","data pendukung"],"outputs":["draf dokumen","hasil penyuntingan","tindakan tindak lanjut"],"description":"Susun deskripsi produk dari spesifikasi dan tandai informasi yang belum diketahui."}'::jsonb),
(6, $lesson$# Bab 6 — Surat dan Korespondensi Profesional

## Capaian pembelajaran
Mahasiswa mampu menerapkan kaidah Bahasa Indonesia untuk komunikasi akademik dan profesional, menyusun dokumen bisnis yang efektif, dan mengevaluasi ketepatan informasi serta etika komunikasi.

## Materi pembelajaran
Surat bisnis digunakan untuk permintaan, penawaran, konfirmasi, pemberitahuan, keluhan, atau keputusan. Struktur umumnya memuat identitas pengirim, tanggal, penerima, perihal, salam, pembuka, isi, penutup, penanggung jawab, dan lampiran. Isi harus menjelaskan konteks, maksud, rincian, serta tindakan yang diminta.

Permintaan perlu menyebut jumlah, spesifikasi, harga atau syarat yang relevan, tenggat, dan dokumen pendukung. Nada harus sopan, tegas, dan proporsional. Korespondensi pemasok dapat menjadi bukti kesepakatan; periksa nominal, tanggal, spesifikasi, dan otorisasi sebelum dikirim.

Gunakan template resmi, arsip yang mudah ditelusuri, serta kontrol penerima salinan. Jangan membuat komitmen hukum atau komersial di luar kewenangan. Jika surat menyangkut sengketa atau kontrak material, minta tinjauan pihak berwenang.

## Studi kasus terapan
perihal; korespondensi; lampiran; otorisasi; arsip; bukti

## Latihan
Buat surat permintaan penawaran dan surat konfirmasi pesanan.

## Praktikum
Periksa surat dengan checklist fakta, nominal, penerima, otorisasi, dan lampiran.

## Evaluasi mandiri
1. Identifikasi tujuan, audiens, dan konteks komunikasi.
2. Susun dokumen sesuai kaidah bab dan jelaskan pilihan strukturnya.
3. Periksa akurasi fakta, ejaan, privasi, dan tindakan yang diminta.

## Catatan akademik
Untuk kaidah ejaan, periksa pedoman resmi Badan Bahasa versi terbaru. Data dan skenario latihan bukan data perusahaan nyata.$lesson$, '["Buat kronologi gangguan pembayaran yang menyebabkan antrean. Bedakan log sistem dan keterangan saksi."]'::jsonb, '{"brief":"kronologi; fakta; inferensi; bukti; insiden; tindak lanjut","title":"Narasi dan kronologi kejadian","discussion_questions":["Siapa audiens dan tindakan apa yang diharapkan?","Bagian mana yang berupa fakta, asumsi, atau opini?","Bagaimana memastikan pesan jelas, etis, dan dapat ditindaklanjuti?"]}'::jsonb, '[{"type":"penulisan","prompt":"Tulis laporan kejadian kehilangan stok berdasarkan fakta yang disediakan."},{"type":"praktik","prompt":"Simulasikan wawancara saksi untuk menyusun kronologi netral tanpa mengarahkan jawaban."}]'::jsonb, '{"title":"Lab komunikasi bisnis","inputs":["audiens","tujuan pesan","data pendukung"],"outputs":["draf dokumen","hasil penyuntingan","tindakan tindak lanjut"],"description":"Simulasikan wawancara saksi untuk menyusun kronologi netral tanpa mengarahkan jawaban."}'::jsonb),
(7, $lesson$# Bab 7 — Laporan Insiden dan Laporan Kinerja

## Capaian pembelajaran
Mahasiswa mampu menerapkan kaidah Bahasa Indonesia untuk komunikasi akademik dan profesional, menyusun dokumen bisnis yang efektif, dan mengevaluasi ketepatan informasi serta etika komunikasi.

## Materi pembelajaran
Laporan menyajikan informasi secara sistematis agar pembaca memahami kondisi dan mengambil keputusan. Struktur umum meliputi judul, ringkasan eksekutif, tujuan, ruang lingkup, sumber data, temuan, analisis, rekomendasi, keterbatasan, dan lampiran.

Pisahkan data mentah, hasil perhitungan, interpretasi, dan rekomendasi. Setiap angka memerlukan periode, satuan, definisi, dan sumber. Bandingkan dengan baseline atau target yang relevan. Jangan menyimpulkan sebab-akibat hanya dari korelasi. Grafik harus memiliki label, skala yang jujur, sumber, dan catatan.

Ringkasan eksekutif menyampaikan masalah, temuan, dampak, dan keputusan yang diminta. Cantumkan keterbatasan data serta asumsi. Jika data sintetis digunakan untuk latihan, beri label dan jangan sajikan sebagai kinerja perusahaan nyata.

## Studi kasus terapan
ringkasan eksekutif; ruang lingkup; temuan; analisis; rekomendasi; keterbatasan

## Latihan
Buat laporan satu halaman dari dataset penjualan dengan tiga rekomendasi berbasis data.

## Praktikum
Simulasikan rapat manajemen yang harus mengambil keputusan dari laporan.

## Evaluasi mandiri
1. Identifikasi tujuan, audiens, dan konteks komunikasi.
2. Susun dokumen sesuai kaidah bab dan jelaskan pilihan strukturnya.
3. Periksa akurasi fakta, ejaan, privasi, dan tindakan yang diminta.

## Catatan akademik
Untuk kaidah ejaan, periksa pedoman resmi Badan Bahasa versi terbaru. Data dan skenario latihan bukan data perusahaan nyata.$lesson$, '["Pemasok mengirim barang tidak sesuai PO. Susun surat keberatan dengan bukti, permintaan koreksi, dan tenggat."]'::jsonb, '{"brief":"perihal; korespondensi; lampiran; otorisasi; arsip; bukti","title":"Surat resmi dan korespondensi bisnis","discussion_questions":["Siapa audiens dan tindakan apa yang diharapkan?","Bagian mana yang berupa fakta, asumsi, atau opini?","Bagaimana memastikan pesan jelas, etis, dan dapat ditindaklanjuti?"]}'::jsonb, '[{"type":"penulisan","prompt":"Buat surat permintaan penawaran dan surat konfirmasi pesanan."},{"type":"praktik","prompt":"Periksa surat dengan checklist fakta, nominal, penerima, otorisasi, dan lampiran."}]'::jsonb, '{"title":"Lab komunikasi bisnis","inputs":["audiens","tujuan pesan","data pendukung"],"outputs":["draf dokumen","hasil penyuntingan","tindakan tindak lanjut"],"description":"Periksa surat dengan checklist fakta, nominal, penerima, otorisasi, dan lampiran."}'::jsonb),
(8, $lesson$# Komunikasi Lisan dan Briefing Tim

## Materi pembelajaran
Komunikasi lisan digunakan untuk briefing shift, pengarahan keselamatan, koordinasi, coaching, dan eskalasi. Briefing efektif singkat, memiliki tujuan, urutan, dan kesempatan konfirmasi. Format yang dapat digunakan: kondisi saat ini, target shift, pembagian peran, risiko, standar layanan, perubahan penting, dan pertanyaan tim.

Gunakan bahasa konkret dan hindari instruksi multi-tafsir. Untuk tugas berisiko, gunakan read-back: penerima mengulang instruksi utama agar kesalahan pemahaman terdeteksi. Komunikasi dua arah memungkinkan staf menyampaikan hambatan, kondisi pelanggan, atau masalah stok. Dengarkan aktif, rangkum, lalu tetapkan tindakan dan pemilik.

Presentasi lisan memerlukan pembuka yang menjelaskan tujuan, isi yang terstruktur, dan penutup yang merangkum keputusan. Intonasi, tempo, kontak mata, dan bahasa tubuh membantu, tetapi tidak menggantikan akurasi. Catat keputusan penting secara tertulis setelah briefing.

## Studi kasus
Briefing pagi hanya menyebut target omzet. Tim tidak mengetahui stok kritis, pembagian area, dan perubahan promo. Rancang ulang briefing agar operasional selaras.

## Latihan
Buat naskah briefing lima menit dengan target, pembagian tugas, risiko, dan konfirmasi pemahaman.

## Praktikum
Lakukan simulasi briefing shift. Pengamat menilai kejelasan, waktu, kesempatan bertanya, read-back, dan penetapan tanggung jawab.

## Evaluasi
Jelaskan kapan komunikasi lisan harus diikuti dokumentasi tertulis.$lesson$, '["Email persetujuan pembelian tidak menyebut nilai, alasan, atau tenggat. Susun ulang."]'::jsonb, '{"brief":"subjek email; CC; BCC; lampiran; etika digital; audit trail","title":"Email dan pesan digital profesional","discussion_questions":["Siapa audiens dan tindakan apa yang diharapkan?","Bagian mana yang berupa fakta, asumsi, atau opini?","Bagaimana memastikan pesan jelas, etis, dan dapat ditindaklanjuti?"]}'::jsonb, '[{"type":"penulisan","prompt":"Tulis email eskalasi stok kritis dan email tindak lanjut rapat."},{"type":"praktik","prompt":"Simulasikan koreksi ketika dokumen harga salah terkirim; susun langkah mitigasi."}]'::jsonb, '{"title":"Lab komunikasi bisnis","inputs":["audiens","tujuan pesan","data pendukung"],"outputs":["draf dokumen","hasil penyuntingan","tindakan tindak lanjut"],"description":"Simulasikan koreksi ketika dokumen harga salah terkirim; susun langkah mitigasi."}'::jsonb),
(9, $lesson$# Bab 9 — Presentasi Data dan Rekomendasi

## Capaian pembelajaran
Mahasiswa mampu menerapkan kaidah Bahasa Indonesia untuk komunikasi akademik dan profesional, menyusun dokumen bisnis yang efektif, dan mengevaluasi ketepatan informasi serta etika komunikasi.

## Materi pembelajaran
Penulisan berbasis data menghubungkan klaim dengan angka yang dapat ditelusuri. Pahami definisi metrik, periode, populasi, sumber, metode, dan kualitas data. Bandingkan periode yang setara, satuan yang konsisten, dan kelompok yang relevan. Persentase perubahan harus menyebut basis pembanding.

Jangan menyimpulkan sebab-akibat hanya karena dua variabel berkorelasi. Jelaskan ketidakpastian dan keterbatasan sampel. Pilih grafik sesuai pertanyaan: garis untuk tren waktu, batang untuk perbandingan kategori, histogram untuk distribusi, dan scatterplot untuk hubungan dua variabel. Hindari sumbu terpotong yang membesar-besarkan perubahan.

Narasi data menjelaskan pola, anomali, dan implikasi. Padukan penjualan dengan margin, stok, retur, trafik, dan promosi agar rekomendasi tidak sepihak.

## Studi kasus terapan
metrik; populasi; sampel; tren; korelasi; visualisasi; keterbatasan

## Latihan
Tulis narasi dari tabel omzet dan margin dengan periode serta batas interpretasi.

## Praktikum
Pilih grafik untuk tiga pertanyaan manajerial dan jelaskan alasannya.

## Evaluasi mandiri
1. Identifikasi tujuan, audiens, dan konteks komunikasi.
2. Susun dokumen sesuai kaidah bab dan jelaskan pilihan strukturnya.
3. Periksa akurasi fakta, ejaan, privasi, dan tindakan yang diminta.

## Catatan akademik
Untuk kaidah ejaan, periksa pedoman resmi Badan Bahasa versi terbaru. Data dan skenario latihan bukan data perusahaan nyata.$lesson$, '["Laporan menyebut omzet naik tanpa periode pembanding dan jumlah transaksi. Identifikasi kekurangan."]'::jsonb, '{"brief":"ringkasan eksekutif; ruang lingkup; temuan; analisis; rekomendasi; keterbatasan","title":"Laporan operasional dan bisnis","discussion_questions":["Siapa audiens dan tindakan apa yang diharapkan?","Bagian mana yang berupa fakta, asumsi, atau opini?","Bagaimana memastikan pesan jelas, etis, dan dapat ditindaklanjuti?"]}'::jsonb, '[{"type":"penulisan","prompt":"Buat laporan satu halaman dari dataset penjualan dengan tiga rekomendasi berbasis data."},{"type":"praktik","prompt":"Simulasikan rapat manajemen yang harus mengambil keputusan dari laporan."}]'::jsonb, '{"title":"Lab komunikasi bisnis","inputs":["audiens","tujuan pesan","data pendukung"],"outputs":["draf dokumen","hasil penyuntingan","tindakan tindak lanjut"],"description":"Simulasikan rapat manajemen yang harus mengambil keputusan dari laporan."}'::jsonb),
(10, $lesson$# Bab 10 — Negosiasi dengan Pelanggan dan Pemasok

## Capaian pembelajaran
Mahasiswa mampu menerapkan kaidah Bahasa Indonesia untuk komunikasi akademik dan profesional, menyusun dokumen bisnis yang efektif, dan mengevaluasi ketepatan informasi serta etika komunikasi.

## Materi pembelajaran
Komunikasi persuasif mengajak audiens mempertimbangkan gagasan melalui alasan, bukti, kredibilitas, dan pemahaman kebutuhan. Persuasi etis tidak memanipulasi atau menyembunyikan informasi penting. Negosiasi memerlukan tujuan, batas minimum, alternatif jika tidak tercapai kesepakatan (BATNA), kepentingan pihak lain, dan isu yang dapat dipertukarkan.

Fokus pada kepentingan, bukan posisi. Dengarkan aktif, ajukan pertanyaan terbuka, dan rangkum kesepahaman. Dalam negosiasi pemasok, pertimbangkan harga total, kualitas, lead time, retur, layanan, pembayaran, dan risiko pasokan. Harga terendah belum tentu biaya total terendah.

Catat kesepakatan dan pastikan persetujuan pihak berwenang. Hindari konflik kepentingan dan janji di luar kewenangan. Jika terkait kontrak material, libatkan fungsi hukum atau pejabat yang berwenang.

## Studi kasus terapan
persuasi etis; BATNA; kepentingan; posisi; konsesi; kesepakatan

## Latihan
Buat persiapan negosiasi pembelian dengan tiga alternatif pemasok.

## Praktikum
Role-play negosiasi dan nilai hasil total, bukan harga saja.

## Evaluasi mandiri
1. Identifikasi tujuan, audiens, dan konteks komunikasi.
2. Susun dokumen sesuai kaidah bab dan jelaskan pilihan strukturnya.
3. Periksa akurasi fakta, ejaan, privasi, dan tindakan yang diminta.

## Catatan akademik
Untuk kaidah ejaan, periksa pedoman resmi Badan Bahasa versi terbaru. Data dan skenario latihan bukan data perusahaan nyata.$lesson$, '["Tulis SOP penerimaan barang dengan langkah, pemilik, bukti, dan eskalasi."]'::jsonb, '{"brief":"SOP penerimaan barang menyebut “cek kualitas” tanpa kriteria. Buat langkah yang dapat diamati.","title":"Penulisan SOP dan instruksi kerja","discussion_questions":["Siapa audiens dan tindakan apa yang diharapkan?","Bagian mana yang berupa fakta, asumsi, atau opini?","Bagaimana memastikan pesan jelas, etis, dan dapat ditindaklanjuti?"]}'::jsonb, '[{"type":"penulisan","prompt":"Minta rekan menjalankan SOP tanpa penjelasan lisan, lalu revisi bagian yang ambigu."},{"type":"praktik"}]'::jsonb, '{"title":"Lab komunikasi bisnis","inputs":["audiens","tujuan pesan","data pendukung"],"outputs":["draf dokumen","hasil penyuntingan","tindakan tindak lanjut"]}'::jsonb),
(11, $lesson$# Bab 11 — Layanan Pelanggan dan Penanganan Keluhan

## Capaian pembelajaran
Mahasiswa mampu menerapkan kaidah Bahasa Indonesia untuk komunikasi akademik dan profesional, menyusun dokumen bisnis yang efektif, dan mengevaluasi ketepatan informasi serta etika komunikasi.

## Materi pembelajaran
Keluhan pelanggan menunjukkan kesenjangan antara harapan dan pengalaman. Respons tertulis perlu mengakui masalah, menunjukkan empati, mengklarifikasi fakta, menjelaskan penyelesaian, dan menyebut waktu tindak lanjut. Jangan menyalahkan pelanggan atau menjanjikan kompensasi di luar kewenangan.

Gunakan bahasa sederhana dan spesifik. Minta hanya informasi yang diperlukan untuk verifikasi. Lindungi nomor telepon, alamat, bukti pembayaran, dan data pribadi lain. Service recovery harus konsisten dengan kebijakan retur, garansi, dan perlindungan konsumen.

Keluhan yang terkait keselamatan, hukum, atau reputasi perlu dieskalasikan. Catat kategori masalah, akar penyebab, penyelesaian, dan apakah masalah berulang. Respons yang baik mencakup tindakan korektif, bukan hanya permintaan maaf.

## Studi kasus terapan
empati; service recovery; eskalasi; privasi; resolusi; akar masalah

## Latihan
Buat template respons untuk keterlambatan, barang rusak, dan kesalahan harga.

## Praktikum
Simulasikan percakapan pelanggan marah; nilai empati, akurasi, dan kewenangan.

## Evaluasi mandiri
1. Identifikasi tujuan, audiens, dan konteks komunikasi.
2. Susun dokumen sesuai kaidah bab dan jelaskan pilihan strukturnya.
3. Periksa akurasi fakta, ejaan, privasi, dan tindakan yang diminta.

## Catatan akademik
Untuk kaidah ejaan, periksa pedoman resmi Badan Bahasa versi terbaru. Data dan skenario latihan bukan data perusahaan nyata.$lesson$, '["Presentasi ide promosi berisi banyak teks tetapi tidak ada bukti. Susun menjadi lima slide keputusan."]'::jsonb, '{"brief":"pesan utama; struktur presentasi; visualisasi; audiens; tanya jawab","title":"Presentasi dan berbicara di depan umum","discussion_questions":["Siapa audiens dan tindakan apa yang diharapkan?","Bagian mana yang berupa fakta, asumsi, atau opini?","Bagaimana memastikan pesan jelas, etis, dan dapat ditindaklanjuti?"]}'::jsonb, '[{"type":"penulisan","prompt":"Buat kerangka presentasi pengurangan antrean toko."},{"type":"praktik","prompt":"Lakukan presentasi tiga menit dan sesi tanya jawab dengan rubrik."}]'::jsonb, '{"title":"Lab komunikasi bisnis","inputs":["audiens","tujuan pesan","data pendukung"],"outputs":["draf dokumen","hasil penyuntingan","tindakan tindak lanjut"],"description":"Lakukan presentasi tiga menit dan sesi tanya jawab dengan rubrik."}'::jsonb),
(12, $lesson$# Bab 12 — Komunikasi Digital dan Kolaborasi

## Capaian pembelajaran
Mahasiswa mampu menerapkan kaidah Bahasa Indonesia untuk komunikasi akademik dan profesional, menyusun dokumen bisnis yang efektif, dan mengevaluasi ketepatan informasi serta etika komunikasi.

## Materi pembelajaran
Email profesional memerlukan subjek spesifik, sapaan, konteks, isi terstruktur, tindakan yang diminta, tenggat, dan penutup. Satu email sebaiknya memiliki tujuan utama. CC hanya untuk pihak yang perlu mengetahui; BCC digunakan sesuai kebutuhan privasi dan kebijakan.

Sebutkan lampiran di dalam pesan, gunakan nama file yang jelas, dan periksa alamat penerima serta rantai email. Jangan mengirim data sensitif melalui kanal yang tidak aman. Pesan instan cocok untuk koordinasi cepat, tetapi keputusan penting, persetujuan pembelian, dan perubahan harga perlu dicatat dalam sistem resmi.

Etika digital meliputi bahasa sopan, respons wajar, tidak mengirim spam, dan menghormati waktu kerja. Catat pemilik tugas dan tenggat agar pesan tidak berhenti sebagai percakapan tanpa tindak lanjut.

## Studi kasus terapan
subjek email; CC; BCC; lampiran; etika digital; audit trail

## Latihan
Tulis email eskalasi stok kritis dan email tindak lanjut rapat.

## Praktikum
Simulasikan koreksi ketika dokumen harga salah terkirim; susun langkah mitigasi.

## Evaluasi mandiri
1. Identifikasi tujuan, audiens, dan konteks komunikasi.
2. Susun dokumen sesuai kaidah bab dan jelaskan pilihan strukturnya.
3. Periksa akurasi fakta, ejaan, privasi, dan tindakan yang diminta.

## Catatan akademik
Untuk kaidah ejaan, periksa pedoman resmi Badan Bahasa versi terbaru. Data dan skenario latihan bukan data perusahaan nyata.$lesson$, '["Rapat pembelian berakhir tanpa kejelasan siapa menghubungi pemasok. Susun notulen yang lengkap."]'::jsonb, '{"brief":"notulen; agenda; keputusan; action items; pemilik; tenggat; arsip","title":"Notulen dan dokumentasi keputusan","discussion_questions":["Siapa audiens dan tindakan apa yang diharapkan?","Bagian mana yang berupa fakta, asumsi, atau opini?","Bagaimana memastikan pesan jelas, etis, dan dapat ditindaklanjuti?"]}'::jsonb, '[{"type":"penulisan","prompt":"Buat template notulen evaluasi toko dan rapat pemasok."},{"type":"praktik","prompt":"Ubah catatan rapat acak menjadi notulen dengan keputusan dan tindak lanjut."}]'::jsonb, '{"title":"Lab komunikasi bisnis","inputs":["audiens","tujuan pesan","data pendukung"],"outputs":["draf dokumen","hasil penyuntingan","tindakan tindak lanjut"],"description":"Ubah catatan rapat acak menjadi notulen dengan keputusan dan tindak lanjut."}'::jsonb),
(13, $lesson$# Bahasa Inggris untuk Produk dan Transaksi

## Materi pembelajaran
Bahasa Inggris ritel digunakan untuk membaca label, menjelaskan spesifikasi produk, melayani wisatawan, memproses transaksi, dan berkomunikasi dengan pemasok internasional. Kosakata dasar mencakup product name, size, quantity, unit price, discount, receipt, refund, exchange, warranty, stock availability, delivery, dan payment method.

Deskripsi produk yang baik menyampaikan fitur, manfaat, ukuran, bahan, cara penggunaan, peringatan, dan batasan. Bedakan price (harga), cost (biaya), discount (potongan), refund (pengembalian dana), dan exchange (penukaran barang). Dalam transaksi, konfirmasi jumlah, harga satuan, total, metode pembayaran, dan bukti pembayaran.

Gunakan ungkapan layanan yang sopan: “How may I help you?”, “Let me check the stock”, “Would you like a receipt?”, dan “I can explain our return policy”. Jangan menjanjikan stok atau pengiriman sebelum memeriksa sistem. Jika tidak memahami pertanyaan, minta pengulangan dan konfirmasi kembali.

## Studi kasus
Pelanggan asing menanyakan ukuran, bahan, ketersediaan, diskon, dan kebijakan penukaran. Buat dialog yang akurat dan tidak menjanjikan hal di luar kebijakan.

## Latihan
Susun glosarium 30 istilah produk dan transaksi beserta contoh kalimat dan padanan Indonesianya.

## Praktikum
Role-play transaksi dari penyambutan, penjelasan produk, pembayaran, hingga penutupan layanan.

## Evaluasi
Terjemahkan dialog transaksi tanpa mengubah nominal, syarat, atau makna kebijakan.$lesson$, '["Pemasok tidak menurunkan harga tetapi menawarkan lead time dan retur lebih baik. Rancang paket negosiasi."]'::jsonb, '{"brief":"persuasi etis; BATNA; kepentingan; posisi; konsesi; kesepakatan","title":"Negosiasi dan komunikasi persuasif","discussion_questions":["Siapa audiens dan tindakan apa yang diharapkan?","Bagian mana yang berupa fakta, asumsi, atau opini?","Bagaimana memastikan pesan jelas, etis, dan dapat ditindaklanjuti?"]}'::jsonb, '[{"type":"penulisan","prompt":"Buat persiapan negosiasi pembelian dengan tiga alternatif pemasok."},{"type":"praktik","prompt":"Role-play negosiasi dan nilai hasil total, bukan harga saja."}]'::jsonb, '{"title":"Lab komunikasi bisnis","inputs":["audiens","tujuan pesan","data pendukung"],"outputs":["draf dokumen","hasil penyuntingan","tindakan tindak lanjut"],"description":"Role-play negosiasi dan nilai hasil total, bukan harga saja."}'::jsonb),
(14, $lesson$# Komunikasi Lintas Budaya

## Materi pembelajaran
Komunikasi lintas budaya terjadi ketika pihak yang berinteraksi memiliki kebiasaan bahasa, norma kesopanan, nilai, atau ekspektasi berbeda. Perbedaan dapat terlihat pada sapaan, kontak mata, jarak personal, kecepatan bicara, cara menyampaikan penolakan, pemahaman waktu, dan gaya negosiasi. Hindari menganggap semua anggota suatu kelompok memiliki perilaku sama; budaya tidak menentukan individu secara mutlak.

Gunakan sikap ingin tahu, mendengarkan aktif, bahasa sederhana, dan pertanyaan klarifikasi. Hindari idiom, humor berisiko, stereotip, dan istilah lokal yang tidak dipahami. Dalam layanan ritel, sediakan pilihan komunikasi yang aksesibel dan hormati kebutuhan pelanggan tanpa diskriminasi.

Ketika terjadi salah paham, hentikan asumsi, ulangi inti pesan dengan kata lain, minta konfirmasi, dan dokumentasikan kesepakatan. Komunikasi inklusif juga mempertimbangkan disabilitas, usia, literasi digital, dan kebutuhan bahasa. Data pelanggan tidak boleh digunakan untuk memberi perlakuan tidak adil.

## Studi kasus
Pelanggan dari latar bahasa berbeda salah memahami syarat promo. Rancang respons yang ramah, tidak menyalahkan, dan memastikan pemahaman.

## Latihan
Identifikasi lima situasi rawan salah paham lintas budaya di toko dan susun ungkapan klarifikasi.

## Praktikum
Simulasikan layanan kepada pelanggan dengan kebutuhan komunikasi berbeda. Nilai empati, kejelasan, dan aksesibilitas.

## Evaluasi
Jelaskan cara menghindari stereotip ketika menyesuaikan komunikasi.$lesson$, '["Pelanggan menerima produk rusak dan mengirim foto. Tulis balasan empatik yang meminta data minimum."]'::jsonb, '{"brief":"empati; service recovery; eskalasi; privasi; resolusi; akar masalah","title":"Layanan pelanggan dan keluhan tertulis","discussion_questions":["Siapa audiens dan tindakan apa yang diharapkan?","Bagian mana yang berupa fakta, asumsi, atau opini?","Bagaimana memastikan pesan jelas, etis, dan dapat ditindaklanjuti?"]}'::jsonb, '[{"type":"penulisan","prompt":"Buat template respons untuk keterlambatan, barang rusak, dan kesalahan harga."},{"type":"praktik","prompt":"Simulasikan percakapan pelanggan marah; nilai empati, akurasi, dan kewenangan."}]'::jsonb, '{"title":"Lab komunikasi bisnis","inputs":["audiens","tujuan pesan","data pendukung"],"outputs":["draf dokumen","hasil penyuntingan","tindakan tindak lanjut"],"description":"Simulasikan percakapan pelanggan marah; nilai empati, akurasi, dan kewenangan."}'::jsonb),
(15, $lesson$# Bab 15 — Etika, Privasi, dan Kejelasan Informasi

## Capaian pembelajaran
Mahasiswa mampu menerapkan kaidah Bahasa Indonesia untuk komunikasi akademik dan profesional, menyusun dokumen bisnis yang efektif, dan mengevaluasi ketepatan informasi serta etika komunikasi.

## Materi pembelajaran
Tulisan akademik membedakan gagasan sendiri, gagasan sumber, data, dan kutipan. Sitasi memberi kredit dan memungkinkan pembaca menelusuri sumber. Gunakan gaya yang ditetapkan institusi secara konsisten. Parafrasa harus menyusun ulang gagasan dengan pemahaman sendiri, bukan sekadar mengganti beberapa kata; tetap cantumkan sitasi.

Kutipan langsung harus akurat dan digunakan seperlunya. Daftar pustaka hanya memuat sumber yang benar-benar dirujuk. Catat penulis, tahun, judul, jurnal/penerbit, volume, halaman, DOI, atau URL. Prioritaskan sumber primer dan resmi; periksa kredibilitas, tanggal, metode, dan relevansi.

Integritas akademik melarang plagiarisme, fabrikasi data, dan falsifikasi. Jangan mengaku telah membaca sumber yang hanya terlihat dari judul atau ringkasan. Tandai ketidakpastian dan keterbatasan sumber.

## Studi kasus terapan
sitasi; parafrasa; kutipan; plagiarisme; fabrikasi; sumber primer; DOI

## Latihan
Buat daftar pustaka dari lima sumber yang benar-benar dibaca dan cocokkan sitasi dalam teks.

## Praktikum
Audit satu halaman tulisan untuk klaim tanpa sumber dan data tanpa asal.

## Evaluasi mandiri
1. Identifikasi tujuan, audiens, dan konteks komunikasi.
2. Susun dokumen sesuai kaidah bab dan jelaskan pilihan strukturnya.
3. Periksa akurasi fakta, ejaan, privasi, dan tindakan yang diminta.

## Catatan akademik
Untuk kaidah ejaan, periksa pedoman resmi Badan Bahasa versi terbaru. Data dan skenario latihan bukan data perusahaan nyata.

## Proyek portofolio akhir
Gabungkan surat pemasok, email internal, SOP, laporan operasional, notulen, respons keluhan, dan presentasi rekomendasi dalam satu skenario ritel. Tetapkan audiens, tujuan, data, pemilik keputusan, dan risiko privasi. Jika memakai data sintetis, beri label. Pastikan seluruh angka dan fakta konsisten antar dokumen. Lakukan drafting, peer review, revisi, dan penyuntingan akhir.

Rubrik penilaian mencakup ketepatan isi, struktur, bahasa, kesesuaian audiens, bukti, etika, dan kerapian. Simpan versi dan catatan revisi.

**Tugas akhir:** toko mengalami stok terlambat, keluhan pelanggan, dan perubahan jadwal staf. Susun enam dokumen komunikasi yang saling konsisten, lalu presentasikan alasan pemilihan format dan tindak lanjutnya.$lesson$, '["Penjualan naik 20% setelah promosi, tetapi periode pembanding adalah minggu libur. Tulis interpretasi hati-hati."]'::jsonb, '{"brief":"metrik; populasi; sampel; tren; korelasi; visualisasi; keterbatasan","title":"Penulisan berbasis data dan visualisasi","discussion_questions":["Siapa audiens dan tindakan apa yang diharapkan?","Bagian mana yang berupa fakta, asumsi, atau opini?","Bagaimana memastikan pesan jelas, etis, dan dapat ditindaklanjuti?"]}'::jsonb, '[{"type":"penulisan","prompt":"Tulis narasi dari tabel omzet dan margin dengan periode serta batas interpretasi."},{"type":"praktik","prompt":"Pilih grafik untuk tiga pertanyaan manajerial dan jelaskan alasannya."}]'::jsonb, '{"title":"Lab komunikasi bisnis","inputs":["audiens","tujuan pesan","data pendukung"],"outputs":["draf dokumen","hasil penyuntingan","tindakan tindak lanjut"],"description":"Pilih grafik untuk tiga pertanyaan manajerial dan jelaskan alasannya."}'::jsonb),
(16, $lesson$# Portofolio Komunikasi Profesional

## Materi pembelajaran
Portofolio akhir membuktikan kemampuan memilih bentuk komunikasi yang tepat untuk masalah ritel. Paket dokumen dapat berisi analisis audiens, surat pemasok, email internal, SOP, laporan kinerja, notulen briefing, respons keluhan, deskripsi produk bilingual, dan presentasi rekomendasi. Semua dokumen harus berasal dari satu skenario yang konsisten.

Mulai dengan problem statement, tujuan komunikasi, daftar audiens, sumber data, batas kewenangan, dan risiko privasi. Bedakan data aktual, data simulasi, dan asumsi. Jangan mengarang hasil wawancara atau menyatakan data sintetis sebagai data lapangan. Pastikan nominal, tanggal, nama produk, dan keputusan konsisten di seluruh dokumen.

Lakukan drafting, peer review, revisi, penyuntingan ejaan, pemeriksaan fakta, dan pengecekan aksesibilitas. Rubrik penilaian meliputi ketepatan isi, struktur, bahasa, kesesuaian audiens, bukti, etika, dan kemampuan menindaklanjuti. Simpan versi dan catatan revisi.

## Studi kasus
Toko mengalami keterlambatan pasokan, komplain pelanggan, dan perubahan jadwal staf. Susun paket komunikasi yang menghubungkan pemasok, pelanggan, dan tim internal.

## Latihan
Buat enam dokumen yang saling konsisten dan jelaskan fungsi setiap dokumen.

## Praktikum
Presentasikan portofolio kepada panel, jawab pertanyaan tentang bukti, pilihan bahasa, risiko, dan tindak lanjut.

## Evaluasi akhir
Serahkan portofolio final, refleksi revisi, dan daftar sumber yang benar-benar digunakan.$lesson$, '["Teks menyalin definisi tanpa sitasi lalu mengganti beberapa kata. Perbaiki dengan parafrasa dan sitasi."]'::jsonb, '{"brief":"sitasi; parafrasa; kutipan; plagiarisme; fabrikasi; sumber primer; DOI","title":"Sitasi, parafrasa, dan integritas akademik","discussion_questions":["Siapa audiens dan tindakan apa yang diharapkan?","Bagian mana yang berupa fakta, asumsi, atau opini?","Bagaimana memastikan pesan jelas, etis, dan dapat ditindaklanjuti?"]}'::jsonb, '[{"type":"penulisan","prompt":"Buat daftar pustaka dari lima sumber yang benar-benar dibaca dan cocokkan sitasi dalam teks."},{"type":"praktik","prompt":"Audit satu halaman tulisan untuk klaim tanpa sumber dan data tanpa asal."}]'::jsonb, '{"title":"Lab komunikasi bisnis","inputs":["audiens","tujuan pesan","data pendukung"],"outputs":["draf dokumen","hasil penyuntingan","tindakan tindak lanjut"],"description":"Audit satu halaman tulisan untuk klaim tanpa sumber dan data tanpa asal."}'::jsonb)
) as v(chapter_number,content,key_terms,case_study,exercises,simulation) where c.document_id='52124a23-0b8f-488d-a7b8-8af3fecaf216'::uuid and c.chapter_number=v.chapter_number;

update public.retail_course_chapters c set content=v.content,key_terms=v.key_terms,case_study=v.case_study,exercises=v.exercises,simulation=v.simulation,publication_status='review',updated_at=now() from (values
(1, $lesson$# English for retail communication

## Learning outcomes
Students can use practical English for retail interactions, prepare clear business documents, and communicate accurately and ethically.

## Lesson
Retail English supports greetings, product explanations, stock checks, transactions, and service recovery. A service interaction moves through greeting, need discovery, clarification, recommendation, confirmation, payment, and closing. Use polite forms such as “How may I help you?” and “Let me check that for you.” Never promise availability or delivery before checking the approved system. If a phrase is unclear, paraphrase and confirm understanding.

## Retail case
A tourist requests an unavailable product. Write a helpful response with alternatives and no false promise.

## Practice
Prepare and role-play a two-minute customer assistance dialogue.

## Self-check
1. Identify the communication purpose and audience.
2. Verify product details, prices, quantities, dates, and conditions.
3. Review tone, clarity, privacy, and the requested action.

## Learning note
Examples are learning scenarios. Verify actual specifications, prices, and policies in approved business systems.$lesson$, '["retail vocabulary","polite expressions","audience","accuracy","customer service"]'::jsonb, '{"brief":"A tourist requests an unavailable product. Write a helpful response with alternatives and no false promise.","title":"English for retail communication","discussion_questions":["What does the customer or business partner need to know?","Which details must be verified?","How can the message be clearer and more respectful?"]}'::jsonb, '[{"type":"language practice","prompt":"Prepare and role-play a two-minute customer assistance dialogue."}]'::jsonb, '{"title":"Retail English practice lab","inputs":["role","product details","customer request"],"outputs":["spoken or written response","accuracy check","service outcome"],"description":"Prepare and role-play a two-minute customer assistance dialogue."}'::jsonb),
(2, $lesson$# Customer needs and audience language

## Learning outcomes
Students can use practical English for retail interactions, prepare clear business documents, and communicate accurately and ethically.

## Lesson
Identify the customer's need before recommending. Use open questions about intended use, size, budget, and preferences. Match vocabulary and sentence length to the customer's proficiency. Use active listening: paraphrase the request, acknowledge concerns, and confirm. Customers, suppliers, and managers need different registers and levels of detail. Avoid assumptions based on appearance or background.

## Retail case
A customer says a product does not meet their needs. Write clarifying questions and a suitable response.

## Practice
Simulate a service interview where the customer initially gives incomplete information.

## Self-check
1. Identify the communication purpose and audience.
2. Verify product details, prices, quantities, dates, and conditions.
3. Review tone, clarity, privacy, and the requested action.

## Learning note
Examples are learning scenarios. Verify actual specifications, prices, and policies in approved business systems.$lesson$, '["retail vocabulary","polite expressions","audience","accuracy","customer service"]'::jsonb, '{"brief":"A customer says a product does not meet their needs. Write clarifying questions and a suitable response.","title":"Customer needs and audience language","discussion_questions":["What does the customer or business partner need to know?","Which details must be verified?","How can the message be clearer and more respectful?"]}'::jsonb, '[{"type":"language practice","prompt":"Simulate a service interview where the customer initially gives incomplete information."}]'::jsonb, '{"title":"Retail English practice lab","inputs":["role","product details","customer request"],"outputs":["spoken or written response","accuracy check","service outcome"],"description":"Simulate a service interview where the customer initially gives incomplete information."}'::jsonb),
(3, $lesson$# Product descriptions and persuasive language

## Learning outcomes
Students can use practical English for retail interactions, prepare clear business documents, and communicate accurately and ethically.

## Lesson
Describe verified features, benefits, specifications, and limitations. Distinguish a feature from its benefit and avoid unsupported superlatives. Ethical persuasion connects a verified attribute to a stated customer need. Use the sequence need, feature, benefit, evidence, confirmation. Category vocabulary may include material, capacity, expiry date, warranty, compatibility, and care instructions. Never invent specifications.

## Retail case
Rewrite an exaggerated product description into an accurate customer-friendly description.

## Practice
Create bilingual descriptions for three products using verified specifications.

## Self-check
1. Identify the communication purpose and audience.
2. Verify product details, prices, quantities, dates, and conditions.
3. Review tone, clarity, privacy, and the requested action.

## Learning note
Examples are learning scenarios. Verify actual specifications, prices, and policies in approved business systems.$lesson$, '["retail vocabulary","polite expressions","audience","accuracy","customer service"]'::jsonb, '{"brief":"Rewrite an exaggerated product description into an accurate customer-friendly description.","title":"Product descriptions and persuasive language","discussion_questions":["What does the customer or business partner need to know?","Which details must be verified?","How can the message be clearer and more respectful?"]}'::jsonb, '[{"type":"language practice","prompt":"Create bilingual descriptions for three products using verified specifications."}]'::jsonb, '{"title":"Retail English practice lab","inputs":["role","product details","customer request"],"outputs":["spoken or written response","accuracy check","service outcome"],"description":"Create bilingual descriptions for three products using verified specifications."}'::jsonb),
(4, $lesson$# Grammar, pronunciation, and retail vocabulary

## Learning outcomes
Students can use practical English for retail interactions, prepare clear business documents, and communicate accurately and ethically.

## Lesson
Practice present simple for facts, present continuous for current activity, modal verbs for polite requests, question forms, articles, and prepositions. Pronunciation practice should prioritize intelligibility of numbers, prices, dates, quantities, and product names. Learn collocations such as “out of stock”, “in stock”, “on sale”, “refund”, and “exchange”. Maintain a glossary with example sentences and pronunciation notes.

## Retail case
Correct a dialogue where tense and unclear numbers cause confusion about stock and price.

## Practice
Read product codes, prices, quantities, and dates aloud, then confirm them in a dialogue.

## Self-check
1. Identify the communication purpose and audience.
2. Verify product details, prices, quantities, dates, and conditions.
3. Review tone, clarity, privacy, and the requested action.

## Learning note
Examples are learning scenarios. Verify actual specifications, prices, and policies in approved business systems.$lesson$, '["retail vocabulary","polite expressions","audience","accuracy","customer service"]'::jsonb, '{"brief":"Correct a dialogue where tense and unclear numbers cause confusion about stock and price.","title":"Grammar, pronunciation, and retail vocabulary","discussion_questions":["What does the customer or business partner need to know?","Which details must be verified?","How can the message be clearer and more respectful?"]}'::jsonb, '[{"type":"language practice","prompt":"Read product codes, prices, quantities, and dates aloud, then confirm them in a dialogue."}]'::jsonb, '{"title":"Retail English practice lab","inputs":["role","product details","customer request"],"outputs":["spoken or written response","accuracy check","service outcome"],"description":"Read product codes, prices, quantities, and dates aloud, then confirm them in a dialogue."}'::jsonb),
(5, $lesson$# Retail documents and product information

## Learning outcomes
Students can use practical English for retail interactions, prepare clear business documents, and communicate accurately and ethically.

## Lesson
Retail documents include labels, shelf signs, price lists, receipts, return policies, delivery notes, and catalogues. Read headings, units, dates, warnings, and conditions carefully. A bilingual sign must preserve the same price, eligibility, duration, exclusions, and safety information in both languages. Verify details against approved product data; do not guess when information is missing.

## Retail case
An English shelf sign omits an exclusion that appears in Indonesian. Identify the risk and correct it.

## Practice
Audit a bilingual product catalogue for inconsistent translations and missing specifications.

## Self-check
1. Identify the communication purpose and audience.
2. Verify product details, prices, quantities, dates, and conditions.
3. Review tone, clarity, privacy, and the requested action.

## Learning note
Examples are learning scenarios. Verify actual specifications, prices, and policies in approved business systems.$lesson$, '["retail vocabulary","polite expressions","audience","accuracy","customer service"]'::jsonb, '{"brief":"An English shelf sign omits an exclusion that appears in Indonesian. Identify the risk and correct it.","title":"Retail documents and product information","discussion_questions":["What does the customer or business partner need to know?","Which details must be verified?","How can the message be clearer and more respectful?"]}'::jsonb, '[{"type":"language practice","prompt":"Audit a bilingual product catalogue for inconsistent translations and missing specifications."}]'::jsonb, '{"title":"Retail English practice lab","inputs":["role","product details","customer request"],"outputs":["spoken or written response","accuracy check","service outcome"],"description":"Audit a bilingual product catalogue for inconsistent translations and missing specifications."}'::jsonb),
(6, $lesson$# Business email and supplier correspondence

## Learning outcomes
Students can use practical English for retail interactions, prepare clear business documents, and communicate accurately and ethically.

## Lesson
A professional email includes a meaningful subject, greeting, context, clear request, supporting details, deadline, and closing. Supplier correspondence should state product code, quantity, specification, delivery location, and required date. Use polite forms such as “Could you confirm…”. Check recipients, currency, quantities, dates, and attachments before sending. Commercial commitments must follow approval procedures.

## Retail case
A supplier has not confirmed a delivery date. Draft a polite but firm follow-up.

## Practice
Write an RFQ email with product specifications, quantity, and delivery date.

## Self-check
1. Identify the communication purpose and audience.
2. Verify product details, prices, quantities, dates, and conditions.
3. Review tone, clarity, privacy, and the requested action.

## Learning note
Examples are learning scenarios. Verify actual specifications, prices, and policies in approved business systems.$lesson$, '["retail vocabulary","polite expressions","audience","accuracy","customer service"]'::jsonb, '{"brief":"A supplier has not confirmed a delivery date. Draft a polite but firm follow-up.","title":"Business email and supplier correspondence","discussion_questions":["What does the customer or business partner need to know?","Which details must be verified?","How can the message be clearer and more respectful?"]}'::jsonb, '[{"type":"language practice","prompt":"Write an RFQ email with product specifications, quantity, and delivery date."}]'::jsonb, '{"title":"Retail English practice lab","inputs":["role","product details","customer request"],"outputs":["spoken or written response","accuracy check","service outcome"],"description":"Write an RFQ email with product specifications, quantity, and delivery date."}'::jsonb),
(7, $lesson$# Incident reports and performance updates

## Learning outcomes
Students can use practical English for retail interactions, prepare clear business documents, and communicate accurately and ethically.

## Lesson
An incident report records what happened, when, where, impact, evidence, immediate response, and follow-up. Separate observed facts from assumptions. Performance updates state metric, period, comparison, verified explanation, and action. Use exact units and data sources. If the cause is unknown, say it is under investigation. Protect personal information and use neutral language.

## Retail case
Write an incident report about a temporary POS outage using a supplied timeline.

## Practice
Convert raw incident notes into a neutral English report.

## Self-check
1. Identify the communication purpose and audience.
2. Verify product details, prices, quantities, dates, and conditions.
3. Review tone, clarity, privacy, and the requested action.

## Learning note
Examples are learning scenarios. Verify actual specifications, prices, and policies in approved business systems.$lesson$, '["retail vocabulary","polite expressions","audience","accuracy","customer service"]'::jsonb, '{"brief":"Write an incident report about a temporary POS outage using a supplied timeline.","title":"Incident reports and performance updates","discussion_questions":["What does the customer or business partner need to know?","Which details must be verified?","How can the message be clearer and more respectful?"]}'::jsonb, '[{"type":"language practice","prompt":"Convert raw incident notes into a neutral English report."}]'::jsonb, '{"title":"Retail English practice lab","inputs":["role","product details","customer request"],"outputs":["spoken or written response","accuracy check","service outcome"],"description":"Convert raw incident notes into a neutral English report."}'::jsonb),
(8, $lesson$# Meetings, briefings, and spoken instructions

## Learning outcomes
Students can use practical English for retail interactions, prepare clear business documents, and communicate accurately and ethically.

## Lesson
A briefing states purpose, agenda, key facts, decisions required, and next steps. Use signposting phrases such as “Today we will focus on…” and “To confirm, the action owner is…”. For shift briefings, state safety reminders, targets, task owners, deadlines, and escalation paths. Ask questions and use read-back for critical instructions. Record decisions in minutes.

## Retail case
A team misunderstands an instruction about a promotion. Rewrite it as clear spoken instructions.

## Practice
Role-play a three-minute English shift briefing and record action items.

## Self-check
1. Identify the communication purpose and audience.
2. Verify product details, prices, quantities, dates, and conditions.
3. Review tone, clarity, privacy, and the requested action.

## Learning note
Examples are learning scenarios. Verify actual specifications, prices, and policies in approved business systems.$lesson$, '["retail vocabulary","polite expressions","audience","accuracy","customer service"]'::jsonb, '{"brief":"A team misunderstands an instruction about a promotion. Rewrite it as clear spoken instructions.","title":"Meetings, briefings, and spoken instructions","discussion_questions":["What does the customer or business partner need to know?","Which details must be verified?","How can the message be clearer and more respectful?"]}'::jsonb, '[{"type":"language practice","prompt":"Role-play a three-minute English shift briefing and record action items."}]'::jsonb, '{"title":"Retail English practice lab","inputs":["role","product details","customer request"],"outputs":["spoken or written response","accuracy check","service outcome"],"description":"Role-play a three-minute English shift briefing and record action items."}'::jsonb),
(9, $lesson$# Presenting data and recommendations

## Learning outcomes
Students can use practical English for retail interactions, prepare clear business documents, and communicate accurately and ethically.

## Lesson
A business presentation follows context, evidence, interpretation, recommendation, risks, and next steps. Describe charts accurately, including axes, period, units, and source. Distinguish “increased by” from “increased to”, and percent from percentage points. Do not claim causation from correlation. End with a clear decision request and prepare to explain assumptions and data limitations.

## Retail case
Revenue increased while gross margin declined. Explain the trade-off in a short presentation.

## Practice
Create a five-slide outline with one chart and one evidence-based recommendation.

## Self-check
1. Identify the communication purpose and audience.
2. Verify product details, prices, quantities, dates, and conditions.
3. Review tone, clarity, privacy, and the requested action.

## Learning note
Examples are learning scenarios. Verify actual specifications, prices, and policies in approved business systems.$lesson$, '["retail vocabulary","polite expressions","audience","accuracy","customer service"]'::jsonb, '{"brief":"Revenue increased while gross margin declined. Explain the trade-off in a short presentation.","title":"Presenting data and recommendations","discussion_questions":["What does the customer or business partner need to know?","Which details must be verified?","How can the message be clearer and more respectful?"]}'::jsonb, '[{"type":"language practice","prompt":"Create a five-slide outline with one chart and one evidence-based recommendation."}]'::jsonb, '{"title":"Retail English practice lab","inputs":["role","product details","customer request"],"outputs":["spoken or written response","accuracy check","service outcome"],"description":"Create a five-slide outline with one chart and one evidence-based recommendation."}'::jsonb),
(10, $lesson$# Negotiation with customers and suppliers

## Learning outcomes
Students can use practical English for retail interactions, prepare clear business documents, and communicate accurately and ethically.

## Lesson
Negotiation language should be polite, precise, and based on interests. Prepare objectives, limits, alternatives, and facts. Discuss total value, not only price: quality, delivery, returns, payment terms, and service. Useful phrases include “Could we discuss the delivery schedule?” and “Let me summarize what we have agreed.” Confirm figures and conditions in writing; do not commit beyond authority.

## Retail case
A supplier cannot reduce price but can improve delivery terms. Draft a balanced proposal.

## Practice
Role-play a negotiation and produce a written summary of agreed conditions.

## Self-check
1. Identify the communication purpose and audience.
2. Verify product details, prices, quantities, dates, and conditions.
3. Review tone, clarity, privacy, and the requested action.

## Learning note
Examples are learning scenarios. Verify actual specifications, prices, and policies in approved business systems.$lesson$, '["retail vocabulary","polite expressions","audience","accuracy","customer service"]'::jsonb, '{"brief":"A supplier cannot reduce price but can improve delivery terms. Draft a balanced proposal.","title":"Negotiation with customers and suppliers","discussion_questions":["What does the customer or business partner need to know?","Which details must be verified?","How can the message be clearer and more respectful?"]}'::jsonb, '[{"type":"language practice","prompt":"Role-play a negotiation and produce a written summary of agreed conditions."}]'::jsonb, '{"title":"Retail English practice lab","inputs":["role","product details","customer request"],"outputs":["spoken or written response","accuracy check","service outcome"],"description":"Role-play a negotiation and produce a written summary of agreed conditions."}'::jsonb),
(11, $lesson$# Customer service and complaint handling

## Learning outcomes
Students can use practical English for retail interactions, prepare clear business documents, and communicate accurately and ethically.

## Lesson
A complaint response acknowledges the concern, expresses empathy, checks facts, explains the next step, and gives a realistic timeline. Do not blame the customer or promise a refund before checking policy. Ask only for information needed to verify the transaction and protect personal data. Escalate safety, legal, or repeated complaints. Record category, cause, remedy, and recurrence.

## Retail case
A customer received a damaged item. Write a response explaining verification and next steps.

## Practice
Role-play a complaint conversation and evaluate empathy and policy accuracy.

## Self-check
1. Identify the communication purpose and audience.
2. Verify product details, prices, quantities, dates, and conditions.
3. Review tone, clarity, privacy, and the requested action.

## Learning note
Examples are learning scenarios. Verify actual specifications, prices, and policies in approved business systems.$lesson$, '["retail vocabulary","polite expressions","audience","accuracy","customer service"]'::jsonb, '{"brief":"A customer received a damaged item. Write a response explaining verification and next steps.","title":"Customer service and complaint handling","discussion_questions":["What does the customer or business partner need to know?","Which details must be verified?","How can the message be clearer and more respectful?"]}'::jsonb, '[{"type":"language practice","prompt":"Role-play a complaint conversation and evaluate empathy and policy accuracy."}]'::jsonb, '{"title":"Retail English practice lab","inputs":["role","product details","customer request"],"outputs":["spoken or written response","accuracy check","service outcome"],"description":"Role-play a complaint conversation and evaluate empathy and policy accuracy."}'::jsonb),
(12, $lesson$# Digital communication and collaboration

## Learning outcomes
Students can use practical English for retail interactions, prepare clear business documents, and communicate accurately and ethically.

## Lesson
Choose email, chat, shared documents, or meetings according to urgency, sensitivity, and audit needs. Messages should state context, action, owner, and deadline. Use clear file names, version history, comments, and access permissions. Distinguish drafts from approved policies. Confirm recipients can access the correct version and avoid sending confidential data through unapproved channels.

## Retail case
A team loses the latest promotion file across several chat groups. Design a single source of truth.

## Practice
Simulate a shift handover using a shared task board and written update.

## Self-check
1. Identify the communication purpose and audience.
2. Verify product details, prices, quantities, dates, and conditions.
3. Review tone, clarity, privacy, and the requested action.

## Learning note
Examples are learning scenarios. Verify actual specifications, prices, and policies in approved business systems.$lesson$, '["retail vocabulary","polite expressions","audience","accuracy","customer service"]'::jsonb, '{"brief":"A team loses the latest promotion file across several chat groups. Design a single source of truth.","title":"Digital communication and collaboration","discussion_questions":["What does the customer or business partner need to know?","Which details must be verified?","How can the message be clearer and more respectful?"]}'::jsonb, '[{"type":"language practice","prompt":"Simulate a shift handover using a shared task board and written update."}]'::jsonb, '{"title":"Retail English practice lab","inputs":["role","product details","customer request"],"outputs":["spoken or written response","accuracy check","service outcome"],"description":"Simulate a shift handover using a shared task board and written update."}'::jsonb),
(13, $lesson$# English for products, prices, and transactions

## Learning outcomes
Students can use practical English for retail interactions, prepare clear business documents, and communicate accurately and ethically.

## Lesson
Practice vocabulary for unit price, quantity, total, discount, receipt, refund, exchange, warranty, and payment method. During checkout, repeat product, quantity, unit price, discount condition, and total. Distinguish price from cost, refund from exchange, and sale from discount. Read numbers and currency clearly. Never guess a price; check the POS or approved catalogue.

## Retail case
A customer asks about price, discount eligibility, and payment options. Write a clear dialogue.

## Practice
Role-play a complete checkout and verify the final amount.

## Self-check
1. Identify the communication purpose and audience.
2. Verify product details, prices, quantities, dates, and conditions.
3. Review tone, clarity, privacy, and the requested action.

## Learning note
Examples are learning scenarios. Verify actual specifications, prices, and policies in approved business systems.$lesson$, '["retail vocabulary","polite expressions","audience","accuracy","customer service"]'::jsonb, '{"brief":"A customer asks about price, discount eligibility, and payment options. Write a clear dialogue.","title":"English for products, prices, and transactions","discussion_questions":["What does the customer or business partner need to know?","Which details must be verified?","How can the message be clearer and more respectful?"]}'::jsonb, '[{"type":"language practice","prompt":"Role-play a complete checkout and verify the final amount."}]'::jsonb, '{"title":"Retail English practice lab","inputs":["role","product details","customer request"],"outputs":["spoken or written response","accuracy check","service outcome"],"description":"Role-play a complete checkout and verify the final amount."}'::jsonb),
(14, $lesson$# Intercultural communication and inclusive service

## Learning outcomes
Students can use practical English for retail interactions, prepare clear business documents, and communicate accurately and ethically.

## Lesson
Customers differ in language proficiency, norms, accessibility needs, and expectations. Do not stereotype. Use plain language, respectful address, active listening, and clarification. Avoid idioms and humor that may confuse. Offer accessible communication where possible and confirm important conditions. If translation support is needed, use approved resources and do not improvise legal or safety explanations.

## Retail case
A customer misunderstands a promotion because of language differences. Prepare an inclusive explanation.

## Practice
Role-play a service interaction and identify assumptions that should be avoided.

## Self-check
1. Identify the communication purpose and audience.
2. Verify product details, prices, quantities, dates, and conditions.
3. Review tone, clarity, privacy, and the requested action.

## Learning note
Examples are learning scenarios. Verify actual specifications, prices, and policies in approved business systems.$lesson$, '["retail vocabulary","polite expressions","audience","accuracy","customer service"]'::jsonb, '{"brief":"A customer misunderstands a promotion because of language differences. Prepare an inclusive explanation.","title":"Intercultural communication and inclusive service","discussion_questions":["What does the customer or business partner need to know?","Which details must be verified?","How can the message be clearer and more respectful?"]}'::jsonb, '[{"type":"language practice","prompt":"Role-play a service interaction and identify assumptions that should be avoided."}]'::jsonb, '{"title":"Retail English practice lab","inputs":["role","product details","customer request"],"outputs":["spoken or written response","accuracy check","service outcome"],"description":"Role-play a service interaction and identify assumptions that should be avoided."}'::jsonb),
(15, $lesson$# Ethics, privacy, and clear information

## Learning outcomes
Students can use practical English for retail interactions, prepare clear business documents, and communicate accurately and ethically.

## Lesson
Professional English must be truthful, respectful, and privacy-aware. Do not exaggerate claims or hide promotion conditions. Share customer information only with authorized recipients and only when needed. Use neutral language in incident reports. If information is uncertain, say “I need to verify that information” rather than inventing an answer. Ask for qualified review when translation could change legal or commercial meaning.

## Retail case
A staff member shares a customer receipt in a public chat. Explain the risk and write a corrective message.

## Practice
Audit sample messages for unsupported claims and unnecessary personal data.

## Self-check
1. Identify the communication purpose and audience.
2. Verify product details, prices, quantities, dates, and conditions.
3. Review tone, clarity, privacy, and the requested action.

## Learning note
Examples are learning scenarios. Verify actual specifications, prices, and policies in approved business systems.$lesson$, '["retail vocabulary","polite expressions","audience","accuracy","customer service"]'::jsonb, '{"brief":"A staff member shares a customer receipt in a public chat. Explain the risk and write a corrective message.","title":"Ethics, privacy, and clear information","discussion_questions":["What does the customer or business partner need to know?","Which details must be verified?","How can the message be clearer and more respectful?"]}'::jsonb, '[{"type":"language practice","prompt":"Audit sample messages for unsupported claims and unnecessary personal data."}]'::jsonb, '{"title":"Retail English practice lab","inputs":["role","product details","customer request"],"outputs":["spoken or written response","accuracy check","service outcome"],"description":"Audit sample messages for unsupported claims and unnecessary personal data."}'::jsonb),
(16, $lesson$# Professional English portfolio

## Learning outcomes
Students can use practical English for retail interactions, prepare clear business documents, and communicate accurately and ethically.

## Lesson
The final portfolio combines a customer dialogue, product description, bilingual shelf sign, supplier email, incident report, meeting briefing, complaint response, and short data presentation. Use one coherent business scenario and consistent product names, dates, and amounts. State audience, purpose, source information, and assumptions. Do not present simulated data as actual results. Review grammar, tone, numbers, privacy, and consistency. Include reflection on errors corrected and next learning goals.

## Retail case
Prepare documents for a store serving local and international customers.

## Practice
Compile eight artifacts and present the portfolio in English.

## Self-check
1. Identify the communication purpose and audience.
2. Verify product details, prices, quantities, dates, and conditions.
3. Review tone, clarity, privacy, and the requested action.

## Learning note
Examples are learning scenarios. Verify actual specifications, prices, and policies in approved business systems.$lesson$, '["retail vocabulary","polite expressions","audience","accuracy","customer service"]'::jsonb, '{"brief":"Prepare documents for a store serving local and international customers.","title":"Professional English portfolio","discussion_questions":["What does the customer or business partner need to know?","Which details must be verified?","How can the message be clearer and more respectful?"]}'::jsonb, '[{"type":"language practice","prompt":"Compile eight artifacts and present the portfolio in English."}]'::jsonb, '{"title":"Retail English practice lab","inputs":["role","product details","customer request"],"outputs":["spoken or written response","accuracy check","service outcome"],"description":"Compile eight artifacts and present the portfolio in English."}'::jsonb)
) as v(chapter_number,content,key_terms,case_study,exercises,simulation) where c.document_id='1b829a04-5166-4984-88f2-3428ab88298a'::uuid and c.chapter_number=v.chapter_number;

update public.retail_learning_assessments set title='Evaluasi Kompetensi: Bahasa Indonesia',questions='[{"id":"q1","prompt":"Apa langkah pertama sebelum menulis pesan bisnis?","options":[{"id":"a","label":"Menentukan tujuan dan audiens","correct":true,"explanation":"Tujuan dan audiens menentukan isi, nada, dan tingkat detail."},{"id":"b","label":"Menambahkan istilah teknis sebanyak mungkin","correct":false,"explanation":"Istilah teknis tanpa kebutuhan dapat membingungkan."},{"id":"c","label":"Menulis sepanjang mungkin","correct":false,"explanation":"Panjang pesan tidak menjamin kejelasan."}]},{"id":"q2","prompt":"Apa ciri kalimat efektif?","options":[{"id":"a","label":"Jelas, logis, hemat, dan tidak ambigu","correct":true,"explanation":"Kalimat efektif membantu pembaca memahami tindakan."},{"id":"b","label":"Menggunakan banyak kata sifat promosi","correct":false,"explanation":"Kata sifat berlebihan dapat mengaburkan fakta."},{"id":"c","label":"Menggabungkan banyak instruksi tanpa struktur","correct":false,"explanation":"Instruksi padat dapat menimbulkan salah tafsir."}]},{"id":"q3","prompt":"Informasi apa yang penting dalam laporan insiden?","options":[{"id":"a","label":"Waktu, lokasi, fakta, bukti, dampak, dan tindak lanjut","correct":true,"explanation":"Unsur tersebut membuat laporan dapat ditelusuri."},{"id":"b","label":"Dugaan ditulis sebagai fakta","correct":false,"explanation":"Dugaan harus dipisahkan dari fakta."},{"id":"c","label":"Penilaian pribadi terhadap pelaku","correct":false,"explanation":"Laporan harus objektif."}]},{"id":"q4","prompt":"Apa fungsi notulen rapat?","options":[{"id":"a","label":"Merekam keputusan, pemilik tugas, dan tenggat","correct":true,"explanation":"Notulen mendukung tindak lanjut dan akuntabilitas."},{"id":"b","label":"Menyalin semua ucapan secara verbatim","correct":false,"explanation":"Notulen bukan transkrip penuh."},{"id":"c","label":"Menyimpan opini pribadi pencatat","correct":false,"explanation":"Notulen mencatat hasil rapat secara netral."}]},{"id":"q5","prompt":"Bagaimana parafrasa akademik yang benar?","options":[{"id":"a","label":"Menulis ulang gagasan dengan pemahaman sendiri dan tetap memberi sitasi","correct":true,"explanation":"Parafrasa tetap mengakui sumber gagasan."},{"id":"b","label":"Mengganti beberapa kata tanpa sitasi","correct":false,"explanation":"Perubahan kata tidak menghilangkan kewajiban sitasi."},{"id":"c","label":"Menyalin seluruh paragraf lalu mengganti urutan","correct":false,"explanation":"Itu bukan parafrasa yang memadai."}]}]'::jsonb,passing_score=70,updated_at=now() where document_id='52124a23-0b8f-488d-a7b8-8af3fecaf216'::uuid;

update public.retail_learning_assessments set title='Retail English Competency Check',questions='[{"id":"q1","prompt":"Which phrase is the most polite way to offer help?","options":[{"id":"a","label":"How may I help you?","correct":true,"explanation":"It is a standard polite customer-service opening."},{"id":"b","label":"What do you want?","correct":false,"explanation":"This may sound abrupt in professional service."},{"id":"c","label":"Tell me quickly.","correct":false,"explanation":"This is impolite and pressuring."}]},{"id":"q2","prompt":"What should a supplier email include?","options":[{"id":"a","label":"Product code, quantity, specifications, delivery location, and deadline","correct":true,"explanation":"These details make the request actionable."},{"id":"b","label":"Only a greeting","correct":false,"explanation":"A greeting alone gives no order details."},{"id":"c","label":"An unclear request such as send it soon","correct":false,"explanation":"Vague deadlines create misunderstanding."}]},{"id":"q3","prompt":"What is the difference between a refund and an exchange?","options":[{"id":"a","label":"A refund returns money; an exchange replaces the item","correct":true,"explanation":"The terms describe different remedies."},{"id":"b","label":"Both mean a discount","correct":false,"explanation":"A discount reduces price; it is not a remedy after purchase."},{"id":"c","label":"Both mean a delivery","correct":false,"explanation":"Delivery concerns shipment."}]},{"id":"q4","prompt":"How should a staff member respond when unsure about stock?","options":[{"id":"a","label":"I will check the system and confirm for you.","correct":true,"explanation":"This avoids guessing and sets a clear next step."},{"id":"b","label":"It is definitely available.","correct":false,"explanation":"This is an unsupported promise."},{"id":"c","label":"We never have that.","correct":false,"explanation":"This may be inaccurate and unhelpful."}]},{"id":"q5","prompt":"Which information is essential when presenting a chart?","options":[{"id":"a","label":"Period, units, axes, and data source","correct":true,"explanation":"These details allow the audience to interpret the chart."},{"id":"b","label":"Only a colorful title","correct":false,"explanation":"Design cannot replace context."},{"id":"c","label":"A conclusion without evidence","correct":false,"explanation":"Recommendations need supporting data."}]}]'::jsonb,passing_score=70,updated_at=now() where document_id='1b829a04-5166-4984-88f2-3428ab88298a'::uuid;
