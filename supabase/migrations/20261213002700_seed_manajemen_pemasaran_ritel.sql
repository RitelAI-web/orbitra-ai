-- ORBITRA teaching draft: Manajemen Pemasaran Ritel, Semester 3.
-- Subject expert review required before publication.
update public.retail_course_chapters c set content=v.content,key_terms=v.key_terms,case_study=v.case_study,exercises=v.exercises,simulation=v.simulation,publication_status='review',updated_at=now() from (values
(1, $lesson$# Strategi pemasaran berbasis format ritel

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Pemasaran ritel menghubungkan proposisi nilai dengan lokasi, assortment, harga, layanan, kanal, dan pengalaman toko. Strategi harus sesuai format: minimarket, supermarket, specialty store, department store, convenience, atau digital-first memiliki misi belanja dan struktur biaya berbeda.

Mulai dari pelanggan sasaran dan misi belanja, lalu tentukan keunggulan yang dapat diwujudkan oleh operasi. Evaluasi konsistensi janji dengan stok, staf, harga, dan layanan. Positioning tidak cukup berupa slogan; harus terlihat pada keputusan kategori dan pengalaman.

## Studi kasus
Toko menyasar semua segmen sekaligus sehingga pesan dan assortment tidak fokus. Pilih target dan proposisi nilai.

## Praktikum
Buat strategi pemasaran untuk satu format ritel dan segmen sasaran.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Strategi pemasaran berbasis format ritel","brief":"Toko menyasar semua segmen sekaligus sehingga pesan dan assortment tidak fokus. Pilih target dan proposisi nilai.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Toko menyasar semua segmen sekaligus sehingga pesan dan assortment tidak fokus. Pilih target dan proposisi nilai."},{"type":"praktikum","prompt":"Buat strategi pemasaran untuk satu format ritel dan segmen sasaran."}]'::jsonb, '{"title":"Lab pemasaran ritel","description":"Buat strategi pemasaran untuk satu format ritel dan segmen sasaran.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(2, $lesson$# Shopper insight dan misi belanja

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Shopper insight menjelaskan kebutuhan yang mendorong kunjungan dan pilihan produk. Misi belanja dapat berupa kebutuhan rutin, pengisian stok rumah, pembelian cepat, eksplorasi, atau pembelian terencana. Perilaku dipengaruhi konteks, waktu, perjalanan, anggota keluarga, dan kanal.

Gabungkan observasi, wawancara, data transaksi agregat, pencarian, dan keluhan. Bedakan fakta dari interpretasi. Jangan menyimpulkan motivasi hanya dari data keranjang. Gunakan insight untuk memperbaiki navigasi, bundling, layanan, dan ketersediaan.

## Studi kasus
Pelanggan membeli produk pelengkap yang tidak diperkirakan oleh tim kategori. Gali insight yang relevan.

## Praktikum
Susun shopper mission map dan rencana riset di toko.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Shopper insight dan misi belanja","brief":"Pelanggan membeli produk pelengkap yang tidak diperkirakan oleh tim kategori. Gali insight yang relevan.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Pelanggan membeli produk pelengkap yang tidak diperkirakan oleh tim kategori. Gali insight yang relevan."},{"type":"praktikum","prompt":"Susun shopper mission map dan rencana riset di toko."}]'::jsonb, '{"title":"Lab pemasaran ritel","description":"Susun shopper mission map dan rencana riset di toko.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(3, $lesson$# Segmentasi dan target pasar ritel

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Segmentasi mengelompokkan pelanggan berdasarkan kebutuhan, perilaku, lokasi, misi belanja, dan nilai yang relevan. Targeting memilih kelompok yang dapat dilayani secara menguntungkan dan etis. Gunakan data agregat dan hindari segmentasi berdasarkan atribut sensitif yang tidak diperlukan.

Nilai segmen dari ukuran, pertumbuhan, akses, intensitas persaingan, kebutuhan, dan kesesuaian kemampuan toko. Segmentasi harus dapat diterjemahkan menjadi keputusan assortment, harga, promosi, dan layanan.

## Studi kasus
Toko memiliki banyak data transaksi tetapi belum memiliki segmen yang dapat ditindaklanjuti. Buat pendekatan.

## Praktikum
Buat tiga segmen perilaku dari dataset transaksi anonim.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Segmentasi dan target pasar ritel","brief":"Toko memiliki banyak data transaksi tetapi belum memiliki segmen yang dapat ditindaklanjuti. Buat pendekatan.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Toko memiliki banyak data transaksi tetapi belum memiliki segmen yang dapat ditindaklanjuti. Buat pendekatan."},{"type":"praktikum","prompt":"Buat tiga segmen perilaku dari dataset transaksi anonim."}]'::jsonb, '{"title":"Lab pemasaran ritel","description":"Buat tiga segmen perilaku dari dataset transaksi anonim.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(4, $lesson$# Positioning, diferensiasi, dan brand experience

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Positioning menjelaskan posisi yang ingin dimiliki merek di benak target pelanggan. Diferensiasi dapat berasal dari assortment, harga, kecepatan, keahlian kategori, kenyamanan, lokasi, layanan, atau kepercayaan. Brand experience terbentuk dari seluruh interaksi, bukan hanya iklan.

Gunakan bukti untuk mendukung klaim. Peta persepsi membantu melihat posisi relatif, tetapi harus didasarkan pada riset yang valid. Pastikan janji merek diwujudkan di setiap cabang dan kanal.

## Studi kasus
Pesaing meniru slogan toko. Tentukan diferensiasi yang lebih sulit ditiru.

## Praktikum
Buat positioning statement, brand proof points, dan peta persepsi.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Positioning, diferensiasi, dan brand experience","brief":"Pesaing meniru slogan toko. Tentukan diferensiasi yang lebih sulit ditiru.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Pesaing meniru slogan toko. Tentukan diferensiasi yang lebih sulit ditiru."},{"type":"praktikum","prompt":"Buat positioning statement, brand proof points, dan peta persepsi."}]'::jsonb, '{"title":"Lab pemasaran ritel","description":"Buat positioning statement, brand proof points, dan peta persepsi.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(5, $lesson$# Marketing mix ritel dan customer experience

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Marketing mix ritel mencakup merchandise, price, place, promotion, people, process, dan physical evidence. Customer experience adalah hasil interaksi pelanggan dengan semua elemen tersebut. Ketidaksesuaian satu elemen—misalnya promosi besar tanpa stok—dapat merusak seluruh pengalaman.

Rancang perjalanan pelanggan dari pencarian hingga layanan purnajual. Tetapkan standar yang dapat diukur, seperti ketersediaan, kejelasan label, waktu checkout, dan respons keluhan. Tinjau pengalaman untuk pelanggan dengan kebutuhan aksesibilitas yang berbeda.

## Studi kasus
Promosi menarik trafik tetapi layanan checkout dan ketersediaan tidak siap. Buat perbaikan terpadu.

## Praktikum
Buat service experience blueprint untuk satu misi belanja.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Marketing mix ritel dan customer experience","brief":"Promosi menarik trafik tetapi layanan checkout dan ketersediaan tidak siap. Buat perbaikan terpadu.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Promosi menarik trafik tetapi layanan checkout dan ketersediaan tidak siap. Buat perbaikan terpadu."},{"type":"praktikum","prompt":"Buat service experience blueprint untuk satu misi belanja."}]'::jsonb, '{"title":"Lab pemasaran ritel","description":"Buat service experience blueprint untuk satu misi belanja.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(6, $lesson$# Strategi lokasi, kanal, dan jangkauan pasar

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Lokasi ritel memengaruhi jangkauan, trafik, biaya, dan akses. Kanal digital memperluas jangkauan tetapi menambah biaya komisi, pemenuhan, retur, dan layanan. Strategi kanal harus menentukan peran toko, marketplace, website, media sosial, dan layanan pesan.

Evaluasi kontribusi tiap kanal dan efek lintas kanal. Hindari menganggap semua kanal harus memiliki assortment dan promosi identik; sesuaikan dengan kebutuhan pelanggan dan biaya. Pastikan informasi harga dan stok tetap konsisten.

## Studi kasus
Toko fisik dan marketplace saling bersaing pada harga dan stok. Susun peran kanal.

## Praktikum
Buat channel strategy dan matriks biaya-manfaat per kanal.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Strategi lokasi, kanal, dan jangkauan pasar","brief":"Toko fisik dan marketplace saling bersaing pada harga dan stok. Susun peran kanal.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Toko fisik dan marketplace saling bersaing pada harga dan stok. Susun peran kanal."},{"type":"praktikum","prompt":"Buat channel strategy dan matriks biaya-manfaat per kanal."}]'::jsonb, '{"title":"Lab pemasaran ritel","description":"Buat channel strategy dan matriks biaya-manfaat per kanal.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(7, $lesson$# Assortment, kategori, dan nilai keranjang

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Assortment menentukan pilihan produk yang tersedia untuk memenuhi misi belanja. Breadth dan depth harus seimbang dengan ruang, modal, permintaan, dan kemampuan replenishment. Kategori dapat berperan sebagai destination, routine, convenience, atau seasonal sesuai strategi.

Gunakan penjualan, margin, basket attachment, substitusi, stock-out, dan GMROI. Jangan menghapus produk hanya karena penjualan rendah tanpa menilai peran kategori dan kebutuhan segmen. Bundling harus memberi nilai nyata dan tidak membingungkan pelanggan.

## Studi kasus
Produk utama sering dibeli tanpa produk pelengkap. Rancang cara meningkatkan basket secara relevan.

## Praktikum
Analisis basket affinity dan susun rekomendasi kategori.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Assortment, kategori, dan nilai keranjang","brief":"Produk utama sering dibeli tanpa produk pelengkap. Rancang cara meningkatkan basket secara relevan.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Produk utama sering dibeli tanpa produk pelengkap. Rancang cara meningkatkan basket secara relevan."},{"type":"praktikum","prompt":"Analisis basket affinity dan susun rekomendasi kategori."}]'::jsonb, '{"title":"Lab pemasaran ritel","description":"Analisis basket affinity dan susun rekomendasi kategori.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(8, $lesson$# Harga ritel dan arsitektur harga

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Arsitektur harga mengatur price image, good-better-best, opening price point, premium tier, dan harga promosi. Pelanggan menilai harga secara relatif dan berdasarkan kategori yang sering dibandingkan. Keputusan harga perlu memperhatikan HPP, margin, kompetisi, elastisitas, biaya kanal, dan persepsi kualitas.

Tetapkan aturan price matching, markdown, dan perubahan harga dengan otorisasi. Pantau margin setelah promosi, bukan hanya volume. Klaim harga coret dan diskon harus benar serta sesuai ketentuan konsumen.

## Studi kasus
Pelanggan menganggap toko mahal karena beberapa item kunci. Rancang price image strategy.

## Praktikum
Buat price ladder untuk kategori dan simulasi dampak margin.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Harga ritel dan arsitektur harga","brief":"Pelanggan menganggap toko mahal karena beberapa item kunci. Rancang price image strategy.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Pelanggan menganggap toko mahal karena beberapa item kunci. Rancang price image strategy."},{"type":"praktikum","prompt":"Buat price ladder untuk kategori dan simulasi dampak margin."}]'::jsonb, '{"title":"Lab pemasaran ritel","description":"Buat price ladder untuk kategori dan simulasi dampak margin.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(9, $lesson$# Promosi ritel dan kalender kampanye

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Promosi ritel dapat berupa diskon, bundling, loyalty reward, sampling, display, event, dan penawaran lintas kategori. Kalender promosi menghubungkan musim, hari raya, stok, pemasok, dan kapasitas operasi. Setiap kampanye harus memiliki tujuan dan mekanisme yang jelas.

Hitung incremental contribution setelah HPP, diskon, komisi, dan biaya eksekusi. Gunakan kelompok pembanding bila memungkinkan. Hindari promosi yang menghabiskan stok tanpa rencana replenishment atau menimbulkan ketidakadilan harga.

## Studi kasus
Kampanye menghasilkan omzet besar tetapi profit kontribusi rendah. Evaluasi ulang.

## Praktikum
Susun kalender promosi 90 hari beserta budget dan KPI.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Promosi ritel dan kalender kampanye","brief":"Kampanye menghasilkan omzet besar tetapi profit kontribusi rendah. Evaluasi ulang.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Kampanye menghasilkan omzet besar tetapi profit kontribusi rendah. Evaluasi ulang."},{"type":"praktikum","prompt":"Susun kalender promosi 90 hari beserta budget dan KPI."}]'::jsonb, '{"title":"Lab pemasaran ritel","description":"Susun kalender promosi 90 hari beserta budget dan KPI.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(10, $lesson$# CRM dan komunikasi pelanggan lintas kanal

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
CRM mengelola data interaksi untuk meningkatkan relevansi, retensi, dan layanan. Komunikasi lintas kanal harus menghormati preferensi pelanggan, frekuensi pesan, tujuan pemrosesan, dan keamanan data. Segmentasi berbasis perilaku perlu transparan dan tidak diskriminatif.

Gunakan opt-in dan opt-out sesuai aturan yang berlaku, minimalkan data, dan batasi akses. Ukur kontribusi komunikasi terhadap repeat purchase, keluhan, dan churn. Hindari spam dan personalisasi yang terasa invasif.

## Studi kasus
Pelanggan menerima pesan promo berulang dan berhenti berlangganan. Buat contact policy.

## Praktikum
Rancang lifecycle communication untuk pelanggan baru, aktif, dan dorman.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"CRM dan komunikasi pelanggan lintas kanal","brief":"Pelanggan menerima pesan promo berulang dan berhenti berlangganan. Buat contact policy.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Pelanggan menerima pesan promo berulang dan berhenti berlangganan. Buat contact policy."},{"type":"praktikum","prompt":"Rancang lifecycle communication untuk pelanggan baru, aktif, dan dorman."}]'::jsonb, '{"title":"Lab pemasaran ritel","description":"Rancang lifecycle communication untuk pelanggan baru, aktif, dan dorman.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(11, $lesson$# Loyalitas dan retensi pelanggan

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Program loyalitas memberikan manfaat bagi pelanggan dan insight bagi bisnis, tetapi memiliki biaya reward, teknologi, dan administrasi. Desain dapat berbasis poin, tier, benefit layanan, atau kemitraan. Syarat harus mudah dipahami dan nilai poin dijelaskan.

Ukur repeat rate, redemption, incremental margin, breakage, dan biaya program. Bandingkan anggota dan nonanggota dengan mempertimbangkan self-selection. Jangan menyebut peningkatan transaksi sebagai dampak program tanpa evaluasi yang memadai.

## Studi kasus
Jumlah anggota naik tetapi frekuensi belanja tidak berubah. Evaluasi program.

## Praktikum
Buat model unit economics program loyalitas.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Loyalitas dan retensi pelanggan","brief":"Jumlah anggota naik tetapi frekuensi belanja tidak berubah. Evaluasi program.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Jumlah anggota naik tetapi frekuensi belanja tidak berubah. Evaluasi program."},{"type":"praktikum","prompt":"Buat model unit economics program loyalitas."}]'::jsonb, '{"title":"Lab pemasaran ritel","description":"Buat model unit economics program loyalitas.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(12, $lesson$# Pemasaran digital dan retail media

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Pemasaran digital mencakup search, social, display, email, konten, influencer, dan retail media. Retail media menggunakan aset kanal ritel seperti pencarian marketplace, halaman kategori, atau promosi dalam aplikasi. Perencanaan harus menentukan target, format, biaya, inventori iklan, dan metrik.

ROAS tidak sama dengan laba. Periksa atribusi, overlap audiens, frekuensi, brand safety, dan kualitas traffic. Materi harus jujur dan hak penggunaan konten jelas. Lindungi data pelanggan dan pastikan vendor mematuhi persyaratan.

## Studi kasus
Iklan memiliki ROAS tinggi tetapi banyak pelanggan baru tidak kembali. Analisis kualitas akuisisi.

## Praktikum
Buat media plan dan evaluasi funnel kampanye.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Pemasaran digital dan retail media","brief":"Iklan memiliki ROAS tinggi tetapi banyak pelanggan baru tidak kembali. Analisis kualitas akuisisi.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Iklan memiliki ROAS tinggi tetapi banyak pelanggan baru tidak kembali. Analisis kualitas akuisisi."},{"type":"praktikum","prompt":"Buat media plan dan evaluasi funnel kampanye."}]'::jsonb, '{"title":"Lab pemasaran ritel","description":"Buat media plan dan evaluasi funnel kampanye.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(13, $lesson$# Merchandising communication dan eksekusi toko

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Komunikasi merchandising menyampaikan harga, manfaat, kategori, promo, dan navigasi melalui signage, label rak, display, dan staf. Eksekusi harus konsisten dengan data produk dan kebijakan promosi. Kesalahan label harga atau syarat promo dapat menimbulkan komplain dan risiko kepatuhan.

Gunakan planogram, checklist, foto audit yang sesuai kebijakan, dan pengukuran compliance. Pastikan signage terbaca, aksesibel, tidak menghalangi keselamatan, dan diperbarui saat harga berubah.

## Studi kasus
Display promosi belum diperbarui setelah periode berakhir. Buat kontrol eksekusi.

## Praktikum
Buat checklist audit signage, label harga, dan display.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Merchandising communication dan eksekusi toko","brief":"Display promosi belum diperbarui setelah periode berakhir. Buat kontrol eksekusi.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Display promosi belum diperbarui setelah periode berakhir. Buat kontrol eksekusi."},{"type":"praktikum","prompt":"Buat checklist audit signage, label harga, dan display."}]'::jsonb, '{"title":"Lab pemasaran ritel","description":"Buat checklist audit signage, label harga, dan display.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(14, $lesson$# Pengukuran pemasaran dan atribusi

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Pengukuran pemasaran menghubungkan investasi dengan hasil. Metrik meliputi reach, engagement, traffic, conversion, basket size, margin, CAC, repeat rate, dan customer lifetime value. Atribusi mencoba membagi kontribusi antar titik kontak, tetapi model last-click dapat mengabaikan pengaruh kanal lain.

Tetapkan definisi, periode, data sumber, dan metrik penjaga. Gunakan eksperimen atau holdout bila memungkinkan. Perhatikan musim, promosi bersamaan, stock-out, dan perubahan harga saat menafsirkan hasil.

## Studi kasus
Penjualan meningkat bersamaan dengan iklan dan musim liburan. Pisahkan efeknya.

## Praktikum
Buat measurement plan dan dashboard pemasaran.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Pengukuran pemasaran dan atribusi","brief":"Penjualan meningkat bersamaan dengan iklan dan musim liburan. Pisahkan efeknya.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Penjualan meningkat bersamaan dengan iklan dan musim liburan. Pisahkan efeknya."},{"type":"praktikum","prompt":"Buat measurement plan dan dashboard pemasaran."}]'::jsonb, '{"title":"Lab pemasaran ritel","description":"Buat measurement plan dan dashboard pemasaran.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(15, $lesson$# Etika pemasaran dan perlindungan konsumen

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Pemasaran bertanggung jawab menyampaikan harga, manfaat, syarat, risiko, dan ketersediaan secara jujur. Hindari klaim palsu, scarcity palsu, dark patterns, ulasan palsu, serta penggunaan data tanpa dasar yang sah. Pemasaran harus memperhatikan kelompok rentan dan aksesibilitas.

Setiap kampanye perlu proses review klaim, syarat, lisensi konten, privasi, dan persetujuan. Jika terjadi kesalahan, koreksi informasi dan tangani komplain secara transparan. Verifikasi ketentuan perlindungan konsumen dan data pribadi terkini.

## Studi kasus
Kampanye menggunakan klaim “termurah se-Indonesia” tanpa riset pembanding. Audit klaim.

## Praktikum
Buat compliance checklist sebelum publikasi kampanye.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Etika pemasaran dan perlindungan konsumen","brief":"Kampanye menggunakan klaim “termurah se-Indonesia” tanpa riset pembanding. Audit klaim.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Kampanye menggunakan klaim “termurah se-Indonesia” tanpa riset pembanding. Audit klaim."},{"type":"praktikum","prompt":"Buat compliance checklist sebelum publikasi kampanye."}]'::jsonb, '{"title":"Lab pemasaran ritel","description":"Buat compliance checklist sebelum publikasi kampanye.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(16, $lesson$# Rencana pemasaran ritel terpadu

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Rencana pemasaran terpadu menggabungkan insight, target, positioning, merchandise, harga, kanal, promosi, CRM, operasi, anggaran, dan evaluasi. Rencana harus menunjukkan keterkaitan antara permintaan yang dibangkitkan dengan kesiapan stok dan layanan.

Gunakan tujuan SMART, kalender, pemilik, anggaran, KPI, risiko, dan mekanisme evaluasi. Sertakan skenario jika kampanye melebihi atau tidak mencapai target. Dokumentasikan pembelajaran untuk siklus berikutnya.

## Studi kasus
Buat rencana peluncuran kategori baru lintas kanal. Tentukan asumsi dan batas eksekusi.

## Praktikum
Susun marketing plan 90 hari dengan dashboard dan evaluasi.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Rencana pemasaran ritel terpadu","brief":"Buat rencana peluncuran kategori baru lintas kanal. Tentukan asumsi dan batas eksekusi.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Buat rencana peluncuran kategori baru lintas kanal. Tentukan asumsi dan batas eksekusi."},{"type":"praktikum","prompt":"Susun marketing plan 90 hari dengan dashboard dan evaluasi."}]'::jsonb, '{"title":"Lab pemasaran ritel","description":"Susun marketing plan 90 hari dengan dashboard dan evaluasi.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb)
) as v(chapter_number,content,key_terms,case_study,exercises,simulation) where c.document_id='908a85cd-4489-4eb1-b729-acd873de7a5b'::uuid and c.chapter_number=v.chapter_number;
insert into public.retail_course_sources (chapter_id,source_type,title,authors,publication,publication_year,url,citation,access_note)
select c.id,s.source_type,s.title,s.authors,s.publication,s.publication_year,s.url,s.citation,s.access_note from public.retail_course_chapters c cross join (values ('book','Retailing Management','Michael Levy, Barton A. Weitz, and Dhruv Grewal','McGraw Hill',2022,'https://www.mheducation.com/','Levy, M., Weitz, B. A., & Grewal, D. Retailing Management.','Retail management textbook; consult institutional library edition.'),('book','Principles of Marketing','OpenStax','OpenStax',2023,'https://openstax.org/details/books/principles-marketing','OpenStax. (2023). Principles of Marketing.','Open textbook for marketing concepts.')) s(source_type,title,authors,publication,publication_year,url,citation,access_note) where c.document_id='908a85cd-4489-4eb1-b729-acd873de7a5b'::uuid and not exists(select 1 from public.retail_course_sources x where x.chapter_id=c.id and x.title=s.title);
update public.retail_learning_assessments set title='Evaluasi Kompetensi: Manajemen Pemasaran Ritel',questions='[{"id":"q1","prompt":"Apa tujuan utama manajemen pemasaran ritel?","options":[{"id":"a","label":"Menyelaraskan kebutuhan shopper, stok, ruang, margin, dan eksekusi toko","correct":true,"explanation":"Keputusan merchandise perlu menghubungkan pelanggan dan kinerja kategori."},{"id":"b","label":"Memaksimalkan jumlah SKU tanpa analisis","correct":false,"explanation":"Assortment yang terlalu luas dapat mengikat modal dan ruang."},{"id":"c","label":"Memilih produk berdasarkan preferensi buyer saja","correct":false,"explanation":"Keputusan harus didukung data dan kebutuhan pelanggan."}]},{"id":"q2","prompt":"Apa fungsi OTB?","options":[{"id":"a","label":"Mengendalikan komitmen pembelian terhadap rencana penjualan dan stok","correct":true,"explanation":"OTB membantu menjaga disiplin anggaran pembelian."},{"id":"b","label":"Menjamin semua produk akan terjual","correct":false,"explanation":"Permintaan tetap tidak pasti."},{"id":"c","label":"Menggantikan forecast","correct":false,"explanation":"OTB membutuhkan rencana dan forecast."}]},{"id":"q3","prompt":"Mengapa planogram perlu diaudit?","options":[{"id":"a","label":"Memastikan implementasi, facing, label, ketersediaan, dan keselamatan sesuai standar","correct":true,"explanation":"Rencana pusat harus terwujud dengan benar di toko."},{"id":"b","label":"Agar display tidak boleh berubah meski kondisi berbeda","correct":false,"explanation":"Adaptasi lokal bisa diperlukan dengan kontrol."},{"id":"c","label":"Hanya untuk penilaian estetika","correct":false,"explanation":"Planogram juga mendukung ketersediaan dan penjualan."}]},{"id":"q4","prompt":"Apa keterbatasan GMROI?","options":[{"id":"a","label":"Perlu dibaca bersama availability, stock cover, dan kualitas layanan","correct":true,"explanation":"GMROI tinggi saja tidak membuktikan layanan optimal."},{"id":"b","label":"Selalu menunjukkan kepuasan pelanggan","correct":false,"explanation":"GMROI adalah ukuran finansial persediaan."},{"id":"c","label":"Tidak memerlukan definisi periode","correct":false,"explanation":"Periode dan basis perhitungan harus konsisten."}]},{"id":"q5","prompt":"Apa prinsip eksperimen display yang baik?","options":[{"id":"a","label":"Tetapkan hipotesis, pembanding, metrik, periode, dan faktor pengganggu","correct":true,"explanation":"Desain eksperimen mendukung interpretasi yang lebih valid."},{"id":"b","label":"Mengubah banyak faktor tanpa catatan","correct":false,"explanation":"Penyebab dampak sulit diketahui."},{"id":"c","label":"Menilai hanya dari satu foto","correct":false,"explanation":"Foto tidak mengukur dampak penjualan atau pengalaman."}]}]'::jsonb,passing_score=70,updated_at=now() where document_id='908a85cd-4489-4eb1-b729-acd873de7a5b'::uuid;