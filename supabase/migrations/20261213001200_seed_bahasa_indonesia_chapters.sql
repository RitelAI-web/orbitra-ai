-- ORBITRA teaching draft: Semester 1 Bahasa Indonesia (16 chapters).
-- Content remains in review until an academic reviewer approves publication.
update public.retail_course_chapters as c set content=v.content,key_terms=v.key_terms,case_study=v.case_study,exercises=v.exercises,simulation=v.simulation,publication_status='review',updated_at=now()
from (values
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
) as v(chapter_number,content,key_terms,case_study,exercises,simulation)
where c.document_id='52124a23-0b8f-488d-a7b8-8af3fecaf216'::uuid and c.chapter_number=v.chapter_number;

insert into public.retail_course_sources (chapter_id,source_type,title,authors,publication,publication_year,url,citation,access_note)
select c.id,s.source_type,s.title,s.authors,s.publication,s.publication_year,s.url,s.citation,s.access_note
from public.retail_course_chapters c
cross join (values
('government','Ejaan Bahasa Indonesia yang Disempurnakan (EYD) Edisi V','Badan Pengembangan dan Pembinaan Bahasa','Kementerian Pendidikan, Kebudayaan, Riset, dan Teknologi',2022,'https://ejaan.kemdikbud.go.id/','Badan Pengembangan dan Pembinaan Bahasa. (2022). Ejaan Bahasa Indonesia yang Disempurnakan (EYD) Edisi V.','Rujukan resmi ejaan; periksa portal untuk pembaruan terkini.'),
('book','Essentials of Business Communication','Mary Ellen Guffey and Dana Loewy','Cengage Learning',2021,'https://www.cengage.com/','Guffey, M. E., & Loewy, D. (2021). Essentials of Business Communication. Cengage.','Buku teks komunikasi bisnis; gunakan edisi yang tersedia di perpustakaan.')
) as s(source_type,title,authors,publication,publication_year,url,citation,access_note)
where c.document_id='52124a23-0b8f-488d-a7b8-8af3fecaf216'::uuid and not exists(select 1 from public.retail_course_sources x where x.chapter_id=c.id and x.title=s.title);
