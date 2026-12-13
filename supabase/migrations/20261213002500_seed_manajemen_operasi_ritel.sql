-- ORBITRA teaching draft: Manajemen Operasi Ritel, Semester 3.
-- Subject expert review required before publication.
update public.retail_course_chapters c set content=v.content,key_terms=v.key_terms,case_study=v.case_study,exercises=v.exercises,simulation=v.simulation,publication_status='review',updated_at=now() from (values
(1, $lesson$# Sistem operasi dan proposisi layanan ritel

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Operasi ritel mengubah produk, tenaga kerja, ruang, teknologi, dan proses menjadi pengalaman pelanggan. Sistem operasi harus menjaga ketersediaan, kecepatan, akurasi, keselamatan, dan biaya. Proposisi layanan menentukan janji yang harus diwujudkan pada setiap titik kontak.

Petakan frontstage yang terlihat pelanggan dan backstage yang mendukungnya. Ukur waktu tunggu, ketersediaan, akurasi, keluhan, dan produktivitas. Desain proses harus sesuai format toko dan segmen pelanggan.

## Studi kasus
Toko menjanjikan layanan cepat tetapi proses checkout lambat. Petakan sumber masalah.

## Praktikum
Buat service blueprint untuk proses belanja sampai pembayaran.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Sistem operasi dan proposisi layanan ritel","brief":"Toko menjanjikan layanan cepat tetapi proses checkout lambat. Petakan sumber masalah.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Toko menjanjikan layanan cepat tetapi proses checkout lambat. Petakan sumber masalah."},{"type":"praktikum","prompt":"Buat service blueprint untuk proses belanja sampai pembayaran."}]'::jsonb, '{"title":"Lab operasi toko","description":"Buat service blueprint untuk proses belanja sampai pembayaran.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(2, $lesson$# Peramalan permintaan dan perencanaan kapasitas

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Peramalan memperkirakan permintaan berdasarkan penjualan historis, musim, kalender, promosi, cuaca, dan faktor lokal. Metode sederhana seperti moving average dan exponential smoothing dapat menjadi baseline. Akurasi harus diukur dengan metrik yang sesuai dan dibandingkan antar kategori.

Forecast bukan angka pasti. Catat asumsi, outlier, stock-out yang membuat penjualan tercatat lebih rendah dari permintaan, dan perubahan assortment. Kapasitas staf, ruang, dan replenishment perlu disesuaikan dengan pola permintaan.

## Studi kasus
Forecast tidak memperhitungkan hari raya sehingga stok habis. Perbaiki proses perencanaan.

## Praktikum
Buat forecast mingguan dan hitung error dengan data latihan.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Peramalan permintaan dan perencanaan kapasitas","brief":"Forecast tidak memperhitungkan hari raya sehingga stok habis. Perbaiki proses perencanaan.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Forecast tidak memperhitungkan hari raya sehingga stok habis. Perbaiki proses perencanaan."},{"type":"praktikum","prompt":"Buat forecast mingguan dan hitung error dengan data latihan."}]'::jsonb, '{"title":"Lab operasi toko","description":"Buat forecast mingguan dan hitung error dengan data latihan.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(3, $lesson$# Desain proses dan standar kerja toko

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Desain proses menjelaskan urutan aktivitas, keputusan, input, output, dan pemilik. SOP yang baik menyatakan tujuan, ruang lingkup, peran, langkah, kontrol, bukti, dan eskalasi. Gunakan flowchart atau swimlane untuk menemukan duplikasi, antrean, dan handoff yang tidak jelas.

Standar kerja harus praktis, diuji di lapangan, dan diperbarui ketika proses berubah. Jangan membuat SOP hanya untuk audit tanpa memastikan staf dapat menjalankannya. Libatkan pengguna proses dan ukur kepatuhan serta hasil.

## Studi kasus
Penerimaan barang memerlukan input data berulang dan sering salah. Rancang ulang proses.

## Praktikum
Buat SOP penerimaan barang dengan titik kontrol dan bukti.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Desain proses dan standar kerja toko","brief":"Penerimaan barang memerlukan input data berulang dan sering salah. Rancang ulang proses.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Penerimaan barang memerlukan input data berulang dan sering salah. Rancang ulang proses."},{"type":"praktikum","prompt":"Buat SOP penerimaan barang dengan titik kontrol dan bukti."}]'::jsonb, '{"title":"Lab operasi toko","description":"Buat SOP penerimaan barang dengan titik kontrol dan bukti.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(4, $lesson$# Layout toko dan aliran pelanggan

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Layout memengaruhi navigasi, visibilitas, aksesibilitas, keselamatan, dan produktivitas ruang. Format grid, racetrack, free-flow, dan hybrid memiliki karakteristik berbeda. Rancang aliran pelanggan berdasarkan kategori, misi belanja, ruang, antrean, dan titik layanan.

Jangan mengorbankan jalur evakuasi atau aksesibilitas demi display. Ukur penjualan per luas, dwell time dengan metode yang sah, kemudahan pencarian, dan kepadatan. Uji perubahan layout secara bertahap.

## Studi kasus
Pelanggan kesulitan menemukan produk kebutuhan pokok. Evaluasi layout dan signage.

## Praktikum
Buat sketsa layout dan alur pelanggan untuk toko 200 meter persegi.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Layout toko dan aliran pelanggan","brief":"Pelanggan kesulitan menemukan produk kebutuhan pokok. Evaluasi layout dan signage.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pelanggan kesulitan menemukan produk kebutuhan pokok. Evaluasi layout dan signage."},{"type":"praktikum","prompt":"Buat sketsa layout dan alur pelanggan untuk toko 200 meter persegi."}]'::jsonb, '{"title":"Lab operasi toko","description":"Buat sketsa layout dan alur pelanggan untuk toko 200 meter persegi.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(5, $lesson$# Manajemen antrean dan checkout

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Antrean terbentuk ketika laju kedatangan mendekati atau melebihi kapasitas layanan. Pengelolaan mencakup jumlah kasir, pembagian tugas, express lane, self-checkout bila sesuai, dan informasi waktu tunggu. Variasi kedatangan membuat rata-rata harian tidak cukup untuk merancang kapasitas.

Pantau waktu tunggu median dan persentil, panjang antrean, abandoned queue, kesalahan transaksi, dan kebutuhan bantuan. Perhatikan akses bagi lansia dan pelanggan berkebutuhan khusus. Teknologi harus memiliki prosedur fallback.

## Studi kasus
Antrean panjang hanya terjadi pada jam pulang kerja. Buat staffing plan dan desain antrean.

## Praktikum
Simulasikan kapasitas kasir berdasarkan arrival rate dan service time.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Manajemen antrean dan checkout","brief":"Antrean panjang hanya terjadi pada jam pulang kerja. Buat staffing plan dan desain antrean.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Antrean panjang hanya terjadi pada jam pulang kerja. Buat staffing plan dan desain antrean."},{"type":"praktikum","prompt":"Simulasikan kapasitas kasir berdasarkan arrival rate dan service time."}]'::jsonb, '{"title":"Lab operasi toko","description":"Simulasikan kapasitas kasir berdasarkan arrival rate dan service time.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(6, $lesson$# Pengadaan, penerimaan, dan penyimpanan barang

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Penerimaan memeriksa kesesuaian PO, dokumen pengiriman, kuantitas, mutu, kondisi, lot, dan tanggal kedaluwarsa. Barang bermasalah dipisahkan dan dicatat sebelum keputusan retur atau penerimaan bersyarat. Penyimpanan mengikuti karakter produk, keselamatan, suhu, dan rotasi stok.

Pemisahan area inbound, karantina, penyimpanan, dan outbound mengurangi salah ambil. Gunakan label lokasi dan pencatatan pergerakan. Dokumen penerimaan menjadi dasar pembaruan stok dan proses faktur.

## Studi kasus
Barang diterima tanpa PO dan jumlahnya berbeda. Tentukan alur pengecualian.

## Praktikum
Buat checklist receiving dan layout zona gudang.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Pengadaan, penerimaan, dan penyimpanan barang","brief":"Barang diterima tanpa PO dan jumlahnya berbeda. Tentukan alur pengecualian.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Barang diterima tanpa PO dan jumlahnya berbeda. Tentukan alur pengecualian."},{"type":"praktikum","prompt":"Buat checklist receiving dan layout zona gudang."}]'::jsonb, '{"title":"Lab operasi toko","description":"Buat checklist receiving dan layout zona gudang.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(7, $lesson$# Replenishment dan ketersediaan barang

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Replenishment mengisi kembali stok berdasarkan permintaan, lead time, safety stock, minimum display, dan kebijakan kategori. Titik pemesanan ulang dapat dihitung dari permintaan selama lead time ditambah buffer sesuai variabilitas. Parameter perlu ditinjau karena permintaan dan lead time berubah.

Bedakan stok gudang, stok display, stok transit, dan stok yang sudah dialokasikan. Pantau stock-out, overstock, fill rate, dan lost sales. Sistem rekomendasi harus memeriksa pack size, minimum order, dan kapasitas penyimpanan.

## Studi kasus
Produk cepat habis meski total stok toko masih tinggi karena berada di gudang. Perbaiki replenishment display.

## Praktikum
Hitung reorder point dan safety stock dari data latihan.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Replenishment dan ketersediaan barang","brief":"Produk cepat habis meski total stok toko masih tinggi karena berada di gudang. Perbaiki replenishment display.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Produk cepat habis meski total stok toko masih tinggi karena berada di gudang. Perbaiki replenishment display."},{"type":"praktikum","prompt":"Hitung reorder point dan safety stock dari data latihan."}]'::jsonb, '{"title":"Lab operasi toko","description":"Hitung reorder point dan safety stock dari data latihan.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(8, $lesson$# Pengendalian persediaan dan cycle counting

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Pengendalian persediaan menjaga akurasi kuantitas dan nilai. Cycle counting menghitung sebagian SKU secara terjadwal berdasarkan nilai, risiko, dan kecepatan pergerakan. ABC analysis membantu menentukan prioritas, tetapi item murah yang kritis tetap memerlukan kontrol.

Selisih fisik perlu diklasifikasi: penerimaan, penjualan, transfer, retur, kerusakan, atau shrinkage. Koreksi sistem harus disetujui dan memiliki bukti. Ukur inventory accuracy dan root cause berulang.

## Studi kasus
SKU A memiliki selisih berulang dan stok sistem tidak akurat. Susun jadwal cycle count.

## Praktikum
Buat klasifikasi ABC dan jadwal cycle count mingguan.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Pengendalian persediaan dan cycle counting","brief":"SKU A memiliki selisih berulang dan stok sistem tidak akurat. Susun jadwal cycle count.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"SKU A memiliki selisih berulang dan stok sistem tidak akurat. Susun jadwal cycle count."},{"type":"praktikum","prompt":"Buat klasifikasi ABC dan jadwal cycle count mingguan."}]'::jsonb, '{"title":"Lab operasi toko","description":"Buat klasifikasi ABC dan jadwal cycle count mingguan.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(9, $lesson$# Manajemen pemasok dan service level

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Kinerja pemasok dinilai melalui ketepatan waktu, kelengkapan, mutu, akurasi dokumen, respons klaim, dan stabilitas lead time. Service level agreement menetapkan ukuran, metode pengukuran, tanggung jawab, pengecualian, dan eskalasi.

Jangan memilih pemasok hanya berdasarkan harga. Pertimbangkan total landed cost, risiko konsentrasi, kapasitas, kepatuhan, dan kesinambungan pasokan. Review kinerja berkala dan dokumentasikan perubahan kesepakatan.

## Studi kasus
Pemasok murah sering terlambat dan menyebabkan stock-out. Bandingkan total biaya.

## Praktikum
Buat scorecard pemasok dan rencana perbaikan SLA.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Manajemen pemasok dan service level","brief":"Pemasok murah sering terlambat dan menyebabkan stock-out. Bandingkan total biaya.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pemasok murah sering terlambat dan menyebabkan stock-out. Bandingkan total biaya."},{"type":"praktikum","prompt":"Buat scorecard pemasok dan rencana perbaikan SLA."}]'::jsonb, '{"title":"Lab operasi toko","description":"Buat scorecard pemasok dan rencana perbaikan SLA.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(10, $lesson$# Mutu, keamanan, dan standar layanan

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Manajemen mutu mencegah cacat dan ketidaksesuaian sejak proses, bukan hanya memeriksa hasil akhir. Standar layanan dapat mencakup kebersihan, keakuratan label harga, kualitas produk, waktu checkout, dan penanganan komplain. Gunakan checklist, sampling, audit, dan tindakan korektif.

Produk pangan, kosmetik, elektronik, dan kategori tertentu memiliki persyaratan keselamatan tersendiri. Isolasi produk bermasalah dan jalankan traceability. Jangan menjual produk yang status keamanannya belum jelas.

## Studi kasus
Pelanggan melaporkan produk rusak dan beberapa unit lot sama masih di rak. Susun tindakan.

## Praktikum
Buat quality checklist pembukaan toko dan inspeksi produk.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Mutu, keamanan, dan standar layanan","brief":"Pelanggan melaporkan produk rusak dan beberapa unit lot sama masih di rak. Susun tindakan.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pelanggan melaporkan produk rusak dan beberapa unit lot sama masih di rak. Susun tindakan."},{"type":"praktikum","prompt":"Buat quality checklist pembukaan toko dan inspeksi produk."}]'::jsonb, '{"title":"Lab operasi toko","description":"Buat quality checklist pembukaan toko dan inspeksi produk.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(11, $lesson$# Produktivitas tenaga kerja dan penjadwalan

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Produktivitas operasi menghubungkan output dengan input tenaga kerja dan sumber daya. Jadwal harus mengikuti pola trafik, transaksi, penerimaan barang, kebersihan, dan tugas rutin. Pastikan kompetensi yang dibutuhkan tersedia di setiap shift.

Metrik seperti transaksi per jam kerja perlu dibaca bersama waktu tunggu, kesalahan, keselamatan, dan kepuasan. Optimasi tidak boleh menghasilkan kelelahan atau pelanggaran aturan. Gunakan data interval waktu dan tinjau jadwal secara berkala.

## Studi kasus
Toko ramai tetapi staf banyak melakukan pekerjaan ulang. Analisis produktivitas.

## Praktikum
Buat roster berdasarkan trafik dan beban kerja per aktivitas.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Produktivitas tenaga kerja dan penjadwalan","brief":"Toko ramai tetapi staf banyak melakukan pekerjaan ulang. Analisis produktivitas.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Toko ramai tetapi staf banyak melakukan pekerjaan ulang. Analisis produktivitas."},{"type":"praktikum","prompt":"Buat roster berdasarkan trafik dan beban kerja per aktivitas."}]'::jsonb, '{"title":"Lab operasi toko","description":"Buat roster berdasarkan trafik dan beban kerja per aktivitas.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(12, $lesson$# Keselamatan operasional dan manajemen risiko

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Risiko operasional mencakup kebakaran, terpeleset, pengangkatan beban, listrik, penyimpanan, keamanan, gangguan sistem, dan bencana. Risk assessment mengidentifikasi bahaya, pihak terdampak, kemungkinan, dampak, kontrol, dan tindakan tambahan.

Gunakan hierarki pengendalian: eliminasi, substitusi, rekayasa, administratif, dan APD. Simulasikan keadaan darurat, jalur evakuasi, komunikasi, dan pemulihan. Catat insiden dan near miss sebagai bahan pembelajaran.

## Studi kasus
Rak tinggi tidak stabil di area pelanggan. Buat penilaian risiko dan kontrol.

## Praktikum
Susun risk register untuk area penjualan, kasir, dan gudang.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Keselamatan operasional dan manajemen risiko","brief":"Rak tinggi tidak stabil di area pelanggan. Buat penilaian risiko dan kontrol.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Rak tinggi tidak stabil di area pelanggan. Buat penilaian risiko dan kontrol."},{"type":"praktikum","prompt":"Susun risk register untuk area penjualan, kasir, dan gudang."}]'::jsonb, '{"title":"Lab operasi toko","description":"Susun risk register untuk area penjualan, kasir, dan gudang.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(13, $lesson$# Omnichannel fulfillment dan reverse logistics

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Omnichannel fulfillment mengoordinasikan pesanan lintas kanal, stok, picking, packing, pengiriman, pickup, dan status pelanggan. Model dapat mencakup ship-from-store, click-and-collect, dan pengiriman dari gudang. Sistem harus mencegah overselling dan menyediakan proses pengecualian.

Reverse logistics menangani retur, barang gagal kirim, perbaikan, refurbish, dan pengembalian ke pemasok. Tentukan kondisi barang, keputusan disposition, refund, dan pembaruan stok. Ukur order cycle time, perfect order rate, biaya pemenuhan, dan retur.

## Studi kasus
Pesanan online dibatalkan karena stok toko tidak sinkron. Perbaiki orkestrasi stok dan fulfillment.

## Praktikum
Petakan proses click-and-collect beserta pengecualian dan retur.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Omnichannel fulfillment dan reverse logistics","brief":"Pesanan online dibatalkan karena stok toko tidak sinkron. Perbaiki orkestrasi stok dan fulfillment.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pesanan online dibatalkan karena stok toko tidak sinkron. Perbaiki orkestrasi stok dan fulfillment."},{"type":"praktikum","prompt":"Petakan proses click-and-collect beserta pengecualian dan retur."}]'::jsonb, '{"title":"Lab operasi toko","description":"Petakan proses click-and-collect beserta pengecualian dan retur.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(14, $lesson$# Lean retail dan perbaikan berkelanjutan

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Lean berfokus pada nilai pelanggan dan pengurangan pemborosan seperti menunggu, gerakan berlebih, persediaan berlebih, cacat, proses ulang, dan transportasi. Value stream mapping menunjukkan aliran material dan informasi. Kaizen mendorong perbaikan kecil berulang dengan partisipasi tim.

Jangan mengurangi aktivitas yang diperlukan untuk keselamatan atau kontrol. Tetapkan baseline, hipotesis, uji coba, hasil, dan standardisasi. Gunakan PDCA untuk belajar dari perubahan dan mencegah masalah berulang.

## Studi kasus
Penerimaan barang sering menunggu persetujuan manual. Identifikasi waste dan desain pilot.

## Praktikum
Buat value stream map dan eksperimen PDCA untuk proses receiving.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Lean retail dan perbaikan berkelanjutan","brief":"Penerimaan barang sering menunggu persetujuan manual. Identifikasi waste dan desain pilot.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Penerimaan barang sering menunggu persetujuan manual. Identifikasi waste dan desain pilot."},{"type":"praktikum","prompt":"Buat value stream map dan eksperimen PDCA untuk proses receiving."}]'::jsonb, '{"title":"Lab operasi toko","description":"Buat value stream map dan eksperimen PDCA untuk proses receiving.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(15, $lesson$# Kinerja operasi dan dashboard toko

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Dashboard operasi menghubungkan ketersediaan, penjualan, layanan, tenaga kerja, mutu, keselamatan, dan biaya. KPI perlu memiliki definisi, sumber, frekuensi, pemilik, target, serta aturan eskalasi. Contoh metrik: on-shelf availability, stock accuracy, fill rate, shrinkage, queue time, perfect order, dan sales per labor hour.

Hindari target yang mendorong perilaku tidak sehat. Analisis tren dan akar masalah, bukan hanya ranking cabang. Pastikan data dapat ditelusuri ke transaksi atau observasi sumber.

## Studi kasus
Cabang terbaik dalam omzet ternyata memiliki stock-out dan keluhan tertinggi. Buat balanced scorecard.

## Praktikum
Rancang dashboard operasi harian dan rapat evaluasi mingguan.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Kinerja operasi dan dashboard toko","brief":"Cabang terbaik dalam omzet ternyata memiliki stock-out dan keluhan tertinggi. Buat balanced scorecard.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Cabang terbaik dalam omzet ternyata memiliki stock-out dan keluhan tertinggi. Buat balanced scorecard."},{"type":"praktikum","prompt":"Rancang dashboard operasi harian dan rapat evaluasi mingguan."}]'::jsonb, '{"title":"Lab operasi toko","description":"Rancang dashboard operasi harian dan rapat evaluasi mingguan.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(16, $lesson$# Proyek peningkatan operasi toko

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Proyek akhir memilih masalah dengan dampak pelanggan atau biaya yang nyata, mengumpulkan baseline, mencari akar sebab, menguji solusi, dan mengevaluasi hasil. Contoh: akurasi stok, waktu checkout, shrinkage, penerimaan barang, atau pemenuhan pesanan online.

Gunakan metode PDCA atau DMAIC secara proporsional. Tetapkan pemilik, jadwal, risiko, biaya, dan indikator penjaga. Dokumentasikan hasil yang tidak sesuai harapan dan rencana keberlanjutan.

## Studi kasus
Toko memiliki stock-out tinggi sekaligus overstock. Rancang proyek perbaikan 60 hari.

## Praktikum
Presentasikan charter proyek, baseline, analisis akar sebab, pilot, hasil, dan standardisasi.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Proyek peningkatan operasi toko","brief":"Toko memiliki stock-out tinggi sekaligus overstock. Rancang proyek perbaikan 60 hari.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Toko memiliki stock-out tinggi sekaligus overstock. Rancang proyek perbaikan 60 hari."},{"type":"praktikum","prompt":"Presentasikan charter proyek, baseline, analisis akar sebab, pilot, hasil, dan standardisasi."}]'::jsonb, '{"title":"Lab operasi toko","description":"Presentasikan charter proyek, baseline, analisis akar sebab, pilot, hasil, dan standardisasi.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb)
) as v(chapter_number,content,key_terms,case_study,exercises,simulation) where c.document_id='d67253ad-83c4-49e0-8aac-a74fc46c3918'::uuid and c.chapter_number=v.chapter_number;
insert into public.retail_course_sources (chapter_id,source_type,title,authors,publication,publication_year,url,citation,access_note)
select c.id,s.source_type,s.title,s.authors,s.publication,s.publication_year,s.url,s.citation,s.access_note from public.retail_course_chapters c cross join (values ('book','Operations Management','Nigel Slack, Alistair Brandon-Jones, and Robert Johnston','Pearson',2022,'https://www.pearson.com/','Slack, N., Brandon-Jones, A., & Johnston, R. Operations Management.','Operations management textbook reference.'),('standard','ISO 9001:2015 Quality management systems','International Organization for Standardization','ISO',2015,'https://www.iso.org/standard/62085.html','ISO. (2015). ISO 9001:2015.','Quality management standard; consult licensed official text.'),('website','Badan Standardisasi Nasional','Badan Standardisasi Nasional Republik Indonesia','BSN',2025,'https://bsn.go.id/','BSN. Official Indonesian standards information.','Official standards information and catalogue.')) s(source_type,title,authors,publication,publication_year,url,citation,access_note) where c.document_id='d67253ad-83c4-49e0-8aac-a74fc46c3918'::uuid and not exists(select 1 from public.retail_course_sources x where x.chapter_id=c.id and x.title=s.title);
update public.retail_learning_assessments set title='Evaluasi Kompetensi: Manajemen Operasi Ritel',questions='[{"id":"q1","prompt":"Apa tujuan utama manajemen operasi ritel?","options":[{"id":"a","label":"Menyelaraskan proses, sumber daya, data, dan kontrol dengan kebutuhan pelanggan","correct":true,"explanation":"Kinerja ritel memerlukan koordinasi proses ujung ke ujung."},{"id":"b","label":"Mengejar satu KPI tanpa melihat dampak lain","correct":false,"explanation":"Optimasi satu metrik dapat merusak layanan atau kontrol."},{"id":"c","label":"Menghilangkan semua prosedur","correct":false,"explanation":"Prosedur yang tepat menjaga konsistensi dan keselamatan."}]},{"id":"q2","prompt":"Bagaimana menyelidiki selisih operasional?","options":[{"id":"a","label":"Telusuri bukti, alur proses, waktu, dan pihak terkait sebelum koreksi","correct":true,"explanation":"Investigasi berbasis bukti mencegah koreksi yang keliru."},{"id":"b","label":"Menghapus selisih dari sistem","correct":false,"explanation":"Selisih perlu dicatat dan ditindaklanjuti."},{"id":"c","label":"Menyalahkan staf tanpa pemeriksaan","correct":false,"explanation":"Akar sebab bisa berasal dari proses atau sistem."}]},{"id":"q3","prompt":"Mengapa KPI harus memiliki definisi dan pemilik?","options":[{"id":"a","label":"Agar pengukuran konsisten dan tindakan korektif jelas","correct":true,"explanation":"Definisi dan akuntabilitas membuat KPI dapat digunakan."},{"id":"b","label":"Agar target dapat diubah setelah hasil terlihat","correct":false,"explanation":"Perubahan target harus transparan dan terdokumentasi."},{"id":"c","label":"Agar tidak perlu memeriksa kualitas data","correct":false,"explanation":"Validitas data tetap diperlukan."}]},{"id":"q4","prompt":"Apa prinsip perbaikan proses yang baik?","options":[{"id":"a","label":"Tetapkan baseline, uji solusi, ukur hasil, lalu standardisasi","correct":true,"explanation":"Perbaikan perlu bukti dan pembelajaran."},{"id":"b","label":"Mengubah banyak hal sekaligus tanpa pengukuran","correct":false,"explanation":"Penyebab perubahan sulit diketahui."},{"id":"c","label":"Menghapus kontrol keselamatan untuk mempercepat proses","correct":false,"explanation":"Keselamatan dan kepatuhan tidak boleh dikorbankan."}]},{"id":"q5","prompt":"Apa yang harus diperhatikan saat merancang kapasitas?","options":[{"id":"a","label":"Variasi permintaan, waktu layanan, kompetensi, dan batas kerja aman","correct":true,"explanation":"Kapasitas harus memenuhi permintaan tanpa merusak layanan."},{"id":"b","label":"Rata-rata bulanan saja","correct":false,"explanation":"Puncak permintaan dan variasi interval perlu dipertimbangkan."},{"id":"c","label":"Jumlah pegawai tanpa melihat keterampilan","correct":false,"explanation":"Kompetensi juga menentukan kapasitas efektif."}]}]'::jsonb,passing_score=70,updated_at=now() where document_id='d67253ad-83c4-49e0-8aac-a74fc46c3918'::uuid;