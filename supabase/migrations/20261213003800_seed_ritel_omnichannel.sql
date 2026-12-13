-- ORBITRA teaching draft: Ritel Omnichannel, Semester 7.
-- Instructor, privacy, and security review required before publication.
update public.retail_course_chapters c set title=v.title,content=v.content,key_terms=v.key_terms,case_study=v.case_study,exercises=v.exercises,simulation=v.simulation,publication_status='review',updated_at=now() from (values
(1, 'Konsep dan strategi omnichannel ritel', $lesson$# Konsep dan strategi omnichannel ritel

## Capaian pembelajaran
Mahasiswa mampu merancang pengalaman dan operasi omnichannel ritel yang konsisten, terukur, aman, dan berkelanjutan.

## Materi inti
Omnichannel mengintegrasikan kanal dan operasi agar pelanggan memperoleh pengalaman konsisten saat berpindah antara toko, website, aplikasi, marketplace, media sosial, dan layanan pelanggan. Multichannel berarti banyak kanal tersedia; omnichannel menuntut koordinasi data, stok, pesanan, harga, dan layanan.

Strategi dimulai dari misi pelanggan dan proposisi nilai, bukan sekadar menambah kanal. Tentukan peran tiap kanal, proses lintas kanal, pemilik, biaya, dan indikator. Pastikan janji layanan dapat dipenuhi oleh operasi.

## Studi kasus
Kanal banyak tetapi pengalaman pelanggan terpecah. Susun strategi integrasi.

## Praktikum
Buat channel strategy dan operating model.

## Evaluasi mandiri
1. Petakan journey, kanal, proses, dan data.
2. Jelaskan integrasi, kontrol, biaya, dan risiko.
3. Tentukan KPI serta syarat implementasi.

## Catatan akademik
Contoh merupakan latihan. Integrasi nyata harus diuji terhadap kontrak mitra, keamanan, privasi, dan ketentuan konsumen yang berlaku.$lesson$, '["omnichannel","OMS","ATP","fulfillment","CRM","unit economics"]'::jsonb, '{"title":"Konsep dan strategi omnichannel ritel","brief":"Kanal banyak tetapi pengalaman pelanggan terpecah. Susun strategi integrasi.","discussion_questions":["Apa kebutuhan pelanggan lintas kanal?","Data dan proses apa yang harus sinkron?","Bagaimana mengukur kontribusi dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Kanal banyak tetapi pengalaman pelanggan terpecah. Susun strategi integrasi."},{"type":"praktikum","prompt":"Buat channel strategy dan operating model."}]'::jsonb, '{"title":"Lab omnichannel ritel","description":"Buat channel strategy dan operating model.","inputs":["kanal dan journey","stok dan order","biaya serta SLA"],"outputs":["desain integrasi","KPI omnichannel","roadmap implementasi"]}'::jsonb),
(2, 'Customer journey lintas kanal', $lesson$# Customer journey lintas kanal

## Capaian pembelajaran
Mahasiswa mampu merancang pengalaman dan operasi omnichannel ritel yang konsisten, terukur, aman, dan berkelanjutan.

## Materi inti
Customer journey lintas kanal memetakan perpindahan pelanggan dari discovery, consideration, purchase, fulfillment, hingga after-sales. Pelanggan dapat melihat produk di media sosial, membandingkan di website, membeli di marketplace, mengambil di toko, dan mengajukan retur melalui layanan.

Petakan data dan konteks yang harus terbawa saat perpindahan. Hindari memaksa pelanggan mengulang informasi. Gunakan riset untuk menemukan titik gesekan dan kebutuhan yang berbeda per segmen.

## Studi kasus
Pelanggan harus mengulang data saat pindah kanal. Perbaiki journey.

## Praktikum
Gambar journey map lintas kanal dan data yang dibutuhkan.

## Evaluasi mandiri
1. Petakan journey, kanal, proses, dan data.
2. Jelaskan integrasi, kontrol, biaya, dan risiko.
3. Tentukan KPI serta syarat implementasi.

## Catatan akademik
Contoh merupakan latihan. Integrasi nyata harus diuji terhadap kontrak mitra, keamanan, privasi, dan ketentuan konsumen yang berlaku.$lesson$, '["omnichannel","OMS","ATP","fulfillment","CRM","unit economics"]'::jsonb, '{"title":"Customer journey lintas kanal","brief":"Pelanggan harus mengulang data saat pindah kanal. Perbaiki journey.","discussion_questions":["Apa kebutuhan pelanggan lintas kanal?","Data dan proses apa yang harus sinkron?","Bagaimana mengukur kontribusi dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pelanggan harus mengulang data saat pindah kanal. Perbaiki journey."},{"type":"praktikum","prompt":"Gambar journey map lintas kanal dan data yang dibutuhkan."}]'::jsonb, '{"title":"Lab omnichannel ritel","description":"Gambar journey map lintas kanal dan data yang dibutuhkan.","inputs":["kanal dan journey","stok dan order","biaya serta SLA"],"outputs":["desain integrasi","KPI omnichannel","roadmap implementasi"]}'::jsonb),
(3, 'Arsitektur kanal dan peran toko fisik', $lesson$# Arsitektur kanal dan peran toko fisik

## Capaian pembelajaran
Mahasiswa mampu merancang pengalaman dan operasi omnichannel ritel yang konsisten, terukur, aman, dan berkelanjutan.

## Materi inti
Toko fisik dapat berfungsi sebagai titik pengalaman, pickup, retur, fulfillment, konsultasi, dan showroom. Website dan aplikasi mendukung pencarian, informasi, pembayaran, dan layanan mandiri. Kanal marketplace memberi jangkauan tetapi memiliki aturan dan biaya sendiri.

Tetapkan peran berdasarkan pelanggan, kategori, kapasitas, dan ekonomi kanal. Sinkronkan kebijakan harga dan layanan serta hindari konflik insentif antarunit.

## Studi kasus
Toko dan e-commerce berebut penjualan serta stok. Tetapkan peran kanal.

## Praktikum
Buat matriks peran toko, website, aplikasi, dan marketplace.

## Evaluasi mandiri
1. Petakan journey, kanal, proses, dan data.
2. Jelaskan integrasi, kontrol, biaya, dan risiko.
3. Tentukan KPI serta syarat implementasi.

## Catatan akademik
Contoh merupakan latihan. Integrasi nyata harus diuji terhadap kontrak mitra, keamanan, privasi, dan ketentuan konsumen yang berlaku.$lesson$, '["omnichannel","OMS","ATP","fulfillment","CRM","unit economics"]'::jsonb, '{"title":"Arsitektur kanal dan peran toko fisik","brief":"Toko dan e-commerce berebut penjualan serta stok. Tetapkan peran kanal.","discussion_questions":["Apa kebutuhan pelanggan lintas kanal?","Data dan proses apa yang harus sinkron?","Bagaimana mengukur kontribusi dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Toko dan e-commerce berebut penjualan serta stok. Tetapkan peran kanal."},{"type":"praktikum","prompt":"Buat matriks peran toko, website, aplikasi, dan marketplace."}]'::jsonb, '{"title":"Lab omnichannel ritel","description":"Buat matriks peran toko, website, aplikasi, dan marketplace.","inputs":["kanal dan journey","stok dan order","biaya serta SLA"],"outputs":["desain integrasi","KPI omnichannel","roadmap implementasi"]}'::jsonb),
(4, 'E-commerce, marketplace, dan social commerce', $lesson$# E-commerce, marketplace, dan social commerce

## Capaian pembelajaran
Mahasiswa mampu merancang pengalaman dan operasi omnichannel ritel yang konsisten, terukur, aman, dan berkelanjutan.

## Materi inti
E-commerce mengelola transaksi melalui kanal milik sendiri; marketplace menyediakan infrastruktur pihak ketiga; social commerce menggabungkan penemuan, interaksi, dan pembelian melalui platform sosial. Setiap kanal memiliki komisi, SLA, kontrol data, dan ketergantungan berbeda.

Pastikan informasi produk, harga, stok, retur, dan identitas penjual akurat. Evaluasi biaya total, kualitas traffic, akses data, dan ketentuan platform. Rancang fallback saat kanal atau API terganggu.

## Studi kasus
Marketplace tumbuh tetapi biaya komisi menekan margin. Evaluasi kanal.

## Praktikum
Hitung unit economics marketplace dan social commerce.

## Evaluasi mandiri
1. Petakan journey, kanal, proses, dan data.
2. Jelaskan integrasi, kontrol, biaya, dan risiko.
3. Tentukan KPI serta syarat implementasi.

## Catatan akademik
Contoh merupakan latihan. Integrasi nyata harus diuji terhadap kontrak mitra, keamanan, privasi, dan ketentuan konsumen yang berlaku.$lesson$, '["omnichannel","OMS","ATP","fulfillment","CRM","unit economics"]'::jsonb, '{"title":"E-commerce, marketplace, dan social commerce","brief":"Marketplace tumbuh tetapi biaya komisi menekan margin. Evaluasi kanal.","discussion_questions":["Apa kebutuhan pelanggan lintas kanal?","Data dan proses apa yang harus sinkron?","Bagaimana mengukur kontribusi dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Marketplace tumbuh tetapi biaya komisi menekan margin. Evaluasi kanal."},{"type":"praktikum","prompt":"Hitung unit economics marketplace dan social commerce."}]'::jsonb, '{"title":"Lab omnichannel ritel","description":"Hitung unit economics marketplace dan social commerce.","inputs":["kanal dan journey","stok dan order","biaya serta SLA"],"outputs":["desain integrasi","KPI omnichannel","roadmap implementasi"]}'::jsonb),
(5, 'Master data produk dan konsistensi katalog', $lesson$# Master data produk dan konsistensi katalog

## Capaian pembelajaran
Mahasiswa mampu merancang pengalaman dan operasi omnichannel ritel yang konsisten, terukur, aman, dan berkelanjutan.

## Materi inti
Master data produk harus konsisten untuk SKU, barcode, nama, atribut, ukuran, foto, harga, dan kategori. Satu produk dapat memiliki variasi SKU dan bundle. Katalog yang tidak konsisten menyebabkan pencarian buruk, salah pesanan, retur, dan perbedaan informasi.

Tentukan system of record, pemilik data, workflow perubahan, validasi, dan versi. Kelola gambar serta deskripsi dengan hak penggunaan yang benar. Sinkronisasi harus mempertahankan jejak perubahan.

## Studi kasus
SKU dan foto berbeda antar kanal. Buat governance katalog.

## Praktikum
Buat product data dictionary dan workflow perubahan katalog.

## Evaluasi mandiri
1. Petakan journey, kanal, proses, dan data.
2. Jelaskan integrasi, kontrol, biaya, dan risiko.
3. Tentukan KPI serta syarat implementasi.

## Catatan akademik
Contoh merupakan latihan. Integrasi nyata harus diuji terhadap kontrak mitra, keamanan, privasi, dan ketentuan konsumen yang berlaku.$lesson$, '["omnichannel","OMS","ATP","fulfillment","CRM","unit economics"]'::jsonb, '{"title":"Master data produk dan konsistensi katalog","brief":"SKU dan foto berbeda antar kanal. Buat governance katalog.","discussion_questions":["Apa kebutuhan pelanggan lintas kanal?","Data dan proses apa yang harus sinkron?","Bagaimana mengukur kontribusi dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"SKU dan foto berbeda antar kanal. Buat governance katalog."},{"type":"praktikum","prompt":"Buat product data dictionary dan workflow perubahan katalog."}]'::jsonb, '{"title":"Lab omnichannel ritel","description":"Buat product data dictionary dan workflow perubahan katalog.","inputs":["kanal dan journey","stok dan order","biaya serta SLA"],"outputs":["desain integrasi","KPI omnichannel","roadmap implementasi"]}'::jsonb),
(6, 'Inventory visibility dan ketersediaan lintas kanal', $lesson$# Inventory visibility dan ketersediaan lintas kanal

## Capaian pembelajaran
Mahasiswa mampu merancang pengalaman dan operasi omnichannel ritel yang konsisten, terukur, aman, dan berkelanjutan.

## Materi inti
Inventory visibility menampilkan stok tersedia, dialokasikan, dalam perjalanan, rusak, dan safety stock per lokasi. Available-to-promise perlu mempertimbangkan reservasi, buffer, waktu pembaruan, dan kapasitas fulfillment.

Data stok yang terlambat dapat menyebabkan overselling. Tentukan frekuensi sinkronisasi, aturan reservasi, cycle count, dan fallback. Ukur inventory accuracy, cancellation due to stock, dan on-shelf availability.

## Studi kasus
Pesanan online dibatalkan karena stok tidak sinkron. Perbaiki visibility.

## Praktikum
Rancang ATP dan aturan reservasi stok.

## Evaluasi mandiri
1. Petakan journey, kanal, proses, dan data.
2. Jelaskan integrasi, kontrol, biaya, dan risiko.
3. Tentukan KPI serta syarat implementasi.

## Catatan akademik
Contoh merupakan latihan. Integrasi nyata harus diuji terhadap kontrak mitra, keamanan, privasi, dan ketentuan konsumen yang berlaku.$lesson$, '["omnichannel","OMS","ATP","fulfillment","CRM","unit economics"]'::jsonb, '{"title":"Inventory visibility dan ketersediaan lintas kanal","brief":"Pesanan online dibatalkan karena stok tidak sinkron. Perbaiki visibility.","discussion_questions":["Apa kebutuhan pelanggan lintas kanal?","Data dan proses apa yang harus sinkron?","Bagaimana mengukur kontribusi dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pesanan online dibatalkan karena stok tidak sinkron. Perbaiki visibility."},{"type":"praktikum","prompt":"Rancang ATP dan aturan reservasi stok."}]'::jsonb, '{"title":"Lab omnichannel ritel","description":"Rancang ATP dan aturan reservasi stok.","inputs":["kanal dan journey","stok dan order","biaya serta SLA"],"outputs":["desain integrasi","KPI omnichannel","roadmap implementasi"]}'::jsonb),
(7, 'Order Management System dan orkestrasi pesanan', $lesson$# Order Management System dan orkestrasi pesanan

## Capaian pembelajaran
Mahasiswa mampu merancang pengalaman dan operasi omnichannel ritel yang konsisten, terukur, aman, dan berkelanjutan.

## Materi inti
OMS mengelola pesanan dari berbagai kanal dan menentukan sumber pemenuhan berdasarkan stok, lokasi, biaya, kapasitas, dan service promise. Orkestrasi mencakup order capture, validation, allocation, picking, shipping, status, cancellation, dan exception.

Integrasi memerlukan idempotency, retry, logging, dan penanganan status yang konsisten. Satu pesanan tidak boleh diproses ganda ketika webhook terkirim ulang. Tentukan prioritas dan eskalasi manual.

## Studi kasus
Pesanan marketplace terproses dua kali akibat retry. Rancang kontrol OMS.

## Praktikum
Gambar order lifecycle dan exception workflow OMS.

## Evaluasi mandiri
1. Petakan journey, kanal, proses, dan data.
2. Jelaskan integrasi, kontrol, biaya, dan risiko.
3. Tentukan KPI serta syarat implementasi.

## Catatan akademik
Contoh merupakan latihan. Integrasi nyata harus diuji terhadap kontrak mitra, keamanan, privasi, dan ketentuan konsumen yang berlaku.$lesson$, '["omnichannel","OMS","ATP","fulfillment","CRM","unit economics"]'::jsonb, '{"title":"Order Management System dan orkestrasi pesanan","brief":"Pesanan marketplace terproses dua kali akibat retry. Rancang kontrol OMS.","discussion_questions":["Apa kebutuhan pelanggan lintas kanal?","Data dan proses apa yang harus sinkron?","Bagaimana mengukur kontribusi dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pesanan marketplace terproses dua kali akibat retry. Rancang kontrol OMS."},{"type":"praktikum","prompt":"Gambar order lifecycle dan exception workflow OMS."}]'::jsonb, '{"title":"Lab omnichannel ritel","description":"Gambar order lifecycle dan exception workflow OMS.","inputs":["kanal dan journey","stok dan order","biaya serta SLA"],"outputs":["desain integrasi","KPI omnichannel","roadmap implementasi"]}'::jsonb),
(8, 'Click-and-collect dan ship-from-store', $lesson$# Click-and-collect dan ship-from-store

## Capaian pembelajaran
Mahasiswa mampu merancang pengalaman dan operasi omnichannel ritel yang konsisten, terukur, aman, dan berkelanjutan.

## Materi inti
Click-and-collect memungkinkan pelanggan memesan online dan mengambil di toko; ship-from-store menggunakan stok toko untuk memenuhi pesanan. Kedua model memerlukan picking, staging, verifikasi, notifikasi, dan prosedur no-show atau stok tidak ditemukan.

Evaluasi kapasitas staf, ruang staging, waktu persiapan, akurasi picking, dan dampak pada pelanggan toko. Jangan menjanjikan waktu pickup sebelum stok diverifikasi.

## Studi kasus
Pickup dijanjikan sebelum stok diverifikasi. Buat proses click-and-collect.

## Praktikum
Buat SOP pickup dan ship-from-store.

## Evaluasi mandiri
1. Petakan journey, kanal, proses, dan data.
2. Jelaskan integrasi, kontrol, biaya, dan risiko.
3. Tentukan KPI serta syarat implementasi.

## Catatan akademik
Contoh merupakan latihan. Integrasi nyata harus diuji terhadap kontrak mitra, keamanan, privasi, dan ketentuan konsumen yang berlaku.$lesson$, '["omnichannel","OMS","ATP","fulfillment","CRM","unit economics"]'::jsonb, '{"title":"Click-and-collect dan ship-from-store","brief":"Pickup dijanjikan sebelum stok diverifikasi. Buat proses click-and-collect.","discussion_questions":["Apa kebutuhan pelanggan lintas kanal?","Data dan proses apa yang harus sinkron?","Bagaimana mengukur kontribusi dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pickup dijanjikan sebelum stok diverifikasi. Buat proses click-and-collect."},{"type":"praktikum","prompt":"Buat SOP pickup dan ship-from-store."}]'::jsonb, '{"title":"Lab omnichannel ritel","description":"Buat SOP pickup dan ship-from-store.","inputs":["kanal dan journey","stok dan order","biaya serta SLA"],"outputs":["desain integrasi","KPI omnichannel","roadmap implementasi"]}'::jsonb),
(9, 'Pembayaran, refund, dan rekonsiliasi omnichannel', $lesson$# Pembayaran, refund, dan rekonsiliasi omnichannel

## Capaian pembelajaran
Mahasiswa mampu merancang pengalaman dan operasi omnichannel ritel yang konsisten, terukur, aman, dan berkelanjutan.

## Materi inti
Pembayaran lintas kanal dapat memakai kartu, transfer, dompet digital, cash on delivery, atau payment gateway. Proses harus menangani authorization, capture, settlement, refund, chargeback, dan rekonsiliasi. Status pembayaran tidak selalu sama dengan status pesanan.

Simpan referensi transaksi dan cocokkan nilai bruto, biaya, refund, serta settlement. Lindungi data pembayaran dan jangan menyimpan kredensial sensitif tanpa kepatuhan yang sesuai.

## Studi kasus
Refund selesai di gateway tetapi status pesanan belum berubah. Rekonsiliasi.

## Praktikum
Buat flow pembayaran, settlement, dan refund reconciliation.

## Evaluasi mandiri
1. Petakan journey, kanal, proses, dan data.
2. Jelaskan integrasi, kontrol, biaya, dan risiko.
3. Tentukan KPI serta syarat implementasi.

## Catatan akademik
Contoh merupakan latihan. Integrasi nyata harus diuji terhadap kontrak mitra, keamanan, privasi, dan ketentuan konsumen yang berlaku.$lesson$, '["omnichannel","OMS","ATP","fulfillment","CRM","unit economics"]'::jsonb, '{"title":"Pembayaran, refund, dan rekonsiliasi omnichannel","brief":"Refund selesai di gateway tetapi status pesanan belum berubah. Rekonsiliasi.","discussion_questions":["Apa kebutuhan pelanggan lintas kanal?","Data dan proses apa yang harus sinkron?","Bagaimana mengukur kontribusi dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Refund selesai di gateway tetapi status pesanan belum berubah. Rekonsiliasi."},{"type":"praktikum","prompt":"Buat flow pembayaran, settlement, dan refund reconciliation."}]'::jsonb, '{"title":"Lab omnichannel ritel","description":"Buat flow pembayaran, settlement, dan refund reconciliation.","inputs":["kanal dan journey","stok dan order","biaya serta SLA"],"outputs":["desain integrasi","KPI omnichannel","roadmap implementasi"]}'::jsonb),
(10, 'Pengiriman, last mile, dan service promise', $lesson$# Pengiriman, last mile, dan service promise

## Capaian pembelajaran
Mahasiswa mampu merancang pengalaman dan operasi omnichannel ritel yang konsisten, terukur, aman, dan berkelanjutan.

## Materi inti
Last mile menghubungkan titik fulfillment dengan pelanggan. Service promise menetapkan waktu, biaya, opsi, dan kondisi pengiriman. Kecepatan harus seimbang dengan biaya, kapasitas, dan reliabilitas.

Gunakan tracking, proof of delivery, notifikasi, dan prosedur gagal antar. Ukur OTIF, first attempt delivery, cost per order, damage, dan customer effort. Hindari klaim waktu yang tidak dapat dipenuhi.

## Studi kasus
Pengiriman same-day sering terlambat. Perbaiki service promise.

## Praktikum
Rancang delivery promise dan dashboard last mile.

## Evaluasi mandiri
1. Petakan journey, kanal, proses, dan data.
2. Jelaskan integrasi, kontrol, biaya, dan risiko.
3. Tentukan KPI serta syarat implementasi.

## Catatan akademik
Contoh merupakan latihan. Integrasi nyata harus diuji terhadap kontrak mitra, keamanan, privasi, dan ketentuan konsumen yang berlaku.$lesson$, '["omnichannel","OMS","ATP","fulfillment","CRM","unit economics"]'::jsonb, '{"title":"Pengiriman, last mile, dan service promise","brief":"Pengiriman same-day sering terlambat. Perbaiki service promise.","discussion_questions":["Apa kebutuhan pelanggan lintas kanal?","Data dan proses apa yang harus sinkron?","Bagaimana mengukur kontribusi dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pengiriman same-day sering terlambat. Perbaiki service promise."},{"type":"praktikum","prompt":"Rancang delivery promise dan dashboard last mile."}]'::jsonb, '{"title":"Lab omnichannel ritel","description":"Rancang delivery promise dan dashboard last mile.","inputs":["kanal dan journey","stok dan order","biaya serta SLA"],"outputs":["desain integrasi","KPI omnichannel","roadmap implementasi"]}'::jsonb),
(11, 'Retur omnichannel dan reverse logistics', $lesson$# Retur omnichannel dan reverse logistics

## Capaian pembelajaran
Mahasiswa mampu merancang pengalaman dan operasi omnichannel ritel yang konsisten, terukur, aman, dan berkelanjutan.

## Materi inti
Retur omnichannel harus dapat dilakukan dengan aturan yang jelas lintas kanal. Proses mencakup validasi transaksi, kondisi barang, refund, restock, repair, return to vendor, dan disposal. Kebijakan dapat berbeda menurut kategori dan ketentuan hukum, tetapi harus transparan.

Satu identitas pesanan perlu menghubungkan pembelian dan retur. Analisis alasan retur untuk memperbaiki konten, ukuran, kualitas, picking, dan pengiriman. Jaga bukti dan audit trail.

## Studi kasus
Pelanggan membeli online tetapi toko menolak retur tanpa alasan jelas. Rancang kebijakan.

## Praktikum
Buat policy matrix retur lintas kanal.

## Evaluasi mandiri
1. Petakan journey, kanal, proses, dan data.
2. Jelaskan integrasi, kontrol, biaya, dan risiko.
3. Tentukan KPI serta syarat implementasi.

## Catatan akademik
Contoh merupakan latihan. Integrasi nyata harus diuji terhadap kontrak mitra, keamanan, privasi, dan ketentuan konsumen yang berlaku.$lesson$, '["omnichannel","OMS","ATP","fulfillment","CRM","unit economics"]'::jsonb, '{"title":"Retur omnichannel dan reverse logistics","brief":"Pelanggan membeli online tetapi toko menolak retur tanpa alasan jelas. Rancang kebijakan.","discussion_questions":["Apa kebutuhan pelanggan lintas kanal?","Data dan proses apa yang harus sinkron?","Bagaimana mengukur kontribusi dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pelanggan membeli online tetapi toko menolak retur tanpa alasan jelas. Rancang kebijakan."},{"type":"praktikum","prompt":"Buat policy matrix retur lintas kanal."}]'::jsonb, '{"title":"Lab omnichannel ritel","description":"Buat policy matrix retur lintas kanal.","inputs":["kanal dan journey","stok dan order","biaya serta SLA"],"outputs":["desain integrasi","KPI omnichannel","roadmap implementasi"]}'::jsonb),
(12, 'CRM, identitas pelanggan, dan personalisasi', $lesson$# CRM, identitas pelanggan, dan personalisasi

## Capaian pembelajaran
Mahasiswa mampu merancang pengalaman dan operasi omnichannel ritel yang konsisten, terukur, aman, dan berkelanjutan.

## Materi inti
CRM menghubungkan profil pelanggan dan interaksi lintas kanal. Identity resolution menggabungkan identitas dengan tingkat keyakinan dan aturan yang jelas. Jangan menggabungkan dua akun hanya karena nama atau nomor mirip.

Personalisasi harus relevan, transparan, dan sesuai dasar pemrosesan data. Batasi data, akses, frekuensi pesan, dan retensi. Ukur manfaat bersama unsubscribe, keluhan, dan kepercayaan.

## Studi kasus
Dua akun pelanggan tergabung keliru. Buat aturan identity resolution.

## Praktikum
Buat identity resolution rules dan privacy controls.

## Evaluasi mandiri
1. Petakan journey, kanal, proses, dan data.
2. Jelaskan integrasi, kontrol, biaya, dan risiko.
3. Tentukan KPI serta syarat implementasi.

## Catatan akademik
Contoh merupakan latihan. Integrasi nyata harus diuji terhadap kontrak mitra, keamanan, privasi, dan ketentuan konsumen yang berlaku.$lesson$, '["omnichannel","OMS","ATP","fulfillment","CRM","unit economics"]'::jsonb, '{"title":"CRM, identitas pelanggan, dan personalisasi","brief":"Dua akun pelanggan tergabung keliru. Buat aturan identity resolution.","discussion_questions":["Apa kebutuhan pelanggan lintas kanal?","Data dan proses apa yang harus sinkron?","Bagaimana mengukur kontribusi dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Dua akun pelanggan tergabung keliru. Buat aturan identity resolution."},{"type":"praktikum","prompt":"Buat identity resolution rules dan privacy controls."}]'::jsonb, '{"title":"Lab omnichannel ritel","description":"Buat identity resolution rules dan privacy controls.","inputs":["kanal dan journey","stok dan order","biaya serta SLA"],"outputs":["desain integrasi","KPI omnichannel","roadmap implementasi"]}'::jsonb),
(13, 'Customer service terpadu dan complaint handling', $lesson$# Customer service terpadu dan complaint handling

## Capaian pembelajaran
Mahasiswa mampu merancang pengalaman dan operasi omnichannel ritel yang konsisten, terukur, aman, dan berkelanjutan.

## Materi inti
Customer service terpadu memberikan akses sesuai kebutuhan pada riwayat pesanan, pembayaran, pengiriman, dan komplain. Agen perlu melihat konteks yang cukup tanpa membuka data berlebihan. Penanganan keluhan mengikuti proses mendengar, verifikasi, opsi, persetujuan, dan tindak lanjut.

Tetapkan SLA, kewenangan kompensasi, escalation path, dan knowledge base. Ukur first contact resolution, response time, repeat complaint, dan customer effort.

## Studi kasus
Agen tidak dapat melihat riwayat komplain dari kanal lain. Rancang service console.

## Praktikum
Rancang service workflow dan SLA.

## Evaluasi mandiri
1. Petakan journey, kanal, proses, dan data.
2. Jelaskan integrasi, kontrol, biaya, dan risiko.
3. Tentukan KPI serta syarat implementasi.

## Catatan akademik
Contoh merupakan latihan. Integrasi nyata harus diuji terhadap kontrak mitra, keamanan, privasi, dan ketentuan konsumen yang berlaku.$lesson$, '["omnichannel","OMS","ATP","fulfillment","CRM","unit economics"]'::jsonb, '{"title":"Customer service terpadu dan complaint handling","brief":"Agen tidak dapat melihat riwayat komplain dari kanal lain. Rancang service console.","discussion_questions":["Apa kebutuhan pelanggan lintas kanal?","Data dan proses apa yang harus sinkron?","Bagaimana mengukur kontribusi dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Agen tidak dapat melihat riwayat komplain dari kanal lain. Rancang service console."},{"type":"praktikum","prompt":"Rancang service workflow dan SLA."}]'::jsonb, '{"title":"Lab omnichannel ritel","description":"Rancang service workflow dan SLA.","inputs":["kanal dan journey","stok dan order","biaya serta SLA"],"outputs":["desain integrasi","KPI omnichannel","roadmap implementasi"]}'::jsonb),
(14, 'KPI, atribusi, dan unit economics kanal', $lesson$# KPI, atribusi, dan unit economics kanal

## Capaian pembelajaran
Mahasiswa mampu merancang pengalaman dan operasi omnichannel ritel yang konsisten, terukur, aman, dan berkelanjutan.

## Materi inti
KPI omnichannel mencakup revenue by channel, contribution margin, cross-channel conversion, order cycle time, fill rate, cancellation, return rate, CAC, repeat rate, dan cost to serve. Atribusi harus menjelaskan cara pembagian kontribusi antar titik kontak.

ROAS atau omzet kanal tidak sama dengan profitabilitas. Hitung komisi, fulfillment, retur, promosi, dan biaya layanan. Bandingkan cohort dan pelanggan tanpa menggandakan transaksi lintas kanal.

## Studi kasus
Omzet kanal tinggi tetapi contribution margin negatif. Hitung cost to serve.

## Praktikum
Buat dashboard contribution margin lintas kanal.

## Evaluasi mandiri
1. Petakan journey, kanal, proses, dan data.
2. Jelaskan integrasi, kontrol, biaya, dan risiko.
3. Tentukan KPI serta syarat implementasi.

## Catatan akademik
Contoh merupakan latihan. Integrasi nyata harus diuji terhadap kontrak mitra, keamanan, privasi, dan ketentuan konsumen yang berlaku.$lesson$, '["omnichannel","OMS","ATP","fulfillment","CRM","unit economics"]'::jsonb, '{"title":"KPI, atribusi, dan unit economics kanal","brief":"Omzet kanal tinggi tetapi contribution margin negatif. Hitung cost to serve.","discussion_questions":["Apa kebutuhan pelanggan lintas kanal?","Data dan proses apa yang harus sinkron?","Bagaimana mengukur kontribusi dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Omzet kanal tinggi tetapi contribution margin negatif. Hitung cost to serve."},{"type":"praktikum","prompt":"Buat dashboard contribution margin lintas kanal."}]'::jsonb, '{"title":"Lab omnichannel ritel","description":"Buat dashboard contribution margin lintas kanal.","inputs":["kanal dan journey","stok dan order","biaya serta SLA"],"outputs":["desain integrasi","KPI omnichannel","roadmap implementasi"]}'::jsonb),
(15, 'Keamanan, privasi, dan tata kelola mitra', $lesson$# Keamanan, privasi, dan tata kelola mitra

## Capaian pembelajaran
Mahasiswa mampu merancang pengalaman dan operasi omnichannel ritel yang konsisten, terukur, aman, dan berkelanjutan.

## Materi inti
Keamanan omnichannel mencakup autentikasi, otorisasi, integrasi API, vendor risk, enkripsi, logging, dan respons insiden. Privasi data memerlukan tujuan yang sah, transparansi, minimisasi, retensi, serta pemenuhan hak subjek data.

Kontrak mitra perlu mengatur peran pemrosesan, insiden, subprosesor, penghapusan, dan audit. Jangan mengirim data pelanggan ke vendor tanpa pemeriksaan. Uji akses dan integrasi secara berkala.

## Studi kasus
Vendor meminta data pelanggan lengkap untuk promosi. Evaluasi privasi dan kontrak.

## Praktikum
Buat vendor risk assessment dan data processing inventory.

## Evaluasi mandiri
1. Petakan journey, kanal, proses, dan data.
2. Jelaskan integrasi, kontrol, biaya, dan risiko.
3. Tentukan KPI serta syarat implementasi.

## Catatan akademik
Contoh merupakan latihan. Integrasi nyata harus diuji terhadap kontrak mitra, keamanan, privasi, dan ketentuan konsumen yang berlaku.$lesson$, '["omnichannel","OMS","ATP","fulfillment","CRM","unit economics"]'::jsonb, '{"title":"Keamanan, privasi, dan tata kelola mitra","brief":"Vendor meminta data pelanggan lengkap untuk promosi. Evaluasi privasi dan kontrak.","discussion_questions":["Apa kebutuhan pelanggan lintas kanal?","Data dan proses apa yang harus sinkron?","Bagaimana mengukur kontribusi dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Vendor meminta data pelanggan lengkap untuk promosi. Evaluasi privasi dan kontrak."},{"type":"praktikum","prompt":"Buat vendor risk assessment dan data processing inventory."}]'::jsonb, '{"title":"Lab omnichannel ritel","description":"Buat vendor risk assessment dan data processing inventory.","inputs":["kanal dan journey","stok dan order","biaya serta SLA"],"outputs":["desain integrasi","KPI omnichannel","roadmap implementasi"]}'::jsonb),
(16, 'Roadmap transformasi omnichannel dan capstone', $lesson$# Roadmap transformasi omnichannel dan capstone

## Capaian pembelajaran
Mahasiswa mampu merancang pengalaman dan operasi omnichannel ritel yang konsisten, terukur, aman, dan berkelanjutan.

## Materi inti
Roadmap omnichannel dimulai dari fondasi master data, stok, dan proses; dilanjutkan integrasi pesanan, pembayaran, fulfillment, CRM, analitik, dan optimasi. Prioritaskan berdasarkan nilai pelanggan, risiko, biaya, dependensi, dan kesiapan organisasi.

Capstone harus memuat baseline, target, arsitektur, alur, biaya, kontrol, timeline, pilot, KPI, dan kriteria go/no-go. Evaluasi hasil setelah implementasi dan perbarui roadmap berdasarkan bukti.

## Studi kasus
Buat roadmap omnichannel 12 bulan untuk jaringan tiga cabang.

## Praktikum
Susun capstone omnichannel dengan KPI, biaya, dan milestone.

## Evaluasi mandiri
1. Petakan journey, kanal, proses, dan data.
2. Jelaskan integrasi, kontrol, biaya, dan risiko.
3. Tentukan KPI serta syarat implementasi.

## Catatan akademik
Contoh merupakan latihan. Integrasi nyata harus diuji terhadap kontrak mitra, keamanan, privasi, dan ketentuan konsumen yang berlaku.$lesson$, '["omnichannel","OMS","ATP","fulfillment","CRM","unit economics"]'::jsonb, '{"title":"Roadmap transformasi omnichannel dan capstone","brief":"Buat roadmap omnichannel 12 bulan untuk jaringan tiga cabang.","discussion_questions":["Apa kebutuhan pelanggan lintas kanal?","Data dan proses apa yang harus sinkron?","Bagaimana mengukur kontribusi dan risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Buat roadmap omnichannel 12 bulan untuk jaringan tiga cabang."},{"type":"praktikum","prompt":"Susun capstone omnichannel dengan KPI, biaya, dan milestone."}]'::jsonb, '{"title":"Lab omnichannel ritel","description":"Susun capstone omnichannel dengan KPI, biaya, dan milestone.","inputs":["kanal dan journey","stok dan order","biaya serta SLA"],"outputs":["desain integrasi","KPI omnichannel","roadmap implementasi"]}'::jsonb)
) as v(chapter_number,title,content,key_terms,case_study,exercises,simulation) where c.document_id='6e474a90-7270-4db5-abc9-dee6ff7bf508'::uuid and c.chapter_number=v.chapter_number;
insert into public.retail_course_sources (chapter_id,source_type,title,authors,publication,publication_year,url,citation,access_note) select c.id,s.source_type,s.title,s.authors,s.publication,s.publication_year,s.url,s.citation,s.access_note from public.retail_course_chapters c cross join (values ('book','Retailing Management','Michael Levy, Barton A. Weitz, and Dhruv Grewal','McGraw Hill',2022,'https://www.mheducation.com/','Levy, M., Weitz, B. A., & Grewal, D. Retailing Management.','Retail management textbook reference.'),('journal','The future of retailing','Dhruv Grewal, Anne L. Roggeveen, and Jens Nordfält','Journal of Retailing',2017,'https://doi.org/10.1016/j.jretai.2016.12.008','Grewal, D., Roggeveen, A. L., & Nordfält, J. (2017). The future of retailing. Journal of Retailing.','Peer-reviewed retailing research.'),('government','Undang-Undang Nomor 27 Tahun 2022 tentang Pelindungan Data Pribadi','Republik Indonesia','JDIH BPK RI',2022,'https://peraturan.bpk.go.id/Details/229798/uu-no-27-tahun-2022','Republik Indonesia. UU No. 27 Tahun 2022 tentang Pelindungan Data Pribadi.','Verify current implementing regulations.'),('standard','GS1 General Specifications','GS1','GS1',2025,'https://www.gs1.org/standards','GS1. Standards and identification specifications.','Official product identification standards information.')) s(source_type,title,authors,publication,publication_year,url,citation,access_note) where c.document_id='6e474a90-7270-4db5-abc9-dee6ff7bf508'::uuid and not exists(select 1 from public.retail_course_sources x where x.chapter_id=c.id and x.title=s.title);
update public.retail_learning_assessments set title='Evaluasi Kompetensi: Ritel Omnichannel',questions='[{"id":"q1","prompt":"Apa perbedaan utama multichannel dan omnichannel?","options":[{"id":"a","label":"Omnichannel mengintegrasikan data dan proses lintas kanal untuk pengalaman konsisten","correct":true,"explanation":"Banyak kanal saja belum berarti integrasi."},{"id":"b","label":"Multichannel selalu lebih terintegrasi","correct":false,"explanation":"Multichannel dapat berjalan terpisah."},{"id":"c","label":"Omnichannel hanya berarti memiliki aplikasi","correct":false,"explanation":"Integrasi operasional dan data juga diperlukan."}]},{"id":"q2","prompt":"Apa yang perlu dipertimbangkan dalam available-to-promise?","options":[{"id":"a","label":"Stok tersedia, reservasi, buffer, waktu sinkronisasi, dan kapasitas","correct":true,"explanation":"ATP harus mencerminkan kemampuan memenuhi pesanan."},{"id":"b","label":"Total stok tanpa reservasi","correct":false,"explanation":"Stok yang sudah dialokasikan tidak tersedia untuk pesanan lain."},{"id":"c","label":"Hanya stok di gudang pusat","correct":false,"explanation":"Pemenuhan dapat berasal dari beberapa lokasi."}]},{"id":"q3","prompt":"Mengapa OMS memerlukan idempotency?","options":[{"id":"a","label":"Mencegah request berulang memproses pesanan lebih dari sekali","correct":true,"explanation":"Retry atau webhook ganda tidak boleh menggandakan transaksi."},{"id":"b","label":"Menghilangkan kebutuhan autentikasi","correct":false,"explanation":"Autentikasi tetap diperlukan."},{"id":"c","label":"Menjamin tidak ada kegagalan sistem","correct":false,"explanation":"Idempotency mengatasi jenis risiko tertentu."}]},{"id":"q4","prompt":"Apa yang harus diperhitungkan dalam profitabilitas kanal?","options":[{"id":"a","label":"Pendapatan, margin, komisi, fulfillment, retur, promosi, dan layanan","correct":true,"explanation":"Omzet saja tidak menggambarkan kontribusi."},{"id":"b","label":"Jumlah followers","correct":false,"explanation":"Followers bukan ukuran laba kanal."},{"id":"c","label":"Jumlah kanal yang dimiliki","correct":false,"explanation":"Jumlah kanal tidak membuktikan profitabilitas."}]},{"id":"q5","prompt":"Apa prinsip utama penggunaan data pelanggan lintas kanal?","options":[{"id":"a","label":"Tujuan yang sah, minimisasi, transparansi, keamanan, dan akses terbatas","correct":true,"explanation":"Data harus dikelola secara bertanggung jawab."},{"id":"b","label":"Menggabungkan akun berdasarkan nama saja","correct":false,"explanation":"Identity resolution memerlukan aturan dan keyakinan yang memadai."},{"id":"c","label":"Membagikan seluruh data ke setiap mitra","correct":false,"explanation":"Data hanya dibagikan sesuai kebutuhan dan dasar yang sah."}]}]'::jsonb,passing_score=70,updated_at=now() where document_id='6e474a90-7270-4db5-abc9-dee6ff7bf508'::uuid;