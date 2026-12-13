-- ORBITRA teaching draft: Semester 1 Masalah dan Inovasi Ritel / Digital Systems.
-- Academic and security review required before publication.
update public.retail_course_chapters c set content=v.content,key_terms=v.key_terms,case_study=v.case_study,exercises=v.exercises,simulation=v.simulation,publication_status='review',updated_at=now() from (values
(1, $lesson$# Literasi digital dan arsitektur sistem

## Capaian pembelajaran
Mahasiswa mampu menganalisis kebutuhan teknologi ritel, merancang aliran data dan kontrol, mengevaluasi risiko, serta menyusun solusi digital yang dapat diuji.

## Materi inti
Literasi digital adalah kemampuan menggunakan, mengevaluasi, dan melindungi informasi melalui teknologi. Arsitektur sistem menjelaskan bagaimana aplikasi, perangkat, data, jaringan, dan pengguna saling terhubung. Dalam ritel, POS, katalog produk, inventori, CRM, marketplace, dan pelaporan harus bertukar data dengan aturan yang jelas.

Mulai dari kebutuhan bisnis, bukan merek perangkat lunak. Petakan pengguna, proses, data, integrasi, keamanan, dan titik kegagalan. Bedakan sistem pencatatan transaksi dari sistem analitik. Dokumentasikan sumber kebenaran untuk harga, produk, pelanggan, dan stok.

## Studi kasus
Toko memakai aplikasi terpisah untuk stok dan penjualan sehingga angka berbeda. Buat peta sistem dan sumber data utama.

## Praktikum
Gambar arsitektur sederhana sistem toko dari POS hingga dashboard.

## Evaluasi mandiri
1. Nyatakan masalah bisnis dan pengguna yang terdampak.
2. Petakan data, proses, kontrol, dan risiko.
3. Tentukan indikator keberhasilan dan batas implementasi.

## Catatan
Contoh arsitektur dan konfigurasi bersifat pembelajaran. Validasi keamanan, privasi, dan kepatuhan sebelum digunakan pada sistem produksi.$lesson$, '["arsitektur sistem","data ritel","integrasi","keamanan","evaluasi manfaat"]'::jsonb, '{"brief":"Toko memakai aplikasi terpisah untuk stok dan penjualan sehingga angka berbeda. Buat peta sistem dan sumber data utama.","title":"Literasi digital dan arsitektur sistem","discussion_questions":["Apa masalah bisnis yang ingin diselesaikan?","Data dan kontrol apa yang dibutuhkan?","Bagaimana menguji manfaat dan mengurangi risiko?"]}'::jsonb, '[{"type":"analisis","prompt":"Toko memakai aplikasi terpisah untuk stok dan penjualan sehingga angka berbeda. Buat peta sistem dan sumber data utama."},{"type":"praktikum","prompt":"Gambar arsitektur sederhana sistem toko dari POS hingga dashboard."}]'::jsonb, '{"title":"Lab inovasi dan sistem ritel","inputs":["proses saat ini","kebutuhan pengguna","batasan sistem"],"outputs":["rancangan solusi","test case","indikator manfaat"],"description":"Gambar arsitektur sederhana sistem toko dari POS hingga dashboard."}'::jsonb),
(2, $lesson$# Proses bisnis dan kebutuhan informasi

## Capaian pembelajaran
Mahasiswa mampu menganalisis kebutuhan teknologi ritel, merancang aliran data dan kontrol, mengevaluasi risiko, serta menyusun solusi digital yang dapat diuji.

## Materi inti
Sistem informasi harus mendukung proses yang benar. Petakan proses saat ini, pengguna, input, output, keputusan, hambatan, dan kontrol. Gunakan SIPOC atau swimlane untuk memperjelas perpindahan tanggung jawab. Kebutuhan fungsional menjelaskan apa yang sistem lakukan; nonfungsional mencakup keamanan, kinerja, ketersediaan, aksesibilitas, dan skalabilitas.

Prioritaskan kebutuhan berdasarkan dampak, risiko, biaya, dan urgensi. Validasi dengan pengguna lapangan, bukan hanya asumsi manajemen. Tuliskan acceptance criteria yang dapat diuji.

## Studi kasus
Permintaan aplikasi baru hanya berbunyi “harus lebih cepat”. Ubah menjadi kebutuhan yang terukur.

## Praktikum
Susun requirement brief untuk proses penerimaan barang dan pembaruan stok.

## Evaluasi mandiri
1. Nyatakan masalah bisnis dan pengguna yang terdampak.
2. Petakan data, proses, kontrol, dan risiko.
3. Tentukan indikator keberhasilan dan batas implementasi.

## Catatan
Contoh arsitektur dan konfigurasi bersifat pembelajaran. Validasi keamanan, privasi, dan kepatuhan sebelum digunakan pada sistem produksi.$lesson$, '["arsitektur sistem","data ritel","integrasi","keamanan","evaluasi manfaat"]'::jsonb, '{"brief":"Permintaan aplikasi baru hanya berbunyi “harus lebih cepat”. Ubah menjadi kebutuhan yang terukur.","title":"Proses bisnis dan kebutuhan informasi","discussion_questions":["Apa masalah bisnis yang ingin diselesaikan?","Data dan kontrol apa yang dibutuhkan?","Bagaimana menguji manfaat dan mengurangi risiko?"]}'::jsonb, '[{"type":"analisis","prompt":"Permintaan aplikasi baru hanya berbunyi “harus lebih cepat”. Ubah menjadi kebutuhan yang terukur."},{"type":"praktikum","prompt":"Susun requirement brief untuk proses penerimaan barang dan pembaruan stok."}]'::jsonb, '{"title":"Lab inovasi dan sistem ritel","inputs":["proses saat ini","kebutuhan pengguna","batasan sistem"],"outputs":["rancangan solusi","test case","indikator manfaat"],"description":"Susun requirement brief untuk proses penerimaan barang dan pembaruan stok."}'::jsonb),
(3, $lesson$# POS, ERP, CRM, dan sistem operasional

## Capaian pembelajaran
Mahasiswa mampu menganalisis kebutuhan teknologi ritel, merancang aliran data dan kontrol, mengevaluasi risiko, serta menyusun solusi digital yang dapat diuji.

## Materi inti
POS mencatat transaksi; ERP mengintegrasikan proses lintas fungsi; CRM mengelola interaksi pelanggan; WMS mengelola gudang; OMS mengoordinasikan pesanan lintas kanal. Sistem-sistem ini memiliki fungsi berbeda tetapi membutuhkan data konsisten.

Tentukan master data produk, pelanggan, pemasok, lokasi, dan harga. Rancang alur transaksi dari checkout hingga pembaruan stok, jurnal, dan data pelanggan sesuai izin. Periksa integrasi retur, diskon, pajak, dan pembatalan. Jangan menganggap pemasangan sistem otomatis memperbaiki proses yang buruk.

## Studi kasus
POS berhasil menjual produk tetapi stok gudang tidak berubah. Telusuri alur integrasi.

## Praktikum
Buat diagram aliran data transaksi POS ke stok, keuangan, dan CRM.

## Evaluasi mandiri
1. Nyatakan masalah bisnis dan pengguna yang terdampak.
2. Petakan data, proses, kontrol, dan risiko.
3. Tentukan indikator keberhasilan dan batas implementasi.

## Catatan
Contoh arsitektur dan konfigurasi bersifat pembelajaran. Validasi keamanan, privasi, dan kepatuhan sebelum digunakan pada sistem produksi.$lesson$, '["arsitektur sistem","data ritel","integrasi","keamanan","evaluasi manfaat"]'::jsonb, '{"brief":"POS berhasil menjual produk tetapi stok gudang tidak berubah. Telusuri alur integrasi.","title":"POS, ERP, CRM, dan sistem operasional","discussion_questions":["Apa masalah bisnis yang ingin diselesaikan?","Data dan kontrol apa yang dibutuhkan?","Bagaimana menguji manfaat dan mengurangi risiko?"]}'::jsonb, '[{"type":"analisis","prompt":"POS berhasil menjual produk tetapi stok gudang tidak berubah. Telusuri alur integrasi."},{"type":"praktikum","prompt":"Buat diagram aliran data transaksi POS ke stok, keuangan, dan CRM."}]'::jsonb, '{"title":"Lab inovasi dan sistem ritel","inputs":["proses saat ini","kebutuhan pengguna","batasan sistem"],"outputs":["rancangan solusi","test case","indikator manfaat"],"description":"Buat diagram aliran data transaksi POS ke stok, keuangan, dan CRM."}'::jsonb),
(4, $lesson$# Basis data dan model data ritel

## Capaian pembelajaran
Mahasiswa mampu menganalisis kebutuhan teknologi ritel, merancang aliran data dan kontrol, mengevaluasi risiko, serta menyusun solusi digital yang dapat diuji.

## Materi inti
Basis data menyimpan data terstruktur agar dapat dicari, diperbarui, dan dianalisis. Model relasional menggunakan tabel, primary key, foreign key, dan aturan integritas. Entitas ritel umum meliputi produk, SKU, cabang, pemasok, pelanggan, transaksi, detail transaksi, dan pembayaran.

Hindari duplikasi dan data yang tidak konsisten. Pisahkan transaksi header dan item, gunakan tipe data sesuai, serta tentukan aturan null dan unique. Pahami relasi satu-ke-banyak dan banyak-ke-banyak. Backup, hak akses, dan audit perubahan merupakan bagian desain, bukan tambahan belakangan.

## Studi kasus
Nama produk sama memiliki SKU berbeda. Rancang model data yang mencegah kebingungan identitas.

## Praktikum
Gambar ERD sederhana untuk produk, cabang, stok, transaksi, dan detail transaksi.

## Evaluasi mandiri
1. Nyatakan masalah bisnis dan pengguna yang terdampak.
2. Petakan data, proses, kontrol, dan risiko.
3. Tentukan indikator keberhasilan dan batas implementasi.

## Catatan
Contoh arsitektur dan konfigurasi bersifat pembelajaran. Validasi keamanan, privasi, dan kepatuhan sebelum digunakan pada sistem produksi.$lesson$, '["arsitektur sistem","data ritel","integrasi","keamanan","evaluasi manfaat"]'::jsonb, '{"brief":"Nama produk sama memiliki SKU berbeda. Rancang model data yang mencegah kebingungan identitas.","title":"Basis data dan model data ritel","discussion_questions":["Apa masalah bisnis yang ingin diselesaikan?","Data dan kontrol apa yang dibutuhkan?","Bagaimana menguji manfaat dan mengurangi risiko?"]}'::jsonb, '[{"type":"analisis","prompt":"Nama produk sama memiliki SKU berbeda. Rancang model data yang mencegah kebingungan identitas."},{"type":"praktikum","prompt":"Gambar ERD sederhana untuk produk, cabang, stok, transaksi, dan detail transaksi."}]'::jsonb, '{"title":"Lab inovasi dan sistem ritel","inputs":["proses saat ini","kebutuhan pengguna","batasan sistem"],"outputs":["rancangan solusi","test case","indikator manfaat"],"description":"Gambar ERD sederhana untuk produk, cabang, stok, transaksi, dan detail transaksi."}'::jsonb),
(5, $lesson$# Kualitas data dan master data

## Capaian pembelajaran
Mahasiswa mampu menganalisis kebutuhan teknologi ritel, merancang aliran data dan kontrol, mengevaluasi risiko, serta menyusun solusi digital yang dapat diuji.

## Materi inti
Kualitas data mencakup akurasi, kelengkapan, konsistensi, ketepatan waktu, validitas, dan keunikan. Master data menjadi acuan bersama bagi produk, pelanggan, pemasok, dan lokasi. Kesalahan master data dapat memengaruhi harga, stok, laporan, dan layanan.

Buat aturan format, pemilik data, proses persetujuan, deduplikasi, dan audit perubahan. Ukur kualitas dengan indikator seperti persentase field wajib terisi, duplikasi SKU, atau keterlambatan pembaruan. Koreksi harus memiliki jejak dan tidak menghapus sejarah penting.

## Studi kasus
SKU ganda membuat laporan kategori salah. Susun prosedur pembersihan dan pencegahan.

## Praktikum
Audit dataset produk dan buat aturan validasi master data.

## Evaluasi mandiri
1. Nyatakan masalah bisnis dan pengguna yang terdampak.
2. Petakan data, proses, kontrol, dan risiko.
3. Tentukan indikator keberhasilan dan batas implementasi.

## Catatan
Contoh arsitektur dan konfigurasi bersifat pembelajaran. Validasi keamanan, privasi, dan kepatuhan sebelum digunakan pada sistem produksi.$lesson$, '["arsitektur sistem","data ritel","integrasi","keamanan","evaluasi manfaat"]'::jsonb, '{"brief":"SKU ganda membuat laporan kategori salah. Susun prosedur pembersihan dan pencegahan.","title":"Kualitas data dan master data","discussion_questions":["Apa masalah bisnis yang ingin diselesaikan?","Data dan kontrol apa yang dibutuhkan?","Bagaimana menguji manfaat dan mengurangi risiko?"]}'::jsonb, '[{"type":"analisis","prompt":"SKU ganda membuat laporan kategori salah. Susun prosedur pembersihan dan pencegahan."},{"type":"praktikum","prompt":"Audit dataset produk dan buat aturan validasi master data."}]'::jsonb, '{"title":"Lab inovasi dan sistem ritel","inputs":["proses saat ini","kebutuhan pengguna","batasan sistem"],"outputs":["rancangan solusi","test case","indikator manfaat"],"description":"Audit dataset produk dan buat aturan validasi master data."}'::jsonb),
(6, $lesson$# Integrasi API dan pertukaran data

## Capaian pembelajaran
Mahasiswa mampu menganalisis kebutuhan teknologi ritel, merancang aliran data dan kontrol, mengevaluasi risiko, serta menyusun solusi digital yang dapat diuji.

## Materi inti
API memungkinkan aplikasi bertukar data melalui kontrak endpoint, metode, autentikasi, skema, dan respons. Integrasi harus mengatur validasi, retry, timeout, idempotency, rate limits, logging, dan penanganan error. Jangan mengekspos secret key di frontend atau mengirim data pelanggan berlebihan.

Gunakan dokumentasi versi API dan environment terpisah untuk development dan production. Uji kasus sukses, gagal, duplikasi request, dan gangguan jaringan. Tentukan pemilik integrasi dan prosedur pemulihan.

## Studi kasus
Webhook pesanan terkirim dua kali sehingga stok berkurang ganda. Rancang idempotency dan rekonsiliasi.

## Praktikum
Buat spesifikasi sederhana endpoint pembaruan status pesanan.

## Evaluasi mandiri
1. Nyatakan masalah bisnis dan pengguna yang terdampak.
2. Petakan data, proses, kontrol, dan risiko.
3. Tentukan indikator keberhasilan dan batas implementasi.

## Catatan
Contoh arsitektur dan konfigurasi bersifat pembelajaran. Validasi keamanan, privasi, dan kepatuhan sebelum digunakan pada sistem produksi.$lesson$, '["arsitektur sistem","data ritel","integrasi","keamanan","evaluasi manfaat"]'::jsonb, '{"brief":"Webhook pesanan terkirim dua kali sehingga stok berkurang ganda. Rancang idempotency dan rekonsiliasi.","title":"Integrasi API dan pertukaran data","discussion_questions":["Apa masalah bisnis yang ingin diselesaikan?","Data dan kontrol apa yang dibutuhkan?","Bagaimana menguji manfaat dan mengurangi risiko?"]}'::jsonb, '[{"type":"analisis","prompt":"Webhook pesanan terkirim dua kali sehingga stok berkurang ganda. Rancang idempotency dan rekonsiliasi."},{"type":"praktikum","prompt":"Buat spesifikasi sederhana endpoint pembaruan status pesanan."}]'::jsonb, '{"title":"Lab inovasi dan sistem ritel","inputs":["proses saat ini","kebutuhan pengguna","batasan sistem"],"outputs":["rancangan solusi","test case","indikator manfaat"],"description":"Buat spesifikasi sederhana endpoint pembaruan status pesanan."}'::jsonb),
(7, $lesson$# Spreadsheet, otomasi, dan workflow

## Capaian pembelajaran
Mahasiswa mampu menganalisis kebutuhan teknologi ritel, merancang aliran data dan kontrol, mengevaluasi risiko, serta menyusun solusi digital yang dapat diuji.

## Materi inti
Spreadsheet berguna untuk analisis ad hoc, rekonsiliasi, dan prototipe, tetapi rentan kesalahan formula, versi, dan akses. Gunakan validasi input, formula yang dapat diaudit, proteksi, dan kontrol versi. Hindari menjadikan file lokal sebagai satu-satunya sumber data operasional.

Workflow otomasi cocok untuk tugas berulang dengan aturan jelas, seperti pengingat stok minimum atau persetujuan dokumen. Tetapkan trigger, kondisi, tindakan, logging, fallback, dan pemilik. Uji kasus batas sebelum mengotomasi proses kritis.

## Studi kasus
Formula spreadsheet salah menghitung diskon karena urutan operasi. Buat kontrol dan uji sampel.

## Praktikum
Rancang workflow persetujuan pembelian dan notifikasi stok minimum.

## Evaluasi mandiri
1. Nyatakan masalah bisnis dan pengguna yang terdampak.
2. Petakan data, proses, kontrol, dan risiko.
3. Tentukan indikator keberhasilan dan batas implementasi.

## Catatan
Contoh arsitektur dan konfigurasi bersifat pembelajaran. Validasi keamanan, privasi, dan kepatuhan sebelum digunakan pada sistem produksi.$lesson$, '["arsitektur sistem","data ritel","integrasi","keamanan","evaluasi manfaat"]'::jsonb, '{"brief":"Formula spreadsheet salah menghitung diskon karena urutan operasi. Buat kontrol dan uji sampel.","title":"Spreadsheet, otomasi, dan workflow","discussion_questions":["Apa masalah bisnis yang ingin diselesaikan?","Data dan kontrol apa yang dibutuhkan?","Bagaimana menguji manfaat dan mengurangi risiko?"]}'::jsonb, '[{"type":"analisis","prompt":"Formula spreadsheet salah menghitung diskon karena urutan operasi. Buat kontrol dan uji sampel."},{"type":"praktikum","prompt":"Rancang workflow persetujuan pembelian dan notifikasi stok minimum."}]'::jsonb, '{"title":"Lab inovasi dan sistem ritel","inputs":["proses saat ini","kebutuhan pengguna","batasan sistem"],"outputs":["rancangan solusi","test case","indikator manfaat"],"description":"Rancang workflow persetujuan pembelian dan notifikasi stok minimum."}'::jsonb),
(8, $lesson$# Business intelligence dan dashboard

## Capaian pembelajaran
Mahasiswa mampu menganalisis kebutuhan teknologi ritel, merancang aliran data dan kontrol, mengevaluasi risiko, serta menyusun solusi digital yang dapat diuji.

## Materi inti
Business intelligence mengubah data operasional menjadi informasi keputusan. Dashboard yang baik dimulai dari pertanyaan bisnis, definisi KPI, sumber data, frekuensi, segmentasi, dan pemilik tindakan. KPI ritel dapat meliputi omzet, margin, conversion rate, average basket, stock-out, inventory turnover, retur, dan ketepatan pemenuhan.

Tampilkan tren, target, varians, dan konteks. Hindari metrik tanpa definisi atau visualisasi yang menyesatkan. Periksa kualitas data dan bedakan leading indicator dari lagging indicator. Setiap sinyal harus memiliki tindakan yang jelas.

## Studi kasus
Dashboard menunjukkan omzet naik tetapi margin turun. Tentukan metrik tambahan yang dibutuhkan.

## Praktikum
Rancang dashboard mingguan untuk manajer toko dan definisikan setiap KPI.

## Evaluasi mandiri
1. Nyatakan masalah bisnis dan pengguna yang terdampak.
2. Petakan data, proses, kontrol, dan risiko.
3. Tentukan indikator keberhasilan dan batas implementasi.

## Catatan
Contoh arsitektur dan konfigurasi bersifat pembelajaran. Validasi keamanan, privasi, dan kepatuhan sebelum digunakan pada sistem produksi.$lesson$, '["arsitektur sistem","data ritel","integrasi","keamanan","evaluasi manfaat"]'::jsonb, '{"brief":"Dashboard menunjukkan omzet naik tetapi margin turun. Tentukan metrik tambahan yang dibutuhkan.","title":"Business intelligence dan dashboard","discussion_questions":["Apa masalah bisnis yang ingin diselesaikan?","Data dan kontrol apa yang dibutuhkan?","Bagaimana menguji manfaat dan mengurangi risiko?"]}'::jsonb, '[{"type":"analisis","prompt":"Dashboard menunjukkan omzet naik tetapi margin turun. Tentukan metrik tambahan yang dibutuhkan."},{"type":"praktikum","prompt":"Rancang dashboard mingguan untuk manajer toko dan definisikan setiap KPI."}]'::jsonb, '{"title":"Lab inovasi dan sistem ritel","inputs":["proses saat ini","kebutuhan pengguna","batasan sistem"],"outputs":["rancangan solusi","test case","indikator manfaat"],"description":"Rancang dashboard mingguan untuk manajer toko dan definisikan setiap KPI."}'::jsonb),
(9, $lesson$# E-commerce, marketplace, dan omnichannel

## Capaian pembelajaran
Mahasiswa mampu menganalisis kebutuhan teknologi ritel, merancang aliran data dan kontrol, mengevaluasi risiko, serta menyusun solusi digital yang dapat diuji.

## Materi inti
E-commerce menjual melalui kanal digital; marketplace menyediakan platform pihak ketiga; omnichannel mengintegrasikan pengalaman dan operasi lintas kanal. Konsistensi harga, katalog, ketersediaan, pesanan, pembayaran, retur, dan layanan sangat penting.

Rancang inventory availability, click-and-collect, ship-from-store, dan proses pembatalan. Pertimbangkan biaya komisi, pengiriman, retur, SLA, serta risiko ketergantungan platform. Data pesanan harus disinkronkan dan status pelanggan diperbarui secara akurat.

## Studi kasus
Pelanggan memesan online tetapi stok toko sudah terjual. Rancang mekanisme pencegahan overselling.

## Praktikum
Petakan perjalanan pesanan dari marketplace ke OMS, toko, kurir, dan pelanggan.

## Evaluasi mandiri
1. Nyatakan masalah bisnis dan pengguna yang terdampak.
2. Petakan data, proses, kontrol, dan risiko.
3. Tentukan indikator keberhasilan dan batas implementasi.

## Catatan
Contoh arsitektur dan konfigurasi bersifat pembelajaran. Validasi keamanan, privasi, dan kepatuhan sebelum digunakan pada sistem produksi.$lesson$, '["arsitektur sistem","data ritel","integrasi","keamanan","evaluasi manfaat"]'::jsonb, '{"brief":"Pelanggan memesan online tetapi stok toko sudah terjual. Rancang mekanisme pencegahan overselling.","title":"E-commerce, marketplace, dan omnichannel","discussion_questions":["Apa masalah bisnis yang ingin diselesaikan?","Data dan kontrol apa yang dibutuhkan?","Bagaimana menguji manfaat dan mengurangi risiko?"]}'::jsonb, '[{"type":"analisis","prompt":"Pelanggan memesan online tetapi stok toko sudah terjual. Rancang mekanisme pencegahan overselling."},{"type":"praktikum","prompt":"Petakan perjalanan pesanan dari marketplace ke OMS, toko, kurir, dan pelanggan."}]'::jsonb, '{"title":"Lab inovasi dan sistem ritel","inputs":["proses saat ini","kebutuhan pengguna","batasan sistem"],"outputs":["rancangan solusi","test case","indikator manfaat"],"description":"Petakan perjalanan pesanan dari marketplace ke OMS, toko, kurir, dan pelanggan."}'::jsonb),
(10, $lesson$# Cloud, infrastruktur, dan skalabilitas

## Capaian pembelajaran
Mahasiswa mampu menganalisis kebutuhan teknologi ritel, merancang aliran data dan kontrol, mengevaluasi risiko, serta menyusun solusi digital yang dapat diuji.

## Materi inti
Cloud menyediakan komputasi, penyimpanan, basis data, dan layanan jaringan sesuai kapasitas. Model layanan dan tanggung jawab bersama perlu dipahami: penyedia mengamankan infrastruktur tertentu, sedangkan organisasi tetap bertanggung jawab atas konfigurasi, identitas, data, dan aplikasi sesuai modelnya.

Rencanakan backup, disaster recovery, monitoring, biaya, kapasitas, dan ketersediaan. Hindari ketergantungan pada satu region atau layanan tanpa strategi pemulihan. Uji restore secara berkala; backup yang tidak pernah diuji belum membuktikan kemampuan pemulihan.

## Studi kasus
Aplikasi toko tidak dapat diakses saat promo besar. Susun prioritas pemulihan dan komunikasi.

## Praktikum
Buat rencana backup, RTO, RPO, dan pemulihan untuk sistem transaksi.

## Evaluasi mandiri
1. Nyatakan masalah bisnis dan pengguna yang terdampak.
2. Petakan data, proses, kontrol, dan risiko.
3. Tentukan indikator keberhasilan dan batas implementasi.

## Catatan
Contoh arsitektur dan konfigurasi bersifat pembelajaran. Validasi keamanan, privasi, dan kepatuhan sebelum digunakan pada sistem produksi.$lesson$, '["arsitektur sistem","data ritel","integrasi","keamanan","evaluasi manfaat"]'::jsonb, '{"brief":"Aplikasi toko tidak dapat diakses saat promo besar. Susun prioritas pemulihan dan komunikasi.","title":"Cloud, infrastruktur, dan skalabilitas","discussion_questions":["Apa masalah bisnis yang ingin diselesaikan?","Data dan kontrol apa yang dibutuhkan?","Bagaimana menguji manfaat dan mengurangi risiko?"]}'::jsonb, '[{"type":"analisis","prompt":"Aplikasi toko tidak dapat diakses saat promo besar. Susun prioritas pemulihan dan komunikasi."},{"type":"praktikum","prompt":"Buat rencana backup, RTO, RPO, dan pemulihan untuk sistem transaksi."}]'::jsonb, '{"title":"Lab inovasi dan sistem ritel","inputs":["proses saat ini","kebutuhan pengguna","batasan sistem"],"outputs":["rancangan solusi","test case","indikator manfaat"],"description":"Buat rencana backup, RTO, RPO, dan pemulihan untuk sistem transaksi."}'::jsonb),
(11, $lesson$# Keamanan siber dan kontrol akses

## Capaian pembelajaran
Mahasiswa mampu menganalisis kebutuhan teknologi ritel, merancang aliran data dan kontrol, mengevaluasi risiko, serta menyusun solusi digital yang dapat diuji.

## Materi inti
Keamanan siber melindungi kerahasiaan, integritas, dan ketersediaan sistem. Ancaman umum mencakup phishing, credential theft, malware, konfigurasi salah, akses berlebihan, dan kebocoran data. Terapkan least privilege, MFA, pembaruan, pencatatan aktivitas, backup, dan respons insiden.

Pisahkan akun admin dari akun harian. Secret disimpan pada pengelola rahasia, bukan repository atau browser. Review akses ketika karyawan pindah peran atau keluar. Uji keamanan melalui proses yang sah dan terdokumentasi.

## Studi kasus
Akun mantan staf masih memiliki akses ke dashboard. Buat prosedur pencabutan akses.

## Praktikum
Buat matriks role-based access untuk kasir, supervisor, admin, dan pemilik.

## Evaluasi mandiri
1. Nyatakan masalah bisnis dan pengguna yang terdampak.
2. Petakan data, proses, kontrol, dan risiko.
3. Tentukan indikator keberhasilan dan batas implementasi.

## Catatan
Contoh arsitektur dan konfigurasi bersifat pembelajaran. Validasi keamanan, privasi, dan kepatuhan sebelum digunakan pada sistem produksi.$lesson$, '["arsitektur sistem","data ritel","integrasi","keamanan","evaluasi manfaat"]'::jsonb, '{"brief":"Akun mantan staf masih memiliki akses ke dashboard. Buat prosedur pencabutan akses.","title":"Keamanan siber dan kontrol akses","discussion_questions":["Apa masalah bisnis yang ingin diselesaikan?","Data dan kontrol apa yang dibutuhkan?","Bagaimana menguji manfaat dan mengurangi risiko?"]}'::jsonb, '[{"type":"analisis","prompt":"Akun mantan staf masih memiliki akses ke dashboard. Buat prosedur pencabutan akses."},{"type":"praktikum","prompt":"Buat matriks role-based access untuk kasir, supervisor, admin, dan pemilik."}]'::jsonb, '{"title":"Lab inovasi dan sistem ritel","inputs":["proses saat ini","kebutuhan pengguna","batasan sistem"],"outputs":["rancangan solusi","test case","indikator manfaat"],"description":"Buat matriks role-based access untuk kasir, supervisor, admin, dan pemilik."}'::jsonb),
(12, $lesson$# Privasi, etika, dan tata kelola data

## Capaian pembelajaran
Mahasiswa mampu menganalisis kebutuhan teknologi ritel, merancang aliran data dan kontrol, mengevaluasi risiko, serta menyusun solusi digital yang dapat diuji.

## Materi inti
Tata kelola data menetapkan pemilik, tujuan penggunaan, klasifikasi, kualitas, retensi, akses, dan penghapusan sesuai kewajiban hukum. Data pelanggan tidak boleh dikumpulkan atau digunakan tanpa dasar yang sah dan tujuan yang jelas. Minimalkan data, batasi akses, dan lindungi saat disimpan maupun dikirim.

Di Indonesia, evaluasi pemrosesan data pribadi harus memperhatikan UU Perlindungan Data Pribadi dan aturan pelaksananya yang berlaku. Sediakan proses permintaan subjek data, penanganan insiden, dan penilaian vendor. Konsultasikan isu hukum khusus dengan ahli berwenang.

## Studi kasus
Tim pemasaran ingin mengekspor seluruh nomor pelanggan ke perangkat pribadi. Identifikasi risiko dan alternatif aman.

## Praktikum
Buat klasifikasi data ritel dan matriks akses berdasarkan peran.

## Evaluasi mandiri
1. Nyatakan masalah bisnis dan pengguna yang terdampak.
2. Petakan data, proses, kontrol, dan risiko.
3. Tentukan indikator keberhasilan dan batas implementasi.

## Catatan
Contoh arsitektur dan konfigurasi bersifat pembelajaran. Validasi keamanan, privasi, dan kepatuhan sebelum digunakan pada sistem produksi.$lesson$, '["arsitektur sistem","data ritel","integrasi","keamanan","evaluasi manfaat"]'::jsonb, '{"brief":"Tim pemasaran ingin mengekspor seluruh nomor pelanggan ke perangkat pribadi. Identifikasi risiko dan alternatif aman.","title":"Privasi, etika, dan tata kelola data","discussion_questions":["Apa masalah bisnis yang ingin diselesaikan?","Data dan kontrol apa yang dibutuhkan?","Bagaimana menguji manfaat dan mengurangi risiko?"]}'::jsonb, '[{"type":"analisis","prompt":"Tim pemasaran ingin mengekspor seluruh nomor pelanggan ke perangkat pribadi. Identifikasi risiko dan alternatif aman."},{"type":"praktikum","prompt":"Buat klasifikasi data ritel dan matriks akses berdasarkan peran."}]'::jsonb, '{"title":"Lab inovasi dan sistem ritel","inputs":["proses saat ini","kebutuhan pengguna","batasan sistem"],"outputs":["rancangan solusi","test case","indikator manfaat"],"description":"Buat klasifikasi data ritel dan matriks akses berdasarkan peran."}'::jsonb),
(13, $lesson$# AI, otomasi, dan batas penggunaan

## Capaian pembelajaran
Mahasiswa mampu menganalisis kebutuhan teknologi ritel, merancang aliran data dan kontrol, mengevaluasi risiko, serta menyusun solusi digital yang dapat diuji.

## Materi inti
AI dapat membantu klasifikasi keluhan, pencarian dokumen, peramalan, rekomendasi, dan analisis teks. Kualitas hasil bergantung pada data, konteks, evaluasi, dan batas tugas. Model dapat menghasilkan informasi salah, bias, atau tidak sesuai kebijakan. Jangan membiarkan output otomatis membuat keputusan berdampak tinggi tanpa pengawasan yang tepat.

Tentukan use case, baseline, metrik, data yang boleh digunakan, human review, mekanisme koreksi, logging, dan fallback. Jangan memasukkan rahasia atau data pribadi ke layanan yang tidak disetujui. Ukur manfaat serta risiko sebelum memperluas penggunaan.

## Studi kasus
AI menyarankan diskon besar berdasarkan data yang salah. Rancang kontrol sebelum rekomendasi diterapkan.

## Praktikum
Buat kartu evaluasi use case AI dengan manfaat, risiko, data, dan pengawasan.

## Evaluasi mandiri
1. Nyatakan masalah bisnis dan pengguna yang terdampak.
2. Petakan data, proses, kontrol, dan risiko.
3. Tentukan indikator keberhasilan dan batas implementasi.

## Catatan
Contoh arsitektur dan konfigurasi bersifat pembelajaran. Validasi keamanan, privasi, dan kepatuhan sebelum digunakan pada sistem produksi.$lesson$, '["arsitektur sistem","data ritel","integrasi","keamanan","evaluasi manfaat"]'::jsonb, '{"brief":"AI menyarankan diskon besar berdasarkan data yang salah. Rancang kontrol sebelum rekomendasi diterapkan.","title":"AI, otomasi, dan batas penggunaan","discussion_questions":["Apa masalah bisnis yang ingin diselesaikan?","Data dan kontrol apa yang dibutuhkan?","Bagaimana menguji manfaat dan mengurangi risiko?"]}'::jsonb, '[{"type":"analisis","prompt":"AI menyarankan diskon besar berdasarkan data yang salah. Rancang kontrol sebelum rekomendasi diterapkan."},{"type":"praktikum","prompt":"Buat kartu evaluasi use case AI dengan manfaat, risiko, data, dan pengawasan."}]'::jsonb, '{"title":"Lab inovasi dan sistem ritel","inputs":["proses saat ini","kebutuhan pengguna","batasan sistem"],"outputs":["rancangan solusi","test case","indikator manfaat"],"description":"Buat kartu evaluasi use case AI dengan manfaat, risiko, data, dan pengawasan."}'::jsonb),
(14, $lesson$# Pengujian sistem dan manajemen perubahan

## Capaian pembelajaran
Mahasiswa mampu menganalisis kebutuhan teknologi ritel, merancang aliran data dan kontrol, mengevaluasi risiko, serta menyusun solusi digital yang dapat diuji.

## Materi inti
Pengujian memastikan sistem memenuhi kebutuhan dan tidak merusak fungsi lain. Jenis uji meliputi unit, integrasi, end-to-end, keamanan, performa, aksesibilitas, dan user acceptance. Susun test case dengan prasyarat, langkah, data, hasil yang diharapkan, dan bukti.

Perubahan sistem perlu rencana rilis, komunikasi, pelatihan, migrasi data, rollback, dan monitoring. Jangan mengubah production tanpa backup dan persetujuan yang sesuai. Catat bug, tingkat keparahan, pemilik, dan status perbaikan.

## Studi kasus
Pembaruan POS menyebabkan pajak transaksi salah. Susun test plan dan rollback.

## Praktikum
Buat 10 test case untuk checkout, retur, diskon, dan pembaruan stok.

## Evaluasi mandiri
1. Nyatakan masalah bisnis dan pengguna yang terdampak.
2. Petakan data, proses, kontrol, dan risiko.
3. Tentukan indikator keberhasilan dan batas implementasi.

## Catatan
Contoh arsitektur dan konfigurasi bersifat pembelajaran. Validasi keamanan, privasi, dan kepatuhan sebelum digunakan pada sistem produksi.$lesson$, '["arsitektur sistem","data ritel","integrasi","keamanan","evaluasi manfaat"]'::jsonb, '{"brief":"Pembaruan POS menyebabkan pajak transaksi salah. Susun test plan dan rollback.","title":"Pengujian sistem dan manajemen perubahan","discussion_questions":["Apa masalah bisnis yang ingin diselesaikan?","Data dan kontrol apa yang dibutuhkan?","Bagaimana menguji manfaat dan mengurangi risiko?"]}'::jsonb, '[{"type":"analisis","prompt":"Pembaruan POS menyebabkan pajak transaksi salah. Susun test plan dan rollback."},{"type":"praktikum","prompt":"Buat 10 test case untuk checkout, retur, diskon, dan pembaruan stok."}]'::jsonb, '{"title":"Lab inovasi dan sistem ritel","inputs":["proses saat ini","kebutuhan pengguna","batasan sistem"],"outputs":["rancangan solusi","test case","indikator manfaat"],"description":"Buat 10 test case untuk checkout, retur, diskon, dan pembaruan stok."}'::jsonb),
(15, $lesson$# Studi kasus transformasi digital

## Capaian pembelajaran
Mahasiswa mampu menganalisis kebutuhan teknologi ritel, merancang aliran data dan kontrol, mengevaluasi risiko, serta menyusun solusi digital yang dapat diuji.

## Materi inti
Transformasi digital mengubah proses, kapabilitas, dan cara menciptakan nilai, bukan sekadar mengganti perangkat lunak. Mulai dari masalah pelanggan atau operasi, petakan proses saat ini, tetapkan target, analisis kesiapan data dan orang, lalu pilih solusi yang proporsional.

Evaluasi biaya total, manfaat, risiko, ketergantungan vendor, adopsi, dan dampak kerja. Terapkan bertahap dengan pilot, umpan balik, dan indikator. Bandingkan baseline dan hasil setelah implementasi. Jelaskan faktor eksternal dan keterbatasan evaluasi.

## Studi kasus
Toko kecil ingin mengintegrasikan POS, stok, dan marketplace dengan anggaran terbatas. Buat opsi bertahap.

## Praktikum
Tulis studi kasus transformasi dengan masalah, pilihan solusi, biaya, risiko, dan KPI.

## Evaluasi mandiri
1. Nyatakan masalah bisnis dan pengguna yang terdampak.
2. Petakan data, proses, kontrol, dan risiko.
3. Tentukan indikator keberhasilan dan batas implementasi.

## Catatan
Contoh arsitektur dan konfigurasi bersifat pembelajaran. Validasi keamanan, privasi, dan kepatuhan sebelum digunakan pada sistem produksi.$lesson$, '["arsitektur sistem","data ritel","integrasi","keamanan","evaluasi manfaat"]'::jsonb, '{"brief":"Toko kecil ingin mengintegrasikan POS, stok, dan marketplace dengan anggaran terbatas. Buat opsi bertahap.","title":"Studi kasus transformasi digital","discussion_questions":["Apa masalah bisnis yang ingin diselesaikan?","Data dan kontrol apa yang dibutuhkan?","Bagaimana menguji manfaat dan mengurangi risiko?"]}'::jsonb, '[{"type":"analisis","prompt":"Toko kecil ingin mengintegrasikan POS, stok, dan marketplace dengan anggaran terbatas. Buat opsi bertahap."},{"type":"praktikum","prompt":"Tulis studi kasus transformasi dengan masalah, pilihan solusi, biaya, risiko, dan KPI."}]'::jsonb, '{"title":"Lab inovasi dan sistem ritel","inputs":["proses saat ini","kebutuhan pengguna","batasan sistem"],"outputs":["rancangan solusi","test case","indikator manfaat"],"description":"Tulis studi kasus transformasi dengan masalah, pilihan solusi, biaya, risiko, dan KPI."}'::jsonb),
(16, $lesson$# Roadmap teknologi dan evaluasi manfaat

## Capaian pembelajaran
Mahasiswa mampu menganalisis kebutuhan teknologi ritel, merancang aliran data dan kontrol, mengevaluasi risiko, serta menyusun solusi digital yang dapat diuji.

## Materi inti
Roadmap teknologi mengurutkan inisiatif menurut nilai bisnis, risiko, dependensi, biaya, dan kapasitas organisasi. Kelompokkan pekerjaan menjadi fondasi data dan keamanan, integrasi proses, analitik, otomasi, dan inovasi lanjutan. Tetapkan milestone, pemilik, anggaran, dan kriteria go/no-go.

Evaluasi manfaat menggunakan baseline dan target, misalnya akurasi stok, waktu proses, biaya layanan, downtime, conversion, atau kepuasan. Hitung biaya implementasi dan operasi, serta manfaat yang benar-benar dapat diukur. Perbarui roadmap berdasarkan pembelajaran dan perubahan kebutuhan.

## Studi kasus
Buat roadmap digital 12 bulan untuk ritel dengan dua cabang dan marketplace.

## Praktikum
Susun roadmap prioritas dan dashboard evaluasi manfaat.

## Evaluasi mandiri
1. Nyatakan masalah bisnis dan pengguna yang terdampak.
2. Petakan data, proses, kontrol, dan risiko.
3. Tentukan indikator keberhasilan dan batas implementasi.

## Catatan
Contoh arsitektur dan konfigurasi bersifat pembelajaran. Validasi keamanan, privasi, dan kepatuhan sebelum digunakan pada sistem produksi.$lesson$, '["arsitektur sistem","data ritel","integrasi","keamanan","evaluasi manfaat"]'::jsonb, '{"brief":"Buat roadmap digital 12 bulan untuk ritel dengan dua cabang dan marketplace.","title":"Roadmap teknologi dan evaluasi manfaat","discussion_questions":["Apa masalah bisnis yang ingin diselesaikan?","Data dan kontrol apa yang dibutuhkan?","Bagaimana menguji manfaat dan mengurangi risiko?"]}'::jsonb, '[{"type":"analisis","prompt":"Buat roadmap digital 12 bulan untuk ritel dengan dua cabang dan marketplace."},{"type":"praktikum","prompt":"Susun roadmap prioritas dan dashboard evaluasi manfaat."}]'::jsonb, '{"title":"Lab inovasi dan sistem ritel","inputs":["proses saat ini","kebutuhan pengguna","batasan sistem"],"outputs":["rancangan solusi","test case","indikator manfaat"],"description":"Susun roadmap prioritas dan dashboard evaluasi manfaat."}'::jsonb)
) as v(chapter_number,content,key_terms,case_study,exercises,simulation) where c.document_id='092caecb-de1b-4ed6-b7fa-be2ed9343565'::uuid and c.chapter_number=v.chapter_number;

