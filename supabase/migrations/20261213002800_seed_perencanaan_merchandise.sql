-- ORBITRA teaching draft: Perencanaan Merchandise, Semester 3.
-- Subject expert review required before publication.
update public.retail_course_chapters c set content=v.content,key_terms=v.key_terms,case_study=v.case_study,exercises=v.exercises,simulation=v.simulation,publication_status='review',updated_at=now() from (values
(1, $lesson$# Peran merchandise dalam strategi ritel

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Merchandise adalah keputusan tentang produk apa yang dijual, kepada siapa, pada harga berapa, dalam jumlah berapa, dan kapan tersedia. Keputusan merchandise menentukan relevansi toko, modal kerja, margin, dan pengalaman pelanggan. Tim merchandise menghubungkan strategi kategori dengan pembelian, pemasok, harga, promosi, dan operasi toko.

Setiap kategori perlu peran yang jelas: menarik kunjungan, memenuhi kebutuhan rutin, memberi margin, melengkapi keranjang, atau mendukung musim. Evaluasi berdasarkan pelanggan dan kontribusi bisnis, bukan intuisi saja.

## Studi kasus
Toko memiliki banyak SKU tetapi pelanggan tidak menemukan pilihan yang relevan. Analisis masalah assortment.

## Praktikum
Buat category role map untuk satu toko.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Peran merchandise dalam strategi ritel","brief":"Toko memiliki banyak SKU tetapi pelanggan tidak menemukan pilihan yang relevan. Analisis masalah assortment.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Toko memiliki banyak SKU tetapi pelanggan tidak menemukan pilihan yang relevan. Analisis masalah assortment."},{"type":"praktikum","prompt":"Buat category role map untuk satu toko."}]'::jsonb, '{"title":"Lab merchandise dan kategori","description":"Buat category role map untuk satu toko.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(2, $lesson$# Riset kategori dan perilaku shopper

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Riset kategori mempelajari kebutuhan, misi belanja, substitusi, sensitivitas harga, tren, dan peran produk dalam keranjang. Gunakan data POS, observasi rak, wawancara, pencarian, ulasan, dan sumber pasar. Data harus memiliki periode dan batasan yang jelas.

Bedakan penjualan rendah karena permintaan lemah dari penjualan rendah akibat stock-out atau display buruk. Analisis kategori harus mempertimbangkan segmen, musim, dan kanal. Jangan menganggap data satu cabang mewakili semua wilayah.

## Studi kasus
Kategori snack turun karena produk utama sering kosong. Pisahkan demand issue dari availability issue.

## Praktikum
Buat category review berbasis data transaksi dan observasi.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Riset kategori dan perilaku shopper","brief":"Kategori snack turun karena produk utama sering kosong. Pisahkan demand issue dari availability issue.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Kategori snack turun karena produk utama sering kosong. Pisahkan demand issue dari availability issue."},{"type":"praktikum","prompt":"Buat category review berbasis data transaksi dan observasi."}]'::jsonb, '{"title":"Lab merchandise dan kategori","description":"Buat category review berbasis data transaksi dan observasi.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(3, $lesson$# Assortment planning dan product mix

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Assortment planning menentukan breadth kategori dan depth pilihan dalam setiap kategori. Pertimbangkan kebutuhan segmen, price points, merek, ukuran, kualitas, substitusi, margin, dan ruang. SKU baru harus memiliki alasan peran dan kriteria evaluasi.

Gunakan SKU productivity, sales contribution, margin, stock turn, GMROI, dan basket attachment. Periksa risiko cannibalization ketika produk baru masuk. Tetapkan aturan listing dan delisting yang transparan.

## Studi kasus
Terlalu banyak varian ukuran membuat stok lambat. Rancang rationalization.

## Praktikum
Buat assortment matrix dan keputusan listing/delisting.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Assortment planning dan product mix","brief":"Terlalu banyak varian ukuran membuat stok lambat. Rancang rationalization.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Terlalu banyak varian ukuran membuat stok lambat. Rancang rationalization."},{"type":"praktikum","prompt":"Buat assortment matrix dan keputusan listing/delisting."}]'::jsonb, '{"title":"Lab merchandise dan kategori","description":"Buat assortment matrix dan keputusan listing/delisting.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(4, $lesson$# Buying plan dan open-to-buy

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Buying plan mengubah rencana penjualan dan stok menjadi anggaran pembelian. Open-to-buy (OTB) membantu mengendalikan komitmen pembelian terhadap rencana penjualan, markdown, dan stok yang tersedia. Formula harus konsisten dengan basis retail atau cost dan periode yang digunakan.

Perhitungkan on-order, stok awal, target stok akhir, lead time, minimum order, dan kalender musim. OTB bukan izin membeli otomatis; validasi permintaan, ruang, dan kas. Pantau komitmen pembelian dan perubahan forecast.

## Studi kasus
Pembelian sudah terikat sebelum penjualan musim berjalan diketahui. Gunakan OTB untuk mengendalikan.

## Praktikum
Hitung OTB bulanan dengan data stok, penjualan, dan pesanan.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Buying plan dan open-to-buy","brief":"Pembelian sudah terikat sebelum penjualan musim berjalan diketahui. Gunakan OTB untuk mengendalikan.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Pembelian sudah terikat sebelum penjualan musim berjalan diketahui. Gunakan OTB untuk mengendalikan."},{"type":"praktikum","prompt":"Hitung OTB bulanan dengan data stok, penjualan, dan pesanan."}]'::jsonb, '{"title":"Lab merchandise dan kategori","description":"Hitung OTB bulanan dengan data stok, penjualan, dan pesanan.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(5, $lesson$# Sourcing dan hubungan pemasok

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Sourcing mencari sumber produk yang memenuhi mutu, harga, kapasitas, waktu, kepatuhan, dan keberlanjutan. Evaluasi total landed cost, minimum order, lead time, konsistensi, risiko geografis, dan ketergantungan. Supplier scorecard mengukur OTIF, defect rate, akurasi dokumen, dan respons klaim.

Kontrak harus menjelaskan spesifikasi, harga, pengiriman, retur, dan tanggung jawab. Due diligence mencakup legalitas dan standar kategori. Jangan memilih pemasok hanya karena harga unit paling rendah.

## Studi kasus
Pemasok termurah memiliki tingkat cacat tinggi. Bandingkan total cost of ownership.

## Praktikum
Buat supplier scorecard dan matriks risiko sourcing.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Sourcing dan hubungan pemasok","brief":"Pemasok termurah memiliki tingkat cacat tinggi. Bandingkan total cost of ownership.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Pemasok termurah memiliki tingkat cacat tinggi. Bandingkan total cost of ownership."},{"type":"praktikum","prompt":"Buat supplier scorecard dan matriks risiko sourcing."}]'::jsonb, '{"title":"Lab merchandise dan kategori","description":"Buat supplier scorecard dan matriks risiko sourcing.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(6, $lesson$# Product lifecycle dan kalender musiman

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Produk memiliki fase pengenalan, pertumbuhan, kematangan, dan penurunan, meski pola nyata dapat berbeda. Kalender merchandise menyelaraskan musim, hari raya, promosi, peluncuran, dan waktu pemesanan. Lead time membuat keputusan harus dilakukan sebelum permintaan puncak terjadi.

Rencanakan exit strategy untuk produk musiman agar tidak menjadi dead stock. Gunakan sell-through, stock cover, markdown cadence, dan pembelian bertahap. Jangan menunggu akhir musim untuk mengidentifikasi risiko overstock.

## Studi kasus
Produk musiman datang terlambat dan stok tersisa setelah puncak. Perbaiki kalender.

## Praktikum
Buat merchandise calendar 12 bulan dengan milestone buying.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Product lifecycle dan kalender musiman","brief":"Produk musiman datang terlambat dan stok tersisa setelah puncak. Perbaiki kalender.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Produk musiman datang terlambat dan stok tersisa setelah puncak. Perbaiki kalender."},{"type":"praktikum","prompt":"Buat merchandise calendar 12 bulan dengan milestone buying."}]'::jsonb, '{"title":"Lab merchandise dan kategori","description":"Buat merchandise calendar 12 bulan dengan milestone buying.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(7, $lesson$# Alokasi stok dan replenishment

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Alokasi menentukan distribusi stok awal antar cabang berdasarkan potensi, kapasitas, penjualan, dan karakter wilayah. Replenishment mengisi kembali sesuai permintaan dan lead time. Satu alokasi seragam dapat menimbulkan overstock di cabang lambat dan stock-out di cabang cepat.

Gunakan sales rate, stock cover, minimum display, pack size, dan transfer antar cabang. Pantau ketersediaan dan biaya transfer. Perubahan alokasi harus memiliki alasan dan jejak keputusan.

## Studi kasus
Cabang A kehabisan barang sementara cabang B kelebihan stok. Susun redistribusi.

## Praktikum
Buat model alokasi dan replenishment untuk empat cabang.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Alokasi stok dan replenishment","brief":"Cabang A kehabisan barang sementara cabang B kelebihan stok. Susun redistribusi.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Cabang A kehabisan barang sementara cabang B kelebihan stok. Susun redistribusi."},{"type":"praktikum","prompt":"Buat model alokasi dan replenishment untuk empat cabang."}]'::jsonb, '{"title":"Lab merchandise dan kategori","description":"Buat model alokasi dan replenishment untuk empat cabang.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(8, $lesson$# Category management dan planogram

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Category management mengelola kategori sebagai unit bisnis dengan peran, strategi, taktik, dan scorecard. Planogram mengatur posisi produk berdasarkan shopper flow, ukuran, visibilitas, margin, dan aturan pemasok. Penempatan berbayar harus dikelola secara transparan dan tidak menyesatkan pelanggan.

Planogram harus memperhatikan kapasitas rak, facing, stok cadangan, keselamatan, aksesibilitas, dan rotasi. Audit kepatuhan dilakukan dengan bukti dan jadwal. Perubahan layout perlu dievaluasi dampaknya.

## Studi kasus
Produk margin tinggi ditempatkan di lokasi yang sulit dijangkau. Rancang ulang planogram.

## Praktikum
Buat planogram sederhana dengan facing dan kapasitas.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Category management dan planogram","brief":"Produk margin tinggi ditempatkan di lokasi yang sulit dijangkau. Rancang ulang planogram.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Produk margin tinggi ditempatkan di lokasi yang sulit dijangkau. Rancang ulang planogram."},{"type":"praktikum","prompt":"Buat planogram sederhana dengan facing dan kapasitas."}]'::jsonb, '{"title":"Lab merchandise dan kategori","description":"Buat planogram sederhana dengan facing dan kapasitas.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(9, $lesson$# Space management dan produktivitas rak

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Space management mengalokasikan ruang berdasarkan permintaan, kontribusi, peran kategori, ukuran produk, dan pengalaman belanja. Sales per linear meter, gross margin return on space, dan out-of-stock dapat membantu evaluasi. Metrik harus dihitung konsisten dan tidak menggantikan observasi.

Ruang rak memiliki keterbatasan fisik dan operasional. Perhatikan replenishment, keselamatan, label, dan akses. Jangan memaksimalkan margin per meter jika produk inti menjadi sulit ditemukan.

## Studi kasus
Kategori dengan penjualan tinggi kekurangan facing dan sering kosong. Optimalkan ruang.

## Praktikum
Hitung produktivitas ruang dan bandingkan dua rancangan rak.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Space management dan produktivitas rak","brief":"Kategori dengan penjualan tinggi kekurangan facing dan sering kosong. Optimalkan ruang.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Kategori dengan penjualan tinggi kekurangan facing dan sering kosong. Optimalkan ruang."},{"type":"praktikum","prompt":"Hitung produktivitas ruang dan bandingkan dua rancangan rak."}]'::jsonb, '{"title":"Lab merchandise dan kategori","description":"Hitung produktivitas ruang dan bandingkan dua rancangan rak.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(10, $lesson$# Prinsip visual, warna, dan komposisi

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Visual merchandising menggunakan hierarki visual, kontras, keseimbangan, ritme, focal point, dan konsistensi untuk membantu pelanggan memahami pilihan. Warna memengaruhi perhatian dan asosiasi tetapi maknanya bergantung konteks, budaya, kategori, dan pencahayaan.

Komposisi harus menjaga keterbacaan, aksesibilitas, dan kejelasan harga. Jangan mengorbankan informasi produk demi estetika. Uji display pada jarak pandang dan kondisi pencahayaan nyata.

## Studi kasus
Display terlihat menarik di foto tetapi sulit dibaca di toko. Evaluasi komposisi.

## Praktikum
Buat moodboard dan sketsa komposisi display kategori.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Prinsip visual, warna, dan komposisi","brief":"Display terlihat menarik di foto tetapi sulit dibaca di toko. Evaluasi komposisi.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Display terlihat menarik di foto tetapi sulit dibaca di toko. Evaluasi komposisi."},{"type":"praktikum","prompt":"Buat moodboard dan sketsa komposisi display kategori."}]'::jsonb, '{"title":"Lab merchandise dan kategori","description":"Buat moodboard dan sketsa komposisi display kategori.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(11, $lesson$# Display, signage, dan pencahayaan

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Display menyajikan produk dan mengarahkan perhatian; signage memberi navigasi, informasi, dan pesan promosi; pencahayaan membantu visibilitas dan suasana. Semua elemen harus mendukung produk dan standar keselamatan. Label harga dan informasi promo harus akurat serta mudah dibaca.

Gunakan focal point dan signage secukupnya agar tidak menimbulkan clutter. Pertimbangkan temperatur warna, bayangan, silau, konsumsi energi, dan pemeliharaan. Audit perubahan display dan tanggal berakhirnya promosi.

## Studi kasus
Display promo lama masih terpajang dan label harga tidak sesuai. Buat kontrol.

## Praktikum
Rancang display dan signage untuk peluncuran kategori.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Display, signage, dan pencahayaan","brief":"Display promo lama masih terpajang dan label harga tidak sesuai. Buat kontrol.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Display promo lama masih terpajang dan label harga tidak sesuai. Buat kontrol."},{"type":"praktikum","prompt":"Rancang display dan signage untuk peluncuran kategori."}]'::jsonb, '{"title":"Lab merchandise dan kategori","description":"Rancang display dan signage untuk peluncuran kategori.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(12, $lesson$# Harga, markdown, dan promosi merchandise

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Markdown mengurangi harga untuk mempercepat sell-through atau membersihkan stok. Keputusan mempertimbangkan umur stok, musim, elastisitas, margin tersisa, biaya simpan, dan peluang penjualan penuh harga. Promosi pemasok perlu dihitung berdasarkan kontribusi bersih dan syarat pendanaan.

Gunakan markdown ladder dan aturan otorisasi. Hindari markdown terlalu dini yang mengorbankan margin, atau terlalu lambat hingga stok tidak terserap. Evaluasi penjualan incremental dan efek referensi harga.

## Studi kasus
Stok musiman tertahan dan markdown dilakukan terlalu terlambat. Buat jadwal tindakan.

## Praktikum
Simulasikan markdown bertahap dan dampaknya terhadap margin serta stok.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Harga, markdown, dan promosi merchandise","brief":"Stok musiman tertahan dan markdown dilakukan terlalu terlambat. Buat jadwal tindakan.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Stok musiman tertahan dan markdown dilakukan terlalu terlambat. Buat jadwal tindakan."},{"type":"praktikum","prompt":"Simulasikan markdown bertahap dan dampaknya terhadap margin serta stok."}]'::jsonb, '{"title":"Lab merchandise dan kategori","description":"Simulasikan markdown bertahap dan dampaknya terhadap margin serta stok.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(13, $lesson$# Sell-through, GMROI, dan stock turn

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Sell-through membandingkan unit terjual dengan unit tersedia/diterima sesuai definisi periode. Stock turn mengukur seberapa sering persediaan berputar. GMROI membandingkan margin kotor dengan investasi rata-rata persediaan. Definisi dan basis cost/retail harus konsisten.

Baca metrik bersama stock cover, availability, markdown, dan musim. Turnover tinggi dapat terjadi karena stok terlalu tipis dan kehilangan penjualan. GMROI tinggi tidak selalu berarti pengalaman pelanggan baik. Gunakan kategori dan SKU sebagai tingkat analisis yang berbeda.

## Studi kasus
SKU memiliki stock turn tinggi tetapi banyak lost sales. Interpretasikan trade-off.

## Praktikum
Hitung sell-through, stock turn, dan GMROI dari data latihan.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Sell-through, GMROI, dan stock turn","brief":"SKU memiliki stock turn tinggi tetapi banyak lost sales. Interpretasikan trade-off.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"SKU memiliki stock turn tinggi tetapi banyak lost sales. Interpretasikan trade-off."},{"type":"praktikum","prompt":"Hitung sell-through, stock turn, dan GMROI dari data latihan."}]'::jsonb, '{"title":"Lab merchandise dan kategori","description":"Hitung sell-through, stock turn, dan GMROI dari data latihan.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(14, $lesson$# Audit display dan eksekusi toko

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Audit display memeriksa kesesuaian planogram, facing, harga, kebersihan, ketersediaan, signage, dan keselamatan. Eksekusi toko sering berbeda dari rencana pusat karena ruang, stok, staf, dan kondisi lokal. Temuan perlu dikategorikan berdasarkan dampak dan ditindaklanjuti.

Gunakan checklist standar, bukti foto sesuai kebijakan privasi, dan penanggung jawab. Jangan hanya memberi skor; identifikasi akar sebab dan dukungan yang dibutuhkan cabang. Audit harus menjadi alat perbaikan, bukan hukuman.

## Studi kasus
Cabang tidak mengikuti planogram karena ukuran rak berbeda. Susun proses adaptasi yang terkendali.

## Praktikum
Buat audit scorecard dan corrective action plan.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Audit display dan eksekusi toko","brief":"Cabang tidak mengikuti planogram karena ukuran rak berbeda. Susun proses adaptasi yang terkendali.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Cabang tidak mengikuti planogram karena ukuran rak berbeda. Susun proses adaptasi yang terkendali."},{"type":"praktikum","prompt":"Buat audit scorecard dan corrective action plan."}]'::jsonb, '{"title":"Lab merchandise dan kategori","description":"Buat audit scorecard dan corrective action plan.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(15, $lesson$# Eksperimen visual dan pengukuran dampak

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Eksperimen visual menguji perubahan display, signage, posisi, atau pencahayaan terhadap perhatian dan penjualan. Tetapkan hipotesis, metrik, periode, toko perlakuan dan pembanding, serta faktor pengganggu. Penjualan dapat dipengaruhi stok, promosi, cuaca, dan traffic.

Gunakan randomisasi bila layak atau matched stores jika tidak. Jangan menyimpulkan sebab dari perbandingan sederhana tanpa mempertimbangkan baseline. Dokumentasikan hasil negatif dan efek samping seperti kemacetan lorong.

## Studi kasus
Display baru meningkatkan penjualan satu cabang saat cabang pembanding sedang stock-out. Evaluasi validitas tes.

## Praktikum
Rancang eksperimen planogram dengan metrik dan kontrol.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Eksperimen visual dan pengukuran dampak","brief":"Display baru meningkatkan penjualan satu cabang saat cabang pembanding sedang stock-out. Evaluasi validitas tes.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Display baru meningkatkan penjualan satu cabang saat cabang pembanding sedang stock-out. Evaluasi validitas tes."},{"type":"praktikum","prompt":"Rancang eksperimen planogram dengan metrik dan kontrol."}]'::jsonb, '{"title":"Lab merchandise dan kategori","description":"Rancang eksperimen planogram dengan metrik dan kontrol.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb),
(16, $lesson$# Proyek kategori dan presentasi rekomendasi

## Capaian pembelajaran
Mahasiswa mampu merencanakan strategi pemasaran dan merchandise ritel berdasarkan kebutuhan shopper, data kategori, kemampuan operasi, etika, dan indikator kinerja.

## Materi inti
Proyek akhir menggabungkan riset shopper, assortment, OTB, sourcing, alokasi, planogram, harga, markdown, dan KPI. Pilih kategori yang memiliki masalah atau peluang terukur. Validasi data dan definisi sebelum membuat rekomendasi.

Presentasi menyertakan baseline, insight, keputusan SKU, kebutuhan stok, layout, anggaran, risiko, dan hasil yang diharapkan. Tunjukkan sensitivitas serta rencana uji coba. Keputusan akhir harus dapat dijalankan oleh buyer dan tim toko.

## Studi kasus
Kategori memiliki overstock dan penjualan rendah. Buat turnaround plan menyeluruh.

## Praktikum
Presentasikan category business plan lengkap dengan angka dan mockup planogram.

## Evaluasi mandiri
1. Identifikasi kebutuhan shopper dan tujuan kategori.
2. Gunakan data, asumsi, serta metrik yang konsisten.
3. Jelaskan risiko eksekusi dan rencana evaluasi.

## Catatan akademik
Materi ini merupakan bahan ajar dan latihan. Validasi data pelanggan, klaim pemasaran, dan ketentuan kategori terhadap sumber resmi sebelum diterapkan.$lesson$, '["shopper insight","assortment","margin","promosi","omnichannel","eksekusi toko"]'::jsonb, '{"title":"Proyek kategori dan presentasi rekomendasi","brief":"Kategori memiliki overstock dan penjualan rendah. Buat turnaround plan menyeluruh.","discussion_questions":["Apa insight shopper yang menjadi dasar?","Bagaimana dampak pada margin, stok, dan ruang?","Bagaimana mengukur hasil serta mengendalikan risiko?"]}'::jsonb, '[{"type":"analisis kategori","prompt":"Kategori memiliki overstock dan penjualan rendah. Buat turnaround plan menyeluruh."},{"type":"praktikum","prompt":"Presentasikan category business plan lengkap dengan angka dan mockup planogram."}]'::jsonb, '{"title":"Lab merchandise dan kategori","description":"Presentasikan category business plan lengkap dengan angka dan mockup planogram.","inputs":["data shopper dan penjualan","stok dan ruang","anggaran serta kalender"],"outputs":["strategi kategori/kampanye","proyeksi KPI","rencana eksekusi"]}'::jsonb)
) as v(chapter_number,content,key_terms,case_study,exercises,simulation) where c.document_id='cabcdf71-bbb0-4555-9bd6-775807b2e8d4'::uuid and c.chapter_number=v.chapter_number;
insert into public.retail_course_sources (chapter_id,source_type,title,authors,publication,publication_year,url,citation,access_note)
select c.id,s.source_type,s.title,s.authors,s.publication,s.publication_year,s.url,s.citation,s.access_note from public.retail_course_chapters c cross join (values ('book','Retailing Management','Michael Levy, Barton A. Weitz, and Dhruv Grewal','McGraw Hill',2022,'https://www.mheducation.com/','Levy, M., Weitz, B. A., & Grewal, D. Retailing Management.','Retail management textbook; consult institutional library edition.'),('book','Retail Management: A Strategic Approach','Barry Berman, Joel R. Evans, and Patrali Chatterjee','Pearson',2018,'https://www.pearson.com/','Berman, B., Evans, J. R., & Chatterjee, P. Retail Management: A Strategic Approach.','Textbook reference for merchandise and store management.'),('website','GS1 General Specifications','GS1','GS1',2025,'https://www.gs1.org/standards/barcodes','GS1. Barcode and identification standards.','Official standards information for product identification.')) s(source_type,title,authors,publication,publication_year,url,citation,access_note) where c.document_id='cabcdf71-bbb0-4555-9bd6-775807b2e8d4'::uuid and not exists(select 1 from public.retail_course_sources x where x.chapter_id=c.id and x.title=s.title);
update public.retail_learning_assessments set title='Evaluasi Kompetensi: Perencanaan Merchandise',questions='[{"id":"q1","prompt":"Apa tujuan utama perencanaan merchandise?","options":[{"id":"a","label":"Menyelaraskan kebutuhan shopper, stok, ruang, margin, dan eksekusi toko","correct":true,"explanation":"Keputusan merchandise perlu menghubungkan pelanggan dan kinerja kategori."},{"id":"b","label":"Memaksimalkan jumlah SKU tanpa analisis","correct":false,"explanation":"Assortment yang terlalu luas dapat mengikat modal dan ruang."},{"id":"c","label":"Memilih produk berdasarkan preferensi buyer saja","correct":false,"explanation":"Keputusan harus didukung data dan kebutuhan pelanggan."}]},{"id":"q2","prompt":"Apa fungsi OTB?","options":[{"id":"a","label":"Mengendalikan komitmen pembelian terhadap rencana penjualan dan stok","correct":true,"explanation":"OTB membantu menjaga disiplin anggaran pembelian."},{"id":"b","label":"Menjamin semua produk akan terjual","correct":false,"explanation":"Permintaan tetap tidak pasti."},{"id":"c","label":"Menggantikan forecast","correct":false,"explanation":"OTB membutuhkan rencana dan forecast."}]},{"id":"q3","prompt":"Mengapa planogram perlu diaudit?","options":[{"id":"a","label":"Memastikan implementasi, facing, label, ketersediaan, dan keselamatan sesuai standar","correct":true,"explanation":"Rencana pusat harus terwujud dengan benar di toko."},{"id":"b","label":"Agar display tidak boleh berubah meski kondisi berbeda","correct":false,"explanation":"Adaptasi lokal bisa diperlukan dengan kontrol."},{"id":"c","label":"Hanya untuk penilaian estetika","correct":false,"explanation":"Planogram juga mendukung ketersediaan dan penjualan."}]},{"id":"q4","prompt":"Apa keterbatasan GMROI?","options":[{"id":"a","label":"Perlu dibaca bersama availability, stock cover, dan kualitas layanan","correct":true,"explanation":"GMROI tinggi saja tidak membuktikan layanan optimal."},{"id":"b","label":"Selalu menunjukkan kepuasan pelanggan","correct":false,"explanation":"GMROI adalah ukuran finansial persediaan."},{"id":"c","label":"Tidak memerlukan definisi periode","correct":false,"explanation":"Periode dan basis perhitungan harus konsisten."}]},{"id":"q5","prompt":"Apa prinsip eksperimen display yang baik?","options":[{"id":"a","label":"Tetapkan hipotesis, pembanding, metrik, periode, dan faktor pengganggu","correct":true,"explanation":"Desain eksperimen mendukung interpretasi yang lebih valid."},{"id":"b","label":"Mengubah banyak faktor tanpa catatan","correct":false,"explanation":"Penyebab dampak sulit diketahui."},{"id":"c","label":"Menilai hanya dari satu foto","correct":false,"explanation":"Foto tidak mengukur dampak penjualan atau pengalaman."}]}]'::jsonb,passing_score=70,updated_at=now() where document_id='cabcdf71-bbb0-4555-9bd6-775807b2e8d4'::uuid;