-- Chapter-specific applied learning package for Semester 5: Pembelian Ritel dan Merchandise
-- 16 chapters receive unique explanations, cases, worked exercises, simulations and supported process-flow visuals.
update retail_course_chapters set content='# Bab 1 — Arsitektur Rantai Pasok dan Peran Ritel

## Mengapa bab ini penting
Rantai pasok ritel menghubungkan keputusan assortment, pembelian, distribusi, toko, dan pengalaman pelanggan. Bedakan aliran fisik barang, aliran informasi pesanan/stok, serta aliran finansial berupa invoice, pembayaran, dan biaya. Bullwhip effect muncul ketika perubahan kecil permintaan pelanggan membesar di hulu akibat batch order, promosi, keterlambatan data, dan keputusan berdasarkan perkiraan. Gunakan POS harian, inventory visibility, kalender promosi, dan kolaborasi pemasok untuk mengurangi distorsi.

## Konsep dan keputusan inti
Rantai pasok ritel menghubungkan keputusan assortment, pembelian, distribusi, toko, dan pengalaman pelanggan. Bedakan aliran fisik barang, aliran informasi pesanan/stok, serta aliran finansial berupa invoice, pembayaran, dan biaya. Bullwhip effect muncul ketika perubahan kecil permintaan pelanggan membesar di hulu akibat batch order, promosi, keterlambatan data, dan keputusan berdasarkan perkiraan. Gunakan POS harian, inventory visibility, kalender promosi, dan kolaborasi pemasok untuk mengurangi distorsi.

## Contoh terapan
Jaringan minimarket menjual 18 karton air mineral per hari. DC memiliki 120 karton, cabang A tinggal 8, cabang B memiliki 75 dengan laju jual 5/hari. Petakan apakah transfer 30 karton layak dengan mempertimbangkan kebutuhan B, jadwal truk, dan umur stok.

## Prosedur kerja
1. Tetapkan tujuan keputusan, unit analisis, periode, dan pihak yang bertanggung jawab.
2. Kumpulkan data sumber; periksa tanggal, satuan, kelengkapan, dan status validasinya.
3. Petakan proses aktual dan titik kontrol; bedakan fakta, asumsi, dan estimasi.
4. Susun minimal dua alternatif; hitung konsekuensi biaya, layanan, kapasitas, dan risiko.
5. Pilih tindakan, tetapkan PIC, tenggat, bukti persetujuan, serta rencana eskalasi.
6. Evaluasi hasil terhadap baseline dan dokumentasikan pembelajaran.

## Contoh perhitungan dan interpretasi
Service level = unit permintaan terpenuhi / total unit diminta × 100%. Inventory accuracy = SKU-lokasi yang cocok / SKU-lokasi yang dihitung × 100%.
Gunakan angka ilustrasi hanya sebagai simulasi. Tunjukkan satuan, periode, sumber, dan asumsi; jangan menyimpulkan sebab-akibat dari satu KPI saja.

## Studi kasus
Jaringan minimarket menjual 18 karton air mineral per hari. DC memiliki 120 karton, cabang A tinggal 8, cabang B memiliki 75 dengan laju jual 5/hari. Petakan apakah transfer 30 karton layak dengan mempertimbangkan kebutuhan B, jadwal truk, dan umur stok.

## Praktikum terarah
Buat peta tier pemasok–DC–toko–pelanggan; tandai data dan pemilik setiap handoff. Bandingkan dampak informasi POS harian dengan pemesanan mingguan terhadap bullwhip effect.

## Latihan dan pembahasan
1. **Analisis kasus: Jaringan minimarket menjual 18 karton air mineral per hari. DC memiliki 120 karton, cabang A tinggal 8, cabang B memiliki 75 dengan laju jual 5/hari. Petakan apakah transfer 30 karton layak dengan mempertimbangkan kebutuhan B, jadwal truk, dan umur stok. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.**
   - Kunci: Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip arsitektur rantai pasok dan peran ritel; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.
   - Pembahasan: Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya.
2. **Buat peta tier pemasok–DC–toko–pelanggan; tandai data dan pemilik setiap handoff. Bandingkan dampak informasi POS harian dengan pemesanan mingguan terhadap bullwhip effect. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.**
   - Kunci: Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.
   - Pembahasan: Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit.
3. **Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Service level = unit permintaan terpenuhi / total unit diminta × 100%. Inventory accuracy = SKU-lokasi yang cocok / SKU-lokasi yang dihitung × 100%. Sebutkan sumber data dan keterbatasan interpretasinya.**
   - Kunci: Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.
   - Pembahasan: Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru.

## Risiko, etika, dan kontrol
Pastikan akses data sesuai kewenangan, bukti transaksi tidak diubah, barang berisiko dikarantina, konflik kepentingan diungkapkan, dan keputusan di luar batas otorisasi dieskalasikan. Catat siapa yang membuat, memeriksa, dan menyetujui keputusan.

## Refleksi profesional
Peta jaringan harus memperlihatkan aktor, aliran, lead time, data pemicu, dan risiko pada setiap perpindahan. Sebutkan asumsi yang paling rentan, siapa yang terdampak, dan kondisi yang mengharuskan rekomendasi ditinjau ulang.
', learning_objectives='["Menerangkan prinsip arsitektur rantai pasok dan peran ritel beserta istilah dan batas penerapannya.","Menganalisis kasus ritel pada bab 1 dengan data, asumsi, dan trade-off yang dinyatakan.","Menghasilkan artefak kerja arsitektur rantai pasok dan peran ritel dan mengevaluasinya memakai indikator yang relevan."]'::jsonb, exercises='[{"type":"diagnosis_kasus","prompt":"Analisis kasus: Jaringan minimarket menjual 18 karton air mineral per hari. DC memiliki 120 karton, cabang A tinggal 8, cabang B memiliki 75 dengan laju jual 5/hari. Petakan apakah transfer 30 karton layak dengan mempertimbangkan kebutuhan B, jadwal truk, dan umur stok. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.","answer":"Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip arsitektur rantai pasok dan peran ritel; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.","explanation":"Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya."},{"type":"artefak_praktik","prompt":"Buat peta tier pemasok–DC–toko–pelanggan; tandai data dan pemilik setiap handoff. Bandingkan dampak informasi POS harian dengan pemesanan mingguan terhadap bullwhip effect. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.","answer":"Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.","explanation":"Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit."},{"type":"interpretasi_indikator","prompt":"Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Service level = unit permintaan terpenuhi / total unit diminta × 100%. Inventory accuracy = SKU-lokasi yang cocok / SKU-lokasi yang dihitung × 100%. Sebutkan sumber data dan keterbatasan interpretasinya.","answer":"Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.","explanation":"Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru."}]'::jsonb, simulation='{"title":"Lab keputusan: Arsitektur Rantai Pasok dan Peran Ritel","description":"Mahasiswa berperan sebagai buyer/planner ritel. Buat peta tier pemasok–DC–toko–pelanggan; tandai data dan pemilik setiap handoff. Bandingkan dampak informasi POS harian dengan pemesanan mingguan terhadap bullwhip effect. Ubah satu asumsi, jalankan ulang skenario, dan bandingkan dampaknya pada layanan, biaya, stok, dan risiko.","inputs":["data SKU, permintaan, stok, dan pemasok sesuai kasus","kendala waktu, kapasitas, biaya, dan aturan mutu","target layanan serta toleransi risiko"],"outputs":["lembar keputusan dengan asumsi yang tercatat","artefak proses atau perhitungan yang dapat diperiksa","perbandingan KPI sebelum dan sesudah tindakan"]}'::jsonb, visualization='{"type":"process_flow","title":"Visual kerja: Arsitektur Rantai Pasok dan Peran Ritel","caption":"Peta jaringan harus memperlihatkan aktor, aliran, lead time, data pemicu, dan risiko pada setiap perpindahan.","steps":["Gambarkan aliran barang dari pemasok ke toko","aliran data POS kembali ke planner","aliran invoice dan pembayaran ke pemasok. Tambahkan titik kontrol penerimaan dan rekonsiliasi."]}'::jsonb, case_study='{"title":"Kasus lapangan: Arsitektur Rantai Pasok dan Peran Ritel","brief":"Jaringan minimarket menjual 18 karton air mineral per hari. DC memiliki 120 karton, cabang A tinggal 8, cabang B memiliki 75 dengan laju jual 5/hari. Petakan apakah transfer 30 karton layak dengan mempertimbangkan kebutuhan B, jadwal truk, dan umur stok.","discussion_questions":["Data apa yang wajib diverifikasi sebelum keputusan dibuat?","Apa konsekuensi opsi utama terhadap pelanggan, biaya, dan pemasok?","Kontrol apa yang mencegah kesalahan atau penyalahgunaan proses?","KPI dan bukti apa yang menentukan apakah solusi berhasil?"]}'::jsonb, updated_at=now() where id='485dbb18-8f92-4532-993d-a6dabafa9c08';
update retail_course_chapters set content='# Bab 2 — Perencanaan Permintaan dan Forecasting

## Mengapa bab ini penting
Forecast adalah estimasi, bukan target penjualan. Mulai dari data POS bersih per SKU–toko–hari; tandai stockout karena penjualan nol saat rak kosong bukan bukti permintaan nol. Pisahkan baseline, tren, musiman, kalender gajian/libur, promosi, dan kejadian lokal. Metode moving average cocok untuk pola stabil; weighted moving average memberi bobot lebih pada periode terbaru; seasonal index membantu pola berulang. Forecast harus dievaluasi dengan error dan bias, bukan hanya intuisi.

## Konsep dan keputusan inti
Forecast adalah estimasi, bukan target penjualan. Mulai dari data POS bersih per SKU–toko–hari; tandai stockout karena penjualan nol saat rak kosong bukan bukti permintaan nol. Pisahkan baseline, tren, musiman, kalender gajian/libur, promosi, dan kejadian lokal. Metode moving average cocok untuk pola stabil; weighted moving average memberi bobot lebih pada periode terbaru; seasonal index membantu pola berulang. Forecast harus dievaluasi dengan error dan bias, bukan hanya intuisi.

## Contoh terapan
Penjualan kopi 3-in-1 selama empat minggu adalah 80, 90, 100, 110 pak. Moving average 3 minggu = 100 pak. Minggu berikutnya ada promosi; jangan sekadar menyalin 100, estimasikan uplift dari promosi sejenis dan kapasitas pasok.

## Prosedur kerja
1. Tetapkan tujuan keputusan, unit analisis, periode, dan pihak yang bertanggung jawab.
2. Kumpulkan data sumber; periksa tanggal, satuan, kelengkapan, dan status validasinya.
3. Petakan proses aktual dan titik kontrol; bedakan fakta, asumsi, dan estimasi.
4. Susun minimal dua alternatif; hitung konsekuensi biaya, layanan, kapasitas, dan risiko.
5. Pilih tindakan, tetapkan PIC, tenggat, bukti persetujuan, serta rencana eskalasi.
6. Evaluasi hasil terhadap baseline dan dokumentasikan pembelajaran.

## Contoh perhitungan dan interpretasi
MA-n = jumlah aktual n periode terakhir / n. MAD = Σ|aktual − forecast| / n. Bias = Σ(forecast − aktual); definisi tanda harus konsisten.
Gunakan angka ilustrasi hanya sebagai simulasi. Tunjukkan satuan, periode, sumber, dan asumsi; jangan menyimpulkan sebab-akibat dari satu KPI saja.

## Studi kasus
Penjualan kopi 3-in-1 selama empat minggu adalah 80, 90, 100, 110 pak. Moving average 3 minggu = 100 pak. Minggu berikutnya ada promosi; jangan sekadar menyalin 100, estimasikan uplift dari promosi sejenis dan kapasitas pasok.

## Praktikum terarah
Bersihkan 12 minggu data penjualan; tandai hari stockout dan promosi. Hitung MA-3, bandingkan dengan actual minggu berikutnya, lalu jelaskan apakah error berasal dari model, promosi, atau ketersediaan.

## Latihan dan pembahasan
1. **Analisis kasus: Penjualan kopi 3-in-1 selama empat minggu adalah 80, 90, 100, 110 pak. Moving average 3 minggu = 100 pak. Minggu berikutnya ada promosi; jangan sekadar menyalin 100, estimasikan uplift dari promosi sejenis dan kapasitas pasok. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.**
   - Kunci: Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip perencanaan permintaan dan forecasting; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.
   - Pembahasan: Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya.
2. **Bersihkan 12 minggu data penjualan; tandai hari stockout dan promosi. Hitung MA-3, bandingkan dengan actual minggu berikutnya, lalu jelaskan apakah error berasal dari model, promosi, atau ketersediaan. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.**
   - Kunci: Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.
   - Pembahasan: Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit.
3. **Jelaskan cara menggunakan indikator berikut pada kasus bab ini: MA-n = jumlah aktual n periode terakhir / n. MAD = Σ|aktual − forecast| / n. Bias = Σ(forecast − aktual); definisi tanda harus konsisten. Sebutkan sumber data dan keterbatasan interpretasinya.**
   - Kunci: Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.
   - Pembahasan: Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru.

## Risiko, etika, dan kontrol
Pastikan akses data sesuai kewenangan, bukti transaksi tidak diubah, barang berisiko dikarantina, konflik kepentingan diungkapkan, dan keputusan di luar batas otorisasi dieskalasikan. Catat siapa yang membuat, memeriksa, dan menyetujui keputusan.

## Refleksi profesional
Tentukan horizon dan granularitas forecast; jangan menggabungkan SKU, cabang, atau kanal dengan pola berbeda tanpa segmentasi. Sebutkan asumsi yang paling rentan, siapa yang terdampak, dan kondisi yang mengharuskan rekomendasi ditinjau ulang.
', learning_objectives='["Menerangkan prinsip perencanaan permintaan dan forecasting beserta istilah dan batas penerapannya.","Menganalisis kasus ritel pada bab 2 dengan data, asumsi, dan trade-off yang dinyatakan.","Menghasilkan artefak kerja perencanaan permintaan dan forecasting dan mengevaluasinya memakai indikator yang relevan."]'::jsonb, exercises='[{"type":"diagnosis_kasus","prompt":"Analisis kasus: Penjualan kopi 3-in-1 selama empat minggu adalah 80, 90, 100, 110 pak. Moving average 3 minggu = 100 pak. Minggu berikutnya ada promosi; jangan sekadar menyalin 100, estimasikan uplift dari promosi sejenis dan kapasitas pasok. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.","answer":"Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip perencanaan permintaan dan forecasting; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.","explanation":"Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya."},{"type":"artefak_praktik","prompt":"Bersihkan 12 minggu data penjualan; tandai hari stockout dan promosi. Hitung MA-3, bandingkan dengan actual minggu berikutnya, lalu jelaskan apakah error berasal dari model, promosi, atau ketersediaan. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.","answer":"Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.","explanation":"Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit."},{"type":"interpretasi_indikator","prompt":"Jelaskan cara menggunakan indikator berikut pada kasus bab ini: MA-n = jumlah aktual n periode terakhir / n. MAD = Σ|aktual − forecast| / n. Bias = Σ(forecast − aktual); definisi tanda harus konsisten. Sebutkan sumber data dan keterbatasan interpretasinya.","answer":"Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.","explanation":"Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru."}]'::jsonb, simulation='{"title":"Lab keputusan: Perencanaan Permintaan dan Forecasting","description":"Mahasiswa berperan sebagai buyer/planner ritel. Bersihkan 12 minggu data penjualan; tandai hari stockout dan promosi. Hitung MA-3, bandingkan dengan actual minggu berikutnya, lalu jelaskan apakah error berasal dari model, promosi, atau ketersediaan. Ubah satu asumsi, jalankan ulang skenario, dan bandingkan dampaknya pada layanan, biaya, stok, dan risiko.","inputs":["data SKU, permintaan, stok, dan pemasok sesuai kasus","kendala waktu, kapasitas, biaya, dan aturan mutu","target layanan serta toleransi risiko"],"outputs":["lembar keputusan dengan asumsi yang tercatat","artefak proses atau perhitungan yang dapat diperiksa","perbandingan KPI sebelum dan sesudah tindakan"]}'::jsonb, visualization='{"type":"process_flow","title":"Visual kerja: Perencanaan Permintaan dan Forecasting","caption":"Tentukan horizon dan granularitas forecast; jangan menggabungkan SKU, cabang, atau kanal dengan pola berbeda tanpa segmentasi.","steps":["Grafik aktual vs forecast","anotasi stockout dan promosi","panel error MAD dan bias","keputusan revisi forecast."]}'::jsonb, case_study='{"title":"Kasus lapangan: Perencanaan Permintaan dan Forecasting","brief":"Penjualan kopi 3-in-1 selama empat minggu adalah 80, 90, 100, 110 pak. Moving average 3 minggu = 100 pak. Minggu berikutnya ada promosi; jangan sekadar menyalin 100, estimasikan uplift dari promosi sejenis dan kapasitas pasok.","discussion_questions":["Data apa yang wajib diverifikasi sebelum keputusan dibuat?","Apa konsekuensi opsi utama terhadap pelanggan, biaya, dan pemasok?","Kontrol apa yang mencegah kesalahan atau penyalahgunaan proses?","KPI dan bukti apa yang menentukan apakah solusi berhasil?"]}'::jsonb, updated_at=now() where id='2a979047-87bb-44c3-ae24-8b76f2f41212';
update retail_course_chapters set content='# Bab 3 — Sourcing dan Strategi Pengadaan

