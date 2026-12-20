UPDATE public.retail_course_chapters AS c
SET content =
  left(c.content, strpos(c.content, '## Pendalaman lanjutan: keputusan profesional pada topik ini') - 1)
  || '## ' || v.heading || chr(10) || chr(10) || v.body || chr(10)
FROM (VALUES
(
 'd8a6ec24-362c-4f06-8c2a-e9e166340d3a'::uuid,
 'Pemetaan akun dan jejak transaksi keuangan toko',
 'Buat chart of accounts ringkas yang memisahkan kas, bank, piutang, persediaan, aset tetap, utang pemasok, modal, pendapatan, HPP, dan beban operasional. Uji dengan satu rangkaian transaksi: pemilik menyetor modal, toko membeli stok secara kredit, menjual sebagian stok tunai, membayar sebagian utang, lalu menerima retur pelanggan. Untuk setiap event, tentukan bukti sumber, akun debit dan kredit, tanggal pengakuan, cabang, serta referensi transaksi. Pastikan persamaan aset = liabilitas + ekuitas tetap seimbang setelah setiap pencatatan. Bandingkan laba dengan perubahan kas dan persediaan; jelaskan mengapa saldo bank tidak sama dengan laba. Buat rekonsiliasi sederhana antara POS, mutasi kas, dan rekening bank.'
),
(
 'beaa5dd3-49b1-4665-a360-0a89675197db'::uuid,
 'Kontrol siklus transaksi dari POS sampai rekonsiliasi',
 'Petakan event penjualan mulai dari pemindaian SKU, penerapan harga/promo, otorisasi diskon, penerimaan pembayaran, penerbitan struk, pengurangan stok, settlement penyedia pembayaran, hingga pencocokan mutasi bank. Pisahkan transaksi sukses, pending, gagal, dibatalkan, diretur, dan refund; masing-masing harus memiliki status serta referensi yang dapat ditelusuri. Buat rekonsiliasi harian tiga arah antara total POS, settlement per metode pembayaran, dan kas/bank yang benar-benar diterima. Selisih dicatat sebagai exception dengan nilai, waktu, pemilik, bukti, dan tenggat penyelesaian. Uji skenario jaringan terputus, pembayaran ganda, refund parsial, dan pergantian shift. Tutup hari hanya setelah seluruh selisih material ditinjau dan disetujui.'
),
(
 'e9c769f8-78ba-4a9f-9838-48c0b0ffd3e9'::uuid,
 'Register kepatuhan dan uji klaim usaha ritel',
 'Bangun compliance register yang memetakan aktivitas toko ke kewajiban yang perlu diverifikasi: informasi harga dan promo, label dan keamanan produk, garansi, retur, perlindungan data pelanggan, ketenagakerjaan, perizinan, pajak, dan pengelolaan limbah. Untuk setiap kewajiban catat sumber resmi, nomor/versi aturan, tanggal pemeriksaan, pemilik kontrol, bukti kepatuhan, frekuensi review, serta tindakan jika tidak terpenuhi. Uji klaim produk atau promosi dengan pertanyaan: apakah fakta dapat dibuktikan, syarat terlihat sebelum pembelian, batasan disampaikan, dan bukti persetujuan tersimpan? Pisahkan dugaan pelanggaran dari fakta terverifikasi dan eskalasikan kasus yang memerlukan nasihat profesional. Jangan mengandalkan ringkasan lama; periksa status aturan dari sumber resmi sebelum diterapkan.'
),
(
 '0f603fc7-3483-4948-a755-8979ebad426f'::uuid,
 'Dari pertanyaan bisnis ke dataset analitik yang dapat diuji',
 'Ubah pertanyaan “mengapa conversion turun?” menjadi analytic brief yang menetapkan definisi conversion, pembilang, penyebut, unit analisis, periode, kanal, cabang, dan segmen pelanggan. Susun grain dataset secara eksplisit, misalnya satu baris per sesi-kunjungan atau transaksi-SKU, lalu pastikan join tidak menggandakan nilai. Buat data dictionary, aturan deduplikasi, zona waktu, penanganan retur, dan kebijakan data hilang. Bandingkan conversion antarperiode hanya setelah memeriksa perubahan trafik, jam buka, ketersediaan stok, komposisi kanal, serta kampanye. Jika ingin menguji dampak promosi, tentukan kelompok pembanding dan potensi bias sebelum menyebut hubungan sebab-akibat. Sajikan grafik dengan denominator, rentang tanggal, sumber, dan catatan keterbatasan.'
),
(
 '5668c2c2-337d-46e6-9758-cab0e6d7d8d5'::uuid,
 'Peta jaringan, lead time, dan titik kendali rantai pasok',
 'Gambarkan jaringan pemasok–distributor–gudang–cabang–pelanggan dengan arah barang, informasi, dana, dan retur. Untuk setiap node catat kapasitas, waktu proses, lead time, minimum order, titik pemilik risiko, dan ketergantungan pada satu pemasok atau jalur transportasi. Telusuri kasus stok tersedia di gudang pusat tetapi kosong di rak: periksa akurasi stok, jadwal picking, cut-off pengiriman, kapasitas kendaraan, penerimaan cabang, dan waktu pengisian rak. Bedakan lead time rata-rata dari variasinya; keterlambatan yang jarang tetapi ekstrem dapat memerlukan kebijakan buffer berbeda. Ukur OTIF, fill rate, stockout, inventory days, shrinkage, dan biaya logistik per unit. Uji skenario gangguan pemasok dan tentukan aturan alokasi yang transparan.'
)
) AS v(id,heading,body)
WHERE c.id=v.id
  AND strpos(c.content, '## Pendalaman lanjutan: keputusan profesional pada topik ini') > 0;
