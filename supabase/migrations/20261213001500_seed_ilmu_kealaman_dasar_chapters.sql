-- ORBITRA teaching draft: Semester 1 Ilmu Kealaman Dasar (16 chapters).
-- Content remains in review pending academic and food-safety review.
update public.retail_course_chapters c set content=v.content,key_terms=v.key_terms,case_study=v.case_study,exercises=v.exercises,simulation=v.simulation,publication_status='review',updated_at=now() from (values
(1, $lesson$# Dasar sains dan metode pengamatan

## Capaian pembelajaran
Mahasiswa mampu menjelaskan prinsip sains yang relevan dengan mutu dan keselamatan produk, melakukan pengamatan terukur, serta merancang pengendalian yang sesuai standar dan prosedur.

## Materi pembelajaran
Sains menggunakan pengamatan sistematis, pertanyaan, hipotesis, pengukuran, analisis, dan komunikasi hasil. Dalam ritel, pengamatan dapat digunakan untuk memeriksa suhu chiller, kondisi kemasan, kebersihan rak, konsumsi energi, atau pola kerusakan produk. Catat waktu, alat, satuan, lokasi, dan kondisi pengukuran agar hasil dapat dibandingkan.

Bedakan observasi dari interpretasi. “Suhu tercatat 8°C” adalah hasil ukur; “chiller rusak” adalah dugaan penyebab yang memerlukan pemeriksaan. Alat harus sesuai tujuan dan dikalibrasi menurut petunjuk. Data yang tidak lengkap tidak boleh diperlakukan sebagai kepastian.

## Studi kasus
Staf mencatat produk rusak tetapi tidak menulis waktu dan kondisi penyimpanan. Tentukan data tambahan yang diperlukan.

## Latihan
Buat lembar pengamatan suhu, kondisi kemasan, dan kebersihan area.

## Praktikum
undefined

## Evaluasi mandiri
1. Identifikasi bahaya atau variabel yang perlu diukur.
2. Tentukan standar atau spesifikasi resmi yang harus diverifikasi.
3. Jelaskan bukti, tindakan korektif, dan batas kewenangan.

## Catatan keselamatan
Jangan menetapkan suhu, konsentrasi bahan kimia, atau prosedur penanganan universal tanpa memeriksa label, SDS, standar produk, dan regulasi resmi terkini.$lesson$, '["pengamatan","mutu","risiko","pengendalian","keselamatan"]'::jsonb, '{"brief":"Staf mencatat produk rusak tetapi tidak menulis waktu dan kondisi penyimpanan. Tentukan data tambahan yang diperlukan.","title":"Dasar sains dan metode pengamatan","discussion_questions":["Apa bahaya atau variabel utama?","Bukti apa yang diperlukan sebelum mengambil keputusan?","Apa tindakan pengamanan dan tindak lanjut yang tepat?"]}'::jsonb, '[{"type":"analisis","prompt":"Buat lembar pengamatan suhu, kondisi kemasan, dan kebersihan area."},{"type":"praktikum"}]'::jsonb, '{"title":"Lab mutu dan lingkungan ritel","inputs":["kategori produk","hasil pengamatan","batas standar yang berlaku"],"outputs":["penilaian risiko","tindakan korektif","catatan verifikasi"]}'::jsonb),
(2, $lesson$# Materi, sifat produk, dan mutu

## Capaian pembelajaran
Mahasiswa mampu menjelaskan prinsip sains yang relevan dengan mutu dan keselamatan produk, melakukan pengamatan terukur, serta merancang pengendalian yang sesuai standar dan prosedur.

## Materi pembelajaran
Produk memiliki sifat fisik, kimia, dan biologis yang memengaruhi penyimpanan dan mutu. Sifat fisik meliputi ukuran, massa, bentuk, tekstur, dan kerapuhan; sifat kimia dapat mencakup pH, kadar air, atau reaktivitas; sifat biologis mencakup aktivitas mikroorganisme dan perubahan alami. Kebutuhan penanganan berbeda antara pangan segar, produk beku, bahan kimia rumah tangga, dan barang elektronik.

Mutu dinilai berdasarkan spesifikasi, fungsi, keamanan, kondisi kemasan, tanggal kedaluwarsa, dan persyaratan regulasi. Jangan mengandalkan penampilan saja untuk menyimpulkan keamanan produk. Gunakan spesifikasi pemasok dan standar yang berlaku.

## Studi kasus
Produk makanan tampak normal tetapi kemasannya bocor. Jelaskan mengapa tampilan saja tidak cukup untuk melepas produk ke rak.

## Latihan
Buat matriks kategori produk, sifat kritis, risiko mutu, dan kondisi simpan.

## Praktikum
undefined

## Evaluasi mandiri
1. Identifikasi bahaya atau variabel yang perlu diukur.
2. Tentukan standar atau spesifikasi resmi yang harus diverifikasi.
3. Jelaskan bukti, tindakan korektif, dan batas kewenangan.

## Catatan keselamatan
Jangan menetapkan suhu, konsentrasi bahan kimia, atau prosedur penanganan universal tanpa memeriksa label, SDS, standar produk, dan regulasi resmi terkini.$lesson$, '["pengamatan","mutu","risiko","pengendalian","keselamatan"]'::jsonb, '{"brief":"Produk makanan tampak normal tetapi kemasannya bocor. Jelaskan mengapa tampilan saja tidak cukup untuk melepas produk ke rak.","title":"Materi, sifat produk, dan mutu","discussion_questions":["Apa bahaya atau variabel utama?","Bukti apa yang diperlukan sebelum mengambil keputusan?","Apa tindakan pengamanan dan tindak lanjut yang tepat?"]}'::jsonb, '[{"type":"analisis","prompt":"Buat matriks kategori produk, sifat kritis, risiko mutu, dan kondisi simpan."},{"type":"praktikum"}]'::jsonb, '{"title":"Lab mutu dan lingkungan ritel","inputs":["kategori produk","hasil pengamatan","batas standar yang berlaku"],"outputs":["penilaian risiko","tindakan korektif","catatan verifikasi"]}'::jsonb),
(3, $lesson$# Energi, suhu, dan penyimpanan

## Capaian pembelajaran
Mahasiswa mampu menjelaskan prinsip sains yang relevan dengan mutu dan keselamatan produk, melakukan pengamatan terukur, serta merancang pengendalian yang sesuai standar dan prosedur.

## Materi pembelajaran
Suhu memengaruhi laju reaksi, mutu, dan pertumbuhan mikroorganisme. Penyimpanan harus mengikuti label, spesifikasi produsen, dan aturan yang berlaku. Chiller, freezer, dan gudang kering memiliki tujuan berbeda. Pantau suhu dengan alat sesuai, lokasi sensor yang tepat, jadwal pencatatan, dan tindakan koreksi ketika batas terlampaui.

Pintu pendingin yang sering terbuka, muatan berlebih, sirkulasi udara terhalang, dan penempatan produk panas dapat mengganggu kestabilan suhu. Catat suhu aktual, waktu, alat, petugas, dan tindakan. Jangan menetapkan satu angka suhu universal untuk semua kategori; ikuti standar produk terkait.

## Studi kasus
Chiller menunjukkan suhu di luar batas yang ditetapkan label produk. Susun respons aman sebelum produk dijual.

## Latihan
Buat checklist pemeriksaan chiller dan freezer untuk awal dan akhir shift.

## Praktikum
undefined

## Evaluasi mandiri
1. Identifikasi bahaya atau variabel yang perlu diukur.
2. Tentukan standar atau spesifikasi resmi yang harus diverifikasi.
3. Jelaskan bukti, tindakan korektif, dan batas kewenangan.

## Catatan keselamatan
Jangan menetapkan suhu, konsentrasi bahan kimia, atau prosedur penanganan universal tanpa memeriksa label, SDS, standar produk, dan regulasi resmi terkini.$lesson$, '["pengamatan","mutu","risiko","pengendalian","keselamatan"]'::jsonb, '{"brief":"Chiller menunjukkan suhu di luar batas yang ditetapkan label produk. Susun respons aman sebelum produk dijual.","title":"Energi, suhu, dan penyimpanan","discussion_questions":["Apa bahaya atau variabel utama?","Bukti apa yang diperlukan sebelum mengambil keputusan?","Apa tindakan pengamanan dan tindak lanjut yang tepat?"]}'::jsonb, '[{"type":"analisis","prompt":"Buat checklist pemeriksaan chiller dan freezer untuk awal dan akhir shift."},{"type":"praktikum"}]'::jsonb, '{"title":"Lab mutu dan lingkungan ritel","inputs":["kategori produk","hasil pengamatan","batas standar yang berlaku"],"outputs":["penilaian risiko","tindakan korektif","catatan verifikasi"]}'::jsonb),
(4, $lesson$# Keamanan pangan dan rantai dingin

## Capaian pembelajaran
Mahasiswa mampu menjelaskan prinsip sains yang relevan dengan mutu dan keselamatan produk, melakukan pengamatan terukur, serta merancang pengendalian yang sesuai standar dan prosedur.

## Materi pembelajaran
Keamanan pangan melindungi konsumen dari bahaya biologis, kimia, dan fisik. Rantai dingin menjaga produk pada kondisi suhu yang disyaratkan sejak pemasok, transportasi, penerimaan, penyimpanan, hingga penjualan. Setiap perpindahan merupakan titik risiko dan perlu bukti pemeriksaan.

Gunakan prinsip pencegahan: pemasok disetujui, kendaraan sesuai, kemasan utuh, suhu diperiksa, produk dipisahkan, dan waktu di luar penyimpanan terkendali. Sistem HACCP mengidentifikasi bahaya, titik kendali kritis, batas kritis, pemantauan, tindakan koreksi, verifikasi, dan dokumentasi. Penerapannya harus sesuai kategori produk dan aturan resmi.

## Studi kasus
Produk dingin tiba dengan segel rusak dan catatan suhu tidak lengkap. Tentukan keputusan penerimaan dan eskalasi.

## Latihan
Petakan rantai dingin dari penerimaan sampai display dan tandai titik pemeriksaan.

## Praktikum
undefined

## Evaluasi mandiri
1. Identifikasi bahaya atau variabel yang perlu diukur.
2. Tentukan standar atau spesifikasi resmi yang harus diverifikasi.
3. Jelaskan bukti, tindakan korektif, dan batas kewenangan.

## Catatan keselamatan
Jangan menetapkan suhu, konsentrasi bahan kimia, atau prosedur penanganan universal tanpa memeriksa label, SDS, standar produk, dan regulasi resmi terkini.$lesson$, '["pengamatan","mutu","risiko","pengendalian","keselamatan"]'::jsonb, '{"brief":"Produk dingin tiba dengan segel rusak dan catatan suhu tidak lengkap. Tentukan keputusan penerimaan dan eskalasi.","title":"Keamanan pangan dan rantai dingin","discussion_questions":["Apa bahaya atau variabel utama?","Bukti apa yang diperlukan sebelum mengambil keputusan?","Apa tindakan pengamanan dan tindak lanjut yang tepat?"]}'::jsonb, '[{"type":"analisis","prompt":"Petakan rantai dingin dari penerimaan sampai display dan tandai titik pemeriksaan."},{"type":"praktikum"}]'::jsonb, '{"title":"Lab mutu dan lingkungan ritel","inputs":["kategori produk","hasil pengamatan","batas standar yang berlaku"],"outputs":["penilaian risiko","tindakan korektif","catatan verifikasi"]}'::jsonb),
(5, $lesson$# Mikrobiologi dasar dan kontaminasi

## Capaian pembelajaran
Mahasiswa mampu menjelaskan prinsip sains yang relevan dengan mutu dan keselamatan produk, melakukan pengamatan terukur, serta merancang pengendalian yang sesuai standar dan prosedur.

## Materi pembelajaran
Mikroorganisme meliputi bakteri, virus, kapang, dan khamir. Sebagian digunakan dalam produksi pangan, sebagian dapat menyebabkan pembusukan atau penyakit. Risiko dipengaruhi jenis produk, suhu, waktu, kelembapan, kebersihan, dan peluang kontaminasi silang. Keberadaan mikroorganisme tidak selalu dapat diketahui melalui bau atau tampilan.

Kontaminasi dapat berpindah melalui tangan, alat, permukaan, air, hama, atau kontak antarproduk. Pisahkan bahan mentah dan siap konsumsi, gunakan alat sesuai peruntukan, dan ikuti prosedur pencucian serta sanitasi. Penanganan produk yang dicurigai terkontaminasi harus mengikuti SOP dan otoritas yang berwenang.

## Studi kasus
Alat potong yang sama digunakan untuk produk mentah dan siap konsumsi. Identifikasi jalur kontaminasi dan tindakan pencegahan.

## Latihan
Buat peta risiko kontaminasi silang pada area persiapan dan display.

## Praktikum
undefined

## Evaluasi mandiri
1. Identifikasi bahaya atau variabel yang perlu diukur.
2. Tentukan standar atau spesifikasi resmi yang harus diverifikasi.
3. Jelaskan bukti, tindakan korektif, dan batas kewenangan.

## Catatan keselamatan
Jangan menetapkan suhu, konsentrasi bahan kimia, atau prosedur penanganan universal tanpa memeriksa label, SDS, standar produk, dan regulasi resmi terkini.$lesson$, '["pengamatan","mutu","risiko","pengendalian","keselamatan"]'::jsonb, '{"brief":"Alat potong yang sama digunakan untuk produk mentah dan siap konsumsi. Identifikasi jalur kontaminasi dan tindakan pencegahan.","title":"Mikrobiologi dasar dan kontaminasi","discussion_questions":["Apa bahaya atau variabel utama?","Bukti apa yang diperlukan sebelum mengambil keputusan?","Apa tindakan pengamanan dan tindak lanjut yang tepat?"]}'::jsonb, '[{"type":"analisis","prompt":"Buat peta risiko kontaminasi silang pada area persiapan dan display."},{"type":"praktikum"}]'::jsonb, '{"title":"Lab mutu dan lingkungan ritel","inputs":["kategori produk","hasil pengamatan","batas standar yang berlaku"],"outputs":["penilaian risiko","tindakan korektif","catatan verifikasi"]}'::jsonb),
(6, $lesson$# Sanitasi area dan peralatan

## Capaian pembelajaran
Mahasiswa mampu menjelaskan prinsip sains yang relevan dengan mutu dan keselamatan produk, melakukan pengamatan terukur, serta merancang pengendalian yang sesuai standar dan prosedur.

## Materi pembelajaran
Pembersihan menghilangkan kotoran; sanitasi menurunkan mikroorganisme ke tingkat yang ditetapkan prosedur. Keduanya berbeda dan urutannya penting. Prosedur mencakup area, frekuensi, bahan yang disetujui, konsentrasi sesuai label, waktu kontak, alat pelindung, pembilasan bila diwajibkan, dan verifikasi.

Buat jadwal sanitasi berdasarkan risiko dan intensitas penggunaan. Pisahkan alat pembersih toilet, area pangan, dan permukaan umum. Simpan bahan kimia berlabel, tertutup, dan terpisah dari produk. Jangan mencampur bahan kimia; ikuti label keselamatan dan SDS. Catat pelaksana, waktu, bahan, dan hasil pemeriksaan.

## Studi kasus
Permukaan kontak pangan dibersihkan tetapi tidak menjalani tahap sanitasi. Jelaskan celah prosedurnya.

## Latihan
Susun jadwal sanitasi harian dan checklist verifikasi untuk area toko.

## Praktikum
undefined

## Evaluasi mandiri
1. Identifikasi bahaya atau variabel yang perlu diukur.
2. Tentukan standar atau spesifikasi resmi yang harus diverifikasi.
3. Jelaskan bukti, tindakan korektif, dan batas kewenangan.

## Catatan keselamatan
Jangan menetapkan suhu, konsentrasi bahan kimia, atau prosedur penanganan universal tanpa memeriksa label, SDS, standar produk, dan regulasi resmi terkini.$lesson$, '["pengamatan","mutu","risiko","pengendalian","keselamatan"]'::jsonb, '{"brief":"Permukaan kontak pangan dibersihkan tetapi tidak menjalani tahap sanitasi. Jelaskan celah prosedurnya.","title":"Sanitasi area dan peralatan","discussion_questions":["Apa bahaya atau variabel utama?","Bukti apa yang diperlukan sebelum mengambil keputusan?","Apa tindakan pengamanan dan tindak lanjut yang tepat?"]}'::jsonb, '[{"type":"analisis","prompt":"Susun jadwal sanitasi harian dan checklist verifikasi untuk area toko."},{"type":"praktikum"}]'::jsonb, '{"title":"Lab mutu dan lingkungan ritel","inputs":["kategori produk","hasil pengamatan","batas standar yang berlaku"],"outputs":["penilaian risiko","tindakan korektif","catatan verifikasi"]}'::jsonb),
(7, $lesson$# Kebersihan personal dan higiene

## Capaian pembelajaran
Mahasiswa mampu menjelaskan prinsip sains yang relevan dengan mutu dan keselamatan produk, melakukan pengamatan terukur, serta merancang pengendalian yang sesuai standar dan prosedur.

## Materi pembelajaran
Higiene personal mengurangi perpindahan kontaminan dari pekerja ke produk dan pelanggan. Praktik meliputi cuci tangan pada momen yang ditentukan, pakaian kerja bersih, penutup rambut bila diwajibkan, luka tertutup sesuai prosedur, dan tidak menangani produk ketika kondisi kesehatan menimbulkan risiko sesuai aturan.

Cuci tangan harus mengikuti teknik dan durasi dalam pedoman resmi. Sarung tangan bukan pengganti cuci tangan dan harus diganti ketika berpindah tugas atau terkontaminasi. Pelatihan perlu disertai fasilitas yang memadai, pengawasan, dan budaya pelaporan tanpa stigma.

## Studi kasus
Staf menggunakan sarung tangan yang sama untuk kasir dan menata pangan siap konsumsi. Evaluasi risikonya.

## Latihan
Buat poster langkah higiene personal dan daftar momen wajib cuci tangan.

## Praktikum
undefined

## Evaluasi mandiri
1. Identifikasi bahaya atau variabel yang perlu diukur.
2. Tentukan standar atau spesifikasi resmi yang harus diverifikasi.
3. Jelaskan bukti, tindakan korektif, dan batas kewenangan.

## Catatan keselamatan
Jangan menetapkan suhu, konsentrasi bahan kimia, atau prosedur penanganan universal tanpa memeriksa label, SDS, standar produk, dan regulasi resmi terkini.$lesson$, '["pengamatan","mutu","risiko","pengendalian","keselamatan"]'::jsonb, '{"brief":"Staf menggunakan sarung tangan yang sama untuk kasir dan menata pangan siap konsumsi. Evaluasi risikonya.","title":"Kebersihan personal dan higiene","discussion_questions":["Apa bahaya atau variabel utama?","Bukti apa yang diperlukan sebelum mengambil keputusan?","Apa tindakan pengamanan dan tindak lanjut yang tepat?"]}'::jsonb, '[{"type":"analisis","prompt":"Buat poster langkah higiene personal dan daftar momen wajib cuci tangan."},{"type":"praktikum"}]'::jsonb, '{"title":"Lab mutu dan lingkungan ritel","inputs":["kategori produk","hasil pengamatan","batas standar yang berlaku"],"outputs":["penilaian risiko","tindakan korektif","catatan verifikasi"]}'::jsonb),
(8, $lesson$# Pengendalian hama dan bahaya

## Capaian pembelajaran
Mahasiswa mampu menjelaskan prinsip sains yang relevan dengan mutu dan keselamatan produk, melakukan pengamatan terukur, serta merancang pengendalian yang sesuai standar dan prosedur.

## Materi pembelajaran
Hama dapat merusak produk, kemasan, fasilitas, dan menimbulkan risiko kesehatan. Pengendalian hama terpadu menggabungkan pencegahan akses, sanitasi, pengelolaan sampah, inspeksi, pemantauan, dan tindakan oleh penyedia kompeten. Tutup celah bangunan, simpan produk dengan benar, dan hindari sumber makanan atau air yang tidak terkendali.

Bahaya juga mencakup pecahan kaca, benda tajam, kebocoran, tumpahan, kabel rusak, dan bahan kimia. Catat temuan, isolasi area atau produk jika perlu, dan eskalasi sesuai tingkat risiko. Penggunaan pestisida harus mematuhi label, aturan, dan prosedur profesional; jangan menyemprot dekat produk terbuka.

## Studi kasus
Ditemukan jejak hama di gudang bahan pangan. Susun langkah pengamanan produk dan pelaporan.

## Latihan
Buat peta inspeksi hama dan daftar bahaya fisik untuk gudang.

## Praktikum
undefined

## Evaluasi mandiri
1. Identifikasi bahaya atau variabel yang perlu diukur.
2. Tentukan standar atau spesifikasi resmi yang harus diverifikasi.
3. Jelaskan bukti, tindakan korektif, dan batas kewenangan.

## Catatan keselamatan
Jangan menetapkan suhu, konsentrasi bahan kimia, atau prosedur penanganan universal tanpa memeriksa label, SDS, standar produk, dan regulasi resmi terkini.$lesson$, '["pengamatan","mutu","risiko","pengendalian","keselamatan"]'::jsonb, '{"brief":"Ditemukan jejak hama di gudang bahan pangan. Susun langkah pengamanan produk dan pelaporan.","title":"Pengendalian hama dan bahaya","discussion_questions":["Apa bahaya atau variabel utama?","Bukti apa yang diperlukan sebelum mengambil keputusan?","Apa tindakan pengamanan dan tindak lanjut yang tepat?"]}'::jsonb, '[{"type":"analisis","prompt":"Buat peta inspeksi hama dan daftar bahaya fisik untuk gudang."},{"type":"praktikum"}]'::jsonb, '{"title":"Lab mutu dan lingkungan ritel","inputs":["kategori produk","hasil pengamatan","batas standar yang berlaku"],"outputs":["penilaian risiko","tindakan korektif","catatan verifikasi"]}'::jsonb),
(9, $lesson$# Pengelolaan limbah dan daur ulang

## Capaian pembelajaran
Mahasiswa mampu menjelaskan prinsip sains yang relevan dengan mutu dan keselamatan produk, melakukan pengamatan terukur, serta merancang pengendalian yang sesuai standar dan prosedur.

## Materi pembelajaran
Limbah ritel dapat berupa kemasan, kardus, plastik, sisa pangan, minyak, baterai, lampu, dan bahan berbahaya tertentu. Pengelolaan dimulai dari pencegahan dan pengurangan, kemudian pemilahan, penggunaan kembali, daur ulang, pengolahan, dan pembuangan sesuai ketentuan. Tidak semua bahan dapat dicampur atau didaur ulang melalui fasilitas yang sama.

Sediakan wadah berlabel, area sementara yang aman, jadwal pengangkutan, dan bukti serah terima untuk aliran limbah yang diatur. Limbah berbahaya memerlukan penanganan khusus oleh pihak yang berwenang. Ukur volume limbah dan tingkat pemilahan sebagai dasar perbaikan.

## Studi kasus
Toko mencampur kardus, sisa pangan, baterai, dan lampu bekas. Buat skema pemilahan yang aman.

## Latihan
Lakukan audit limbah satu minggu dan susun target pengurangan.

## Praktikum
undefined

## Evaluasi mandiri
1. Identifikasi bahaya atau variabel yang perlu diukur.
2. Tentukan standar atau spesifikasi resmi yang harus diverifikasi.
3. Jelaskan bukti, tindakan korektif, dan batas kewenangan.

## Catatan keselamatan
Jangan menetapkan suhu, konsentrasi bahan kimia, atau prosedur penanganan universal tanpa memeriksa label, SDS, standar produk, dan regulasi resmi terkini.$lesson$, '["pengamatan","mutu","risiko","pengendalian","keselamatan"]'::jsonb, '{"brief":"Toko mencampur kardus, sisa pangan, baterai, dan lampu bekas. Buat skema pemilahan yang aman.","title":"Pengelolaan limbah dan daur ulang","discussion_questions":["Apa bahaya atau variabel utama?","Bukti apa yang diperlukan sebelum mengambil keputusan?","Apa tindakan pengamanan dan tindak lanjut yang tepat?"]}'::jsonb, '[{"type":"analisis","prompt":"Lakukan audit limbah satu minggu dan susun target pengurangan."},{"type":"praktikum"}]'::jsonb, '{"title":"Lab mutu dan lingkungan ritel","inputs":["kategori produk","hasil pengamatan","batas standar yang berlaku"],"outputs":["penilaian risiko","tindakan korektif","catatan verifikasi"]}'::jsonb),
(10, $lesson$# Efisiensi energi dan air

## Capaian pembelajaran
Mahasiswa mampu menjelaskan prinsip sains yang relevan dengan mutu dan keselamatan produk, melakukan pengamatan terukur, serta merancang pengendalian yang sesuai standar dan prosedur.

## Materi pembelajaran
Energi digunakan untuk pendinginan, pencahayaan, POS, ventilasi, dan peralatan. Air digunakan untuk sanitasi, toilet, dan proses tertentu. Efisiensi mengurangi biaya dan dampak lingkungan tanpa mengorbankan keamanan, kenyamanan, atau mutu. Ukur konsumsi berdasarkan meter, luas, jam operasi, atau unit aktivitas agar perbandingan adil.

Peluang perbaikan mencakup perawatan chiller, penutupan pintu, pencahayaan efisien, pengaturan jadwal, deteksi kebocoran, dan prosedur hemat air. Perubahan harus diuji: pengaturan suhu yang tidak sesuai dapat merusak produk. Catat baseline, tindakan, biaya, penghematan, dan dampak samping.

## Studi kasus
Tagihan listrik naik setelah penambahan freezer. Buat daftar pemeriksaan sebelum menyimpulkan penyebab.

## Latihan
Buat rencana pengukuran energi dan air untuk satu cabang selama 30 hari.

## Praktikum
undefined

## Evaluasi mandiri
1. Identifikasi bahaya atau variabel yang perlu diukur.
2. Tentukan standar atau spesifikasi resmi yang harus diverifikasi.
3. Jelaskan bukti, tindakan korektif, dan batas kewenangan.

## Catatan keselamatan
Jangan menetapkan suhu, konsentrasi bahan kimia, atau prosedur penanganan universal tanpa memeriksa label, SDS, standar produk, dan regulasi resmi terkini.$lesson$, '["pengamatan","mutu","risiko","pengendalian","keselamatan"]'::jsonb, '{"brief":"Tagihan listrik naik setelah penambahan freezer. Buat daftar pemeriksaan sebelum menyimpulkan penyebab.","title":"Efisiensi energi dan air","discussion_questions":["Apa bahaya atau variabel utama?","Bukti apa yang diperlukan sebelum mengambil keputusan?","Apa tindakan pengamanan dan tindak lanjut yang tepat?"]}'::jsonb, '[{"type":"analisis","prompt":"Buat rencana pengukuran energi dan air untuk satu cabang selama 30 hari."},{"type":"praktikum"}]'::jsonb, '{"title":"Lab mutu dan lingkungan ritel","inputs":["kategori produk","hasil pengamatan","batas standar yang berlaku"],"outputs":["penilaian risiko","tindakan korektif","catatan verifikasi"]}'::jsonb),
(11, $lesson$# Keselamatan kerja dan bahan berisiko

## Capaian pembelajaran
Mahasiswa mampu menjelaskan prinsip sains yang relevan dengan mutu dan keselamatan produk, melakukan pengamatan terukur, serta merancang pengendalian yang sesuai standar dan prosedur.

## Materi pembelajaran
Keselamatan kerja mengidentifikasi bahaya, menilai risiko, menetapkan pengendalian, melatih pekerja, dan mengevaluasi insiden. Bahaya toko mencakup terpeleset, tertimpa barang, ergonomi, listrik, kebakaran, alat potong, dan bahan kimia. Gunakan hierarki pengendalian: eliminasi, substitusi, rekayasa, administratif, dan APD.

Bahan kimia harus memiliki label dan Safety Data Sheet (SDS), disimpan sesuai kompatibilitas, dan digunakan oleh personel terlatih. Jangan mencampur bahan. Siapkan prosedur tumpahan dan jalur evakuasi. Untuk keadaan darurat, ikuti prosedur resmi dan hubungi petugas kompeten.

## Studi kasus
Botol pembersih tanpa label ditemukan dekat produk. Tentukan tindakan pengamanan dan pelaporan.

## Latihan
Buat risk assessment sederhana untuk gudang, area kasir, dan area pembersihan.

## Praktikum
undefined

## Evaluasi mandiri
1. Identifikasi bahaya atau variabel yang perlu diukur.
2. Tentukan standar atau spesifikasi resmi yang harus diverifikasi.
3. Jelaskan bukti, tindakan korektif, dan batas kewenangan.

## Catatan keselamatan
Jangan menetapkan suhu, konsentrasi bahan kimia, atau prosedur penanganan universal tanpa memeriksa label, SDS, standar produk, dan regulasi resmi terkini.$lesson$, '["pengamatan","mutu","risiko","pengendalian","keselamatan"]'::jsonb, '{"brief":"Botol pembersih tanpa label ditemukan dekat produk. Tentukan tindakan pengamanan dan pelaporan.","title":"Keselamatan kerja dan bahan berisiko","discussion_questions":["Apa bahaya atau variabel utama?","Bukti apa yang diperlukan sebelum mengambil keputusan?","Apa tindakan pengamanan dan tindak lanjut yang tepat?"]}'::jsonb, '[{"type":"analisis","prompt":"Buat risk assessment sederhana untuk gudang, area kasir, dan area pembersihan."},{"type":"praktikum"}]'::jsonb, '{"title":"Lab mutu dan lingkungan ritel","inputs":["kategori produk","hasil pengamatan","batas standar yang berlaku"],"outputs":["penilaian risiko","tindakan korektif","catatan verifikasi"]}'::jsonb),
(12, $lesson$# Label, informasi, dan ketertelusuran

## Capaian pembelajaran
Mahasiswa mampu menjelaskan prinsip sains yang relevan dengan mutu dan keselamatan produk, melakukan pengamatan terukur, serta merancang pengendalian yang sesuai standar dan prosedur.

## Materi pembelajaran
Label membantu identifikasi, penggunaan aman, penanganan, dan penelusuran produk. Informasi dapat mencakup nama, komposisi, produsen, batch/lot, tanggal, kondisi simpan, peringatan, dan barcode. Persyaratan berbeda menurut kategori; verifikasi ketentuan regulator dan standar yang berlaku.

Ketertelusuran menghubungkan pemasok, penerimaan, batch, lokasi simpan, penjualan, dan retur. Sistem harus memungkinkan identifikasi produk terdampak ketika ada penarikan atau keluhan mutu. Catat kode batch dan bukti transaksi sesuai kebijakan. Jangan mengubah label atau menutupi informasi wajib.

## Studi kasus
Pemasok memberi tahu satu batch produk perlu ditarik. Informasi apa yang harus ditelusuri toko?

## Latihan
Buat contoh log penerimaan dengan nomor batch, tanggal, pemasok, dan lokasi.

## Praktikum
undefined

## Evaluasi mandiri
1. Identifikasi bahaya atau variabel yang perlu diukur.
2. Tentukan standar atau spesifikasi resmi yang harus diverifikasi.
3. Jelaskan bukti, tindakan korektif, dan batas kewenangan.

## Catatan keselamatan
Jangan menetapkan suhu, konsentrasi bahan kimia, atau prosedur penanganan universal tanpa memeriksa label, SDS, standar produk, dan regulasi resmi terkini.$lesson$, '["pengamatan","mutu","risiko","pengendalian","keselamatan"]'::jsonb, '{"brief":"Pemasok memberi tahu satu batch produk perlu ditarik. Informasi apa yang harus ditelusuri toko?","title":"Label, informasi, dan ketertelusuran","discussion_questions":["Apa bahaya atau variabel utama?","Bukti apa yang diperlukan sebelum mengambil keputusan?","Apa tindakan pengamanan dan tindak lanjut yang tepat?"]}'::jsonb, '[{"type":"analisis","prompt":"Buat contoh log penerimaan dengan nomor batch, tanggal, pemasok, dan lokasi."},{"type":"praktikum"}]'::jsonb, '{"title":"Lab mutu dan lingkungan ritel","inputs":["kategori produk","hasil pengamatan","batas standar yang berlaku"],"outputs":["penilaian risiko","tindakan korektif","catatan verifikasi"]}'::jsonb),
(13, $lesson$# Audit kondisi penyimpanan

## Capaian pembelajaran
Mahasiswa mampu menjelaskan prinsip sains yang relevan dengan mutu dan keselamatan produk, melakukan pengamatan terukur, serta merancang pengendalian yang sesuai standar dan prosedur.

## Materi pembelajaran
Audit penyimpanan memeriksa apakah kondisi aktual sesuai spesifikasi produk dan SOP. Elemen audit mencakup suhu, kelembapan bila relevan, kebersihan, susunan, jarak dari lantai/dinding, rotasi FIFO/FEFO, integritas kemasan, label, akses, dan catatan. Frekuensi berdasarkan risiko dan persyaratan produk.

Temuan harus memiliki bukti, tingkat risiko, pemilik koreksi, tenggat, dan verifikasi penutupan. Jangan hanya memberi skor tanpa tindakan. Gunakan sampling yang dijelaskan dan tandai batas audit. Data audit dapat digunakan untuk melihat tren antar cabang dan mengidentifikasi penyebab berulang.

## Studi kasus
Audit menemukan produk kedaluwarsa di belakang stok baru. Telusuri kegagalan rotasi dan kontrol.

## Latihan
Lakukan audit simulasi gudang dan buat laporan temuan serta tindakan korektif.

## Praktikum
undefined

## Evaluasi mandiri
1. Identifikasi bahaya atau variabel yang perlu diukur.
2. Tentukan standar atau spesifikasi resmi yang harus diverifikasi.
3. Jelaskan bukti, tindakan korektif, dan batas kewenangan.

## Catatan keselamatan
Jangan menetapkan suhu, konsentrasi bahan kimia, atau prosedur penanganan universal tanpa memeriksa label, SDS, standar produk, dan regulasi resmi terkini.$lesson$, '["pengamatan","mutu","risiko","pengendalian","keselamatan"]'::jsonb, '{"brief":"Audit menemukan produk kedaluwarsa di belakang stok baru. Telusuri kegagalan rotasi dan kontrol.","title":"Audit kondisi penyimpanan","discussion_questions":["Apa bahaya atau variabel utama?","Bukti apa yang diperlukan sebelum mengambil keputusan?","Apa tindakan pengamanan dan tindak lanjut yang tepat?"]}'::jsonb, '[{"type":"analisis","prompt":"Lakukan audit simulasi gudang dan buat laporan temuan serta tindakan korektif."},{"type":"praktikum"}]'::jsonb, '{"title":"Lab mutu dan lingkungan ritel","inputs":["kategori produk","hasil pengamatan","batas standar yang berlaku"],"outputs":["penilaian risiko","tindakan korektif","catatan verifikasi"]}'::jsonb),
(14, $lesson$# Studi kasus insiden mutu

## Capaian pembelajaran
Mahasiswa mampu menjelaskan prinsip sains yang relevan dengan mutu dan keselamatan produk, melakukan pengamatan terukur, serta merancang pengendalian yang sesuai standar dan prosedur.

## Materi pembelajaran
Investigasi insiden mutu mengumpulkan fakta, mengamankan produk, menentukan cakupan, menelusuri batch, dan mengidentifikasi penyebab. Jangan menyimpulkan penyebab sebelum bukti diperiksa. Pisahkan koreksi segera (mengendalikan produk terdampak) dari tindakan korektif (menghilangkan penyebab) dan pencegahan pengulangan.

Gunakan kronologi, peta proses, wawancara, catatan suhu, log penerimaan, dan bukti pemasok. Jika ada potensi risiko konsumen, ikuti prosedur penarikan, pelaporan, dan komunikasi yang berlaku. Dokumentasikan keputusan dan pihak yang menyetujuinya.

## Studi kasus
Beberapa produk dingin mengalami perubahan mutu. Data suhu sebagian hilang. Susun investigasi dan keputusan pengamanan.

## Latihan
Buat laporan insiden mutu dengan bukti, akar masalah, tindakan, dan verifikasi.

## Praktikum
undefined

## Evaluasi mandiri
1. Identifikasi bahaya atau variabel yang perlu diukur.
2. Tentukan standar atau spesifikasi resmi yang harus diverifikasi.
3. Jelaskan bukti, tindakan korektif, dan batas kewenangan.

## Catatan keselamatan
Jangan menetapkan suhu, konsentrasi bahan kimia, atau prosedur penanganan universal tanpa memeriksa label, SDS, standar produk, dan regulasi resmi terkini.$lesson$, '["pengamatan","mutu","risiko","pengendalian","keselamatan"]'::jsonb, '{"brief":"Beberapa produk dingin mengalami perubahan mutu. Data suhu sebagian hilang. Susun investigasi dan keputusan pengamanan.","title":"Studi kasus insiden mutu","discussion_questions":["Apa bahaya atau variabel utama?","Bukti apa yang diperlukan sebelum mengambil keputusan?","Apa tindakan pengamanan dan tindak lanjut yang tepat?"]}'::jsonb, '[{"type":"analisis","prompt":"Buat laporan insiden mutu dengan bukti, akar masalah, tindakan, dan verifikasi."},{"type":"praktikum"}]'::jsonb, '{"title":"Lab mutu dan lingkungan ritel","inputs":["kategori produk","hasil pengamatan","batas standar yang berlaku"],"outputs":["penilaian risiko","tindakan korektif","catatan verifikasi"]}'::jsonb),
(15, $lesson$# Praktikum pengukuran dan pengendalian

## Capaian pembelajaran
Mahasiswa mampu menjelaskan prinsip sains yang relevan dengan mutu dan keselamatan produk, melakukan pengamatan terukur, serta merancang pengendalian yang sesuai standar dan prosedur.

## Materi pembelajaran
Praktikum melatih pengukuran yang konsisten dan keputusan berdasarkan batas yang ditetapkan. Pilih alat sesuai tujuan, periksa kondisi dan kalibrasi, catat satuan, lokasi, waktu, dan identitas pengukur. Lakukan pengukuran berulang jika metode mengharuskan dan catat variasi.

Hasil harus dibandingkan dengan spesifikasi produk atau SOP yang berlaku, bukan angka yang dibuat tanpa dasar. Ketika hasil di luar batas, amankan produk atau area sesuai prosedur, laporkan, dan minta penilaian petugas berwenang. Jangan mengubah catatan agar terlihat memenuhi standar.

Analisis praktikum mencakup metode, hasil, ketidakpastian, keterbatasan, dan rekomendasi.

## Studi kasus
Data suhu chiller bervariasi antar titik. Tentukan cara memeriksa alat dan lokasi sensor.

## Latihan
Buat lembar praktikum pengukuran suhu dan audit kebersihan.

## Praktikum
undefined

## Evaluasi mandiri
1. Identifikasi bahaya atau variabel yang perlu diukur.
2. Tentukan standar atau spesifikasi resmi yang harus diverifikasi.
3. Jelaskan bukti, tindakan korektif, dan batas kewenangan.

## Catatan keselamatan
Jangan menetapkan suhu, konsentrasi bahan kimia, atau prosedur penanganan universal tanpa memeriksa label, SDS, standar produk, dan regulasi resmi terkini.$lesson$, '["pengamatan","mutu","risiko","pengendalian","keselamatan"]'::jsonb, '{"brief":"Data suhu chiller bervariasi antar titik. Tentukan cara memeriksa alat dan lokasi sensor.","title":"Praktikum pengukuran dan pengendalian","discussion_questions":["Apa bahaya atau variabel utama?","Bukti apa yang diperlukan sebelum mengambil keputusan?","Apa tindakan pengamanan dan tindak lanjut yang tepat?"]}'::jsonb, '[{"type":"analisis","prompt":"Buat lembar praktikum pengukuran suhu dan audit kebersihan."},{"type":"praktikum"}]'::jsonb, '{"title":"Lab mutu dan lingkungan ritel","inputs":["kategori produk","hasil pengamatan","batas standar yang berlaku"],"outputs":["penilaian risiko","tindakan korektif","catatan verifikasi"]}'::jsonb),
(16, $lesson$# Rencana lingkungan toko berkelanjutan

## Capaian pembelajaran
Mahasiswa mampu menjelaskan prinsip sains yang relevan dengan mutu dan keselamatan produk, melakukan pengamatan terukur, serta merancang pengendalian yang sesuai standar dan prosedur.

## Materi pembelajaran
Rencana lingkungan toko mengintegrasikan efisiensi energi dan air, pengurangan limbah, pengadaan bertanggung jawab, keamanan produk, dan keterlibatan pekerja. Mulai dengan baseline, identifikasi dampak utama, tetapkan target terukur, pemilik, anggaran, jadwal, dan indikator. Hindari klaim hijau yang tidak dapat dibuktikan.

Prioritaskan tindakan yang memberi manfaat lingkungan dan operasional, misalnya pengurangan kemasan, pengendalian kebocoran, perawatan pendingin, dan pemilahan limbah. Periksa konsekuensi: pengurangan kemasan tidak boleh mengurangi keamanan produk. Laporkan kemajuan dengan data dan jelaskan batas pengukuran.

Rencana harus ditinjau secara berkala dan disesuaikan dengan regulasi serta kemampuan fasilitas.

## Studi kasus
Toko ingin mengurangi limbah kemasan tetapi pemasok hanya menyediakan kemasan tertentu. Buat rencana bertahap dan indikator.

## Latihan
Susun rencana lingkungan 90 hari untuk satu cabang dengan baseline dan KPI.

## Praktikum
undefined

## Evaluasi mandiri
1. Identifikasi bahaya atau variabel yang perlu diukur.
2. Tentukan standar atau spesifikasi resmi yang harus diverifikasi.
3. Jelaskan bukti, tindakan korektif, dan batas kewenangan.

## Catatan keselamatan
Jangan menetapkan suhu, konsentrasi bahan kimia, atau prosedur penanganan universal tanpa memeriksa label, SDS, standar produk, dan regulasi resmi terkini.$lesson$, '["pengamatan","mutu","risiko","pengendalian","keselamatan"]'::jsonb, '{"brief":"Toko ingin mengurangi limbah kemasan tetapi pemasok hanya menyediakan kemasan tertentu. Buat rencana bertahap dan indikator.","title":"Rencana lingkungan toko berkelanjutan","discussion_questions":["Apa bahaya atau variabel utama?","Bukti apa yang diperlukan sebelum mengambil keputusan?","Apa tindakan pengamanan dan tindak lanjut yang tepat?"]}'::jsonb, '[{"type":"analisis","prompt":"Susun rencana lingkungan 90 hari untuk satu cabang dengan baseline dan KPI."},{"type":"praktikum"}]'::jsonb, '{"title":"Lab mutu dan lingkungan ritel","inputs":["kategori produk","hasil pengamatan","batas standar yang berlaku"],"outputs":["penilaian risiko","tindakan korektif","catatan verifikasi"]}'::jsonb)
) as v(chapter_number,content,key_terms,case_study,exercises,simulation) where c.document_id='7a2b9755-4363-4313-a2bd-bdc118cf0fa0'::uuid and c.chapter_number=v.chapter_number;

