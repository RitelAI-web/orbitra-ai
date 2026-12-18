-- Improve the Semester 1 Bahasa Indonesia learning outcomes without altering audit status.
-- Outcomes are chapter-specific and assess observable communication competencies.
update public.retail_course_chapters
set learning_objectives = case chapter_number
when 1 then jsonb_build_array(
 'Menguraikan unsur pengirim, penerima, pesan, kanal, konteks, gangguan, dan umpan balik melalui satu situasi komunikasi toko.',
 'Membedakan fakta, interpretasi, dan instruksi dalam laporan singkat tentang kejadian operasional.',
 'Menyusun pesan yang menyebut tujuan, audiens, tindakan, penanggung jawab, dan waktu tindak lanjut.')
when 2 then jsonb_build_array(
 'Membandingkan kebutuhan informasi pelanggan, kasir, pemasok, dan manajer untuk satu perubahan kebijakan yang sama.',
 'Menentukan tujuan, pengetahuan awal, nada, tingkat detail, kanal, dan respons yang diharapkan untuk tiap audiens.',
 'Merevisi satu pesan agar sesuai dengan audiens tanpa mengubah fakta atau syarat kebijakan.')
when 3 then jsonb_build_array(
 'Menyusun klaim, alasan, dan bukti yang dapat diverifikasi untuk menjelaskan masalah layanan atau operasi toko.',
 'Menguji relevansi bukti dan mengidentifikasi asumsi serta sanggahan yang masuk akal.',
 'Menulis rekomendasi dengan alur masalah–analisis–opsi–kesimpulan yang tidak melampaui bukti.')
when 4 then jsonb_build_array(
 'Mengidentifikasi kesalahan ejaan, tanda baca, imbuhan, dan pemakaian kata depan pada dokumen operasional.',
 'Menyunting kalimat ambigu atau bertele-tele menjadi kalimat efektif dengan makna tetap.',
 'Menyusun glosarium istilah SKU, stok, retur, faktur, dan istilah toko agar konsisten dalam satu dokumen.')
when 5 then jsonb_build_array(
 'Membedakan fungsi purchase order, faktur, surat jalan, SOP, dan berita acara berdasarkan informasi yang dikandung.',
 'Memeriksa kesesuaian identitas barang, jumlah, tanggal, pihak, dan otorisasi antar dokumen penerimaan.',
 'Menyusun berita acara selisih penerimaan dengan fakta, bukti lampiran, status pemeriksaan, dan tindak lanjut.')
when 6 then jsonb_build_array(
 'Memilih jenis surat atau email berdasarkan tujuan, hubungan kerja, tingkat formalitas, dan kebutuhan jejak audit.',
 'Menyusun subjek, pembuka, konteks, permintaan spesifik, tenggat, lampiran, dan penutup secara runtut.',
 'Menyunting korespondensi agar sopan, ringkas, tidak ambigu, serta tidak membocorkan penerima atau informasi yang tidak relevan.')
when 7 then jsonb_build_array(
 'Membedakan laporan insiden yang merekam kejadian dari laporan kinerja yang membandingkan hasil dengan target.',
 'Menyusun kronologi dan ringkasan kinerja dengan periode, sumber data, baseline, dan batas interpretasi.',
 'Menulis kesimpulan dan rekomendasi yang dapat ditelusuri ke bukti serta memiliki PIC dan tenggat.')
when 8 then jsonb_build_array(
 'Menyusun agenda briefing shift yang memprioritaskan keselamatan, layanan, stok, dan pembagian tugas.',
 'Mempraktikkan instruksi lisan dengan bahasa singkat, urutan kerja, konfirmasi pemahaman, dan kesempatan bertanya.',
 'Membuat catatan hasil briefing berisi keputusan, PIC, tenggat, dan isu yang perlu dieskalasikan.')
when 9 then jsonb_build_array(
 'Memilih grafik atau tabel yang sesuai untuk membandingkan tren penjualan, tingkat konversi, dan kinerja cabang.',
 'Menyampaikan metrik dengan definisi, satuan, periode, baseline, serta keterbatasan data.',
 'Membuat presentasi rekomendasi yang menghubungkan temuan, opsi, risiko, PIC, dan KPI pemantauan.')
when 10 then jsonb_build_array(
 'Membedakan posisi, kepentingan, batas minimum, dan alternatif terbaik bila kesepakatan tidak tercapai.',
 'Mempraktikkan pertanyaan klarifikasi dan konsesi bersyarat dalam negosiasi pemasok atau pelanggan.',
 'Menulis notulen kesepakatan yang memuat ruang lingkup, harga atau syarat, pemilik komitmen, dan tanggal berlaku.')
when 11 then jsonb_build_array(
 'Mengelompokkan keluhan berdasarkan masalah produk, proses transaksi, perilaku layanan, dan pemenuhan janji.',
 'Menyusun respons empatik yang mengakui masalah, memverifikasi fakta, menawarkan langkah sesuai kewenangan, dan menjaga privasi.',
 'Mencatat penyelesaian, eskalasi, waktu respons, waktu resolusi, serta pencegahan keluhan berulang.')
when 12 then jsonb_build_array(
 'Memilih kanal kolaborasi berdasarkan urgensi, sensitivitas informasi, kebutuhan persetujuan, dan audit trail.',
 'Menyusun email operasional serta notulen rapat dengan keputusan, pemilik tindakan, tenggat, dan lampiran yang relevan.',
 'Menerapkan etika CC/BCC, pengamanan lampiran, dan pemindahan keputusan penting dari chat informal ke sistem resmi.')
when 13 then jsonb_build_array(
 'Menyusun deskripsi produk berbahasa Indonesia yang akurat dengan spesifikasi, manfaat, batas penggunaan, harga, dan syarat.',
 'Memeriksa konsistensi informasi produk antara label rak, katalog, kasir, dan bukti transaksi.',
 'Mempraktikkan dialog layanan bilingual sederhana tanpa menerjemahkan istilah teknis secara menyesatkan atau menjanjikan hal yang belum terverifikasi.')
when 14 then jsonb_build_array(
 'Mengidentifikasi potensi hambatan pemahaman lintas budaya tanpa membuat stereotip terhadap pelanggan.',
 'Menggunakan pertanyaan terbuka, parafrasa, bahasa sederhana, dan konfirmasi untuk mencapai pemahaman bersama.',
 'Mengevaluasi interaksi berdasarkan kejelasan, rasa hormat, aksesibilitas, dan preferensi pelanggan yang dinyatakan.')
when 15 then jsonb_build_array(
 'Membedakan informasi publik, informasi internal terbatas, data pribadi, fakta terverifikasi, dan klaim promosi.',
 'Menyunting materi komunikasi agar klaim, harga, syarat, periode, serta batas informasi dapat dibuktikan.',
 'Membuat versi internal dan publik dari satu pengumuman dengan minimisasi data serta hak akses yang tepat.')
when 16 then jsonb_build_array(
 'Memilih artefak komunikasi yang membuktikan kompetensi: memo, laporan, korespondensi, briefing, dan rekomendasi.',
 'Menyusun portofolio dengan konteks tugas, versi awal, revisi, alasan perubahan, dan bukti hasil.',
 'Mempertahankan keputusan penyuntingan berdasarkan rubrik akurasi, keterbacaan, kesesuaian audiens, etika, dan dampak.')
else learning_objectives end,
updated_at = now()
where document_id = '52124a23-0b8f-488d-a7b8-8af3fecaf216'
  and chapter_number between 1 and 16;