## Mengapa bab ini penting
Sourcing menentukan pasar pemasok, spesifikasi, model pembelian, dan strategi risiko sebelum transaksi dilakukan. Segmentasikan kategori berdasarkan dampak laba dan risiko pasokan: leverage, strategic, bottleneck, dan routine. Strategi tidak sama: kategori strategic memerlukan kolaborasi dan kontinuitas; leverage memungkinkan kompetisi; bottleneck perlu alternatif teknis atau buffer; routine perlu otomasi dan biaya proses rendah. Total cost of ownership mencakup harga, freight, inspeksi, penyimpanan, cacat, dan risiko.

## Konsep dan keputusan inti
Sourcing menentukan pasar pemasok, spesifikasi, model pembelian, dan strategi risiko sebelum transaksi dilakukan. Segmentasikan kategori berdasarkan dampak laba dan risiko pasokan: leverage, strategic, bottleneck, dan routine. Strategi tidak sama: kategori strategic memerlukan kolaborasi dan kontinuitas; leverage memungkinkan kompetisi; bottleneck perlu alternatif teknis atau buffer; routine perlu otomasi dan biaya proses rendah. Total cost of ownership mencakup harga, freight, inspeksi, penyimpanan, cacat, dan risiko.

## Contoh terapan
Toko ingin mengadakan private label tisu. Harga pemasok A paling murah, tetapi MOQ besar dan tingkat cacat belum teruji; pemasok B lebih mahal namun fleksibel. Buat uji sampel dan evaluasi biaya total sebelum award.

## Prosedur kerja
1. Tetapkan tujuan keputusan, unit analisis, periode, dan pihak yang bertanggung jawab.
2. Kumpulkan data sumber; periksa tanggal, satuan, kelengkapan, dan status validasinya.
3. Petakan proses aktual dan titik kontrol; bedakan fakta, asumsi, dan estimasi.
4. Susun minimal dua alternatif; hitung konsekuensi biaya, layanan, kapasitas, dan risiko.
5. Pilih tindakan, tetapkan PIC, tenggat, bukti persetujuan, serta rencana eskalasi.
6. Evaluasi hasil terhadap baseline dan dokumentasikan pembelajaran.

## Contoh perhitungan dan interpretasi
TCO/unit = harga beli + freight + inspeksi + biaya simpan + estimasi biaya cacat/retur per unit.
Gunakan angka ilustrasi hanya sebagai simulasi. Tunjukkan satuan, periode, sumber, dan asumsi; jangan menyimpulkan sebab-akibat dari satu KPI saja.

## Studi kasus
Toko ingin mengadakan private label tisu. Harga pemasok A paling murah, tetapi MOQ besar dan tingkat cacat belum teruji; pemasok B lebih mahal namun fleksibel. Buat uji sampel dan evaluasi biaya total sebelum award.

## Praktikum terarah
Tempatkan empat kategori barang pada matriks dampak laba–risiko pasokan. Pilih strategi sourcing dan dokumen bukti yang dibutuhkan untuk masing-masing kategori.

## Latihan dan pembahasan
1. **Analisis kasus: Toko ingin mengadakan private label tisu. Harga pemasok A paling murah, tetapi MOQ besar dan tingkat cacat belum teruji; pemasok B lebih mahal namun fleksibel. Buat uji sampel dan evaluasi biaya total sebelum award. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.**
   - Kunci: Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip sourcing dan strategi pengadaan; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.
   - Pembahasan: Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya.
2. **Tempatkan empat kategori barang pada matriks dampak laba–risiko pasokan. Pilih strategi sourcing dan dokumen bukti yang dibutuhkan untuk masing-masing kategori. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.**
   - Kunci: Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.
   - Pembahasan: Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit.
3. **Jelaskan cara menggunakan indikator berikut pada kasus bab ini: TCO/unit = harga beli + freight + inspeksi + biaya simpan + estimasi biaya cacat/retur per unit. Sebutkan sumber data dan keterbatasan interpretasinya.**
   - Kunci: Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.
   - Pembahasan: Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru.

## Risiko, etika, dan kontrol
Pastikan akses data sesuai kewenangan, bukti transaksi tidak diubah, barang berisiko dikarantina, konflik kepentingan diungkapkan, dan keputusan di luar batas otorisasi dieskalasikan. Catat siapa yang membuat, memeriksa, dan menyetujui keputusan.

## Refleksi profesional
Jangan memilih pemasok hanya dari harga unit; jelaskan asumsi biaya, kapasitas, kualitas, dan risiko konsentrasi. Sebutkan asumsi yang paling rentan, siapa yang terdampak, dan kondisi yang mengharuskan rekomendasi ditinjau ulang.
', learning_objectives='["Menerangkan prinsip sourcing dan strategi pengadaan beserta istilah dan batas penerapannya.","Menganalisis kasus ritel pada bab 3 dengan data, asumsi, dan trade-off yang dinyatakan.","Menghasilkan artefak kerja sourcing dan strategi pengadaan dan mengevaluasinya memakai indikator yang relevan."]'::jsonb, exercises='[{"type":"diagnosis_kasus","prompt":"Analisis kasus: Toko ingin mengadakan private label tisu. Harga pemasok A paling murah, tetapi MOQ besar dan tingkat cacat belum teruji; pemasok B lebih mahal namun fleksibel. Buat uji sampel dan evaluasi biaya total sebelum award. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.","answer":"Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip sourcing dan strategi pengadaan; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.","explanation":"Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya."},{"type":"artefak_praktik","prompt":"Tempatkan empat kategori barang pada matriks dampak laba–risiko pasokan. Pilih strategi sourcing dan dokumen bukti yang dibutuhkan untuk masing-masing kategori. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.","answer":"Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.","explanation":"Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit."},{"type":"interpretasi_indikator","prompt":"Jelaskan cara menggunakan indikator berikut pada kasus bab ini: TCO/unit = harga beli + freight + inspeksi + biaya simpan + estimasi biaya cacat/retur per unit. Sebutkan sumber data dan keterbatasan interpretasinya.","answer":"Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.","explanation":"Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru."}]'::jsonb, simulation='{"title":"Lab keputusan: Sourcing dan Strategi Pengadaan","description":"Mahasiswa berperan sebagai buyer/planner ritel. Tempatkan empat kategori barang pada matriks dampak laba–risiko pasokan. Pilih strategi sourcing dan dokumen bukti yang dibutuhkan untuk masing-masing kategori. Ubah satu asumsi, jalankan ulang skenario, dan bandingkan dampaknya pada layanan, biaya, stok, dan risiko.","inputs":["data SKU, permintaan, stok, dan pemasok sesuai kasus","kendala waktu, kapasitas, biaya, dan aturan mutu","target layanan serta toleransi risiko"],"outputs":["lembar keputusan dengan asumsi yang tercatat","artefak proses atau perhitungan yang dapat diperiksa","perbandingan KPI sebelum dan sesudah tindakan"]}'::jsonb, visualization='{"type":"process_flow","title":"Visual kerja: Sourcing dan Strategi Pengadaan","caption":"Jangan memilih pemasok hanya dari harga unit; jelaskan asumsi biaya, kapasitas, kualitas, dan risiko konsentrasi.","steps":["Matriks Kraljic 2×2: dampak laba rendah/tinggi dan risiko pasok rendah/tinggi","tiap kuadran menampilkan strategi yang berbeda."]}'::jsonb, case_study='{"title":"Kasus lapangan: Sourcing dan Strategi Pengadaan","brief":"Toko ingin mengadakan private label tisu. Harga pemasok A paling murah, tetapi MOQ besar dan tingkat cacat belum teruji; pemasok B lebih mahal namun fleksibel. Buat uji sampel dan evaluasi biaya total sebelum award.","discussion_questions":["Data apa yang wajib diverifikasi sebelum keputusan dibuat?","Apa konsekuensi opsi utama terhadap pelanggan, biaya, dan pemasok?","Kontrol apa yang mencegah kesalahan atau penyalahgunaan proses?","KPI dan bukti apa yang menentukan apakah solusi berhasil?"]}'::jsonb, updated_at=now() where id='f6427c7f-eb87-41ad-9566-3c081b153bd4';
update retail_course_chapters set content='# Bab 4 — Seleksi, Evaluasi, dan Negosiasi Pemasok

## Mengapa bab ini penting
Seleksi pemasok dimulai dari kualifikasi legal, kapasitas, mutu, keamanan produk, layanan, dan kesehatan operasional. Gunakan weighted scorecard dengan bobot yang disepakati sebelum melihat hasil agar penilaian tidak diarahkan ke pemasok favorit. Negosiasi memetakan BATNA, reservation point, target, isu yang dapat ditukar, dan bukti pembanding. Harga perlu dibaca bersama termin, MOQ, fill rate, retur, lead time, dan dukungan promosi.

## Konsep dan keputusan inti
Seleksi pemasok dimulai dari kualifikasi legal, kapasitas, mutu, keamanan produk, layanan, dan kesehatan operasional. Gunakan weighted scorecard dengan bobot yang disepakati sebelum melihat hasil agar penilaian tidak diarahkan ke pemasok favorit. Negosiasi memetakan BATNA, reservation point, target, isu yang dapat ditukar, dan bukti pembanding. Harga perlu dibaca bersama termin, MOQ, fill rate, retur, lead time, dan dukungan promosi.

## Contoh terapan
Tiga pemasok menawarkan harga berbeda: A Rp9.800 dengan fill rate 92%; B Rp10.000 dengan fill rate 99%; C Rp9.600 tetapi lead time tidak stabil. Buat bobot harga 30%, layanan 30%, kualitas 25%, fleksibilitas 15%, lalu hitung skor setelah data tervalidasi.

## Prosedur kerja
1. Tetapkan tujuan keputusan, unit analisis, periode, dan pihak yang bertanggung jawab.
2. Kumpulkan data sumber; periksa tanggal, satuan, kelengkapan, dan status validasinya.
3. Petakan proses aktual dan titik kontrol; bedakan fakta, asumsi, dan estimasi.
4. Susun minimal dua alternatif; hitung konsekuensi biaya, layanan, kapasitas, dan risiko.
5. Pilih tindakan, tetapkan PIC, tenggat, bukti persetujuan, serta rencana eskalasi.
6. Evaluasi hasil terhadap baseline dan dokumentasikan pembelajaran.

## Contoh perhitungan dan interpretasi
Skor pemasok = Σ(bobot kriteria × skor kriteria). Pastikan semua skor berada pada skala yang sama dan bobot berjumlah 100%.
Gunakan angka ilustrasi hanya sebagai simulasi. Tunjukkan satuan, periode, sumber, dan asumsi; jangan menyimpulkan sebab-akibat dari satu KPI saja.

## Studi kasus
Tiga pemasok menawarkan harga berbeda: A Rp9.800 dengan fill rate 92%; B Rp10.000 dengan fill rate 99%; C Rp9.600 tetapi lead time tidak stabil. Buat bobot harga 30%, layanan 30%, kualitas 25%, fleksibilitas 15%, lalu hitung skor setelah data tervalidasi.

## Praktikum terarah
Buat scorecard dengan bobot total 100%; lakukan simulasi negosiasi buyer–sales; tulis konsesi yang diberikan dan imbal balik yang diterima.

## Latihan dan pembahasan
1. **Analisis kasus: Tiga pemasok menawarkan harga berbeda: A Rp9.800 dengan fill rate 92%; B Rp10.000 dengan fill rate 99%; C Rp9.600 tetapi lead time tidak stabil. Buat bobot harga 30%, layanan 30%, kualitas 25%, fleksibilitas 15%, lalu hitung skor setelah data tervalidasi. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.**
   - Kunci: Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip seleksi, evaluasi, dan negosiasi pemasok; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.
   - Pembahasan: Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya.
2. **Buat scorecard dengan bobot total 100%; lakukan simulasi negosiasi buyer–sales; tulis konsesi yang diberikan dan imbal balik yang diterima. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.**
   - Kunci: Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.
   - Pembahasan: Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit.
3. **Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Skor pemasok = Σ(bobot kriteria × skor kriteria). Pastikan semua skor berada pada skala yang sama dan bobot berjumlah 100%. Sebutkan sumber data dan keterbatasan interpretasinya.**
   - Kunci: Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.
   - Pembahasan: Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru.

## Risiko, etika, dan kontrol
Pastikan akses data sesuai kewenangan, bukti transaksi tidak diubah, barang berisiko dikarantina, konflik kepentingan diungkapkan, dan keputusan di luar batas otorisasi dieskalasikan. Catat siapa yang membuat, memeriksa, dan menyetujui keputusan.

## Refleksi profesional
Skor numerik tidak menggantikan syarat wajib seperti izin, keamanan produk, dan kepatuhan. Sebutkan asumsi yang paling rentan, siapa yang terdampak, dan kondisi yang mengharuskan rekomendasi ditinjau ulang.
', learning_objectives='["Menerangkan prinsip seleksi, evaluasi, dan negosiasi pemasok beserta istilah dan batas penerapannya.","Menganalisis kasus ritel pada bab 4 dengan data, asumsi, dan trade-off yang dinyatakan.","Menghasilkan artefak kerja seleksi, evaluasi, dan negosiasi pemasok dan mengevaluasinya memakai indikator yang relevan."]'::jsonb, exercises='[{"type":"diagnosis_kasus","prompt":"Analisis kasus: Tiga pemasok menawarkan harga berbeda: A Rp9.800 dengan fill rate 92%; B Rp10.000 dengan fill rate 99%; C Rp9.600 tetapi lead time tidak stabil. Buat bobot harga 30%, layanan 30%, kualitas 25%, fleksibilitas 15%, lalu hitung skor setelah data tervalidasi. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.","answer":"Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip seleksi, evaluasi, dan negosiasi pemasok; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.","explanation":"Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya."},{"type":"artefak_praktik","prompt":"Buat scorecard dengan bobot total 100%; lakukan simulasi negosiasi buyer–sales; tulis konsesi yang diberikan dan imbal balik yang diterima. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.","answer":"Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.","explanation":"Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit."},{"type":"interpretasi_indikator","prompt":"Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Skor pemasok = Σ(bobot kriteria × skor kriteria). Pastikan semua skor berada pada skala yang sama dan bobot berjumlah 100%. Sebutkan sumber data dan keterbatasan interpretasinya.","answer":"Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.","explanation":"Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru."}]'::jsonb, simulation='{"title":"Lab keputusan: Seleksi, Evaluasi, dan Negosiasi Pemasok","description":"Mahasiswa berperan sebagai buyer/planner ritel. Buat scorecard dengan bobot total 100%; lakukan simulasi negosiasi buyer–sales; tulis konsesi yang diberikan dan imbal balik yang diterima. Ubah satu asumsi, jalankan ulang skenario, dan bandingkan dampaknya pada layanan, biaya, stok, dan risiko.","inputs":["data SKU, permintaan, stok, dan pemasok sesuai kasus","kendala waktu, kapasitas, biaya, dan aturan mutu","target layanan serta toleransi risiko"],"outputs":["lembar keputusan dengan asumsi yang tercatat","artefak proses atau perhitungan yang dapat diperiksa","perbandingan KPI sebelum dan sesudah tindakan"]}'::jsonb, visualization='{"type":"process_flow","title":"Visual kerja: Seleksi, Evaluasi, dan Negosiasi Pemasok","caption":"Skor numerik tidak menggantikan syarat wajib seperti izin, keamanan produk, dan kepatuhan.","steps":["Alur shortlist → due diligence → sampel/audit → scorecard → negosiasi → kontrak → review kinerja."]}'::jsonb, case_study='{"title":"Kasus lapangan: Seleksi, Evaluasi, dan Negosiasi Pemasok","brief":"Tiga pemasok menawarkan harga berbeda: A Rp9.800 dengan fill rate 92%; B Rp10.000 dengan fill rate 99%; C Rp9.600 tetapi lead time tidak stabil. Buat bobot harga 30%, layanan 30%, kualitas 25%, fleksibilitas 15%, lalu hitung skor setelah data tervalidasi.","discussion_questions":["Data apa yang wajib diverifikasi sebelum keputusan dibuat?","Apa konsekuensi opsi utama terhadap pelanggan, biaya, dan pemasok?","Kontrol apa yang mencegah kesalahan atau penyalahgunaan proses?","KPI dan bukti apa yang menentukan apakah solusi berhasil?"]}'::jsonb, updated_at=now() where id='68a4ed06-133f-4a07-8ff7-3acc5f1d3b6c';
update retail_course_chapters set content='# Bab 5 — Purchase Order dan Kontrak Pembelian