insert into public.retail_course_sources (chapter_id,source_type,title,authors,publication,publication_year,url,citation,access_note)
select c.id,s.source_type,s.title,s.authors,s.publication,s.publication_year,s.url,s.citation,s.access_note from public.retail_course_chapters c cross join (values
('standard','General Principles of Food Hygiene CXC 1-1969','Codex Alimentarius Commission','FAO/WHO',2022,'https://www.fao.org/fao-who-codexalimentarius/','Codex Alimentarius Commission. (2022). General Principles of Food Hygiene CXC 1-1969.','Consult current official text and applicable local requirements.'),
('government','Five Keys to Safer Food Manual','World Health Organization','WHO',2006,'https://www.who.int/publications/i/item/9789241594639','World Health Organization. (2006). Five Keys to Safer Food Manual.','Public health guidance; adapt to product category and national regulations.')
) s(source_type,title,authors,publication,publication_year,url,citation,access_note) where c.document_id='7a2b9755-4363-4313-a2bd-bdc118cf0fa0'::uuid and not exists(select 1 from public.retail_course_sources x where x.chapter_id=c.id and x.title=s.title);

update public.retail_learning_assessments set title='Evaluasi Kompetensi: Ilmu Kealaman Dasar',questions='[{"id":"q1","prompt":"Apa perbedaan observasi dan interpretasi?","options":[{"id":"a","label":"Observasi adalah hasil pengamatan; interpretasi adalah penjelasan yang perlu diuji.","correct":true,"explanation":"Pemisahan ini mencegah dugaan diperlakukan sebagai fakta."},{"id":"b","label":"Keduanya selalu sama.","correct":false,"explanation":"Hasil ukur tidak otomatis membuktikan penyebab."},{"id":"c","label":"Interpretasi tidak memerlukan bukti.","correct":false,"explanation":"Kesimpulan perlu didukung data."}]},{"id":"q2","prompt":"Apa tujuan rantai dingin?","options":[{"id":"a","label":"Menjaga produk pada kondisi suhu yang disyaratkan sepanjang distribusi dan penyimpanan.","correct":true,"explanation":"Pengendalian suhu mengurangi risiko penurunan mutu dan bahaya."},{"id":"b","label":"Membuat semua produk disimpan pada satu suhu universal.","correct":false,"explanation":"Kebutuhan suhu berbeda menurut produk."},{"id":"c","label":"Menghilangkan kebutuhan pencatatan.","correct":false,"explanation":"Pemantauan dan catatan tetap diperlukan."}]},{"id":"q3","prompt":"Apa urutan umum pembersihan dan sanitasi?","options":[{"id":"a","label":"Hilangkan kotoran terlebih dahulu, lalu lakukan sanitasi sesuai prosedur.","correct":true,"explanation":"Sanitasi lebih efektif pada permukaan yang telah dibersihkan."},{"id":"b","label":"Campur semua bahan kimia agar lebih kuat.","correct":false,"explanation":"Mencampur bahan dapat berbahaya."},{"id":"c","label":"Sanitasi menggantikan semua pembersihan.","correct":false,"explanation":"Keduanya memiliki fungsi berbeda."}]},{"id":"q4","prompt":"Apa fungsi ketertelusuran batch?","options":[{"id":"a","label":"Mengidentifikasi produk dan lokasi terdampak ketika ada masalah mutu atau penarikan.","correct":true,"explanation":"Data batch membantu membatasi cakupan dan mempercepat tindakan."},{"id":"b","label":"Menghapus catatan penerimaan.","correct":false,"explanation":"Catatan harus dipertahankan sesuai kebijakan."},{"id":"c","label":"Menentukan harga jual saja.","correct":false,"explanation":"Ketertelusuran berkaitan dengan aliran produk."}]},{"id":"q5","prompt":"Apa yang harus dilakukan jika bahan kimia ditemukan tanpa label?","options":[{"id":"a","label":"Amankan area dan eskalasi sesuai SOP; jangan gunakan atau menebak isinya.","correct":true,"explanation":"Identitas dan bahaya bahan harus diketahui sebelum penanganan."},{"id":"b","label":"Campur dengan bahan lain untuk menguji.","correct":false,"explanation":"Tindakan itu dapat menimbulkan reaksi berbahaya."},{"id":"c","label":"Pindahkan dekat produk agar mudah ditemukan.","correct":false,"explanation":"Bahan kimia harus dipisahkan dari produk."}]}]'::jsonb,passing_score=70,updated_at=now() where document_id='7a2b9755-4363-4313-a2bd-bdc118cf0fa0'::uuid;
