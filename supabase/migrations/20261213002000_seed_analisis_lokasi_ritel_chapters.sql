-- ORBITRA teaching draft: Semester 4 Analisis Lokasi Ritel (16 chapters).
-- Academic and data-privacy review required before publication.
update public.retail_course_chapters c set content=v.content,key_terms=v.key_terms,case_study=v.case_study,exercises=v.exercises,simulation=v.simulation,publication_status='review',updated_at=now() from (values
(1, $lesson$# Pengantar analisis spasial dan SIG

## Capaian pembelajaran
Mahasiswa mampu menggunakan data geospasial dan metode analisis lokasi untuk menilai area perdagangan, membandingkan kandidat cabang, serta menyusun rekomendasi yang transparan dan menjaga privasi.

## Materi inti
Analisis spasial mempelajari pola dan hubungan berdasarkan lokasi. Sistem Informasi Geografis (SIG/GIS) mengelola data berkoordinat untuk pemetaan, analisis jarak, kepadatan, aksesibilitas, dan pemilihan lokasi. Dalam ritel, SIG membantu memahami pelanggan, pesaing, jaringan jalan, fasilitas, dan potensi area perdagangan.

Data spasial dapat berupa titik, garis, dan poligon. Titik dapat mewakili toko; garis mewakili jalan; poligon mewakili wilayah administrasi atau catchment area. Analisis harus dimulai dari pertanyaan bisnis dan kualitas data, bukan sekadar membuat peta yang menarik.

## Studi kasus
Toko memilih lokasi hanya berdasarkan keramaian jalan. Tentukan variabel spasial lain yang perlu dianalisis.

## Praktikum
Buat peta konsep data titik, garis, poligon, dan keputusan lokasi.

## Evaluasi mandiri
1. Sebutkan sumber, tanggal, cakupan, dan keterbatasan data.
2. Jelaskan metode analisis dan asumsi.
3. Nyatakan dampak keputusan serta kebutuhan validasi lapangan.

## Catatan
Contoh peta dan angka adalah latihan. Verifikasi lisensi data, aturan privasi, dan sumber resmi sebelum digunakan untuk keputusan nyata.$lesson$, '["SIG","geocoding","catchment area","aksesibilitas","MCDA","privasi lokasi"]'::jsonb, '{"brief":"Toko memilih lokasi hanya berdasarkan keramaian jalan. Tentukan variabel spasial lain yang perlu dianalisis.","title":"Pengantar analisis spasial dan SIG","discussion_questions":["Apa pertanyaan lokasi yang ingin dijawab?","Apa sumber dan keterbatasan data?","Bagaimana menguji sensitivitas dan validasi lapangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Toko memilih lokasi hanya berdasarkan keramaian jalan. Tentukan variabel spasial lain yang perlu dianalisis."},{"type":"praktikum","prompt":"Buat peta konsep data titik, garis, poligon, dan keputusan lokasi."}]'::jsonb, '{"title":"Lab analisis lokasi ritel","inputs":["kandidat lokasi","data demografi dan akses","kriteria keputusan"],"outputs":["peta analisis","skor lokasi","rekomendasi ekspansi"],"description":"Buat peta konsep data titik, garis, poligon, dan keputusan lokasi."}'::jsonb),
(2, $lesson$# Sumber data geospasial dan metadata

## Capaian pembelajaran
Mahasiswa mampu menggunakan data geospasial dan metode analisis lokasi untuk menilai area perdagangan, membandingkan kandidat cabang, serta menyusun rekomendasi yang transparan dan menjaga privasi.

## Materi inti
Data geospasial berasal dari statistik resmi, peta dasar, citra, survei lapangan, data transportasi, POI, dan sumber terbuka. Setiap dataset perlu metadata: pemilik, tanggal, cakupan, skala/resolusi, sistem koordinat, metode, lisensi, dan keterbatasan. Data yang tampak rinci belum tentu akurat atau mutakhir.

Periksa hak penggunaan dan syarat atribusi. Data pelanggan atau lokasi perangkat memerlukan dasar pemrosesan dan perlindungan yang tepat. Catat sumber dan tanggal ekstraksi agar analisis dapat direplikasi.

## Studi kasus
Peta kompetitor berasal dari sumber yang tidak jelas dan berumur lima tahun. Nilai kelayakannya.

## Praktikum
Buat katalog dataset lokasi dengan metadata dan status validasi.

## Evaluasi mandiri
1. Sebutkan sumber, tanggal, cakupan, dan keterbatasan data.
2. Jelaskan metode analisis dan asumsi.
3. Nyatakan dampak keputusan serta kebutuhan validasi lapangan.

## Catatan
Contoh peta dan angka adalah latihan. Verifikasi lisensi data, aturan privasi, dan sumber resmi sebelum digunakan untuk keputusan nyata.$lesson$, '["SIG","geocoding","catchment area","aksesibilitas","MCDA","privasi lokasi"]'::jsonb, '{"brief":"Peta kompetitor berasal dari sumber yang tidak jelas dan berumur lima tahun. Nilai kelayakannya.","title":"Sumber data geospasial dan metadata","discussion_questions":["Apa pertanyaan lokasi yang ingin dijawab?","Apa sumber dan keterbatasan data?","Bagaimana menguji sensitivitas dan validasi lapangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Peta kompetitor berasal dari sumber yang tidak jelas dan berumur lima tahun. Nilai kelayakannya."},{"type":"praktikum","prompt":"Buat katalog dataset lokasi dengan metadata dan status validasi."}]'::jsonb, '{"title":"Lab analisis lokasi ritel","inputs":["kandidat lokasi","data demografi dan akses","kriteria keputusan"],"outputs":["peta analisis","skor lokasi","rekomendasi ekspansi"],"description":"Buat katalog dataset lokasi dengan metadata dan status validasi."}'::jsonb),
(3, $lesson$# Koordinat, proyeksi, dan geocoding

## Capaian pembelajaran
Mahasiswa mampu menggunakan data geospasial dan metode analisis lokasi untuk menilai area perdagangan, membandingkan kandidat cabang, serta menyusun rekomendasi yang transparan dan menjaga privasi.

## Materi inti
Koordinat menentukan posisi pada bumi. Lintang dan bujur biasanya dinyatakan dalam derajat; sistem proyeksi mengubah permukaan bumi menjadi bidang datar untuk pengukuran. Pemilihan CRS yang salah dapat menyebabkan titik bergeser atau jarak/luas tidak akurat.

Geocoding mengubah alamat menjadi koordinat; reverse geocoding mengubah koordinat menjadi alamat. Hasil geocoding perlu diperiksa, terutama untuk alamat tidak lengkap, gedung bertingkat, atau nama jalan yang berulang. Jangan mengukur jarak planar pada koordinat geografis tanpa metode yang sesuai.

## Studi kasus
Alamat cabang dipetakan ke titik yang salah. Buat prosedur validasi geocoding.

## Praktikum
Latih geocoding alamat dan catat tingkat kecocokan serta titik yang perlu diperiksa.

## Evaluasi mandiri
1. Sebutkan sumber, tanggal, cakupan, dan keterbatasan data.
2. Jelaskan metode analisis dan asumsi.
3. Nyatakan dampak keputusan serta kebutuhan validasi lapangan.

## Catatan
Contoh peta dan angka adalah latihan. Verifikasi lisensi data, aturan privasi, dan sumber resmi sebelum digunakan untuk keputusan nyata.$lesson$, '["SIG","geocoding","catchment area","aksesibilitas","MCDA","privasi lokasi"]'::jsonb, '{"brief":"Alamat cabang dipetakan ke titik yang salah. Buat prosedur validasi geocoding.","title":"Koordinat, proyeksi, dan geocoding","discussion_questions":["Apa pertanyaan lokasi yang ingin dijawab?","Apa sumber dan keterbatasan data?","Bagaimana menguji sensitivitas dan validasi lapangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Alamat cabang dipetakan ke titik yang salah. Buat prosedur validasi geocoding."},{"type":"praktikum","prompt":"Latih geocoding alamat dan catat tingkat kecocokan serta titik yang perlu diperiksa."}]'::jsonb, '{"title":"Lab analisis lokasi ritel","inputs":["kandidat lokasi","data demografi dan akses","kriteria keputusan"],"outputs":["peta analisis","skor lokasi","rekomendasi ekspansi"],"description":"Latih geocoding alamat dan catat tingkat kecocokan serta titik yang perlu diperiksa."}'::jsonb),
(4, $lesson$# Demografi dan profil area perdagangan

## Capaian pembelajaran
Mahasiswa mampu menggunakan data geospasial dan metode analisis lokasi untuk menilai area perdagangan, membandingkan kandidat cabang, serta menyusun rekomendasi yang transparan dan menjaga privasi.

## Materi inti
Demografi meliputi jumlah penduduk, kepadatan, usia, rumah tangga, pekerjaan, dan indikator sosial ekonomi yang tersedia secara sah. Profil area perdagangan membantu memahami siapa yang tinggal, bekerja, atau beraktivitas di sekitar lokasi. Data agregat wilayah tidak boleh dianggap mewakili setiap individu.

Gunakan data resmi seperti publikasi statistik dan jelaskan tahun serta tingkat wilayah. Perhatikan perubahan populasi, mobilitas, dan keterbatasan batas administrasi. Segmentasi lokasi perlu digabung dengan observasi dan riset pelanggan.

## Studi kasus
Dua lokasi memiliki populasi sama tetapi komposisi usia dan aktivitas berbeda. Bandingkan potensi ritel.

## Praktikum
Buat profil demografi dua wilayah dengan sumber dan tahun data.

## Evaluasi mandiri
1. Sebutkan sumber, tanggal, cakupan, dan keterbatasan data.
2. Jelaskan metode analisis dan asumsi.
3. Nyatakan dampak keputusan serta kebutuhan validasi lapangan.

## Catatan
Contoh peta dan angka adalah latihan. Verifikasi lisensi data, aturan privasi, dan sumber resmi sebelum digunakan untuk keputusan nyata.$lesson$, '["SIG","geocoding","catchment area","aksesibilitas","MCDA","privasi lokasi"]'::jsonb, '{"brief":"Dua lokasi memiliki populasi sama tetapi komposisi usia dan aktivitas berbeda. Bandingkan potensi ritel.","title":"Demografi dan profil area perdagangan","discussion_questions":["Apa pertanyaan lokasi yang ingin dijawab?","Apa sumber dan keterbatasan data?","Bagaimana menguji sensitivitas dan validasi lapangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Dua lokasi memiliki populasi sama tetapi komposisi usia dan aktivitas berbeda. Bandingkan potensi ritel."},{"type":"praktikum","prompt":"Buat profil demografi dua wilayah dengan sumber dan tahun data."}]'::jsonb, '{"title":"Lab analisis lokasi ritel","inputs":["kandidat lokasi","data demografi dan akses","kriteria keputusan"],"outputs":["peta analisis","skor lokasi","rekomendasi ekspansi"],"description":"Buat profil demografi dua wilayah dengan sumber dan tahun data."}'::jsonb),
(5, $lesson$# Catchment area dan trade area

## Capaian pembelajaran
Mahasiswa mampu menggunakan data geospasial dan metode analisis lokasi untuk menilai area perdagangan, membandingkan kandidat cabang, serta menyusun rekomendasi yang transparan dan menjaga privasi.

## Materi inti
Catchment area adalah wilayah asal pelanggan yang berpotensi dilayani toko. Trade area dapat dipengaruhi jarak, waktu tempuh, hambatan jalan, transportasi, pesaing, format toko, dan kebiasaan belanja. Lingkaran radius sederhana mudah dibuat tetapi sering tidak mencerminkan jaringan jalan atau penghalang fisik.

Gunakan pendekatan waktu tempuh, jaringan, survei asal pelanggan, atau data transaksi agregat jika tersedia. Jelaskan metode dan asumsi. Area dapat berubah menurut jam, moda, dan kategori produk.

## Studi kasus
Dua toko berjarak dekat tetapi dipisahkan sungai dan akses jalan terbatas. Tentukan catchment yang lebih realistis.

## Praktikum
Bandingkan radius lurus dengan area berbasis jaringan jalan.

## Evaluasi mandiri
1. Sebutkan sumber, tanggal, cakupan, dan keterbatasan data.
2. Jelaskan metode analisis dan asumsi.
3. Nyatakan dampak keputusan serta kebutuhan validasi lapangan.

## Catatan
Contoh peta dan angka adalah latihan. Verifikasi lisensi data, aturan privasi, dan sumber resmi sebelum digunakan untuk keputusan nyata.$lesson$, '["SIG","geocoding","catchment area","aksesibilitas","MCDA","privasi lokasi"]'::jsonb, '{"brief":"Dua toko berjarak dekat tetapi dipisahkan sungai dan akses jalan terbatas. Tentukan catchment yang lebih realistis.","title":"Catchment area dan trade area","discussion_questions":["Apa pertanyaan lokasi yang ingin dijawab?","Apa sumber dan keterbatasan data?","Bagaimana menguji sensitivitas dan validasi lapangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Dua toko berjarak dekat tetapi dipisahkan sungai dan akses jalan terbatas. Tentukan catchment yang lebih realistis."},{"type":"praktikum","prompt":"Bandingkan radius lurus dengan area berbasis jaringan jalan."}]'::jsonb, '{"title":"Lab analisis lokasi ritel","inputs":["kandidat lokasi","data demografi dan akses","kriteria keputusan"],"outputs":["peta analisis","skor lokasi","rekomendasi ekspansi"],"description":"Bandingkan radius lurus dengan area berbasis jaringan jalan."}'::jsonb),
(6, $lesson$# Pemetaan pelanggan dan demand density

## Capaian pembelajaran
Mahasiswa mampu menggunakan data geospasial dan metode analisis lokasi untuk menilai area perdagangan, membandingkan kandidat cabang, serta menyusun rekomendasi yang transparan dan menjaga privasi.

## Materi inti
Pemetaan pelanggan dapat menunjukkan konsentrasi permintaan pada tingkat agregat. Demand density mengukur intensitas permintaan per luas atau unit wilayah. Gunakan agregasi yang mencegah identifikasi individu dan patuhi prinsip minimisasi data.

Peta heatmap perlu menjelaskan ukuran, periode, metode kernel, dan skala warna. Kepadatan transaksi bukan selalu jumlah pelanggan unik. Bandingkan dengan jumlah penduduk, aksesibilitas, dan kompetitor untuk menghindari kesimpulan keliru.

## Studi kasus
Peta heatmap menunjukkan satu kawasan sangat padat karena banyak transaksi dari satu pelanggan korporat. Perbaiki interpretasi.

## Praktikum
Buat peta kepadatan permintaan agregat dan jelaskan batasannya.

## Evaluasi mandiri
1. Sebutkan sumber, tanggal, cakupan, dan keterbatasan data.
2. Jelaskan metode analisis dan asumsi.
3. Nyatakan dampak keputusan serta kebutuhan validasi lapangan.

## Catatan
Contoh peta dan angka adalah latihan. Verifikasi lisensi data, aturan privasi, dan sumber resmi sebelum digunakan untuk keputusan nyata.$lesson$, '["SIG","geocoding","catchment area","aksesibilitas","MCDA","privasi lokasi"]'::jsonb, '{"brief":"Peta heatmap menunjukkan satu kawasan sangat padat karena banyak transaksi dari satu pelanggan korporat. Perbaiki interpretasi.","title":"Pemetaan pelanggan dan demand density","discussion_questions":["Apa pertanyaan lokasi yang ingin dijawab?","Apa sumber dan keterbatasan data?","Bagaimana menguji sensitivitas dan validasi lapangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Peta heatmap menunjukkan satu kawasan sangat padat karena banyak transaksi dari satu pelanggan korporat. Perbaiki interpretasi."},{"type":"praktikum","prompt":"Buat peta kepadatan permintaan agregat dan jelaskan batasannya."}]'::jsonb, '{"title":"Lab analisis lokasi ritel","inputs":["kandidat lokasi","data demografi dan akses","kriteria keputusan"],"outputs":["peta analisis","skor lokasi","rekomendasi ekspansi"],"description":"Buat peta kepadatan permintaan agregat dan jelaskan batasannya."}'::jsonb),
(7, $lesson$# Pemetaan kompetitor dan aksesibilitas

## Capaian pembelajaran
Mahasiswa mampu menggunakan data geospasial dan metode analisis lokasi untuk menilai area perdagangan, membandingkan kandidat cabang, serta menyusun rekomendasi yang transparan dan menjaga privasi.

## Materi inti
Pemetaan kompetitor mengidentifikasi format, kategori, jarak, jam operasi, harga, dan kekuatan layanan pesaing. Jangan hanya menghitung jumlah pesaing; nilai tingkat substitusi dan segmen yang dilayani. Aksesibilitas mencakup jalan masuk, transportasi umum, parkir, trotoar, hambatan fisik, dan visibilitas.

Data POI perlu diverifikasi karena bisa duplikat, tutup, atau salah kategori. Observasi lapangan melengkapi peta digital. Ukur akses untuk moda yang relevan bagi target pelanggan.

## Studi kasus
Lokasi memiliki banyak pesaing tetapi akses pejalan kaki sangat baik. Buat analisis kompetitif dan akses.

## Praktikum
Buat peta pesaing dan matriks aksesibilitas untuk tiga kandidat lokasi.

## Evaluasi mandiri
1. Sebutkan sumber, tanggal, cakupan, dan keterbatasan data.
2. Jelaskan metode analisis dan asumsi.
3. Nyatakan dampak keputusan serta kebutuhan validasi lapangan.

## Catatan
Contoh peta dan angka adalah latihan. Verifikasi lisensi data, aturan privasi, dan sumber resmi sebelum digunakan untuk keputusan nyata.$lesson$, '["SIG","geocoding","catchment area","aksesibilitas","MCDA","privasi lokasi"]'::jsonb, '{"brief":"Lokasi memiliki banyak pesaing tetapi akses pejalan kaki sangat baik. Buat analisis kompetitif dan akses.","title":"Pemetaan kompetitor dan aksesibilitas","discussion_questions":["Apa pertanyaan lokasi yang ingin dijawab?","Apa sumber dan keterbatasan data?","Bagaimana menguji sensitivitas dan validasi lapangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Lokasi memiliki banyak pesaing tetapi akses pejalan kaki sangat baik. Buat analisis kompetitif dan akses."},{"type":"praktikum","prompt":"Buat peta pesaing dan matriks aksesibilitas untuk tiga kandidat lokasi."}]'::jsonb, '{"title":"Lab analisis lokasi ritel","inputs":["kandidat lokasi","data demografi dan akses","kriteria keputusan"],"outputs":["peta analisis","skor lokasi","rekomendasi ekspansi"],"description":"Buat peta pesaing dan matriks aksesibilitas untuk tiga kandidat lokasi."}'::jsonb),
(8, $lesson$# Traffic, mobilitas, dan pola kunjungan

## Capaian pembelajaran
Mahasiswa mampu menggunakan data geospasial dan metode analisis lokasi untuk menilai area perdagangan, membandingkan kandidat cabang, serta menyusun rekomendasi yang transparan dan menjaga privasi.

## Materi inti
Traffic mengukur arus orang atau kendaraan melalui lokasi pada waktu tertentu. Mobilitas dipengaruhi jam kerja, sekolah, transit, kegiatan, cuaca, dan kalender. Data traffic harus memiliki metode, periode, arah, moda, dan cakupan yang jelas.

Jumlah kendaraan lewat tidak sama dengan peluang kunjungan. Perhatikan akses masuk, kecepatan, parkir, keselamatan, dan kesesuaian target. Lakukan pengamatan berulang pada hari dan jam berbeda. Data perangkat atau lokasi individu harus digunakan hanya dengan dasar dan perlindungan yang sah.

## Studi kasus
Jalan ramai kendaraan tetapi sedikit orang masuk toko. Susun faktor penyebab dan metode pengamatan.

## Praktikum
Buat lembar observasi traffic pagi, siang, sore, hari kerja, dan akhir pekan.

## Evaluasi mandiri
1. Sebutkan sumber, tanggal, cakupan, dan keterbatasan data.
2. Jelaskan metode analisis dan asumsi.
3. Nyatakan dampak keputusan serta kebutuhan validasi lapangan.

## Catatan
Contoh peta dan angka adalah latihan. Verifikasi lisensi data, aturan privasi, dan sumber resmi sebelum digunakan untuk keputusan nyata.$lesson$, '["SIG","geocoding","catchment area","aksesibilitas","MCDA","privasi lokasi"]'::jsonb, '{"brief":"Jalan ramai kendaraan tetapi sedikit orang masuk toko. Susun faktor penyebab dan metode pengamatan.","title":"Traffic, mobilitas, dan pola kunjungan","discussion_questions":["Apa pertanyaan lokasi yang ingin dijawab?","Apa sumber dan keterbatasan data?","Bagaimana menguji sensitivitas dan validasi lapangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Jalan ramai kendaraan tetapi sedikit orang masuk toko. Susun faktor penyebab dan metode pengamatan."},{"type":"praktikum","prompt":"Buat lembar observasi traffic pagi, siang, sore, hari kerja, dan akhir pekan."}]'::jsonb, '{"title":"Lab analisis lokasi ritel","inputs":["kandidat lokasi","data demografi dan akses","kriteria keputusan"],"outputs":["peta analisis","skor lokasi","rekomendasi ekspansi"],"description":"Buat lembar observasi traffic pagi, siang, sore, hari kerja, dan akhir pekan."}'::jsonb),
(9, $lesson$# Analisis jarak dan waktu tempuh

## Capaian pembelajaran
Mahasiswa mampu menggunakan data geospasial dan metode analisis lokasi untuk menilai area perdagangan, membandingkan kandidat cabang, serta menyusun rekomendasi yang transparan dan menjaga privasi.

## Materi inti
Jarak lurus, jarak jaringan, dan waktu tempuh menghasilkan ukuran berbeda. Jarak jaringan mengikuti rute yang dapat dilalui; waktu tempuh dipengaruhi moda, kondisi jalan, jam, dan transfer. Untuk pelanggan, waktu tempuh sering lebih relevan daripada jarak geografis.

Analisis harus menggunakan jaringan yang sesuai dan menjelaskan asumsi kecepatan serta hambatan. Jangan menganggap rute tercepat selalu aman atau dapat diakses semua orang. Bandingkan beberapa skenario dan lakukan validasi lapangan.

## Studi kasus
Dua kandidat sama-sama berjarak 2 km tetapi waktu tempuh berbeda. Jelaskan implikasinya.

## Praktikum
Hitung waktu tempuh sederhana untuk pejalan kaki dan kendaraan dengan asumsi eksplisit.

## Evaluasi mandiri
1. Sebutkan sumber, tanggal, cakupan, dan keterbatasan data.
2. Jelaskan metode analisis dan asumsi.
3. Nyatakan dampak keputusan serta kebutuhan validasi lapangan.

## Catatan
Contoh peta dan angka adalah latihan. Verifikasi lisensi data, aturan privasi, dan sumber resmi sebelum digunakan untuk keputusan nyata.$lesson$, '["SIG","geocoding","catchment area","aksesibilitas","MCDA","privasi lokasi"]'::jsonb, '{"brief":"Dua kandidat sama-sama berjarak 2 km tetapi waktu tempuh berbeda. Jelaskan implikasinya.","title":"Analisis jarak dan waktu tempuh","discussion_questions":["Apa pertanyaan lokasi yang ingin dijawab?","Apa sumber dan keterbatasan data?","Bagaimana menguji sensitivitas dan validasi lapangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Dua kandidat sama-sama berjarak 2 km tetapi waktu tempuh berbeda. Jelaskan implikasinya."},{"type":"praktikum","prompt":"Hitung waktu tempuh sederhana untuk pejalan kaki dan kendaraan dengan asumsi eksplisit."}]'::jsonb, '{"title":"Lab analisis lokasi ritel","inputs":["kandidat lokasi","data demografi dan akses","kriteria keputusan"],"outputs":["peta analisis","skor lokasi","rekomendasi ekspansi"],"description":"Hitung waktu tempuh sederhana untuk pejalan kaki dan kendaraan dengan asumsi eksplisit."}'::jsonb),
(10, $lesson$# Site selection dan multi-criteria analysis

## Capaian pembelajaran
Mahasiswa mampu menggunakan data geospasial dan metode analisis lokasi untuk menilai area perdagangan, membandingkan kandidat cabang, serta menyusun rekomendasi yang transparan dan menjaga privasi.

## Materi inti
Pemilihan lokasi menggabungkan kriteria seperti permintaan, aksesibilitas, sewa, kompetisi, visibilitas, utilitas, risiko, dan kesesuaian format. Multi-Criteria Decision Analysis (MCDA) memberi bobot pada kriteria dan skor kandidat. Bobot harus transparan dan diuji sensitivitasnya.

Jangan memberi presisi palsu pada skor subjektif. Verifikasi izin, kondisi bangunan, banjir, akses, dan biaya melalui sumber yang relevan. Keputusan akhir perlu kunjungan lapangan, due diligence, dan analisis keuangan.

## Studi kasus
Lokasi A unggul trafik tetapi sewa mahal; lokasi B lebih murah namun akses rendah. Bandingkan dengan MCDA.

## Praktikum
Buat matriks berbobot untuk tiga lokasi dan uji perubahan bobot.

## Evaluasi mandiri
1. Sebutkan sumber, tanggal, cakupan, dan keterbatasan data.
2. Jelaskan metode analisis dan asumsi.
3. Nyatakan dampak keputusan serta kebutuhan validasi lapangan.

## Catatan
Contoh peta dan angka adalah latihan. Verifikasi lisensi data, aturan privasi, dan sumber resmi sebelum digunakan untuk keputusan nyata.$lesson$, '["SIG","geocoding","catchment area","aksesibilitas","MCDA","privasi lokasi"]'::jsonb, '{"brief":"Lokasi A unggul trafik tetapi sewa mahal; lokasi B lebih murah namun akses rendah. Bandingkan dengan MCDA.","title":"Site selection dan multi-criteria analysis","discussion_questions":["Apa pertanyaan lokasi yang ingin dijawab?","Apa sumber dan keterbatasan data?","Bagaimana menguji sensitivitas dan validasi lapangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Lokasi A unggul trafik tetapi sewa mahal; lokasi B lebih murah namun akses rendah. Bandingkan dengan MCDA."},{"type":"praktikum","prompt":"Buat matriks berbobot untuk tiga lokasi dan uji perubahan bobot."}]'::jsonb, '{"title":"Lab analisis lokasi ritel","inputs":["kandidat lokasi","data demografi dan akses","kriteria keputusan"],"outputs":["peta analisis","skor lokasi","rekomendasi ekspansi"],"description":"Buat matriks berbobot untuk tiga lokasi dan uji perubahan bobot."}'::jsonb),
(11, $lesson$# Estimasi potensi penjualan lokasi

## Capaian pembelajaran
Mahasiswa mampu menggunakan data geospasial dan metode analisis lokasi untuk menilai area perdagangan, membandingkan kandidat cabang, serta menyusun rekomendasi yang transparan dan menjaga privasi.

## Materi inti
Potensi penjualan diperkirakan dari populasi sasaran, penetrasi, frekuensi belanja, nilai keranjang, konversi, dan kapasitas. Model harus menghindari penghitungan ganda pelanggan yang berbelanja di beberapa kanal. Gunakan skenario konservatif, dasar, dan optimistis.

Pisahkan ukuran pasar total, pasar yang dapat dilayani, dan pangsa realistis. Validasi dengan data toko sejenis, pilot, survei, atau transaksi aktual. Tampilkan asumsi dan rentang ketidakpastian; jangan menyajikan proyeksi sebagai jaminan.

## Studi kasus
Proyeksi lokasi baru hanya memakai jumlah penduduk. Tambahkan variabel dan batasan model.

## Praktikum
Buat model potensi penjualan dengan skenario konversi dan rata-rata transaksi.

## Evaluasi mandiri
1. Sebutkan sumber, tanggal, cakupan, dan keterbatasan data.
2. Jelaskan metode analisis dan asumsi.
3. Nyatakan dampak keputusan serta kebutuhan validasi lapangan.

## Catatan
Contoh peta dan angka adalah latihan. Verifikasi lisensi data, aturan privasi, dan sumber resmi sebelum digunakan untuk keputusan nyata.$lesson$, '["SIG","geocoding","catchment area","aksesibilitas","MCDA","privasi lokasi"]'::jsonb, '{"brief":"Proyeksi lokasi baru hanya memakai jumlah penduduk. Tambahkan variabel dan batasan model.","title":"Estimasi potensi penjualan lokasi","discussion_questions":["Apa pertanyaan lokasi yang ingin dijawab?","Apa sumber dan keterbatasan data?","Bagaimana menguji sensitivitas dan validasi lapangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Proyeksi lokasi baru hanya memakai jumlah penduduk. Tambahkan variabel dan batasan model."},{"type":"praktikum","prompt":"Buat model potensi penjualan dengan skenario konversi dan rata-rata transaksi."}]'::jsonb, '{"title":"Lab analisis lokasi ritel","inputs":["kandidat lokasi","data demografi dan akses","kriteria keputusan"],"outputs":["peta analisis","skor lokasi","rekomendasi ekspansi"],"description":"Buat model potensi penjualan dengan skenario konversi dan rata-rata transaksi."}'::jsonb),
(12, $lesson$# Network planning dan cannibalization

## Capaian pembelajaran
Mahasiswa mampu menggunakan data geospasial dan metode analisis lokasi untuk menilai area perdagangan, membandingkan kandidat cabang, serta menyusun rekomendasi yang transparan dan menjaga privasi.

## Materi inti
Network planning menentukan jumlah dan lokasi cabang dalam satu jaringan. Lokasi baru dapat memperluas jangkauan, mengurangi biaya layanan, atau justru mengambil pelanggan dari cabang yang sudah ada (cannibalization). Evaluasi efek bersih pada jaringan, bukan omzet cabang baru saja.

Gunakan trade area tumpang tindih, akses, kapasitas, biaya distribusi, dan asal pelanggan. Simulasikan pembukaan, relokasi, atau penutupan cabang. Pertimbangkan dampak layanan dan pekerjaan serta asumsi perpindahan pelanggan.

## Studi kasus
Cabang baru diperkirakan mengambil 30% penjualan dari cabang lama. Hitung dampak bersih dan asumsi.

## Praktikum
Petakan area tumpang tindih dan buat skenario ekspansi dua cabang.

## Evaluasi mandiri
1. Sebutkan sumber, tanggal, cakupan, dan keterbatasan data.
2. Jelaskan metode analisis dan asumsi.
3. Nyatakan dampak keputusan serta kebutuhan validasi lapangan.

## Catatan
Contoh peta dan angka adalah latihan. Verifikasi lisensi data, aturan privasi, dan sumber resmi sebelum digunakan untuk keputusan nyata.$lesson$, '["SIG","geocoding","catchment area","aksesibilitas","MCDA","privasi lokasi"]'::jsonb, '{"brief":"Cabang baru diperkirakan mengambil 30% penjualan dari cabang lama. Hitung dampak bersih dan asumsi.","title":"Network planning dan cannibalization","discussion_questions":["Apa pertanyaan lokasi yang ingin dijawab?","Apa sumber dan keterbatasan data?","Bagaimana menguji sensitivitas dan validasi lapangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Cabang baru diperkirakan mengambil 30% penjualan dari cabang lama. Hitung dampak bersih dan asumsi."},{"type":"praktikum","prompt":"Petakan area tumpang tindih dan buat skenario ekspansi dua cabang."}]'::jsonb, '{"title":"Lab analisis lokasi ritel","inputs":["kandidat lokasi","data demografi dan akses","kriteria keputusan"],"outputs":["peta analisis","skor lokasi","rekomendasi ekspansi"],"description":"Petakan area tumpang tindih dan buat skenario ekspansi dua cabang."}'::jsonb),
(13, $lesson$# Visualisasi peta dan dashboard spasial

## Capaian pembelajaran
Mahasiswa mampu menggunakan data geospasial dan metode analisis lokasi untuk menilai area perdagangan, membandingkan kandidat cabang, serta menyusun rekomendasi yang transparan dan menjaga privasi.

## Materi inti
Peta tematik menyampaikan pola spasial melalui warna, simbol, ukuran, dan label. Pilih jenis peta sesuai data: choropleth untuk nilai agregat wilayah, proportional symbols untuk besaran titik, dan heatmap untuk kepadatan. Kelas, skala, legenda, sumber, tanggal, dan proyeksi harus dijelaskan.

Hindari skema warna yang menyesatkan dan jangan menggunakan luas wilayah sebagai satu-satunya pembanding jumlah. Dashboard spasial sebaiknya menghubungkan peta dengan KPI, filter waktu, kategori, dan rincian yang relevan.

## Studi kasus
Peta choropleth menampilkan jumlah transaksi absolut pada wilayah berbeda luas. Perbaiki normalisasinya.

## Praktikum
Buat rancangan dashboard lokasi dengan peta, KPI, filter, dan catatan sumber.

## Evaluasi mandiri
1. Sebutkan sumber, tanggal, cakupan, dan keterbatasan data.
2. Jelaskan metode analisis dan asumsi.
3. Nyatakan dampak keputusan serta kebutuhan validasi lapangan.

## Catatan
Contoh peta dan angka adalah latihan. Verifikasi lisensi data, aturan privasi, dan sumber resmi sebelum digunakan untuk keputusan nyata.$lesson$, '["SIG","geocoding","catchment area","aksesibilitas","MCDA","privasi lokasi"]'::jsonb, '{"brief":"Peta choropleth menampilkan jumlah transaksi absolut pada wilayah berbeda luas. Perbaiki normalisasinya.","title":"Visualisasi peta dan dashboard spasial","discussion_questions":["Apa pertanyaan lokasi yang ingin dijawab?","Apa sumber dan keterbatasan data?","Bagaimana menguji sensitivitas dan validasi lapangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Peta choropleth menampilkan jumlah transaksi absolut pada wilayah berbeda luas. Perbaiki normalisasinya."},{"type":"praktikum","prompt":"Buat rancangan dashboard lokasi dengan peta, KPI, filter, dan catatan sumber."}]'::jsonb, '{"title":"Lab analisis lokasi ritel","inputs":["kandidat lokasi","data demografi dan akses","kriteria keputusan"],"outputs":["peta analisis","skor lokasi","rekomendasi ekspansi"],"description":"Buat rancangan dashboard lokasi dengan peta, KPI, filter, dan catatan sumber."}'::jsonb),
(14, $lesson$# Validasi data, bias, dan privasi lokasi

## Capaian pembelajaran
Mahasiswa mampu menggunakan data geospasial dan metode analisis lokasi untuk menilai area perdagangan, membandingkan kandidat cabang, serta menyusun rekomendasi yang transparan dan menjaga privasi.

## Materi inti
Data lokasi dapat memiliki bias cakupan, ketidakakuratan alamat, perubahan batas, dan ketimpangan representasi. Data perangkat tidak selalu mewakili seluruh populasi. Korelasi spasial tidak membuktikan sebab-akibat. Jelaskan metode, kualitas, missing data, dan ketidakpastian.

Lokasi rumah atau rutinitas seseorang dapat sangat sensitif. Gunakan data agregat, minimisasi, akses terbatas, retensi yang jelas, dan dasar pemrosesan yang sah. Hindari menampilkan titik individu atau area kecil yang dapat mengidentifikasi orang.

## Studi kasus
Peta pelanggan menampilkan titik rumah secara presisi. Ubah menjadi visualisasi yang lebih aman.

## Praktikum
Buat checklist validasi sumber, bias, privasi, dan ketidakpastian data spasial.

## Evaluasi mandiri
1. Sebutkan sumber, tanggal, cakupan, dan keterbatasan data.
2. Jelaskan metode analisis dan asumsi.
3. Nyatakan dampak keputusan serta kebutuhan validasi lapangan.

## Catatan
Contoh peta dan angka adalah latihan. Verifikasi lisensi data, aturan privasi, dan sumber resmi sebelum digunakan untuk keputusan nyata.$lesson$, '["SIG","geocoding","catchment area","aksesibilitas","MCDA","privasi lokasi"]'::jsonb, '{"brief":"Peta pelanggan menampilkan titik rumah secara presisi. Ubah menjadi visualisasi yang lebih aman.","title":"Validasi data, bias, dan privasi lokasi","discussion_questions":["Apa pertanyaan lokasi yang ingin dijawab?","Apa sumber dan keterbatasan data?","Bagaimana menguji sensitivitas dan validasi lapangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Peta pelanggan menampilkan titik rumah secara presisi. Ubah menjadi visualisasi yang lebih aman."},{"type":"praktikum","prompt":"Buat checklist validasi sumber, bias, privasi, dan ketidakpastian data spasial."}]'::jsonb, '{"title":"Lab analisis lokasi ritel","inputs":["kandidat lokasi","data demografi dan akses","kriteria keputusan"],"outputs":["peta analisis","skor lokasi","rekomendasi ekspansi"],"description":"Buat checklist validasi sumber, bias, privasi, dan ketidakpastian data spasial."}'::jsonb),
(15, $lesson$# Studi kasus pemilihan lokasi

## Capaian pembelajaran
Mahasiswa mampu menggunakan data geospasial dan metode analisis lokasi untuk menilai area perdagangan, membandingkan kandidat cabang, serta menyusun rekomendasi yang transparan dan menjaga privasi.

## Materi inti
Studi kasus menggabungkan data demografi, trade area, akses, kompetitor, traffic, sewa, risiko, dan estimasi penjualan. Mulai dari kriteria dan batas keputusan, kumpulkan sumber, validasi data, beri bobot, dan uji sensitivitas. Peta harus mendukung argumen, bukan menggantikan analisis.

Laporan menyebut alternatif, alasan, risiko, biaya, dan data yang masih dibutuhkan. Kunjungan lapangan dan due diligence diperlukan sebelum keputusan investasi.

## Studi kasus
Tiga lokasi memiliki profil berbeda. Buat rekomendasi dengan matriks dan peta.

## Praktikum
Tulis memo pemilihan lokasi yang memisahkan bukti, asumsi, dan rekomendasi.

## Evaluasi mandiri
1. Sebutkan sumber, tanggal, cakupan, dan keterbatasan data.
2. Jelaskan metode analisis dan asumsi.
3. Nyatakan dampak keputusan serta kebutuhan validasi lapangan.

## Catatan
Contoh peta dan angka adalah latihan. Verifikasi lisensi data, aturan privasi, dan sumber resmi sebelum digunakan untuk keputusan nyata.$lesson$, '["SIG","geocoding","catchment area","aksesibilitas","MCDA","privasi lokasi"]'::jsonb, '{"brief":"Tiga lokasi memiliki profil berbeda. Buat rekomendasi dengan matriks dan peta.","title":"Studi kasus pemilihan lokasi","discussion_questions":["Apa pertanyaan lokasi yang ingin dijawab?","Apa sumber dan keterbatasan data?","Bagaimana menguji sensitivitas dan validasi lapangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Tiga lokasi memiliki profil berbeda. Buat rekomendasi dengan matriks dan peta."},{"type":"praktikum","prompt":"Tulis memo pemilihan lokasi yang memisahkan bukti, asumsi, dan rekomendasi."}]'::jsonb, '{"title":"Lab analisis lokasi ritel","inputs":["kandidat lokasi","data demografi dan akses","kriteria keputusan"],"outputs":["peta analisis","skor lokasi","rekomendasi ekspansi"],"description":"Tulis memo pemilihan lokasi yang memisahkan bukti, asumsi, dan rekomendasi."}'::jsonb),
(16, $lesson$# Proposal ekspansi dan rekomendasi cabang

## Capaian pembelajaran
Mahasiswa mampu menggunakan data geospasial dan metode analisis lokasi untuk menilai area perdagangan, membandingkan kandidat cabang, serta menyusun rekomendasi yang transparan dan menjaga privasi.

## Materi inti
Proposal ekspansi merangkum tujuan jaringan, kandidat lokasi, analisis pasar, kelayakan, kebutuhan modal, rencana operasi, risiko, dan indikator keberhasilan. Sertakan timeline, dependensi izin, kesiapan pemasok, perekrutan, teknologi, dan pemasaran pembukaan.

Rekomendasi harus menyebut go/no-go atau syarat sebelum investasi. Tetapkan asumsi yang dapat diuji selama pilot dan kriteria penghentian. Evaluasi hasil setelah pembukaan dengan membandingkan baseline dan proyeksi.

## Studi kasus
Buat proposal ekspansi satu cabang dengan syarat go/no-go dan risiko utama.

## Praktikum
Susun presentasi ekspansi dengan peta, analisis keuangan, dan KPI 90 hari.

## Evaluasi mandiri
1. Sebutkan sumber, tanggal, cakupan, dan keterbatasan data.
2. Jelaskan metode analisis dan asumsi.
3. Nyatakan dampak keputusan serta kebutuhan validasi lapangan.

## Catatan
Contoh peta dan angka adalah latihan. Verifikasi lisensi data, aturan privasi, dan sumber resmi sebelum digunakan untuk keputusan nyata.$lesson$, '["SIG","geocoding","catchment area","aksesibilitas","MCDA","privasi lokasi"]'::jsonb, '{"brief":"Buat proposal ekspansi satu cabang dengan syarat go/no-go dan risiko utama.","title":"Proposal ekspansi dan rekomendasi cabang","discussion_questions":["Apa pertanyaan lokasi yang ingin dijawab?","Apa sumber dan keterbatasan data?","Bagaimana menguji sensitivitas dan validasi lapangan?"]}'::jsonb, '[{"type":"analisis","prompt":"Buat proposal ekspansi satu cabang dengan syarat go/no-go dan risiko utama."},{"type":"praktikum","prompt":"Susun presentasi ekspansi dengan peta, analisis keuangan, dan KPI 90 hari."}]'::jsonb, '{"title":"Lab analisis lokasi ritel","inputs":["kandidat lokasi","data demografi dan akses","kriteria keputusan"],"outputs":["peta analisis","skor lokasi","rekomendasi ekspansi"],"description":"Susun presentasi ekspansi dengan peta, analisis keuangan, dan KPI 90 hari."}'::jsonb)
) as v(chapter_number,content,key_terms,case_study,exercises,simulation) where c.document_id='fc595a21-1e25-4dc9-9455-37a396f29bd7'::uuid and c.chapter_number=v.chapter_number;
insert into public.retail_course_sources (chapter_id,source_type,title,authors,publication,publication_year,url,citation,access_note)
select c.id,s.source_type,s.title,s.authors,s.publication,s.publication_year,s.url,s.citation,s.access_note from public.retail_course_chapters c cross join (values
('website','QGIS Documentation','QGIS Project','QGIS',2025,'https://docs.qgis.org/','QGIS Project. QGIS Documentation.','Official documentation for GIS concepts and workflows.'),
('government','Badan Pusat Statistik — Statistical Publications','Badan Pusat Statistik','BPS Republik Indonesia',2025,'https://www.bps.go.id/','Badan Pusat Statistik. Statistical publications and regional statistics.','Official Indonesian demographic and regional statistical source; select appropriate publication year.')
) s(source_type,title,authors,publication,publication_year,url,citation,access_note) where c.document_id='fc595a21-1e25-4dc9-9455-37a396f29bd7'::uuid and not exists(select 1 from public.retail_course_sources x where x.chapter_id=c.id and x.title=s.title);
update public.retail_learning_assessments set title='Evaluasi Kompetensi: Analisis Lokasi Ritel',questions='[{"id":"q1","prompt":"Apa fungsi SIG dalam analisis lokasi ritel?","options":[{"id":"a","label":"Mengelola dan menganalisis data berbasis lokasi untuk keputusan","correct":true,"explanation":"SIG menghubungkan data spasial dengan pertanyaan bisnis."},{"id":"b","label":"Menggantikan seluruh validasi lapangan","correct":false,"explanation":"Peta tetap memerlukan verifikasi."},{"id":"c","label":"Menentukan laba tanpa data keuangan","correct":false,"explanation":"SIG hanya salah satu masukan keputusan."}]},{"id":"q2","prompt":"Mengapa metadata geospasial penting?","options":[{"id":"a","label":"Menjelaskan sumber, tanggal, cakupan, skala, dan keterbatasan data","correct":true,"explanation":"Metadata membantu menilai kelayakan dan replikasi."},{"id":"b","label":"Membuat data selalu akurat","correct":false,"explanation":"Metadata tidak memperbaiki kesalahan sumber."},{"id":"c","label":"Menghapus kebutuhan lisensi","correct":false,"explanation":"Hak penggunaan tetap harus diperiksa."}]},{"id":"q3","prompt":"Mengapa radius lurus tidak selalu mewakili catchment area?","options":[{"id":"a","label":"Hambatan jalan, sungai, akses, moda, dan waktu tempuh memengaruhi perjalanan","correct":true,"explanation":"Jaringan dan hambatan membuat jarak aktual berbeda."},{"id":"b","label":"Semua pelanggan berjalan dalam garis lurus","correct":false,"explanation":"Perjalanan mengikuti jaringan dan kondisi nyata."},{"id":"c","label":"Jarak tidak pernah memengaruhi kunjungan","correct":false,"explanation":"Jarak dan waktu dapat memengaruhi pilihan toko."}]},{"id":"q4","prompt":"Apa tujuan multi-criteria analysis dalam site selection?","options":[{"id":"a","label":"Membandingkan lokasi dengan kriteria dan bobot yang transparan","correct":true,"explanation":"MCDA membantu menyusun keputusan yang dapat dijelaskan."},{"id":"b","label":"Menghilangkan seluruh ketidakpastian","correct":false,"explanation":"Analisis tetap bergantung pada asumsi dan data."},{"id":"c","label":"Memilih lokasi dengan skor tertinggi tanpa validasi","correct":false,"explanation":"Validasi dan uji sensitivitas tetap diperlukan."}]},{"id":"q5","prompt":"Bagaimana menjaga privasi dalam pemetaan pelanggan?","options":[{"id":"a","label":"Gunakan agregasi, minimisasi data, akses terbatas, dan dasar pemrosesan yang sah","correct":true,"explanation":"Lokasi individu dapat sensitif dan perlu perlindungan."},{"id":"b","label":"Tampilkan alamat rumah setiap pelanggan","correct":false,"explanation":"Ini membuka risiko identifikasi dan penyalahgunaan."},{"id":"c","label":"Bagikan data lokasi ke semua mitra","correct":false,"explanation":"Pembagian data harus dibatasi dan sah."}]}]'::jsonb,passing_score=70,updated_at=now() where document_id='fc595a21-1e25-4dc9-9455-37a396f29bd7'::uuid;