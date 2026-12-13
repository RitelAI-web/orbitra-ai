-- ORBITRA teaching draft: Manajemen Rantai Pasok, Semester 6.
-- Instructor review required before publication.
update public.retail_course_chapters c set title=v.title,content=v.content,key_terms=v.key_terms,case_study=v.case_study,exercises=v.exercises,simulation=v.simulation,publication_status='review',updated_at=now() from (values
(1, 'Arsitektur Rantai Pasok Ritel', $lesson$# Arsitektur Rantai Pasok Ritel

## Capaian pembelajaran
Mahasiswa mampu memetakan rantai pasok ritel, menganalisis keputusan persediaan dan distribusi, mengelola pemasok serta risiko, dan merancang perbaikan berbasis data.

## Materi inti
Rantai pasok menghubungkan pemasok, produsen, distributor, pusat distribusi, toko, kanal digital, dan pelanggan. Aliran meliputi barang, informasi, dana, serta pengembalian. Tujuannya memenuhi kebutuhan dengan biaya total, waktu, mutu, dan risiko yang seimbang. Petakan node, hubungan, lead time, kapasitas, pemilik, dan titik risiko. Optimasi satu bagian dapat memindahkan biaya ke bagian lain.

## Studi kasus
Produk tersedia di gudang pusat tetapi tidak di rak toko. Petakan titik putus aliran pasok.

## Praktikum
Gambarkan peta supply chain dari pemasok sampai pelanggan dan aliran informasinya.

## Evaluasi mandiri
1. Petakan aliran barang, informasi, dana, dan tanggung jawab.
2. Nyatakan data, asumsi, dan indikator yang dipakai.
3. Evaluasi biaya, layanan, keselamatan, dan risiko.

## Catatan
Contoh merupakan latihan. Persyaratan transportasi, kepabeanan, dan keselamatan harus diverifikasi melalui sumber resmi terkini sesuai barang dan kegiatan.$lesson$, '["supply chain","forecast","lead time","inventory","fulfillment","service level"]'::jsonb, '{"title":"Arsitektur Rantai Pasok Ritel","brief":"Produk tersedia di gudang pusat tetapi tidak di rak toko. Petakan titik putus aliran pasok.","discussion_questions":["Di titik mana aliran atau layanan terganggu?","Data dan kontrol apa yang diperlukan?","Apa trade-off biaya, waktu, layanan, dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Produk tersedia di gudang pusat tetapi tidak di rak toko. Petakan titik putus aliran pasok."},{"type":"praktikum","prompt":"Gambarkan peta supply chain dari pemasok sampai pelanggan dan aliran informasinya."}]'::jsonb, '{"title":"Lab rantai pasok ritel","description":"Gambarkan peta supply chain dari pemasok sampai pelanggan dan aliran informasinya.","inputs":["forecast dan stok","lead time dan kapasitas","biaya dan target layanan"],"outputs":["rencana aliran","KPI logistik","mitigasi risiko"]}'::jsonb),
(2, 'Perencanaan Permintaan dan Forecasting', $lesson$# Perencanaan Permintaan dan Forecasting

## Capaian pembelajaran
Mahasiswa mampu memetakan rantai pasok ritel, menganalisis keputusan persediaan dan distribusi, mengelola pemasok serta risiko, dan merancang perbaikan berbasis data.

## Materi inti
Demand planning menggabungkan penjualan, promosi, musim, kalender, tren, dan masukan komersial. Forecast menjadi input pembelian, kapasitas gudang, tenaga kerja, dan transportasi. Pisahkan demand aktual dari penjualan tercatat ketika terjadi stock-out. Gunakan baseline statistik dan ukur bias serta error per kategori. Simpan versi, asumsi, dan alasan perubahan.

## Studi kasus
Forecast terlalu tinggi karena promosi dihitung dua kali. Perbaiki proses kolaborasi.

## Praktikum
Buat forecast demand dan hitung WAPE atau MAPE dengan catatan keterbatasannya.

## Evaluasi mandiri
1. Petakan aliran barang, informasi, dana, dan tanggung jawab.
2. Nyatakan data, asumsi, dan indikator yang dipakai.
3. Evaluasi biaya, layanan, keselamatan, dan risiko.

## Catatan
Contoh merupakan latihan. Persyaratan transportasi, kepabeanan, dan keselamatan harus diverifikasi melalui sumber resmi terkini sesuai barang dan kegiatan.$lesson$, '["supply chain","forecast","lead time","inventory","fulfillment","service level"]'::jsonb, '{"title":"Perencanaan Permintaan dan Forecasting","brief":"Forecast terlalu tinggi karena promosi dihitung dua kali. Perbaiki proses kolaborasi.","discussion_questions":["Di titik mana aliran atau layanan terganggu?","Data dan kontrol apa yang diperlukan?","Apa trade-off biaya, waktu, layanan, dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Forecast terlalu tinggi karena promosi dihitung dua kali. Perbaiki proses kolaborasi."},{"type":"praktikum","prompt":"Buat forecast demand dan hitung WAPE atau MAPE dengan catatan keterbatasannya."}]'::jsonb, '{"title":"Lab rantai pasok ritel","description":"Buat forecast demand dan hitung WAPE atau MAPE dengan catatan keterbatasannya.","inputs":["forecast dan stok","lead time dan kapasitas","biaya dan target layanan"],"outputs":["rencana aliran","KPI logistik","mitigasi risiko"]}'::jsonb),
(3, 'Sourcing dan Strategi Pengadaan', $lesson$# Sourcing dan Strategi Pengadaan

## Capaian pembelajaran
Mahasiswa mampu memetakan rantai pasok ritel, menganalisis keputusan persediaan dan distribusi, mengelola pemasok serta risiko, dan merancang perbaikan berbasis data.

## Materi inti
Sourcing menentukan sumber pasokan berdasarkan total cost, mutu, kapasitas, lead time, risiko, kepatuhan, dan keberlanjutan. Strategi dapat berupa single sourcing, dual sourcing, local sourcing, atau kontrak jangka panjang. Harga unit terendah belum tentu biaya total terendah. Periksa spesifikasi, kapasitas, kesehatan pemasok, ketergantungan, dan alternatif.

## Studi kasus
Pemasok tunggal menghentikan produksi saat musim puncak. Rancang strategi sourcing.

## Praktikum
Buat matriks strategi sourcing untuk produk kritis dan nonkritis.

## Evaluasi mandiri
1. Petakan aliran barang, informasi, dana, dan tanggung jawab.
2. Nyatakan data, asumsi, dan indikator yang dipakai.
3. Evaluasi biaya, layanan, keselamatan, dan risiko.

## Catatan
Contoh merupakan latihan. Persyaratan transportasi, kepabeanan, dan keselamatan harus diverifikasi melalui sumber resmi terkini sesuai barang dan kegiatan.$lesson$, '["supply chain","forecast","lead time","inventory","fulfillment","service level"]'::jsonb, '{"title":"Sourcing dan Strategi Pengadaan","brief":"Pemasok tunggal menghentikan produksi saat musim puncak. Rancang strategi sourcing.","discussion_questions":["Di titik mana aliran atau layanan terganggu?","Data dan kontrol apa yang diperlukan?","Apa trade-off biaya, waktu, layanan, dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pemasok tunggal menghentikan produksi saat musim puncak. Rancang strategi sourcing."},{"type":"praktikum","prompt":"Buat matriks strategi sourcing untuk produk kritis dan nonkritis."}]'::jsonb, '{"title":"Lab rantai pasok ritel","description":"Buat matriks strategi sourcing untuk produk kritis dan nonkritis.","inputs":["forecast dan stok","lead time dan kapasitas","biaya dan target layanan"],"outputs":["rencana aliran","KPI logistik","mitigasi risiko"]}'::jsonb),
(4, 'Seleksi, Evaluasi, dan Negosiasi Pemasok', $lesson$# Seleksi, Evaluasi, dan Negosiasi Pemasok

## Capaian pembelajaran
Mahasiswa mampu memetakan rantai pasok ritel, menganalisis keputusan persediaan dan distribusi, mengelola pemasok serta risiko, dan merancang perbaikan berbasis data.

## Materi inti
Seleksi pemasok menggunakan kriteria terukur seperti harga, mutu, OTIF, kapasitas, fleksibilitas, kepatuhan, dan risiko. Scorecard memerlukan definisi indikator, sumber bukti, bobot, dan frekuensi. Negosiasi mencakup harga, volume, lead time, pembayaran, retur, service level, dan pembagian risiko. Hindari konflik kepentingan dan dokumentasikan persetujuan.

## Studi kasus
Pemasok murah sering mengirim tidak lengkap. Susun evaluasi total kinerja.

## Praktikum
Buat supplier scorecard dan agenda negosiasi berbasis data.

## Evaluasi mandiri
1. Petakan aliran barang, informasi, dana, dan tanggung jawab.
2. Nyatakan data, asumsi, dan indikator yang dipakai.
3. Evaluasi biaya, layanan, keselamatan, dan risiko.

## Catatan
Contoh merupakan latihan. Persyaratan transportasi, kepabeanan, dan keselamatan harus diverifikasi melalui sumber resmi terkini sesuai barang dan kegiatan.$lesson$, '["supply chain","forecast","lead time","inventory","fulfillment","service level"]'::jsonb, '{"title":"Seleksi, Evaluasi, dan Negosiasi Pemasok","brief":"Pemasok murah sering mengirim tidak lengkap. Susun evaluasi total kinerja.","discussion_questions":["Di titik mana aliran atau layanan terganggu?","Data dan kontrol apa yang diperlukan?","Apa trade-off biaya, waktu, layanan, dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pemasok murah sering mengirim tidak lengkap. Susun evaluasi total kinerja."},{"type":"praktikum","prompt":"Buat supplier scorecard dan agenda negosiasi berbasis data."}]'::jsonb, '{"title":"Lab rantai pasok ritel","description":"Buat supplier scorecard dan agenda negosiasi berbasis data.","inputs":["forecast dan stok","lead time dan kapasitas","biaya dan target layanan"],"outputs":["rencana aliran","KPI logistik","mitigasi risiko"]}'::jsonb),
(5, 'Purchase Order dan Kontrak Pembelian', $lesson$# Purchase Order dan Kontrak Pembelian

## Capaian pembelajaran
Mahasiswa mampu memetakan rantai pasok ritel, menganalisis keputusan persediaan dan distribusi, mengelola pemasok serta risiko, dan merancang perbaikan berbasis data.

## Materi inti
Purchase order menerjemahkan persetujuan pembelian menjadi instruksi resmi berisi SKU, jumlah, harga, tanggal, lokasi, syarat, dan referensi kontrak. Kontrol PO mencegah pembelian tanpa anggaran atau otorisasi. Kontrak menjelaskan spesifikasi, pengiriman, penerimaan, pembayaran, mutu, klaim, retur, dan sengketa. Cocokkan PO, penerimaan, dan faktur.

## Studi kasus
Pemasok mengubah jumlah setelah PO disetujui. Tentukan proses change control.

## Praktikum
Buat workflow requisition-to-PO dan daftar kontrol persetujuan.

## Evaluasi mandiri
1. Petakan aliran barang, informasi, dana, dan tanggung jawab.
2. Nyatakan data, asumsi, dan indikator yang dipakai.
3. Evaluasi biaya, layanan, keselamatan, dan risiko.

## Catatan
Contoh merupakan latihan. Persyaratan transportasi, kepabeanan, dan keselamatan harus diverifikasi melalui sumber resmi terkini sesuai barang dan kegiatan.$lesson$, '["supply chain","forecast","lead time","inventory","fulfillment","service level"]'::jsonb, '{"title":"Purchase Order dan Kontrak Pembelian","brief":"Pemasok mengubah jumlah setelah PO disetujui. Tentukan proses change control.","discussion_questions":["Di titik mana aliran atau layanan terganggu?","Data dan kontrol apa yang diperlukan?","Apa trade-off biaya, waktu, layanan, dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pemasok mengubah jumlah setelah PO disetujui. Tentukan proses change control."},{"type":"praktikum","prompt":"Buat workflow requisition-to-PO dan daftar kontrol persetujuan."}]'::jsonb, '{"title":"Lab rantai pasok ritel","description":"Buat workflow requisition-to-PO dan daftar kontrol persetujuan.","inputs":["forecast dan stok","lead time dan kapasitas","biaya dan target layanan"],"outputs":["rencana aliran","KPI logistik","mitigasi risiko"]}'::jsonb),
(6, 'Penerimaan, Inspeksi, dan Put-away', $lesson$# Penerimaan, Inspeksi, dan Put-away

## Capaian pembelajaran
Mahasiswa mampu memetakan rantai pasok ritel, menganalisis keputusan persediaan dan distribusi, mengelola pemasok serta risiko, dan merancang perbaikan berbasis data.

## Materi inti
Receiving memeriksa dokumen, jumlah, kondisi, mutu, lot, tanggal, dan kesesuaian pesanan. Barang tidak sesuai ditempatkan di area karantina sambil menunggu keputusan. Put-away menempatkan barang ke lokasi simpan sesuai karakteristik dan kebutuhan picking. Catat shortage, overage, kerusakan, dan suhu bila relevan.

## Studi kasus
Barang rusak tercampur dengan stok siap jual. Rancang alur karantina.

## Praktikum
Buat SOP receiving, discrepancy report, karantina, dan put-away.

## Evaluasi mandiri
1. Petakan aliran barang, informasi, dana, dan tanggung jawab.
2. Nyatakan data, asumsi, dan indikator yang dipakai.
3. Evaluasi biaya, layanan, keselamatan, dan risiko.

## Catatan
Contoh merupakan latihan. Persyaratan transportasi, kepabeanan, dan keselamatan harus diverifikasi melalui sumber resmi terkini sesuai barang dan kegiatan.$lesson$, '["supply chain","forecast","lead time","inventory","fulfillment","service level"]'::jsonb, '{"title":"Penerimaan, Inspeksi, dan Put-away","brief":"Barang rusak tercampur dengan stok siap jual. Rancang alur karantina.","discussion_questions":["Di titik mana aliran atau layanan terganggu?","Data dan kontrol apa yang diperlukan?","Apa trade-off biaya, waktu, layanan, dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Barang rusak tercampur dengan stok siap jual. Rancang alur karantina."},{"type":"praktikum","prompt":"Buat SOP receiving, discrepancy report, karantina, dan put-away."}]'::jsonb, '{"title":"Lab rantai pasok ritel","description":"Buat SOP receiving, discrepancy report, karantina, dan put-away.","inputs":["forecast dan stok","lead time dan kapasitas","biaya dan target layanan"],"outputs":["rencana aliran","KPI logistik","mitigasi risiko"]}'::jsonb),
(7, 'Pergudangan dan Tata Letak Penyimpanan', $lesson$# Pergudangan dan Tata Letak Penyimpanan

## Capaian pembelajaran
Mahasiswa mampu memetakan rantai pasok ritel, menganalisis keputusan persediaan dan distribusi, mengelola pemasok serta risiko, dan merancang perbaikan berbasis data.

## Materi inti
Gudang mengatur receiving, put-away, storage, replenishment, picking, packing, dispatch, dan retur. Layout menyeimbangkan kapasitas, jarak tempuh, keselamatan, karakter barang, dan frekuensi pergerakan. Gunakan slotting, label lokasi, FIFO/FEFO sesuai karakter barang, dan kontrol akses. Pantau space utilization, picking productivity, akurasi stok, dan order cycle time.

## Studi kasus
Picking memakan waktu karena fast-moving SKU jauh dari dispatch. Optimalkan slotting.

## Praktikum
Buat layout gudang dan aturan slotting ABC.

## Evaluasi mandiri
1. Petakan aliran barang, informasi, dana, dan tanggung jawab.
2. Nyatakan data, asumsi, dan indikator yang dipakai.
3. Evaluasi biaya, layanan, keselamatan, dan risiko.

## Catatan
Contoh merupakan latihan. Persyaratan transportasi, kepabeanan, dan keselamatan harus diverifikasi melalui sumber resmi terkini sesuai barang dan kegiatan.$lesson$, '["supply chain","forecast","lead time","inventory","fulfillment","service level"]'::jsonb, '{"title":"Pergudangan dan Tata Letak Penyimpanan","brief":"Picking memakan waktu karena fast-moving SKU jauh dari dispatch. Optimalkan slotting.","discussion_questions":["Di titik mana aliran atau layanan terganggu?","Data dan kontrol apa yang diperlukan?","Apa trade-off biaya, waktu, layanan, dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Picking memakan waktu karena fast-moving SKU jauh dari dispatch. Optimalkan slotting."},{"type":"praktikum","prompt":"Buat layout gudang dan aturan slotting ABC."}]'::jsonb, '{"title":"Lab rantai pasok ritel","description":"Buat layout gudang dan aturan slotting ABC.","inputs":["forecast dan stok","lead time dan kapasitas","biaya dan target layanan"],"outputs":["rencana aliran","KPI logistik","mitigasi risiko"]}'::jsonb),
(8, 'Klasifikasi Stok dan Akurasi Persediaan', $lesson$# Klasifikasi Stok dan Akurasi Persediaan

## Capaian pembelajaran
Mahasiswa mampu memetakan rantai pasok ritel, menganalisis keputusan persediaan dan distribusi, mengelola pemasok serta risiko, dan merancang perbaikan berbasis data.

## Materi inti
Klasifikasi stok membantu menentukan tingkat kontrol. ABC berdasarkan nilai konsumsi; XYZ dapat menggambarkan variasi permintaan. Kombinasi keduanya membantu memilih kebijakan cycle count dan safety stock. Akurasi dipengaruhi receiving, picking, transfer, retur, dan penjualan. Setiap selisih perlu klasifikasi akar sebab dan otorisasi koreksi.

## Studi kasus
Barang murah tetapi kritis sering habis. Klasifikasikan ulang prioritasnya.

## Praktikum
Buat matriks ABC-XYZ dan kebijakan cycle count.

## Evaluasi mandiri
1. Petakan aliran barang, informasi, dana, dan tanggung jawab.
2. Nyatakan data, asumsi, dan indikator yang dipakai.
3. Evaluasi biaya, layanan, keselamatan, dan risiko.

## Catatan
Contoh merupakan latihan. Persyaratan transportasi, kepabeanan, dan keselamatan harus diverifikasi melalui sumber resmi terkini sesuai barang dan kegiatan.$lesson$, '["supply chain","forecast","lead time","inventory","fulfillment","service level"]'::jsonb, '{"title":"Klasifikasi Stok dan Akurasi Persediaan","brief":"Barang murah tetapi kritis sering habis. Klasifikasikan ulang prioritasnya.","discussion_questions":["Di titik mana aliran atau layanan terganggu?","Data dan kontrol apa yang diperlukan?","Apa trade-off biaya, waktu, layanan, dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Barang murah tetapi kritis sering habis. Klasifikasikan ulang prioritasnya."},{"type":"praktikum","prompt":"Buat matriks ABC-XYZ dan kebijakan cycle count."}]'::jsonb, '{"title":"Lab rantai pasok ritel","description":"Buat matriks ABC-XYZ dan kebijakan cycle count.","inputs":["forecast dan stok","lead time dan kapasitas","biaya dan target layanan"],"outputs":["rencana aliran","KPI logistik","mitigasi risiko"]}'::jsonb),
(9, 'Safety Stock dan Reorder Point', $lesson$# Safety Stock dan Reorder Point

## Capaian pembelajaran
Mahasiswa mampu memetakan rantai pasok ritel, menganalisis keputusan persediaan dan distribusi, mengelola pemasok serta risiko, dan merancang perbaikan berbasis data.

## Materi inti
Safety stock melindungi dari variasi demand dan lead time. Reorder point umumnya menggabungkan kebutuhan selama lead time dan buffer sesuai service level. Rumus harus sesuai asumsi distribusi, periode data, dan variabilitas. Jangan menetapkan buffer terlalu tinggi tanpa menghitung biaya simpan dan risiko usang. Tinjau parameter saat pola berubah.

## Studi kasus
Lead time pemasok berubah-ubah dan produk sering stock-out. Hitung buffer.

## Praktikum
Hitung reorder point dan safety stock dengan beberapa skenario lead time.

## Evaluasi mandiri
1. Petakan aliran barang, informasi, dana, dan tanggung jawab.
2. Nyatakan data, asumsi, dan indikator yang dipakai.
3. Evaluasi biaya, layanan, keselamatan, dan risiko.

## Catatan
Contoh merupakan latihan. Persyaratan transportasi, kepabeanan, dan keselamatan harus diverifikasi melalui sumber resmi terkini sesuai barang dan kegiatan.$lesson$, '["supply chain","forecast","lead time","inventory","fulfillment","service level"]'::jsonb, '{"title":"Safety Stock dan Reorder Point","brief":"Lead time pemasok berubah-ubah dan produk sering stock-out. Hitung buffer.","discussion_questions":["Di titik mana aliran atau layanan terganggu?","Data dan kontrol apa yang diperlukan?","Apa trade-off biaya, waktu, layanan, dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Lead time pemasok berubah-ubah dan produk sering stock-out. Hitung buffer."},{"type":"praktikum","prompt":"Hitung reorder point dan safety stock dengan beberapa skenario lead time."}]'::jsonb, '{"title":"Lab rantai pasok ritel","description":"Hitung reorder point dan safety stock dengan beberapa skenario lead time.","inputs":["forecast dan stok","lead time dan kapasitas","biaya dan target layanan"],"outputs":["rencana aliran","KPI logistik","mitigasi risiko"]}'::jsonb),
(10, 'Replenishment dan Alokasi Antar Cabang', $lesson$# Replenishment dan Alokasi Antar Cabang

## Capaian pembelajaran
Mahasiswa mampu memetakan rantai pasok ritel, menganalisis keputusan persediaan dan distribusi, mengelola pemasok serta risiko, dan merancang perbaikan berbasis data.

## Materi inti
Replenishment mengisi stok berdasarkan kebutuhan cabang, stok tersedia, stok dalam perjalanan, dan prioritas layanan. Alokasi awal mempertimbangkan demand, kapasitas, ruang, dan karakter wilayah. Gunakan aturan prioritas dan exception management. Pastikan stok yang dialokasikan tidak dihitung tersedia di dua lokasi. Ukur fill rate, availability, transfer cost, dan stock cover.

## Studi kasus
Cabang A stock-out sedangkan cabang B overstock. Rancang transfer.

## Praktikum
Simulasikan alokasi stok ke empat cabang berdasarkan forecast.

## Evaluasi mandiri
1. Petakan aliran barang, informasi, dana, dan tanggung jawab.
2. Nyatakan data, asumsi, dan indikator yang dipakai.
3. Evaluasi biaya, layanan, keselamatan, dan risiko.

## Catatan
Contoh merupakan latihan. Persyaratan transportasi, kepabeanan, dan keselamatan harus diverifikasi melalui sumber resmi terkini sesuai barang dan kegiatan.$lesson$, '["supply chain","forecast","lead time","inventory","fulfillment","service level"]'::jsonb, '{"title":"Replenishment dan Alokasi Antar Cabang","brief":"Cabang A stock-out sedangkan cabang B overstock. Rancang transfer.","discussion_questions":["Di titik mana aliran atau layanan terganggu?","Data dan kontrol apa yang diperlukan?","Apa trade-off biaya, waktu, layanan, dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Cabang A stock-out sedangkan cabang B overstock. Rancang transfer."},{"type":"praktikum","prompt":"Simulasikan alokasi stok ke empat cabang berdasarkan forecast."}]'::jsonb, '{"title":"Lab rantai pasok ritel","description":"Simulasikan alokasi stok ke empat cabang berdasarkan forecast.","inputs":["forecast dan stok","lead time dan kapasitas","biaya dan target layanan"],"outputs":["rencana aliran","KPI logistik","mitigasi risiko"]}'::jsonb),
(11, 'Transportasi, Distribusi, dan Last Mile', $lesson$# Transportasi, Distribusi, dan Last Mile

## Capaian pembelajaran
Mahasiswa mampu memetakan rantai pasok ritel, menganalisis keputusan persediaan dan distribusi, mengelola pemasok serta risiko, dan merancang perbaikan berbasis data.

## Materi inti
Distribusi menghubungkan pusat pasok dan toko melalui moda, rute, jadwal, konsolidasi, dan kapasitas. Last mile memiliki tantangan kepadatan, time window, biaya per drop, dan gagal antar. Pilih moda berdasarkan biaya total, waktu, keandalan, keamanan, dan dampak lingkungan. Ukur OTIF, cost per drop, utilization, damage, dan failed delivery.

## Studi kasus
Biaya pengiriman naik karena rute tidak terkonsolidasi. Buat rencana optimasi.

## Praktikum
Rancang jadwal distribusi dan hitung biaya per pengiriman.

## Evaluasi mandiri
1. Petakan aliran barang, informasi, dana, dan tanggung jawab.
2. Nyatakan data, asumsi, dan indikator yang dipakai.
3. Evaluasi biaya, layanan, keselamatan, dan risiko.

## Catatan
Contoh merupakan latihan. Persyaratan transportasi, kepabeanan, dan keselamatan harus diverifikasi melalui sumber resmi terkini sesuai barang dan kegiatan.$lesson$, '["supply chain","forecast","lead time","inventory","fulfillment","service level"]'::jsonb, '{"title":"Transportasi, Distribusi, dan Last Mile","brief":"Biaya pengiriman naik karena rute tidak terkonsolidasi. Buat rencana optimasi.","discussion_questions":["Di titik mana aliran atau layanan terganggu?","Data dan kontrol apa yang diperlukan?","Apa trade-off biaya, waktu, layanan, dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Biaya pengiriman naik karena rute tidak terkonsolidasi. Buat rencana optimasi."},{"type":"praktikum","prompt":"Rancang jadwal distribusi dan hitung biaya per pengiriman."}]'::jsonb, '{"title":"Lab rantai pasok ritel","description":"Rancang jadwal distribusi dan hitung biaya per pengiriman.","inputs":["forecast dan stok","lead time dan kapasitas","biaya dan target layanan"],"outputs":["rencana aliran","KPI logistik","mitigasi risiko"]}'::jsonb),
(12, 'Ekspor Impor dan Dokumen Perdagangan', $lesson$# Ekspor Impor dan Dokumen Perdagangan

## Capaian pembelajaran
Mahasiswa mampu memetakan rantai pasok ritel, menganalisis keputusan persediaan dan distribusi, mengelola pemasok serta risiko, dan merancang perbaikan berbasis data.

## Materi inti
Perdagangan lintas negara melibatkan klasifikasi barang, negara asal, nilai pabean, tarif, dokumen, kepabeanan, transportasi, asuransi, dan persyaratan produk. Dokumen dapat meliputi invoice, packing list, bill of lading atau air waybill, certificate of origin, dan izin sesuai barang. Incoterms membagi tanggung jawab biaya dan risiko. Verifikasi HS code dan aturan terkini melalui sumber resmi.

## Studi kasus
Barang impor tertahan karena dokumen asal dan izin tidak sesuai. Susun pemeriksaan.

## Praktikum
Buat checklist dokumen impor dan peta biaya landed cost.

## Evaluasi mandiri
1. Petakan aliran barang, informasi, dana, dan tanggung jawab.
2. Nyatakan data, asumsi, dan indikator yang dipakai.
3. Evaluasi biaya, layanan, keselamatan, dan risiko.

## Catatan
Contoh merupakan latihan. Persyaratan transportasi, kepabeanan, dan keselamatan harus diverifikasi melalui sumber resmi terkini sesuai barang dan kegiatan.$lesson$, '["supply chain","forecast","lead time","inventory","fulfillment","service level"]'::jsonb, '{"title":"Ekspor Impor dan Dokumen Perdagangan","brief":"Barang impor tertahan karena dokumen asal dan izin tidak sesuai. Susun pemeriksaan.","discussion_questions":["Di titik mana aliran atau layanan terganggu?","Data dan kontrol apa yang diperlukan?","Apa trade-off biaya, waktu, layanan, dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Barang impor tertahan karena dokumen asal dan izin tidak sesuai. Susun pemeriksaan."},{"type":"praktikum","prompt":"Buat checklist dokumen impor dan peta biaya landed cost."}]'::jsonb, '{"title":"Lab rantai pasok ritel","description":"Buat checklist dokumen impor dan peta biaya landed cost.","inputs":["forecast dan stok","lead time dan kapasitas","biaya dan target layanan"],"outputs":["rencana aliran","KPI logistik","mitigasi risiko"]}'::jsonb),
(13, 'Retur, Reverse Logistics, dan Klaim', $lesson$# Retur, Reverse Logistics, dan Klaim

## Capaian pembelajaran
Mahasiswa mampu memetakan rantai pasok ritel, menganalisis keputusan persediaan dan distribusi, mengelola pemasok serta risiko, dan merancang perbaikan berbasis data.

## Materi inti
Reverse logistics mengelola barang dari toko atau pelanggan kembali ke gudang, pemasok, perbaikan, daur ulang, atau disposal. Proses menentukan otorisasi, kondisi barang, bukti, refund, dan disposition. Pisahkan barang layak jual, karantina, rusak, dan limbah. Analisis penyebab retur untuk mengurangi biaya dan masalah kualitas.

## Studi kasus
Retur pelanggan tercampur dengan stok siap jual. Rancang reverse logistics.

## Praktikum
Buat flow retur dan matriks keputusan disposition.

## Evaluasi mandiri
1. Petakan aliran barang, informasi, dana, dan tanggung jawab.
2. Nyatakan data, asumsi, dan indikator yang dipakai.
3. Evaluasi biaya, layanan, keselamatan, dan risiko.

## Catatan
Contoh merupakan latihan. Persyaratan transportasi, kepabeanan, dan keselamatan harus diverifikasi melalui sumber resmi terkini sesuai barang dan kegiatan.$lesson$, '["supply chain","forecast","lead time","inventory","fulfillment","service level"]'::jsonb, '{"title":"Retur, Reverse Logistics, dan Klaim","brief":"Retur pelanggan tercampur dengan stok siap jual. Rancang reverse logistics.","discussion_questions":["Di titik mana aliran atau layanan terganggu?","Data dan kontrol apa yang diperlukan?","Apa trade-off biaya, waktu, layanan, dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Retur pelanggan tercampur dengan stok siap jual. Rancang reverse logistics."},{"type":"praktikum","prompt":"Buat flow retur dan matriks keputusan disposition."}]'::jsonb, '{"title":"Lab rantai pasok ritel","description":"Buat flow retur dan matriks keputusan disposition.","inputs":["forecast dan stok","lead time dan kapasitas","biaya dan target layanan"],"outputs":["rencana aliran","KPI logistik","mitigasi risiko"]}'::jsonb),
(14, 'Risiko, Ketahanan, dan Kontinuitas Pasokan', $lesson$# Risiko, Ketahanan, dan Kontinuitas Pasokan

## Capaian pembelajaran
Mahasiswa mampu memetakan rantai pasok ritel, menganalisis keputusan persediaan dan distribusi, mengelola pemasok serta risiko, dan merancang perbaikan berbasis data.

## Materi inti
Risiko rantai pasok meliputi pemasok tunggal, bencana, transportasi, siber, geopolitik, kualitas, permintaan, dan kegagalan sistem. Resilience memerlukan visibilitas, alternatif, buffer tepat, komunikasi, dan rencana pemulihan. Buat risk register dengan indikator dini, dampak, pemilik, mitigasi, dan rencana kontinjensi. Uji skenario gangguan.

## Studi kasus
Pusat distribusi berhenti beroperasi beberapa hari. Susun continuity plan.

## Praktikum
Buat business continuity scenario untuk tiga kategori kritis.

## Evaluasi mandiri
1. Petakan aliran barang, informasi, dana, dan tanggung jawab.
2. Nyatakan data, asumsi, dan indikator yang dipakai.
3. Evaluasi biaya, layanan, keselamatan, dan risiko.

## Catatan
Contoh merupakan latihan. Persyaratan transportasi, kepabeanan, dan keselamatan harus diverifikasi melalui sumber resmi terkini sesuai barang dan kegiatan.$lesson$, '["supply chain","forecast","lead time","inventory","fulfillment","service level"]'::jsonb, '{"title":"Risiko, Ketahanan, dan Kontinuitas Pasokan","brief":"Pusat distribusi berhenti beroperasi beberapa hari. Susun continuity plan.","discussion_questions":["Di titik mana aliran atau layanan terganggu?","Data dan kontrol apa yang diperlukan?","Apa trade-off biaya, waktu, layanan, dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pusat distribusi berhenti beroperasi beberapa hari. Susun continuity plan."},{"type":"praktikum","prompt":"Buat business continuity scenario untuk tiga kategori kritis."}]'::jsonb, '{"title":"Lab rantai pasok ritel","description":"Buat business continuity scenario untuk tiga kategori kritis.","inputs":["forecast dan stok","lead time dan kapasitas","biaya dan target layanan"],"outputs":["rencana aliran","KPI logistik","mitigasi risiko"]}'::jsonb),
(15, 'Biaya Logistik, KPI, dan Keberlanjutan', $lesson$# Biaya Logistik, KPI, dan Keberlanjutan

## Capaian pembelajaran
Mahasiswa mampu memetakan rantai pasok ritel, menganalisis keputusan persediaan dan distribusi, mengelola pemasok serta risiko, dan merancang perbaikan berbasis data.

## Materi inti
Biaya logistik meliputi transportasi, gudang, handling, persediaan, retur, administrasi, dan kegagalan. Total cost to serve membandingkan kanal atau pelanggan secara ujung ke ujung. KPI dapat mencakup OTIF, fill rate, perfect order, inventory days, cost per unit, damage, dan emisi. Hindari menekan biaya dengan mengorbankan layanan atau keselamatan.

## Studi kasus
Kanal same-day delivery tumbuh tetapi biaya dan emisi meningkat. Evaluasi trade-off.

## Praktikum
Buat dashboard KPI supply chain dan perhitungan biaya per order.

## Evaluasi mandiri
1. Petakan aliran barang, informasi, dana, dan tanggung jawab.
2. Nyatakan data, asumsi, dan indikator yang dipakai.
3. Evaluasi biaya, layanan, keselamatan, dan risiko.

## Catatan
Contoh merupakan latihan. Persyaratan transportasi, kepabeanan, dan keselamatan harus diverifikasi melalui sumber resmi terkini sesuai barang dan kegiatan.$lesson$, '["supply chain","forecast","lead time","inventory","fulfillment","service level"]'::jsonb, '{"title":"Biaya Logistik, KPI, dan Keberlanjutan","brief":"Kanal same-day delivery tumbuh tetapi biaya dan emisi meningkat. Evaluasi trade-off.","discussion_questions":["Di titik mana aliran atau layanan terganggu?","Data dan kontrol apa yang diperlukan?","Apa trade-off biaya, waktu, layanan, dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Kanal same-day delivery tumbuh tetapi biaya dan emisi meningkat. Evaluasi trade-off."},{"type":"praktikum","prompt":"Buat dashboard KPI supply chain dan perhitungan biaya per order."}]'::jsonb, '{"title":"Lab rantai pasok ritel","description":"Buat dashboard KPI supply chain dan perhitungan biaya per order.","inputs":["forecast dan stok","lead time dan kapasitas","biaya dan target layanan"],"outputs":["rencana aliran","KPI logistik","mitigasi risiko"]}'::jsonb),
(16, 'Simulasi Rantai Pasok Terintegrasi', $lesson$# Simulasi Rantai Pasok Terintegrasi

## Capaian pembelajaran
Mahasiswa mampu memetakan rantai pasok ritel, menganalisis keputusan persediaan dan distribusi, mengelola pemasok serta risiko, dan merancang perbaikan berbasis data.

## Materi inti
Simulasi menghubungkan forecast, pembelian, lead time pemasok, receiving, gudang, alokasi, replenishment, transportasi, dan retur. Uji dampak keputusan pada service level, modal kerja, biaya, dan risiko. Tetapkan asumsi dan aturan prioritas sebelum menjalankan skenario. Bandingkan baseline dan opsi alternatif, lalu jelaskan trade-off.

## Studi kasus
Demand naik 40% sementara lead time bertambah dua kali. Pilih respons rantai pasok.

## Praktikum
Bangun simulasi skenario supply chain dengan KPI dan post-mortem.

## Evaluasi mandiri
1. Petakan aliran barang, informasi, dana, dan tanggung jawab.
2. Nyatakan data, asumsi, dan indikator yang dipakai.
3. Evaluasi biaya, layanan, keselamatan, dan risiko.

## Catatan
Contoh merupakan latihan. Persyaratan transportasi, kepabeanan, dan keselamatan harus diverifikasi melalui sumber resmi terkini sesuai barang dan kegiatan.$lesson$, '["supply chain","forecast","lead time","inventory","fulfillment","service level"]'::jsonb, '{"title":"Simulasi Rantai Pasok Terintegrasi","brief":"Demand naik 40% sementara lead time bertambah dua kali. Pilih respons rantai pasok.","discussion_questions":["Di titik mana aliran atau layanan terganggu?","Data dan kontrol apa yang diperlukan?","Apa trade-off biaya, waktu, layanan, dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Demand naik 40% sementara lead time bertambah dua kali. Pilih respons rantai pasok."},{"type":"praktikum","prompt":"Bangun simulasi skenario supply chain dengan KPI dan post-mortem."}]'::jsonb, '{"title":"Lab rantai pasok ritel","description":"Bangun simulasi skenario supply chain dengan KPI dan post-mortem.","inputs":["forecast dan stok","lead time dan kapasitas","biaya dan target layanan"],"outputs":["rencana aliran","KPI logistik","mitigasi risiko"]}'::jsonb)
) as v(chapter_number,title,content,key_terms,case_study,exercises,simulation) where c.document_id='68d54d95-6dce-46d0-ad2e-0e726aa0025c'::uuid and c.chapter_number=v.chapter_number;
insert into public.retail_course_sources (chapter_id,source_type,title,authors,publication,publication_year,url,citation,access_note)
select c.id,s.source_type,s.title,s.authors,s.publication,s.publication_year,s.url,s.citation,s.access_note from public.retail_course_chapters c cross join (values ('book','Supply Chain Management: Strategy, Planning, and Operation','Sunil Chopra','Pearson',2022,'https://www.pearson.com/','Chopra, S. Supply Chain Management: Strategy, Planning, and Operation.','Textbook reference; consult institutional library edition.'),('book','Designing and Managing the Supply Chain','David Simchi-Levi, Philip Kaminsky, and Edith Simchi-Levi','McGraw Hill',2021,'https://www.mheducation.com/','Simchi-Levi et al. Designing and Managing the Supply Chain.','Supply chain design and management reference.'),('website','GS1 Standards','GS1','GS1',2025,'https://www.gs1.org/standards','GS1. Standards and identification specifications.','Official standards information.'),('government','Direktorat Jenderal Bea dan Cukai','Kementerian Keuangan Republik Indonesia','DJBC',2025,'https://www.beacukai.go.id/','Direktorat Jenderal Bea dan Cukai. Official customs guidance.','Verify current import/export requirements.')) s(source_type,title,authors,publication,publication_year,url,citation,access_note) where c.document_id='68d54d95-6dce-46d0-ad2e-0e726aa0025c'::uuid and not exists(select 1 from public.retail_course_sources x where x.chapter_id=c.id and x.title=s.title);
update public.retail_learning_assessments set title='Evaluasi Kompetensi: Manajemen Rantai Pasok',questions='[{"id":"q1","prompt":"Apa tujuan utama manajemen rantai pasok?","options":[{"id":"a","label":"Memenuhi kebutuhan pelanggan dengan biaya total, waktu, mutu, dan risiko seimbang","correct":true,"explanation":"Kinerja supply chain perlu dilihat secara menyeluruh."},{"id":"b","label":"Menekan biaya transportasi saja","correct":false,"explanation":"Biaya transportasi hanya salah satu komponen."},{"id":"c","label":"Menambah stok tanpa batas","correct":false,"explanation":"Stok berlebih mengikat modal dan meningkatkan risiko."}]},{"id":"q2","prompt":"Mengapa forecast perlu menyimpan asumsi dan versi?","options":[{"id":"a","label":"Agar perubahan dapat ditelusuri dan dievaluasi","correct":true,"explanation":"Forecast adalah estimasi yang perlu akuntabilitas."},{"id":"b","label":"Agar hasil selalu tepat","correct":false,"explanation":"Forecast tidak dapat menjamin ketepatan."},{"id":"c","label":"Agar stock-out tidak perlu dicatat","correct":false,"explanation":"Lost demand harus diperhitungkan."}]},{"id":"q3","prompt":"Apa tindakan tepat saat barang tidak sesuai tiba?","options":[{"id":"a","label":"Karantina, dokumentasikan, dan proses discrepancy sesuai otorisasi","correct":true,"explanation":"Barang bermasalah tidak boleh tercampur dengan stok normal."},{"id":"b","label":"Langsung masukkan ke stok siap jual","correct":false,"explanation":"Ini meningkatkan risiko kualitas dan akurasi."},{"id":"c","label":"Hapus PO","correct":false,"explanation":"Dokumen dan selisih harus tetap dapat ditelusuri."}]},{"id":"q4","prompt":"Apa fungsi safety stock?","options":[{"id":"a","label":"Buffer terhadap variasi permintaan dan lead time","correct":true,"explanation":"Buffer membantu menjaga service level."},{"id":"b","label":"Menghilangkan kebutuhan forecast","correct":false,"explanation":"Safety stock melengkapi perencanaan."},{"id":"c","label":"Menjamin tidak pernah ada overstock","correct":false,"explanation":"Buffer juga memiliki biaya dan risiko."}]},{"id":"q5","prompt":"Bagaimana membangun ketahanan rantai pasok?","options":[{"id":"a","label":"Visibilitas, alternatif pasokan, mitigasi, dan rencana pemulihan","correct":true,"explanation":"Resilience memerlukan persiapan dan respons."},{"id":"b","label":"Mengandalkan satu pemasok tanpa rencana cadangan","correct":false,"explanation":"Ketergantungan meningkatkan risiko gangguan."},{"id":"c","label":"Mengabaikan indikator risiko","correct":false,"explanation":"Indikator dini membantu tindakan sebelum krisis."}]}]'::jsonb,passing_score=70,updated_at=now() where document_id='68d54d95-6dce-46d0-ad2e-0e726aa0025c'::uuid;