insert into public.retail_course_sources (chapter_id,source_type,title,authors,publication,publication_year,url,citation,access_note)
select c.id,s.source_type,s.title,s.authors,s.publication,s.publication_year,s.url,s.citation,s.access_note from public.retail_course_chapters c cross join (values
('standard','Cybersecurity Framework 2.0','National Institute of Standards and Technology','NIST',2024,'https://www.nist.gov/cyberframework','National Institute of Standards and Technology. (2024). Cybersecurity Framework 2.0.','Framework for cybersecurity risk management.'),
('standard','ISO/IEC 27001:2022 Information security management systems','International Organization for Standardization','ISO',2022,'https://www.iso.org/standard/27001','International Organization for Standardization. (2022). ISO/IEC 27001:2022.','Consult official licensed text.')
) s(source_type,title,authors,publication,publication_year,url,citation,access_note) where c.document_id='092caecb-de1b-4ed6-b7fa-be2ed9343565'::uuid and not exists(select 1 from public.retail_course_sources x where x.chapter_id=c.id and x.title=s.title);
update public.retail_learning_assessments set title='Evaluasi Kompetensi: Sistem dan Inovasi Ritel',questions='[{"id":"q1","prompt":"Apa langkah awal yang benar saat merancang sistem informasi ritel?","options":[{"id":"a","label":"Memetakan kebutuhan bisnis, proses, pengguna, dan data","correct":true,"explanation":"Solusi teknologi harus menjawab kebutuhan yang terdefinisi."},{"id":"b","label":"Memilih aplikasi paling populer","correct":false,"explanation":"Popularitas tidak membuktikan kecocokan kebutuhan."},{"id":"c","label":"Mengotomasi proses tanpa pemetaan","correct":false,"explanation":"Otomasi dapat mempercepat proses yang salah."}]},{"id":"q2","prompt":"Apa fungsi master data produk?","options":[{"id":"a","label":"Menjadi acuan konsisten untuk identitas dan atribut produk","correct":true,"explanation":"Master data membantu menjaga konsistensi antar sistem."},{"id":"b","label":"Mengganti semua transaksi historis","correct":false,"explanation":"Transaksi historis tetap perlu disimpan."},{"id":"c","label":"Membuat SKU tidak diperlukan","correct":false,"explanation":"Identitas unik tetap penting."}]},{"id":"q3","prompt":"Mengapa integrasi API memerlukan idempotency?","options":[{"id":"a","label":"Mencegah request berulang menghasilkan transaksi ganda","correct":true,"explanation":"Idempotency melindungi proses dari retry atau pengiriman ulang."},{"id":"b","label":"Membuat semua request selalu berhasil","correct":false,"explanation":"Idempotency tidak menghilangkan semua kegagalan."},{"id":"c","label":"Menghapus kebutuhan autentikasi","correct":false,"explanation":"Autentikasi tetap diperlukan."}]},{"id":"q4","prompt":"Prinsip least privilege berarti…","options":[{"id":"a","label":"Pengguna hanya mendapat akses minimum sesuai tugasnya","correct":true,"explanation":"Pembatasan akses mengurangi dampak penyalahgunaan akun."},{"id":"b","label":"Semua staf menjadi administrator","correct":false,"explanation":"Akses berlebihan memperbesar risiko."},{"id":"c","label":"Kata sandi dibagikan satu tim","correct":false,"explanation":"Akun harus individual dan dapat diaudit."}]},{"id":"q5","prompt":"Apa indikator manfaat transformasi digital yang baik?","options":[{"id":"a","label":"Perubahan terukur terhadap baseline seperti akurasi stok atau waktu proses","correct":true,"explanation":"Manfaat harus diukur dengan indikator dan pembanding."},{"id":"b","label":"Jumlah fitur yang dibeli","correct":false,"explanation":"Jumlah fitur tidak membuktikan nilai bisnis."},{"id":"c","label":"Jumlah slide presentasi proyek","correct":false,"explanation":"Dokumen bukan hasil operasional."}]}]'::jsonb,passing_score=70,updated_at=now() where document_id='092caecb-de1b-4ed6-b7fa-be2ed9343565'::uuid;