## Mengapa bab ini penting
Purchase requisition menyatakan kebutuhan internal; purchase order (PO) menjadi instruksi pembelian yang disetujui; kontrak mengatur hak dan kewajiban yang lebih luas. PO harus mengunci SKU, spesifikasi, kuantitas, harga, pajak, lokasi, jadwal, toleransi, kemasan, dan referensi kontrak. Terapkan three-way match antara PO, bukti penerimaan, dan invoice sebelum pembayaran. Perubahan PO harus memiliki jejak persetujuan dan versi.

## Konsep dan keputusan inti
Purchase requisition menyatakan kebutuhan internal; purchase order (PO) menjadi instruksi pembelian yang disetujui; kontrak mengatur hak dan kewajiban yang lebih luas. PO harus mengunci SKU, spesifikasi, kuantitas, harga, pajak, lokasi, jadwal, toleransi, kemasan, dan referensi kontrak. Terapkan three-way match antara PO, bukti penerimaan, dan invoice sebelum pembayaran. Perubahan PO harus memiliki jejak persetujuan dan versi.

## Contoh terapan
PO 500 unit minyak goreng, tetapi pemasok mengirim 520 unit dan invoice menagih 520. Tanpa toleransi tertulis, penerimaan harus memisahkan kuantitas sesuai PO dan kelebihan; jangan otomatis menyetujui invoice.

## Prosedur kerja
1. Tetapkan tujuan keputusan, unit analisis, periode, dan pihak yang bertanggung jawab.
2. Kumpulkan data sumber; periksa tanggal, satuan, kelengkapan, dan status validasinya.
3. Petakan proses aktual dan titik kontrol; bedakan fakta, asumsi, dan estimasi.
4. Susun minimal dua alternatif; hitung konsekuensi biaya, layanan, kapasitas, dan risiko.
5. Pilih tindakan, tetapkan PIC, tenggat, bukti persetujuan, serta rencana eskalasi.
6. Evaluasi hasil terhadap baseline dan dokumentasikan pembelajaran.

## Contoh perhitungan dan interpretasi
Varians kuantitas = qty diterima − qty PO. Nilai invoice yang dapat dibayar harus merujuk qty diterima yang disetujui dan ketentuan kontrak.
Gunakan angka ilustrasi hanya sebagai simulasi. Tunjukkan satuan, periode, sumber, dan asumsi; jangan menyimpulkan sebab-akibat dari satu KPI saja.

## Studi kasus
PO 500 unit minyak goreng, tetapi pemasok mengirim 520 unit dan invoice menagih 520. Tanpa toleransi tertulis, penerimaan harus memisahkan kuantitas sesuai PO dan kelebihan; jangan otomatis menyetujui invoice.

## Praktikum terarah
Periksa PO contoh: cari ketidakjelasan UOM, harga, tanggal, dan lokasi. Susun checklist otorisasi dan simulasi three-way match saat kuantitas invoice berbeda dari penerimaan.

## Latihan dan pembahasan
1. **Analisis kasus: PO 500 unit minyak goreng, tetapi pemasok mengirim 520 unit dan invoice menagih 520. Tanpa toleransi tertulis, penerimaan harus memisahkan kuantitas sesuai PO dan kelebihan; jangan otomatis menyetujui invoice. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.**
   - Kunci: Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip purchase order dan kontrak pembelian; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.
   - Pembahasan: Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya.
2. **Periksa PO contoh: cari ketidakjelasan UOM, harga, tanggal, dan lokasi. Susun checklist otorisasi dan simulasi three-way match saat kuantitas invoice berbeda dari penerimaan. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.**
   - Kunci: Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.
   - Pembahasan: Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit.
3. **Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Varians kuantitas = qty diterima − qty PO. Nilai invoice yang dapat dibayar harus merujuk qty diterima yang disetujui dan ketentuan kontrak. Sebutkan sumber data dan keterbatasan interpretasinya.**
   - Kunci: Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.
   - Pembahasan: Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru.

## Risiko, etika, dan kontrol
Pastikan akses data sesuai kewenangan, bukti transaksi tidak diubah, barang berisiko dikarantina, konflik kepentingan diungkapkan, dan keputusan di luar batas otorisasi dieskalasikan. Catat siapa yang membuat, memeriksa, dan menyetujui keputusan.

## Refleksi profesional
Bedakan barang diterima fisik, barang diterima secara sistem, dan barang yang disetujui untuk dibayar. Sebutkan asumsi yang paling rentan, siapa yang terdampak, dan kondisi yang mengharuskan rekomendasi ditinjau ulang.
', learning_objectives='["Menerangkan prinsip purchase order dan kontrak pembelian beserta istilah dan batas penerapannya.","Menganalisis kasus ritel pada bab 5 dengan data, asumsi, dan trade-off yang dinyatakan.","Menghasilkan artefak kerja purchase order dan kontrak pembelian dan mengevaluasinya memakai indikator yang relevan."]'::jsonb, exercises='[{"type":"diagnosis_kasus","prompt":"Analisis kasus: PO 500 unit minyak goreng, tetapi pemasok mengirim 520 unit dan invoice menagih 520. Tanpa toleransi tertulis, penerimaan harus memisahkan kuantitas sesuai PO dan kelebihan; jangan otomatis menyetujui invoice. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.","answer":"Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip purchase order dan kontrak pembelian; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.","explanation":"Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya."},{"type":"artefak_praktik","prompt":"Periksa PO contoh: cari ketidakjelasan UOM, harga, tanggal, dan lokasi. Susun checklist otorisasi dan simulasi three-way match saat kuantitas invoice berbeda dari penerimaan. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.","answer":"Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.","explanation":"Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit."},{"type":"interpretasi_indikator","prompt":"Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Varians kuantitas = qty diterima − qty PO. Nilai invoice yang dapat dibayar harus merujuk qty diterima yang disetujui dan ketentuan kontrak. Sebutkan sumber data dan keterbatasan interpretasinya.","answer":"Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.","explanation":"Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru."}]'::jsonb, simulation='{"title":"Lab keputusan: Purchase Order dan Kontrak Pembelian","description":"Mahasiswa berperan sebagai buyer/planner ritel. Periksa PO contoh: cari ketidakjelasan UOM, harga, tanggal, dan lokasi. Susun checklist otorisasi dan simulasi three-way match saat kuantitas invoice berbeda dari penerimaan. Ubah satu asumsi, jalankan ulang skenario, dan bandingkan dampaknya pada layanan, biaya, stok, dan risiko.","inputs":["data SKU, permintaan, stok, dan pemasok sesuai kasus","kendala waktu, kapasitas, biaya, dan aturan mutu","target layanan serta toleransi risiko"],"outputs":["lembar keputusan dengan asumsi yang tercatat","artefak proses atau perhitungan yang dapat diperiksa","perbandingan KPI sebelum dan sesudah tindakan"]}'::jsonb, visualization='{"type":"process_flow","title":"Visual kerja: Purchase Order dan Kontrak Pembelian","caption":"Bedakan barang diterima fisik, barang diterima secara sistem, dan barang yang disetujui untuk dibayar.","steps":["Dokumen berurutan requisition → approval → PO → receiving report → invoice","garis kontrol three-way match sebelum payment."]}'::jsonb, case_study='{"title":"Kasus lapangan: Purchase Order dan Kontrak Pembelian","brief":"PO 500 unit minyak goreng, tetapi pemasok mengirim 520 unit dan invoice menagih 520. Tanpa toleransi tertulis, penerimaan harus memisahkan kuantitas sesuai PO dan kelebihan; jangan otomatis menyetujui invoice.","discussion_questions":["Data apa yang wajib diverifikasi sebelum keputusan dibuat?","Apa konsekuensi opsi utama terhadap pelanggan, biaya, dan pemasok?","Kontrol apa yang mencegah kesalahan atau penyalahgunaan proses?","KPI dan bukti apa yang menentukan apakah solusi berhasil?"]}'::jsonb, updated_at=now() where id='487864f1-1657-492b-8195-bd94c709d069';
update retail_course_chapters set content='# Bab 6 — Penerimaan, Inspeksi, dan Put-away

## Mengapa bab ini penting
Receiving mengubah kedatangan fisik menjadi persediaan yang dapat dipercaya. Cocokkan kendaraan, segel, PO, surat jalan, SKU, kuantitas, UOM, batch, dan tanggal kedaluwarsa. Inspeksi berbasis risiko: kemasan, suhu untuk produk dingin, kondisi, label, dan sampling mutu. Barang baik masuk lokasi; barang rusak/selisih dikarantina dengan bukti foto dan discrepancy report. Put-away harus mengutamakan lokasi sesuai kelas penyimpanan dan FEFO.

## Konsep dan keputusan inti
Receiving mengubah kedatangan fisik menjadi persediaan yang dapat dipercaya. Cocokkan kendaraan, segel, PO, surat jalan, SKU, kuantitas, UOM, batch, dan tanggal kedaluwarsa. Inspeksi berbasis risiko: kemasan, suhu untuk produk dingin, kondisi, label, dan sampling mutu. Barang baik masuk lokasi; barang rusak/selisih dikarantina dengan bukti foto dan discrepancy report. Put-away harus mengutamakan lokasi sesuai kelas penyimpanan dan FEFO.

## Contoh terapan
PO 100 botol susu UHT; datang 96 baik dan 4 penyok. Catat 96 diterima, 4 karantina/ditolak sesuai SOP, foto batch, dan ajukan klaim; jangan mencatat 100 unit available.

## Prosedur kerja
1. Tetapkan tujuan keputusan, unit analisis, periode, dan pihak yang bertanggung jawab.
2. Kumpulkan data sumber; periksa tanggal, satuan, kelengkapan, dan status validasinya.
3. Petakan proses aktual dan titik kontrol; bedakan fakta, asumsi, dan estimasi.
4. Susun minimal dua alternatif; hitung konsekuensi biaya, layanan, kapasitas, dan risiko.
5. Pilih tindakan, tetapkan PIC, tenggat, bukti persetujuan, serta rencana eskalasi.
6. Evaluasi hasil terhadap baseline dan dokumentasikan pembelajaran.

## Contoh perhitungan dan interpretasi
Receiving accuracy = baris penerimaan tanpa selisih / total baris diperiksa × 100%.
Gunakan angka ilustrasi hanya sebagai simulasi. Tunjukkan satuan, periode, sumber, dan asumsi; jangan menyimpulkan sebab-akibat dari satu KPI saja.

## Studi kasus
PO 100 botol susu UHT; datang 96 baik dan 4 penyok. Catat 96 diterima, 4 karantina/ditolak sesuai SOP, foto batch, dan ajukan klaim; jangan mencatat 100 unit available.

## Praktikum terarah
Rancang receiving checklist dan jalankan simulasi 3 kondisi: cocok, short shipment, serta damaged/expired. Buat discrepancy report lengkap.

## Latihan dan pembahasan
1. **Analisis kasus: PO 100 botol susu UHT; datang 96 baik dan 4 penyok. Catat 96 diterima, 4 karantina/ditolak sesuai SOP, foto batch, dan ajukan klaim; jangan mencatat 100 unit available. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.**
   - Kunci: Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip penerimaan, inspeksi, dan put-away; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.
   - Pembahasan: Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya.
2. **Rancang receiving checklist dan jalankan simulasi 3 kondisi: cocok, short shipment, serta damaged/expired. Buat discrepancy report lengkap. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.**
   - Kunci: Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.
   - Pembahasan: Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit.
3. **Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Receiving accuracy = baris penerimaan tanpa selisih / total baris diperiksa × 100%. Sebutkan sumber data dan keterbatasan interpretasinya.**
   - Kunci: Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.
   - Pembahasan: Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru.

## Risiko, etika, dan kontrol
Pastikan akses data sesuai kewenangan, bukti transaksi tidak diubah, barang berisiko dikarantina, konflik kepentingan diungkapkan, dan keputusan di luar batas otorisasi dieskalasikan. Catat siapa yang membuat, memeriksa, dan menyetujui keputusan.

## Refleksi profesional
Jangan mengubah stok tersedia sebelum inspeksi dan status penerimaan disahkan. Sebutkan asumsi yang paling rentan, siapa yang terdampak, dan kondisi yang mengharuskan rekomendasi ditinjau ulang.
', learning_objectives='["Menerangkan prinsip penerimaan, inspeksi, dan put-away beserta istilah dan batas penerapannya.","Menganalisis kasus ritel pada bab 6 dengan data, asumsi, dan trade-off yang dinyatakan.","Menghasilkan artefak kerja penerimaan, inspeksi, dan put-away dan mengevaluasinya memakai indikator yang relevan."]'::jsonb, exercises='[{"type":"diagnosis_kasus","prompt":"Analisis kasus: PO 100 botol susu UHT; datang 96 baik dan 4 penyok. Catat 96 diterima, 4 karantina/ditolak sesuai SOP, foto batch, dan ajukan klaim; jangan mencatat 100 unit available. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.","answer":"Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip penerimaan, inspeksi, dan put-away; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.","explanation":"Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya."},{"type":"artefak_praktik","prompt":"Rancang receiving checklist dan jalankan simulasi 3 kondisi: cocok, short shipment, serta damaged/expired. Buat discrepancy report lengkap. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.","answer":"Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.","explanation":"Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit."},{"type":"interpretasi_indikator","prompt":"Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Receiving accuracy = baris penerimaan tanpa selisih / total baris diperiksa × 100%. Sebutkan sumber data dan keterbatasan interpretasinya.","answer":"Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.","explanation":"Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru."}]'::jsonb, simulation='{"title":"Lab keputusan: Penerimaan, Inspeksi, dan Put-away","description":"Mahasiswa berperan sebagai buyer/planner ritel. Rancang receiving checklist dan jalankan simulasi 3 kondisi: cocok, short shipment, serta damaged/expired. Buat discrepancy report lengkap. Ubah satu asumsi, jalankan ulang skenario, dan bandingkan dampaknya pada layanan, biaya, stok, dan risiko.","inputs":["data SKU, permintaan, stok, dan pemasok sesuai kasus","kendala waktu, kapasitas, biaya, dan aturan mutu","target layanan serta toleransi risiko"],"outputs":["lembar keputusan dengan asumsi yang tercatat","artefak proses atau perhitungan yang dapat diperiksa","perbandingan KPI sebelum dan sesudah tindakan"]}'::jsonb, visualization='{"type":"process_flow","title":"Visual kerja: Penerimaan, Inspeksi, dan Put-away","caption":"Jangan mengubah stok tersedia sebelum inspeksi dan status penerimaan disahkan.","steps":["Dock → verifikasi dokumen → hitung/scan → inspeksi → karantina atau accepted → put-away → update stok."]}'::jsonb, case_study='{"title":"Kasus lapangan: Penerimaan, Inspeksi, dan Put-away","brief":"PO 100 botol susu UHT; datang 96 baik dan 4 penyok. Catat 96 diterima, 4 karantina/ditolak sesuai SOP, foto batch, dan ajukan klaim; jangan mencatat 100 unit available.","discussion_questions":["Data apa yang wajib diverifikasi sebelum keputusan dibuat?","Apa konsekuensi opsi utama terhadap pelanggan, biaya, dan pemasok?","Kontrol apa yang mencegah kesalahan atau penyalahgunaan proses?","KPI dan bukti apa yang menentukan apakah solusi berhasil?"]}'::jsonb, updated_at=now() where id='333dd301-16ef-439b-a0ea-c276913afc51';
update retail_course_chapters set content='# Bab 7 — Pergudangan dan Tata Letak Penyimpanan

