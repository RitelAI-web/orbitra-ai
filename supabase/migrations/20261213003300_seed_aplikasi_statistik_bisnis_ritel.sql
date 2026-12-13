-- ORBITRA teaching draft: Aplikasi Statistik Bisnis Ritel, Semester 4.
-- Instructor review required before publication.
update public.retail_course_chapters c set title=v.title,content=v.content,key_terms=v.key_terms,case_study=v.case_study,exercises=v.exercises,simulation=v.simulation,publication_status='review',updated_at=now() from (values
(1, 'Data ritel dan perumusan pertanyaan analitik', $lesson$# Data ritel dan perumusan pertanyaan analitik

## Capaian pembelajaran
Mahasiswa mampu mengolah, menganalisis, dan mengomunikasikan data bisnis ritel secara tepat, kritis, dapat direproduksi, dan bertanggung jawab.

## Materi inti
Analitik ritel dimulai dari keputusan yang perlu dibuat, bukan dari kumpulan grafik. Pertanyaan dapat berupa mengapa conversion turun, kategori mana yang perlu replenishment, atau apakah promosi menambah margin. Definisikan unit analisis: transaksi, SKU-hari, pelanggan-bulan, atau cabang-minggu.

Tentukan periode, populasi, metrik utama, pembanding, dan keputusan yang akan dipengaruhi. Pisahkan deskripsi, diagnosis, prediksi, dan rekomendasi. Analisis yang baik menyebut keterbatasan dan tidak mengubah korelasi menjadi sebab.

## Studi kasus
Penjualan turun setelah promosi. Tentukan apakah pertanyaan analitiknya deskriptif, diagnostik, prediktif, atau kausal.

## Praktikum
Tulis analytic brief dengan pertanyaan, unit analisis, KPI, dan keputusan.

## Evaluasi mandiri
1. Definisikan unit analisis dan populasi.
2. Jelaskan metode, asumsi, dan kualitas data.
3. Interpretasikan hasil, keterbatasan, dan tindakan.

## Catatan akademik
Contoh merupakan latihan. Kesimpulan statistik harus mengikuti desain, asumsi, dan kualitas data; jangan menyatakan hubungan kausal dari data observasional tanpa dasar yang memadai.$lesson$, '["statistik deskriptif","inferensi","regresi","forecasting","eksperimen","privasi data"]'::jsonb, '{"title":"Data ritel dan perumusan pertanyaan analitik","brief":"Penjualan turun setelah promosi. Tentukan apakah pertanyaan analitiknya deskriptif, diagnostik, prediktif, atau kausal.","discussion_questions":["Apa keputusan yang ingin didukung?","Apa asumsi dan keterbatasan analisis?","Bagaimana hasil dapat direplikasi dan digunakan?"]}'::jsonb, '[{"type":"analisis","prompt":"Penjualan turun setelah promosi. Tentukan apakah pertanyaan analitiknya deskriptif, diagnostik, prediktif, atau kausal."},{"type":"praktikum","prompt":"Tulis analytic brief dengan pertanyaan, unit analisis, KPI, dan keputusan."}]'::jsonb, '{"title":"Lab statistik bisnis ritel","description":"Tulis analytic brief dengan pertanyaan, unit analisis, KPI, dan keputusan.","inputs":["dataset anonim","definisi variabel","pertanyaan analitik"],"outputs":["hasil analisis","visualisasi","rekomendasi dan keterbatasan"]}'::jsonb),
(2, 'Variabel, skala ukur, dan definisi KPI', $lesson$# Variabel, skala ukur, dan definisi KPI

## Capaian pembelajaran
Mahasiswa mampu mengolah, menganalisis, dan mengomunikasikan data bisnis ritel secara tepat, kritis, dapat direproduksi, dan bertanggung jawab.

## Materi inti
Variabel dapat berupa numerik, kategorikal, ordinal, atau waktu. Definisi KPI perlu numerator, denominator, periode, filter, dan sumber. Conversion rate, average basket, sales per square meter, stock-out rate, dan return rate harus memiliki definisi konsisten.

Skala nominal, ordinal, interval, dan rasio memengaruhi operasi statistik yang sesuai. Dokumentasikan unit, mata uang, timezone, dan aturan missing value. KPI tanpa kamus data akan menghasilkan perbandingan cabang yang keliru.

## Studi kasus
Cabang menghitung conversion rate dengan denominator berbeda. Susun kamus KPI.

## Praktikum
Buat data dictionary untuk 10 KPI ritel.

## Evaluasi mandiri
1. Definisikan unit analisis dan populasi.
2. Jelaskan metode, asumsi, dan kualitas data.
3. Interpretasikan hasil, keterbatasan, dan tindakan.

## Catatan akademik
Contoh merupakan latihan. Kesimpulan statistik harus mengikuti desain, asumsi, dan kualitas data; jangan menyatakan hubungan kausal dari data observasional tanpa dasar yang memadai.$lesson$, '["statistik deskriptif","inferensi","regresi","forecasting","eksperimen","privasi data"]'::jsonb, '{"title":"Variabel, skala ukur, dan definisi KPI","brief":"Cabang menghitung conversion rate dengan denominator berbeda. Susun kamus KPI.","discussion_questions":["Apa keputusan yang ingin didukung?","Apa asumsi dan keterbatasan analisis?","Bagaimana hasil dapat direplikasi dan digunakan?"]}'::jsonb, '[{"type":"analisis","prompt":"Cabang menghitung conversion rate dengan denominator berbeda. Susun kamus KPI."},{"type":"praktikum","prompt":"Buat data dictionary untuk 10 KPI ritel."}]'::jsonb, '{"title":"Lab statistik bisnis ritel","description":"Buat data dictionary untuk 10 KPI ritel.","inputs":["dataset anonim","definisi variabel","pertanyaan analitik"],"outputs":["hasil analisis","visualisasi","rekomendasi dan keterbatasan"]}'::jsonb),
(3, 'Pengumpulan data POS, stok, pelanggan, dan kanal', $lesson$# Pengumpulan data POS, stok, pelanggan, dan kanal

## Capaian pembelajaran
Mahasiswa mampu mengolah, menganalisis, dan mengomunikasikan data bisnis ritel secara tepat, kritis, dapat direproduksi, dan bertanggung jawab.

## Materi inti
Data dapat berasal dari POS, inventori, CRM, marketplace, pembayaran, survei, dan observasi. Setiap sumber memiliki grain, waktu pembaruan, ID, serta potensi bias. Integrasi perlu menyamakan SKU, cabang, waktu, status transaksi, dan identitas anonim.

Jangan menggabungkan data hanya berdasarkan nama teks jika tersedia key stabil. Catat lineage, versi ekstraksi, dan izin penggunaan. Sampel harus mewakili pertanyaan yang diteliti.

## Studi kasus
Data marketplace dan POS tidak cocok karena status order berbeda. Rancang integrasi dan rekonsiliasi.

## Praktikum
Gabungkan data POS dan inventori dengan key yang tervalidasi.

## Evaluasi mandiri
1. Definisikan unit analisis dan populasi.
2. Jelaskan metode, asumsi, dan kualitas data.
3. Interpretasikan hasil, keterbatasan, dan tindakan.

## Catatan akademik
Contoh merupakan latihan. Kesimpulan statistik harus mengikuti desain, asumsi, dan kualitas data; jangan menyatakan hubungan kausal dari data observasional tanpa dasar yang memadai.$lesson$, '["statistik deskriptif","inferensi","regresi","forecasting","eksperimen","privasi data"]'::jsonb, '{"title":"Pengumpulan data POS, stok, pelanggan, dan kanal","brief":"Data marketplace dan POS tidak cocok karena status order berbeda. Rancang integrasi dan rekonsiliasi.","discussion_questions":["Apa keputusan yang ingin didukung?","Apa asumsi dan keterbatasan analisis?","Bagaimana hasil dapat direplikasi dan digunakan?"]}'::jsonb, '[{"type":"analisis","prompt":"Data marketplace dan POS tidak cocok karena status order berbeda. Rancang integrasi dan rekonsiliasi."},{"type":"praktikum","prompt":"Gabungkan data POS dan inventori dengan key yang tervalidasi."}]'::jsonb, '{"title":"Lab statistik bisnis ritel","description":"Gabungkan data POS dan inventori dengan key yang tervalidasi.","inputs":["dataset anonim","definisi variabel","pertanyaan analitik"],"outputs":["hasil analisis","visualisasi","rekomendasi dan keterbatasan"]}'::jsonb),
(4, 'Populasi, sampel, dan representativitas', $lesson$# Populasi, sampel, dan representativitas

## Capaian pembelajaran
Mahasiswa mampu mengolah, menganalisis, dan mengomunikasikan data bisnis ritel secara tepat, kritis, dapat direproduksi, dan bertanggung jawab.

## Materi inti
Populasi adalah keseluruhan unit yang menjadi sasaran kesimpulan; sampel adalah bagian yang diamati. Sampling acak, stratified, cluster, systematic, dan convenience memiliki kelebihan serta risiko. Pemilihan metode bergantung kerangka sampel, biaya, dan variasi populasi.

Bias nonresponse, coverage, survivorship, dan self-selection dapat merusak kesimpulan. Nyatakan populasi target dan batas generalisasi. Jangan menyimpulkan semua pelanggan dari pengikut media sosial yang merespons survei.

## Studi kasus
Survei hanya menjangkau pelanggan loyal. Jelaskan bias dan batas generalisasi.

## Praktikum
Susun rencana sampling untuk survei pengalaman toko.

## Evaluasi mandiri
1. Definisikan unit analisis dan populasi.
2. Jelaskan metode, asumsi, dan kualitas data.
3. Interpretasikan hasil, keterbatasan, dan tindakan.

## Catatan akademik
Contoh merupakan latihan. Kesimpulan statistik harus mengikuti desain, asumsi, dan kualitas data; jangan menyatakan hubungan kausal dari data observasional tanpa dasar yang memadai.$lesson$, '["statistik deskriptif","inferensi","regresi","forecasting","eksperimen","privasi data"]'::jsonb, '{"title":"Populasi, sampel, dan representativitas","brief":"Survei hanya menjangkau pelanggan loyal. Jelaskan bias dan batas generalisasi.","discussion_questions":["Apa keputusan yang ingin didukung?","Apa asumsi dan keterbatasan analisis?","Bagaimana hasil dapat direplikasi dan digunakan?"]}'::jsonb, '[{"type":"analisis","prompt":"Survei hanya menjangkau pelanggan loyal. Jelaskan bias dan batas generalisasi."},{"type":"praktikum","prompt":"Susun rencana sampling untuk survei pengalaman toko."}]'::jsonb, '{"title":"Lab statistik bisnis ritel","description":"Susun rencana sampling untuk survei pengalaman toko.","inputs":["dataset anonim","definisi variabel","pertanyaan analitik"],"outputs":["hasil analisis","visualisasi","rekomendasi dan keterbatasan"]}'::jsonb),
(5, 'Pembersihan data dan kualitas dataset', $lesson$# Pembersihan data dan kualitas dataset

## Capaian pembelajaran
Mahasiswa mampu mengolah, menganalisis, dan mengomunikasikan data bisnis ritel secara tepat, kritis, dapat direproduksi, dan bertanggung jawab.

## Materi inti
Pembersihan data memeriksa duplikasi, missing values, format, outlier, nilai tidak masuk akal, dan konsistensi relasi. Aturan pembersihan harus terdokumentasi dan tidak boleh menghapus nilai ekstrem hanya karena tidak sesuai harapan.

Validasi dapat mencakup range, referential integrity, uniqueness, reconciliation, dan business rules. Simpan raw data secara aman dan buat transformasi yang dapat direproduksi. Bandingkan jumlah baris dan total kontrol sebelum-sesudah.

## Studi kasus
Dataset transaksi memiliki duplikasi dan nilai negatif. Buat aturan validasi tanpa menghapus bukti.

## Praktikum
Bersihkan dataset dan buat data quality report.

## Evaluasi mandiri
1. Definisikan unit analisis dan populasi.
2. Jelaskan metode, asumsi, dan kualitas data.
3. Interpretasikan hasil, keterbatasan, dan tindakan.

## Catatan akademik
Contoh merupakan latihan. Kesimpulan statistik harus mengikuti desain, asumsi, dan kualitas data; jangan menyatakan hubungan kausal dari data observasional tanpa dasar yang memadai.$lesson$, '["statistik deskriptif","inferensi","regresi","forecasting","eksperimen","privasi data"]'::jsonb, '{"title":"Pembersihan data dan kualitas dataset","brief":"Dataset transaksi memiliki duplikasi dan nilai negatif. Buat aturan validasi tanpa menghapus bukti.","discussion_questions":["Apa keputusan yang ingin didukung?","Apa asumsi dan keterbatasan analisis?","Bagaimana hasil dapat direplikasi dan digunakan?"]}'::jsonb, '[{"type":"analisis","prompt":"Dataset transaksi memiliki duplikasi dan nilai negatif. Buat aturan validasi tanpa menghapus bukti."},{"type":"praktikum","prompt":"Bersihkan dataset dan buat data quality report."}]'::jsonb, '{"title":"Lab statistik bisnis ritel","description":"Bersihkan dataset dan buat data quality report.","inputs":["dataset anonim","definisi variabel","pertanyaan analitik"],"outputs":["hasil analisis","visualisasi","rekomendasi dan keterbatasan"]}'::jsonb),
(6, 'Tabel frekuensi dan visualisasi distribusi', $lesson$# Tabel frekuensi dan visualisasi distribusi

## Capaian pembelajaran
Mahasiswa mampu mengolah, menganalisis, dan mengomunikasikan data bisnis ritel secara tepat, kritis, dapat direproduksi, dan bertanggung jawab.

## Materi inti
Tabel frekuensi meringkas kategori atau interval nilai. Histogram menampilkan distribusi numerik; bar chart membandingkan kategori; line chart menunjukkan perubahan waktu. Pilihan visual harus sesuai tipe data dan pertanyaan.

Perhatikan bin width, urutan kategori, label, satuan, baseline, dan missing values. Grafik yang memotong sumbu atau menggunakan area tidak proporsional dapat menyesatkan. Selalu sertakan periode dan sumber.

## Studi kasus
Grafik omzet memakai skala yang menyesatkan. Perbaiki visualisasi.

## Praktikum
Buat histogram, bar chart, dan line chart dari dataset yang sama.

## Evaluasi mandiri
1. Definisikan unit analisis dan populasi.
2. Jelaskan metode, asumsi, dan kualitas data.
3. Interpretasikan hasil, keterbatasan, dan tindakan.

## Catatan akademik
Contoh merupakan latihan. Kesimpulan statistik harus mengikuti desain, asumsi, dan kualitas data; jangan menyatakan hubungan kausal dari data observasional tanpa dasar yang memadai.$lesson$, '["statistik deskriptif","inferensi","regresi","forecasting","eksperimen","privasi data"]'::jsonb, '{"title":"Tabel frekuensi dan visualisasi distribusi","brief":"Grafik omzet memakai skala yang menyesatkan. Perbaiki visualisasi.","discussion_questions":["Apa keputusan yang ingin didukung?","Apa asumsi dan keterbatasan analisis?","Bagaimana hasil dapat direplikasi dan digunakan?"]}'::jsonb, '[{"type":"analisis","prompt":"Grafik omzet memakai skala yang menyesatkan. Perbaiki visualisasi."},{"type":"praktikum","prompt":"Buat histogram, bar chart, dan line chart dari dataset yang sama."}]'::jsonb, '{"title":"Lab statistik bisnis ritel","description":"Buat histogram, bar chart, dan line chart dari dataset yang sama.","inputs":["dataset anonim","definisi variabel","pertanyaan analitik"],"outputs":["hasil analisis","visualisasi","rekomendasi dan keterbatasan"]}'::jsonb),
(7, 'Ukuran pemusatan dan variasi', $lesson$# Ukuran pemusatan dan variasi

## Capaian pembelajaran
Mahasiswa mampu mengolah, menganalisis, dan mengomunikasikan data bisnis ritel secara tepat, kritis, dapat direproduksi, dan bertanggung jawab.

## Materi inti
Mean sensitif terhadap outlier; median lebih tahan terhadap nilai ekstrem; modus menunjukkan nilai paling sering. Range, variance, standard deviation, dan interquartile range menggambarkan variasi. Dalam ritel, distribusi basket size atau penjualan SKU sering miring dan memiliki ekor panjang.

Jangan menyajikan rata-rata tanpa konteks distribusi. Bandingkan median dan persentil untuk waktu tunggu atau nilai transaksi. Pilih ukuran yang sesuai tujuan dan jelaskan satuan.

## Studi kasus
Rata-rata waktu antre naik karena beberapa kejadian ekstrem. Pilih statistik yang tepat.

## Praktikum
Hitung mean, median, persentil, dan standard deviation.

## Evaluasi mandiri
1. Definisikan unit analisis dan populasi.
2. Jelaskan metode, asumsi, dan kualitas data.
3. Interpretasikan hasil, keterbatasan, dan tindakan.

## Catatan akademik
Contoh merupakan latihan. Kesimpulan statistik harus mengikuti desain, asumsi, dan kualitas data; jangan menyatakan hubungan kausal dari data observasional tanpa dasar yang memadai.$lesson$, '["statistik deskriptif","inferensi","regresi","forecasting","eksperimen","privasi data"]'::jsonb, '{"title":"Ukuran pemusatan dan variasi","brief":"Rata-rata waktu antre naik karena beberapa kejadian ekstrem. Pilih statistik yang tepat.","discussion_questions":["Apa keputusan yang ingin didukung?","Apa asumsi dan keterbatasan analisis?","Bagaimana hasil dapat direplikasi dan digunakan?"]}'::jsonb, '[{"type":"analisis","prompt":"Rata-rata waktu antre naik karena beberapa kejadian ekstrem. Pilih statistik yang tepat."},{"type":"praktikum","prompt":"Hitung mean, median, persentil, dan standard deviation."}]'::jsonb, '{"title":"Lab statistik bisnis ritel","description":"Hitung mean, median, persentil, dan standard deviation.","inputs":["dataset anonim","definisi variabel","pertanyaan analitik"],"outputs":["hasil analisis","visualisasi","rekomendasi dan keterbatasan"]}'::jsonb),
(8, 'Probabilitas dan distribusi peluang', $lesson$# Probabilitas dan distribusi peluang

## Capaian pembelajaran
Mahasiswa mampu mengolah, menganalisis, dan mengomunikasikan data bisnis ritel secara tepat, kritis, dapat direproduksi, dan bertanggung jawab.

## Materi inti
Probabilitas mengukur peluang kejadian pada model tertentu. Aturan penjumlahan, perkalian, conditional probability, dan Bayes membantu membaca ketidakpastian. Contoh ritel dapat berupa peluang retur berdasarkan kategori atau peluang stock-out pada periode promosi.

Distribusi binomial, Poisson, normal, dan eksponensial memiliki asumsi berbeda. Jangan memilih distribusi hanya karena mudah dihitung. Periksa independensi, parameter, dan kesesuaian terhadap data.

## Studi kasus
Estimasi peluang stock-out saat promo menggunakan asumsi independensi yang salah. Evaluasi.

## Praktikum
Hitung probabilitas sederhana untuk kejadian stock-out.

## Evaluasi mandiri
1. Definisikan unit analisis dan populasi.
2. Jelaskan metode, asumsi, dan kualitas data.
3. Interpretasikan hasil, keterbatasan, dan tindakan.

## Catatan akademik
Contoh merupakan latihan. Kesimpulan statistik harus mengikuti desain, asumsi, dan kualitas data; jangan menyatakan hubungan kausal dari data observasional tanpa dasar yang memadai.$lesson$, '["statistik deskriptif","inferensi","regresi","forecasting","eksperimen","privasi data"]'::jsonb, '{"title":"Probabilitas dan distribusi peluang","brief":"Estimasi peluang stock-out saat promo menggunakan asumsi independensi yang salah. Evaluasi.","discussion_questions":["Apa keputusan yang ingin didukung?","Apa asumsi dan keterbatasan analisis?","Bagaimana hasil dapat direplikasi dan digunakan?"]}'::jsonb, '[{"type":"analisis","prompt":"Estimasi peluang stock-out saat promo menggunakan asumsi independensi yang salah. Evaluasi."},{"type":"praktikum","prompt":"Hitung probabilitas sederhana untuk kejadian stock-out."}]'::jsonb, '{"title":"Lab statistik bisnis ritel","description":"Hitung probabilitas sederhana untuk kejadian stock-out.","inputs":["dataset anonim","definisi variabel","pertanyaan analitik"],"outputs":["hasil analisis","visualisasi","rekomendasi dan keterbatasan"]}'::jsonb),
(9, 'Sampling distribution dan confidence interval', $lesson$# Sampling distribution dan confidence interval

## Capaian pembelajaran
Mahasiswa mampu mengolah, menganalisis, dan mengomunikasikan data bisnis ritel secara tepat, kritis, dapat direproduksi, dan bertanggung jawab.

## Materi inti
Sampling distribution menjelaskan variasi statistik sampel antar pengambilan sampel. Standard error mengukur ketidakpastian estimasi; confidence interval memberi rentang nilai yang kompatibel dengan metode dan asumsi. Interval bukan probabilitas sederhana bahwa parameter tetap berada di dalam rentang setelah data diamati.

Interpretasi harus menyebut metode, tingkat confidence, ukuran sampel, dan asumsi. Sampel besar tidak memperbaiki bias sistematis. Tampilkan interval bersama estimasi titik.

## Studi kasus
Sampel kecil menghasilkan confidence interval lebar. Jelaskan maknanya kepada manajer.

## Praktikum
Bangun confidence interval dan jelaskan asumsi.

## Evaluasi mandiri
1. Definisikan unit analisis dan populasi.
2. Jelaskan metode, asumsi, dan kualitas data.
3. Interpretasikan hasil, keterbatasan, dan tindakan.

## Catatan akademik
Contoh merupakan latihan. Kesimpulan statistik harus mengikuti desain, asumsi, dan kualitas data; jangan menyatakan hubungan kausal dari data observasional tanpa dasar yang memadai.$lesson$, '["statistik deskriptif","inferensi","regresi","forecasting","eksperimen","privasi data"]'::jsonb, '{"title":"Sampling distribution dan confidence interval","brief":"Sampel kecil menghasilkan confidence interval lebar. Jelaskan maknanya kepada manajer.","discussion_questions":["Apa keputusan yang ingin didukung?","Apa asumsi dan keterbatasan analisis?","Bagaimana hasil dapat direplikasi dan digunakan?"]}'::jsonb, '[{"type":"analisis","prompt":"Sampel kecil menghasilkan confidence interval lebar. Jelaskan maknanya kepada manajer."},{"type":"praktikum","prompt":"Bangun confidence interval dan jelaskan asumsi."}]'::jsonb, '{"title":"Lab statistik bisnis ritel","description":"Bangun confidence interval dan jelaskan asumsi.","inputs":["dataset anonim","definisi variabel","pertanyaan analitik"],"outputs":["hasil analisis","visualisasi","rekomendasi dan keterbatasan"]}'::jsonb),
(10, 'Uji hipotesis dan ukuran efek', $lesson$# Uji hipotesis dan ukuran efek

## Capaian pembelajaran
Mahasiswa mampu mengolah, menganalisis, dan mengomunikasikan data bisnis ritel secara tepat, kritis, dapat direproduksi, dan bertanggung jawab.

## Materi inti
Uji hipotesis mengevaluasi data terhadap hipotesis nol dengan statistik uji dan p-value. Tetapkan hipotesis, alpha, uji, dan metrik sebelum melihat hasil. P-value bukan probabilitas hipotesis nol benar dan bukan ukuran besarnya dampak.

Ukuran efek dan confidence interval membantu menilai signifikansi praktis. Perhatikan multiple testing, power, ukuran sampel, dan asumsi. Keputusan bisnis tidak boleh ditentukan oleh p-value saja.

## Studi kasus
Eksperimen menunjukkan p-value kecil tetapi dampak sangat kecil. Buat interpretasi praktis.

## Praktikum
Lakukan uji hipotesis dan laporkan effect size.

## Evaluasi mandiri
1. Definisikan unit analisis dan populasi.
2. Jelaskan metode, asumsi, dan kualitas data.
3. Interpretasikan hasil, keterbatasan, dan tindakan.

## Catatan akademik
Contoh merupakan latihan. Kesimpulan statistik harus mengikuti desain, asumsi, dan kualitas data; jangan menyatakan hubungan kausal dari data observasional tanpa dasar yang memadai.$lesson$, '["statistik deskriptif","inferensi","regresi","forecasting","eksperimen","privasi data"]'::jsonb, '{"title":"Uji hipotesis dan ukuran efek","brief":"Eksperimen menunjukkan p-value kecil tetapi dampak sangat kecil. Buat interpretasi praktis.","discussion_questions":["Apa keputusan yang ingin didukung?","Apa asumsi dan keterbatasan analisis?","Bagaimana hasil dapat direplikasi dan digunakan?"]}'::jsonb, '[{"type":"analisis","prompt":"Eksperimen menunjukkan p-value kecil tetapi dampak sangat kecil. Buat interpretasi praktis."},{"type":"praktikum","prompt":"Lakukan uji hipotesis dan laporkan effect size."}]'::jsonb, '{"title":"Lab statistik bisnis ritel","description":"Lakukan uji hipotesis dan laporkan effect size.","inputs":["dataset anonim","definisi variabel","pertanyaan analitik"],"outputs":["hasil analisis","visualisasi","rekomendasi dan keterbatasan"]}'::jsonb),
(11, 'Korelasi dan regresi untuk keputusan ritel', $lesson$# Korelasi dan regresi untuk keputusan ritel

## Capaian pembelajaran
Mahasiswa mampu mengolah, menganalisis, dan mengomunikasikan data bisnis ritel secara tepat, kritis, dapat direproduksi, dan bertanggung jawab.

## Materi inti
Korelasi mengukur asosiasi, bukan sebab-akibat. Regresi memodelkan hubungan outcome dengan satu atau lebih prediktor. Dalam ritel, regresi dapat menguji asosiasi harga, promosi, musim, dan penjualan setelah mempertimbangkan variabel lain.

Periksa linearitas, residual, multikolinearitas, outlier, dan validasi model. Variabel yang tidak diamati dapat mengganggu interpretasi. Jangan mengekstrapolasi model di luar rentang data tanpa alasan kuat.

## Studi kasus
Harga dan promosi berkorelasi dengan penjualan. Jelaskan batas klaim kausal.

## Praktikum
Bangun regresi sederhana dan periksa residual.

## Evaluasi mandiri
1. Definisikan unit analisis dan populasi.
2. Jelaskan metode, asumsi, dan kualitas data.
3. Interpretasikan hasil, keterbatasan, dan tindakan.

## Catatan akademik
Contoh merupakan latihan. Kesimpulan statistik harus mengikuti desain, asumsi, dan kualitas data; jangan menyatakan hubungan kausal dari data observasional tanpa dasar yang memadai.$lesson$, '["statistik deskriptif","inferensi","regresi","forecasting","eksperimen","privasi data"]'::jsonb, '{"title":"Korelasi dan regresi untuk keputusan ritel","brief":"Harga dan promosi berkorelasi dengan penjualan. Jelaskan batas klaim kausal.","discussion_questions":["Apa keputusan yang ingin didukung?","Apa asumsi dan keterbatasan analisis?","Bagaimana hasil dapat direplikasi dan digunakan?"]}'::jsonb, '[{"type":"analisis","prompt":"Harga dan promosi berkorelasi dengan penjualan. Jelaskan batas klaim kausal."},{"type":"praktikum","prompt":"Bangun regresi sederhana dan periksa residual."}]'::jsonb, '{"title":"Lab statistik bisnis ritel","description":"Bangun regresi sederhana dan periksa residual.","inputs":["dataset anonim","definisi variabel","pertanyaan analitik"],"outputs":["hasil analisis","visualisasi","rekomendasi dan keterbatasan"]}'::jsonb),
(12, 'Analisis tren dan forecasting sederhana', $lesson$# Analisis tren dan forecasting sederhana

## Capaian pembelajaran
Mahasiswa mampu mengolah, menganalisis, dan mengomunikasikan data bisnis ritel secara tepat, kritis, dapat direproduksi, dan bertanggung jawab.

## Materi inti
Analisis tren mengidentifikasi arah, pola musiman, level, dan perubahan. Moving average menghaluskan fluktuasi; exponential smoothing memberi bobot lebih besar pada data terbaru. Forecast harus dibandingkan dengan baseline dan diuji pada data holdout.

Gunakan MAE, RMSE, atau MAPE dengan memahami keterbatasannya, khususnya saat aktual mendekati nol. Pisahkan forecast dari target. Catat event promosi dan stock-out yang memengaruhi pola.

## Studi kasus
Forecast meleset saat hari raya dan stock-out. Perbaiki fitur dan evaluasi.

## Praktikum
Bandingkan moving average dengan exponential smoothing.

## Evaluasi mandiri
1. Definisikan unit analisis dan populasi.
2. Jelaskan metode, asumsi, dan kualitas data.
3. Interpretasikan hasil, keterbatasan, dan tindakan.

## Catatan akademik
Contoh merupakan latihan. Kesimpulan statistik harus mengikuti desain, asumsi, dan kualitas data; jangan menyatakan hubungan kausal dari data observasional tanpa dasar yang memadai.$lesson$, '["statistik deskriptif","inferensi","regresi","forecasting","eksperimen","privasi data"]'::jsonb, '{"title":"Analisis tren dan forecasting sederhana","brief":"Forecast meleset saat hari raya dan stock-out. Perbaiki fitur dan evaluasi.","discussion_questions":["Apa keputusan yang ingin didukung?","Apa asumsi dan keterbatasan analisis?","Bagaimana hasil dapat direplikasi dan digunakan?"]}'::jsonb, '[{"type":"analisis","prompt":"Forecast meleset saat hari raya dan stock-out. Perbaiki fitur dan evaluasi."},{"type":"praktikum","prompt":"Bandingkan moving average dengan exponential smoothing."}]'::jsonb, '{"title":"Lab statistik bisnis ritel","description":"Bandingkan moving average dengan exponential smoothing.","inputs":["dataset anonim","definisi variabel","pertanyaan analitik"],"outputs":["hasil analisis","visualisasi","rekomendasi dan keterbatasan"]}'::jsonb),
(13, 'Segmentasi dan analisis basket', $lesson$# Segmentasi dan analisis basket

## Capaian pembelajaran
Mahasiswa mampu mengolah, menganalisis, dan mengomunikasikan data bisnis ritel secara tepat, kritis, dapat direproduksi, dan bertanggung jawab.

## Materi inti
Segmentasi statistik mengelompokkan unit berdasarkan fitur yang relevan. Clustering membutuhkan standardisasi, pemilihan jumlah cluster, interpretasi, dan validasi stabilitas. Market basket analysis menggunakan support, confidence, dan lift untuk melihat asosiasi item.

Asosiasi tidak berarti satu produk menyebabkan pembelian produk lain. Perhatikan ukuran sampel, popularitas dasar, dan musim. Segmentasi harus dapat dijelaskan dan digunakan secara etis.

## Studi kasus
Analisis basket menemukan dua produk sering dibeli bersama. Rancang uji yang tidak mengasumsikan kausalitas.

## Praktikum
Hitung support, confidence, dan lift untuk keranjang transaksi.

## Evaluasi mandiri
1. Definisikan unit analisis dan populasi.
2. Jelaskan metode, asumsi, dan kualitas data.
3. Interpretasikan hasil, keterbatasan, dan tindakan.

## Catatan akademik
Contoh merupakan latihan. Kesimpulan statistik harus mengikuti desain, asumsi, dan kualitas data; jangan menyatakan hubungan kausal dari data observasional tanpa dasar yang memadai.$lesson$, '["statistik deskriptif","inferensi","regresi","forecasting","eksperimen","privasi data"]'::jsonb, '{"title":"Segmentasi dan analisis basket","brief":"Analisis basket menemukan dua produk sering dibeli bersama. Rancang uji yang tidak mengasumsikan kausalitas.","discussion_questions":["Apa keputusan yang ingin didukung?","Apa asumsi dan keterbatasan analisis?","Bagaimana hasil dapat direplikasi dan digunakan?"]}'::jsonb, '[{"type":"analisis","prompt":"Analisis basket menemukan dua produk sering dibeli bersama. Rancang uji yang tidak mengasumsikan kausalitas."},{"type":"praktikum","prompt":"Hitung support, confidence, dan lift untuk keranjang transaksi."}]'::jsonb, '{"title":"Lab statistik bisnis ritel","description":"Hitung support, confidence, dan lift untuk keranjang transaksi.","inputs":["dataset anonim","definisi variabel","pertanyaan analitik"],"outputs":["hasil analisis","visualisasi","rekomendasi dan keterbatasan"]}'::jsonb),
(14, 'Eksperimen dan A/B testing', $lesson$# Eksperimen dan A/B testing

## Capaian pembelajaran
Mahasiswa mampu mengolah, menganalisis, dan mengomunikasikan data bisnis ritel secara tepat, kritis, dapat direproduksi, dan bertanggung jawab.

## Materi inti
Eksperimen membandingkan perlakuan dan pembanding untuk menguji dampak. A/B testing memerlukan hipotesis, randomisasi, metrik utama, guardrail, ukuran sampel, durasi, dan aturan penghentian. Pastikan unit randomisasi sesuai dan tidak terjadi kontaminasi.

Jika randomisasi tidak memungkinkan, desain quasi-experimental memiliki asumsi tambahan. Catat perubahan stok, harga, promosi lain, dan komposisi pelanggan. Laporkan hasil negatif dan ketidakpastian.

## Studi kasus
A/B test dihentikan saat hasil mulai terlihat positif. Jelaskan risiko optional stopping.

## Praktikum
Rancang A/B test lengkap dengan guardrail dan stopping rule.

## Evaluasi mandiri
1. Definisikan unit analisis dan populasi.
2. Jelaskan metode, asumsi, dan kualitas data.
3. Interpretasikan hasil, keterbatasan, dan tindakan.

## Catatan akademik
Contoh merupakan latihan. Kesimpulan statistik harus mengikuti desain, asumsi, dan kualitas data; jangan menyatakan hubungan kausal dari data observasional tanpa dasar yang memadai.$lesson$, '["statistik deskriptif","inferensi","regresi","forecasting","eksperimen","privasi data"]'::jsonb, '{"title":"Eksperimen dan A/B testing","brief":"A/B test dihentikan saat hasil mulai terlihat positif. Jelaskan risiko optional stopping.","discussion_questions":["Apa keputusan yang ingin didukung?","Apa asumsi dan keterbatasan analisis?","Bagaimana hasil dapat direplikasi dan digunakan?"]}'::jsonb, '[{"type":"analisis","prompt":"A/B test dihentikan saat hasil mulai terlihat positif. Jelaskan risiko optional stopping."},{"type":"praktikum","prompt":"Rancang A/B test lengkap dengan guardrail dan stopping rule."}]'::jsonb, '{"title":"Lab statistik bisnis ritel","description":"Rancang A/B test lengkap dengan guardrail dan stopping rule.","inputs":["dataset anonim","definisi variabel","pertanyaan analitik"],"outputs":["hasil analisis","visualisasi","rekomendasi dan keterbatasan"]}'::jsonb),
(15, 'Dashboard, storytelling, dan interpretasi', $lesson$# Dashboard, storytelling, dan interpretasi

## Capaian pembelajaran
Mahasiswa mampu mengolah, menganalisis, dan mengomunikasikan data bisnis ritel secara tepat, kritis, dapat direproduksi, dan bertanggung jawab.

## Materi inti
Dashboard merangkum metrik untuk audiens dan keputusan tertentu. Storytelling menghubungkan konteks, temuan, bukti, keterbatasan, dan tindakan. Hindari dashboard penuh metrik tanpa prioritas. Beri definisi KPI dan drill-down yang relevan.

Pilih visual yang tidak menyesatkan dan sediakan aksesibilitas. Pisahkan data aktual, estimasi, dan target. Rekomendasi harus menyebut pemilik tindakan dan kapan hasil dievaluasi.

## Studi kasus
Dashboard memuat 40 KPI dan tidak ada tindakan. Susun ulang berdasarkan keputusan.

## Praktikum
Buat dashboard satu halaman dan narasi rekomendasi.

## Evaluasi mandiri
1. Definisikan unit analisis dan populasi.
2. Jelaskan metode, asumsi, dan kualitas data.
3. Interpretasikan hasil, keterbatasan, dan tindakan.

## Catatan akademik
Contoh merupakan latihan. Kesimpulan statistik harus mengikuti desain, asumsi, dan kualitas data; jangan menyatakan hubungan kausal dari data observasional tanpa dasar yang memadai.$lesson$, '["statistik deskriptif","inferensi","regresi","forecasting","eksperimen","privasi data"]'::jsonb, '{"title":"Dashboard, storytelling, dan interpretasi","brief":"Dashboard memuat 40 KPI dan tidak ada tindakan. Susun ulang berdasarkan keputusan.","discussion_questions":["Apa keputusan yang ingin didukung?","Apa asumsi dan keterbatasan analisis?","Bagaimana hasil dapat direplikasi dan digunakan?"]}'::jsonb, '[{"type":"analisis","prompt":"Dashboard memuat 40 KPI dan tidak ada tindakan. Susun ulang berdasarkan keputusan."},{"type":"praktikum","prompt":"Buat dashboard satu halaman dan narasi rekomendasi."}]'::jsonb, '{"title":"Lab statistik bisnis ritel","description":"Buat dashboard satu halaman dan narasi rekomendasi.","inputs":["dataset anonim","definisi variabel","pertanyaan analitik"],"outputs":["hasil analisis","visualisasi","rekomendasi dan keterbatasan"]}'::jsonb),
(16, 'Etika data dan proyek analitik ritel', $lesson$# Etika data dan proyek analitik ritel

## Capaian pembelajaran
Mahasiswa mampu mengolah, menganalisis, dan mengomunikasikan data bisnis ritel secara tepat, kritis, dapat direproduksi, dan bertanggung jawab.

## Materi inti
Analitik harus melindungi privasi, kerahasiaan, keamanan, dan integritas data. Gunakan minimisasi, agregasi, kontrol akses, retensi, dan dasar pemrosesan yang sah. Hindari mengidentifikasi individu melalui kombinasi atribut atau kelompok sangat kecil.

Proyek akhir menyusun pertanyaan, data, metode, analisis, visual, interpretasi, keterbatasan, dan rekomendasi. Reproduksibilitas memerlukan catatan transformasi, formula, dan sumber. Jangan mengklaim kausalitas dari desain observasional.

## Studi kasus
Proyek analitik menampilkan lokasi pelanggan secara presisi. Buat rancangan privasi dan laporan yang aman.

## Praktikum
Susun laporan analitik yang dapat direproduksi dan menjaga privasi.

## Evaluasi mandiri
1. Definisikan unit analisis dan populasi.
2. Jelaskan metode, asumsi, dan kualitas data.
3. Interpretasikan hasil, keterbatasan, dan tindakan.

## Catatan akademik
Contoh merupakan latihan. Kesimpulan statistik harus mengikuti desain, asumsi, dan kualitas data; jangan menyatakan hubungan kausal dari data observasional tanpa dasar yang memadai.$lesson$, '["statistik deskriptif","inferensi","regresi","forecasting","eksperimen","privasi data"]'::jsonb, '{"title":"Etika data dan proyek analitik ritel","brief":"Proyek analitik menampilkan lokasi pelanggan secara presisi. Buat rancangan privasi dan laporan yang aman.","discussion_questions":["Apa keputusan yang ingin didukung?","Apa asumsi dan keterbatasan analisis?","Bagaimana hasil dapat direplikasi dan digunakan?"]}'::jsonb, '[{"type":"analisis","prompt":"Proyek analitik menampilkan lokasi pelanggan secara presisi. Buat rancangan privasi dan laporan yang aman."},{"type":"praktikum","prompt":"Susun laporan analitik yang dapat direproduksi dan menjaga privasi."}]'::jsonb, '{"title":"Lab statistik bisnis ritel","description":"Susun laporan analitik yang dapat direproduksi dan menjaga privasi.","inputs":["dataset anonim","definisi variabel","pertanyaan analitik"],"outputs":["hasil analisis","visualisasi","rekomendasi dan keterbatasan"]}'::jsonb)
) as v(chapter_number,title,content,key_terms,case_study,exercises,simulation) where c.document_id='b22ac416-b42e-4258-9a65-5ab152a23055'::uuid and c.chapter_number=v.chapter_number;
insert into public.retail_course_sources (chapter_id,source_type,title,authors,publication,publication_year,url,citation,access_note) select c.id,s.source_type,s.title,s.authors,s.publication,s.publication_year,s.url,s.citation,s.access_note from public.retail_course_chapters c cross join (values ('book','OpenIntro Statistics','David M. Diez, Christopher D. Barr, and Mine Çetinkaya-Rundel','OpenIntro',2019,'https://www.openintro.org/book/os/','Diez, D. M., Barr, C. D., & Çetinkaya-Rundel, M. OpenIntro Statistics.','Open textbook for introductory statistics.'),('book','An Introduction to Statistical Learning','Gareth James, Daniela Witten, Trevor Hastie, and Robert Tibshirani','Springer',2021,'https://www.statlearning.com/','James et al. An Introduction to Statistical Learning.','Open resources for statistical learning.'),('website','NIST/SEMATECH e-Handbook of Statistical Methods','National Institute of Standards and Technology','NIST',2025,'https://www.itl.nist.gov/div898/handbook/','NIST. e-Handbook of Statistical Methods.','Official statistical methods reference.')) s(source_type,title,authors,publication,publication_year,url,citation,access_note) where c.document_id='b22ac416-b42e-4258-9a65-5ab152a23055'::uuid and not exists(select 1 from public.retail_course_sources x where x.chapter_id=c.id and x.title=s.title);
update public.retail_learning_assessments set title='Evaluasi Kompetensi: Aplikasi Statistik Bisnis Ritel',questions='[{"id":"q1","prompt":"Apa langkah awal analitik ritel yang baik?","options":[{"id":"a","label":"Merumuskan keputusan, pertanyaan, dan unit analisis","correct":true,"explanation":"Analisis harus berangkat dari keputusan yang perlu didukung."},{"id":"b","label":"Membuat grafik sebanyak mungkin","correct":false,"explanation":"Grafik tanpa pertanyaan tidak menghasilkan insight yang terarah."},{"id":"c","label":"Memilih hasil yang diinginkan","correct":false,"explanation":"Analisis harus terbuka pada hasil yang tidak sesuai dugaan."}]},{"id":"q2","prompt":"Apa arti p-value?","options":[{"id":"a","label":"Peluang memperoleh data setidaknya se-ekstrem hasil observasi jika hipotesis nol dan asumsi berlaku","correct":true,"explanation":"P-value bukan probabilitas hipotesis nol benar."},{"id":"b","label":"Probabilitas hipotesis nol benar","correct":false,"explanation":"Itu bukan definisi p-value."},{"id":"c","label":"Ukuran dampak bisnis","correct":false,"explanation":"Effect size mengukur besarnya dampak."}]},{"id":"q3","prompt":"Mengapa korelasi tidak membuktikan kausalitas?","options":[{"id":"a","label":"Variabel pengganggu, arah hubungan, dan seleksi dapat menjelaskan asosiasi","correct":true,"explanation":"Desain dan asumsi diperlukan untuk klaim kausal."},{"id":"b","label":"Karena korelasi tidak pernah berguna","correct":false,"explanation":"Korelasi berguna untuk eksplorasi dan prediksi."},{"id":"c","label":"Karena semua variabel independen","correct":false,"explanation":"Data nyata sering memiliki keterkaitan."}]},{"id":"q4","prompt":"Apa yang harus dilaporkan bersama estimasi statistik?","options":[{"id":"a","label":"Asumsi, metode, ketidakpastian, kualitas data, dan keterbatasan","correct":true,"explanation":"Konteks diperlukan untuk interpretasi yang tepat."},{"id":"b","label":"Hanya angka yang paling besar","correct":false,"explanation":"Pelaporan selektif menimbulkan bias."},{"id":"c","label":"Hanya grafik tanpa sumber","correct":false,"explanation":"Sumber dan definisi harus jelas."}]},{"id":"q5","prompt":"Bagaimana melindungi data pelanggan dalam analitik?","options":[{"id":"a","label":"Minimisasi, agregasi, akses terbatas, dan dasar penggunaan yang sah","correct":true,"explanation":"Prinsip ini mengurangi risiko identifikasi dan penyalahgunaan."},{"id":"b","label":"Membagikan data mentah kepada seluruh tim","correct":false,"explanation":"Akses harus dibatasi sesuai tugas."},{"id":"c","label":"Menampilkan titik lokasi individu","correct":false,"explanation":"Lokasi presisi dapat mengidentifikasi seseorang."}]}]'::jsonb,passing_score=70,updated_at=now() where document_id='b22ac416-b42e-4258-9a65-5ab152a23055'::uuid;