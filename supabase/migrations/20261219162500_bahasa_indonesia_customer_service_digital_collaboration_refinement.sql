begin;
update public.retail_course_chapters
set learning_objectives = case chapter_number
 when 11 then jsonb_build_array(
  'Mendiagnosis jenis keluhan pelanggan dengan memisahkan fakta, persepsi, dan dampak layanan.',
  'Menyusun respons pemulihan layanan yang empatik, akurat, sesuai kebijakan retur, dan berada dalam batas kewenangan.',
  'Menentukan eskalasi, PIC, tenggat, bukti penyelesaian, serta tindakan pencegahan agar keluhan tidak berulang.'
 )
 when 12 then jsonb_build_array(
  'Memilih kanal kolaborasi digital berdasarkan urgensi, sensitivitas informasi, kebutuhan audit, dan karakter tugas.',
  'Menyusun email dan pesan kerja dengan subjek, konteks, tindakan, pemilik tugas, tenggat, serta lampiran yang tepat.',
  'Mengelola CC/BCC, versi dokumen, persetujuan, dan jejak keputusan dengan prinsip minimisasi data dan keamanan informasi.'
 )
end,
case_study = case chapter_number
 when 11 then jsonb_build_object(
  'title','Keluhan harga promo dan barang rusak pada satu transaksi',
  'scenario','Pelanggan menunjukkan struk yang memuat harga promo berbeda dari label rak dan menyampaikan bahwa kemasan produk yang dibeli rusak. Kasir tidak berwenang menjanjikan kompensasi khusus. Supervisor harus memverifikasi bukti, memisahkan dua masalah, dan memberi kepastian tindak lanjut.',
  'tasks',jsonb_build_array('Susun pertanyaan klarifikasi tanpa menyalahkan pelanggan.','Tentukan bukti minimum untuk memeriksa harga dan kondisi barang.','Buat respons awal dan keputusan eskalasi sesuai kewenangan.','Tetapkan PIC, tenggat, dan indikator bahwa masalah selesai.'),
  'discussion',jsonb_build_array('Mengapa masalah harga dan kualitas harus dicatat sebagai dua kategori meskipun berasal dari transaksi yang sama?','Informasi pelanggan apa yang benar-benar diperlukan untuk tindak lanjut?','Bagaimana menguji apakah perbaikan label dan pemeriksaan rak mencegah keluhan berulang?')
 )
 when 12 then jsonb_build_object(
  'title','Dokumen harga salah terkirim ke grup lintas cabang',
  'scenario','Staf mengirim file harga promosi versi lama ke grup pesan lintas cabang. Dua cabang mulai menyiapkan materi rak berdasarkan file tersebut. Tim harus menghentikan penyebaran, memastikan versi yang sah, mengoreksi penerima, dan menyimpan jejak persetujuan.',
  'tasks',jsonb_build_array('Rancang pesan koreksi yang menyebut file lama, tindakan penghentian, dan versi pengganti.','Tentukan kanal resmi untuk menyimpan dokumen dan persetujuan.','Buat matriks penerima: siapa perlu tindakan, siapa cukup mengetahui, dan siapa tidak perlu menerima data.','Susun kontrol versi dan bukti bahwa seluruh cabang mengonfirmasi koreksi.'),
  'discussion',jsonb_build_array('Mengapa pesan instan tidak selalu cukup sebagai rekam persetujuan harga?','Bagaimana membatasi penerima tanpa menghambat koordinasi?','Kontrol apa yang mencegah file usang digunakan kembali?')
 )
end,
exercises = coalesce(exercises,'[]'::jsonb) || case chapter_number
 when 11 then jsonb_build_array(
  jsonb_build_object('type','case_analysis','title','Membuat respons service recovery tiga tahap','prompt','Gunakan kasus harga promo dan barang rusak. Tulis respons awal kepada pelanggan, catatan internal untuk supervisor, dan pesan penutupan setelah verifikasi. Setiap versi harus konsisten pada fakta tetapi disesuaikan dengan audiens.','answer','Respons awal mengakui ketidaknyamanan, meminta bukti transaksi yang relevan, dan memberi waktu pembaruan tanpa menjanjikan kompensasi. Catatan internal memisahkan selisih label harga dari kerusakan produk, mencatat SKU, cabang, waktu, bukti, serta PIC. Pesan penutupan menyampaikan hasil verifikasi, solusi yang disetujui, dan langkah pencegahan.','explanation','Pemisahan audiens menjaga privasi dan membuat pelanggan menerima informasi yang diperlukan tanpa membuka catatan internal.'),
  jsonb_build_object('type','field_practice','title','Audit pola keluhan selama satu minggu','prompt','Kelompokkan 20 tiket keluhan simulasi menurut kategori, waktu, cabang, penyebab terverifikasi, waktu respons, dan status. Hitung proporsi kategori terbesar dan usulkan satu tindakan korektif.','answer','Gunakan jumlah tiket kategori dibagi total tiket dikali 100 persen. Tandai data yang belum terverifikasi sebagai belum diketahui, bukan sebagai akar penyebab. Prioritaskan tindakan berdasarkan frekuensi, dampak pelanggan, dan kemampuan kontrol toko.','explanation','Analisis tren memerlukan definisi kategori dan periode yang konsisten; satu keluhan tidak cukup untuk menyimpulkan pola.')
 )
 when 12 then jsonb_build_array(
  jsonb_build_object('type','workflow_design','title','Mendesain alur koreksi dokumen digital','prompt','Gambarkan alur dari penyusunan file harga, pemeriksaan, persetujuan, publikasi, penarikan versi lama, hingga konfirmasi cabang. Tentukan pemilik setiap langkah dan bukti yang disimpan.','answer','Alur minimum: pembuat menyusun draft; pemeriksa memvalidasi SKU, periode, dan harga; pejabat berwenang menyetujui; pengelola menerbitkan satu tautan resmi; cabang mengakui penerimaan; versi lama diberi status kedaluwarsa dan tidak dapat digunakan.','explanation','Kontrol versi dan persetujuan mencegah salinan lokal menjadi sumber kebenaran yang bersaing.'),
  jsonb_build_object('type','decision_exercise','title','Memilih kanal untuk empat jenis pesan','prompt','Pilih kanal untuk (a) gangguan POS yang harus ditangani segera, (b) persetujuan perubahan harga, (c) pengiriman laporan berisi data pelanggan, dan (d) pengingat briefing shift. Jelaskan risiko dan bukti tindak lanjut.','answer','(a) kanal insiden resmi disertai pemberitahuan cepat; (b) sistem persetujuan/dokumen resmi; (c) penyimpanan dan berbagi aman dengan akses terbatas; (d) kanal internal yang disepakati, lalu konfirmasi saat briefing.','explanation','Kanal dipilih berdasarkan urgensi, sensitivitas, kebutuhan otorisasi, dan keterlacakan, bukan sekadar kebiasaan.')
 )
end,
updated_at = now()
where document_id='52124a23-0b8f-488d-a7b8-8af3fecaf216'
and chapter_number in (11,12);
commit;