## Mengapa bab ini penting
Desain gudang menyeimbangkan kapasitas, jarak tempuh picker, keselamatan, akses, dan karakter produk. Fast mover ditempatkan dekat area dispatch/picking; barang berat di level aman; bahan kimia dipisahkan; produk dingin mengikuti rantai suhu. Slotting ABC memakai frekuensi/volume gerak, bukan semata nilai rupiah. Tetapkan alamat lokasi, kapasitas maksimum, aturan replenishment pick-face, dan cycle count.

## Konsep dan keputusan inti
Desain gudang menyeimbangkan kapasitas, jarak tempuh picker, keselamatan, akses, dan karakter produk. Fast mover ditempatkan dekat area dispatch/picking; barang berat di level aman; bahan kimia dipisahkan; produk dingin mengikuti rantai suhu. Slotting ABC memakai frekuensi/volume gerak, bukan semata nilai rupiah. Tetapkan alamat lokasi, kapasitas maksimum, aturan replenishment pick-face, dan cycle count.

## Contoh terapan
Gudang 8×12 meter memiliki pintu penerimaan dan pengiriman di sisi berbeda. Air mineral berat, mi instan fast mover, dan deterjen cair harus ditempatkan sesuai frekuensi, berat, kompatibilitas, serta jalur aman.

## Prosedur kerja
1. Tetapkan tujuan keputusan, unit analisis, periode, dan pihak yang bertanggung jawab.
2. Kumpulkan data sumber; periksa tanggal, satuan, kelengkapan, dan status validasinya.
3. Petakan proses aktual dan titik kontrol; bedakan fakta, asumsi, dan estimasi.
4. Susun minimal dua alternatif; hitung konsekuensi biaya, layanan, kapasitas, dan risiko.
5. Pilih tindakan, tetapkan PIC, tenggat, bukti persetujuan, serta rencana eskalasi.
6. Evaluasi hasil terhadap baseline dan dokumentasikan pembelajaran.

## Contoh perhitungan dan interpretasi
Cube utilization = volume terpakai / kapasitas volume × 100%. Picking productivity = baris order selesai / jam kerja picker.
Gunakan angka ilustrasi hanya sebagai simulasi. Tunjukkan satuan, periode, sumber, dan asumsi; jangan menyimpulkan sebab-akibat dari satu KPI saja.

## Studi kasus
Gudang 8×12 meter memiliki pintu penerimaan dan pengiriman di sisi berbeda. Air mineral berat, mi instan fast mover, dan deterjen cair harus ditempatkan sesuai frekuensi, berat, kompatibilitas, serta jalur aman.

## Praktikum terarah
Buat denah zona receiving, quarantine, reserve, picking, cold storage, dan dispatch. Bandingkan jarak picking sebelum dan sesudah slotting.

## Latihan dan pembahasan
1. **Analisis kasus: Gudang 8×12 meter memiliki pintu penerimaan dan pengiriman di sisi berbeda. Air mineral berat, mi instan fast mover, dan deterjen cair harus ditempatkan sesuai frekuensi, berat, kompatibilitas, serta jalur aman. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.**
   - Kunci: Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip pergudangan dan tata letak penyimpanan; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.
   - Pembahasan: Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya.
2. **Buat denah zona receiving, quarantine, reserve, picking, cold storage, dan dispatch. Bandingkan jarak picking sebelum dan sesudah slotting. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.**
   - Kunci: Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.
   - Pembahasan: Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit.
3. **Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Cube utilization = volume terpakai / kapasitas volume × 100%. Picking productivity = baris order selesai / jam kerja picker. Sebutkan sumber data dan keterbatasan interpretasinya.**
   - Kunci: Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.
   - Pembahasan: Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru.

## Risiko, etika, dan kontrol
Pastikan akses data sesuai kewenangan, bukti transaksi tidak diubah, barang berisiko dikarantina, konflik kepentingan diungkapkan, dan keputusan di luar batas otorisasi dieskalasikan. Catat siapa yang membuat, memeriksa, dan menyetujui keputusan.

## Refleksi profesional
Kapasitas maksimum tidak boleh mengorbankan akses inspeksi, keselamatan, dan segregasi produk. Sebutkan asumsi yang paling rentan, siapa yang terdampak, dan kondisi yang mengharuskan rekomendasi ditinjau ulang.
', learning_objectives='["Menerangkan prinsip pergudangan dan tata letak penyimpanan beserta istilah dan batas penerapannya.","Menganalisis kasus ritel pada bab 7 dengan data, asumsi, dan trade-off yang dinyatakan.","Menghasilkan artefak kerja pergudangan dan tata letak penyimpanan dan mengevaluasinya memakai indikator yang relevan."]'::jsonb, exercises='[{"type":"diagnosis_kasus","prompt":"Analisis kasus: Gudang 8×12 meter memiliki pintu penerimaan dan pengiriman di sisi berbeda. Air mineral berat, mi instan fast mover, dan deterjen cair harus ditempatkan sesuai frekuensi, berat, kompatibilitas, serta jalur aman. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.","answer":"Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip pergudangan dan tata letak penyimpanan; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.","explanation":"Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya."},{"type":"artefak_praktik","prompt":"Buat denah zona receiving, quarantine, reserve, picking, cold storage, dan dispatch. Bandingkan jarak picking sebelum dan sesudah slotting. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.","answer":"Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.","explanation":"Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit."},{"type":"interpretasi_indikator","prompt":"Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Cube utilization = volume terpakai / kapasitas volume × 100%. Picking productivity = baris order selesai / jam kerja picker. Sebutkan sumber data dan keterbatasan interpretasinya.","answer":"Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.","explanation":"Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru."}]'::jsonb, simulation='{"title":"Lab keputusan: Pergudangan dan Tata Letak Penyimpanan","description":"Mahasiswa berperan sebagai buyer/planner ritel. Buat denah zona receiving, quarantine, reserve, picking, cold storage, dan dispatch. Bandingkan jarak picking sebelum dan sesudah slotting. Ubah satu asumsi, jalankan ulang skenario, dan bandingkan dampaknya pada layanan, biaya, stok, dan risiko.","inputs":["data SKU, permintaan, stok, dan pemasok sesuai kasus","kendala waktu, kapasitas, biaya, dan aturan mutu","target layanan serta toleransi risiko"],"outputs":["lembar keputusan dengan asumsi yang tercatat","artefak proses atau perhitungan yang dapat diperiksa","perbandingan KPI sebelum dan sesudah tindakan"]}'::jsonb, visualization='{"type":"process_flow","title":"Visual kerja: Pergudangan dan Tata Letak Penyimpanan","caption":"Kapasitas maksimum tidak boleh mengorbankan akses inspeksi, keselamatan, dan segregasi produk.","steps":["Denah blok gudang dengan panah arus satu arah, zona karantina, rak fast mover, dan jalur evakuasi."]}'::jsonb, case_study='{"title":"Kasus lapangan: Pergudangan dan Tata Letak Penyimpanan","brief":"Gudang 8×12 meter memiliki pintu penerimaan dan pengiriman di sisi berbeda. Air mineral berat, mi instan fast mover, dan deterjen cair harus ditempatkan sesuai frekuensi, berat, kompatibilitas, serta jalur aman.","discussion_questions":["Data apa yang wajib diverifikasi sebelum keputusan dibuat?","Apa konsekuensi opsi utama terhadap pelanggan, biaya, dan pemasok?","Kontrol apa yang mencegah kesalahan atau penyalahgunaan proses?","KPI dan bukti apa yang menentukan apakah solusi berhasil?"]}'::jsonb, updated_at=now() where id='5b2ca126-c585-4df2-98b9-5347743897b7';
update retail_course_chapters set content='# Bab 8 — Klasifikasi Stok dan Akurasi Persediaan

## Mengapa bab ini penting
ABC mengelompokkan SKU menurut kontribusi nilai pemakaian tahunan; XYZ mengelompokkan kestabilan permintaan. Kombinasi ABC–XYZ menentukan intensitas kontrol: AX perlu kontrol ketat dan forecast disiplin; CZ dapat memakai aturan sederhana namun tetap dipantau. Akurasi stok dipengaruhi transaksi tidak tercatat, salah scan, UOM, shrinkage, retur, dan lokasi salah. Cycle counting terjadwal menemukan selisih lebih dini daripada stock opname tahunan saja.

## Konsep dan keputusan inti
ABC mengelompokkan SKU menurut kontribusi nilai pemakaian tahunan; XYZ mengelompokkan kestabilan permintaan. Kombinasi ABC–XYZ menentukan intensitas kontrol: AX perlu kontrol ketat dan forecast disiplin; CZ dapat memakai aturan sederhana namun tetap dipantau. Akurasi stok dipengaruhi transaksi tidak tercatat, salah scan, UOM, shrinkage, retur, dan lokasi salah. Cycle counting terjadwal menemukan selisih lebih dini daripada stock opname tahunan saja.

## Contoh terapan
SKU A menyumbang 68% nilai pemakaian dari 12% item; SKU C menyumbang 7% nilai dari 55% item. Prioritaskan investigasi transaksi dan cycle count SKU A, tetapi jangan abaikan risiko operasional SKU C.

## Prosedur kerja
1. Tetapkan tujuan keputusan, unit analisis, periode, dan pihak yang bertanggung jawab.
2. Kumpulkan data sumber; periksa tanggal, satuan, kelengkapan, dan status validasinya.
3. Petakan proses aktual dan titik kontrol; bedakan fakta, asumsi, dan estimasi.
4. Susun minimal dua alternatif; hitung konsekuensi biaya, layanan, kapasitas, dan risiko.
5. Pilih tindakan, tetapkan PIC, tenggat, bukti persetujuan, serta rencana eskalasi.
6. Evaluasi hasil terhadap baseline dan dokumentasikan pembelajaran.

## Contoh perhitungan dan interpretasi
Nilai pemakaian tahunan = permintaan tahunan × biaya unit. Akurasi unit = 1 − |stok sistem − stok fisik| / max(stok sistem, stok fisik) (definisi alternatif harus dinyatakan).
Gunakan angka ilustrasi hanya sebagai simulasi. Tunjukkan satuan, periode, sumber, dan asumsi; jangan menyimpulkan sebab-akibat dari satu KPI saja.

## Studi kasus
SKU A menyumbang 68% nilai pemakaian dari 12% item; SKU C menyumbang 7% nilai dari 55% item. Prioritaskan investigasi transaksi dan cycle count SKU A, tetapi jangan abaikan risiko operasional SKU C.

## Praktikum terarah
Klasifikasikan 10 SKU berdasarkan nilai tahunan dan variasi permintaan; buat kalender cycle count berbeda untuk AX, BY, CZ; telusuri satu selisih stok hingga akar sebab.

## Latihan dan pembahasan
1. **Analisis kasus: SKU A menyumbang 68% nilai pemakaian dari 12% item; SKU C menyumbang 7% nilai dari 55% item. Prioritaskan investigasi transaksi dan cycle count SKU A, tetapi jangan abaikan risiko operasional SKU C. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.**
   - Kunci: Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip klasifikasi stok dan akurasi persediaan; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.
   - Pembahasan: Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya.
2. **Klasifikasikan 10 SKU berdasarkan nilai tahunan dan variasi permintaan; buat kalender cycle count berbeda untuk AX, BY, CZ; telusuri satu selisih stok hingga akar sebab. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.**
   - Kunci: Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.
   - Pembahasan: Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit.
3. **Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Nilai pemakaian tahunan = permintaan tahunan × biaya unit. Akurasi unit = 1 − |stok sistem − stok fisik| / max(stok sistem, stok fisik) (definisi alternatif harus dinyatakan). Sebutkan sumber data dan keterbatasan interpretasinya.**
   - Kunci: Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.
   - Pembahasan: Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru.

## Risiko, etika, dan kontrol
Pastikan akses data sesuai kewenangan, bukti transaksi tidak diubah, barang berisiko dikarantina, konflik kepentingan diungkapkan, dan keputusan di luar batas otorisasi dieskalasikan. Catat siapa yang membuat, memeriksa, dan menyetujui keputusan.

## Refleksi profesional
Klasifikasi adalah alat prioritas, bukan alasan membiarkan stok bernilai rendah tidak akurat. Sebutkan asumsi yang paling rentan, siapa yang terdampak, dan kondisi yang mengharuskan rekomendasi ditinjau ulang.
', learning_objectives='["Menerangkan prinsip klasifikasi stok dan akurasi persediaan beserta istilah dan batas penerapannya.","Menganalisis kasus ritel pada bab 8 dengan data, asumsi, dan trade-off yang dinyatakan.","Menghasilkan artefak kerja klasifikasi stok dan akurasi persediaan dan mengevaluasinya memakai indikator yang relevan."]'::jsonb, exercises='[{"type":"diagnosis_kasus","prompt":"Analisis kasus: SKU A menyumbang 68% nilai pemakaian dari 12% item; SKU C menyumbang 7% nilai dari 55% item. Prioritaskan investigasi transaksi dan cycle count SKU A, tetapi jangan abaikan risiko operasional SKU C. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.","answer":"Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip klasifikasi stok dan akurasi persediaan; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.","explanation":"Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya."},{"type":"artefak_praktik","prompt":"Klasifikasikan 10 SKU berdasarkan nilai tahunan dan variasi permintaan; buat kalender cycle count berbeda untuk AX, BY, CZ; telusuri satu selisih stok hingga akar sebab. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.","answer":"Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.","explanation":"Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit."},{"type":"interpretasi_indikator","prompt":"Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Nilai pemakaian tahunan = permintaan tahunan × biaya unit. Akurasi unit = 1 − |stok sistem − stok fisik| / max(stok sistem, stok fisik) (definisi alternatif harus dinyatakan). Sebutkan sumber data dan keterbatasan interpretasinya.","answer":"Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.","explanation":"Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru."}]'::jsonb, simulation='{"title":"Lab keputusan: Klasifikasi Stok dan Akurasi Persediaan","description":"Mahasiswa berperan sebagai buyer/planner ritel. Klasifikasikan 10 SKU berdasarkan nilai tahunan dan variasi permintaan; buat kalender cycle count berbeda untuk AX, BY, CZ; telusuri satu selisih stok hingga akar sebab. Ubah satu asumsi, jalankan ulang skenario, dan bandingkan dampaknya pada layanan, biaya, stok, dan risiko.","inputs":["data SKU, permintaan, stok, dan pemasok sesuai kasus","kendala waktu, kapasitas, biaya, dan aturan mutu","target layanan serta toleransi risiko"],"outputs":["lembar keputusan dengan asumsi yang tercatat","artefak proses atau perhitungan yang dapat diperiksa","perbandingan KPI sebelum dan sesudah tindakan"]}'::jsonb, visualization='{"type":"process_flow","title":"Visual kerja: Klasifikasi Stok dan Akurasi Persediaan","caption":"Klasifikasi adalah alat prioritas, bukan alasan membiarkan stok bernilai rendah tidak akurat.","steps":["Matriks ABC–XYZ 3×3 dengan rekomendasi frekuensi review dan kontrol untuk tiap segmen."]}'::jsonb, case_study='{"title":"Kasus lapangan: Klasifikasi Stok dan Akurasi Persediaan","brief":"SKU A menyumbang 68% nilai pemakaian dari 12% item; SKU C menyumbang 7% nilai dari 55% item. Prioritaskan investigasi transaksi dan cycle count SKU A, tetapi jangan abaikan risiko operasional SKU C.","discussion_questions":["Data apa yang wajib diverifikasi sebelum keputusan dibuat?","Apa konsekuensi opsi utama terhadap pelanggan, biaya, dan pemasok?","Kontrol apa yang mencegah kesalahan atau penyalahgunaan proses?","KPI dan bukti apa yang menentukan apakah solusi berhasil?"]}'::jsonb, updated_at=now() where id='bd1f3b6d-549c-4653-ae68-222c1bd12af0';
update retail_course_chapters set content='# Bab 9 — Safety Stock dan Reorder Point

