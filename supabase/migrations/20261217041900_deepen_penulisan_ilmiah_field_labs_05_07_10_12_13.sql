-- Deepen the six shortest applied-research chapters with topic-specific worked labs.
-- Idempotent: each section is appended only once.
with additions(chapter_number, marker, body) as (
 values
 (5, '## Studio lapangan: menguji bias survei pelanggan', $body$
## Studio lapangan: menguji bias survei pelanggan

### Skenario dan keputusan desain
Minimarket mengirim tautan survei melalui QR pada struk. Dari 1.200 transaksi selama satu minggu, hanya 96 pelanggan mengisi survei. Sebanyak 70 jawaban berasal dari pukul 18.00–21.00, padahal periode itu hanya menyumbang 35% transaksi. Sebelum menghitung kepuasan keseluruhan, peneliti harus memeriksa siapa yang tidak terwakili.

### Cara mendiagnosis
1. Tetapkan populasi target: seluruh transaksi pelanggan pada cabang dan periode yang ditentukan; jelaskan apakah transaksi batal, grosir, dan pegawai dikecualikan.
2. Bandingkan distribusi responden dengan kerangka transaksi menurut jam, hari, kanal pembayaran, dan kategori belanja. Jangan menyamakan jumlah jawaban dengan keterwakilan.
3. Hitung tingkat respons per strata: jumlah respons valid dibagi undangan yang benar-benar diterima pada strata tersebut. Jika QR hanya tersedia pada struk cetak, catat pelanggan tanpa struk sebagai cakupan yang hilang.
4. Pilih tindak lanjut: sampling sistematis dari daftar transaksi yang memenuhi izin kontak, intercept pada slot waktu yang sepi, atau pembobotan pascasurvei bila probabilitas pemilihan dan ukuran strata diketahui.
5. Laporkan nonresponse dan keterbatasan; bobot tidak memperbaiki bias yang berasal dari karakteristik tak terukur.

### Contoh hitung
Jika 420 dari 1.200 transaksi terjadi pada malam hari tetapi 70 dari 96 respons berasal dari periode itu, proporsi malam pada transaksi adalah 35%, sedangkan pada respons 72,9%. Selisih 37,9 poin persentase adalah sinyal ketidakseimbangan komposisi, bukan bukti bahwa pelanggan malam lebih puas.

### Artefak yang harus diserahkan
Buat tabel populasi–kerangka–sampel–respons per strata, alasan eksklusi, rencana menjangkau kelompok yang kurang terwakili, dan paragraf batas generalisasi.
$body$),
 (6, '## Data clinic: aturan pembersihan POS yang dapat diaudit', $body$
## Data clinic: aturan pembersihan POS yang dapat diaudit

### Skenario
Ekspor POS satu cabang berisi 8.420 baris. Pemeriksaan awal menemukan 31 ID transaksi berulang, 14 timestamp kosong, 9 kuantitas negatif, serta kode SKU yang berganti format setelah migrasi sistem. Baris negatif mungkin retur sah; menghapus semuanya akan menaikkan penjualan bersih secara keliru.

### Protokol pembersihan
1. Simpan salinan mentah read-only dan catat nama file, waktu ekspor, rentang tanggal, zona waktu, serta checksum bila tersedia.
2. Tetapkan grain data: satu baris per item transaksi atau satu baris per transaksi. Kunci duplikasi harus mengikuti grain, misalnya kombinasi transaction_id dan line_id.
3. Klasifikasikan anomali menjadi duplikat teknis, nilai hilang, nilai di luar domain, perubahan kode, dan transaksi bisnis yang sah seperti retur.
4. Buat aturan transformasi yang eksplisit: normalisasi SKU melalui tabel referensi bertanggal; timestamp kosong dikarantina; retur dipertahankan dengan tanda dan relasi transaksi asal.
5. Rekonsiliasi jumlah baris, jumlah transaksi, unit, penjualan bruto, retur, dan penjualan bersih sebelum serta sesudah transformasi.
6. Simpan rejected_rows beserta alasan; jangan menimpa sumber mentah.

### Contoh validasi
Jika penjualan bruto 84.200.000 dan retur sah 2.750.000, penjualan bersih yang direkonsiliasi adalah 81.450.000. Menghapus 9 baris retur tanpa memeriksa nilai rupiahnya membuat angka bersih tidak dapat dipertanggungjawabkan.

### Artefak
Serahkan data dictionary, tabel aturan validasi (kolom, aturan, tingkat keparahan, tindakan), log perubahan, ringkasan rekonsiliasi, dan daftar baris karantina. Nyatakan toleransi selisih dan siapa yang menyetujui pengecualian.
$body$),
 (7, '## Lab distribusi: membaca antrean di luar nilai rata-rata', $body$
## Lab distribusi: membaca antrean di luar nilai rata-rata

### Skenario pengamatan
Waktu tunggu 10 pelanggan (menit) adalah 2, 3, 3, 4, 4, 5, 5, 6, 8, dan 20. Rata-rata 6 menit, median 4,5 menit. Satu pelanggan mengalami penantian panjang sehingga mean tertarik ke kanan; median lebih mewakili pengalaman tipikal, tetapi tidak boleh dipakai untuk menyembunyikan ekor distribusi.

### Langkah analisis
1. Periksa unit, definisi awal–akhir waktu tunggu, dan apakah pelanggan yang meninggalkan antrean ikut dicatat.
2. Laporkan mean dan median bersama rentang, kuartil, serta persentil ke-90 bila ukuran sampel memadai.
3. Buat histogram untuk bentuk distribusi dan boxplot untuk melihat pencilan; tampilkan ukuran sampel dan periode.
4. Pecah menurut jam sibuk, jumlah kasir aktif, dan jenis transaksi hanya jika kelompok cukup besar dan definisinya konsisten.
5. Telusuri observasi 20 menit ke log kejadian. Pencilan dapat menunjukkan gangguan proses, bukan sekadar kesalahan yang harus dihapus.

### Interpretasi
Mean 6 menit tidak berarti separuh pelanggan menunggu 6 menit. Median 4,5 menit menunjukkan titik tengah sampel, sementara nilai 20 menit mengindikasikan pengalaman ekstrem yang relevan untuk service recovery. Dengan n=10, jangan mengklaim estimasi stabil untuk seluruh cabang.

### Artefak
Tulis ringkasan satu paragraf yang menyebut pusat, sebaran, pencilan, ukuran sampel, segmentasi yang diperlukan, dan keputusan operasional yang masih menunggu data tambahan.
$body$),
 (10, '## Workshop model: mengubah output regresi menjadi keputusan yang aman', $body$
## Workshop model: mengubah output regresi menjadi keputusan yang aman

### Skenario
Analis memodelkan waktu tunggu kasir (menit) dari jumlah transaksi dalam antrean, jumlah kasir aktif, dan proporsi pembayaran tunai. Koefisien antrean positif 0,42; koefisien kasir aktif negatif 1,8; R² 0,61. Angka ini menggambarkan asosiasi pada data dan spesifikasi yang digunakan, bukan jaminan sebab-akibat.

### Urutan pemeriksaan
1. Definisikan unit observasi (misalnya interval 15 menit per cabang), variabel hasil, prediktor, dan satuan sebelum menafsirkan koefisien.
2. Periksa scatterplot dan bentuk hubungan; gunakan Pearson untuk asosiasi linear pada data numerik yang sesuai atau Spearman untuk hubungan monoton/ordinal.
3. Baca koefisien dengan satuan: tambahan satu transaksi dalam antrean berasosiasi dengan perubahan prediksi 0,42 menit, dengan prediktor lain konstan. Jangan mengekstrapolasi di luar rentang data.
4. Periksa residual terhadap nilai prediksi, heteroskedastisitas, pencilan berpengaruh, multikolinearitas, dan pola waktu/cabang.
5. Uji apakah variabel yang terlewat seperti kompleksitas belanja, jam sibuk, atau gangguan POS dapat menjelaskan hubungan.
6. Validasi pada periode atau cabang terpisah; bandingkan MAE/RMSE dan periksa kestabilan koefisien.

### Keputusan
R² 0,61 berarti model menjelaskan 61% variasi pada sampel menurut definisi R², bukan berarti prediksi benar 61% atau model layak mengatur jadwal staf otomatis. Rekomendasi penambahan kasir memerlukan evaluasi biaya, kapasitas, dan desain kausal/pilot.

### Artefak
Lampirkan persamaan dengan satuan, tabel koefisien dan interval kepercayaan, diagnostik residual, metrik validasi, variabel perancu potensial, serta batas penggunaan model.
$body$),
 (12, '## Protokol eksperimen: A/B test pada pengalaman pembayaran', $body$
## Protokol eksperimen: A/B test pada pengalaman pembayaran

### Skenario
Toko ingin menguji apakah tombol pembayaran digital yang lebih jelas meningkatkan penyelesaian transaksi. Perlakuan A adalah tampilan lama dan B tampilan baru. Unit randomisasi harus ditetapkan sebelum eksperimen; bila satu kasir berganti tampilan antar pelanggan, kontaminasi dan kesalahan implementasi perlu diukur.

### Rancangan
1. Rumuskan hipotesis dan efek minimum yang bernilai bisnis, misalnya peningkatan completion rate sebesar 1,5 poin persentase tanpa menaikkan error pembayaran.
2. Tetapkan metrik utama: transaksi berhasil dibagi sesi pembayaran yang memenuhi syarat. Definisikan denominator dan aturan sesi ulang.
3. Tetapkan guardrail: error gateway, refund, waktu penyelesaian, keluhan, dan transaksi ganda.
4. Pilih randomisasi per sesi atau per cabang sesuai risiko kontaminasi; stratifikasi menurut kanal/perangkat bila ditentukan sebelumnya.
5. Hitung kebutuhan sampel berdasarkan baseline, efek minimum, alpha, power, dan desain klaster bila randomisasi per cabang.
6. Tetapkan durasi yang mencakup variasi hari dan jam; jangan menghentikan eksperimen hanya karena hasil sementara terlihat menarik.
7. Analisis sesuai penugasan awal (intention-to-treat), laporkan interval kepercayaan dan semua guardrail.

### Contoh keputusan
Jika completion naik 1,8 poin persentase tetapi error gateway juga naik 2,4 poin, hasil tidak otomatis layak rollout. Tim harus memeriksa dampak biaya dan pelanggan terdampak, memperbaiki bug, lalu menguji ulang dengan protokol baru.

### Artefak
Buat preregistration satu halaman berisi hipotesis, unit randomisasi, populasi, metrik, guardrail, ukuran sampel, durasi, aturan eksklusi, dan keputusan go / iterate / stop.
$body$),
 (13, '## Studio dashboard: dari touchpoint ke tindakan pemilik proses', $body$
## Studio dashboard: dari touchpoint ke tindakan pemilik proses

### Skenario
Keluhan pelanggan menyebut antrean panjang, tetapi dashboard hanya menampilkan total penjualan dan jumlah transaksi. Dashboard baru harus menghubungkan perjalanan pelanggan dengan indikator yang dapat ditindaklanjuti tanpa mencampur metrik yang berbeda denominator.

### Desain berlapis
1. Lapisan eksekutif: conversion, net sales, repeat purchase, dan keluhan per 1.000 transaksi; tampilkan tren, target, dan periode pembanding.
2. Lapisan perjalanan: discovery, evaluasi, kunjungan, checkout, pascapembelian; untuk tiap tahap tetapkan touchpoint, kebutuhan pelanggan, friksi, dan event data.
3. Lapisan operasional: median dan p90 waktu tunggu, abandonment antrean, availability SKU, payment failure, serta waktu penyelesaian keluhan.
4. Lapisan diagnosis: pecah menurut cabang, jam, kanal, kategori, dan segmen yang sah; tampilkan ukuran sampel dan peringatan data tidak lengkap.
5. Lapisan tindakan: setiap anomali memiliki pemilik, ambang, tenggat, hipotesis penyebab, eksperimen/perbaikan, dan hasil setelah tindakan.

### Spesifikasi KPI
Untuk setiap KPI tulis nama, tujuan, numerator, denominator, satuan, grain, sumber tabel/event, aturan deduplikasi, frekuensi refresh, pemilik, dan batas interpretasi. Contoh: abandonment antrean = pelanggan yang meninggalkan antrean sebelum dilayani / pelanggan yang bergabung antrean; jangan memakai total transaksi sebagai denominator.

### Visual dan narasi
Gunakan line chart untuk tren waktu, bar chart untuk perbandingan kategori, funnel hanya bila event tahap saling terhubung, dan tabel tindakan untuk akuntabilitas. Hindari sumbu terpotong yang membesar-besarkan perubahan. Beri anotasi perubahan sistem, promosi, atau gangguan operasional.

### Artefak
Serahkan wireframe dashboard, kamus KPI, peta touchpoint–event–metrik, tiga insight berbasis data, serta action log dengan owner dan tanggal evaluasi. Pisahkan fakta, interpretasi, dan rekomendasi.
$body$)
)
update retail_course_chapters c
set content = c.content || E'\n\n' || a.body,
    updated_at = now()
from additions a
where c.document_id = '2883543e-b1a5-4787-8487-cc1b83fe764b'::uuid
  and c.chapter_number = a.chapter_number
  and position(a.marker in c.content) = 0;
