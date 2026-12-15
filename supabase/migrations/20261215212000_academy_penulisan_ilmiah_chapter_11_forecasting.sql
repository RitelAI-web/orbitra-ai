-- Reproducible Academy content update: Semester IV, Chapter 11
-- Forecasting and retail demand planning. Sample values are explicitly simulated.
update public.retail_course_chapters
set content = $lesson$# Bab 11 — Peramalan dan Analisis Tren

## Misi: meramal permintaan agar rak tetap tersedia tanpa menumpuk barang
Kepala toko dekat kampus melihat penjualan minuman dingin meningkat pada akhir pekan. Namun, dua minggu terakhir data penjualan turun karena lemari pendingin sempat kosong. Jika angka penjualan mentah langsung dipakai untuk meramal, sistem justru dapat menyimpulkan permintaan melemah dan mengurangi pesanan. Tantangan peramal ritel adalah membedakan permintaan yang ingin terjadi dari penjualan yang berhasil dicatat.

## Capaian pembelajaran
Setelah bab ini, mahasiswa mampu:
1. Menguraikan komponen deret waktu: level, tren, musiman, kalender, intervensi, dan noise.
2. Menyiapkan data penjualan dengan menandai stockout, jam buka, promosi, perubahan harga, dan hari khusus.
3. Menghasilkan baseline naive, moving average, dan exponential smoothing serta menjelaskan parameter model.
4. Membuat evaluasi backtest berbasis urutan waktu dan membandingkan MAE, RMSE, serta MAPE secara kritis.
5. Menerjemahkan ramalan menjadi keputusan replenishment dengan mempertimbangkan lead time, safety stock, kapasitas, dan risiko kedaluwarsa.

## 1. Kenali struktur waktunya sebelum memilih model
Deret waktu adalah pengamatan yang dicatat pada interval waktu berurutan. Pastikan grain konsisten: unit per SKU per toko per hari tidak boleh dicampur dengan total kategori per minggu. Catat zona waktu, hari tutup, perubahan jam operasional, dan keterlambatan sinkronisasi POS.

- **Level** adalah nilai dasar permintaan pada periode tertentu.
- **Tren** adalah kecenderungan naik atau turun dalam horizon lebih panjang.
- **Musiman** adalah pola yang berulang dengan kalender, misalnya akhir pekan, awal bulan, Ramadan, atau tahun ajaran.
- **Efek kalender/intervensi** berasal dari libur, promosi, perubahan harga, display, atau kegiatan lokal.
- **Noise** adalah variasi yang tidak dijelaskan model.

Plot garis per SKU dan tandai peristiwa pada tanggalnya. Bandingkan hari yang sejenis; rata-rata Senin–Minggu dapat menyamarkan pola akhir pekan. Jangan menyebut lonjakan satu kali sebagai tren.

## 2. Penjualan bukan selalu permintaan
Ketika stok nol, penjualan tercatat nol meskipun pelanggan mungkin tetap menginginkan barang. Catat status ketersediaan, jam stockout, substitusi, dan kemungkinan lost sales. Jika data ketersediaan tidak ada, beri label bahwa permintaan pada periode tersebut tersensor; jangan mengarang angka permintaan yang hilang. Pisahkan retur, transaksi batal, dan penjualan grosir yang tidak biasa dari permintaan reguler sesuai definisi bisnis.

Buat kalender fitur yang memuat promosi, harga, hari libur, payday, cuaca bila relevan, dan perubahan kompetitor. Fitur hanya boleh digunakan bila informasinya memang tersedia pada saat ramalan dibuat; memasukkan informasi masa depan yang belum diketahui merupakan data leakage.

## 3. Bangun baseline yang dapat dijelaskan
**Naive forecast** memakai aktual periode terakhir sebagai ramalan berikutnya. Baseline ini sederhana tetapi berguna untuk memastikan model rumit benar-benar memberi nilai tambah.

**Moving average** untuk jendela k:
\[
F_{t+1}=\frac{A_t+A_{t-1}+\cdots+A_{t-k+1}}{k}
\]
Misal penjualan normal tiga hari terakhir 84, 96, dan 90 unit. MA(3) = 90 unit. Jendela panjang lebih halus tetapi lambat merespons perubahan; jendela pendek lebih cepat namun lebih berisik.

**Exponential smoothing sederhana**:
\[
F_{t+1}=\alpha A_t+(1-\alpha)F_t,\quad 0<\alpha\leq1
\]
Jika ramalan hari ini 90 unit, aktual 102 unit, dan α=0,3, ramalan berikutnya = 0,3(102)+0,7(90)=93,6 unit. α besar memberi bobot lebih pada data terbaru. Metode sederhana ini tidak otomatis menangkap musiman; gunakan model musiman hanya setelah pola dan data memadai.