## Mengapa bab ini penting
Safety stock melindungi ketidakpastian permintaan dan lead time; reorder point menentukan kapan pemesanan dipicu. Model sederhana SS = z × σd × √L berlaku bila variasi permintaan harian independen dan lead time relatif konstan. Jika permintaan dan lead time sama-sama bervariasi, gunakan model gabungan atau simulasi. Parameter z berasal dari target service level; semakin tinggi target, semakin besar buffer dan modal tertahan.

## Konsep dan keputusan inti
Safety stock melindungi ketidakpastian permintaan dan lead time; reorder point menentukan kapan pemesanan dipicu. Model sederhana SS = z × σd × √L berlaku bila variasi permintaan harian independen dan lead time relatif konstan. Jika permintaan dan lead time sama-sama bervariasi, gunakan model gabungan atau simulasi. Parameter z berasal dari target service level; semakin tinggi target, semakin besar buffer dan modal tertahan.

## Contoh terapan
Permintaan harian rata-rata 24 unit, simpangan baku 5, lead time 4 hari, z=1,65. SS ≈ 1,65×5×√4=16,5 dibulatkan 17. ROP = 24×4+17=113 unit, dengan asumsi lead time konstan.

## Prosedur kerja
1. Tetapkan tujuan keputusan, unit analisis, periode, dan pihak yang bertanggung jawab.
2. Kumpulkan data sumber; periksa tanggal, satuan, kelengkapan, dan status validasinya.
3. Petakan proses aktual dan titik kontrol; bedakan fakta, asumsi, dan estimasi.
4. Susun minimal dua alternatif; hitung konsekuensi biaya, layanan, kapasitas, dan risiko.
5. Pilih tindakan, tetapkan PIC, tenggat, bukti persetujuan, serta rencana eskalasi.
6. Evaluasi hasil terhadap baseline dan dokumentasikan pembelajaran.

## Contoh perhitungan dan interpretasi
ROP = rata-rata permintaan selama lead time + safety stock. Jika lead time konstan: SS = z × σd × √L.
Gunakan angka ilustrasi hanya sebagai simulasi. Tunjukkan satuan, periode, sumber, dan asumsi; jangan menyimpulkan sebab-akibat dari satu KPI saja.

## Studi kasus
Permintaan harian rata-rata 24 unit, simpangan baku 5, lead time 4 hari, z=1,65. SS ≈ 1,65×5×√4=16,5 dibulatkan 17. ROP = 24×4+17=113 unit, dengan asumsi lead time konstan.

## Praktikum terarah
Hitung SS dan ROP untuk SKU minuman; ubah target service level dan lihat dampak pada stok pengaman serta risiko stockout.

## Latihan dan pembahasan
1. **Analisis kasus: Permintaan harian rata-rata 24 unit, simpangan baku 5, lead time 4 hari, z=1,65. SS ≈ 1,65×5×√4=16,5 dibulatkan 17. ROP = 24×4+17=113 unit, dengan asumsi lead time konstan. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.**
   - Kunci: Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip safety stock dan reorder point; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.
   - Pembahasan: Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya.
2. **Hitung SS dan ROP untuk SKU minuman; ubah target service level dan lihat dampak pada stok pengaman serta risiko stockout. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.**
   - Kunci: Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.
   - Pembahasan: Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit.
3. **Jelaskan cara menggunakan indikator berikut pada kasus bab ini: ROP = rata-rata permintaan selama lead time + safety stock. Jika lead time konstan: SS = z × σd × √L. Sebutkan sumber data dan keterbatasan interpretasinya.**
   - Kunci: Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.
   - Pembahasan: Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru.

## Risiko, etika, dan kontrol
Pastikan akses data sesuai kewenangan, bukti transaksi tidak diubah, barang berisiko dikarantina, konflik kepentingan diungkapkan, dan keputusan di luar batas otorisasi dieskalasikan. Catat siapa yang membuat, memeriksa, dan menyetujui keputusan.

## Refleksi profesional
Nyatakan asumsi distribusi, periode data, satuan, dan pembulatan; jangan menerapkan rumus tanpa memeriksa pola data. Sebutkan asumsi yang paling rentan, siapa yang terdampak, dan kondisi yang mengharuskan rekomendasi ditinjau ulang.
', learning_objectives='["Menerangkan prinsip safety stock dan reorder point beserta istilah dan batas penerapannya.","Menganalisis kasus ritel pada bab 9 dengan data, asumsi, dan trade-off yang dinyatakan.","Menghasilkan artefak kerja safety stock dan reorder point dan mengevaluasinya memakai indikator yang relevan."]'::jsonb, exercises='[{"type":"diagnosis_kasus","prompt":"Analisis kasus: Permintaan harian rata-rata 24 unit, simpangan baku 5, lead time 4 hari, z=1,65. SS ≈ 1,65×5×√4=16,5 dibulatkan 17. ROP = 24×4+17=113 unit, dengan asumsi lead time konstan. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.","answer":"Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip safety stock dan reorder point; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.","explanation":"Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya."},{"type":"artefak_praktik","prompt":"Hitung SS dan ROP untuk SKU minuman; ubah target service level dan lihat dampak pada stok pengaman serta risiko stockout. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.","answer":"Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.","explanation":"Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit."},{"type":"interpretasi_indikator","prompt":"Jelaskan cara menggunakan indikator berikut pada kasus bab ini: ROP = rata-rata permintaan selama lead time + safety stock. Jika lead time konstan: SS = z × σd × √L. Sebutkan sumber data dan keterbatasan interpretasinya.","answer":"Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.","explanation":"Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru."}]'::jsonb, simulation='{"title":"Lab keputusan: Safety Stock dan Reorder Point","description":"Mahasiswa berperan sebagai buyer/planner ritel. Hitung SS dan ROP untuk SKU minuman; ubah target service level dan lihat dampak pada stok pengaman serta risiko stockout. Ubah satu asumsi, jalankan ulang skenario, dan bandingkan dampaknya pada layanan, biaya, stok, dan risiko.","inputs":["data SKU, permintaan, stok, dan pemasok sesuai kasus","kendala waktu, kapasitas, biaya, dan aturan mutu","target layanan serta toleransi risiko"],"outputs":["lembar keputusan dengan asumsi yang tercatat","artefak proses atau perhitungan yang dapat diperiksa","perbandingan KPI sebelum dan sesudah tindakan"]}'::jsonb, visualization='{"type":"process_flow","title":"Visual kerja: Safety Stock dan Reorder Point","caption":"Nyatakan asumsi distribusi, periode data, satuan, dan pembulatan; jangan menerapkan rumus tanpa memeriksa pola data.","steps":["Slider target service level mengubah z, safety stock, dan garis ROP pada kurva stok berjalan."]}'::jsonb, case_study='{"title":"Kasus lapangan: Safety Stock dan Reorder Point","brief":"Permintaan harian rata-rata 24 unit, simpangan baku 5, lead time 4 hari, z=1,65. SS ≈ 1,65×5×√4=16,5 dibulatkan 17. ROP = 24×4+17=113 unit, dengan asumsi lead time konstan.","discussion_questions":["Data apa yang wajib diverifikasi sebelum keputusan dibuat?","Apa konsekuensi opsi utama terhadap pelanggan, biaya, dan pemasok?","Kontrol apa yang mencegah kesalahan atau penyalahgunaan proses?","KPI dan bukti apa yang menentukan apakah solusi berhasil?"]}'::jsonb, updated_at=now() where id='2b0c2f21-b97f-40f5-9df9-b8299ae4809f';
update retail_course_chapters set content='# Bab 10 — Replenishment dan Alokasi Antar Cabang

## Mengapa bab ini penting
Replenishment mengisi kembali stok berdasarkan kebutuhan dan kebijakan persediaan; allocation membagi stok terbatas antar lokasi. Gunakan available-to-promise, stok on-hand, inbound, committed, forecast, display minimum, dan kapasitas. Alokasi tidak boleh hanya berdasarkan penjualan historis: pertimbangkan potensi toko, hari promosi, umur produk, dan tingkat layanan. Transfer antarcabang perlu biaya, waktu, dan persetujuan yang tercatat.

## Konsep dan keputusan inti
Replenishment mengisi kembali stok berdasarkan kebutuhan dan kebijakan persediaan; allocation membagi stok terbatas antar lokasi. Gunakan available-to-promise, stok on-hand, inbound, committed, forecast, display minimum, dan kapasitas. Alokasi tidak boleh hanya berdasarkan penjualan historis: pertimbangkan potensi toko, hari promosi, umur produk, dan tingkat layanan. Transfer antarcabang perlu biaya, waktu, dan persetujuan yang tercatat.

## Contoh terapan
DC memiliki 240 unit, kebutuhan cabang A 100, B 80, C 120. Stok tidak cukup 60 unit. Alokasikan dengan mempertimbangkan penjualan, stok saat ini, promosi, dan criticality; jelaskan siapa menerima pengurangan dan mengapa.

## Prosedur kerja
1. Tetapkan tujuan keputusan, unit analisis, periode, dan pihak yang bertanggung jawab.
2. Kumpulkan data sumber; periksa tanggal, satuan, kelengkapan, dan status validasinya.
3. Petakan proses aktual dan titik kontrol; bedakan fakta, asumsi, dan estimasi.
4. Susun minimal dua alternatif; hitung konsekuensi biaya, layanan, kapasitas, dan risiko.
5. Pilih tindakan, tetapkan PIC, tenggat, bukti persetujuan, serta rencana eskalasi.
6. Evaluasi hasil terhadap baseline dan dokumentasikan pembelajaran.

## Contoh perhitungan dan interpretasi
Days of cover = stok tersedia / rata-rata permintaan harian. Net requirement = target stok − (on hand + inbound terkonfirmasi − committed).
Gunakan angka ilustrasi hanya sebagai simulasi. Tunjukkan satuan, periode, sumber, dan asumsi; jangan menyimpulkan sebab-akibat dari satu KPI saja.

## Studi kasus
DC memiliki 240 unit, kebutuhan cabang A 100, B 80, C 120. Stok tidak cukup 60 unit. Alokasikan dengan mempertimbangkan penjualan, stok saat ini, promosi, dan criticality; jelaskan siapa menerima pengurangan dan mengapa.

## Praktikum terarah
Buat allocation worksheet tiga cabang; simulasikan stok DC terbatas; bandingkan alokasi proporsional dengan alokasi berbasis days of cover.

## Latihan dan pembahasan
1. **Analisis kasus: DC memiliki 240 unit, kebutuhan cabang A 100, B 80, C 120. Stok tidak cukup 60 unit. Alokasikan dengan mempertimbangkan penjualan, stok saat ini, promosi, dan criticality; jelaskan siapa menerima pengurangan dan mengapa. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.**
   - Kunci: Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip replenishment dan alokasi antar cabang; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.
   - Pembahasan: Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya.
2. **Buat allocation worksheet tiga cabang; simulasikan stok DC terbatas; bandingkan alokasi proporsional dengan alokasi berbasis days of cover. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.**
   - Kunci: Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.
   - Pembahasan: Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit.
3. **Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Days of cover = stok tersedia / rata-rata permintaan harian. Net requirement = target stok − (on hand + inbound terkonfirmasi − committed). Sebutkan sumber data dan keterbatasan interpretasinya.**
   - Kunci: Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.
   - Pembahasan: Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru.

## Risiko, etika, dan kontrol
Pastikan akses data sesuai kewenangan, bukti transaksi tidak diubah, barang berisiko dikarantina, konflik kepentingan diungkapkan, dan keputusan di luar batas otorisasi dieskalasikan. Catat siapa yang membuat, memeriksa, dan menyetujui keputusan.

## Refleksi profesional
Jangan mengalokasikan inbound yang belum dikonfirmasi sebagai stok pasti. Sebutkan asumsi yang paling rentan, siapa yang terdampak, dan kondisi yang mengharuskan rekomendasi ditinjau ulang.
', learning_objectives='["Menerangkan prinsip replenishment dan alokasi antar cabang beserta istilah dan batas penerapannya.","Menganalisis kasus ritel pada bab 10 dengan data, asumsi, dan trade-off yang dinyatakan.","Menghasilkan artefak kerja replenishment dan alokasi antar cabang dan mengevaluasinya memakai indikator yang relevan."]'::jsonb, exercises='[{"type":"diagnosis_kasus","prompt":"Analisis kasus: DC memiliki 240 unit, kebutuhan cabang A 100, B 80, C 120. Stok tidak cukup 60 unit. Alokasikan dengan mempertimbangkan penjualan, stok saat ini, promosi, dan criticality; jelaskan siapa menerima pengurangan dan mengapa. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.","answer":"Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip replenishment dan alokasi antar cabang; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.","explanation":"Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya."},{"type":"artefak_praktik","prompt":"Buat allocation worksheet tiga cabang; simulasikan stok DC terbatas; bandingkan alokasi proporsional dengan alokasi berbasis days of cover. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.","answer":"Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.","explanation":"Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit."},{"type":"interpretasi_indikator","prompt":"Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Days of cover = stok tersedia / rata-rata permintaan harian. Net requirement = target stok − (on hand + inbound terkonfirmasi − committed). Sebutkan sumber data dan keterbatasan interpretasinya.","answer":"Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.","explanation":"Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru."}]'::jsonb, simulation='{"title":"Lab keputusan: Replenishment dan Alokasi Antar Cabang","description":"Mahasiswa berperan sebagai buyer/planner ritel. Buat allocation worksheet tiga cabang; simulasikan stok DC terbatas; bandingkan alokasi proporsional dengan alokasi berbasis days of cover. Ubah satu asumsi, jalankan ulang skenario, dan bandingkan dampaknya pada layanan, biaya, stok, dan risiko.","inputs":["data SKU, permintaan, stok, dan pemasok sesuai kasus","kendala waktu, kapasitas, biaya, dan aturan mutu","target layanan serta toleransi risiko"],"outputs":["lembar keputusan dengan asumsi yang tercatat","artefak proses atau perhitungan yang dapat diperiksa","perbandingan KPI sebelum dan sesudah tindakan"]}'::jsonb, visualization='{"type":"process_flow","title":"Visual kerja: Replenishment dan Alokasi Antar Cabang","caption":"Jangan mengalokasikan inbound yang belum dikonfirmasi sebagai stok pasti.","steps":["Papan alokasi DC→tiga cabang dengan stok, days of cover, prioritas, dan status pengiriman."]}'::jsonb, case_study='{"title":"Kasus lapangan: Replenishment dan Alokasi Antar Cabang","brief":"DC memiliki 240 unit, kebutuhan cabang A 100, B 80, C 120. Stok tidak cukup 60 unit. Alokasikan dengan mempertimbangkan penjualan, stok saat ini, promosi, dan criticality; jelaskan siapa menerima pengurangan dan mengapa.","discussion_questions":["Data apa yang wajib diverifikasi sebelum keputusan dibuat?","Apa konsekuensi opsi utama terhadap pelanggan, biaya, dan pemasok?","Kontrol apa yang mencegah kesalahan atau penyalahgunaan proses?","KPI dan bukti apa yang menentukan apakah solusi berhasil?"]}'::jsonb, updated_at=now() where id='eccdaa4c-77d5-4b07-9215-87fb7c36faa0';
update retail_course_chapters set content='# Bab 11 — Transportasi, Distribusi, dan Last Mile

