-- ORBITRA teaching draft: Semester 2 Manajemen SDM (16 chapters).
-- Academic and labor-law review required before publication.
update public.retail_course_chapters c set content=v.content,key_terms=v.key_terms,case_study=v.case_study,exercises=v.exercises,simulation=v.simulation,publication_status='review',updated_at=now() from (values
(1, $lesson$# Peran SDM dalam keunggulan ritel

## Capaian pembelajaran
Mahasiswa mampu merancang praktik SDM ritel yang adil, produktif, aman, dan selaras dengan kebutuhan operasional serta ketentuan ketenagakerjaan.

## Materi inti
SDM memengaruhi pengalaman pelanggan, akurasi transaksi, ketersediaan produk, keselamatan, dan produktivitas. Strategi SDM harus selaras dengan format toko, jam operasi, kanal, dan kebutuhan pelanggan. Pekerja bukan hanya biaya; kompetensi, pengetahuan produk, komunikasi, dan perilaku layanan dapat menjadi sumber keunggulan.

Analisis kebutuhan SDM mencakup jumlah, keterampilan, waktu, dan lokasi. Ukur dampak melalui produktivitas, layanan, absensi, turnover, dan keselamatan. Keputusan harus memperhatikan hukum ketenagakerjaan dan perlakuan adil.

## Studi kasus
Toko memiliki omzet tinggi tetapi turnover staf meningkat. Identifikasi hubungan antara desain kerja, layanan, dan retensi.

## Praktikum
Buat peta kontribusi setiap fungsi SDM terhadap KPI toko.

## Evaluasi mandiri
1. Jelaskan kebutuhan organisasi dan dampaknya pada pekerja.
2. Tentukan bukti, pemilik proses, dan indikator.
3. Periksa keadilan, keselamatan, privasi, dan kepatuhan.

## Catatan
Ketentuan ketenagakerjaan harus diverifikasi melalui sumber resmi terbaru dan penasihat berwenang sebelum diterapkan.$lesson$, '["workforce planning","kompetensi","kinerja","engagement","keselamatan","retensi"]'::jsonb, '{"brief":"Toko memiliki omzet tinggi tetapi turnover staf meningkat. Identifikasi hubungan antara desain kerja, layanan, dan retensi.","title":"Peran SDM dalam keunggulan ritel","discussion_questions":["Apa masalah SDM dan siapa yang terdampak?","Data dan ketentuan apa yang perlu diperiksa?","Bagaimana mengukur perbaikan secara adil?"]}'::jsonb, '[{"type":"analisis","prompt":"Toko memiliki omzet tinggi tetapi turnover staf meningkat. Identifikasi hubungan antara desain kerja, layanan, dan retensi."},{"type":"praktikum","prompt":"Buat peta kontribusi setiap fungsi SDM terhadap KPI toko."}]'::jsonb, '{"title":"Lab manajemen SDM ritel","inputs":["kebutuhan tenaga kerja","kompetensi","pola trafik dan risiko"],"outputs":["rencana SDM","indikator kinerja","tindakan pengembangan"],"description":"Buat peta kontribusi setiap fungsi SDM terhadap KPI toko."}'::jsonb),
(2, $lesson$# Desain organisasi dan analisis jabatan

## Capaian pembelajaran
Mahasiswa mampu merancang praktik SDM ritel yang adil, produktif, aman, dan selaras dengan kebutuhan operasional serta ketentuan ketenagakerjaan.

## Materi inti
Struktur organisasi menetapkan peran, tanggung jawab, kewenangan, dan jalur koordinasi. Analisis jabatan mengidentifikasi tugas, tanggung jawab, kompetensi, kondisi kerja, dan indikator keberhasilan. Deskripsi jabatan menjelaskan pekerjaan; spesifikasi jabatan menjelaskan persyaratan kompetensi.

Gunakan RACI untuk proses lintas fungsi dan hindari tumpang tindih keputusan. Pisahkan tugas kas, stok, pembelian, dan persetujuan bila diperlukan untuk kontrol. Struktur harus dapat berkembang saat jumlah cabang dan kompleksitas operasi bertambah.

## Studi kasus
Dua supervisor saling melempar tanggung jawab penerimaan barang. Susun job description dan RACI.

## Praktikum
Buat bagan organisasi toko dan analisis jabatan untuk lima peran.

## Evaluasi mandiri
1. Jelaskan kebutuhan organisasi dan dampaknya pada pekerja.
2. Tentukan bukti, pemilik proses, dan indikator.
3. Periksa keadilan, keselamatan, privasi, dan kepatuhan.

## Catatan
Ketentuan ketenagakerjaan harus diverifikasi melalui sumber resmi terbaru dan penasihat berwenang sebelum diterapkan.$lesson$, '["workforce planning","kompetensi","kinerja","engagement","keselamatan","retensi"]'::jsonb, '{"brief":"Dua supervisor saling melempar tanggung jawab penerimaan barang. Susun job description dan RACI.","title":"Desain organisasi dan analisis jabatan","discussion_questions":["Apa masalah SDM dan siapa yang terdampak?","Data dan ketentuan apa yang perlu diperiksa?","Bagaimana mengukur perbaikan secara adil?"]}'::jsonb, '[{"type":"analisis","prompt":"Dua supervisor saling melempar tanggung jawab penerimaan barang. Susun job description dan RACI."},{"type":"praktikum","prompt":"Buat bagan organisasi toko dan analisis jabatan untuk lima peran."}]'::jsonb, '{"title":"Lab manajemen SDM ritel","inputs":["kebutuhan tenaga kerja","kompetensi","pola trafik dan risiko"],"outputs":["rencana SDM","indikator kinerja","tindakan pengembangan"],"description":"Buat bagan organisasi toko dan analisis jabatan untuk lima peran."}'::jsonb),
(3, $lesson$# Perencanaan kebutuhan tenaga kerja

## Capaian pembelajaran
Mahasiswa mampu merancang praktik SDM ritel yang adil, produktif, aman, dan selaras dengan kebutuhan operasional serta ketentuan ketenagakerjaan.

## Materi inti
Workforce planning memperkirakan kebutuhan staf berdasarkan trafik, transaksi, jam operasi, tugas, kompetensi, dan standar layanan. Jangan hanya menggunakan jumlah pegawai saat ini sebagai patokan. Perkirakan beban kerja per interval waktu dan pertimbangkan cuti, pelatihan, absensi, serta puncak musiman.

Gunakan skenario permintaan dan aturan ketenagakerjaan untuk merancang kapasitas. Rencana harus seimbang antara biaya, kelelahan, keselamatan, dan kualitas layanan. Tinjau kembali setelah perubahan pola kunjungan.

## Studi kasus
Toko kelebihan staf pagi tetapi antrean sore. Buat rencana kebutuhan per jam.

## Praktikum
Hitung kebutuhan tenaga kerja dari volume transaksi dan standar waktu layanan.

## Evaluasi mandiri
1. Jelaskan kebutuhan organisasi dan dampaknya pada pekerja.
2. Tentukan bukti, pemilik proses, dan indikator.
3. Periksa keadilan, keselamatan, privasi, dan kepatuhan.

## Catatan
Ketentuan ketenagakerjaan harus diverifikasi melalui sumber resmi terbaru dan penasihat berwenang sebelum diterapkan.$lesson$, '["workforce planning","kompetensi","kinerja","engagement","keselamatan","retensi"]'::jsonb, '{"brief":"Toko kelebihan staf pagi tetapi antrean sore. Buat rencana kebutuhan per jam.","title":"Perencanaan kebutuhan tenaga kerja","discussion_questions":["Apa masalah SDM dan siapa yang terdampak?","Data dan ketentuan apa yang perlu diperiksa?","Bagaimana mengukur perbaikan secara adil?"]}'::jsonb, '[{"type":"analisis","prompt":"Toko kelebihan staf pagi tetapi antrean sore. Buat rencana kebutuhan per jam."},{"type":"praktikum","prompt":"Hitung kebutuhan tenaga kerja dari volume transaksi dan standar waktu layanan."}]'::jsonb, '{"title":"Lab manajemen SDM ritel","inputs":["kebutuhan tenaga kerja","kompetensi","pola trafik dan risiko"],"outputs":["rencana SDM","indikator kinerja","tindakan pengembangan"],"description":"Hitung kebutuhan tenaga kerja dari volume transaksi dan standar waktu layanan."}'::jsonb),
(4, $lesson$# Rekrutmen, seleksi, dan onboarding

## Capaian pembelajaran
Mahasiswa mampu merancang praktik SDM ritel yang adil, produktif, aman, dan selaras dengan kebutuhan operasional serta ketentuan ketenagakerjaan.

## Materi inti
Rekrutmen menarik kandidat yang sesuai kebutuhan jabatan; seleksi menilai kompetensi secara adil; onboarding membantu karyawan memahami peran, budaya, SOP, keselamatan, dan target. Gunakan kriteria berbasis pekerjaan, pertanyaan terstruktur, dan rubrik yang konsisten.

Hindari diskriminasi dan pertanyaan yang tidak relevan. Periksa referensi sesuai aturan dan persetujuan. Onboarding perlu jadwal, mentor, materi, praktik, dan evaluasi masa awal. Catat hasil secara aman dan batasi akses data kandidat.

## Studi kasus
Kasir baru melakukan kesalahan karena tidak memahami prosedur retur. Perbaiki onboarding.

## Praktikum
Buat scorecard seleksi kasir dan rencana onboarding 14 hari.

## Evaluasi mandiri
1. Jelaskan kebutuhan organisasi dan dampaknya pada pekerja.
2. Tentukan bukti, pemilik proses, dan indikator.
3. Periksa keadilan, keselamatan, privasi, dan kepatuhan.

## Catatan
Ketentuan ketenagakerjaan harus diverifikasi melalui sumber resmi terbaru dan penasihat berwenang sebelum diterapkan.$lesson$, '["workforce planning","kompetensi","kinerja","engagement","keselamatan","retensi"]'::jsonb, '{"brief":"Kasir baru melakukan kesalahan karena tidak memahami prosedur retur. Perbaiki onboarding.","title":"Rekrutmen, seleksi, dan onboarding","discussion_questions":["Apa masalah SDM dan siapa yang terdampak?","Data dan ketentuan apa yang perlu diperiksa?","Bagaimana mengukur perbaikan secara adil?"]}'::jsonb, '[{"type":"analisis","prompt":"Kasir baru melakukan kesalahan karena tidak memahami prosedur retur. Perbaiki onboarding."},{"type":"praktikum","prompt":"Buat scorecard seleksi kasir dan rencana onboarding 14 hari."}]'::jsonb, '{"title":"Lab manajemen SDM ritel","inputs":["kebutuhan tenaga kerja","kompetensi","pola trafik dan risiko"],"outputs":["rencana SDM","indikator kinerja","tindakan pengembangan"],"description":"Buat scorecard seleksi kasir dan rencana onboarding 14 hari."}'::jsonb),
(5, $lesson$# Pelatihan, coaching, dan pengembangan

## Capaian pembelajaran
Mahasiswa mampu merancang praktik SDM ritel yang adil, produktif, aman, dan selaras dengan kebutuhan operasional serta ketentuan ketenagakerjaan.

## Materi inti
Pelatihan menutup kesenjangan kompetensi melalui tujuan belajar, materi, praktik, umpan balik, dan evaluasi. Analisis kebutuhan pelatihan berdasarkan tugas, insiden, KPI, perubahan produk, dan umpan balik pelanggan. Coaching membantu karyawan menerapkan keterampilan pada pekerjaan; mentoring mendukung perkembangan jangka panjang.

Ukur hasil pelatihan dari perubahan perilaku dan kinerja, bukan hanya kehadiran. Gunakan demonstrasi, role-play, observasi, checklist kompetensi, dan tindak lanjut supervisor.

## Studi kasus
Staf memahami teori produk tetapi kesulitan menjelaskan manfaat kepada pelanggan. Rancang coaching.

## Praktikum
Buat matriks kompetensi dan rencana pelatihan untuk kasir serta pramuniaga.

## Evaluasi mandiri
1. Jelaskan kebutuhan organisasi dan dampaknya pada pekerja.
2. Tentukan bukti, pemilik proses, dan indikator.
3. Periksa keadilan, keselamatan, privasi, dan kepatuhan.

## Catatan
Ketentuan ketenagakerjaan harus diverifikasi melalui sumber resmi terbaru dan penasihat berwenang sebelum diterapkan.$lesson$, '["workforce planning","kompetensi","kinerja","engagement","keselamatan","retensi"]'::jsonb, '{"brief":"Staf memahami teori produk tetapi kesulitan menjelaskan manfaat kepada pelanggan. Rancang coaching.","title":"Pelatihan, coaching, dan pengembangan","discussion_questions":["Apa masalah SDM dan siapa yang terdampak?","Data dan ketentuan apa yang perlu diperiksa?","Bagaimana mengukur perbaikan secara adil?"]}'::jsonb, '[{"type":"analisis","prompt":"Staf memahami teori produk tetapi kesulitan menjelaskan manfaat kepada pelanggan. Rancang coaching."},{"type":"praktikum","prompt":"Buat matriks kompetensi dan rencana pelatihan untuk kasir serta pramuniaga."}]'::jsonb, '{"title":"Lab manajemen SDM ritel","inputs":["kebutuhan tenaga kerja","kompetensi","pola trafik dan risiko"],"outputs":["rencana SDM","indikator kinerja","tindakan pengembangan"],"description":"Buat matriks kompetensi dan rencana pelatihan untuk kasir serta pramuniaga."}'::jsonb),
(6, $lesson$# Kinerja, KPI, dan penilaian kompetensi

## Capaian pembelajaran
Mahasiswa mampu merancang praktik SDM ritel yang adil, produktif, aman, dan selaras dengan kebutuhan operasional serta ketentuan ketenagakerjaan.

## Materi inti
Manajemen kinerja menghubungkan sasaran organisasi, tim, dan individu. KPI harus terdefinisi, terukur, dapat dipengaruhi, dan memiliki sumber data. Penilaian kompetensi menilai pengetahuan, keterampilan, dan perilaku yang relevan dengan jabatan.

Gunakan percakapan berkala, bukti perilaku, dan rencana pengembangan. Hindari bias halo, recency, dan standar yang tidak konsisten. Jangan menilai karyawan hanya dari omzet jika kualitas layanan, keselamatan, dan kepatuhan juga penting.

## Studi kasus
Karyawan dengan omzet tinggi sering melanggar SOP. Susun penilaian yang seimbang.

## Praktikum
Buat scorecard kinerja untuk kasir dengan KPI hasil dan perilaku.

## Evaluasi mandiri
1. Jelaskan kebutuhan organisasi dan dampaknya pada pekerja.
2. Tentukan bukti, pemilik proses, dan indikator.
3. Periksa keadilan, keselamatan, privasi, dan kepatuhan.

## Catatan
Ketentuan ketenagakerjaan harus diverifikasi melalui sumber resmi terbaru dan penasihat berwenang sebelum diterapkan.$lesson$, '["workforce planning","kompetensi","kinerja","engagement","keselamatan","retensi"]'::jsonb, '{"brief":"Karyawan dengan omzet tinggi sering melanggar SOP. Susun penilaian yang seimbang.","title":"Kinerja, KPI, dan penilaian kompetensi","discussion_questions":["Apa masalah SDM dan siapa yang terdampak?","Data dan ketentuan apa yang perlu diperiksa?","Bagaimana mengukur perbaikan secara adil?"]}'::jsonb, '[{"type":"analisis","prompt":"Karyawan dengan omzet tinggi sering melanggar SOP. Susun penilaian yang seimbang."},{"type":"praktikum","prompt":"Buat scorecard kinerja untuk kasir dengan KPI hasil dan perilaku."}]'::jsonb, '{"title":"Lab manajemen SDM ritel","inputs":["kebutuhan tenaga kerja","kompetensi","pola trafik dan risiko"],"outputs":["rencana SDM","indikator kinerja","tindakan pengembangan"],"description":"Buat scorecard kinerja untuk kasir dengan KPI hasil dan perilaku."}'::jsonb),
(7, $lesson$# Kompensasi, insentif, dan benefit

## Capaian pembelajaran
Mahasiswa mampu merancang praktik SDM ritel yang adil, produktif, aman, dan selaras dengan kebutuhan operasional serta ketentuan ketenagakerjaan.

## Materi inti
Kompensasi mencakup upah tetap, variabel, insentif, dan benefit sesuai aturan. Sistem harus adil, transparan, kompetitif, dan mendukung perilaku yang diinginkan. Insentif yang hanya mengejar omzet dapat mendorong diskon berlebihan, manipulasi, atau layanan buruk.

Rancang ukuran gabungan seperti penjualan, margin, kepuasan, kepatuhan, dan kerja tim. Jelaskan syarat, perhitungan, periode, dan proses keberatan. Pastikan struktur sesuai ketentuan upah, jam kerja, dan benefit yang berlaku.

## Studi kasus
Bonus hanya berbasis transaksi membuat staf menekan pelanggan. Perbaiki skema insentif.

## Praktikum
Simulasikan skema bonus berbobot omzet, margin, layanan, dan kepatuhan.

## Evaluasi mandiri
1. Jelaskan kebutuhan organisasi dan dampaknya pada pekerja.
2. Tentukan bukti, pemilik proses, dan indikator.
3. Periksa keadilan, keselamatan, privasi, dan kepatuhan.

## Catatan
Ketentuan ketenagakerjaan harus diverifikasi melalui sumber resmi terbaru dan penasihat berwenang sebelum diterapkan.$lesson$, '["workforce planning","kompetensi","kinerja","engagement","keselamatan","retensi"]'::jsonb, '{"brief":"Bonus hanya berbasis transaksi membuat staf menekan pelanggan. Perbaiki skema insentif.","title":"Kompensasi, insentif, dan benefit","discussion_questions":["Apa masalah SDM dan siapa yang terdampak?","Data dan ketentuan apa yang perlu diperiksa?","Bagaimana mengukur perbaikan secara adil?"]}'::jsonb, '[{"type":"analisis","prompt":"Bonus hanya berbasis transaksi membuat staf menekan pelanggan. Perbaiki skema insentif."},{"type":"praktikum","prompt":"Simulasikan skema bonus berbobot omzet, margin, layanan, dan kepatuhan."}]'::jsonb, '{"title":"Lab manajemen SDM ritel","inputs":["kebutuhan tenaga kerja","kompetensi","pola trafik dan risiko"],"outputs":["rencana SDM","indikator kinerja","tindakan pengembangan"],"description":"Simulasikan skema bonus berbobot omzet, margin, layanan, dan kepatuhan."}'::jsonb),
(8, $lesson$# Motivasi, budaya, dan engagement

## Capaian pembelajaran
Mahasiswa mampu merancang praktik SDM ritel yang adil, produktif, aman, dan selaras dengan kebutuhan operasional serta ketentuan ketenagakerjaan.

## Materi inti
Motivasi dipengaruhi tujuan, keadilan, otonomi, kompetensi, pengakuan, hubungan, dan kondisi kerja. Engagement tercermin pada keterlibatan dan komitmen, tetapi tidak dapat dipaksakan melalui slogan. Budaya organisasi terbentuk dari perilaku pimpinan, kebijakan, sistem penghargaan, dan kebiasaan sehari-hari.

Ukur engagement melalui survei yang aman, percakapan, absensi, turnover, dan masukan. Tindak lanjuti temuan dengan transparan. Hindari mengumpulkan pendapat karyawan tanpa rencana tindakan atau membalas kritik.

## Studi kasus
Staf enggan menyampaikan masalah karena takut dimarahi. Rancang perbaikan budaya speak-up.

## Praktikum
Buat pulse survey singkat dan rencana tindak lanjut untuk tim toko.

## Evaluasi mandiri
1. Jelaskan kebutuhan organisasi dan dampaknya pada pekerja.
2. Tentukan bukti, pemilik proses, dan indikator.
3. Periksa keadilan, keselamatan, privasi, dan kepatuhan.

## Catatan
Ketentuan ketenagakerjaan harus diverifikasi melalui sumber resmi terbaru dan penasihat berwenang sebelum diterapkan.$lesson$, '["workforce planning","kompetensi","kinerja","engagement","keselamatan","retensi"]'::jsonb, '{"brief":"Staf enggan menyampaikan masalah karena takut dimarahi. Rancang perbaikan budaya speak-up.","title":"Motivasi, budaya, dan engagement","discussion_questions":["Apa masalah SDM dan siapa yang terdampak?","Data dan ketentuan apa yang perlu diperiksa?","Bagaimana mengukur perbaikan secara adil?"]}'::jsonb, '[{"type":"analisis","prompt":"Staf enggan menyampaikan masalah karena takut dimarahi. Rancang perbaikan budaya speak-up."},{"type":"praktikum","prompt":"Buat pulse survey singkat dan rencana tindak lanjut untuk tim toko."}]'::jsonb, '{"title":"Lab manajemen SDM ritel","inputs":["kebutuhan tenaga kerja","kompetensi","pola trafik dan risiko"],"outputs":["rencana SDM","indikator kinerja","tindakan pengembangan"],"description":"Buat pulse survey singkat dan rencana tindak lanjut untuk tim toko."}'::jsonb),
(9, $lesson$# Kepemimpinan tim dan delegasi

## Capaian pembelajaran
Mahasiswa mampu merancang praktik SDM ritel yang adil, produktif, aman, dan selaras dengan kebutuhan operasional serta ketentuan ketenagakerjaan.

## Materi inti
Pemimpin mengarahkan prioritas, memberi teladan, membangun kepercayaan, dan mengembangkan kemampuan tim. Delegasi menetapkan hasil yang diharapkan, kewenangan, sumber daya, batas keputusan, dan waktu pemeriksaan. Delegasi bukan sekadar memindahkan tugas tanpa dukungan.

Gaya kepemimpinan disesuaikan dengan kompetensi dan risiko. Instruksi langsung diperlukan untuk tugas keselamatan; coaching dan partisipasi membantu pengembangan. Umpan balik harus spesifik pada perilaku dan dampak, bukan menyerang pribadi.

## Studi kasus
Supervisor selalu mengambil alih tugas sehingga tim tidak berkembang. Buat rencana delegasi.

## Praktikum
Rancang matriks delegasi dan coaching untuk tim toko.

## Evaluasi mandiri
1. Jelaskan kebutuhan organisasi dan dampaknya pada pekerja.
2. Tentukan bukti, pemilik proses, dan indikator.
3. Periksa keadilan, keselamatan, privasi, dan kepatuhan.

## Catatan
Ketentuan ketenagakerjaan harus diverifikasi melalui sumber resmi terbaru dan penasihat berwenang sebelum diterapkan.$lesson$, '["workforce planning","kompetensi","kinerja","engagement","keselamatan","retensi"]'::jsonb, '{"brief":"Supervisor selalu mengambil alih tugas sehingga tim tidak berkembang. Buat rencana delegasi.","title":"Kepemimpinan tim dan delegasi","discussion_questions":["Apa masalah SDM dan siapa yang terdampak?","Data dan ketentuan apa yang perlu diperiksa?","Bagaimana mengukur perbaikan secara adil?"]}'::jsonb, '[{"type":"analisis","prompt":"Supervisor selalu mengambil alih tugas sehingga tim tidak berkembang. Buat rencana delegasi."},{"type":"praktikum","prompt":"Rancang matriks delegasi dan coaching untuk tim toko."}]'::jsonb, '{"title":"Lab manajemen SDM ritel","inputs":["kebutuhan tenaga kerja","kompetensi","pola trafik dan risiko"],"outputs":["rencana SDM","indikator kinerja","tindakan pengembangan"],"description":"Rancang matriks delegasi dan coaching untuk tim toko."}'::jsonb),
(10, $lesson$# Penjadwalan shift dan produktivitas

## Capaian pembelajaran
Mahasiswa mampu merancang praktik SDM ritel yang adil, produktif, aman, dan selaras dengan kebutuhan operasional serta ketentuan ketenagakerjaan.

## Materi inti
Penjadwalan menghubungkan kebutuhan layanan dengan ketersediaan tenaga kerja, kompetensi, jam kerja, istirahat, dan aturan. Gunakan pola trafik dan transaksi per interval, bukan perkiraan kasar. Pastikan keterampilan penting tersedia di setiap shift dan jadwal diumumkan sesuai kebijakan.

Produktivitas tidak boleh diukur hanya dari transaksi per jam. Pertimbangkan waktu tunggu, kesalahan, keselamatan, kebersihan, dan beban kerja. Pantau lembur, perubahan jadwal, absensi, dan keadilan pembagian shift.

## Studi kasus
Jadwal tidak mencakup staf terlatih saat jam sibuk. Buat roster yang seimbang.

## Praktikum
Susun roster mingguan berdasarkan traffic dan kompetensi.

## Evaluasi mandiri
1. Jelaskan kebutuhan organisasi dan dampaknya pada pekerja.
2. Tentukan bukti, pemilik proses, dan indikator.
3. Periksa keadilan, keselamatan, privasi, dan kepatuhan.

## Catatan
Ketentuan ketenagakerjaan harus diverifikasi melalui sumber resmi terbaru dan penasihat berwenang sebelum diterapkan.$lesson$, '["workforce planning","kompetensi","kinerja","engagement","keselamatan","retensi"]'::jsonb, '{"brief":"Jadwal tidak mencakup staf terlatih saat jam sibuk. Buat roster yang seimbang.","title":"Penjadwalan shift dan produktivitas","discussion_questions":["Apa masalah SDM dan siapa yang terdampak?","Data dan ketentuan apa yang perlu diperiksa?","Bagaimana mengukur perbaikan secara adil?"]}'::jsonb, '[{"type":"analisis","prompt":"Jadwal tidak mencakup staf terlatih saat jam sibuk. Buat roster yang seimbang."},{"type":"praktikum","prompt":"Susun roster mingguan berdasarkan traffic dan kompetensi."}]'::jsonb, '{"title":"Lab manajemen SDM ritel","inputs":["kebutuhan tenaga kerja","kompetensi","pola trafik dan risiko"],"outputs":["rencana SDM","indikator kinerja","tindakan pengembangan"],"description":"Susun roster mingguan berdasarkan traffic dan kompetensi."}'::jsonb),
(11, $lesson$# Komunikasi, konflik, dan disiplin

## Capaian pembelajaran
Mahasiswa mampu merancang praktik SDM ritel yang adil, produktif, aman, dan selaras dengan kebutuhan operasional serta ketentuan ketenagakerjaan.

## Materi inti
Konflik dapat timbul dari beban kerja, jadwal, pembagian tugas, komunikasi, atau persepsi keadilan. Tangani dengan mendengar pihak terkait, mengumpulkan fakta, memisahkan isu dari pribadi, dan menyepakati langkah. Dokumentasikan sesuai kebutuhan dan jaga kerahasiaan.

Disiplin harus konsisten, proporsional, dan mengikuti kebijakan serta hukum. Beri kesempatan klarifikasi dan gunakan proses yang adil. Komunikasi pimpinan perlu menjelaskan standar, bukti, konsekuensi, dan dukungan perbaikan.

## Studi kasus
Dua staf berselisih soal pembagian shift dan saling menuduh. Rancang mediasi awal.

## Praktikum
Buat prosedur eskalasi konflik dan template catatan coaching.

## Evaluasi mandiri
1. Jelaskan kebutuhan organisasi dan dampaknya pada pekerja.
2. Tentukan bukti, pemilik proses, dan indikator.
3. Periksa keadilan, keselamatan, privasi, dan kepatuhan.

## Catatan
Ketentuan ketenagakerjaan harus diverifikasi melalui sumber resmi terbaru dan penasihat berwenang sebelum diterapkan.$lesson$, '["workforce planning","kompetensi","kinerja","engagement","keselamatan","retensi"]'::jsonb, '{"brief":"Dua staf berselisih soal pembagian shift dan saling menuduh. Rancang mediasi awal.","title":"Komunikasi, konflik, dan disiplin","discussion_questions":["Apa masalah SDM dan siapa yang terdampak?","Data dan ketentuan apa yang perlu diperiksa?","Bagaimana mengukur perbaikan secara adil?"]}'::jsonb, '[{"type":"analisis","prompt":"Dua staf berselisih soal pembagian shift dan saling menuduh. Rancang mediasi awal."},{"type":"praktikum","prompt":"Buat prosedur eskalasi konflik dan template catatan coaching."}]'::jsonb, '{"title":"Lab manajemen SDM ritel","inputs":["kebutuhan tenaga kerja","kompetensi","pola trafik dan risiko"],"outputs":["rencana SDM","indikator kinerja","tindakan pengembangan"],"description":"Buat prosedur eskalasi konflik dan template catatan coaching."}'::jsonb),
(12, $lesson$# Keselamatan, kesehatan, dan kesejahteraan

## Capaian pembelajaran
Mahasiswa mampu merancang praktik SDM ritel yang adil, produktif, aman, dan selaras dengan kebutuhan operasional serta ketentuan ketenagakerjaan.

## Materi inti
Kesehatan dan keselamatan kerja mencakup identifikasi bahaya, pengendalian risiko, pelatihan, pelaporan, dan kesiapsiagaan. Risiko toko meliputi terpeleset, ergonomi, pengangkatan barang, listrik, kebakaran, bahan kimia, dan kelelahan. Gunakan hierarki pengendalian dan APD yang sesuai.

Kesejahteraan juga terkait beban kerja, istirahat, dukungan psikososial, dan lingkungan bebas pelecehan. Laporkan insiden dan near miss tanpa budaya menyalahkan. Tindakan harus mengikuti aturan dan petugas kompeten.

## Studi kasus
Staf mengalami cedera saat mengangkat barang berat. Evaluasi kontrol dan pelatihan.

## Praktikum
Buat risk assessment area gudang dan rencana pencegahan.

## Evaluasi mandiri
1. Jelaskan kebutuhan organisasi dan dampaknya pada pekerja.
2. Tentukan bukti, pemilik proses, dan indikator.
3. Periksa keadilan, keselamatan, privasi, dan kepatuhan.

## Catatan
Ketentuan ketenagakerjaan harus diverifikasi melalui sumber resmi terbaru dan penasihat berwenang sebelum diterapkan.$lesson$, '["workforce planning","kompetensi","kinerja","engagement","keselamatan","retensi"]'::jsonb, '{"brief":"Staf mengalami cedera saat mengangkat barang berat. Evaluasi kontrol dan pelatihan.","title":"Keselamatan, kesehatan, dan kesejahteraan","discussion_questions":["Apa masalah SDM dan siapa yang terdampak?","Data dan ketentuan apa yang perlu diperiksa?","Bagaimana mengukur perbaikan secara adil?"]}'::jsonb, '[{"type":"analisis","prompt":"Staf mengalami cedera saat mengangkat barang berat. Evaluasi kontrol dan pelatihan."},{"type":"praktikum","prompt":"Buat risk assessment area gudang dan rencana pencegahan."}]'::jsonb, '{"title":"Lab manajemen SDM ritel","inputs":["kebutuhan tenaga kerja","kompetensi","pola trafik dan risiko"],"outputs":["rencana SDM","indikator kinerja","tindakan pengembangan"],"description":"Buat risk assessment area gudang dan rencana pencegahan."}'::jsonb),
(13, $lesson$# Hubungan kerja dan kepatuhan ketenagakerjaan

## Capaian pembelajaran
Mahasiswa mampu merancang praktik SDM ritel yang adil, produktif, aman, dan selaras dengan kebutuhan operasional serta ketentuan ketenagakerjaan.

## Materi inti
Hubungan kerja mengatur hak, kewajiban, jam kerja, upah, cuti, keselamatan, disiplin, dan penyelesaian perselisihan. Organisasi perlu menyimpan dokumen kerja secara aman, memastikan kebijakan dipahami, dan memperbarui prosedur ketika regulasi berubah.

Di Indonesia, verifikasi ketentuan melalui sumber resmi pemerintah dan penasihat yang berwenang; aturan dapat berubah dan penerapannya bergantung pada situasi. Jangan menggunakan template kontrak atau kebijakan tanpa peninjauan. Perlakukan pekerja secara adil dan lindungi data personal.

## Studi kasus
Jadwal kerja tidak sesuai ketentuan istirahat. Buat daftar pemeriksaan kepatuhan dan eskalasi.

## Praktikum
Susun checklist audit administrasi ketenagakerjaan tanpa menggantikan nasihat hukum.

## Evaluasi mandiri
1. Jelaskan kebutuhan organisasi dan dampaknya pada pekerja.
2. Tentukan bukti, pemilik proses, dan indikator.
3. Periksa keadilan, keselamatan, privasi, dan kepatuhan.

## Catatan
Ketentuan ketenagakerjaan harus diverifikasi melalui sumber resmi terbaru dan penasihat berwenang sebelum diterapkan.$lesson$, '["workforce planning","kompetensi","kinerja","engagement","keselamatan","retensi"]'::jsonb, '{"brief":"Jadwal kerja tidak sesuai ketentuan istirahat. Buat daftar pemeriksaan kepatuhan dan eskalasi.","title":"Hubungan kerja dan kepatuhan ketenagakerjaan","discussion_questions":["Apa masalah SDM dan siapa yang terdampak?","Data dan ketentuan apa yang perlu diperiksa?","Bagaimana mengukur perbaikan secara adil?"]}'::jsonb, '[{"type":"analisis","prompt":"Jadwal kerja tidak sesuai ketentuan istirahat. Buat daftar pemeriksaan kepatuhan dan eskalasi."},{"type":"praktikum","prompt":"Susun checklist audit administrasi ketenagakerjaan tanpa menggantikan nasihat hukum."}]'::jsonb, '{"title":"Lab manajemen SDM ritel","inputs":["kebutuhan tenaga kerja","kompetensi","pola trafik dan risiko"],"outputs":["rencana SDM","indikator kinerja","tindakan pengembangan"],"description":"Susun checklist audit administrasi ketenagakerjaan tanpa menggantikan nasihat hukum."}'::jsonb),
(14, $lesson$# Perencanaan karier dan personal branding

## Capaian pembelajaran
Mahasiswa mampu merancang praktik SDM ritel yang adil, produktif, aman, dan selaras dengan kebutuhan operasional serta ketentuan ketenagakerjaan.

## Materi inti
Perencanaan karier menghubungkan minat, kompetensi, pengalaman, nilai, dan peluang peran. Jalur karier ritel dapat bergerak dari staf toko ke supervisor, kepala toko, area manager, merchandising, pembelian, CRM, atau analitik. Karyawan perlu bukti kompetensi, hasil, dan pembelajaran.

Personal branding profesional dibangun melalui portofolio, komunikasi, integritas, dan kontribusi nyata. Rencana pengembangan sebaiknya memiliki tujuan, mentor, proyek, pelatihan, dan jadwal evaluasi. Hindari klaim kompetensi yang tidak dapat dibuktikan.

## Studi kasus
Staf ingin menjadi supervisor tetapi belum menguasai coaching dan kontrol stok. Buat rencana pengembangan.

## Praktikum
Buat IDP 6 bulan dengan kompetensi, proyek, mentor, dan indikator.

## Evaluasi mandiri
1. Jelaskan kebutuhan organisasi dan dampaknya pada pekerja.
2. Tentukan bukti, pemilik proses, dan indikator.
3. Periksa keadilan, keselamatan, privasi, dan kepatuhan.

## Catatan
Ketentuan ketenagakerjaan harus diverifikasi melalui sumber resmi terbaru dan penasihat berwenang sebelum diterapkan.$lesson$, '["workforce planning","kompetensi","kinerja","engagement","keselamatan","retensi"]'::jsonb, '{"brief":"Staf ingin menjadi supervisor tetapi belum menguasai coaching dan kontrol stok. Buat rencana pengembangan.","title":"Perencanaan karier dan personal branding","discussion_questions":["Apa masalah SDM dan siapa yang terdampak?","Data dan ketentuan apa yang perlu diperiksa?","Bagaimana mengukur perbaikan secara adil?"]}'::jsonb, '[{"type":"analisis","prompt":"Staf ingin menjadi supervisor tetapi belum menguasai coaching dan kontrol stok. Buat rencana pengembangan."},{"type":"praktikum","prompt":"Buat IDP 6 bulan dengan kompetensi, proyek, mentor, dan indikator."}]'::jsonb, '{"title":"Lab manajemen SDM ritel","inputs":["kebutuhan tenaga kerja","kompetensi","pola trafik dan risiko"],"outputs":["rencana SDM","indikator kinerja","tindakan pengembangan"],"description":"Buat IDP 6 bulan dengan kompetensi, proyek, mentor, dan indikator."}'::jsonb),
(15, $lesson$# People analytics dan retensi

## Capaian pembelajaran
Mahasiswa mampu merancang praktik SDM ritel yang adil, produktif, aman, dan selaras dengan kebutuhan operasional serta ketentuan ketenagakerjaan.

## Materi inti
People analytics menggunakan data SDM untuk memahami pola tenaga kerja dan mendukung keputusan. Metrik dapat meliputi turnover, absensi, time-to-hire, training completion, produktivitas, dan internal promotion. Definisikan denominator, periode, segmentasi, serta sumber data.

Korelasi tidak membuktikan penyebab turnover. Gabungkan data kuantitatif dengan wawancara dan konteks. Lindungi data karyawan, batasi akses, dan hindari keputusan otomatis yang tidak adil. Gunakan insight untuk memperbaiki proses, bukan mengawasi individu secara berlebihan.

## Studi kasus
Turnover tinggi pada shift malam. Analisis hipotesis dan data yang dibutuhkan tanpa menyimpulkan dini.

## Praktikum
Buat dashboard people analytics agregat dan rencana retensi.

## Evaluasi mandiri
1. Jelaskan kebutuhan organisasi dan dampaknya pada pekerja.
2. Tentukan bukti, pemilik proses, dan indikator.
3. Periksa keadilan, keselamatan, privasi, dan kepatuhan.

## Catatan
Ketentuan ketenagakerjaan harus diverifikasi melalui sumber resmi terbaru dan penasihat berwenang sebelum diterapkan.$lesson$, '["workforce planning","kompetensi","kinerja","engagement","keselamatan","retensi"]'::jsonb, '{"brief":"Turnover tinggi pada shift malam. Analisis hipotesis dan data yang dibutuhkan tanpa menyimpulkan dini.","title":"People analytics dan retensi","discussion_questions":["Apa masalah SDM dan siapa yang terdampak?","Data dan ketentuan apa yang perlu diperiksa?","Bagaimana mengukur perbaikan secara adil?"]}'::jsonb, '[{"type":"analisis","prompt":"Turnover tinggi pada shift malam. Analisis hipotesis dan data yang dibutuhkan tanpa menyimpulkan dini."},{"type":"praktikum","prompt":"Buat dashboard people analytics agregat dan rencana retensi."}]'::jsonb, '{"title":"Lab manajemen SDM ritel","inputs":["kebutuhan tenaga kerja","kompetensi","pola trafik dan risiko"],"outputs":["rencana SDM","indikator kinerja","tindakan pengembangan"],"description":"Buat dashboard people analytics agregat dan rencana retensi."}'::jsonb),
(16, $lesson$# Proyek pengembangan tim dan evaluasi

## Capaian pembelajaran
Mahasiswa mampu merancang praktik SDM ritel yang adil, produktif, aman, dan selaras dengan kebutuhan operasional serta ketentuan ketenagakerjaan.

## Materi inti
Proyek akhir mengidentifikasi masalah tim, mengumpulkan bukti, menetapkan sasaran, merancang intervensi, dan mengevaluasi dampak. Contoh proyek meliputi pengurangan kesalahan kasir, onboarding, peningkatan pengetahuan produk, perbaikan roster, atau pengurangan turnover.

Tetapkan baseline, pemilik, biaya, jadwal, risiko, dan metrik. Libatkan pekerja dalam desain agar solusi dapat dijalankan. Data pribadi harus dilindungi dan hasil tidak boleh mengidentifikasi individu tanpa kebutuhan sah. Laporkan hasil, keterbatasan, dan rekomendasi lanjutan.

## Studi kasus
Tim memiliki kesalahan transaksi tinggi dan pelatihan tidak konsisten. Susun proyek perbaikan 60 hari.

## Praktikum
Presentasikan proyek pengembangan tim dengan baseline, intervensi, hasil, dan pembelajaran.

## Evaluasi mandiri
1. Jelaskan kebutuhan organisasi dan dampaknya pada pekerja.
2. Tentukan bukti, pemilik proses, dan indikator.
3. Periksa keadilan, keselamatan, privasi, dan kepatuhan.

## Catatan
Ketentuan ketenagakerjaan harus diverifikasi melalui sumber resmi terbaru dan penasihat berwenang sebelum diterapkan.$lesson$, '["workforce planning","kompetensi","kinerja","engagement","keselamatan","retensi"]'::jsonb, '{"brief":"Tim memiliki kesalahan transaksi tinggi dan pelatihan tidak konsisten. Susun proyek perbaikan 60 hari.","title":"Proyek pengembangan tim dan evaluasi","discussion_questions":["Apa masalah SDM dan siapa yang terdampak?","Data dan ketentuan apa yang perlu diperiksa?","Bagaimana mengukur perbaikan secara adil?"]}'::jsonb, '[{"type":"analisis","prompt":"Tim memiliki kesalahan transaksi tinggi dan pelatihan tidak konsisten. Susun proyek perbaikan 60 hari."},{"type":"praktikum","prompt":"Presentasikan proyek pengembangan tim dengan baseline, intervensi, hasil, dan pembelajaran."}]'::jsonb, '{"title":"Lab manajemen SDM ritel","inputs":["kebutuhan tenaga kerja","kompetensi","pola trafik dan risiko"],"outputs":["rencana SDM","indikator kinerja","tindakan pengembangan"],"description":"Presentasikan proyek pengembangan tim dengan baseline, intervensi, hasil, dan pembelajaran."}'::jsonb)
) as v(chapter_number,content,key_terms,case_study,exercises,simulation) where c.document_id='aa8713ed-eb28-4898-9ca2-7ecaf4b55027'::uuid and c.chapter_number=v.chapter_number;
insert into public.retail_course_sources (chapter_id,source_type,title,authors,publication,publication_year,url,citation,access_note)
select c.id,s.source_type,s.title,s.authors,s.publication,s.publication_year,s.url,s.citation,s.access_note from public.retail_course_chapters c cross join (values
('book','Human Resource Management','Gary Dessler','Pearson',2020,'https://www.pearson.com/','Dessler, G. (2020). Human Resource Management. Pearson.','Consult institutional library for relevant edition.'),
('government','Jaringan Dokumentasi dan Informasi Hukum Kementerian Ketenagakerjaan','Kementerian Ketenagakerjaan Republik Indonesia','Kemnaker RI',2025,'https://jdih.kemnaker.go.id/','Kementerian Ketenagakerjaan Republik Indonesia. JDIH Ketenagakerjaan.','Official source for current Indonesian employment regulations; verify applicable instrument.')
) s(source_type,title,authors,publication,publication_year,url,citation,access_note) where c.document_id='aa8713ed-eb28-4898-9ca2-7ecaf4b55027'::uuid and not exists(select 1 from public.retail_course_sources x where x.chapter_id=c.id and x.title=s.title);
update public.retail_learning_assessments set title='Evaluasi Kompetensi: Manajemen SDM',questions='[{"id":"q1","prompt":"Apa dasar workforce planning yang tepat untuk toko?","options":[{"id":"a","label":"Pola trafik, transaksi, tugas, kompetensi, dan ketentuan kerja","correct":true,"explanation":"Kebutuhan tenaga kerja harus sesuai beban dan standar layanan."},{"id":"b","label":"Jumlah staf tahun lalu saja","correct":false,"explanation":"Kondisi dan pola permintaan dapat berubah."},{"id":"c","label":"Perkiraan tanpa data","correct":false,"explanation":"Perencanaan perlu bukti dan asumsi."}]},{"id":"q2","prompt":"Apa fungsi onboarding?","options":[{"id":"a","label":"Membantu karyawan memahami peran, SOP, keselamatan, dan target","correct":true,"explanation":"Onboarding mempercepat adaptasi dan konsistensi kerja."},{"id":"b","label":"Menggantikan seluruh pelatihan berkelanjutan","correct":false,"explanation":"Pengembangan kompetensi berlangsung terus."},{"id":"c","label":"Hanya mengurus seragam","correct":false,"explanation":"Onboarding lebih luas dari administrasi."}]},{"id":"q3","prompt":"Mengapa insentif hanya berbasis omzet berisiko?","options":[{"id":"a","label":"Dapat mendorong diskon berlebihan atau layanan yang buruk","correct":true,"explanation":"Ukuran tunggal dapat menciptakan perilaku yang tidak diinginkan."},{"id":"b","label":"Selalu meningkatkan kepuasan pelanggan","correct":false,"explanation":"Kualitas layanan perlu diukur juga."},{"id":"c","label":"Menghilangkan kebutuhan kontrol","correct":false,"explanation":"Kontrol dan kepatuhan tetap diperlukan."}]},{"id":"q4","prompt":"Apa prinsip least privilege dalam akses data SDM?","options":[{"id":"a","label":"Akses hanya diberikan sesuai kebutuhan tugas","correct":true,"explanation":"Data pekerja harus dilindungi dan akses dibatasi."},{"id":"b","label":"Semua staf dapat melihat data gaji","correct":false,"explanation":"Akses luas tidak diperlukan dan berisiko."},{"id":"c","label":"Data kandidat dibagikan ke grup umum","correct":false,"explanation":"Data kandidat bersifat terbatas."}]},{"id":"q5","prompt":"Bagaimana people analytics sebaiknya digunakan?","options":[{"id":"a","label":"Menggabungkan metrik, konteks, dan perlindungan data untuk memperbaiki sistem","correct":true,"explanation":"Analisis harus mendukung keputusan yang adil dan terukur."},{"id":"b","label":"Menganggap korelasi sebagai sebab-akibat","correct":false,"explanation":"Korelasi tidak membuktikan penyebab."},{"id":"c","label":"Mengawasi individu tanpa tujuan jelas","correct":false,"explanation":"Penggunaan data harus proporsional dan sah."}]}]'::jsonb,passing_score=70,updated_at=now() where document_id='aa8713ed-eb28-4898-9ca2-7ecaf4b55027'::uuid;