-- ORBITRA: reviewed teaching draft for Semester 1 Pengantar Manajemen (16 chapters).
-- Content remains in review until an academic reviewer approves publication.
update public.retail_course_chapters as c set content=v.content,key_terms=v.key_terms,case_study=v.case_study,exercises=v.exercises,simulation=v.simulation,publication_status='review',updated_at=now()
from (values
(1, $lesson$# Manajemen dan organisasi ritel

## Tujuan bab
Setelah mempelajari bab ini, mahasiswa mampu menjelaskan konsep, menganalisis bukti, dan menghasilkan artefak keputusan manajemen ritel.

## Materi inti
Manajemen adalah proses mengoordinasikan manusia, modal, informasi, dan aset agar tujuan organisasi tercapai secara efektif dan efisien. Efektif berarti memilih sasaran yang tepat; efisien berarti menggunakan sumber daya secara hemat tanpa mengorbankan mutu. Organisasi ritel menghubungkan kantor pusat, pemasok, pusat distribusi, toko, kanal digital, dan pelanggan.

Empat fungsi klasik manajemen adalah perencanaan, pengorganisasian, pengarahan, dan pengendalian (POAC). Keempatnya membentuk siklus, bukan aktivitas yang berdiri sendiri. Rencana penjualan menentukan kebutuhan tenaga kerja dan stok; pelaksanaan menghasilkan data; pengendalian membandingkan hasil dengan target; pembelajaran memperbaiki rencana berikutnya.

Contoh: minimarket menetapkan target ketersediaan produk 98%. Manajer mengatur jadwal replenishment, membagi tanggung jawab penerimaan barang, melatih staf, lalu memantau stock-out setiap hari. Target harus realistis, memiliki pemilik, tenggat, dan indikator terukur.

**Alat kerja:** peta pemangku kepentingan, tujuan SMART, bagan organisasi, dan dashboard KPI. Bedakan output (jumlah transaksi) dari outcome (kepuasan dan retensi pelanggan).

## Studi kasus terapan
Kepala toko baru menemukan rak kosong walau gudang memiliki stok. Ia memetakan alur permintaan, penugasan pengisian rak, dan waktu pembaruan stok. Masalah ternyata terjadi karena tanggung jawab antarshift tidak jelas. Buat perbaikan proses yang memiliki penanggung jawab dan indikator.

## Latihan dan diskusi
Tentukan tiga sasaran SMART toko selama 30 hari. Untuk setiap sasaran, tulis pemilik, sumber data, frekuensi pemantauan, dan risiko kegagalan.

## Praktikum
Buat bagan organisasi toko kecil dengan enam peran. Uji dampak jika satu peran kosong selama satu shift.

## Evaluasi mandiri
1. Jelaskan konsep utama bab dengan kata-kata sendiri.
2. Terapkan konsep pada satu contoh toko dan nyatakan asumsi yang digunakan.
3. Sebutkan data tambahan yang diperlukan sebelum keputusan diterapkan.

## Catatan akademik
Gunakan contoh angka sebagai asumsi latihan, bukan data aktual. Verifikasi peraturan dan sumber terbaru sebelum menerapkannya pada operasi bisnis nyata.$lesson$, '["Tujuan SMART","POAC","efektivitas","efisiensi","output","outcome"]'::jsonb, '{"brief":"Kepala toko baru menemukan rak kosong walau gudang memiliki stok. Ia memetakan alur permintaan, penugasan pengisian rak, dan waktu pembaruan stok. Masalah ternyata terjadi karena tanggung jawab antarshift tidak jelas. Buat perbaikan proses yang memiliki penanggung jawab dan indikator.","title":"Kasus manajemen ritel","discussion_questions":["Apa masalah inti dan siapa pemangku kepentingannya?","Bukti apa yang tersedia dan apa keterbatasannya?","Alternatif mana yang paling layak dan bagaimana mengukur hasilnya?"]}'::jsonb, '[{"type":"analisis","prompt":"Tentukan tiga sasaran SMART toko selama 30 hari. Untuk setiap sasaran, tulis pemilik, sumber data, frekuensi pemantauan, dan risiko kegagalan."},{"type":"praktik","prompt":"Buat bagan organisasi toko kecil dengan enam peran. Uji dampak jika satu peran kosong selama satu shift."}]'::jsonb, '{"title":"Lab keputusan manajerial","inputs":["kondisi awal","batas anggaran","kapasitas tim"],"outputs":["keputusan","indikator keberhasilan","risiko dan mitigasi"],"description":"Buat bagan organisasi toko kecil dengan enam peran. Uji dampak jika satu peran kosong selama satu shift."}'::jsonb),
(2, $lesson$# Evolusi pemikiran manajemen

## Tujuan bab
Setelah mempelajari bab ini, mahasiswa mampu menjelaskan konsep, menganalisis bukti, dan menghasilkan artefak keputusan manajemen ritel.

## Materi inti
Pemikiran manajemen berkembang untuk menjawab perubahan skala usaha, teknologi, tenaga kerja, dan perilaku konsumen. Pendekatan klasik menekankan pembagian kerja, struktur, standar, dan efisiensi. Manajemen ilmiah mengkaji metode kerja; teori administratif membahas fungsi dan prinsip pengelolaan; birokrasi menekankan aturan serta kewenangan formal.

Pendekatan hubungan manusia menyoroti motivasi, kelompok, komunikasi, dan kebutuhan pekerja. Pendekatan kuantitatif menggunakan model dan data untuk keputusan. Pendekatan sistem melihat toko sebagai bagian dari jaringan pemasok, pelanggan, regulator, dan lingkungan. Pendekatan kontingensi menegaskan bahwa praktik terbaik bergantung pada konteks.

Dalam ritel modern, standar kasir dapat meningkatkan konsistensi, tetapi pemimpin tetap perlu mendengar masukan staf dan menyesuaikan jadwal dengan pola kunjungan. Tidak ada satu teori yang menyelesaikan semua persoalan. Gunakan teori sebagai lensa, lalu uji dampaknya dengan bukti.

**Cara memilih pendekatan:** definisikan masalah, identifikasi kondisi, pilih prinsip relevan, uji dalam skala kecil, dan evaluasi hasil serta dampak manusia.

## Studi kasus terapan
Toko yang menerapkan target transaksi per jam mengalami antrean dan kelelahan staf. Analisis dengan lensa efisiensi, hubungan manusia, dan pendekatan kontingensi. Jelaskan mengapa satu kebijakan seragam mungkin tidak cocok untuk semua jam operasional.

## Latihan dan diskusi
Bandingkan dua teori manajemen untuk mengurangi antrean kasir. Jelaskan manfaat, risiko, dan kondisi penerapannya.

## Praktikum
Uji jadwal kerja dua pola pada simulasi jam sibuk dan jam sepi. Bandingkan waktu tunggu dan beban staf.

## Evaluasi mandiri
1. Jelaskan konsep utama bab dengan kata-kata sendiri.
2. Terapkan konsep pada satu contoh toko dan nyatakan asumsi yang digunakan.
3. Sebutkan data tambahan yang diperlukan sebelum keputusan diterapkan.

## Catatan akademik
Gunakan contoh angka sebagai asumsi latihan, bukan data aktual. Verifikasi peraturan dan sumber terbaru sebelum menerapkannya pada operasi bisnis nyata.$lesson$, '["manajemen ilmiah","hubungan manusia","pendekatan sistem","kontingensi","birokrasi"]'::jsonb, '{"brief":"Toko yang menerapkan target transaksi per jam mengalami antrean dan kelelahan staf. Analisis dengan lensa efisiensi, hubungan manusia, dan pendekatan kontingensi. Jelaskan mengapa satu kebijakan seragam mungkin tidak cocok untuk semua jam operasional.","title":"Kasus manajemen ritel","discussion_questions":["Apa masalah inti dan siapa pemangku kepentingannya?","Bukti apa yang tersedia dan apa keterbatasannya?","Alternatif mana yang paling layak dan bagaimana mengukur hasilnya?"]}'::jsonb, '[{"type":"analisis","prompt":"Bandingkan dua teori manajemen untuk mengurangi antrean kasir. Jelaskan manfaat, risiko, dan kondisi penerapannya."},{"type":"praktik","prompt":"Uji jadwal kerja dua pola pada simulasi jam sibuk dan jam sepi. Bandingkan waktu tunggu dan beban staf."}]'::jsonb, '{"title":"Lab keputusan manajerial","inputs":["kondisi awal","batas anggaran","kapasitas tim"],"outputs":["keputusan","indikator keberhasilan","risiko dan mitigasi"],"description":"Uji jadwal kerja dua pola pada simulasi jam sibuk dan jam sepi. Bandingkan waktu tunggu dan beban staf."}'::jsonb),
(3, $lesson$# Lingkungan internal dan eksternal bisnis

## Tujuan bab
Setelah mempelajari bab ini, mahasiswa mampu menjelaskan konsep, menganalisis bukti, dan menghasilkan artefak keputusan manajemen ritel.

## Materi inti
Manajer ritel perlu membaca lingkungan internal dan eksternal sebelum menetapkan strategi. Lingkungan internal meliputi sumber daya, kompetensi, budaya, proses, kas, teknologi, dan kualitas data. Lingkungan eksternal meliputi pelanggan, pesaing, pemasok, ekonomi, sosial-budaya, teknologi, lingkungan, serta regulasi.

Analisis PESTEL membantu mengelompokkan faktor politik, ekonomi, sosial, teknologi, lingkungan, dan hukum. Lima kekuatan persaingan membantu memahami tekanan dari pesaing, pendatang baru, produk substitusi, pemasok, dan pembeli. SWOT merangkum kekuatan dan kelemahan internal serta peluang dan ancaman eksternal.

SWOT bukan daftar kata sifat. Setiap poin harus didukung bukti dan diterjemahkan menjadi tindakan. Contoh: pertumbuhan belanja online adalah peluang hanya jika toko memiliki kemampuan stok akurat, pemenuhan pesanan, dan layanan digital.

Pantau perubahan melalui indikator awal, seperti harga pemasok, tren pencarian, keluhan, trafik toko, dan perubahan kebijakan. Pisahkan fakta, asumsi, dan opini.

## Studi kasus terapan
Toko pakaian lokal kehilangan pelanggan setelah pesaing menawarkan pengiriman hari yang sama. Susun PESTEL dan SWOT ringkas. Pilih dua tindakan yang paling layak berdasarkan kemampuan dan biaya.

## Latihan dan diskusi
Buat peta lima pemangku kepentingan yang paling memengaruhi toko dan jelaskan kepentingan serta cara komunikasinya.

## Praktikum
Ubah satu asumsi eksternal—misalnya biaya logistik naik 15%—lalu amati pengaruhnya pada margin dan keputusan harga.

## Evaluasi mandiri
1. Jelaskan konsep utama bab dengan kata-kata sendiri.
2. Terapkan konsep pada satu contoh toko dan nyatakan asumsi yang digunakan.
3. Sebutkan data tambahan yang diperlukan sebelum keputusan diterapkan.

## Catatan akademik
Gunakan contoh angka sebagai asumsi latihan, bukan data aktual. Verifikasi peraturan dan sumber terbaru sebelum menerapkannya pada operasi bisnis nyata.$lesson$, '["PESTEL","SWOT","stakeholder","competitive forces","indikator awal"]'::jsonb, '{"brief":"Toko pakaian lokal kehilangan pelanggan setelah pesaing menawarkan pengiriman hari yang sama. Susun PESTEL dan SWOT ringkas. Pilih dua tindakan yang paling layak berdasarkan kemampuan dan biaya.","title":"Kasus manajemen ritel","discussion_questions":["Apa masalah inti dan siapa pemangku kepentingannya?","Bukti apa yang tersedia dan apa keterbatasannya?","Alternatif mana yang paling layak dan bagaimana mengukur hasilnya?"]}'::jsonb, '[{"type":"analisis","prompt":"Buat peta lima pemangku kepentingan yang paling memengaruhi toko dan jelaskan kepentingan serta cara komunikasinya."},{"type":"praktik","prompt":"Ubah satu asumsi eksternal—misalnya biaya logistik naik 15%—lalu amati pengaruhnya pada margin dan keputusan harga."}]'::jsonb, '{"title":"Lab keputusan manajerial","inputs":["kondisi awal","batas anggaran","kapasitas tim"],"outputs":["keputusan","indikator keberhasilan","risiko dan mitigasi"],"description":"Ubah satu asumsi eksternal—misalnya biaya logistik naik 15%—lalu amati pengaruhnya pada margin dan keputusan harga."}'::jsonb),
(4, $lesson$# Perencanaan dan penetapan sasaran

## Tujuan bab
Setelah mempelajari bab ini, mahasiswa mampu menjelaskan konsep, menganalisis bukti, dan menghasilkan artefak keputusan manajemen ritel.

## Materi inti
Perencanaan menerjemahkan misi menjadi sasaran, strategi, program, anggaran, dan jadwal. Sasaran yang baik spesifik, terukur, dapat dicapai, relevan, dan berbatas waktu (SMART). Perencanaan strategis menentukan arah jangka menengah-panjang; taktis menerjemahkan strategi ke fungsi; operasional mengatur aktivitas harian.

Gunakan baseline sebelum menetapkan target. Jika tingkat ketersediaan saat ini 91%, target 99% perlu disertai analisis penyebab, biaya, dan kapasitas. Turunkan target organisasi menjadi KPI tim dan individu agar setiap orang memahami kontribusinya.

Rencana harus memiliki asumsi, pemilik, tenggat, anggaran, dependensi, serta skenario risiko. Forecast bukan janji; ia merupakan estimasi berdasarkan data dan asumsi yang perlu diperbarui. Gunakan skenario dasar, optimistis, dan pesimistis.

Siklus perencanaan yang disiplin: diagnosis → tujuan → pilihan strategi → sumber daya → eksekusi → evaluasi → revisi. Catat perubahan asumsi agar keputusan dapat diaudit.

## Studi kasus terapan
Penjualan toko meningkat saat promo tetapi margin turun. Buat sasaran yang menyeimbangkan omzet, margin, dan kepuasan, bukan hanya mengejar volume transaksi.

## Latihan dan diskusi
Tulis rencana 30 hari untuk menurunkan stock-out. Cantumkan baseline, target, pemilik, aktivitas mingguan, biaya, dan risiko.

## Praktikum
Bandingkan skenario penjualan -10%, dasar, dan +15%. Tentukan keputusan persediaan yang aman untuk setiap skenario.

## Evaluasi mandiri
1. Jelaskan konsep utama bab dengan kata-kata sendiri.
2. Terapkan konsep pada satu contoh toko dan nyatakan asumsi yang digunakan.
3. Sebutkan data tambahan yang diperlukan sebelum keputusan diterapkan.

## Catatan akademik
Gunakan contoh angka sebagai asumsi latihan, bukan data aktual. Verifikasi peraturan dan sumber terbaru sebelum menerapkannya pada operasi bisnis nyata.$lesson$, '["SMART","KPI","baseline","forecast","skenario","anggaran"]'::jsonb, '{"brief":"Penjualan toko meningkat saat promo tetapi margin turun. Buat sasaran yang menyeimbangkan omzet, margin, dan kepuasan, bukan hanya mengejar volume transaksi.","title":"Kasus manajemen ritel","discussion_questions":["Apa masalah inti dan siapa pemangku kepentingannya?","Bukti apa yang tersedia dan apa keterbatasannya?","Alternatif mana yang paling layak dan bagaimana mengukur hasilnya?"]}'::jsonb, '[{"type":"analisis","prompt":"Tulis rencana 30 hari untuk menurunkan stock-out. Cantumkan baseline, target, pemilik, aktivitas mingguan, biaya, dan risiko."},{"type":"praktik","prompt":"Bandingkan skenario penjualan -10%, dasar, dan +15%. Tentukan keputusan persediaan yang aman untuk setiap skenario."}]'::jsonb, '{"title":"Lab keputusan manajerial","inputs":["kondisi awal","batas anggaran","kapasitas tim"],"outputs":["keputusan","indikator keberhasilan","risiko dan mitigasi"],"description":"Bandingkan skenario penjualan -10%, dasar, dan +15%. Tentukan keputusan persediaan yang aman untuk setiap skenario."}'::jsonb),
(5, $lesson$# Pengorganisasian dan desain struktur

## Tujuan bab
Setelah mempelajari bab ini, mahasiswa mampu menjelaskan konsep, menganalisis bukti, dan menghasilkan artefak keputusan manajemen ritel.

## Materi inti
Pengorganisasian membagi pekerjaan, kewenangan, tanggung jawab, dan koordinasi. Struktur harus mengikuti strategi dan kompleksitas operasi. Toko tunggal mungkin menggunakan struktur sederhana; jaringan multi-cabang memerlukan peran area, pusat distribusi, fungsi pembelian, keuangan, SDM, dan teknologi.

Prinsip penting meliputi pembagian kerja, rentang kendali, kesatuan komando, delegasi, akuntabilitas, dan koordinasi lintas fungsi. Delegasi memindahkan wewenang untuk mengambil keputusan tertentu, tetapi pemilik tugas tetap bertanggung jawab atas hasil sesuai batas yang disepakati.

Gunakan RACI untuk memperjelas siapa Responsible (pelaksana), Accountable (pemilik hasil), Consulted (dimintai masukan), dan Informed (diberi informasi). Hindari dua pihak merasa sama-sama pemilik keputusan tanpa mekanisme penyelesaian.

Desain struktur harus mempertimbangkan pemisahan tugas kritis, terutama kas, stok, penerimaan barang, dan persetujuan pembelian. Pemisahan mengurangi kesalahan dan konflik kepentingan.

## Studi kasus terapan
Dua supervisor sama-sama mengira pihak lain bertanggung jawab memeriksa barang datang. Selisih stok baru diketahui seminggu kemudian. Susun RACI dan kontrol serah-terima.

## Latihan dan diskusi
Buat matriks RACI untuk proses pembelian, penerimaan, penyimpanan, dan pembayaran pemasok.

## Praktikum
Simulasikan perubahan struktur dari satu toko menjadi lima cabang. Tentukan fungsi yang perlu dipusatkan dan yang harus tetap lokal.

## Evaluasi mandiri
1. Jelaskan konsep utama bab dengan kata-kata sendiri.
2. Terapkan konsep pada satu contoh toko dan nyatakan asumsi yang digunakan.
3. Sebutkan data tambahan yang diperlukan sebelum keputusan diterapkan.

## Catatan akademik
Gunakan contoh angka sebagai asumsi latihan, bukan data aktual. Verifikasi peraturan dan sumber terbaru sebelum menerapkannya pada operasi bisnis nyata.$lesson$, '["delegasi","rentang kendali","RACI","akuntabilitas","pemisahan tugas"]'::jsonb, '{"brief":"Dua supervisor sama-sama mengira pihak lain bertanggung jawab memeriksa barang datang. Selisih stok baru diketahui seminggu kemudian. Susun RACI dan kontrol serah-terima.","title":"Kasus manajemen ritel","discussion_questions":["Apa masalah inti dan siapa pemangku kepentingannya?","Bukti apa yang tersedia dan apa keterbatasannya?","Alternatif mana yang paling layak dan bagaimana mengukur hasilnya?"]}'::jsonb, '[{"type":"analisis","prompt":"Buat matriks RACI untuk proses pembelian, penerimaan, penyimpanan, dan pembayaran pemasok."},{"type":"praktik","prompt":"Simulasikan perubahan struktur dari satu toko menjadi lima cabang. Tentukan fungsi yang perlu dipusatkan dan yang harus tetap lokal."}]'::jsonb, '{"title":"Lab keputusan manajerial","inputs":["kondisi awal","batas anggaran","kapasitas tim"],"outputs":["keputusan","indikator keberhasilan","risiko dan mitigasi"],"description":"Simulasikan perubahan struktur dari satu toko menjadi lima cabang. Tentukan fungsi yang perlu dipusatkan dan yang harus tetap lokal."}'::jsonb),
(6, $lesson$# Pengambilan keputusan manajerial

## Tujuan bab
Setelah mempelajari bab ini, mahasiswa mampu menjelaskan konsep, menganalisis bukti, dan menghasilkan artefak keputusan manajemen ritel.

## Materi inti
Keputusan manajerial adalah pilihan tindakan di antara beberapa alternatif dengan informasi, waktu, dan sumber daya terbatas. Keputusan terprogram berulang dan dapat distandardisasi; keputusan tidak terprogram membutuhkan penilaian untuk situasi baru atau kompleks.

Langkah keputusan rasional: definisikan masalah, tetapkan kriteria, kumpulkan bukti, buat alternatif, nilai konsekuensi, pilih, implementasikan, dan tinjau. Bedakan gejala dari akar masalah. Penjualan turun dapat disebabkan trafik, konversi, ketersediaan, harga, atau pengalaman pelanggan.

Gunakan data yang relevan dan periksa bias seperti confirmation bias, anchoring, dan sunk-cost fallacy. Matriks keputusan berbobot membantu membandingkan alternatif, tetapi bobot tetap merupakan penilaian yang harus dijelaskan. Untuk keputusan sulit dibalik, lakukan uji coba kecil dan tetapkan batas penghentian.

Dokumentasikan keputusan penting: konteks, data, asumsi, alternatif, alasan, pemilik, dan tanggal evaluasi. Ini membangun pembelajaran organisasi.

## Studi kasus terapan
Manajer ingin menambah jam operasional karena omzet sore turun. Data menunjukkan trafik turun, tetapi biaya tenaga kerja meningkat. Buat alternatif selain memperpanjang jam buka dan bandingkan dengan kriteria.

## Latihan dan diskusi
Analisis kasus penurunan omzet menggunakan pohon masalah. Ajukan minimal tiga hipotesis dan data yang dibutuhkan untuk mengujinya.

## Praktikum
Gunakan matriks berbobot untuk memilih antara tambah staf, ubah layout, atau promosi lokal.

## Evaluasi mandiri
1. Jelaskan konsep utama bab dengan kata-kata sendiri.
2. Terapkan konsep pada satu contoh toko dan nyatakan asumsi yang digunakan.
3. Sebutkan data tambahan yang diperlukan sebelum keputusan diterapkan.

## Catatan akademik
Gunakan contoh angka sebagai asumsi latihan, bukan data aktual. Verifikasi peraturan dan sumber terbaru sebelum menerapkannya pada operasi bisnis nyata.$lesson$, '["keputusan terprogram","akar masalah","matriks berbobot","bias kognitif","uji coba"]'::jsonb, '{"brief":"Manajer ingin menambah jam operasional karena omzet sore turun. Data menunjukkan trafik turun, tetapi biaya tenaga kerja meningkat. Buat alternatif selain memperpanjang jam buka dan bandingkan dengan kriteria.","title":"Kasus manajemen ritel","discussion_questions":["Apa masalah inti dan siapa pemangku kepentingannya?","Bukti apa yang tersedia dan apa keterbatasannya?","Alternatif mana yang paling layak dan bagaimana mengukur hasilnya?"]}'::jsonb, '[{"type":"analisis","prompt":"Analisis kasus penurunan omzet menggunakan pohon masalah. Ajukan minimal tiga hipotesis dan data yang dibutuhkan untuk mengujinya."},{"type":"praktik","prompt":"Gunakan matriks berbobot untuk memilih antara tambah staf, ubah layout, atau promosi lokal."}]'::jsonb, '{"title":"Lab keputusan manajerial","inputs":["kondisi awal","batas anggaran","kapasitas tim"],"outputs":["keputusan","indikator keberhasilan","risiko dan mitigasi"],"description":"Gunakan matriks berbobot untuk memilih antara tambah staf, ubah layout, atau promosi lokal."}'::jsonb),
(7, $lesson$# Kepemimpinan dan motivasi tim

## Tujuan bab
Setelah mempelajari bab ini, mahasiswa mampu menjelaskan konsep, menganalisis bukti, dan menghasilkan artefak keputusan manajemen ritel.

## Materi inti
Kepemimpinan memengaruhi arah, energi, dan perilaku tim. Manajer mengelola sistem dan sumber daya; pemimpin juga membangun makna, kepercayaan, dan komitmen. Gaya direktif dapat membantu saat prosedur keselamatan kritis, sedangkan coaching dan partisipatif berguna untuk pengembangan serta pemecahan masalah.

Motivasi dipengaruhi kebutuhan, harapan, keadilan, pengakuan, otonomi, kompetensi, dan hubungan sosial. Insentif finansial bukan satu-satunya pendorong. Target yang tidak realistis atau sistem bonus yang hanya mengukur omzet dapat mendorong perilaku tidak etis.

Praktik kepemimpinan ritel mencakup briefing singkat, sasaran shift, umpan balik spesifik, coaching, pengakuan kontribusi, dan percakapan kinerja yang adil. Berikan umpan balik pada perilaku dan dampaknya, bukan menyerang pribadi.

Pantau keselamatan psikologis: apakah staf berani melaporkan kesalahan, kekurangan stok, atau risiko tanpa takut dipermalukan? Lingkungan yang aman mempercepat deteksi masalah.

## Studi kasus terapan
Staf menyembunyikan kesalahan kasir karena takut dimarahi. Rancang pendekatan pemimpin yang tetap menjaga akuntabilitas, tetapi mendorong pelaporan dini.

## Latihan dan diskusi
Susun naskah briefing 5 menit sebelum shift dengan target, pembagian peran, risiko, dan ruang pertanyaan.

## Praktikum
Bandingkan dampak bonus berbasis omzet dengan bonus berbasis omzet, margin, layanan, dan kepatuhan.

## Evaluasi mandiri
1. Jelaskan konsep utama bab dengan kata-kata sendiri.
2. Terapkan konsep pada satu contoh toko dan nyatakan asumsi yang digunakan.
3. Sebutkan data tambahan yang diperlukan sebelum keputusan diterapkan.

## Catatan akademik
Gunakan contoh angka sebagai asumsi latihan, bukan data aktual. Verifikasi peraturan dan sumber terbaru sebelum menerapkannya pada operasi bisnis nyata.$lesson$, '["kepemimpinan situasional","motivasi","coaching","umpan balik","keselamatan psikologis"]'::jsonb, '{"brief":"Staf menyembunyikan kesalahan kasir karena takut dimarahi. Rancang pendekatan pemimpin yang tetap menjaga akuntabilitas, tetapi mendorong pelaporan dini.","title":"Kasus manajemen ritel","discussion_questions":["Apa masalah inti dan siapa pemangku kepentingannya?","Bukti apa yang tersedia dan apa keterbatasannya?","Alternatif mana yang paling layak dan bagaimana mengukur hasilnya?"]}'::jsonb, '[{"type":"analisis","prompt":"Susun naskah briefing 5 menit sebelum shift dengan target, pembagian peran, risiko, dan ruang pertanyaan."},{"type":"praktik","prompt":"Bandingkan dampak bonus berbasis omzet dengan bonus berbasis omzet, margin, layanan, dan kepatuhan."}]'::jsonb, '{"title":"Lab keputusan manajerial","inputs":["kondisi awal","batas anggaran","kapasitas tim"],"outputs":["keputusan","indikator keberhasilan","risiko dan mitigasi"],"description":"Bandingkan dampak bonus berbasis omzet dengan bonus berbasis omzet, margin, layanan, dan kepatuhan."}'::jsonb),
(8, $lesson$# Komunikasi dan koordinasi operasional

## Tujuan bab
Setelah mempelajari bab ini, mahasiswa mampu menjelaskan konsep, menganalisis bukti, dan menghasilkan artefak keputusan manajemen ritel.

## Materi inti
Komunikasi manajerial memastikan informasi dipahami dan menghasilkan tindakan. Pesan efektif menyebut konteks, tujuan, tugas, pemilik, tenggat, standar hasil, serta jalur eskalasi. Komunikasi satu arah cocok untuk pengumuman sederhana; pekerjaan kompleks membutuhkan konfirmasi dan umpan balik.

Koordinasi lintas fungsi penting karena keputusan pembelian memengaruhi stok, arus kas, ruang gudang, harga, dan layanan. Gunakan rapat singkat berbasis agenda dan data, bukan diskusi tanpa keputusan. Catat action items: tindakan, pemilik, tenggat, status.

Untuk serah-terima shift, gunakan checklist kondisi kas, stok kritis, pesanan tertunda, komplain, perangkat, dan insiden. Metode read-back berguna untuk instruksi berisiko tinggi: penerima mengulang inti instruksi untuk memastikan pemahaman.

Pilih kanal sesuai urgensi dan sensitivitas. Jangan menyebarkan data pelanggan atau informasi keuangan melalui kanal publik. Simpan catatan keputusan pada sistem resmi.

## Studi kasus terapan
Pesanan online tertunda karena tim toko dan kurir memakai grup chat berbeda. Buat alur eskalasi dan format status pesanan yang menjadi satu sumber kebenaran.

## Latihan dan diskusi
Buat template briefing shift dan checklist serah-terima yang dapat dipakai toko.

## Praktikum
Simulasikan gangguan sistem POS selama 30 menit. Tentukan siapa mengabari pelanggan, siapa mencatat transaksi sementara, dan siapa memulihkan sistem.

## Evaluasi mandiri
1. Jelaskan konsep utama bab dengan kata-kata sendiri.
2. Terapkan konsep pada satu contoh toko dan nyatakan asumsi yang digunakan.
3. Sebutkan data tambahan yang diperlukan sebelum keputusan diterapkan.

## Catatan akademik
Gunakan contoh angka sebagai asumsi latihan, bukan data aktual. Verifikasi peraturan dan sumber terbaru sebelum menerapkannya pada operasi bisnis nyata.$lesson$, '["read-back","action item","serah-terima","eskalasi","single source of truth"]'::jsonb, '{"brief":"Pesanan online tertunda karena tim toko dan kurir memakai grup chat berbeda. Buat alur eskalasi dan format status pesanan yang menjadi satu sumber kebenaran.","title":"Kasus manajemen ritel","discussion_questions":["Apa masalah inti dan siapa pemangku kepentingannya?","Bukti apa yang tersedia dan apa keterbatasannya?","Alternatif mana yang paling layak dan bagaimana mengukur hasilnya?"]}'::jsonb, '[{"type":"analisis","prompt":"Buat template briefing shift dan checklist serah-terima yang dapat dipakai toko."},{"type":"praktik","prompt":"Simulasikan gangguan sistem POS selama 30 menit. Tentukan siapa mengabari pelanggan, siapa mencatat transaksi sementara, dan siapa memulihkan sistem."}]'::jsonb, '{"title":"Lab keputusan manajerial","inputs":["kondisi awal","batas anggaran","kapasitas tim"],"outputs":["keputusan","indikator keberhasilan","risiko dan mitigasi"],"description":"Simulasikan gangguan sistem POS selama 30 menit. Tentukan siapa mengabari pelanggan, siapa mencatat transaksi sementara, dan siapa memulihkan sistem."}'::jsonb),
(9, $lesson$# Pengendalian kinerja dan KPI

## Tujuan bab
Setelah mempelajari bab ini, mahasiswa mampu menjelaskan konsep, menganalisis bukti, dan menghasilkan artefak keputusan manajemen ritel.

## Materi inti
Pengendalian memastikan pelaksanaan bergerak menuju sasaran. Siklusnya menetapkan standar, mengukur hasil, membandingkan dengan target, menganalisis penyimpangan, melakukan koreksi, dan mengevaluasi ulang. Pengendalian bukan mencari kambing hitam; tujuannya memperbaiki sistem dan menjaga akuntabilitas.

KPI harus terhubung dengan strategi dan dapat dipengaruhi pemiliknya. Contoh KPI ritel: sales per square meter, gross margin, conversion rate, average transaction value, inventory turnover, stock-out rate, shrinkage, on-time delivery, dan customer satisfaction. Definisikan rumus, sumber data, frekuensi, pemilik, dan batas interpretasi setiap KPI.

Gunakan leading indicator untuk sinyal awal dan lagging indicator untuk hasil akhir. Jangan mengoptimalkan satu angka secara terisolasi. Menaikkan omzet melalui diskon besar dapat merusak margin; menekan stok dapat meningkatkan stock-out.

Dashboard yang baik menampilkan tren, target, varians, segmentasi, dan tindakan. Angka tanpa konteks dapat menyesatkan.

## Studi kasus terapan
Dashboard menunjukkan omzet naik 12%, tetapi margin turun 5 poin dan retur naik. Jelaskan mengapa penilaian kinerja tidak boleh hanya melihat omzet.

## Latihan dan diskusi
Definisikan lima KPI untuk toko kebutuhan harian lengkap dengan rumus dan sumber datanya.

## Praktikum
Baca skenario dashboard dengan omzet, margin, stok kosong, dan komplain. Pilih tiga tindakan prioritas berdasarkan dampak.

## Evaluasi mandiri
1. Jelaskan konsep utama bab dengan kata-kata sendiri.
2. Terapkan konsep pada satu contoh toko dan nyatakan asumsi yang digunakan.
3. Sebutkan data tambahan yang diperlukan sebelum keputusan diterapkan.

## Catatan akademik
Gunakan contoh angka sebagai asumsi latihan, bukan data aktual. Verifikasi peraturan dan sumber terbaru sebelum menerapkannya pada operasi bisnis nyata.$lesson$, '["KPI","leading indicator","lagging indicator","varians","inventory turnover","shrinkage"]'::jsonb, '{"brief":"Dashboard menunjukkan omzet naik 12%, tetapi margin turun 5 poin dan retur naik. Jelaskan mengapa penilaian kinerja tidak boleh hanya melihat omzet.","title":"Kasus manajemen ritel","discussion_questions":["Apa masalah inti dan siapa pemangku kepentingannya?","Bukti apa yang tersedia dan apa keterbatasannya?","Alternatif mana yang paling layak dan bagaimana mengukur hasilnya?"]}'::jsonb, '[{"type":"analisis","prompt":"Definisikan lima KPI untuk toko kebutuhan harian lengkap dengan rumus dan sumber datanya."},{"type":"praktik","prompt":"Baca skenario dashboard dengan omzet, margin, stok kosong, dan komplain. Pilih tiga tindakan prioritas berdasarkan dampak."}]'::jsonb, '{"title":"Lab keputusan manajerial","inputs":["kondisi awal","batas anggaran","kapasitas tim"],"outputs":["keputusan","indikator keberhasilan","risiko dan mitigasi"],"description":"Baca skenario dashboard dengan omzet, margin, stok kosong, dan komplain. Pilih tiga tindakan prioritas berdasarkan dampak."}'::jsonb),
(10, $lesson$# Manajemen operasi dan proses toko

## Tujuan bab
Setelah mempelajari bab ini, mahasiswa mampu menjelaskan konsep, menganalisis bukti, dan menghasilkan artefak keputusan manajemen ritel.

## Materi inti
Manajemen operasi merancang dan mengendalikan proses yang mengubah input menjadi produk atau layanan bernilai. Dalam ritel, proses utama meliputi perencanaan permintaan, pengadaan, penerimaan, penyimpanan, replenishment, penjualan, retur, dan layanan pelanggan.

Pemetaan proses membantu melihat langkah, waktu tunggu, serah-terima, pekerjaan ulang, dan titik rawan. Gunakan flowchart atau SIPOC (Supplier, Input, Process, Output, Customer) untuk menentukan batas proses. Identifikasi bottleneck yang membatasi throughput.

Standar operasi (SOP) harus mudah dipahami, memiliki pemilik, versi, bukti pelaksanaan, dan mekanisme pembaruan. Standarisasi tidak berarti kaku; pengecualian harus memiliki jalur eskalasi. Ukur waktu siklus, tingkat kesalahan, kapasitas, dan mutu layanan.

Perbaikan berkelanjutan dapat memakai siklus PDCA: Plan, Do, Check, Act. Uji perubahan kecil, ukur sebelum-sesudah, dan pastikan hasil tidak menimbulkan risiko baru pada keselamatan, kepatuhan, atau pengalaman pelanggan.

## Studi kasus terapan
Proses penerimaan barang memerlukan tiga kali input data dan sering menghasilkan selisih. Petakan proses, cari duplikasi, dan rancang kontrol yang lebih ringkas.

## Latihan dan diskusi
Gambar alur proses retur pelanggan dari permintaan sampai penyelesaian dan tandai titik kontrol.

## Praktikum
Simulasikan pengurangan satu langkah administrasi. Hitung dampaknya pada waktu layanan dan risiko salah catat.

## Evaluasi mandiri
1. Jelaskan konsep utama bab dengan kata-kata sendiri.
2. Terapkan konsep pada satu contoh toko dan nyatakan asumsi yang digunakan.
3. Sebutkan data tambahan yang diperlukan sebelum keputusan diterapkan.

## Catatan akademik
Gunakan contoh angka sebagai asumsi latihan, bukan data aktual. Verifikasi peraturan dan sumber terbaru sebelum menerapkannya pada operasi bisnis nyata.$lesson$, '["SIPOC","bottleneck","SOP","throughput","PDCA","waktu siklus"]'::jsonb, '{"brief":"Proses penerimaan barang memerlukan tiga kali input data dan sering menghasilkan selisih. Petakan proses, cari duplikasi, dan rancang kontrol yang lebih ringkas.","title":"Kasus manajemen ritel","discussion_questions":["Apa masalah inti dan siapa pemangku kepentingannya?","Bukti apa yang tersedia dan apa keterbatasannya?","Alternatif mana yang paling layak dan bagaimana mengukur hasilnya?"]}'::jsonb, '[{"type":"analisis","prompt":"Gambar alur proses retur pelanggan dari permintaan sampai penyelesaian dan tandai titik kontrol."},{"type":"praktik","prompt":"Simulasikan pengurangan satu langkah administrasi. Hitung dampaknya pada waktu layanan dan risiko salah catat."}]'::jsonb, '{"title":"Lab keputusan manajerial","inputs":["kondisi awal","batas anggaran","kapasitas tim"],"outputs":["keputusan","indikator keberhasilan","risiko dan mitigasi"],"description":"Simulasikan pengurangan satu langkah administrasi. Hitung dampaknya pada waktu layanan dan risiko salah catat."}'::jsonb),
(11, $lesson$# Manajemen sumber daya manusia

## Tujuan bab
Setelah mempelajari bab ini, mahasiswa mampu menjelaskan konsep, menganalisis bukti, dan menghasilkan artefak keputusan manajemen ritel.

## Materi inti
Manajemen SDM memastikan organisasi memiliki orang dengan kompetensi, jadwal, dukungan, dan lingkungan kerja yang dibutuhkan. Siklus SDM mencakup perencanaan tenaga kerja, rekrutmen, seleksi, orientasi, pelatihan, penjadwalan, penilaian kinerja, pengembangan, dan retensi.

Perencanaan tenaga kerja harus mengikuti pola trafik, jam sibuk, keterampilan, dan ketentuan ketenagakerjaan. Hindari menyusun jadwal hanya berdasarkan kebiasaan; gunakan data transaksi dan kebutuhan layanan. Pelatihan sebaiknya menggabungkan demonstrasi, praktik terawasi, checklist kompetensi, dan evaluasi.

Penilaian kinerja perlu menggunakan ekspektasi yang jelas, bukti perilaku, hasil kerja, dan percakapan dua arah. Hindari bias recency, halo effect, dan standar yang berbeda antarpegawai. Data personal karyawan harus diakses sesuai kebutuhan dan dilindungi.

Keselamatan dan kesejahteraan merupakan bagian dari kinerja operasional. Beban kerja berlebihan meningkatkan kesalahan, absensi, dan turnover.

## Studi kasus terapan
Toko mengalami antrean pada akhir pekan tetapi kelebihan staf pada pagi hari kerja. Susun rencana tenaga kerja berbasis jam kunjungan dan kompetensi.

## Latihan dan diskusi
Buat matriks kompetensi untuk kasir, pramuniaga, penerimaan barang, dan supervisor.

## Praktikum
Uji dua pola roster dengan jumlah jam kerja yang sama. Bandingkan cakupan jam sibuk dan beban kerja.

## Evaluasi mandiri
1. Jelaskan konsep utama bab dengan kata-kata sendiri.
2. Terapkan konsep pada satu contoh toko dan nyatakan asumsi yang digunakan.
3. Sebutkan data tambahan yang diperlukan sebelum keputusan diterapkan.

## Catatan akademik
Gunakan contoh angka sebagai asumsi latihan, bukan data aktual. Verifikasi peraturan dan sumber terbaru sebelum menerapkannya pada operasi bisnis nyata.$lesson$, '["workforce planning","onboarding","kompetensi","performance review","turnover"]'::jsonb, '{"brief":"Toko mengalami antrean pada akhir pekan tetapi kelebihan staf pada pagi hari kerja. Susun rencana tenaga kerja berbasis jam kunjungan dan kompetensi.","title":"Kasus manajemen ritel","discussion_questions":["Apa masalah inti dan siapa pemangku kepentingannya?","Bukti apa yang tersedia dan apa keterbatasannya?","Alternatif mana yang paling layak dan bagaimana mengukur hasilnya?"]}'::jsonb, '[{"type":"analisis","prompt":"Buat matriks kompetensi untuk kasir, pramuniaga, penerimaan barang, dan supervisor."},{"type":"praktik","prompt":"Uji dua pola roster dengan jumlah jam kerja yang sama. Bandingkan cakupan jam sibuk dan beban kerja."}]'::jsonb, '{"title":"Lab keputusan manajerial","inputs":["kondisi awal","batas anggaran","kapasitas tim"],"outputs":["keputusan","indikator keberhasilan","risiko dan mitigasi"],"description":"Uji dua pola roster dengan jumlah jam kerja yang sama. Bandingkan cakupan jam sibuk dan beban kerja."}'::jsonb),
(12, $lesson$# Etika, tata kelola, dan kepatuhan

## Tujuan bab
Setelah mempelajari bab ini, mahasiswa mampu menjelaskan konsep, menganalisis bukti, dan menghasilkan artefak keputusan manajemen ritel.

## Materi inti
Tata kelola menetapkan bagaimana organisasi diarahkan, diawasi, dan dimintai pertanggungjawaban. Prinsipnya meliputi transparansi, akuntabilitas, tanggung jawab, independensi, dan kewajaran. Etika melampaui kepatuhan minimum: keputusan harus mempertimbangkan dampak terhadap pelanggan, pekerja, pemasok, komunitas, dan lingkungan.

Risiko ritel mencakup manipulasi harga, penyalahgunaan data pelanggan, konflik kepentingan pembelian, kecurangan kas, diskriminasi layanan, produk tidak aman, dan klaim promosi menyesatkan. Kontrol mencakup pemisahan tugas, otorisasi, rekonsiliasi, audit trail, kanal pelaporan, dan tindak lanjut.

Patuhi ketentuan yang berlaku mengenai perlindungan konsumen, data pribadi, ketenagakerjaan, keamanan produk, pajak, dan perizinan. Regulasi dapat berubah; verifikasi naskah resmi terbaru sebelum mengambil keputusan hukum.

Bangun budaya speak-up: laporan risiko ditangani secara rahasia, objektif, dan tanpa pembalasan. Catat insiden dan tindakan korektif.

## Studi kasus terapan
Buyer menerima hadiah pribadi dari pemasok yang sedang mengikuti tender. Identifikasi konflik kepentingan, risiko, dan langkah penanganan yang adil.

## Latihan dan diskusi
Susun kode etik singkat untuk pembelian, pelayanan pelanggan, pengelolaan kas, dan data pelanggan.

## Praktikum
Simulasikan audit transaksi diskon. Tentukan bukti yang diperlukan untuk memeriksa penyalahgunaan wewenang.

## Evaluasi mandiri
1. Jelaskan konsep utama bab dengan kata-kata sendiri.
2. Terapkan konsep pada satu contoh toko dan nyatakan asumsi yang digunakan.
3. Sebutkan data tambahan yang diperlukan sebelum keputusan diterapkan.

## Catatan akademik
Gunakan contoh angka sebagai asumsi latihan, bukan data aktual. Verifikasi peraturan dan sumber terbaru sebelum menerapkannya pada operasi bisnis nyata.$lesson$, '["tata kelola","konflik kepentingan","audit trail","otorisasi","perlindungan konsumen"]'::jsonb, '{"brief":"Buyer menerima hadiah pribadi dari pemasok yang sedang mengikuti tender. Identifikasi konflik kepentingan, risiko, dan langkah penanganan yang adil.","title":"Kasus manajemen ritel","discussion_questions":["Apa masalah inti dan siapa pemangku kepentingannya?","Bukti apa yang tersedia dan apa keterbatasannya?","Alternatif mana yang paling layak dan bagaimana mengukur hasilnya?"]}'::jsonb, '[{"type":"analisis","prompt":"Susun kode etik singkat untuk pembelian, pelayanan pelanggan, pengelolaan kas, dan data pelanggan."},{"type":"praktik","prompt":"Simulasikan audit transaksi diskon. Tentukan bukti yang diperlukan untuk memeriksa penyalahgunaan wewenang."}]'::jsonb, '{"title":"Lab keputusan manajerial","inputs":["kondisi awal","batas anggaran","kapasitas tim"],"outputs":["keputusan","indikator keberhasilan","risiko dan mitigasi"],"description":"Simulasikan audit transaksi diskon. Tentukan bukti yang diperlukan untuk memeriksa penyalahgunaan wewenang."}'::jsonb),
(13, $lesson$# Teknologi dan transformasi digital

## Tujuan bab
Setelah mempelajari bab ini, mahasiswa mampu menjelaskan konsep, menganalisis bukti, dan menghasilkan artefak keputusan manajemen ritel.

## Materi inti
Teknologi mengubah cara ritel memahami pelanggan, mengelola stok, menerima pembayaran, dan memenuhi pesanan. Sistem POS mencatat transaksi; ERP menghubungkan fungsi; CRM mengelola interaksi; WMS mendukung gudang; platform e-commerce dan OMS mengoordinasikan kanal.

Transformasi digital bukan sekadar membeli perangkat lunak. Mulailah dari masalah dan proses, tetapkan pemilik data, standar integrasi, keamanan, pelatihan, serta indikator manfaat. Data yang buruk akan menghasilkan keputusan otomatis yang buruk. Perhatikan kualitas, kelengkapan, konsistensi, ketepatan waktu, dan hak akses.

Otomasi cocok untuk proses berulang dengan aturan jelas. Keputusan yang berdampak pada pelanggan atau pekerja tetap memerlukan pengawasan manusia, jalur koreksi, dan penjelasan. Kelola risiko vendor, downtime, akses tidak sah, kehilangan data, dan ketergantungan platform.

Ukur hasil transformasi melalui waktu proses, akurasi stok, biaya layanan, tingkat adopsi, dan pengalaman pelanggan—bukan jumlah fitur yang dibeli.

## Studi kasus terapan
Toko menerapkan POS baru tetapi staf tetap mencatat stok di spreadsheet terpisah. Rancang tahapan adopsi dan integrasi yang mengurangi input ganda.

## Latihan dan diskusi
Buat peta sistem informasi yang diperlukan toko dengan satu sumber data untuk produk, stok, dan transaksi.

## Praktikum
Simulasikan POS offline. Susun prosedur transaksi sementara, sinkronisasi, rekonsiliasi, dan komunikasi pelanggan.

## Evaluasi mandiri
1. Jelaskan konsep utama bab dengan kata-kata sendiri.
2. Terapkan konsep pada satu contoh toko dan nyatakan asumsi yang digunakan.
3. Sebutkan data tambahan yang diperlukan sebelum keputusan diterapkan.

## Catatan akademik
Gunakan contoh angka sebagai asumsi latihan, bukan data aktual. Verifikasi peraturan dan sumber terbaru sebelum menerapkannya pada operasi bisnis nyata.$lesson$, '["POS","ERP","CRM","OMS","kualitas data","otomasi","keamanan informasi"]'::jsonb, '{"brief":"Toko menerapkan POS baru tetapi staf tetap mencatat stok di spreadsheet terpisah. Rancang tahapan adopsi dan integrasi yang mengurangi input ganda.","title":"Kasus manajemen ritel","discussion_questions":["Apa masalah inti dan siapa pemangku kepentingannya?","Bukti apa yang tersedia dan apa keterbatasannya?","Alternatif mana yang paling layak dan bagaimana mengukur hasilnya?"]}'::jsonb, '[{"type":"analisis","prompt":"Buat peta sistem informasi yang diperlukan toko dengan satu sumber data untuk produk, stok, dan transaksi."},{"type":"praktik","prompt":"Simulasikan POS offline. Susun prosedur transaksi sementara, sinkronisasi, rekonsiliasi, dan komunikasi pelanggan."}]'::jsonb, '{"title":"Lab keputusan manajerial","inputs":["kondisi awal","batas anggaran","kapasitas tim"],"outputs":["keputusan","indikator keberhasilan","risiko dan mitigasi"],"description":"Simulasikan POS offline. Susun prosedur transaksi sementara, sinkronisasi, rekonsiliasi, dan komunikasi pelanggan."}'::jsonb),
(14, $lesson$# Strategi bersaing dan pengalaman pelanggan

## Tujuan bab
Setelah mempelajari bab ini, mahasiswa mampu menjelaskan konsep, menganalisis bukti, dan menghasilkan artefak keputusan manajemen ritel.

## Materi inti
Strategi bersaing menjelaskan pelanggan yang dilayani, nilai unik yang ditawarkan, dan kemampuan yang membuat nilai tersebut konsisten. Pilihan umum meliputi efisiensi biaya, diferensiasi pengalaman atau produk, dan fokus pada segmen tertentu. Strategi harus terlihat pada keputusan lokasi, assortment, harga, layanan, kanal, dan operasi.

Pengalaman pelanggan terbentuk dari seluruh perjalanan: penemuan, pertimbangan, kunjungan, pembelian, pemenuhan, layanan purnajual, dan loyalitas. Petakan pain point menggunakan observasi, wawancara, ulasan, dan data transaksi. Segmentasi membantu memahami kebutuhan berbeda, tetapi jangan membuat stereotip atau menggunakan data pribadi tanpa dasar yang sah.

Ukur conversion, repeat purchase, complaint resolution, basket size, dan customer satisfaction bersama indikator profitabilitas. Program loyalitas harus memberi manfaat yang jelas dan transparan. Promosi jangka pendek tidak boleh merusak kepercayaan atau keberlanjutan margin.

Omnichannel berarti pengalaman dan informasi konsisten lintas kanal, bukan sekadar hadir di banyak platform.

## Studi kasus terapan
Pelanggan melihat stok tersedia di aplikasi, tetapi barang tidak ditemukan di toko. Identifikasi kegagalan pengalaman dan desain perbaikan lintas kanal.

## Latihan dan diskusi
Buat customer journey map untuk pembelian kebutuhan harian, termasuk emosi, hambatan, dan peluang perbaikan.

## Praktikum
Simulasikan kebijakan click-and-collect dan ukur dampak akurasi stok serta waktu pengambilan.

## Evaluasi mandiri
1. Jelaskan konsep utama bab dengan kata-kata sendiri.
2. Terapkan konsep pada satu contoh toko dan nyatakan asumsi yang digunakan.
3. Sebutkan data tambahan yang diperlukan sebelum keputusan diterapkan.

## Catatan akademik
Gunakan contoh angka sebagai asumsi latihan, bukan data aktual. Verifikasi peraturan dan sumber terbaru sebelum menerapkannya pada operasi bisnis nyata.$lesson$, '["value proposition","segmentasi","customer journey","conversion","omnichannel","retensi"]'::jsonb, '{"brief":"Pelanggan melihat stok tersedia di aplikasi, tetapi barang tidak ditemukan di toko. Identifikasi kegagalan pengalaman dan desain perbaikan lintas kanal.","title":"Kasus manajemen ritel","discussion_questions":["Apa masalah inti dan siapa pemangku kepentingannya?","Bukti apa yang tersedia dan apa keterbatasannya?","Alternatif mana yang paling layak dan bagaimana mengukur hasilnya?"]}'::jsonb, '[{"type":"analisis","prompt":"Buat customer journey map untuk pembelian kebutuhan harian, termasuk emosi, hambatan, dan peluang perbaikan."},{"type":"praktik","prompt":"Simulasikan kebijakan click-and-collect dan ukur dampak akurasi stok serta waktu pengambilan."}]'::jsonb, '{"title":"Lab keputusan manajerial","inputs":["kondisi awal","batas anggaran","kapasitas tim"],"outputs":["keputusan","indikator keberhasilan","risiko dan mitigasi"],"description":"Simulasikan kebijakan click-and-collect dan ukur dampak akurasi stok serta waktu pengambilan."}'::jsonb),
(15, $lesson$# Manajemen risiko dan ketahanan usaha

## Tujuan bab
Setelah mempelajari bab ini, mahasiswa mampu menjelaskan konsep, menganalisis bukti, dan menghasilkan artefak keputusan manajemen ritel.

## Materi inti
Manajemen risiko mengenali ketidakpastian yang dapat menghambat sasaran. Risiko dinilai berdasarkan kemungkinan dan dampak, lalu diprioritaskan. Risiko ritel meliputi gangguan pasokan, kebakaran, kehilangan stok, penipuan, gangguan sistem, perubahan permintaan, reputasi, dan keselamatan kerja.

Register risiko mencatat peristiwa, penyebab, konsekuensi, kontrol yang ada, pemilik, tingkat risiko, rencana mitigasi, dan indikator pemicu. Pilihan respons mencakup menghindari, mengurangi, memindahkan melalui kontrak atau asuransi, dan menerima dengan sadar. Kontrol harus sebanding dengan tingkat risiko.

Business continuity plan menentukan proses kritis, sumber daya minimum, komunikasi, pemasok alternatif, pencadangan data, dan prosedur pemulihan. Uji rencana melalui tabletop exercise, bukan hanya menyimpan dokumen.

Ketahanan juga memerlukan pembelajaran setelah insiden: apa yang terjadi, mengapa kontrol gagal, bagaimana dampaknya, dan perubahan apa yang mencegah pengulangan. Hindari menyalahkan individu sebelum memahami sistem.

## Studi kasus terapan
Pemasok utama terlambat mengirim produk penting menjelang hari raya. Buat respons 24 jam dan strategi ketahanan pasokan jangka menengah.

## Latihan dan diskusi
Buat lima risiko prioritas untuk toko dan tetapkan pemilik, indikator awal, serta rencana respons.

## Praktikum
Simulasikan gangguan listrik dan internet selama empat jam. Susun prioritas operasi dan urutan pemulihan.

## Evaluasi mandiri
1. Jelaskan konsep utama bab dengan kata-kata sendiri.
2. Terapkan konsep pada satu contoh toko dan nyatakan asumsi yang digunakan.
3. Sebutkan data tambahan yang diperlukan sebelum keputusan diterapkan.

## Catatan akademik
Gunakan contoh angka sebagai asumsi latihan, bukan data aktual. Verifikasi peraturan dan sumber terbaru sebelum menerapkannya pada operasi bisnis nyata.$lesson$, '["risk register","likelihood","impact","mitigasi","business continuity","recovery"]'::jsonb, '{"brief":"Pemasok utama terlambat mengirim produk penting menjelang hari raya. Buat respons 24 jam dan strategi ketahanan pasokan jangka menengah.","title":"Kasus manajemen ritel","discussion_questions":["Apa masalah inti dan siapa pemangku kepentingannya?","Bukti apa yang tersedia dan apa keterbatasannya?","Alternatif mana yang paling layak dan bagaimana mengukur hasilnya?"]}'::jsonb, '[{"type":"analisis","prompt":"Buat lima risiko prioritas untuk toko dan tetapkan pemilik, indikator awal, serta rencana respons."},{"type":"praktik","prompt":"Simulasikan gangguan listrik dan internet selama empat jam. Susun prioritas operasi dan urutan pemulihan."}]'::jsonb, '{"title":"Lab keputusan manajerial","inputs":["kondisi awal","batas anggaran","kapasitas tim"],"outputs":["keputusan","indikator keberhasilan","risiko dan mitigasi"],"description":"Simulasikan gangguan listrik dan internet selama empat jam. Susun prioritas operasi dan urutan pemulihan."}'::jsonb),
(16, $lesson$# Studi kasus integrasi manajemen ritel

## Tujuan bab
Setelah mempelajari bab ini, mahasiswa mampu menjelaskan konsep, menganalisis bukti, dan menghasilkan artefak keputusan manajemen ritel.

## Materi inti
Bab integrasi menggabungkan perencanaan, organisasi, kepemimpinan, operasi, keuangan, pelanggan, teknologi, dan risiko dalam satu keputusan. Manajer tidak boleh mengoptimalkan satu fungsi tanpa melihat konsekuensi sistem. Diskon dapat menaikkan transaksi tetapi menurunkan margin; pengurangan stok menghemat modal tetapi meningkatkan stock-out.

Gunakan kerangka diagnosis: (1) tetapkan tujuan, (2) kumpulkan data dan batasannya, (3) petakan proses serta pemangku kepentingan, (4) susun alternatif, (5) nilai dampak finansial dan nonfinansial, (6) pilih uji coba, (7) ukur hasil, dan (8) dokumentasikan pembelajaran.

Kasus integrasi harus memuat konteks, data, pertanyaan keputusan, batasan, dan rubrik. Jangan menganggap satu jawaban selalu benar; nilai kualitas alasan, penggunaan bukti, kelayakan eksekusi, dan mitigasi risiko.

Saat membandingkan praktik Indonesia dan global, perhatikan perbedaan daya beli, infrastruktur, regulasi, kebiasaan belanja, dan struktur pasokan. Hindari menyalin model tanpa adaptasi.

## Studi kasus terapan
Sebuah toko lokal ingin membuka cabang kedua. Penjualan tumbuh, tetapi arus kas ketat, SOP belum konsisten, dan data pelanggan tersebar. Buat rekomendasi go/no-go dengan syarat.

## Latihan dan diskusi
Tulis memo keputusan maksimal dua halaman berisi masalah, bukti, alternatif, rekomendasi, risiko, dan KPI.

## Praktikum
Bangun skenario ekspansi satu cabang dengan asumsi trafik, margin, biaya sewa, staf, dan modal kerja.

## Evaluasi mandiri
1. Jelaskan konsep utama bab dengan kata-kata sendiri.
2. Terapkan konsep pada satu contoh toko dan nyatakan asumsi yang digunakan.
3. Sebutkan data tambahan yang diperlukan sebelum keputusan diterapkan.

## Catatan akademik
Gunakan contoh angka sebagai asumsi latihan, bukan data aktual. Verifikasi peraturan dan sumber terbaru sebelum menerapkannya pada operasi bisnis nyata.$lesson$, '["analisis kasus","trade-off","kelayakan","bukti","rekomendasi","mitigasi"]'::jsonb, '{"brief":"Sebuah toko lokal ingin membuka cabang kedua. Penjualan tumbuh, tetapi arus kas ketat, SOP belum konsisten, dan data pelanggan tersebar. Buat rekomendasi go/no-go dengan syarat.","title":"Kasus manajemen ritel","discussion_questions":["Apa masalah inti dan siapa pemangku kepentingannya?","Bukti apa yang tersedia dan apa keterbatasannya?","Alternatif mana yang paling layak dan bagaimana mengukur hasilnya?"]}'::jsonb, '[{"type":"analisis","prompt":"Tulis memo keputusan maksimal dua halaman berisi masalah, bukti, alternatif, rekomendasi, risiko, dan KPI."},{"type":"praktik","prompt":"Bangun skenario ekspansi satu cabang dengan asumsi trafik, margin, biaya sewa, staf, dan modal kerja."}]'::jsonb, '{"title":"Lab keputusan manajerial","inputs":["kondisi awal","batas anggaran","kapasitas tim"],"outputs":["keputusan","indikator keberhasilan","risiko dan mitigasi"],"description":"Bangun skenario ekspansi satu cabang dengan asumsi trafik, margin, biaya sewa, staf, dan modal kerja."}'::jsonb)
) as v(chapter_number,content,key_terms,case_study,exercises,simulation)
where c.document_id='ef4768c3-b1e1-403a-9676-e252312291fd'::uuid and c.chapter_number=v.chapter_number;

insert into public.retail_course_sources (chapter_id,source_type,title,authors,publication,publication_year,url,citation,access_note)
select c.id,s.source_type,s.title,s.authors,s.publication,s.publication_year,s.url,s.citation,s.access_note
from public.retail_course_chapters c
cross join (values
('book','Principles of Management','David S. Bright, Anastasia H. Cortes et al.','OpenStax',2019,'https://openstax.org/details/books/principles-management','Bright, D. S., Cortes, A. H., et al. (2019). Principles of Management. OpenStax.','Open textbook; consult relevant chapters on management foundations, planning, organization, leadership and control.'),
('book','Management','Stephen P. Robbins and Mary Coulter','Pearson',2021,'https://www.pearson.com/en-us/subject-catalog/p/management/P200000006051','Robbins, S. P., & Coulter, M. (2021). Management (15th ed.). Pearson.','Textbook reference; verify edition and access through institutional library.')
) as s(source_type,title,authors,publication,publication_year,url,citation,access_note)
where c.document_id='ef4768c3-b1e1-403a-9676-e252312291fd'::uuid
and not exists(select 1 from public.retail_course_sources x where x.chapter_id=c.id and x.title=s.title);