## Mengapa bab ini penting
Transport planning menggabungkan konsolidasi muatan, kapasitas kendaraan, rute, jendela penerimaan, biaya, dan ketepatan waktu. Full truckload cocok untuk volume besar; less-than-truckload mengonsolidasikan muatan. Last mile perlu mempertimbangkan akses toko, kemacetan, batas bongkar, dan proof of delivery. Evaluasi biaya per drop bersama OTIF, kerusakan, utilisasi, dan emisi; tarif murah belum tentu ekonomis bila gagal layanan.

## Konsep dan keputusan inti
Transport planning menggabungkan konsolidasi muatan, kapasitas kendaraan, rute, jendela penerimaan, biaya, dan ketepatan waktu. Full truckload cocok untuk volume besar; less-than-truckload mengonsolidasikan muatan. Last mile perlu mempertimbangkan akses toko, kemacetan, batas bongkar, dan proof of delivery. Evaluasi biaya per drop bersama OTIF, kerusakan, utilisasi, dan emisi; tarif murah belum tentu ekonomis bila gagal layanan.

## Contoh terapan
Tiga toko memerlukan 18, 12, dan 10 roll cage. Truk kapasitas 35; toko memiliki jendela penerimaan berbeda. Buat urutan rute dan tentukan apakah satu perjalanan atau dua trip memberi biaya dan risiko lebih rendah.

## Prosedur kerja
1. Tetapkan tujuan keputusan, unit analisis, periode, dan pihak yang bertanggung jawab.
2. Kumpulkan data sumber; periksa tanggal, satuan, kelengkapan, dan status validasinya.
3. Petakan proses aktual dan titik kontrol; bedakan fakta, asumsi, dan estimasi.
4. Susun minimal dua alternatif; hitung konsekuensi biaya, layanan, kapasitas, dan risiko.
5. Pilih tindakan, tetapkan PIC, tenggat, bukti persetujuan, serta rencana eskalasi.
6. Evaluasi hasil terhadap baseline dan dokumentasikan pembelajaran.

## Contoh perhitungan dan interpretasi
Utilisasi kendaraan = volume/muatan terpakai / kapasitas efektif × 100%. OTIF = pengiriman tepat waktu dan lengkap / total pengiriman × 100%.
Gunakan angka ilustrasi hanya sebagai simulasi. Tunjukkan satuan, periode, sumber, dan asumsi; jangan menyimpulkan sebab-akibat dari satu KPI saja.

## Studi kasus
Tiga toko memerlukan 18, 12, dan 10 roll cage. Truk kapasitas 35; toko memiliki jendela penerimaan berbeda. Buat urutan rute dan tentukan apakah satu perjalanan atau dua trip memberi biaya dan risiko lebih rendah.

## Praktikum terarah
Susun route sheet dengan kapasitas, waktu tempuh, jendela toko, dan bukti serah terima; uji skenario keterlambatan 45 menit.

## Latihan dan pembahasan
1. **Analisis kasus: Tiga toko memerlukan 18, 12, dan 10 roll cage. Truk kapasitas 35; toko memiliki jendela penerimaan berbeda. Buat urutan rute dan tentukan apakah satu perjalanan atau dua trip memberi biaya dan risiko lebih rendah. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.**
   - Kunci: Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip transportasi, distribusi, dan last mile; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.
   - Pembahasan: Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya.
2. **Susun route sheet dengan kapasitas, waktu tempuh, jendela toko, dan bukti serah terima; uji skenario keterlambatan 45 menit. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.**
   - Kunci: Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.
   - Pembahasan: Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit.
3. **Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Utilisasi kendaraan = volume/muatan terpakai / kapasitas efektif × 100%. OTIF = pengiriman tepat waktu dan lengkap / total pengiriman × 100%. Sebutkan sumber data dan keterbatasan interpretasinya.**
   - Kunci: Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.
   - Pembahasan: Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru.

## Risiko, etika, dan kontrol
Pastikan akses data sesuai kewenangan, bukti transaksi tidak diubah, barang berisiko dikarantina, konflik kepentingan diungkapkan, dan keputusan di luar batas otorisasi dieskalasikan. Catat siapa yang membuat, memeriksa, dan menyetujui keputusan.

## Refleksi profesional
Kapasitas efektif memperhitungkan berat, volume, keamanan muatan, dan batas kendaraan. Sebutkan asumsi yang paling rentan, siapa yang terdampak, dan kondisi yang mengharuskan rekomendasi ditinjau ulang.
', learning_objectives='["Menerangkan prinsip transportasi, distribusi, dan last mile beserta istilah dan batas penerapannya.","Menganalisis kasus ritel pada bab 11 dengan data, asumsi, dan trade-off yang dinyatakan.","Menghasilkan artefak kerja transportasi, distribusi, dan last mile dan mengevaluasinya memakai indikator yang relevan."]'::jsonb, exercises='[{"type":"diagnosis_kasus","prompt":"Analisis kasus: Tiga toko memerlukan 18, 12, dan 10 roll cage. Truk kapasitas 35; toko memiliki jendela penerimaan berbeda. Buat urutan rute dan tentukan apakah satu perjalanan atau dua trip memberi biaya dan risiko lebih rendah. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.","answer":"Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip transportasi, distribusi, dan last mile; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.","explanation":"Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya."},{"type":"artefak_praktik","prompt":"Susun route sheet dengan kapasitas, waktu tempuh, jendela toko, dan bukti serah terima; uji skenario keterlambatan 45 menit. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.","answer":"Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.","explanation":"Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit."},{"type":"interpretasi_indikator","prompt":"Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Utilisasi kendaraan = volume/muatan terpakai / kapasitas efektif × 100%. OTIF = pengiriman tepat waktu dan lengkap / total pengiriman × 100%. Sebutkan sumber data dan keterbatasan interpretasinya.","answer":"Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.","explanation":"Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru."}]'::jsonb, simulation='{"title":"Lab keputusan: Transportasi, Distribusi, dan Last Mile","description":"Mahasiswa berperan sebagai buyer/planner ritel. Susun route sheet dengan kapasitas, waktu tempuh, jendela toko, dan bukti serah terima; uji skenario keterlambatan 45 menit. Ubah satu asumsi, jalankan ulang skenario, dan bandingkan dampaknya pada layanan, biaya, stok, dan risiko.","inputs":["data SKU, permintaan, stok, dan pemasok sesuai kasus","kendala waktu, kapasitas, biaya, dan aturan mutu","target layanan serta toleransi risiko"],"outputs":["lembar keputusan dengan asumsi yang tercatat","artefak proses atau perhitungan yang dapat diperiksa","perbandingan KPI sebelum dan sesudah tindakan"]}'::jsonb, visualization='{"type":"process_flow","title":"Visual kerja: Transportasi, Distribusi, dan Last Mile","caption":"Kapasitas efektif memperhitungkan berat, volume, keamanan muatan, dan batas kendaraan.","steps":["Diagram rute DC–toko dengan kapasitas kendaraan, time window, dan checkpoint proof of delivery."]}'::jsonb, case_study='{"title":"Kasus lapangan: Transportasi, Distribusi, dan Last Mile","brief":"Tiga toko memerlukan 18, 12, dan 10 roll cage. Truk kapasitas 35; toko memiliki jendela penerimaan berbeda. Buat urutan rute dan tentukan apakah satu perjalanan atau dua trip memberi biaya dan risiko lebih rendah.","discussion_questions":["Data apa yang wajib diverifikasi sebelum keputusan dibuat?","Apa konsekuensi opsi utama terhadap pelanggan, biaya, dan pemasok?","Kontrol apa yang mencegah kesalahan atau penyalahgunaan proses?","KPI dan bukti apa yang menentukan apakah solusi berhasil?"]}'::jsonb, updated_at=now() where id='7891a567-f1cb-4d07-8892-50c99f3e56ba';
update retail_course_chapters set content='# Bab 12 — Ekspor Impor dan Dokumen Perdagangan

## Mengapa bab ini penting
Pengadaan lintas negara menambah lapisan kepatuhan, mata uang, klasifikasi barang, bea masuk, pajak, inspeksi, dan risiko transit. Dokumen umum meliputi purchase contract, commercial invoice, packing list, bill of lading/air waybill, certificate of origin, serta dokumen perizinan sesuai komoditas. Incoterms membagi biaya, risiko, dan tanggung jawab penjual–pembeli; Incoterms tidak otomatis mengatur kepemilikan atau cara pembayaran. Verifikasi HS code dan aturan terkini kepada otoritas/bea cukai atau PPJK.

## Konsep dan keputusan inti
Pengadaan lintas negara menambah lapisan kepatuhan, mata uang, klasifikasi barang, bea masuk, pajak, inspeksi, dan risiko transit. Dokumen umum meliputi purchase contract, commercial invoice, packing list, bill of lading/air waybill, certificate of origin, serta dokumen perizinan sesuai komoditas. Incoterms membagi biaya, risiko, dan tanggung jawab penjual–pembeli; Incoterms tidak otomatis mengatur kepemilikan atau cara pembayaran. Verifikasi HS code dan aturan terkini kepada otoritas/bea cukai atau PPJK.

## Contoh terapan
Produk rak impor bernilai USD 8.000; kurs anggaran Rp15.800/USD, freight dan asuransi terpisah. Susun landed-cost worksheet dan daftar dokumen; jangan menyimpulkan bea masuk tanpa HS code dan tarif yang terverifikasi.

## Prosedur kerja
1. Tetapkan tujuan keputusan, unit analisis, periode, dan pihak yang bertanggung jawab.
2. Kumpulkan data sumber; periksa tanggal, satuan, kelengkapan, dan status validasinya.
3. Petakan proses aktual dan titik kontrol; bedakan fakta, asumsi, dan estimasi.
4. Susun minimal dua alternatif; hitung konsekuensi biaya, layanan, kapasitas, dan risiko.
5. Pilih tindakan, tetapkan PIC, tenggat, bukti persetujuan, serta rencana eskalasi.
6. Evaluasi hasil terhadap baseline dan dokumentasikan pembelajaran.

## Contoh perhitungan dan interpretasi
Landed cost/unit = (harga barang + freight + asuransi + bea/pajak + handling + biaya terkait) / unit layak jual.
Gunakan angka ilustrasi hanya sebagai simulasi. Tunjukkan satuan, periode, sumber, dan asumsi; jangan menyimpulkan sebab-akibat dari satu KPI saja.

## Studi kasus
Produk rak impor bernilai USD 8.000; kurs anggaran Rp15.800/USD, freight dan asuransi terpisah. Susun landed-cost worksheet dan daftar dokumen; jangan menyimpulkan bea masuk tanpa HS code dan tarif yang terverifikasi.

## Praktikum terarah
Cocokkan invoice dengan packing list dan bill of lading; identifikasi selisih jumlah/berat; buat checklist dokumen sebelum customs clearance.

## Latihan dan pembahasan
1. **Analisis kasus: Produk rak impor bernilai USD 8.000; kurs anggaran Rp15.800/USD, freight dan asuransi terpisah. Susun landed-cost worksheet dan daftar dokumen; jangan menyimpulkan bea masuk tanpa HS code dan tarif yang terverifikasi. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.**
   - Kunci: Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip ekspor impor dan dokumen perdagangan; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.
   - Pembahasan: Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya.
2. **Cocokkan invoice dengan packing list dan bill of lading; identifikasi selisih jumlah/berat; buat checklist dokumen sebelum customs clearance. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.**
   - Kunci: Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.
   - Pembahasan: Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit.
3. **Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Landed cost/unit = (harga barang + freight + asuransi + bea/pajak + handling + biaya terkait) / unit layak jual. Sebutkan sumber data dan keterbatasan interpretasinya.**
   - Kunci: Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.
   - Pembahasan: Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru.

## Risiko, etika, dan kontrol
Pastikan akses data sesuai kewenangan, bukti transaksi tidak diubah, barang berisiko dikarantina, konflik kepentingan diungkapkan, dan keputusan di luar batas otorisasi dieskalasikan. Catat siapa yang membuat, memeriksa, dan menyetujui keputusan.

## Refleksi profesional
Tarif dan perizinan berubah; gunakan sumber resmi pada tanggal transaksi dan jangan menebak HS code. Sebutkan asumsi yang paling rentan, siapa yang terdampak, dan kondisi yang mengharuskan rekomendasi ditinjau ulang.
', learning_objectives='["Menerangkan prinsip ekspor impor dan dokumen perdagangan beserta istilah dan batas penerapannya.","Menganalisis kasus ritel pada bab 12 dengan data, asumsi, dan trade-off yang dinyatakan.","Menghasilkan artefak kerja ekspor impor dan dokumen perdagangan dan mengevaluasinya memakai indikator yang relevan."]'::jsonb, exercises='[{"type":"diagnosis_kasus","prompt":"Analisis kasus: Produk rak impor bernilai USD 8.000; kurs anggaran Rp15.800/USD, freight dan asuransi terpisah. Susun landed-cost worksheet dan daftar dokumen; jangan menyimpulkan bea masuk tanpa HS code dan tarif yang terverifikasi. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.","answer":"Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip ekspor impor dan dokumen perdagangan; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.","explanation":"Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya."},{"type":"artefak_praktik","prompt":"Cocokkan invoice dengan packing list dan bill of lading; identifikasi selisih jumlah/berat; buat checklist dokumen sebelum customs clearance. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.","answer":"Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.","explanation":"Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit."},{"type":"interpretasi_indikator","prompt":"Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Landed cost/unit = (harga barang + freight + asuransi + bea/pajak + handling + biaya terkait) / unit layak jual. Sebutkan sumber data dan keterbatasan interpretasinya.","answer":"Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.","explanation":"Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru."}]'::jsonb, simulation='{"title":"Lab keputusan: Ekspor Impor dan Dokumen Perdagangan","description":"Mahasiswa berperan sebagai buyer/planner ritel. Cocokkan invoice dengan packing list dan bill of lading; identifikasi selisih jumlah/berat; buat checklist dokumen sebelum customs clearance. Ubah satu asumsi, jalankan ulang skenario, dan bandingkan dampaknya pada layanan, biaya, stok, dan risiko.","inputs":["data SKU, permintaan, stok, dan pemasok sesuai kasus","kendala waktu, kapasitas, biaya, dan aturan mutu","target layanan serta toleransi risiko"],"outputs":["lembar keputusan dengan asumsi yang tercatat","artefak proses atau perhitungan yang dapat diperiksa","perbandingan KPI sebelum dan sesudah tindakan"]}'::jsonb, visualization='{"type":"process_flow","title":"Visual kerja: Ekspor Impor dan Dokumen Perdagangan","caption":"Tarif dan perizinan berubah; gunakan sumber resmi pada tanggal transaksi dan jangan menebak HS code.","steps":["Swimlane eksportir–forwarder–carrier–importir–PPJK–bea cukai","dokumen dan titik pemeriksaan pada tiap tahap."]}'::jsonb, case_study='{"title":"Kasus lapangan: Ekspor Impor dan Dokumen Perdagangan","brief":"Produk rak impor bernilai USD 8.000; kurs anggaran Rp15.800/USD, freight dan asuransi terpisah. Susun landed-cost worksheet dan daftar dokumen; jangan menyimpulkan bea masuk tanpa HS code dan tarif yang terverifikasi.","discussion_questions":["Data apa yang wajib diverifikasi sebelum keputusan dibuat?","Apa konsekuensi opsi utama terhadap pelanggan, biaya, dan pemasok?","Kontrol apa yang mencegah kesalahan atau penyalahgunaan proses?","KPI dan bukti apa yang menentukan apakah solusi berhasil?"]}'::jsonb, updated_at=now() where id='40ff3498-0123-4946-9315-1946ae19d61d';
update retail_course_chapters set content='# Bab 13 — Retur, Reverse Logistics, dan Klaim