## 4. Uji ramalan secara jujur
Gunakan rolling-origin atau expanding-window backtest: latih pada periode lampau, ramalkan periode sesudahnya, geser titik potong, lalu rangkum error di beberapa jendela. Jangan mengacak baris deret waktu. Bandingkan semua model pada SKU, horizon, dan periode uji yang sama.

- MAE = rata-rata |aktual − ramalan|; satuannya unit produk sehingga mudah dijelaskan ke kepala toko.
- RMSE = akar rata-rata kuadrat error; kesalahan besar mendapat penalti lebih tinggi.
- MAPE = rata-rata persentase error absolut; tidak terdefinisi saat aktual nol dan tidak stabil saat aktual sangat kecil. WAPE dapat dipakai sebagai alternatif agregat, tetapi definisi denominator harus dinyatakan.

Laporkan bias (apakah model terus-menerus overforecast atau underforecast), error per horizon, dan error per segmen. Model dengan error rata-rata rendah dapat tetap gagal pada hari puncak. Jangan memilih model hanya dari satu minggu yang kebetulan cocok.

## 5. Ubah ramalan menjadi keputusan persediaan
Ramalan selama lead time membantu menghitung kebutuhan sebelum barang tiba. Untuk permintaan harian yang relatif stabil, titik pemesanan ulang sederhana:
\[
ROP=\bar d\times L+SS
\]
dengan d̄ = rata-rata permintaan harian, L = lead time dalam hari, dan SS = safety stock. Contoh simulasi: d̄ 30 unit, lead time 2 hari, safety stock 15 unit; ROP = 75 unit. Angka ini bukan aturan universal: variasi permintaan dan lead time perlu dipertimbangkan, terutama produk cepat kedaluwarsa.

Bandingkan biaya stockout (kehilangan penjualan dan pelanggan) dengan biaya overstock (modal tertahan, ruang, markdown, kedaluwarsa). Terapkan batas minimum/maksimum rak, ukuran kemasan pemasok, kapasitas pendingin, MOQ, dan jadwal kirim. Ramalan adalah masukan keputusan, bukan perintah pembelian otomatis.

## Kasus terapan: minuman dingin dekat kampus
Semua angka berikut adalah data simulasi untuk latihan, bukan data perusahaan nyata. Toko memiliki 26 minggu catatan harian; penjualan naik Jumat–Minggu, dua kali promosi, dan satu periode lemari pendingin kosong. Pemasok membutuhkan dua hari dan produk memiliki umur simpan terbatas.

Tim analis diminta menyusun forecast tujuh hari. Pertama, audit kalender dan tandai periode stockout. Kedua, buat baseline naive dan MA(7), lalu smoothing dengan α=0,3. Ketiga, lakukan backtest berurutan pada empat minggu terakhir tanpa memakai data yang belum tersedia. Keempat, bandingkan MAE, RMSE, bias, dan error akhir pekan. Terakhir, hitung kebutuhan selama lead time dan usulkan rentang pesanan dengan alasan risiko waste.

## Latihan dan pembahasan
1. Aktual tiga hari terakhir adalah 70, 80, dan 100 unit. Hitung MA(3).
   **Pembahasan:** (70+80+100)/3 = 83,33 unit. Ini baseline, bukan jaminan penjualan esok hari.
2. Ramalan awal 50 unit, aktual 60 unit, α=0,2. Hitung ramalan periode berikutnya.
   **Pembahasan:** 0,2(60)+0,8(50)=52 unit.
3. Mengapa random train-test split tidak tepat untuk ramalan waktu?
   **Pembahasan:** data masa depan dapat masuk ke pelatihan sehingga model memperoleh informasi yang belum tersedia pada saat prediksi; urutan waktu harus dipertahankan.
4. Aktual 0 unit pada satu hari karena stok habis. Apakah MAPE dapat dihitung untuk hari itu?
   **Pembahasan:** tidak, karena pembagian dengan aktual nol tidak terdefinisi. Tandai stockout dan laporkan keterbatasan atau metrik alternatif yang sesuai.
5. Ramalan 30 unit/hari, lead time 2 hari, safety stock 15 unit. Berapa ROP sederhana?
   **Pembahasan:** 30×2+15=75 unit. Tinjau ulang bila lead time atau permintaan sangat bervariasi.

## Simulasi: Forecast & Replenishment Studio
Pilih satu SKU dan interval harian. Tandai promosi, hari libur, stockout, serta hari toko tutup. Ubah jendela MA dan nilai α, lalu amati perubahan ramalan. Jalankan backtest temporal pada beberapa titik potong; bandingkan MAE, RMSE, bias, dan performa akhir pekan. Terakhir ubah lead time dan safety stock untuk melihat titik pemesanan ulang. Catat trade-off antara risiko rak kosong dan stok kedaluwarsa.

