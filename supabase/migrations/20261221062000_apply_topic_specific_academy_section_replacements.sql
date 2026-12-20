-- Replace the trailing generic paragraph with chapter-specific material.
-- The section is intentionally at the end of each affected chapter.
UPDATE public.retail_course_chapters AS c
SET content =
  left(c.content, strpos(c.content, '## Pendalaman lanjutan: keputusan profesional pada topik ini') - 1)
  || '## ' || v.heading || chr(10) || chr(10) || v.body || chr(10)
FROM (VALUES
(
 'c298bfc7-bf29-4934-9cac-64d3cc9d2874'::uuid,
 'Rancang briefing yang menghasilkan koordinasi',
 'Bangun briefing shift dari empat lapisan informasi: kondisi toko yang terverifikasi, tiga prioritas operasional, penugasan per peran, serta batas eskalasi. Setiap instruksi harus menyebut hasil yang dapat diamati, PIC, tenggat, dan bukti penyelesaian. Untuk tugas kritis gunakan closed-loop communication: penerima mengulang instruksi, pemberi mengonfirmasi atau mengoreksi, lalu supervisor mencatat penyimpangan. Ukur durasi briefing, jumlah instruksi yang dipahami benar, tugas yang terlewat saat serah-terima, dan hambatan yang belum memiliki pemilik. Setelah shift, bandingkan rencana dengan realisasi dan revisi format briefing berdasarkan bukti, bukan berdasarkan siapa yang paling keras berbicara.'
),
(
 '9049fc4c-9f82-4473-bad4-06a9dd48a7b8'::uuid,
 'Audit komunikasi inklusif lintas budaya',
 'Susun protokol klarifikasi yang tidak mengasumsikan perilaku seseorang dari asal, usia, aksen, atau penampilannya. Mulai dengan menawarkan pilihan bahasa dan kanal, bertanya bagaimana pelanggan ingin disapa, menyampaikan satu gagasan per kalimat, lalu meminta konfirmasi pemahaman dengan pertanyaan terbuka. Dalam role-play, pengamat mencatat asumsi yang dibuat petugas, istilah yang berpotensi ambigu, kesempatan pelanggan untuk menolak, serta apakah solusi tetap sesuai kebijakan. Bandingkan dua versi respons dan jelaskan perubahan yang mengurangi rasa malu atau hambatan akses. Ukur keberhasilan melalui pemahaman syarat, kebutuhan klarifikasi ulang, penyelesaian masalah, dan umpan balik sukarela; jangan memakai identitas budaya sebagai proksi kualitas layanan.'
),
(
 'b5bc83eb-f932-43d7-9c80-33222e32430e'::uuid,
 'Uji konsistensi dan pertanggungjawaban portofolio',
 'Bangun indeks portofolio yang menghubungkan setiap artefak dengan kompetensi, audiens, tujuan, sumber bukti, versi, dan keputusan yang didukung. Buat matriks silang untuk memeriksa konsistensi SKU, harga, tanggal, nama pihak, kebijakan, serta angka pada surat, SOP, laporan, notulen, dan presentasi. Tandai setiap data sebagai aktual, simulasi, atau asumsi; lampirkan sumber yang benar-benar digunakan dan jangan mengarang hasil wawancara. Pada sidang portofolio, pilih satu revisi penting, tunjukkan bukti yang memicunya, jelaskan alternatif yang ditolak, serta dampak revisi pada penerima dokumen. Rubrik menilai akurasi, keterlacakan, kecocokan audiens, etika data, kualitas penyuntingan, dan kemampuan mempertahankan keputusan.'
),
(
 '31358404-3aac-4ce1-9f1c-9032a3fe21eb'::uuid,
 'Desain organisasi dan hak keputusan toko',
 'Turunkan sasaran ketersediaan produk menjadi struktur tanggung jawab yang dapat dijalankan. Petakan aktivitas perencanaan replenishment, penerimaan, penyimpanan, pengisian rak, pencatatan selisih, dan eskalasi; tetapkan siapa yang menjalankan, menyetujui, dikonsultasikan, serta diberi informasi dengan matriks RACI. Bedakan keputusan standar yang dapat dibuat kepala shift dari keputusan yang memerlukan persetujuan kepala toko atau kantor pusat. Uji desain pada tiga kondisi: shift normal, satu peran kosong, dan lonjakan penerimaan barang. Periksa rentang kendali, potensi tugas ganda, titik tanpa pemilik, serta risiko pemisahan tugas pada kas dan stok. Ukur bukan hanya kecepatan, tetapi juga tingkat stock-out, ketepatan serah-terima, selisih persediaan, dan penyelesaian eskalasi.'
),
(
 'd475feda-cf28-45e0-ba5e-abfda66d0d58'::uuid,
 'Service blueprint dan kapasitas layanan',
 'Buat service blueprint dari pelanggan memasuki toko hingga menerima bukti pembayaran. Pisahkan tindakan pelanggan, aktivitas frontstage, proses backstage, sistem pendukung, dan bukti fisik/digital. Tandai waktu tunggu, antrean, handoff, kegagalan informasi stok, serta titik ketika janji layanan tidak sesuai kemampuan operasi. Hitung kapasitas sederhana per interval dengan membandingkan kedatangan pelanggan dan laju pelayanan; bila antrean bertambah, uji penyebab seperti variasi transaksi, metode pembayaran, ketersediaan staf, atau gangguan sistem sebelum menambah tenaga kerja. Jalankan pilot pada jam yang sebanding dan ukur median serta persentil waktu tunggu, akurasi transaksi, ketersediaan, keluhan, dan biaya per transaksi. Perbaikan harus menjaga aksesibilitas dan keselamatan.'
),
(
 '50c1b104-3770-4716-8d01-a176bcc86c4c'::uuid,
 'Scorecard pemasok dan kendali pemenuhan',
 'Bangun scorecard pemasok yang memisahkan harga beli dari total biaya kepemilikan. Catat ketepatan waktu dan jumlah (OTIF), tingkat cacat, lead time aktual beserta variasinya, fill rate, minimum order, biaya kirim, syarat retur, serta respons saat terjadi gangguan. Gunakan periode dan definisi yang sama saat membandingkan pemasok; volume kecil tidak boleh langsung disimpulkan buruk tanpa melihat konteks. Hubungkan hasil scorecard dengan kebijakan reorder, safety stock, alternatif pemasok, dan tingkat persetujuan pembelian. Untuk keterlambatan, buat alur pemberitahuan, keputusan substitusi, komunikasi pelanggan, serta dokumentasi klaim. Uji SOP penerimaan melalui pencocokan purchase order, jumlah fisik, kondisi, batch/kedaluwarsa bila relevan, dan bukti selisih sebelum stok dapat digunakan.'
),
(
 '1a4cbbd7-9b76-4459-a69d-57b988a1e427'::uuid,
 'Demonstrasi produk berbasis kebutuhan dan bukti',
 'Rancang demonstrasi dengan urutan: gali kebutuhan dan batas anggaran, pilih fitur yang relevan, tunjukkan cara penggunaan yang aman, jelaskan kondisi normal maupun batas produk, lalu minta pelanggan merangkum manfaat yang dipahami. Setiap klaim tentang performa, garansi, kompatibilitas, atau promo harus cocok dengan dokumen resmi produk; demonstrasi tidak boleh menyembunyikan keterbatasan atau merekayasa kondisi ideal. Buat checklist kesiapan alat, kebersihan, keselamatan, izin pelanggan, dan prosedur bila demo gagal. Bandingkan script yang hanya menyebut fitur dengan script yang mengaitkan fitur pada kebutuhan dan bukti. Evaluasi conversion setelah demo bersama retur, keluhan, pemahaman pelanggan, dan margin agar tim tidak mengejar penjualan melalui tekanan atau janji berlebihan.'
)
) AS v(id,heading,body)
WHERE c.id=v.id
  AND strpos(c.content, '## Pendalaman lanjutan: keputusan profesional pada topik ini') > 0;