## Mengapa bab ini penting
Reverse logistics mengalirkan produk dari toko/pelanggan kembali ke titik pemeriksaan, pemasok, refurbish, recycle, atau disposal. Klasifikasikan alasan retur: cacat, salah kirim, recall, kedaluwarsa, kerusakan transit, atau komersial. Setiap unit memerlukan status disposition agar tidak kembali ke stok jual sebelum dinyatakan aman. Klaim pemasok harus didukung PO, bukti penerimaan, batch, foto, kuantitas, dan tenggat kontrak.

## Konsep dan keputusan inti
Reverse logistics mengalirkan produk dari toko/pelanggan kembali ke titik pemeriksaan, pemasok, refurbish, recycle, atau disposal. Klasifikasikan alasan retur: cacat, salah kirim, recall, kedaluwarsa, kerusakan transit, atau komersial. Setiap unit memerlukan status disposition agar tidak kembali ke stok jual sebelum dinyatakan aman. Klaim pemasok harus didukung PO, bukti penerimaan, batch, foto, kuantitas, dan tenggat kontrak.

## Contoh terapan
Toko menerima 12 unit minuman penyok dari batch yang sama; 4 sudah terjual dan 8 masih di rak. Isolasi stok, telusuri toko lain, simpan bukti, lalu putuskan retur/kredit sesuai prosedur dan keamanan produk.

## Prosedur kerja
1. Tetapkan tujuan keputusan, unit analisis, periode, dan pihak yang bertanggung jawab.
2. Kumpulkan data sumber; periksa tanggal, satuan, kelengkapan, dan status validasinya.
3. Petakan proses aktual dan titik kontrol; bedakan fakta, asumsi, dan estimasi.
4. Susun minimal dua alternatif; hitung konsekuensi biaya, layanan, kapasitas, dan risiko.
5. Pilih tindakan, tetapkan PIC, tenggat, bukti persetujuan, serta rencana eskalasi.
6. Evaluasi hasil terhadap baseline dan dokumentasikan pembelajaran.

## Contoh perhitungan dan interpretasi
Return rate = unit retur / unit terjual × 100%. Recovery rate = nilai yang dipulihkan / nilai barang retur × 100%.
Gunakan angka ilustrasi hanya sebagai simulasi. Tunjukkan satuan, periode, sumber, dan asumsi; jangan menyimpulkan sebab-akibat dari satu KPI saja.

## Studi kasus
Toko menerima 12 unit minuman penyok dari batch yang sama; 4 sudah terjual dan 8 masih di rak. Isolasi stok, telusuri toko lain, simpan bukti, lalu putuskan retur/kredit sesuai prosedur dan keamanan produk.

## Praktikum terarah
Buat RMA dan disposition tree untuk barang cacat, recall, salah kirim, dan barang layak jual yang dikembalikan pelanggan.

## Latihan dan pembahasan
1. **Analisis kasus: Toko menerima 12 unit minuman penyok dari batch yang sama; 4 sudah terjual dan 8 masih di rak. Isolasi stok, telusuri toko lain, simpan bukti, lalu putuskan retur/kredit sesuai prosedur dan keamanan produk. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.**
   - Kunci: Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip retur, reverse logistics, dan klaim; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.
   - Pembahasan: Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya.
2. **Buat RMA dan disposition tree untuk barang cacat, recall, salah kirim, dan barang layak jual yang dikembalikan pelanggan. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.**
   - Kunci: Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.
   - Pembahasan: Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit.
3. **Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Return rate = unit retur / unit terjual × 100%. Recovery rate = nilai yang dipulihkan / nilai barang retur × 100%. Sebutkan sumber data dan keterbatasan interpretasinya.**
   - Kunci: Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.
   - Pembahasan: Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru.

## Risiko, etika, dan kontrol
Pastikan akses data sesuai kewenangan, bukti transaksi tidak diubah, barang berisiko dikarantina, konflik kepentingan diungkapkan, dan keputusan di luar batas otorisasi dieskalasikan. Catat siapa yang membuat, memeriksa, dan menyetujui keputusan.

## Refleksi profesional
Keselamatan pelanggan mengalahkan target recovery; barang recall/berisiko harus dikarantina. Sebutkan asumsi yang paling rentan, siapa yang terdampak, dan kondisi yang mengharuskan rekomendasi ditinjau ulang.
', learning_objectives='["Menerangkan prinsip retur, reverse logistics, dan klaim beserta istilah dan batas penerapannya.","Menganalisis kasus ritel pada bab 13 dengan data, asumsi, dan trade-off yang dinyatakan.","Menghasilkan artefak kerja retur, reverse logistics, dan klaim dan mengevaluasinya memakai indikator yang relevan."]'::jsonb, exercises='[{"type":"diagnosis_kasus","prompt":"Analisis kasus: Toko menerima 12 unit minuman penyok dari batch yang sama; 4 sudah terjual dan 8 masih di rak. Isolasi stok, telusuri toko lain, simpan bukti, lalu putuskan retur/kredit sesuai prosedur dan keamanan produk. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.","answer":"Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip retur, reverse logistics, dan klaim; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.","explanation":"Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya."},{"type":"artefak_praktik","prompt":"Buat RMA dan disposition tree untuk barang cacat, recall, salah kirim, dan barang layak jual yang dikembalikan pelanggan. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.","answer":"Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.","explanation":"Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit."},{"type":"interpretasi_indikator","prompt":"Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Return rate = unit retur / unit terjual × 100%. Recovery rate = nilai yang dipulihkan / nilai barang retur × 100%. Sebutkan sumber data dan keterbatasan interpretasinya.","answer":"Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.","explanation":"Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru."}]'::jsonb, simulation='{"title":"Lab keputusan: Retur, Reverse Logistics, dan Klaim","description":"Mahasiswa berperan sebagai buyer/planner ritel. Buat RMA dan disposition tree untuk barang cacat, recall, salah kirim, dan barang layak jual yang dikembalikan pelanggan. Ubah satu asumsi, jalankan ulang skenario, dan bandingkan dampaknya pada layanan, biaya, stok, dan risiko.","inputs":["data SKU, permintaan, stok, dan pemasok sesuai kasus","kendala waktu, kapasitas, biaya, dan aturan mutu","target layanan serta toleransi risiko"],"outputs":["lembar keputusan dengan asumsi yang tercatat","artefak proses atau perhitungan yang dapat diperiksa","perbandingan KPI sebelum dan sesudah tindakan"]}'::jsonb, visualization='{"type":"process_flow","title":"Visual kerja: Retur, Reverse Logistics, dan Klaim","caption":"Keselamatan pelanggan mengalahkan target recovery; barang recall/berisiko harus dikarantina.","steps":["Decision tree inspeksi → restock, repair, return-to-vendor, recycle, atau dispose","sertakan approval dan bukti."]}'::jsonb, case_study='{"title":"Kasus lapangan: Retur, Reverse Logistics, dan Klaim","brief":"Toko menerima 12 unit minuman penyok dari batch yang sama; 4 sudah terjual dan 8 masih di rak. Isolasi stok, telusuri toko lain, simpan bukti, lalu putuskan retur/kredit sesuai prosedur dan keamanan produk.","discussion_questions":["Data apa yang wajib diverifikasi sebelum keputusan dibuat?","Apa konsekuensi opsi utama terhadap pelanggan, biaya, dan pemasok?","Kontrol apa yang mencegah kesalahan atau penyalahgunaan proses?","KPI dan bukti apa yang menentukan apakah solusi berhasil?"]}'::jsonb, updated_at=now() where id='b741afa9-52cb-4690-867a-105f1024d51f';
update retail_course_chapters set content='# Bab 14 — Risiko, Ketahanan, dan Kontinuitas Pasokan

## Mengapa bab ini penting
Supply risk mencakup single sourcing, gangguan produksi, bencana, geopolitik, kualitas, cyber, transportasi, dan kegagalan data. Petakan probabilitas dan dampak, tetapi lengkapi skor dengan kecepatan deteksi dan kemampuan pulih. Mitigasi dapat berupa dual sourcing, safety stock selektif, substitusi produk, kapasitas cadangan, visibility tier-2, dan business continuity plan. Diversifikasi harus mempertimbangkan biaya kualifikasi dan konsistensi mutu.

## Konsep dan keputusan inti
Supply risk mencakup single sourcing, gangguan produksi, bencana, geopolitik, kualitas, cyber, transportasi, dan kegagalan data. Petakan probabilitas dan dampak, tetapi lengkapi skor dengan kecepatan deteksi dan kemampuan pulih. Mitigasi dapat berupa dual sourcing, safety stock selektif, substitusi produk, kapasitas cadangan, visibility tier-2, dan business continuity plan. Diversifikasi harus mempertimbangkan biaya kualifikasi dan konsistensi mutu.

## Contoh terapan
Pemasok tunggal gula mengalami gangguan 10 hari menjelang Ramadan. Susun prioritas SKU, alternatif pemasok yang sudah dikualifikasi, substitusi yang aman, dan aturan komunikasi cabang.

## Prosedur kerja
1. Tetapkan tujuan keputusan, unit analisis, periode, dan pihak yang bertanggung jawab.
2. Kumpulkan data sumber; periksa tanggal, satuan, kelengkapan, dan status validasinya.
3. Petakan proses aktual dan titik kontrol; bedakan fakta, asumsi, dan estimasi.
4. Susun minimal dua alternatif; hitung konsekuensi biaya, layanan, kapasitas, dan risiko.
5. Pilih tindakan, tetapkan PIC, tenggat, bukti persetujuan, serta rencana eskalasi.
6. Evaluasi hasil terhadap baseline dan dokumentasikan pembelajaran.

## Contoh perhitungan dan interpretasi
Risk priority score sederhana = likelihood × impact; tuliskan skala dan jangan menganggap skor sebagai probabilitas pasti.
Gunakan angka ilustrasi hanya sebagai simulasi. Tunjukkan satuan, periode, sumber, dan asumsi; jangan menyimpulkan sebab-akibat dari satu KPI saja.

## Studi kasus
Pemasok tunggal gula mengalami gangguan 10 hari menjelang Ramadan. Susun prioritas SKU, alternatif pemasok yang sudah dikualifikasi, substitusi yang aman, dan aturan komunikasi cabang.

## Praktikum terarah
Buat risk register minimal lima risiko; tetapkan owner, trigger, mitigasi preventif, respons, dan recovery time objective.

## Latihan dan pembahasan
1. **Analisis kasus: Pemasok tunggal gula mengalami gangguan 10 hari menjelang Ramadan. Susun prioritas SKU, alternatif pemasok yang sudah dikualifikasi, substitusi yang aman, dan aturan komunikasi cabang. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.**
   - Kunci: Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip risiko, ketahanan, dan kontinuitas pasokan; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.
   - Pembahasan: Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya.
2. **Buat risk register minimal lima risiko; tetapkan owner, trigger, mitigasi preventif, respons, dan recovery time objective. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.**
   - Kunci: Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.
   - Pembahasan: Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit.
3. **Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Risk priority score sederhana = likelihood × impact; tuliskan skala dan jangan menganggap skor sebagai probabilitas pasti. Sebutkan sumber data dan keterbatasan interpretasinya.**
   - Kunci: Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.
   - Pembahasan: Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru.

## Risiko, etika, dan kontrol
Pastikan akses data sesuai kewenangan, bukti transaksi tidak diubah, barang berisiko dikarantina, konflik kepentingan diungkapkan, dan keputusan di luar batas otorisasi dieskalasikan. Catat siapa yang membuat, memeriksa, dan menyetujui keputusan.

## Refleksi profesional
Rencana kontinuitas harus diuji melalui tabletop exercise dan memiliki trigger aktivasi yang jelas. Sebutkan asumsi yang paling rentan, siapa yang terdampak, dan kondisi yang mengharuskan rekomendasi ditinjau ulang.
', learning_objectives='["Menerangkan prinsip risiko, ketahanan, dan kontinuitas pasokan beserta istilah dan batas penerapannya.","Menganalisis kasus ritel pada bab 14 dengan data, asumsi, dan trade-off yang dinyatakan.","Menghasilkan artefak kerja risiko, ketahanan, dan kontinuitas pasokan dan mengevaluasinya memakai indikator yang relevan."]'::jsonb, exercises='[{"type":"diagnosis_kasus","prompt":"Analisis kasus: Pemasok tunggal gula mengalami gangguan 10 hari menjelang Ramadan. Susun prioritas SKU, alternatif pemasok yang sudah dikualifikasi, substitusi yang aman, dan aturan komunikasi cabang. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.","answer":"Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip risiko, ketahanan, dan kontinuitas pasokan; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.","explanation":"Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya."},{"type":"artefak_praktik","prompt":"Buat risk register minimal lima risiko; tetapkan owner, trigger, mitigasi preventif, respons, dan recovery time objective. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.","answer":"Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.","explanation":"Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit."},{"type":"interpretasi_indikator","prompt":"Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Risk priority score sederhana = likelihood × impact; tuliskan skala dan jangan menganggap skor sebagai probabilitas pasti. Sebutkan sumber data dan keterbatasan interpretasinya.","answer":"Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.","explanation":"Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru."}]'::jsonb, simulation='{"title":"Lab keputusan: Risiko, Ketahanan, dan Kontinuitas Pasokan","description":"Mahasiswa berperan sebagai buyer/planner ritel. Buat risk register minimal lima risiko; tetapkan owner, trigger, mitigasi preventif, respons, dan recovery time objective. Ubah satu asumsi, jalankan ulang skenario, dan bandingkan dampaknya pada layanan, biaya, stok, dan risiko.","inputs":["data SKU, permintaan, stok, dan pemasok sesuai kasus","kendala waktu, kapasitas, biaya, dan aturan mutu","target layanan serta toleransi risiko"],"outputs":["lembar keputusan dengan asumsi yang tercatat","artefak proses atau perhitungan yang dapat diperiksa","perbandingan KPI sebelum dan sesudah tindakan"]}'::jsonb, visualization='{"type":"process_flow","title":"Visual kerja: Risiko, Ketahanan, dan Kontinuitas Pasokan","caption":"Rencana kontinuitas harus diuji melalui tabletop exercise dan memiliki trigger aktivasi yang jelas.","steps":["Heatmap risiko 5×5 dan alur respons: detect → assess → contain → source alternative → recover → review."]}'::jsonb, case_study='{"title":"Kasus lapangan: Risiko, Ketahanan, dan Kontinuitas Pasokan","brief":"Pemasok tunggal gula mengalami gangguan 10 hari menjelang Ramadan. Susun prioritas SKU, alternatif pemasok yang sudah dikualifikasi, substitusi yang aman, dan aturan komunikasi cabang.","discussion_questions":["Data apa yang wajib diverifikasi sebelum keputusan dibuat?","Apa konsekuensi opsi utama terhadap pelanggan, biaya, dan pemasok?","Kontrol apa yang mencegah kesalahan atau penyalahgunaan proses?","KPI dan bukti apa yang menentukan apakah solusi berhasil?"]}'::jsonb, updated_at=now() where id='b9396bf2-9a26-42e7-a135-11104c750a0d';
update retail_course_chapters set content='# Bab 15 — Biaya Logistik, KPI, dan Keberlanjutan

## Mengapa bab ini penting
Biaya logistik total mencakup procurement, inbound freight, receiving, storage, handling, inventory carrying, outbound, retur, dan kerusakan. KPI harus seimbang: service (OTIF, fill rate), biaya (cost per case), aset (inventory days), mutu (damage), dan lingkungan (emisi per pengiriman). Hindari optimasi lokal: muatan penuh dapat menurunkan biaya per unit tetapi meningkatkan stok dan risiko kedaluwarsa. Gunakan baseline dan denominator yang konsisten.