## Refleksi keputusan
Sebelum merekomendasikan pesanan, jawab: apakah data cukup mewakili permintaan? Peristiwa apa yang mengubah pola? Apakah model mengalahkan baseline pada periode uji? Seberapa besar ketidakpastian selama lead time? Siapa yang menyetujui pengecualian ketika ramalan bertentangan dengan kondisi toko?

## Istilah kunci
Deret waktu, level, tren, musiman, stockout, censored demand, naive forecast, moving average, exponential smoothing, backtesting, MAE, RMSE, MAPE, bias forecast, lead time, safety stock, reorder point.$lesson$,
    learning_objectives = '["Memetakan level, tren, musiman, efek kalender/intervensi, dan noise pada deret waktu ritel.","Mengaudit penjualan dengan penanda stockout, promosi, harga, jam buka, dan kalender agar tidak menyamakan penjualan dengan permintaan.","Menghitung baseline naive, moving average, dan exponential smoothing serta menjelaskan pengaruh jendela dan alpha.","Melakukan rolling-origin backtest dan menafsirkan MAE, RMSE, MAPE, bias, serta batas metrik.","Menerjemahkan forecast ke reorder point dengan lead time, safety stock, kapasitas, dan risiko kedaluwarsa."]'::jsonb,
    case_study = '{"title":"Minuman dingin dekat kampus","brief":"Data simulasi 26 minggu memiliki pola akhir pekan, dua promosi, periode lemari pendingin kosong, lead time pemasok dua hari, dan risiko kedaluwarsa.","discussion_questions":["Bagaimana membedakan tren mingguan dan efek akhir pekan?","Bagaimana menandai permintaan tersensor ketika stok habis?","Bagaimana membandingkan naive, MA(7), dan smoothing melalui rolling-origin backtest?","Bagaimana menyeimbangkan lost sales, modal tertahan, kapasitas pendingin, dan waste?"]}'::jsonb,
    exercises = '[{"prompt":"Aktual tiga hari terakhir 70, 80, 100 unit. Hitung MA(3).","answer":"(70+80+100)/3 = 83,33 unit; ini baseline, bukan kepastian permintaan."},{"prompt":"Forecast 50, aktual 60, alpha 0,2. Berapa forecast berikutnya?","answer":"0,2×60 + 0,8×50 = 52 unit."},{"prompt":"Mengapa random split menimbulkan data leakage pada deret waktu?","answer":"Data masa depan dapat masuk ke data latih. Gunakan split kronologis dan rolling-origin backtest."},{"prompt":"Aktual nol karena stockout. Apakah MAPE terdefinisi?","answer":"Tidak. Pembagian dengan aktual nol tidak terdefinisi; tandai demand tersensor dan laporkan metrik alternatif."},{"prompt":"Permintaan 30 unit/hari, lead time 2 hari, safety stock 15. Hitung ROP sederhana.","answer":"30×2+15 = 75 unit; asumsi stabil harus dinyatakan."}]'::jsonb,
    simulation = '{"title":"Forecast & Replenishment Studio","description":"Eksperimenkan ramalan SKU harian dengan kalender, promosi, dan stockout; ubah jendela moving average atau alpha smoothing; jalankan backtest temporal; lalu uji dampak lead time dan safety stock pada reorder point.","inputs":["SKU dan deret penjualan harian bertanggal","Penanda stockout, promosi, hari libur, serta jam toko","Jendela moving average dan alpha smoothing","Horizon ramalan, lead time, safety stock, dan kapasitas"],"outputs":["Grafik aktual versus naive, MA, dan smoothing","MAE, RMSE, bias, serta error per horizon","Reorder point dan rentang kebutuhan selama lead time","Trade-off stockout, overstock, dan kedaluwarsa"]}'::jsonb,
    visualization = '{"type":"process_flow","title":"Pipeline forecast yang dapat diaudit","steps":["Tetapkan grain SKU-toko-hari dan audit tanggal, stockout, promosi, harga, serta jam buka.","Visualisasikan level, tren, musiman, kalender, dan anomali sebelum memilih model.","Bangun baseline naive, moving average, dan exponential smoothing; dokumentasikan parameter.","Jalankan rolling-origin backtest tanpa mengacak waktu; bandingkan MAE, RMSE, MAPE, dan bias.","Terjemahkan hasil ke kebutuhan lead time, safety stock, reorder point, kapasitas, dan risiko waste."]}'::jsonb,
    key_terms = '["deret waktu","level","tren","musiman","stockout","censored demand","naive forecast","moving average","exponential smoothing","backtesting","MAE","RMSE","MAPE","forecast bias","lead time","safety stock","reorder point"]'::jsonb,
    updated_at = now()
where id = 'b9ba9113-eda7-4642-9ff4-7137d9b58715';
