-- ORBITRA teaching draft: Pengantar Ekonomi Makro, Semester 5.
-- Instructor review required before publication.
update public.retail_course_chapters c set title=v.title,content=v.content,key_terms=v.key_terms,case_study=v.case_study,exercises=v.exercises,simulation=v.simulation,publication_status='review',updated_at=now() from (values
(1, 'Pengantar ekonomi makro dan indikator nasional', $lesson$# Pengantar ekonomi makro dan indikator nasional

## Capaian pembelajaran
Mahasiswa mampu membaca indikator makroekonomi, memahami jalur transmisinya, dan menerjemahkan skenario ekonomi menjadi keputusan bisnis ritel yang terukur.

## Materi inti
Ekonomi makro mempelajari perekonomian secara agregat, termasuk output, inflasi, pengangguran, suku bunga, nilai tukar, dan kebijakan pemerintah. Bagi ritel, kondisi makro memengaruhi daya beli, biaya pemasok, permintaan kategori, biaya pendanaan, dan nilai persediaan.

Gunakan indikator makro sebagai konteks keputusan, bukan sinyal tunggal. Perhatikan periode, revisi data, definisi, dan sumber resmi. Bedakan data aktual, proyeksi, dan ekspektasi pasar.

## Studi kasus
Inflasi naik sementara penjualan nominal meningkat. Tentukan data tambahan yang dibutuhkan.

## Praktikum
Buat peta indikator makro dan relevansinya untuk ritel.

## Evaluasi mandiri
1. Cantumkan sumber, tanggal rilis, periode, dan definisi data.
2. Pisahkan fakta, ekspektasi, dan skenario.
3. Jelaskan jalur transmisi, sensitivitas, serta batas kesimpulan.

## Catatan akademik
Gunakan publikasi resmi BPS, Bank Indonesia, Kementerian Keuangan, dan lembaga berwenang. Data dapat direvisi; catat vintage dan jangan menganggap skenario sebagai kepastian.$lesson$, '["PDB","inflasi","suku bunga","kurs","konsumsi","siklus bisnis"]'::jsonb, '{"title":"Pengantar ekonomi makro dan indikator nasional","brief":"Inflasi naik sementara penjualan nominal meningkat. Tentukan data tambahan yang dibutuhkan.","discussion_questions":["Indikator apa yang paling relevan untuk keputusan ritel?","Apa jalur transmisi dan jeda dampaknya?","Bagaimana skenario dan sensitivitas diuji?"]}'::jsonb, '[{"type":"analisis","prompt":"Inflasi naik sementara penjualan nominal meningkat. Tentukan data tambahan yang dibutuhkan."},{"type":"praktikum","prompt":"Buat peta indikator makro dan relevansinya untuk ritel."}]'::jsonb, '{"title":"Lab analisis makro ritel","description":"Buat peta indikator makro dan relevansinya untuk ritel.","inputs":["indikator makro resmi","data kategori dan biaya","asumsi skenario"],"outputs":["dashboard makro","skenario bisnis","rencana mitigasi"]}'::jsonb),
(2, 'Produk domestik bruto dan pertumbuhan ekonomi', $lesson$# Produk domestik bruto dan pertumbuhan ekonomi

## Capaian pembelajaran
Mahasiswa mampu membaca indikator makroekonomi, memahami jalur transmisinya, dan menerjemahkan skenario ekonomi menjadi keputusan bisnis ritel yang terukur.

## Materi inti
Produk Domestik Bruto mengukur nilai tambah barang dan jasa akhir yang diproduksi dalam suatu perekonomian selama periode tertentu. Pertumbuhan PDB dapat dilihat secara riil atau nominal; inflasi membuat keduanya berbeda. Komponen pengeluaran mencakup konsumsi, investasi, belanja pemerintah, dan ekspor neto.

Pertumbuhan ekonomi agregat tidak merata pada semua sektor dan rumah tangga. Ritel perlu melihat komposisi konsumsi, wilayah, dan kategori. Jangan menyimpulkan penjualan satu toko hanya dari angka PDB nasional.

## Studi kasus
PDB tumbuh tetapi toko mengalami penurunan transaksi. Jelaskan perbedaan agregat dan lokal.

## Praktikum
Bandingkan pertumbuhan PDB riil dan nominal.

## Evaluasi mandiri
1. Cantumkan sumber, tanggal rilis, periode, dan definisi data.
2. Pisahkan fakta, ekspektasi, dan skenario.
3. Jelaskan jalur transmisi, sensitivitas, serta batas kesimpulan.

## Catatan akademik
Gunakan publikasi resmi BPS, Bank Indonesia, Kementerian Keuangan, dan lembaga berwenang. Data dapat direvisi; catat vintage dan jangan menganggap skenario sebagai kepastian.$lesson$, '["PDB","inflasi","suku bunga","kurs","konsumsi","siklus bisnis"]'::jsonb, '{"title":"Produk domestik bruto dan pertumbuhan ekonomi","brief":"PDB tumbuh tetapi toko mengalami penurunan transaksi. Jelaskan perbedaan agregat dan lokal.","discussion_questions":["Indikator apa yang paling relevan untuk keputusan ritel?","Apa jalur transmisi dan jeda dampaknya?","Bagaimana skenario dan sensitivitas diuji?"]}'::jsonb, '[{"type":"analisis","prompt":"PDB tumbuh tetapi toko mengalami penurunan transaksi. Jelaskan perbedaan agregat dan lokal."},{"type":"praktikum","prompt":"Bandingkan pertumbuhan PDB riil dan nominal."}]'::jsonb, '{"title":"Lab analisis makro ritel","description":"Bandingkan pertumbuhan PDB riil dan nominal.","inputs":["indikator makro resmi","data kategori dan biaya","asumsi skenario"],"outputs":["dashboard makro","skenario bisnis","rencana mitigasi"]}'::jsonb),
(3, 'Inflasi, indeks harga, dan daya beli', $lesson$# Inflasi, indeks harga, dan daya beli

## Capaian pembelajaran
Mahasiswa mampu membaca indikator makroekonomi, memahami jalur transmisinya, dan menerjemahkan skenario ekonomi menjadi keputusan bisnis ritel yang terukur.

## Materi inti
Inflasi mengukur kenaikan tingkat harga secara umum selama periode. Indeks Harga Konsumen menggambarkan perubahan harga keranjang konsumsi; inflasi inti, administered prices, dan volatile food dapat memberi konteks berbeda. Inflasi menekan daya beli jika pendapatan tidak tumbuh sebanding.

Ritel perlu membedakan perubahan harga jual, HPP, dan volume riil. Gunakan data resmi dan periode yang tepat. Kenaikan omzet nominal tidak selalu berarti peningkatan unit terjual.

## Studi kasus
Omzet meningkat saat inflasi tinggi tetapi unit turun. Analisis daya beli.

## Praktikum
Analisis inflasi dan perubahan harga kategori.

## Evaluasi mandiri
1. Cantumkan sumber, tanggal rilis, periode, dan definisi data.
2. Pisahkan fakta, ekspektasi, dan skenario.
3. Jelaskan jalur transmisi, sensitivitas, serta batas kesimpulan.

## Catatan akademik
Gunakan publikasi resmi BPS, Bank Indonesia, Kementerian Keuangan, dan lembaga berwenang. Data dapat direvisi; catat vintage dan jangan menganggap skenario sebagai kepastian.$lesson$, '["PDB","inflasi","suku bunga","kurs","konsumsi","siklus bisnis"]'::jsonb, '{"title":"Inflasi, indeks harga, dan daya beli","brief":"Omzet meningkat saat inflasi tinggi tetapi unit turun. Analisis daya beli.","discussion_questions":["Indikator apa yang paling relevan untuk keputusan ritel?","Apa jalur transmisi dan jeda dampaknya?","Bagaimana skenario dan sensitivitas diuji?"]}'::jsonb, '[{"type":"analisis","prompt":"Omzet meningkat saat inflasi tinggi tetapi unit turun. Analisis daya beli."},{"type":"praktikum","prompt":"Analisis inflasi dan perubahan harga kategori."}]'::jsonb, '{"title":"Lab analisis makro ritel","description":"Analisis inflasi dan perubahan harga kategori.","inputs":["indikator makro resmi","data kategori dan biaya","asumsi skenario"],"outputs":["dashboard makro","skenario bisnis","rencana mitigasi"]}'::jsonb),
(4, 'Pengangguran dan pasar tenaga kerja', $lesson$# Pengangguran dan pasar tenaga kerja

## Capaian pembelajaran
Mahasiswa mampu membaca indikator makroekonomi, memahami jalur transmisinya, dan menerjemahkan skenario ekonomi menjadi keputusan bisnis ritel yang terukur.

## Materi inti
Pengangguran mengukur bagian angkatan kerja yang tidak bekerja dan mencari pekerjaan sesuai definisi statistik. Kondisi pasar kerja memengaruhi pendapatan rumah tangga, konsumsi, biaya tenaga kerja, dan ketersediaan staf. Upah nominal dan riil memiliki makna berbeda.

Data agregat perlu dibaca bersama partisipasi angkatan kerja, jam kerja, informalitas, dan wilayah. Ritel harus tetap mematuhi aturan ketenagakerjaan ketika menyesuaikan jadwal dan biaya.

## Studi kasus
Pengangguran wilayah naik dan traffic toko berubah. Susun hipotesis.

## Praktikum
Buat ringkasan pasar tenaga kerja dan implikasi toko.

## Evaluasi mandiri
1. Cantumkan sumber, tanggal rilis, periode, dan definisi data.
2. Pisahkan fakta, ekspektasi, dan skenario.
3. Jelaskan jalur transmisi, sensitivitas, serta batas kesimpulan.

## Catatan akademik
Gunakan publikasi resmi BPS, Bank Indonesia, Kementerian Keuangan, dan lembaga berwenang. Data dapat direvisi; catat vintage dan jangan menganggap skenario sebagai kepastian.$lesson$, '["PDB","inflasi","suku bunga","kurs","konsumsi","siklus bisnis"]'::jsonb, '{"title":"Pengangguran dan pasar tenaga kerja","brief":"Pengangguran wilayah naik dan traffic toko berubah. Susun hipotesis.","discussion_questions":["Indikator apa yang paling relevan untuk keputusan ritel?","Apa jalur transmisi dan jeda dampaknya?","Bagaimana skenario dan sensitivitas diuji?"]}'::jsonb, '[{"type":"analisis","prompt":"Pengangguran wilayah naik dan traffic toko berubah. Susun hipotesis."},{"type":"praktikum","prompt":"Buat ringkasan pasar tenaga kerja dan implikasi toko."}]'::jsonb, '{"title":"Lab analisis makro ritel","description":"Buat ringkasan pasar tenaga kerja dan implikasi toko.","inputs":["indikator makro resmi","data kategori dan biaya","asumsi skenario"],"outputs":["dashboard makro","skenario bisnis","rencana mitigasi"]}'::jsonb),
(5, 'Siklus bisnis dan output gap', $lesson$# Siklus bisnis dan output gap

## Capaian pembelajaran
Mahasiswa mampu membaca indikator makroekonomi, memahami jalur transmisinya, dan menerjemahkan skenario ekonomi menjadi keputusan bisnis ritel yang terukur.

## Materi inti
Siklus bisnis menggambarkan fluktuasi aktivitas ekonomi melalui ekspansi, puncak, kontraksi, dan pemulihan. Output gap membandingkan output aktual dengan potensi estimasi. Indikator leading, coincident, dan lagging memberi sinyal pada waktu berbeda.

Ritel dapat mengalami dampak yang berbeda menurut kategori, harga, dan segmen. Susun skenario permintaan, persediaan, dan kas tanpa menganggap titik balik ekonomi dapat diprediksi dengan tepat.

## Studi kasus
Leading indicator melemah tetapi penjualan masih kuat. Rancang skenario.

## Praktikum
Buat dashboard leading, coincident, dan lagging indicators.

## Evaluasi mandiri
1. Cantumkan sumber, tanggal rilis, periode, dan definisi data.
2. Pisahkan fakta, ekspektasi, dan skenario.
3. Jelaskan jalur transmisi, sensitivitas, serta batas kesimpulan.

## Catatan akademik
Gunakan publikasi resmi BPS, Bank Indonesia, Kementerian Keuangan, dan lembaga berwenang. Data dapat direvisi; catat vintage dan jangan menganggap skenario sebagai kepastian.$lesson$, '["PDB","inflasi","suku bunga","kurs","konsumsi","siklus bisnis"]'::jsonb, '{"title":"Siklus bisnis dan output gap","brief":"Leading indicator melemah tetapi penjualan masih kuat. Rancang skenario.","discussion_questions":["Indikator apa yang paling relevan untuk keputusan ritel?","Apa jalur transmisi dan jeda dampaknya?","Bagaimana skenario dan sensitivitas diuji?"]}'::jsonb, '[{"type":"analisis","prompt":"Leading indicator melemah tetapi penjualan masih kuat. Rancang skenario."},{"type":"praktikum","prompt":"Buat dashboard leading, coincident, dan lagging indicators."}]'::jsonb, '{"title":"Lab analisis makro ritel","description":"Buat dashboard leading, coincident, dan lagging indicators.","inputs":["indikator makro resmi","data kategori dan biaya","asumsi skenario"],"outputs":["dashboard makro","skenario bisnis","rencana mitigasi"]}'::jsonb),
(6, 'Konsumsi, tabungan, dan investasi', $lesson$# Konsumsi, tabungan, dan investasi

## Capaian pembelajaran
Mahasiswa mampu membaca indikator makroekonomi, memahami jalur transmisinya, dan menerjemahkan skenario ekonomi menjadi keputusan bisnis ritel yang terukur.

## Materi inti
Konsumsi rumah tangga dipengaruhi pendapatan disposabel, kekayaan, ekspektasi, akses kredit, dan suku bunga. Tabungan dapat meningkat saat ketidakpastian naik. Investasi perusahaan dipengaruhi biaya modal, prospek permintaan, dan ekspektasi.

Perubahan konsumsi dapat menggeser bauran kategori dari discretionary ke kebutuhan. Pantau basket size, frekuensi, trade-down, dan promosi. Jangan menyimpulkan perubahan preferensi hanya dari satu periode.

## Studi kasus
Rumah tangga beralih ke ukuran kemasan lebih kecil. Analisis konsumsi riil.

## Praktikum
Analisis komposisi konsumsi rumah tangga.

## Evaluasi mandiri
1. Cantumkan sumber, tanggal rilis, periode, dan definisi data.
2. Pisahkan fakta, ekspektasi, dan skenario.
3. Jelaskan jalur transmisi, sensitivitas, serta batas kesimpulan.

## Catatan akademik
Gunakan publikasi resmi BPS, Bank Indonesia, Kementerian Keuangan, dan lembaga berwenang. Data dapat direvisi; catat vintage dan jangan menganggap skenario sebagai kepastian.$lesson$, '["PDB","inflasi","suku bunga","kurs","konsumsi","siklus bisnis"]'::jsonb, '{"title":"Konsumsi, tabungan, dan investasi","brief":"Rumah tangga beralih ke ukuran kemasan lebih kecil. Analisis konsumsi riil.","discussion_questions":["Indikator apa yang paling relevan untuk keputusan ritel?","Apa jalur transmisi dan jeda dampaknya?","Bagaimana skenario dan sensitivitas diuji?"]}'::jsonb, '[{"type":"analisis","prompt":"Rumah tangga beralih ke ukuran kemasan lebih kecil. Analisis konsumsi riil."},{"type":"praktikum","prompt":"Analisis komposisi konsumsi rumah tangga."}]'::jsonb, '{"title":"Lab analisis makro ritel","description":"Analisis komposisi konsumsi rumah tangga.","inputs":["indikator makro resmi","data kategori dan biaya","asumsi skenario"],"outputs":["dashboard makro","skenario bisnis","rencana mitigasi"]}'::jsonb),
(7, 'Kebijakan fiskal dan anggaran negara', $lesson$# Kebijakan fiskal dan anggaran negara

## Capaian pembelajaran
Mahasiswa mampu membaca indikator makroekonomi, memahami jalur transmisinya, dan menerjemahkan skenario ekonomi menjadi keputusan bisnis ritel yang terukur.

## Materi inti
Kebijakan fiskal menggunakan belanja, pajak, dan transfer untuk memengaruhi aktivitas ekonomi dan distribusi. Defisit dan utang publik memiliki implikasi antarwaktu. Dampak fiskal pada ritel dapat melalui bantuan sosial, proyek, pajak, dan pendapatan rumah tangga.

Analisis perlu memperhatikan waktu pelaksanaan, sasaran, pembiayaan, dan respons sektor swasta. Pisahkan fakta kebijakan yang telah diumumkan dari skenario yang belum diputuskan.

## Studi kasus
Perubahan pajak memengaruhi harga produk tertentu. Buat skenario fiskal.

## Praktikum
Buat policy brief dampak fiskal pada kategori ritel.

## Evaluasi mandiri
1. Cantumkan sumber, tanggal rilis, periode, dan definisi data.
2. Pisahkan fakta, ekspektasi, dan skenario.
3. Jelaskan jalur transmisi, sensitivitas, serta batas kesimpulan.

## Catatan akademik
Gunakan publikasi resmi BPS, Bank Indonesia, Kementerian Keuangan, dan lembaga berwenang. Data dapat direvisi; catat vintage dan jangan menganggap skenario sebagai kepastian.$lesson$, '["PDB","inflasi","suku bunga","kurs","konsumsi","siklus bisnis"]'::jsonb, '{"title":"Kebijakan fiskal dan anggaran negara","brief":"Perubahan pajak memengaruhi harga produk tertentu. Buat skenario fiskal.","discussion_questions":["Indikator apa yang paling relevan untuk keputusan ritel?","Apa jalur transmisi dan jeda dampaknya?","Bagaimana skenario dan sensitivitas diuji?"]}'::jsonb, '[{"type":"analisis","prompt":"Perubahan pajak memengaruhi harga produk tertentu. Buat skenario fiskal."},{"type":"praktikum","prompt":"Buat policy brief dampak fiskal pada kategori ritel."}]'::jsonb, '{"title":"Lab analisis makro ritel","description":"Buat policy brief dampak fiskal pada kategori ritel.","inputs":["indikator makro resmi","data kategori dan biaya","asumsi skenario"],"outputs":["dashboard makro","skenario bisnis","rencana mitigasi"]}'::jsonb),
(8, 'Kebijakan moneter dan suku bunga', $lesson$# Kebijakan moneter dan suku bunga

## Capaian pembelajaran
Mahasiswa mampu membaca indikator makroekonomi, memahami jalur transmisinya, dan menerjemahkan skenario ekonomi menjadi keputusan bisnis ritel yang terukur.

## Materi inti
Kebijakan moneter memengaruhi kondisi likuiditas, suku bunga, kredit, dan ekspektasi untuk menjaga stabilitas sesuai mandat bank sentral. Perubahan suku bunga dapat memengaruhi cicilan, biaya modal, kurs, dan permintaan.

Transmisi berlangsung dengan jeda dan tidak seragam. Ritel perlu mengukur eksposur pinjaman, kebutuhan modal kerja, dan sensitivitas pelanggan terhadap pembiayaan. Jangan menyamakan perubahan suku bunga kebijakan dengan perubahan biaya kredit setiap perusahaan.

## Studi kasus
Suku bunga naik dan pembiayaan pelanggan melambat. Evaluasi kategori terdampak.

## Praktikum
Petakan kanal transmisi kebijakan moneter ke bisnis.

## Evaluasi mandiri
1. Cantumkan sumber, tanggal rilis, periode, dan definisi data.
2. Pisahkan fakta, ekspektasi, dan skenario.
3. Jelaskan jalur transmisi, sensitivitas, serta batas kesimpulan.

## Catatan akademik
Gunakan publikasi resmi BPS, Bank Indonesia, Kementerian Keuangan, dan lembaga berwenang. Data dapat direvisi; catat vintage dan jangan menganggap skenario sebagai kepastian.$lesson$, '["PDB","inflasi","suku bunga","kurs","konsumsi","siklus bisnis"]'::jsonb, '{"title":"Kebijakan moneter dan suku bunga","brief":"Suku bunga naik dan pembiayaan pelanggan melambat. Evaluasi kategori terdampak.","discussion_questions":["Indikator apa yang paling relevan untuk keputusan ritel?","Apa jalur transmisi dan jeda dampaknya?","Bagaimana skenario dan sensitivitas diuji?"]}'::jsonb, '[{"type":"analisis","prompt":"Suku bunga naik dan pembiayaan pelanggan melambat. Evaluasi kategori terdampak."},{"type":"praktikum","prompt":"Petakan kanal transmisi kebijakan moneter ke bisnis."}]'::jsonb, '{"title":"Lab analisis makro ritel","description":"Petakan kanal transmisi kebijakan moneter ke bisnis.","inputs":["indikator makro resmi","data kategori dan biaya","asumsi skenario"],"outputs":["dashboard makro","skenario bisnis","rencana mitigasi"]}'::jsonb),
(9, 'Nilai tukar dan perdagangan internasional', $lesson$# Nilai tukar dan perdagangan internasional

## Capaian pembelajaran
Mahasiswa mampu membaca indikator makroekonomi, memahami jalur transmisinya, dan menerjemahkan skenario ekonomi menjadi keputusan bisnis ritel yang terukur.

## Materi inti
Nilai tukar memengaruhi harga barang impor, bahan baku, freight, dan daya saing ekspor. Depresiasi mata uang domestik dapat menaikkan biaya impor tetapi dampaknya tergantung kontrak, hedging, stok, dan pass-through harga.

Periksa kurs transaksi, tanggal pengakuan, mata uang kontrak, dan waktu pembayaran. Buat skenario sensitivitas, jangan menganggap seluruh perubahan kurs langsung diteruskan ke harga jual.

## Studi kasus
Kurs melemah dan pemasok impor menaikkan harga. Hitung sensitivitas.

## Praktikum
Buat sensitivitas HPP terhadap perubahan kurs.

## Evaluasi mandiri
1. Cantumkan sumber, tanggal rilis, periode, dan definisi data.
2. Pisahkan fakta, ekspektasi, dan skenario.
3. Jelaskan jalur transmisi, sensitivitas, serta batas kesimpulan.

## Catatan akademik
Gunakan publikasi resmi BPS, Bank Indonesia, Kementerian Keuangan, dan lembaga berwenang. Data dapat direvisi; catat vintage dan jangan menganggap skenario sebagai kepastian.$lesson$, '["PDB","inflasi","suku bunga","kurs","konsumsi","siklus bisnis"]'::jsonb, '{"title":"Nilai tukar dan perdagangan internasional","brief":"Kurs melemah dan pemasok impor menaikkan harga. Hitung sensitivitas.","discussion_questions":["Indikator apa yang paling relevan untuk keputusan ritel?","Apa jalur transmisi dan jeda dampaknya?","Bagaimana skenario dan sensitivitas diuji?"]}'::jsonb, '[{"type":"analisis","prompt":"Kurs melemah dan pemasok impor menaikkan harga. Hitung sensitivitas."},{"type":"praktikum","prompt":"Buat sensitivitas HPP terhadap perubahan kurs."}]'::jsonb, '{"title":"Lab analisis makro ritel","description":"Buat sensitivitas HPP terhadap perubahan kurs.","inputs":["indikator makro resmi","data kategori dan biaya","asumsi skenario"],"outputs":["dashboard makro","skenario bisnis","rencana mitigasi"]}'::jsonb),
(10, 'Neraca pembayaran dan arus modal', $lesson$# Neraca pembayaran dan arus modal

## Capaian pembelajaran
Mahasiswa mampu membaca indikator makroekonomi, memahami jalur transmisinya, dan menerjemahkan skenario ekonomi menjadi keputusan bisnis ritel yang terukur.

## Materi inti
Neraca pembayaran mencatat transaksi ekonomi antara penduduk dan nonpenduduk. Komponen utama mencakup transaksi berjalan, modal, dan finansial. Arus modal dan cadangan devisa dapat memengaruhi kondisi eksternal dan nilai tukar.

Interpretasi memerlukan konteks dan periode. Ritel tidak dapat menyimpulkan kondisi satu perusahaan dari neraca pembayaran nasional, tetapi dapat menggunakannya untuk memahami risiko impor, kurs, dan permintaan.

## Studi kasus
Arus modal berubah dan kurs bergejolak. Tentukan risiko bisnis yang relevan.

## Praktikum
Baca ringkasan neraca pembayaran dan implikasinya.

## Evaluasi mandiri
1. Cantumkan sumber, tanggal rilis, periode, dan definisi data.
2. Pisahkan fakta, ekspektasi, dan skenario.
3. Jelaskan jalur transmisi, sensitivitas, serta batas kesimpulan.

## Catatan akademik
Gunakan publikasi resmi BPS, Bank Indonesia, Kementerian Keuangan, dan lembaga berwenang. Data dapat direvisi; catat vintage dan jangan menganggap skenario sebagai kepastian.$lesson$, '["PDB","inflasi","suku bunga","kurs","konsumsi","siklus bisnis"]'::jsonb, '{"title":"Neraca pembayaran dan arus modal","brief":"Arus modal berubah dan kurs bergejolak. Tentukan risiko bisnis yang relevan.","discussion_questions":["Indikator apa yang paling relevan untuk keputusan ritel?","Apa jalur transmisi dan jeda dampaknya?","Bagaimana skenario dan sensitivitas diuji?"]}'::jsonb, '[{"type":"analisis","prompt":"Arus modal berubah dan kurs bergejolak. Tentukan risiko bisnis yang relevan."},{"type":"praktikum","prompt":"Baca ringkasan neraca pembayaran dan implikasinya."}]'::jsonb, '{"title":"Lab analisis makro ritel","description":"Baca ringkasan neraca pembayaran dan implikasinya.","inputs":["indikator makro resmi","data kategori dan biaya","asumsi skenario"],"outputs":["dashboard makro","skenario bisnis","rencana mitigasi"]}'::jsonb),
(11, 'Permintaan agregat dan penawaran agregat', $lesson$# Permintaan agregat dan penawaran agregat

## Capaian pembelajaran
Mahasiswa mampu membaca indikator makroekonomi, memahami jalur transmisinya, dan menerjemahkan skenario ekonomi menjadi keputusan bisnis ritel yang terukur.

## Materi inti
Permintaan agregat merangkum pengeluaran pada tingkat perekonomian; penawaran agregat menggambarkan output yang ditawarkan pada berbagai tingkat harga. Guncangan permintaan dan penawaran dapat menghasilkan kombinasi inflasi dan pertumbuhan yang berbeda.

Gangguan pasokan dapat menaikkan biaya sekaligus menekan volume, sedangkan stimulus permintaan dapat meningkatkan penjualan tetapi juga harga. Ritel perlu memisahkan perubahan volume, harga, dan bauran.

## Studi kasus
Biaya energi naik dan permintaan melemah. Analisis guncangan penawaran dan permintaan.

## Praktikum
Gambarkan skenario AD-AS untuk shock biaya energi.

## Evaluasi mandiri
1. Cantumkan sumber, tanggal rilis, periode, dan definisi data.
2. Pisahkan fakta, ekspektasi, dan skenario.
3. Jelaskan jalur transmisi, sensitivitas, serta batas kesimpulan.

## Catatan akademik
Gunakan publikasi resmi BPS, Bank Indonesia, Kementerian Keuangan, dan lembaga berwenang. Data dapat direvisi; catat vintage dan jangan menganggap skenario sebagai kepastian.$lesson$, '["PDB","inflasi","suku bunga","kurs","konsumsi","siklus bisnis"]'::jsonb, '{"title":"Permintaan agregat dan penawaran agregat","brief":"Biaya energi naik dan permintaan melemah. Analisis guncangan penawaran dan permintaan.","discussion_questions":["Indikator apa yang paling relevan untuk keputusan ritel?","Apa jalur transmisi dan jeda dampaknya?","Bagaimana skenario dan sensitivitas diuji?"]}'::jsonb, '[{"type":"analisis","prompt":"Biaya energi naik dan permintaan melemah. Analisis guncangan penawaran dan permintaan."},{"type":"praktikum","prompt":"Gambarkan skenario AD-AS untuk shock biaya energi."}]'::jsonb, '{"title":"Lab analisis makro ritel","description":"Gambarkan skenario AD-AS untuk shock biaya energi.","inputs":["indikator makro resmi","data kategori dan biaya","asumsi skenario"],"outputs":["dashboard makro","skenario bisnis","rencana mitigasi"]}'::jsonb),
(12, 'Produktivitas, teknologi, dan pertumbuhan jangka panjang', $lesson$# Produktivitas, teknologi, dan pertumbuhan jangka panjang

## Capaian pembelajaran
Mahasiswa mampu membaca indikator makroekonomi, memahami jalur transmisinya, dan menerjemahkan skenario ekonomi menjadi keputusan bisnis ritel yang terukur.

## Materi inti
Produktivitas jangka panjang dipengaruhi modal, keterampilan, teknologi, institusi, infrastruktur, dan inovasi. Adopsi teknologi dapat mengubah biaya operasi, kualitas layanan, dan struktur pekerjaan. Manfaat tidak otomatis muncul tanpa pelatihan, proses, dan tata kelola.

Ritel dapat mengukur produktivitas per jam kerja, per meter persegi, dan per transaksi. Perhatikan kualitas dan keselamatan agar pengukuran tidak mendorong perilaku buruk.

## Studi kasus
Investasi teknologi meningkatkan output per jam tetapi keluhan naik. Evaluasi produktivitas.

## Praktikum
Hitung produktivitas tenaga kerja sebelum dan sesudah teknologi.

## Evaluasi mandiri
1. Cantumkan sumber, tanggal rilis, periode, dan definisi data.
2. Pisahkan fakta, ekspektasi, dan skenario.
3. Jelaskan jalur transmisi, sensitivitas, serta batas kesimpulan.

## Catatan akademik
Gunakan publikasi resmi BPS, Bank Indonesia, Kementerian Keuangan, dan lembaga berwenang. Data dapat direvisi; catat vintage dan jangan menganggap skenario sebagai kepastian.$lesson$, '["PDB","inflasi","suku bunga","kurs","konsumsi","siklus bisnis"]'::jsonb, '{"title":"Produktivitas, teknologi, dan pertumbuhan jangka panjang","brief":"Investasi teknologi meningkatkan output per jam tetapi keluhan naik. Evaluasi produktivitas.","discussion_questions":["Indikator apa yang paling relevan untuk keputusan ritel?","Apa jalur transmisi dan jeda dampaknya?","Bagaimana skenario dan sensitivitas diuji?"]}'::jsonb, '[{"type":"analisis","prompt":"Investasi teknologi meningkatkan output per jam tetapi keluhan naik. Evaluasi produktivitas."},{"type":"praktikum","prompt":"Hitung produktivitas tenaga kerja sebelum dan sesudah teknologi."}]'::jsonb, '{"title":"Lab analisis makro ritel","description":"Hitung produktivitas tenaga kerja sebelum dan sesudah teknologi.","inputs":["indikator makro resmi","data kategori dan biaya","asumsi skenario"],"outputs":["dashboard makro","skenario bisnis","rencana mitigasi"]}'::jsonb),
(13, 'Guncangan ekonomi dan transmisi ke sektor ritel', $lesson$# Guncangan ekonomi dan transmisi ke sektor ritel

## Capaian pembelajaran
Mahasiswa mampu membaca indikator makroekonomi, memahami jalur transmisinya, dan menerjemahkan skenario ekonomi menjadi keputusan bisnis ritel yang terukur.

## Materi inti
Guncangan makro seperti kenaikan harga energi, bencana, gangguan pasokan, atau perubahan suku bunga memengaruhi ritel melalui biaya, pendapatan, dan ekspektasi. Efek berbeda menurut kategori dan ketergantungan impor.

Petakan eksposur, indikator dini, jeda transmisi, dan mitigasi. Gunakan skenario downside dan buffer yang proporsional. Jangan menyajikan satu proyeksi sebagai kepastian.

## Studi kasus
Gangguan pasokan meningkatkan HPP dan lead time. Buat mitigasi.

## Praktikum
Buat risk register untuk tiga guncangan makro.

## Evaluasi mandiri
1. Cantumkan sumber, tanggal rilis, periode, dan definisi data.
2. Pisahkan fakta, ekspektasi, dan skenario.
3. Jelaskan jalur transmisi, sensitivitas, serta batas kesimpulan.

## Catatan akademik
Gunakan publikasi resmi BPS, Bank Indonesia, Kementerian Keuangan, dan lembaga berwenang. Data dapat direvisi; catat vintage dan jangan menganggap skenario sebagai kepastian.$lesson$, '["PDB","inflasi","suku bunga","kurs","konsumsi","siklus bisnis"]'::jsonb, '{"title":"Guncangan ekonomi dan transmisi ke sektor ritel","brief":"Gangguan pasokan meningkatkan HPP dan lead time. Buat mitigasi.","discussion_questions":["Indikator apa yang paling relevan untuk keputusan ritel?","Apa jalur transmisi dan jeda dampaknya?","Bagaimana skenario dan sensitivitas diuji?"]}'::jsonb, '[{"type":"analisis","prompt":"Gangguan pasokan meningkatkan HPP dan lead time. Buat mitigasi."},{"type":"praktikum","prompt":"Buat risk register untuk tiga guncangan makro."}]'::jsonb, '{"title":"Lab analisis makro ritel","description":"Buat risk register untuk tiga guncangan makro.","inputs":["indikator makro resmi","data kategori dan biaya","asumsi skenario"],"outputs":["dashboard makro","skenario bisnis","rencana mitigasi"]}'::jsonb),
(14, 'Ekspektasi, sentimen, dan keputusan rumah tangga', $lesson$# Ekspektasi, sentimen, dan keputusan rumah tangga

## Capaian pembelajaran
Mahasiswa mampu membaca indikator makroekonomi, memahami jalur transmisinya, dan menerjemahkan skenario ekonomi menjadi keputusan bisnis ritel yang terukur.

## Materi inti
Ekspektasi rumah tangga tentang inflasi, pendapatan, pekerjaan, dan suku bunga memengaruhi waktu serta komposisi belanja. Sentimen dapat berubah lebih cepat daripada data aktual. Survei ekspektasi harus dibaca dengan metodologi dan cakupan yang jelas.

Ritel dapat memantau trade-down, ukuran kemasan, sensitivitas promosi, dan perubahan frekuensi. Bedakan sinyal perilaku pelanggan dari opini media sosial yang tidak representatif.

## Studi kasus
Sentimen konsumen memburuk sebelum data konsumsi turun. Tentukan indikator.

## Praktikum
Bandingkan survei sentimen dengan data transaksi.

## Evaluasi mandiri
1. Cantumkan sumber, tanggal rilis, periode, dan definisi data.
2. Pisahkan fakta, ekspektasi, dan skenario.
3. Jelaskan jalur transmisi, sensitivitas, serta batas kesimpulan.

## Catatan akademik
Gunakan publikasi resmi BPS, Bank Indonesia, Kementerian Keuangan, dan lembaga berwenang. Data dapat direvisi; catat vintage dan jangan menganggap skenario sebagai kepastian.$lesson$, '["PDB","inflasi","suku bunga","kurs","konsumsi","siklus bisnis"]'::jsonb, '{"title":"Ekspektasi, sentimen, dan keputusan rumah tangga","brief":"Sentimen konsumen memburuk sebelum data konsumsi turun. Tentukan indikator.","discussion_questions":["Indikator apa yang paling relevan untuk keputusan ritel?","Apa jalur transmisi dan jeda dampaknya?","Bagaimana skenario dan sensitivitas diuji?"]}'::jsonb, '[{"type":"analisis","prompt":"Sentimen konsumen memburuk sebelum data konsumsi turun. Tentukan indikator."},{"type":"praktikum","prompt":"Bandingkan survei sentimen dengan data transaksi."}]'::jsonb, '{"title":"Lab analisis makro ritel","description":"Bandingkan survei sentimen dengan data transaksi.","inputs":["indikator makro resmi","data kategori dan biaya","asumsi skenario"],"outputs":["dashboard makro","skenario bisnis","rencana mitigasi"]}'::jsonb),
(15, 'Analisis data makro untuk perencanaan ritel', $lesson$# Analisis data makro untuk perencanaan ritel

## Capaian pembelajaran
Mahasiswa mampu membaca indikator makroekonomi, memahami jalur transmisinya, dan menerjemahkan skenario ekonomi menjadi keputusan bisnis ritel yang terukur.

## Materi inti
Analisis makro untuk ritel menggabungkan indikator resmi, data kategori, biaya pemasok, kurs, suku bunga, dan kalender musiman. Buat dashboard dengan tanggal rilis, periode data, revisi, sumber, dan relevansi bisnis.

Hubungkan indikator dengan keputusan yang dapat dilakukan: harga, pembelian, stok, promosi, kas, dan jadwal. Hindari klaim kausal tanpa analisis dan jangan mencampur data aktual dengan prediksi.

## Studi kasus
Dashboard makro mencampur data aktual dan forecast. Perbaiki metadata.

## Praktikum
Rancang dashboard makro dengan sumber dan tanggal rilis.

## Evaluasi mandiri
1. Cantumkan sumber, tanggal rilis, periode, dan definisi data.
2. Pisahkan fakta, ekspektasi, dan skenario.
3. Jelaskan jalur transmisi, sensitivitas, serta batas kesimpulan.

## Catatan akademik
Gunakan publikasi resmi BPS, Bank Indonesia, Kementerian Keuangan, dan lembaga berwenang. Data dapat direvisi; catat vintage dan jangan menganggap skenario sebagai kepastian.$lesson$, '["PDB","inflasi","suku bunga","kurs","konsumsi","siklus bisnis"]'::jsonb, '{"title":"Analisis data makro untuk perencanaan ritel","brief":"Dashboard makro mencampur data aktual dan forecast. Perbaiki metadata.","discussion_questions":["Indikator apa yang paling relevan untuk keputusan ritel?","Apa jalur transmisi dan jeda dampaknya?","Bagaimana skenario dan sensitivitas diuji?"]}'::jsonb, '[{"type":"analisis","prompt":"Dashboard makro mencampur data aktual dan forecast. Perbaiki metadata."},{"type":"praktikum","prompt":"Rancang dashboard makro dengan sumber dan tanggal rilis."}]'::jsonb, '{"title":"Lab analisis makro ritel","description":"Rancang dashboard makro dengan sumber dan tanggal rilis.","inputs":["indikator makro resmi","data kategori dan biaya","asumsi skenario"],"outputs":["dashboard makro","skenario bisnis","rencana mitigasi"]}'::jsonb),
(16, 'Studi kasus dan skenario ekonomi bisnis ritel', $lesson$# Studi kasus dan skenario ekonomi bisnis ritel

## Capaian pembelajaran
Mahasiswa mampu membaca indikator makroekonomi, memahami jalur transmisinya, dan menerjemahkan skenario ekonomi menjadi keputusan bisnis ritel yang terukur.

## Materi inti
Studi kasus menggabungkan indikator makro dan data toko untuk menyusun skenario. Mulai dari baseline, identifikasi variabel utama, jalur transmisi, asumsi, dan sensitivitas. Rekomendasi dapat berbeda untuk kategori kebutuhan pokok, barang tahan lama, dan produk discretionary.

Laporan harus menunjukkan sumber, tanggal, risiko, indikator pemicu, dan tindakan. Skenario adalah alat kesiapan, bukan ramalan pasti.

## Studi kasus
Buat skenario ekonomi 12 bulan untuk jaringan ritel dengan risiko utama.

## Praktikum
Tulis scenario planning memo dengan baseline, downside, dan tindakan.

## Evaluasi mandiri
1. Cantumkan sumber, tanggal rilis, periode, dan definisi data.
2. Pisahkan fakta, ekspektasi, dan skenario.
3. Jelaskan jalur transmisi, sensitivitas, serta batas kesimpulan.

## Catatan akademik
Gunakan publikasi resmi BPS, Bank Indonesia, Kementerian Keuangan, dan lembaga berwenang. Data dapat direvisi; catat vintage dan jangan menganggap skenario sebagai kepastian.$lesson$, '["PDB","inflasi","suku bunga","kurs","konsumsi","siklus bisnis"]'::jsonb, '{"title":"Studi kasus dan skenario ekonomi bisnis ritel","brief":"Buat skenario ekonomi 12 bulan untuk jaringan ritel dengan risiko utama.","discussion_questions":["Indikator apa yang paling relevan untuk keputusan ritel?","Apa jalur transmisi dan jeda dampaknya?","Bagaimana skenario dan sensitivitas diuji?"]}'::jsonb, '[{"type":"analisis","prompt":"Buat skenario ekonomi 12 bulan untuk jaringan ritel dengan risiko utama."},{"type":"praktikum","prompt":"Tulis scenario planning memo dengan baseline, downside, dan tindakan."}]'::jsonb, '{"title":"Lab analisis makro ritel","description":"Tulis scenario planning memo dengan baseline, downside, dan tindakan.","inputs":["indikator makro resmi","data kategori dan biaya","asumsi skenario"],"outputs":["dashboard makro","skenario bisnis","rencana mitigasi"]}'::jsonb)
) as v(chapter_number,title,content,key_terms,case_study,exercises,simulation) where c.document_id='43c1b9ee-7662-475b-ae20-8538d7e43cd2'::uuid and c.chapter_number=v.chapter_number;
insert into public.retail_course_sources (chapter_id,source_type,title,authors,publication,publication_year,url,citation,access_note) select c.id,s.source_type,s.title,s.authors,s.publication,s.publication_year,s.url,s.citation,s.access_note from public.retail_course_chapters c cross join (values ('government','Statistik Indonesia dan indikator makroekonomi','Badan Pusat Statistik Republik Indonesia','BPS',2025,'https://www.bps.go.id/','Badan Pusat Statistik. Statistik Indonesia dan publikasi makroekonomi.','Official Indonesian statistics; verify period and release.'),('government','Laporan Perekonomian Indonesia','Bank Indonesia','Bank Indonesia',2025,'https://www.bi.go.id/id/publikasi/laporan/Pages/LPI.aspx','Bank Indonesia. Laporan Perekonomian Indonesia.','Official monetary and economic analysis.'),('government','APBN KiTa','Kementerian Keuangan Republik Indonesia','Kemenkeu',2025,'https://www.kemenkeu.go.id/','Kementerian Keuangan. APBN KiTa.','Official fiscal and budget information.'),('book','Macroeconomics','N. Gregory Mankiw','Worth Publishers',2021,'https://www.macmillanlearning.com/','Mankiw, N. G. Macroeconomics.','Macroeconomics textbook reference.')) s(source_type,title,authors,publication,publication_year,url,citation,access_note) where c.document_id='43c1b9ee-7662-475b-ae20-8538d7e43cd2'::uuid and not exists(select 1 from public.retail_course_sources x where x.chapter_id=c.id and x.title=s.title);
update public.retail_learning_assessments set title='Evaluasi Kompetensi: Pengantar Ekonomi Makro',questions='[{"id":"q1","prompt":"Apa perbedaan pertumbuhan PDB nominal dan riil?","options":[{"id":"a","label":"PDB riil menyesuaikan perubahan harga, sedangkan nominal menggunakan harga berjalan","correct":true,"explanation":"Penyesuaian harga membantu melihat perubahan volume output."},{"id":"b","label":"PDB nominal selalu lebih kecil","correct":false,"explanation":"Hubungan nilainya bergantung tingkat harga dan tahun."},{"id":"c","label":"Keduanya mengukur jumlah toko","correct":false,"explanation":"PDB mengukur output ekonomi agregat."}]},{"id":"q2","prompt":"Mengapa kenaikan omzet saat inflasi belum tentu berarti volume meningkat?","options":[{"id":"a","label":"Nilai nominal dapat naik karena harga meskipun unit terjual turun","correct":true,"explanation":"Pisahkan perubahan harga dan kuantitas."},{"id":"b","label":"Inflasi tidak memengaruhi harga","correct":false,"explanation":"Inflasi mengukur perubahan tingkat harga."},{"id":"c","label":"Omzet selalu mengukur unit","correct":false,"explanation":"Omzet adalah nilai penjualan."}]},{"id":"q3","prompt":"Apa yang memengaruhi transmisi suku bunga ke bisnis ritel?","options":[{"id":"a","label":"Biaya pendanaan, kredit pelanggan, kurs, ekspektasi, dan jeda waktu","correct":true,"explanation":"Dampaknya berlangsung melalui beberapa kanal."},{"id":"b","label":"Hanya jumlah cabang","correct":false,"explanation":"Jumlah cabang bukan satu-satunya kanal."},{"id":"c","label":"Tidak ada pengaruh pada konsumsi","correct":false,"explanation":"Kondisi pembiayaan dapat memengaruhi konsumsi."}]},{"id":"q4","prompt":"Apa tindakan tepat saat menganalisis perubahan kurs?","options":[{"id":"a","label":"Identifikasi eksposur mata uang, waktu pembayaran, dan pass-through biaya","correct":true,"explanation":"Tidak semua perubahan kurs langsung diteruskan ke harga."},{"id":"b","label":"Menganggap semua biaya berubah seketika","correct":false,"explanation":"Kontrak dan persediaan memengaruhi waktu dampak."},{"id":"c","label":"Mengabaikan mata uang kontrak","correct":false,"explanation":"Eksposur ditentukan antara lain oleh mata uang transaksi."}]},{"id":"q5","prompt":"Bagaimana menggunakan skenario makro secara bertanggung jawab?","options":[{"id":"a","label":"Nyatakan asumsi, sumber, indikator pemicu, rentang, dan tindakan","correct":true,"explanation":"Skenario membantu kesiapan tanpa mengklaim kepastian."},{"id":"b","label":"Menyebut satu skenario sebagai ramalan pasti","correct":false,"explanation":"Ketidakpastian ekonomi perlu diakui."},{"id":"c","label":"Mencampur data aktual dan proyeksi tanpa label","correct":false,"explanation":"Jenis data harus dibedakan."}]}]'::jsonb,passing_score=70,updated_at=now() where document_id='43c1b9ee-7662-475b-ae20-8538d7e43cd2'::uuid;