## Konsep dan keputusan inti
Biaya logistik total mencakup procurement, inbound freight, receiving, storage, handling, inventory carrying, outbound, retur, dan kerusakan. KPI harus seimbang: service (OTIF, fill rate), biaya (cost per case), aset (inventory days), mutu (damage), dan lingkungan (emisi per pengiriman). Hindari optimasi lokal: muatan penuh dapat menurunkan biaya per unit tetapi meningkatkan stok dan risiko kedaluwarsa. Gunakan baseline dan denominator yang konsisten.

## Contoh terapan
Biaya distribusi Rp12 juta untuk 4.000 karton; biaya Rp3.000/karton. Jika konsolidasi menghemat Rp1 juta tetapi menambah satu hari lead time, nilai dampaknya pada safety stock dan service level sebelum memutuskan.

## Prosedur kerja
1. Tetapkan tujuan keputusan, unit analisis, periode, dan pihak yang bertanggung jawab.
2. Kumpulkan data sumber; periksa tanggal, satuan, kelengkapan, dan status validasinya.
3. Petakan proses aktual dan titik kontrol; bedakan fakta, asumsi, dan estimasi.
4. Susun minimal dua alternatif; hitung konsekuensi biaya, layanan, kapasitas, dan risiko.
5. Pilih tindakan, tetapkan PIC, tenggat, bukti persetujuan, serta rencana eskalasi.
6. Evaluasi hasil terhadap baseline dan dokumentasikan pembelajaran.

## Contoh perhitungan dan interpretasi
Cost per case = total biaya distribusi / karton terkirim. Emisi intensitas = kg CO₂e / unit pengiriman (metode faktor emisi harus dicatat).
Gunakan angka ilustrasi hanya sebagai simulasi. Tunjukkan satuan, periode, sumber, dan asumsi; jangan menyimpulkan sebab-akibat dari satu KPI saja.

## Studi kasus
Biaya distribusi Rp12 juta untuk 4.000 karton; biaya Rp3.000/karton. Jika konsolidasi menghemat Rp1 juta tetapi menambah satu hari lead time, nilai dampaknya pada safety stock dan service level sebelum memutuskan.

## Praktikum terarah
Bangun scorecard bulanan berisi lima KPI; tandai indikator leading/lagging dan jelaskan trade-off saat target saling bertentangan.

## Latihan dan pembahasan
1. **Analisis kasus: Biaya distribusi Rp12 juta untuk 4.000 karton; biaya Rp3.000/karton. Jika konsolidasi menghemat Rp1 juta tetapi menambah satu hari lead time, nilai dampaknya pada safety stock dan service level sebelum memutuskan. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.**
   - Kunci: Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip biaya logistik, kpi, dan keberlanjutan; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.
   - Pembahasan: Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya.
2. **Bangun scorecard bulanan berisi lima KPI; tandai indikator leading/lagging dan jelaskan trade-off saat target saling bertentangan. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.**
   - Kunci: Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.
   - Pembahasan: Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit.
3. **Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Cost per case = total biaya distribusi / karton terkirim. Emisi intensitas = kg CO₂e / unit pengiriman (metode faktor emisi harus dicatat). Sebutkan sumber data dan keterbatasan interpretasinya.**
   - Kunci: Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.
   - Pembahasan: Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru.

## Risiko, etika, dan kontrol
Pastikan akses data sesuai kewenangan, bukti transaksi tidak diubah, barang berisiko dikarantina, konflik kepentingan diungkapkan, dan keputusan di luar batas otorisasi dieskalasikan. Catat siapa yang membuat, memeriksa, dan menyetujui keputusan.

## Refleksi profesional
Jangan membandingkan KPI tanpa menyamakan cakupan biaya, periode, satuan, dan komposisi rute. Sebutkan asumsi yang paling rentan, siapa yang terdampak, dan kondisi yang mengharuskan rekomendasi ditinjau ulang.
', learning_objectives='["Menerangkan prinsip biaya logistik, kpi, dan keberlanjutan beserta istilah dan batas penerapannya.","Menganalisis kasus ritel pada bab 15 dengan data, asumsi, dan trade-off yang dinyatakan.","Menghasilkan artefak kerja biaya logistik, kpi, dan keberlanjutan dan mengevaluasinya memakai indikator yang relevan."]'::jsonb, exercises='[{"type":"diagnosis_kasus","prompt":"Analisis kasus: Biaya distribusi Rp12 juta untuk 4.000 karton; biaya Rp3.000/karton. Jika konsolidasi menghemat Rp1 juta tetapi menambah satu hari lead time, nilai dampaknya pada safety stock dan service level sebelum memutuskan. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.","answer":"Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip biaya logistik, kpi, dan keberlanjutan; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.","explanation":"Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya."},{"type":"artefak_praktik","prompt":"Bangun scorecard bulanan berisi lima KPI; tandai indikator leading/lagging dan jelaskan trade-off saat target saling bertentangan. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.","answer":"Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.","explanation":"Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit."},{"type":"interpretasi_indikator","prompt":"Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Cost per case = total biaya distribusi / karton terkirim. Emisi intensitas = kg CO₂e / unit pengiriman (metode faktor emisi harus dicatat). Sebutkan sumber data dan keterbatasan interpretasinya.","answer":"Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.","explanation":"Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru."}]'::jsonb, simulation='{"title":"Lab keputusan: Biaya Logistik, KPI, dan Keberlanjutan","description":"Mahasiswa berperan sebagai buyer/planner ritel. Bangun scorecard bulanan berisi lima KPI; tandai indikator leading/lagging dan jelaskan trade-off saat target saling bertentangan. Ubah satu asumsi, jalankan ulang skenario, dan bandingkan dampaknya pada layanan, biaya, stok, dan risiko.","inputs":["data SKU, permintaan, stok, dan pemasok sesuai kasus","kendala waktu, kapasitas, biaya, dan aturan mutu","target layanan serta toleransi risiko"],"outputs":["lembar keputusan dengan asumsi yang tercatat","artefak proses atau perhitungan yang dapat diperiksa","perbandingan KPI sebelum dan sesudah tindakan"]}'::jsonb, visualization='{"type":"process_flow","title":"Visual kerja: Biaya Logistik, KPI, dan Keberlanjutan","caption":"Jangan membandingkan KPI tanpa menyamakan cakupan biaya, periode, satuan, dan komposisi rute.","steps":["Dashboard KPI service–cost–asset–quality–environment dengan definisi, baseline, target, dan owner."]}'::jsonb, case_study='{"title":"Kasus lapangan: Biaya Logistik, KPI, dan Keberlanjutan","brief":"Biaya distribusi Rp12 juta untuk 4.000 karton; biaya Rp3.000/karton. Jika konsolidasi menghemat Rp1 juta tetapi menambah satu hari lead time, nilai dampaknya pada safety stock dan service level sebelum memutuskan.","discussion_questions":["Data apa yang wajib diverifikasi sebelum keputusan dibuat?","Apa konsekuensi opsi utama terhadap pelanggan, biaya, dan pemasok?","Kontrol apa yang mencegah kesalahan atau penyalahgunaan proses?","KPI dan bukti apa yang menentukan apakah solusi berhasil?"]}'::jsonb, updated_at=now() where id='f5e17590-878f-4a1f-8993-ea9a7ae9b491';
update retail_course_chapters set content='# Bab 16 — Simulasi Rantai Pasok Terintegrasi

## Mengapa bab ini penting
Simulasi menggabungkan forecast, sourcing, PO, receiving, warehouse, inventory, allocation, transport, dan reverse logistics. Keputusan di satu tahap mengubah konsekuensi tahap lain: forecast berlebih meningkatkan modal dan risiko expiry; pemasok murah dengan lead time panjang meningkatkan kebutuhan buffer; penerimaan yang tidak akurat merusak replenishment. Gunakan scenario planning dan catat keputusan, asumsi, serta KPI sebelum dan sesudah tindakan.

## Konsep dan keputusan inti
Simulasi menggabungkan forecast, sourcing, PO, receiving, warehouse, inventory, allocation, transport, dan reverse logistics. Keputusan di satu tahap mengubah konsekuensi tahap lain: forecast berlebih meningkatkan modal dan risiko expiry; pemasok murah dengan lead time panjang meningkatkan kebutuhan buffer; penerimaan yang tidak akurat merusak replenishment. Gunakan scenario planning dan catat keputusan, asumsi, serta KPI sebelum dan sesudah tindakan.

## Contoh terapan
Simulasikan promosi akhir pekan: forecast naik 25%, pemasok utama terlambat 2 hari, DC memiliki stok terbatas, satu cabang memiliki stok berlebih. Tim harus memilih alokasi, transfer, substitusi, dan komunikasi pelanggan.

## Prosedur kerja
1. Tetapkan tujuan keputusan, unit analisis, periode, dan pihak yang bertanggung jawab.
2. Kumpulkan data sumber; periksa tanggal, satuan, kelengkapan, dan status validasinya.
3. Petakan proses aktual dan titik kontrol; bedakan fakta, asumsi, dan estimasi.
4. Susun minimal dua alternatif; hitung konsekuensi biaya, layanan, kapasitas, dan risiko.
5. Pilih tindakan, tetapkan PIC, tenggat, bukti persetujuan, serta rencana eskalasi.
6. Evaluasi hasil terhadap baseline dan dokumentasikan pembelajaran.

## Contoh perhitungan dan interpretasi
Fill rate = unit terpenuhi / unit diminta × 100%. Total landed/logistics cost = biaya pembelian + biaya inbound + simpan + handling + distribusi + retur yang relevan.
Gunakan angka ilustrasi hanya sebagai simulasi. Tunjukkan satuan, periode, sumber, dan asumsi; jangan menyimpulkan sebab-akibat dari satu KPI saja.

## Studi kasus
Simulasikan promosi akhir pekan: forecast naik 25%, pemasok utama terlambat 2 hari, DC memiliki stok terbatas, satu cabang memiliki stok berlebih. Tim harus memilih alokasi, transfer, substitusi, dan komunikasi pelanggan.

## Praktikum terarah
Jalankan tiga skenario (normal, demand spike, supplier disruption); buat decision log dan bandingkan fill rate, stockout, inventory days, biaya, serta waste.

## Latihan dan pembahasan
1. **Analisis kasus: Simulasikan promosi akhir pekan: forecast naik 25%, pemasok utama terlambat 2 hari, DC memiliki stok terbatas, satu cabang memiliki stok berlebih. Tim harus memilih alokasi, transfer, substitusi, dan komunikasi pelanggan. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.**
   - Kunci: Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip simulasi rantai pasok terintegrasi; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.
   - Pembahasan: Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya.
2. **Jalankan tiga skenario (normal, demand spike, supplier disruption); buat decision log dan bandingkan fill rate, stockout, inventory days, biaya, serta waste. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.**
   - Kunci: Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.
   - Pembahasan: Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit.
3. **Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Fill rate = unit terpenuhi / unit diminta × 100%. Total landed/logistics cost = biaya pembelian + biaya inbound + simpan + handling + distribusi + retur yang relevan. Sebutkan sumber data dan keterbatasan interpretasinya.**
   - Kunci: Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.
   - Pembahasan: Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru.

## Risiko, etika, dan kontrol
Pastikan akses data sesuai kewenangan, bukti transaksi tidak diubah, barang berisiko dikarantina, konflik kepentingan diungkapkan, dan keputusan di luar batas otorisasi dieskalasikan. Catat siapa yang membuat, memeriksa, dan menyetujui keputusan.

## Refleksi profesional
Keputusan terbaik bukan satu KPI tertinggi, melainkan kombinasi layanan, biaya, risiko, dan dampak pelanggan. Sebutkan asumsi yang paling rentan, siapa yang terdampak, dan kondisi yang mengharuskan rekomendasi ditinjau ulang.
', learning_objectives='["Menerangkan prinsip simulasi rantai pasok terintegrasi beserta istilah dan batas penerapannya.","Menganalisis kasus ritel pada bab 16 dengan data, asumsi, dan trade-off yang dinyatakan.","Menghasilkan artefak kerja simulasi rantai pasok terintegrasi dan mengevaluasinya memakai indikator yang relevan."]'::jsonb, exercises='[{"type":"diagnosis_kasus","prompt":"Analisis kasus: Simulasikan promosi akhir pekan: forecast naik 25%, pemasok utama terlambat 2 hari, DC memiliki stok terbatas, satu cabang memiliki stok berlebih. Tim harus memilih alokasi, transfer, substitusi, dan komunikasi pelanggan. Identifikasi fakta, data yang belum ada, risiko, dan keputusan sementara.","answer":"Jawaban acuan: pisahkan fakta dari asumsi; gunakan prinsip simulasi rantai pasok terintegrasi; bandingkan sedikitnya dua opsi; jelaskan kontrol dan bukti yang perlu dikumpulkan.","explanation":"Pembahasan: keputusan harus dapat ditelusuri dari data, batasan, risiko, dan dampaknya pada pelanggan serta biaya."},{"type":"artefak_praktik","prompt":"Jalankan tiga skenario (normal, demand spike, supplier disruption); buat decision log dan bandingkan fill rate, stockout, inventory days, biaya, serta waste. Serahkan artefak berupa peta proses/lembar hitung/checklist yang sesuai dengan topik.","answer":"Artefak dinilai lengkap bila memuat konteks, data dan satuan, langkah analisis, keputusan, PIC, risiko, serta indikator hasil.","explanation":"Pembahasan: artefak operasional mengubah konsep menjadi prosedur yang dapat diulang dan diaudit."},{"type":"interpretasi_indikator","prompt":"Jelaskan cara menggunakan indikator berikut pada kasus bab ini: Fill rate = unit terpenuhi / unit diminta × 100%. Total landed/logistics cost = biaya pembelian + biaya inbound + simpan + handling + distribusi + retur yang relevan. Sebutkan sumber data dan keterbatasan interpretasinya.","answer":"Gunakan rumus dengan denominator, periode, dan satuan yang konsisten; validasi data sumber; bandingkan baseline dan target; jelaskan asumsi.","explanation":"Pembahasan: angka KPI tanpa definisi operasional dan konteks dapat menghasilkan keputusan keliru."}]'::jsonb, simulation='{"title":"Lab keputusan: Simulasi Rantai Pasok Terintegrasi","description":"Mahasiswa berperan sebagai buyer/planner ritel. Jalankan tiga skenario (normal, demand spike, supplier disruption); buat decision log dan bandingkan fill rate, stockout, inventory days, biaya, serta waste. Ubah satu asumsi, jalankan ulang skenario, dan bandingkan dampaknya pada layanan, biaya, stok, dan risiko.","inputs":["data SKU, permintaan, stok, dan pemasok sesuai kasus","kendala waktu, kapasitas, biaya, dan aturan mutu","target layanan serta toleransi risiko"],"outputs":["lembar keputusan dengan asumsi yang tercatat","artefak proses atau perhitungan yang dapat diperiksa","perbandingan KPI sebelum dan sesudah tindakan"]}'::jsonb, visualization='{"type":"process_flow","title":"Visual kerja: Simulasi Rantai Pasok Terintegrasi","caption":"Keputusan terbaik bukan satu KPI tertinggi, melainkan kombinasi layanan, biaya, risiko, dan dampak pelanggan.","steps":["Control tower interaktif: forecast → sourcing/PO → receiving → DC stock → allocation → store shelf → POS feedback","indikator risiko pada tiap simpul."]}'::jsonb, case_study='{"title":"Kasus lapangan: Simulasi Rantai Pasok Terintegrasi","brief":"Simulasikan promosi akhir pekan: forecast naik 25%, pemasok utama terlambat 2 hari, DC memiliki stok terbatas, satu cabang memiliki stok berlebih. Tim harus memilih alokasi, transfer, substitusi, dan komunikasi pelanggan.","discussion_questions":["Data apa yang wajib diverifikasi sebelum keputusan dibuat?","Apa konsekuensi opsi utama terhadap pelanggan, biaya, dan pemasok?","Kontrol apa yang mencegah kesalahan atau penyalahgunaan proses?","KPI dan bukti apa yang menentukan apakah solusi berhasil?"]}'::jsonb, updated_at=now() where id='d5c76931-49ef-4c31-919b-d26803149db7';
