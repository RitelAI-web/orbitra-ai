-- ORBITRA reviewed teaching draft: Akuntansi Ritel, Semester 3.
-- Instructor / legal-accounting expert review required before publication.
update public.retail_course_chapters c set content=v.content,key_terms=v.key_terms,case_study=v.case_study,exercises=v.exercises,simulation=v.simulation,publication_status='review',updated_at=now() from (values
(1, $lesson$# Sistem akuntansi dan siklus transaksi ritel

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Akuntansi ritel mengubah transaksi toko menjadi informasi keuangan yang dapat ditelusuri. Siklus dimulai dari master produk dan harga, transaksi POS, pembayaran, retur, penerimaan barang, pengeluaran kas, rekonsiliasi, hingga laporan periode. Setiap event harus memiliki waktu, identitas transaksi, cabang, pengguna, dan referensi bukti.

Pisahkan data operasional yang berubah cepat dari pencatatan keuangan yang harus dapat diaudit. Tetapkan titik kontrol ketika transaksi dibatalkan, diubah, dikembalikan, atau disinkronkan antar kanal. Tutup periode setelah rekonsiliasi selesai.

## Studi kasus
Transaksi POS tercatat tetapi settlement pembayaran belum masuk bank. Petakan alur dan bukti yang harus dicocokkan.

## Praktikum
Gambarkan siklus transaksi penjualan dari POS sampai buku besar.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["akuntansi ritel","transaksi POS","rekonsiliasi","kontrol internal","laporan manajemen"]'::jsonb, '{"title":"Sistem akuntansi dan siklus transaksi ritel","brief":"Transaksi POS tercatat tetapi settlement pembayaran belum masuk bank. Petakan alur dan bukti yang harus dicocokkan.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Transaksi POS tercatat tetapi settlement pembayaran belum masuk bank. Petakan alur dan bukti yang harus dicocokkan."},{"type":"praktikum","prompt":"Gambarkan siklus transaksi penjualan dari POS sampai buku besar."}]'::jsonb, '{"title":"Lab akuntansi ritel","description":"Gambarkan siklus transaksi penjualan dari POS sampai buku besar.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(2, $lesson$# Bagan akun, kode transaksi, dan master data

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Bagan akun mengelompokkan aset, liabilitas, ekuitas, pendapatan, HPP, dan beban. Ritel membutuhkan pemetaan kode untuk penjualan bruto, diskon, retur, pajak yang dipungut, biaya pembayaran, persediaan, selisih stok, dan biaya cabang. Kode transaksi POS harus dipetakan ke akun secara konsisten.

Master SKU, kategori, cabang, pemasok, dan metode pembayaran perlu memiliki ID unik. Perubahan nama produk tidak boleh menghilangkan jejak transaksi historis. Buat kamus data dan aturan persetujuan agar laporan antar cabang dapat dibandingkan.

## Studi kasus
Dua cabang memakai kode berbeda untuk jenis transaksi yang sama. Buat standar pemetaan.

## Praktikum
Susun bagan akun dan kamus kode transaksi untuk jaringan toko.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["akuntansi ritel","transaksi POS","rekonsiliasi","kontrol internal","laporan manajemen"]'::jsonb, '{"title":"Bagan akun, kode transaksi, dan master data","brief":"Dua cabang memakai kode berbeda untuk jenis transaksi yang sama. Buat standar pemetaan.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Dua cabang memakai kode berbeda untuk jenis transaksi yang sama. Buat standar pemetaan."},{"type":"praktikum","prompt":"Susun bagan akun dan kamus kode transaksi untuk jaringan toko."}]'::jsonb, '{"title":"Lab akuntansi ritel","description":"Susun bagan akun dan kamus kode transaksi untuk jaringan toko.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(3, $lesson$# Pengakuan penjualan dan pendapatan

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Penjualan dicatat berdasarkan substansi transaksi dan standar akuntansi yang berlaku. Bedakan nilai bruto, diskon, retur, pajak yang dipungut untuk negara, biaya kanal, dan nilai neto yang menjadi pendapatan. Penjualan tunai, kartu, transfer, dompet digital, marketplace, dan kredit memiliki alur settlement berbeda.

Rekonsiliasi jumlah transaksi dengan laporan penyedia pembayaran dan mutasi bank. Pendapatan tidak boleh diakui hanya berdasarkan notifikasi pesanan jika syarat pengakuannya belum terpenuhi. Dokumentasikan kebijakan pengakuan untuk penjualan, voucher, poin, dan transaksi bundel.

## Studi kasus
Marketplace melaporkan pesanan selesai tetapi sebagian barang diretur. Analisis pencatatan dan bukti.

## Praktikum
Buat contoh jurnal penjualan untuk tunai, kartu, marketplace, diskon, dan retur.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["akuntansi ritel","transaksi POS","rekonsiliasi","kontrol internal","laporan manajemen"]'::jsonb, '{"title":"Pengakuan penjualan dan pendapatan","brief":"Marketplace melaporkan pesanan selesai tetapi sebagian barang diretur. Analisis pencatatan dan bukti.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Marketplace melaporkan pesanan selesai tetapi sebagian barang diretur. Analisis pencatatan dan bukti."},{"type":"praktikum","prompt":"Buat contoh jurnal penjualan untuk tunai, kartu, marketplace, diskon, dan retur."}]'::jsonb, '{"title":"Lab akuntansi ritel","description":"Buat contoh jurnal penjualan untuk tunai, kartu, marketplace, diskon, dan retur.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(4, $lesson$# Diskon, voucher, promosi, dan retur

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Diskon langsung mengurangi harga transaksi; voucher dapat memiliki syarat, sumber pendanaan, dan perlakuan akuntansi yang berbeda. Retur memerlukan referensi penjualan asal, alasan, kondisi barang, otorisasi, pengembalian dana, dan pembaruan stok. Jangan mengakui pengembalian dana tanpa mencocokkan transaksi asal.

Pisahkan diskon yang ditanggung toko dari subsidi platform atau pemasok. Analisis pengaruh promosi pada pendapatan neto, margin, pajak, dan biaya akuisisi. Aturan promosi harus jelas bagi pelanggan dan dapat direkonsiliasi oleh tim keuangan.

## Studi kasus
Voucher platform dan diskon toko tercampur sehingga margin salah. Rancang pemisahan pencatatan.

## Praktikum
Simulasikan jurnal diskon, voucher, pembatalan, dan retur.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["akuntansi ritel","transaksi POS","rekonsiliasi","kontrol internal","laporan manajemen"]'::jsonb, '{"title":"Diskon, voucher, promosi, dan retur","brief":"Voucher platform dan diskon toko tercampur sehingga margin salah. Rancang pemisahan pencatatan.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Voucher platform dan diskon toko tercampur sehingga margin salah. Rancang pemisahan pencatatan."},{"type":"praktikum","prompt":"Simulasikan jurnal diskon, voucher, pembatalan, dan retur."}]'::jsonb, '{"title":"Lab akuntansi ritel","description":"Simulasikan jurnal diskon, voucher, pembatalan, dan retur.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(5, $lesson$# Kasir, kas kecil, dan pengendalian kas

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Pengendalian kas mencakup saldo awal, penerimaan, pengeluaran yang disetujui, setoran, kas kecil, dan saldo akhir. Setiap kasir sebaiknya memiliki tanggung jawab dan sesi kas yang dapat ditelusuri. Pengeluaran kas kecil memerlukan bukti, batas nominal, kategori, dan otorisasi.

Lakukan hitung kas fisik dan cocokkan dengan laporan POS. Selisih harus dicatat, diselidiki, dan ditindaklanjuti; jangan langsung dibebankan tanpa analisis. Terapkan pemisahan tugas antara penerimaan, penghitungan, persetujuan, dan rekonsiliasi sesuai ukuran usaha.

## Studi kasus
Saldo laci berbeda dari POS setelah pergantian shift. Buat prosedur investigasi.

## Praktikum
Buat lembar tutup kasir dan rekonsiliasi kas harian.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["akuntansi ritel","transaksi POS","rekonsiliasi","kontrol internal","laporan manajemen"]'::jsonb, '{"title":"Kasir, kas kecil, dan pengendalian kas","brief":"Saldo laci berbeda dari POS setelah pergantian shift. Buat prosedur investigasi.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Saldo laci berbeda dari POS setelah pergantian shift. Buat prosedur investigasi."},{"type":"praktikum","prompt":"Buat lembar tutup kasir dan rekonsiliasi kas harian."}]'::jsonb, '{"title":"Lab akuntansi ritel","description":"Buat lembar tutup kasir dan rekonsiliasi kas harian.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(6, $lesson$# Rekonsiliasi bank dan settlement pembayaran

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Rekonsiliasi mencocokkan catatan internal dengan mutasi bank dan laporan payment gateway. Perbedaan dapat berasal dari biaya MDR, waktu settlement, refund, chargeback, transaksi tertunda, atau kesalahan referensi. Gunakan nomor transaksi, tanggal, nilai bruto, potongan, dan nilai bersih.

Buat daftar item outstanding dengan pemilik dan batas penyelesaian. Jangan mengubah catatan untuk memaksa saldo cocok tanpa bukti. Rekonsiliasi rutin membantu mendeteksi transaksi ganda, settlement hilang, dan penyalahgunaan.

## Studi kasus
Settlement masuk dua hari kemudian dan dipotong biaya layanan. Susun rekonsiliasi.

## Praktikum
Buat tabel rekonsiliasi transaksi kartu dan transfer dengan item selisih.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["akuntansi ritel","transaksi POS","rekonsiliasi","kontrol internal","laporan manajemen"]'::jsonb, '{"title":"Rekonsiliasi bank dan settlement pembayaran","brief":"Settlement masuk dua hari kemudian dan dipotong biaya layanan. Susun rekonsiliasi.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Settlement masuk dua hari kemudian dan dipotong biaya layanan. Susun rekonsiliasi."},{"type":"praktikum","prompt":"Buat tabel rekonsiliasi transaksi kartu dan transfer dengan item selisih."}]'::jsonb, '{"title":"Lab akuntansi ritel","description":"Buat tabel rekonsiliasi transaksi kartu dan transfer dengan item selisih.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(7, $lesson$# Persediaan, HPP, dan pencatatan perpetual

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Sistem perpetual memperbarui catatan persediaan setiap transaksi pembelian, penjualan, retur, dan penyesuaian. HPP diakui saat barang terjual berdasarkan metode penilaian yang sesuai standar. Kuantitas sistem perlu direkonsiliasi dengan hitung fisik dan dokumen pergerakan barang.

Tentukan unit ukur, SKU, lokasi, lot atau tanggal kedaluwarsa bila relevan. Terapkan cut-off penerimaan dan pengiriman pada akhir periode. Perbedaan harga beli, diskon pemasok, ongkos angkut, dan retur pembelian harus ditangani sesuai kebijakan akuntansi yang terdokumentasi.

## Studi kasus
Stok sistem 100 unit sedangkan hitung fisik 94 unit. Telusuri kemungkinan penyebab dan jurnal.

## Praktikum
Catat pembelian, penjualan, retur, dan penyesuaian persediaan perpetual.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["akuntansi ritel","transaksi POS","rekonsiliasi","kontrol internal","laporan manajemen"]'::jsonb, '{"title":"Persediaan, HPP, dan pencatatan perpetual","brief":"Stok sistem 100 unit sedangkan hitung fisik 94 unit. Telusuri kemungkinan penyebab dan jurnal.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Stok sistem 100 unit sedangkan hitung fisik 94 unit. Telusuri kemungkinan penyebab dan jurnal."},{"type":"praktikum","prompt":"Catat pembelian, penjualan, retur, dan penyesuaian persediaan perpetual."}]'::jsonb, '{"title":"Lab akuntansi ritel","description":"Catat pembelian, penjualan, retur, dan penyesuaian persediaan perpetual.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(8, $lesson$# Shrinkage, kerusakan, dan barang kedaluwarsa

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Shrinkage adalah kehilangan persediaan akibat pencurian, kesalahan proses, kerusakan, salah hitung, atau administrasi. Barang rusak dan kedaluwarsa memerlukan identifikasi, pemisahan, bukti, persetujuan, dan perlakuan sesuai kebijakan serta standar. Jangan menghapus stok tanpa dokumen sebab dan otorisasi.

Analisis shrinkage berdasarkan kategori, cabang, waktu, dan proses. Gunakan kontrol penerimaan, CCTV sesuai aturan, cycle count, pembatasan akses, dan pemeriksaan exception. Bedakan kesalahan data dari kehilangan fisik.

## Studi kasus
Kategori barang bernilai tinggi mengalami selisih berulang. Susun kontrol dan pencatatan kerugian.

## Praktikum
Hitung shrinkage rate dan buat laporan investigasi selisih stok.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["akuntansi ritel","transaksi POS","rekonsiliasi","kontrol internal","laporan manajemen"]'::jsonb, '{"title":"Shrinkage, kerusakan, dan barang kedaluwarsa","brief":"Kategori barang bernilai tinggi mengalami selisih berulang. Susun kontrol dan pencatatan kerugian.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Kategori barang bernilai tinggi mengalami selisih berulang. Susun kontrol dan pencatatan kerugian."},{"type":"praktikum","prompt":"Hitung shrinkage rate dan buat laporan investigasi selisih stok."}]'::jsonb, '{"title":"Lab akuntansi ritel","description":"Hitung shrinkage rate dan buat laporan investigasi selisih stok.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(9, $lesson$# Pembelian, utang pemasok, dan potongan

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Siklus pembelian mencakup permintaan, pesanan pembelian, penerimaan, faktur, pencocokan tiga dokumen, persetujuan, dan pembayaran. Utang pemasok dicatat berdasarkan kewajiban yang timbul dan diverifikasi dengan bukti penerimaan serta faktur. Potongan pembelian, retur, dan biaya pengiriman perlu diklasifikasikan secara konsisten.

Pemisahan tugas mengurangi risiko pemasok fiktif, faktur ganda, dan pembayaran tanpa penerimaan. Pantau umur utang dan jadwal jatuh tempo. Rekonsiliasi saldo pemasok secara berkala.

## Studi kasus
Faktur pemasok diterima tetapi barang belum lengkap. Tentukan langkah pencocokan dan pencatatan.

## Praktikum
Buat alur three-way match dan aging schedule utang pemasok.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["akuntansi ritel","transaksi POS","rekonsiliasi","kontrol internal","laporan manajemen"]'::jsonb, '{"title":"Pembelian, utang pemasok, dan potongan","brief":"Faktur pemasok diterima tetapi barang belum lengkap. Tentukan langkah pencocokan dan pencatatan.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Faktur pemasok diterima tetapi barang belum lengkap. Tentukan langkah pencocokan dan pencatatan."},{"type":"praktikum","prompt":"Buat alur three-way match dan aging schedule utang pemasok."}]'::jsonb, '{"title":"Lab akuntansi ritel","description":"Buat alur three-way match dan aging schedule utang pemasok.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(10, $lesson$# Penggajian dan biaya tenaga kerja toko

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Biaya tenaga kerja mencakup gaji, tunjangan, lembur, insentif, dan kewajiban terkait sesuai ketentuan. Data absensi, jadwal, perubahan status, dan persetujuan lembur harus diverifikasi sebelum payroll diproses. Akses data penggajian dibatasi karena bersifat rahasia.

Rekonsiliasi total payroll dengan daftar karyawan aktif, perubahan kontrak, dan pembayaran bank. Pisahkan otorisasi perubahan data dari proses transfer. Ketentuan pajak dan ketenagakerjaan harus diperiksa dari sumber resmi terbaru.

## Studi kasus
Daftar payroll memuat pegawai resign dan lembur tanpa persetujuan. Buat kontrol.

## Praktikum
Rancang checklist payroll dan rekonsiliasi biaya tenaga kerja.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["akuntansi ritel","transaksi POS","rekonsiliasi","kontrol internal","laporan manajemen"]'::jsonb, '{"title":"Penggajian dan biaya tenaga kerja toko","brief":"Daftar payroll memuat pegawai resign dan lembur tanpa persetujuan. Buat kontrol.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Daftar payroll memuat pegawai resign dan lembur tanpa persetujuan. Buat kontrol."},{"type":"praktikum","prompt":"Rancang checklist payroll dan rekonsiliasi biaya tenaga kerja."}]'::jsonb, '{"title":"Lab akuntansi ritel","description":"Rancang checklist payroll dan rekonsiliasi biaya tenaga kerja.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(11, $lesson$# Biaya operasional, aset tetap, dan penyusutan

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Biaya toko meliputi sewa, utilitas, kebersihan, keamanan, logistik, pemeliharaan, dan pemasaran. Bedakan pengeluaran rutin dari aset yang memenuhi kriteria pengakuan aset tetap menurut standar. Aset dicatat dengan biaya perolehan, lokasi, tanggal siap digunakan, umur manfaat, dan kebijakan penyusutan.

Lakukan inventarisasi aset dan evaluasi impairment bila ada indikasi. Alokasi biaya pusat ke cabang harus memakai dasar yang konsisten dan dijelaskan. Jangan mengkapitalisasi pengeluaran hanya untuk memperbesar laba.

## Studi kasus
Renovasi dan perbaikan kecil dicampur dalam satu akun. Tentukan kriteria klasifikasi.

## Praktikum
Buat register aset toko dan jadwal penyusutan ilustratif.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["akuntansi ritel","transaksi POS","rekonsiliasi","kontrol internal","laporan manajemen"]'::jsonb, '{"title":"Biaya operasional, aset tetap, dan penyusutan","brief":"Renovasi dan perbaikan kecil dicampur dalam satu akun. Tentukan kriteria klasifikasi.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Renovasi dan perbaikan kecil dicampur dalam satu akun. Tentukan kriteria klasifikasi."},{"type":"praktikum","prompt":"Buat register aset toko dan jadwal penyusutan ilustratif."}]'::jsonb, '{"title":"Lab akuntansi ritel","description":"Buat register aset toko dan jadwal penyusutan ilustratif.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(12, $lesson$# Akuntansi cabang dan konsolidasi sederhana

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Akuntansi multi-cabang memerlukan kode cabang, pusat biaya, transaksi antarunit, dan kebijakan cut-off yang seragam. Laporan cabang membantu membandingkan penjualan, margin, biaya, stok, dan produktivitas. Transaksi antar cabang perlu dieliminasi atau direkonsiliasi sesuai struktur pelaporan.

Pastikan biaya bersama dialokasikan berdasarkan pemicu yang masuk akal, seperti luas, jam kerja, atau volume. Jangan membandingkan cabang tanpa mempertimbangkan format, ukuran, dan jam operasi. Dashboard manajemen harus tetap dapat ditelusuri ke buku besar.

## Studi kasus
Biaya pusat dibebankan seluruhnya ke cabang terbesar. Rancang metode alokasi yang adil.

## Praktikum
Buat laporan laba rugi per cabang dan rekonsiliasi antarunit.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["akuntansi ritel","transaksi POS","rekonsiliasi","kontrol internal","laporan manajemen"]'::jsonb, '{"title":"Akuntansi cabang dan konsolidasi sederhana","brief":"Biaya pusat dibebankan seluruhnya ke cabang terbesar. Rancang metode alokasi yang adil.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Biaya pusat dibebankan seluruhnya ke cabang terbesar. Rancang metode alokasi yang adil."},{"type":"praktikum","prompt":"Buat laporan laba rugi per cabang dan rekonsiliasi antarunit."}]'::jsonb, '{"title":"Lab akuntansi ritel","description":"Buat laporan laba rugi per cabang dan rekonsiliasi antarunit.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(13, $lesson$# Anggaran, forecast, dan analisis varians

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Anggaran ritel dibangun dari asumsi trafik, conversion, basket size, margin, kalender musiman, kebutuhan stok, dan biaya. Forecast diperbarui berdasarkan informasi aktual dan perubahan pasar. Varians perlu diurai menjadi faktor volume, harga, bauran produk, dan efisiensi jika data memungkinkan.

Gunakan skenario dasar, optimistis, dan tekanan. Pemilik anggaran harus menjelaskan tindakan korektif dan risiko. Hindari target yang mendorong manipulasi transaksi atau pengurangan kontrol penting.

## Studi kasus
Penjualan melampaui anggaran tetapi margin dan kas memburuk. Analisis penyebabnya.

## Praktikum
Buat anggaran bulanan dan forecast rolling 3 bulan.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["akuntansi ritel","transaksi POS","rekonsiliasi","kontrol internal","laporan manajemen"]'::jsonb, '{"title":"Anggaran, forecast, dan analisis varians","brief":"Penjualan melampaui anggaran tetapi margin dan kas memburuk. Analisis penyebabnya.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Penjualan melampaui anggaran tetapi margin dan kas memburuk. Analisis penyebabnya."},{"type":"praktikum","prompt":"Buat anggaran bulanan dan forecast rolling 3 bulan."}]'::jsonb, '{"title":"Lab akuntansi ritel","description":"Buat anggaran bulanan dan forecast rolling 3 bulan.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(14, $lesson$# KPI keuangan dan unit economics toko

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
KPI keuangan ritel meliputi gross margin, net margin, contribution margin, inventory turnover, GMROI, sales per square meter, labor cost ratio, dan cash conversion cycle. Definisi formula, periode, denominator, serta sumber data harus konsisten.

GMROI membandingkan margin kotor dengan investasi rata-rata persediaan. Angka yang tinggi perlu dibaca bersama ketersediaan dan tingkat layanan. Tidak ada satu rasio yang cukup untuk menilai kesehatan toko; gunakan dashboard yang menghubungkan keuangan dan operasi.

## Studi kasus
Dua kategori memiliki omzet sama tetapi kebutuhan modal stok berbeda. Bandingkan GMROI.

## Praktikum
Hitung margin, turnover, GMROI, dan biaya tenaga kerja dari dataset latihan.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["akuntansi ritel","transaksi POS","rekonsiliasi","kontrol internal","laporan manajemen"]'::jsonb, '{"title":"KPI keuangan dan unit economics toko","brief":"Dua kategori memiliki omzet sama tetapi kebutuhan modal stok berbeda. Bandingkan GMROI.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Dua kategori memiliki omzet sama tetapi kebutuhan modal stok berbeda. Bandingkan GMROI."},{"type":"praktikum","prompt":"Hitung margin, turnover, GMROI, dan biaya tenaga kerja dari dataset latihan."}]'::jsonb, '{"title":"Lab akuntansi ritel","description":"Hitung margin, turnover, GMROI, dan biaya tenaga kerja dari dataset latihan.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(15, $lesson$# Audit internal dan fraud pada transaksi ritel

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Audit internal menilai desain dan pelaksanaan kontrol. Area berisiko meliputi void setelah pembayaran, refund fiktif, diskon tidak sah, vendor terkait, manipulasi stok, dan perubahan harga. Audit berbasis risiko memprioritaskan kemungkinan, dampak, dan kontrol yang ada.

Gunakan log aktivitas, sampling, rekonsiliasi, dan bukti yang sah. Investigasi harus objektif, menjaga kerahasiaan, serta mengikuti prosedur organisasi dan hukum. Temuan memuat kriteria, kondisi, sebab, dampak, dan rekomendasi.

## Studi kasus
Refund meningkat pada satu kasir di jam tertentu. Susun analisis exception tanpa menuduh sebelum bukti.

## Praktikum
Buat matriks risiko-kontrol dan program audit transaksi POS.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["akuntansi ritel","transaksi POS","rekonsiliasi","kontrol internal","laporan manajemen"]'::jsonb, '{"title":"Audit internal dan fraud pada transaksi ritel","brief":"Refund meningkat pada satu kasir di jam tertentu. Susun analisis exception tanpa menuduh sebelum bukti.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Refund meningkat pada satu kasir di jam tertentu. Susun analisis exception tanpa menuduh sebelum bukti."},{"type":"praktikum","prompt":"Buat matriks risiko-kontrol dan program audit transaksi POS."}]'::jsonb, '{"title":"Lab akuntansi ritel","description":"Buat matriks risiko-kontrol dan program audit transaksi POS.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(16, $lesson$# Proyek laporan keuangan dan keputusan toko

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Proyek akhir menggabungkan transaksi POS, persediaan, pembelian, payroll, biaya, settlement, dan anggaran menjadi laporan manajemen. Validasi kelengkapan dan cut-off sebelum menghitung margin atau laba. Sajikan hasil per cabang dan kategori serta jelaskan anomali.

Rekomendasi harus menghubungkan data dengan tindakan, pemilik, target, biaya, dan risiko. Pisahkan fakta aktual dari estimasi. Lampirkan rekonsiliasi dan dokumentasi formula agar keputusan dapat diaudit.

## Studi kasus
Manajemen harus memilih antara menaikkan harga, mengurangi biaya, atau mengubah assortment. Buat analisis berbasis laporan.

## Praktikum
Susun paket laporan bulanan toko beserta memo keputusan dan KPI.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["akuntansi ritel","transaksi POS","rekonsiliasi","kontrol internal","laporan manajemen"]'::jsonb, '{"title":"Proyek laporan keuangan dan keputusan toko","brief":"Manajemen harus memilih antara menaikkan harga, mengurangi biaya, atau mengubah assortment. Buat analisis berbasis laporan.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Manajemen harus memilih antara menaikkan harga, mengurangi biaya, atau mengubah assortment. Buat analisis berbasis laporan."},{"type":"praktikum","prompt":"Susun paket laporan bulanan toko beserta memo keputusan dan KPI."}]'::jsonb, '{"title":"Lab akuntansi ritel","description":"Susun paket laporan bulanan toko beserta memo keputusan dan KPI.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb)
) as v(chapter_number,content,key_terms,case_study,exercises,simulation) where c.document_id='18fb2ea8-c98a-4f08-a23c-7a73473d3b56'::uuid and c.chapter_number=v.chapter_number;
insert into public.retail_course_sources (chapter_id,source_type,title,authors,publication,publication_year,url,citation,access_note)
select c.id,s.source_type,s.title,s.authors,s.publication,s.publication_year,s.url,s.citation,s.access_note from public.retail_course_chapters c cross join (values ('book','Principles of Financial Accounting','Mitchell Franklin, Patty Graybeal, and Dixon Cooper','OpenStax',2019,'https://openstax.org/details/books/principles-financial-accounting','Franklin, M., Graybeal, P., & Cooper, D. (2019). Principles of Financial Accounting. OpenStax.','Open textbook for introductory financial accounting.'),('standard','Conceptual Framework for Financial Reporting','International Accounting Standards Board','IFRS Foundation',2018,'https://www.ifrs.org/issued-standards/list-of-standards/conceptual-framework/','IASB. (2018). Conceptual Framework for Financial Reporting.','Check current standards and local adoption requirements.'),('website','Direktorat Jenderal Pajak','Kementerian Keuangan Republik Indonesia','DJP',2025,'https://www.pajak.go.id/','Direktorat Jenderal Pajak. Portal resmi perpajakan.','Verify current tax obligations and guidance.')) s(source_type,title,authors,publication,publication_year,url,citation,access_note) where c.document_id='18fb2ea8-c98a-4f08-a23c-7a73473d3b56'::uuid and not exists(select 1 from public.retail_course_sources x where x.chapter_id=c.id and x.title=s.title);
update public.retail_learning_assessments set title='Evaluasi Kompetensi: Akuntansi Ritel',questions='[{"id":"q1","prompt":"Apa prinsip utama dalam akuntansi ritel?","options":[{"id":"a","label":"Mencatat fakta, bukti, kewenangan, dan kontrol secara konsisten","correct":true,"explanation":"Jejak bukti dan kontrol membuat proses dapat ditelusuri."},{"id":"b","label":"Mengubah catatan agar hasil terlihat sesuai target","correct":false,"explanation":"Catatan harus mencerminkan fakta."},{"id":"c","label":"Mengabaikan transaksi yang sulit direkonsiliasi","correct":false,"explanation":"Selisih harus diselidiki dan didokumentasikan."}]},{"id":"q2","prompt":"Bagaimana menangani perbedaan data atau dokumen?","options":[{"id":"a","label":"Telusuri sumber, cocokkan bukti, catat selisih, dan eskalasi","correct":true,"explanation":"Proses ini menjaga integritas dan akuntabilitas."},{"id":"b","label":"Hapus data yang tidak cocok","correct":false,"explanation":"Penghapusan tanpa bukti merusak audit trail."},{"id":"c","label":"Menyalahkan petugas tanpa investigasi","correct":false,"explanation":"Kesimpulan perlu didasarkan pada bukti."}]},{"id":"q3","prompt":"Apa manfaat SOP dan pemisahan tugas?","options":[{"id":"a","label":"Mengurangi kesalahan dan konflik kepentingan serta memperjelas tanggung jawab","correct":true,"explanation":"Kontrol membantu mencegah dan mendeteksi risiko."},{"id":"b","label":"Menjamin tidak ada risiko sama sekali","correct":false,"explanation":"Kontrol mengurangi risiko, bukan menghilangkannya."},{"id":"c","label":"Menghapus kebutuhan pengawasan","correct":false,"explanation":"Pengawasan tetap dibutuhkan."}]},{"id":"q4","prompt":"Apa yang harus dilakukan sebelum mengambil keputusan berdasarkan laporan?","options":[{"id":"a","label":"Memeriksa definisi, periode, kelengkapan, asumsi, dan keterbatasan","correct":true,"explanation":"Kualitas keputusan bergantung pada kualitas bukti."},{"id":"b","label":"Memilih angka yang paling menguntungkan","correct":false,"explanation":"Pemilihan selektif menghasilkan bias."},{"id":"c","label":"Mengabaikan sumber data","correct":false,"explanation":"Sumber dan metodologi harus diketahui."}]},{"id":"q5","prompt":"Bagaimana memastikan materi dan prosedur tetap relevan?","options":[{"id":"a","label":"Meninjau berkala terhadap bukti, standar, dan aturan resmi terbaru","correct":true,"explanation":"Kebijakan perlu diperbarui saat konteks berubah."},{"id":"b","label":"Menggunakan satu aturan lama untuk semua kondisi","correct":false,"explanation":"Aturan dapat berubah dan penerapannya kontekstual."},{"id":"c","label":"Mengandalkan asumsi pribadi","correct":false,"explanation":"Keputusan perlu sumber yang dapat diverifikasi."}]}]'::jsonb,passing_score=70,updated_at=now() where document_id='18fb2ea8-c98a-4f08-a23c-7a73473d3b56'::uuid;