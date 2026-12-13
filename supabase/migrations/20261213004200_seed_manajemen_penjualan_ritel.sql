-- ORBITRA teaching draft: Manajemen Penjualan Ritel, Semester 7.
-- Instructor review required before publication.
update public.retail_course_chapters c set title=v.title,content=v.content,key_terms=v.key_terms,case_study=v.case_study,exercises=v.exercises,simulation=v.simulation,publication_status='review',updated_at=now() from (values
(1, 'Peran penjualan dalam strategi ritel', $lesson$# Peran penjualan dalam strategi ritel

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan menjalankan penjualan ritel yang konsultatif, berorientasi pelanggan, terukur, dan mematuhi standar etika.

## Materi inti
Penjualan ritel menghubungkan kebutuhan pelanggan dengan penawaran produk dan layanan. Penjualan yang baik membantu pelanggan memilih secara tepat, menjaga kepercayaan, dan mendukung kontribusi usaha. Orientasi penjualan bukan memaksa transaksi; kualitas kebutuhan dan kesesuaian produk tetap utama.

Tentukan peran penjualan pada format toko, kategori, dan segmen. Hubungkan target dengan stok, harga, layanan, dan kebijakan. Ukur hasil serta kualitas proses.

## Studi kasus
Sales terlalu fokus closing dan mengabaikan kebutuhan pelanggan. Ubah proses.

## Praktikum
Buat sales role map dan value contribution.

## Evaluasi mandiri
1. Jelaskan kebutuhan pelanggan dan tujuan penjualan.
2. Tunjukkan bukti, batas kewenangan, dan proses.
3. Ukur hasil bersama margin, layanan, dan kepatuhan.

## Catatan akademik
Contoh merupakan latihan. Informasi produk, garansi, harga, dan hak konsumen harus diverifikasi dari sumber resmi atau kebijakan produk yang berlaku.$lesson$, '["consultative selling","pipeline","CRM","negosiasi","margin","customer trust"]'::jsonb, '{"title":"Peran penjualan dalam strategi ritel","brief":"Sales terlalu fokus closing dan mengabaikan kebutuhan pelanggan. Ubah proses.","discussion_questions":["Apa kebutuhan dan kriteria keputusan pelanggan?","Bagaimana memastikan rekomendasi akurat dan etis?","Apa indikator hasil dan kualitas layanan?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Sales terlalu fokus closing dan mengabaikan kebutuhan pelanggan. Ubah proses."},{"type":"praktikum","prompt":"Buat sales role map dan value contribution."}]'::jsonb, '{"title":"Lab manajemen penjualan ritel","description":"Buat sales role map dan value contribution.","inputs":["segmen pelanggan","produk dan stok","target dan batas kebijakan"],"outputs":["sales plan","pipeline dan KPI","coaching serta evaluasi"]}'::jsonb),
(2, 'Sales planning dan target penjualan', $lesson$# Sales planning dan target penjualan

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan menjalankan penjualan ritel yang konsultatif, berorientasi pelanggan, terukur, dan mematuhi standar etika.

## Materi inti
Sales planning menerjemahkan tujuan bisnis menjadi target kategori, cabang, kanal, periode, dan tim. Target perlu didasarkan pada histori, kapasitas, musim, stok, dan peluang. Pisahkan target dari forecast agar perbedaan dapat dianalisis.

Buat asumsi, pemilik, frekuensi review, dan tindakan korektif. Target yang tidak realistis dapat mendorong diskon berlebihan atau manipulasi transaksi. Evaluasi volume, margin, layanan, dan kepatuhan.

## Studi kasus
Target cabang tidak mempertimbangkan stok dan musim. Perbaiki sales plan.

## Praktikum
Susun sales forecast dan target per cabang.

## Evaluasi mandiri
1. Jelaskan kebutuhan pelanggan dan tujuan penjualan.
2. Tunjukkan bukti, batas kewenangan, dan proses.
3. Ukur hasil bersama margin, layanan, dan kepatuhan.

## Catatan akademik
Contoh merupakan latihan. Informasi produk, garansi, harga, dan hak konsumen harus diverifikasi dari sumber resmi atau kebijakan produk yang berlaku.$lesson$, '["consultative selling","pipeline","CRM","negosiasi","margin","customer trust"]'::jsonb, '{"title":"Sales planning dan target penjualan","brief":"Target cabang tidak mempertimbangkan stok dan musim. Perbaiki sales plan.","discussion_questions":["Apa kebutuhan dan kriteria keputusan pelanggan?","Bagaimana memastikan rekomendasi akurat dan etis?","Apa indikator hasil dan kualitas layanan?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Target cabang tidak mempertimbangkan stok dan musim. Perbaiki sales plan."},{"type":"praktikum","prompt":"Susun sales forecast dan target per cabang."}]'::jsonb, '{"title":"Lab manajemen penjualan ritel","description":"Susun sales forecast dan target per cabang.","inputs":["segmen pelanggan","produk dan stok","target dan batas kebijakan"],"outputs":["sales plan","pipeline dan KPI","coaching serta evaluasi"]}'::jsonb),
(3, 'Segmentasi prospek dan territory management', $lesson$# Segmentasi prospek dan territory management

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan menjalankan penjualan ritel yang konsultatif, berorientasi pelanggan, terukur, dan mematuhi standar etika.

## Materi inti
Segmentasi prospek mengelompokkan pelanggan berdasarkan kebutuhan, potensi, lokasi, kategori, dan pola pembelian. Territory management membagi cakupan agar beban kerja dan peluang seimbang. Dalam B2B, account prioritization mempertimbangkan nilai, kebutuhan, risiko, dan biaya layanan.

Gunakan data minimum dan relevan. Jangan memakai atribut sensitif untuk membedakan perlakuan secara tidak adil. Tinjau segmentasi ketika pola pelanggan berubah.

## Studi kasus
Territory tidak seimbang dan prospek penting tidak tertangani. Susun ulang.

## Praktikum
Buat segmentation dan territory plan.

## Evaluasi mandiri
1. Jelaskan kebutuhan pelanggan dan tujuan penjualan.
2. Tunjukkan bukti, batas kewenangan, dan proses.
3. Ukur hasil bersama margin, layanan, dan kepatuhan.

## Catatan akademik
Contoh merupakan latihan. Informasi produk, garansi, harga, dan hak konsumen harus diverifikasi dari sumber resmi atau kebijakan produk yang berlaku.$lesson$, '["consultative selling","pipeline","CRM","negosiasi","margin","customer trust"]'::jsonb, '{"title":"Segmentasi prospek dan territory management","brief":"Territory tidak seimbang dan prospek penting tidak tertangani. Susun ulang.","discussion_questions":["Apa kebutuhan dan kriteria keputusan pelanggan?","Bagaimana memastikan rekomendasi akurat dan etis?","Apa indikator hasil dan kualitas layanan?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Territory tidak seimbang dan prospek penting tidak tertangani. Susun ulang."},{"type":"praktikum","prompt":"Buat segmentation dan territory plan."}]'::jsonb, '{"title":"Lab manajemen penjualan ritel","description":"Buat segmentation dan territory plan.","inputs":["segmen pelanggan","produk dan stok","target dan batas kebijakan"],"outputs":["sales plan","pipeline dan KPI","coaching serta evaluasi"]}'::jsonb),
(4, 'Proses penjualan konsultatif', $lesson$# Proses penjualan konsultatif

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan menjalankan penjualan ritel yang konsultatif, berorientasi pelanggan, terukur, dan mematuhi standar etika.

## Materi inti
Penjualan konsultatif dimulai dengan discovery: mendengar kebutuhan, konteks, anggaran, kendala, dan kriteria keputusan. Sales kemudian menyusun rekomendasi yang sesuai dan menjelaskan trade-off. Pertanyaan terbuka dan konfirmasi pemahaman membantu menghindari asumsi.

Jangan menawarkan produk yang tidak sesuai hanya untuk mencapai target. Catat kebutuhan pelanggan secara proporsional dan lindungi data. Evaluasi kualitas discovery melalui conversion, retur, dan kepuasan.

## Studi kasus
Pelanggan membeli produk yang tidak sesuai karena discovery lemah. Perbaiki.

## Praktikum
Lakukan role-play discovery konsultatif.

## Evaluasi mandiri
1. Jelaskan kebutuhan pelanggan dan tujuan penjualan.
2. Tunjukkan bukti, batas kewenangan, dan proses.
3. Ukur hasil bersama margin, layanan, dan kepatuhan.

## Catatan akademik
Contoh merupakan latihan. Informasi produk, garansi, harga, dan hak konsumen harus diverifikasi dari sumber resmi atau kebijakan produk yang berlaku.$lesson$, '["consultative selling","pipeline","CRM","negosiasi","margin","customer trust"]'::jsonb, '{"title":"Proses penjualan konsultatif","brief":"Pelanggan membeli produk yang tidak sesuai karena discovery lemah. Perbaiki.","discussion_questions":["Apa kebutuhan dan kriteria keputusan pelanggan?","Bagaimana memastikan rekomendasi akurat dan etis?","Apa indikator hasil dan kualitas layanan?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pelanggan membeli produk yang tidak sesuai karena discovery lemah. Perbaiki."},{"type":"praktikum","prompt":"Lakukan role-play discovery konsultatif."}]'::jsonb, '{"title":"Lab manajemen penjualan ritel","description":"Lakukan role-play discovery konsultatif.","inputs":["segmen pelanggan","produk dan stok","target dan batas kebijakan"],"outputs":["sales plan","pipeline dan KPI","coaching serta evaluasi"]}'::jsonb),
(5, 'Pengetahuan produk dan kebutuhan pelanggan', $lesson$# Pengetahuan produk dan kebutuhan pelanggan

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan menjalankan penjualan ritel yang konsultatif, berorientasi pelanggan, terukur, dan mematuhi standar etika.

## Materi inti
Pengetahuan produk meliputi spesifikasi, manfaat, batasan, cara penggunaan, kompatibilitas, garansi, keamanan, dan perawatan. Sales harus membedakan fakta produk dari klaim pemasaran. Informasi harus diperbarui ketika harga, stok, atau kebijakan berubah.

Gunakan product knowledge sheet dan pelatihan berkala. Jika tidak tahu jawaban, verifikasi sumber atau eskalasi. Klaim kesehatan, keamanan, atau performa harus memiliki dasar.

## Studi kasus
Sales memberi informasi garansi yang keliru. Buat product knowledge control.

## Praktikum
Buat product knowledge sheet dan quiz.

## Evaluasi mandiri
1. Jelaskan kebutuhan pelanggan dan tujuan penjualan.
2. Tunjukkan bukti, batas kewenangan, dan proses.
3. Ukur hasil bersama margin, layanan, dan kepatuhan.

## Catatan akademik
Contoh merupakan latihan. Informasi produk, garansi, harga, dan hak konsumen harus diverifikasi dari sumber resmi atau kebijakan produk yang berlaku.$lesson$, '["consultative selling","pipeline","CRM","negosiasi","margin","customer trust"]'::jsonb, '{"title":"Pengetahuan produk dan kebutuhan pelanggan","brief":"Sales memberi informasi garansi yang keliru. Buat product knowledge control.","discussion_questions":["Apa kebutuhan dan kriteria keputusan pelanggan?","Bagaimana memastikan rekomendasi akurat dan etis?","Apa indikator hasil dan kualitas layanan?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Sales memberi informasi garansi yang keliru. Buat product knowledge control."},{"type":"praktikum","prompt":"Buat product knowledge sheet dan quiz."}]'::jsonb, '{"title":"Lab manajemen penjualan ritel","description":"Buat product knowledge sheet dan quiz.","inputs":["segmen pelanggan","produk dan stok","target dan batas kebijakan"],"outputs":["sales plan","pipeline dan KPI","coaching serta evaluasi"]}'::jsonb),
(6, 'Komunikasi, presentasi, dan demonstrasi', $lesson$# Komunikasi, presentasi, dan demonstrasi

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan menjalankan penjualan ritel yang konsultatif, berorientasi pelanggan, terukur, dan mematuhi standar etika.

## Materi inti
Komunikasi penjualan mencakup mendengar aktif, bahasa jelas, demonstrasi, visual, dan penyesuaian pada kebutuhan pelanggan. Demonstrasi harus aman, jujur, dan menunjukkan kondisi penggunaan yang realistis.

Presentasi yang efektif menghubungkan fitur dengan manfaat relevan dan bukti. Hindari jargon, tekanan, dan klaim berlebihan. Periksa pemahaman pelanggan dan beri ruang untuk bertanya.

## Studi kasus
Demonstrasi produk menyesatkan karena hanya menunjukkan kondisi ideal. Perbaiki.

## Praktikum
Rekam script presentasi produk dan checklist demo.

## Evaluasi mandiri
1. Jelaskan kebutuhan pelanggan dan tujuan penjualan.
2. Tunjukkan bukti, batas kewenangan, dan proses.
3. Ukur hasil bersama margin, layanan, dan kepatuhan.

## Catatan akademik
Contoh merupakan latihan. Informasi produk, garansi, harga, dan hak konsumen harus diverifikasi dari sumber resmi atau kebijakan produk yang berlaku.$lesson$, '["consultative selling","pipeline","CRM","negosiasi","margin","customer trust"]'::jsonb, '{"title":"Komunikasi, presentasi, dan demonstrasi","brief":"Demonstrasi produk menyesatkan karena hanya menunjukkan kondisi ideal. Perbaiki.","discussion_questions":["Apa kebutuhan dan kriteria keputusan pelanggan?","Bagaimana memastikan rekomendasi akurat dan etis?","Apa indikator hasil dan kualitas layanan?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Demonstrasi produk menyesatkan karena hanya menunjukkan kondisi ideal. Perbaiki."},{"type":"praktikum","prompt":"Rekam script presentasi produk dan checklist demo."}]'::jsonb, '{"title":"Lab manajemen penjualan ritel","description":"Rekam script presentasi produk dan checklist demo.","inputs":["segmen pelanggan","produk dan stok","target dan batas kebijakan"],"outputs":["sales plan","pipeline dan KPI","coaching serta evaluasi"]}'::jsonb),
(7, 'Penanganan keberatan dan negosiasi', $lesson$# Penanganan keberatan dan negosiasi

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan menjalankan penjualan ritel yang konsultatif, berorientasi pelanggan, terukur, dan mematuhi standar etika.

## Materi inti
Keberatan dapat menunjukkan kebutuhan informasi, risiko, anggaran, waktu, atau ketidakcocokan. Dengarkan tanpa defensif, klarifikasi akar masalah, berikan bukti, dan tawarkan opsi yang sah. Negosiasi mencari kesepakatan yang dapat dijalankan oleh kedua pihak.

Tetapkan batas diskon dan kewenangan. Jangan menjanjikan syarat di luar kebijakan. Catat konsesi, komitmen, dan tindak lanjut.

## Studi kasus
Diskon diberikan tanpa otorisasi untuk menutup target. Rancang negosiasi.

## Praktikum
Buat negotiation plan dengan batas kewenangan.

## Evaluasi mandiri
1. Jelaskan kebutuhan pelanggan dan tujuan penjualan.
2. Tunjukkan bukti, batas kewenangan, dan proses.
3. Ukur hasil bersama margin, layanan, dan kepatuhan.

## Catatan akademik
Contoh merupakan latihan. Informasi produk, garansi, harga, dan hak konsumen harus diverifikasi dari sumber resmi atau kebijakan produk yang berlaku.$lesson$, '["consultative selling","pipeline","CRM","negosiasi","margin","customer trust"]'::jsonb, '{"title":"Penanganan keberatan dan negosiasi","brief":"Diskon diberikan tanpa otorisasi untuk menutup target. Rancang negosiasi.","discussion_questions":["Apa kebutuhan dan kriteria keputusan pelanggan?","Bagaimana memastikan rekomendasi akurat dan etis?","Apa indikator hasil dan kualitas layanan?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Diskon diberikan tanpa otorisasi untuk menutup target. Rancang negosiasi."},{"type":"praktikum","prompt":"Buat negotiation plan dengan batas kewenangan."}]'::jsonb, '{"title":"Lab manajemen penjualan ritel","description":"Buat negotiation plan dengan batas kewenangan.","inputs":["segmen pelanggan","produk dan stok","target dan batas kebijakan"],"outputs":["sales plan","pipeline dan KPI","coaching serta evaluasi"]}'::jsonb),
(8, 'Closing, pembayaran, dan pemenuhan pesanan', $lesson$# Closing, pembayaran, dan pemenuhan pesanan

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan menjalankan penjualan ritel yang konsultatif, berorientasi pelanggan, terukur, dan mematuhi standar etika.

## Materi inti
Closing memastikan pelanggan memahami produk, harga, syarat, pembayaran, pengiriman, dan kebijakan retur. Jangan menganggap diam sebagai persetujuan. Verifikasi SKU, jumlah, alamat, metode pembayaran, dan status stok.

Setelah transaksi, berikan bukti dan informasi layanan. Koordinasikan fulfillment dan update status. Kesalahan closing dapat menimbulkan pembatalan, retur, dan komplain.

## Studi kasus
Order salah SKU dan alamat. Buat closing checklist.

## Praktikum
Buat closing checklist dan order verification.

## Evaluasi mandiri
1. Jelaskan kebutuhan pelanggan dan tujuan penjualan.
2. Tunjukkan bukti, batas kewenangan, dan proses.
3. Ukur hasil bersama margin, layanan, dan kepatuhan.

## Catatan akademik
Contoh merupakan latihan. Informasi produk, garansi, harga, dan hak konsumen harus diverifikasi dari sumber resmi atau kebijakan produk yang berlaku.$lesson$, '["consultative selling","pipeline","CRM","negosiasi","margin","customer trust"]'::jsonb, '{"title":"Closing, pembayaran, dan pemenuhan pesanan","brief":"Order salah SKU dan alamat. Buat closing checklist.","discussion_questions":["Apa kebutuhan dan kriteria keputusan pelanggan?","Bagaimana memastikan rekomendasi akurat dan etis?","Apa indikator hasil dan kualitas layanan?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Order salah SKU dan alamat. Buat closing checklist."},{"type":"praktikum","prompt":"Buat closing checklist dan order verification."}]'::jsonb, '{"title":"Lab manajemen penjualan ritel","description":"Buat closing checklist dan order verification.","inputs":["segmen pelanggan","produk dan stok","target dan batas kebijakan"],"outputs":["sales plan","pipeline dan KPI","coaching serta evaluasi"]}'::jsonb),
(9, 'Cross-selling, up-selling, dan basket building', $lesson$# Cross-selling, up-selling, dan basket building

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan menjalankan penjualan ritel yang konsultatif, berorientasi pelanggan, terukur, dan mematuhi standar etika.

## Materi inti
Cross-selling menawarkan produk pelengkap; up-selling menawarkan pilihan dengan nilai atau fitur lebih tinggi; basket building meningkatkan relevansi keranjang. Rekomendasi harus sesuai kebutuhan dan anggaran, bukan sekadar menambah nilai transaksi.

Gunakan asosiasi pembelian dan product pairing secara etis. Ukur attach rate, margin tambahan, retur, dan kepuasan. Hindari menjual barang tidak perlu atau menyembunyikan biaya.

## Studi kasus
Cross-sell meningkatkan basket tetapi retur juga naik. Evaluasi relevansi.

## Praktikum
Rancang cross-sell yang relevan dan hitung attach rate.

## Evaluasi mandiri
1. Jelaskan kebutuhan pelanggan dan tujuan penjualan.
2. Tunjukkan bukti, batas kewenangan, dan proses.
3. Ukur hasil bersama margin, layanan, dan kepatuhan.

## Catatan akademik
Contoh merupakan latihan. Informasi produk, garansi, harga, dan hak konsumen harus diverifikasi dari sumber resmi atau kebijakan produk yang berlaku.$lesson$, '["consultative selling","pipeline","CRM","negosiasi","margin","customer trust"]'::jsonb, '{"title":"Cross-selling, up-selling, dan basket building","brief":"Cross-sell meningkatkan basket tetapi retur juga naik. Evaluasi relevansi.","discussion_questions":["Apa kebutuhan dan kriteria keputusan pelanggan?","Bagaimana memastikan rekomendasi akurat dan etis?","Apa indikator hasil dan kualitas layanan?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Cross-sell meningkatkan basket tetapi retur juga naik. Evaluasi relevansi."},{"type":"praktikum","prompt":"Rancang cross-sell yang relevan dan hitung attach rate."}]'::jsonb, '{"title":"Lab manajemen penjualan ritel","description":"Rancang cross-sell yang relevan dan hitung attach rate.","inputs":["segmen pelanggan","produk dan stok","target dan batas kebijakan"],"outputs":["sales plan","pipeline dan KPI","coaching serta evaluasi"]}'::jsonb),
(10, 'Penjualan B2B dan account management', $lesson$# Penjualan B2B dan account management

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan menjalankan penjualan ritel yang konsultatif, berorientasi pelanggan, terukur, dan mematuhi standar etika.

## Materi inti
Penjualan B2B melibatkan proses lebih panjang, banyak pemangku kepentingan, negosiasi, kontrak, kredit, dan pemenuhan. Account management menjaga hubungan melalui review kebutuhan, service level, dan rencana pengembangan akun.

Buat account plan, stakeholder map, risiko pembayaran, dan batas kredit. Catat keputusan dan kontrak. Jangan menjanjikan kapasitas atau harga tanpa persetujuan.

## Studi kasus
Pelanggan B2B terlambat membayar dan terus meminta tambahan kredit. Susun account plan.

## Praktikum
Buat account plan B2B dan credit risk checklist.

## Evaluasi mandiri
1. Jelaskan kebutuhan pelanggan dan tujuan penjualan.
2. Tunjukkan bukti, batas kewenangan, dan proses.
3. Ukur hasil bersama margin, layanan, dan kepatuhan.

## Catatan akademik
Contoh merupakan latihan. Informasi produk, garansi, harga, dan hak konsumen harus diverifikasi dari sumber resmi atau kebijakan produk yang berlaku.$lesson$, '["consultative selling","pipeline","CRM","negosiasi","margin","customer trust"]'::jsonb, '{"title":"Penjualan B2B dan account management","brief":"Pelanggan B2B terlambat membayar dan terus meminta tambahan kredit. Susun account plan.","discussion_questions":["Apa kebutuhan dan kriteria keputusan pelanggan?","Bagaimana memastikan rekomendasi akurat dan etis?","Apa indikator hasil dan kualitas layanan?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pelanggan B2B terlambat membayar dan terus meminta tambahan kredit. Susun account plan."},{"type":"praktikum","prompt":"Buat account plan B2B dan credit risk checklist."}]'::jsonb, '{"title":"Lab manajemen penjualan ritel","description":"Buat account plan B2B dan credit risk checklist.","inputs":["segmen pelanggan","produk dan stok","target dan batas kebijakan"],"outputs":["sales plan","pipeline dan KPI","coaching serta evaluasi"]}'::jsonb),
(11, 'Pipeline, CRM, dan sales forecasting', $lesson$# Pipeline, CRM, dan sales forecasting

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan menjalankan penjualan ritel yang konsultatif, berorientasi pelanggan, terukur, dan mematuhi standar etika.

## Materi inti
Pipeline mengelompokkan peluang berdasarkan tahap dan kriteria yang terdefinisi. CRM menyimpan interaksi, kebutuhan, komitmen, dan next step. Forecast penjualan menggunakan peluang dan probabilitas yang didasarkan pada bukti tahap, bukan intuisi semata.

Jaga kualitas data dan disiplin update. Hindari menggandakan peluang atau menaikkan probabilitas tanpa bukti. Gunakan pipeline review untuk menghilangkan hambatan dan mengalokasikan dukungan.

## Studi kasus
Pipeline terlihat besar tetapi banyak peluang tidak memiliki next step. Bersihkan CRM.

## Praktikum
Buat pipeline stages dan forecast CRM.

## Evaluasi mandiri
1. Jelaskan kebutuhan pelanggan dan tujuan penjualan.
2. Tunjukkan bukti, batas kewenangan, dan proses.
3. Ukur hasil bersama margin, layanan, dan kepatuhan.

## Catatan akademik
Contoh merupakan latihan. Informasi produk, garansi, harga, dan hak konsumen harus diverifikasi dari sumber resmi atau kebijakan produk yang berlaku.$lesson$, '["consultative selling","pipeline","CRM","negosiasi","margin","customer trust"]'::jsonb, '{"title":"Pipeline, CRM, dan sales forecasting","brief":"Pipeline terlihat besar tetapi banyak peluang tidak memiliki next step. Bersihkan CRM.","discussion_questions":["Apa kebutuhan dan kriteria keputusan pelanggan?","Bagaimana memastikan rekomendasi akurat dan etis?","Apa indikator hasil dan kualitas layanan?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pipeline terlihat besar tetapi banyak peluang tidak memiliki next step. Bersihkan CRM."},{"type":"praktikum","prompt":"Buat pipeline stages dan forecast CRM."}]'::jsonb, '{"title":"Lab manajemen penjualan ritel","description":"Buat pipeline stages dan forecast CRM.","inputs":["segmen pelanggan","produk dan stok","target dan batas kebijakan"],"outputs":["sales plan","pipeline dan KPI","coaching serta evaluasi"]}'::jsonb),
(12, 'Kinerja, produktivitas, dan insentif sales', $lesson$# Kinerja, produktivitas, dan insentif sales

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan menjalankan penjualan ritel yang konsultatif, berorientasi pelanggan, terukur, dan mematuhi standar etika.

## Materi inti
Kinerja sales mencakup hasil, aktivitas, kualitas layanan, margin, retensi, dan kepatuhan. Produktivitas dapat diukur dari penjualan atau kontribusi per jam kerja, tetapi harus dibaca bersama kualitas dan konteks.

Insentif perlu mendorong perilaku yang tepat. Skema hanya berbasis omzet dapat mendorong diskon berlebihan atau mis-selling. Gunakan scorecard seimbang, aturan transparan, dan proses keberatan.

## Studi kasus
Insentif hanya berbasis omzet mendorong perilaku buruk. Rancang balanced scorecard.

## Praktikum
Susun sales scorecard dan skema insentif seimbang.

## Evaluasi mandiri
1. Jelaskan kebutuhan pelanggan dan tujuan penjualan.
2. Tunjukkan bukti, batas kewenangan, dan proses.
3. Ukur hasil bersama margin, layanan, dan kepatuhan.

## Catatan akademik
Contoh merupakan latihan. Informasi produk, garansi, harga, dan hak konsumen harus diverifikasi dari sumber resmi atau kebijakan produk yang berlaku.$lesson$, '["consultative selling","pipeline","CRM","negosiasi","margin","customer trust"]'::jsonb, '{"title":"Kinerja, produktivitas, dan insentif sales","brief":"Insentif hanya berbasis omzet mendorong perilaku buruk. Rancang balanced scorecard.","discussion_questions":["Apa kebutuhan dan kriteria keputusan pelanggan?","Bagaimana memastikan rekomendasi akurat dan etis?","Apa indikator hasil dan kualitas layanan?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Insentif hanya berbasis omzet mendorong perilaku buruk. Rancang balanced scorecard."},{"type":"praktikum","prompt":"Susun sales scorecard dan skema insentif seimbang."}]'::jsonb, '{"title":"Lab manajemen penjualan ritel","description":"Susun sales scorecard dan skema insentif seimbang.","inputs":["segmen pelanggan","produk dan stok","target dan batas kebijakan"],"outputs":["sales plan","pipeline dan KPI","coaching serta evaluasi"]}'::jsonb),
(13, 'Etika penjualan dan perlindungan konsumen', $lesson$# Etika penjualan dan perlindungan konsumen

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan menjalankan penjualan ritel yang konsultatif, berorientasi pelanggan, terukur, dan mematuhi standar etika.

## Materi inti
Etika penjualan menuntut informasi benar, transparansi harga, penghormatan pilihan pelanggan, dan perlindungan data. Hindari tekanan, scarcity palsu, klaim menyesatkan, diskriminasi, dan penyembunyian syarat. Pelanggan harus dapat menolak penawaran.

Patuhi perlindungan konsumen dan data pribadi. Catat persetujuan komunikasi bila diperlukan. Keluhan harus ditangani tanpa pembalasan.

## Studi kasus
Sales mengirim promo tanpa dasar komunikasi yang sesuai. Buat kontrol.

## Praktikum
Audit script penjualan terhadap etika dan konsumen.

## Evaluasi mandiri
1. Jelaskan kebutuhan pelanggan dan tujuan penjualan.
2. Tunjukkan bukti, batas kewenangan, dan proses.
3. Ukur hasil bersama margin, layanan, dan kepatuhan.

## Catatan akademik
Contoh merupakan latihan. Informasi produk, garansi, harga, dan hak konsumen harus diverifikasi dari sumber resmi atau kebijakan produk yang berlaku.$lesson$, '["consultative selling","pipeline","CRM","negosiasi","margin","customer trust"]'::jsonb, '{"title":"Etika penjualan dan perlindungan konsumen","brief":"Sales mengirim promo tanpa dasar komunikasi yang sesuai. Buat kontrol.","discussion_questions":["Apa kebutuhan dan kriteria keputusan pelanggan?","Bagaimana memastikan rekomendasi akurat dan etis?","Apa indikator hasil dan kualitas layanan?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Sales mengirim promo tanpa dasar komunikasi yang sesuai. Buat kontrol."},{"type":"praktikum","prompt":"Audit script penjualan terhadap etika dan konsumen."}]'::jsonb, '{"title":"Lab manajemen penjualan ritel","description":"Audit script penjualan terhadap etika dan konsumen.","inputs":["segmen pelanggan","produk dan stok","target dan batas kebijakan"],"outputs":["sales plan","pipeline dan KPI","coaching serta evaluasi"]}'::jsonb),
(14, 'Omnichannel selling dan social selling', $lesson$# Omnichannel selling dan social selling

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan menjalankan penjualan ritel yang konsultatif, berorientasi pelanggan, terukur, dan mematuhi standar etika.

## Materi inti
Omnichannel selling menghubungkan percakapan dan transaksi di toko, website, marketplace, media sosial, dan pesan. Social selling menggunakan konten serta interaksi untuk membantu pelanggan menemukan dan memahami produk.

Pastikan informasi harga, stok, identitas penjual, dan syarat transaksi konsisten. Gunakan akun resmi, lindungi data, dan hindari memindahkan pelanggan ke kanal pribadi yang tidak aman. Ukur kontribusi lintas kanal.

## Studi kasus
Informasi stok berbeda antara toko dan marketplace. Perbaiki omnichannel selling.

## Praktikum
Buat social selling calendar dan omnichannel handoff.

## Evaluasi mandiri
1. Jelaskan kebutuhan pelanggan dan tujuan penjualan.
2. Tunjukkan bukti, batas kewenangan, dan proses.
3. Ukur hasil bersama margin, layanan, dan kepatuhan.

## Catatan akademik
Contoh merupakan latihan. Informasi produk, garansi, harga, dan hak konsumen harus diverifikasi dari sumber resmi atau kebijakan produk yang berlaku.$lesson$, '["consultative selling","pipeline","CRM","negosiasi","margin","customer trust"]'::jsonb, '{"title":"Omnichannel selling dan social selling","brief":"Informasi stok berbeda antara toko dan marketplace. Perbaiki omnichannel selling.","discussion_questions":["Apa kebutuhan dan kriteria keputusan pelanggan?","Bagaimana memastikan rekomendasi akurat dan etis?","Apa indikator hasil dan kualitas layanan?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Informasi stok berbeda antara toko dan marketplace. Perbaiki omnichannel selling."},{"type":"praktikum","prompt":"Buat social selling calendar dan omnichannel handoff."}]'::jsonb, '{"title":"Lab manajemen penjualan ritel","description":"Buat social selling calendar dan omnichannel handoff.","inputs":["segmen pelanggan","produk dan stok","target dan batas kebijakan"],"outputs":["sales plan","pipeline dan KPI","coaching serta evaluasi"]}'::jsonb),
(15, 'Coaching, supervisi, dan pengembangan tim', $lesson$# Coaching, supervisi, dan pengembangan tim

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan menjalankan penjualan ritel yang konsultatif, berorientasi pelanggan, terukur, dan mematuhi standar etika.

## Materi inti
Supervisor sales menetapkan prioritas, coaching, observasi, feedback, dan pengembangan. Coaching yang baik spesifik pada perilaku dan hasil, bukan sekadar teguran. Role-play dan review transaksi membantu mengembangkan keterampilan.

Tetapkan ritme one-on-one, target pengembangan, dan dokumentasi yang adil. Evaluasi supervisor berdasarkan kinerja tim, kualitas layanan, keselamatan, dan kepatuhan.

## Studi kasus
Tim sales tidak berkembang meski target tercapai. Buat coaching plan.

## Praktikum
Buat coaching rubric dan IDP tim sales.

## Evaluasi mandiri
1. Jelaskan kebutuhan pelanggan dan tujuan penjualan.
2. Tunjukkan bukti, batas kewenangan, dan proses.
3. Ukur hasil bersama margin, layanan, dan kepatuhan.

## Catatan akademik
Contoh merupakan latihan. Informasi produk, garansi, harga, dan hak konsumen harus diverifikasi dari sumber resmi atau kebijakan produk yang berlaku.$lesson$, '["consultative selling","pipeline","CRM","negosiasi","margin","customer trust"]'::jsonb, '{"title":"Coaching, supervisi, dan pengembangan tim","brief":"Tim sales tidak berkembang meski target tercapai. Buat coaching plan.","discussion_questions":["Apa kebutuhan dan kriteria keputusan pelanggan?","Bagaimana memastikan rekomendasi akurat dan etis?","Apa indikator hasil dan kualitas layanan?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Tim sales tidak berkembang meski target tercapai. Buat coaching plan."},{"type":"praktikum","prompt":"Buat coaching rubric dan IDP tim sales."}]'::jsonb, '{"title":"Lab manajemen penjualan ritel","description":"Buat coaching rubric dan IDP tim sales.","inputs":["segmen pelanggan","produk dan stok","target dan batas kebijakan"],"outputs":["sales plan","pipeline dan KPI","coaching serta evaluasi"]}'::jsonb),
(16, 'Proyek strategi penjualan dan evaluasi', $lesson$# Proyek strategi penjualan dan evaluasi

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan menjalankan penjualan ritel yang konsultatif, berorientasi pelanggan, terukur, dan mematuhi standar etika.

## Materi inti
Proyek akhir merancang strategi penjualan untuk kategori, toko, atau akun tertentu. Analisis pelanggan, target, pipeline, proses, kapasitas, margin, dan risiko. Rencana harus terhubung dengan stok dan layanan.

Sertakan baseline, target, aktivitas, pemilik, anggaran, KPI, dan aturan evaluasi. Uji skenario jika traffic, conversion, atau stok berubah. Presentasi harus dapat dijalankan tim.

## Studi kasus
Buat strategi penjualan 90 hari untuk kategori ritel tertentu.

## Praktikum
Presentasikan sales strategy, KPI, dan evaluasi.

## Evaluasi mandiri
1. Jelaskan kebutuhan pelanggan dan tujuan penjualan.
2. Tunjukkan bukti, batas kewenangan, dan proses.
3. Ukur hasil bersama margin, layanan, dan kepatuhan.

## Catatan akademik
Contoh merupakan latihan. Informasi produk, garansi, harga, dan hak konsumen harus diverifikasi dari sumber resmi atau kebijakan produk yang berlaku.$lesson$, '["consultative selling","pipeline","CRM","negosiasi","margin","customer trust"]'::jsonb, '{"title":"Proyek strategi penjualan dan evaluasi","brief":"Buat strategi penjualan 90 hari untuk kategori ritel tertentu.","discussion_questions":["Apa kebutuhan dan kriteria keputusan pelanggan?","Bagaimana memastikan rekomendasi akurat dan etis?","Apa indikator hasil dan kualitas layanan?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Buat strategi penjualan 90 hari untuk kategori ritel tertentu."},{"type":"praktikum","prompt":"Presentasikan sales strategy, KPI, dan evaluasi."}]'::jsonb, '{"title":"Lab manajemen penjualan ritel","description":"Presentasikan sales strategy, KPI, dan evaluasi.","inputs":["segmen pelanggan","produk dan stok","target dan batas kebijakan"],"outputs":["sales plan","pipeline dan KPI","coaching serta evaluasi"]}'::jsonb)
) as v(chapter_number,title,content,key_terms,case_study,exercises,simulation) where c.document_id='34682abd-bbc7-4ba5-ad6a-59f8e43dd08d'::uuid and c.chapter_number=v.chapter_number;
insert into public.retail_course_sources (chapter_id,source_type,title,authors,publication,publication_year,url,citation,access_note) select c.id,s.source_type,s.title,s.authors,s.publication,s.publication_year,s.url,s.citation,s.access_note from public.retail_course_chapters c cross join (values ('book','SPIN Selling','Neil Rackham','McGraw-Hill',1988,'https://www.mheducation.com/','Rackham, N. SPIN Selling.','Consultative selling reference.'),('book','The New Strategic Selling','Robert B. Miller and Stephen E. Heiman','Warner Books',2005,'https://www.harpercollins.com/','Miller, R. B., & Heiman, S. The New Strategic Selling.','Complex sales and account strategy reference.'),('book','Retailing Management','Michael Levy, Barton A. Weitz, and Dhruv Grewal','McGraw Hill',2022,'https://www.mheducation.com/','Levy, M., Weitz, B. A., & Grewal, D. Retailing Management.','Retail sales and management reference.'),('government','Undang-Undang Nomor 8 Tahun 1999 tentang Perlindungan Konsumen','Republik Indonesia','JDIH BPK RI',1999,'https://peraturan.bpk.go.id/Details/45288/uu-no-8-tahun-1999','Republik Indonesia. UU No. 8 Tahun 1999 tentang Perlindungan Konsumen.','Check current status and implementing rules.')) s(source_type,title,authors,publication,publication_year,url,citation,access_note) where c.document_id='34682abd-bbc7-4ba5-ad6a-59f8e43dd08d'::uuid and not exists(select 1 from public.retail_course_sources x where x.chapter_id=c.id and x.title=s.title);
update public.retail_learning_assessments set title='Evaluasi Kompetensi: Manajemen Penjualan Ritel',questions='[{"id":"q1","prompt":"Apa prinsip utama penjualan konsultatif?","options":[{"id":"a","label":"Memahami kebutuhan dan merekomendasikan solusi yang sesuai","correct":true,"explanation":"Penjualan konsultatif berangkat dari kebutuhan pelanggan."},{"id":"b","label":"Menjual produk termahal kepada semua pelanggan","correct":false,"explanation":"Rekomendasi harus sesuai kebutuhan dan anggaran."},{"id":"c","label":"Menghindari pertanyaan pelanggan","correct":false,"explanation":"Klarifikasi membantu keputusan yang tepat."}]},{"id":"q2","prompt":"Mengapa target penjualan perlu dikaitkan dengan stok dan kapasitas?","options":[{"id":"a","label":"Agar janji penjualan dapat dipenuhi tanpa merusak layanan","correct":true,"explanation":"Target harus realistis terhadap operasi."},{"id":"b","label":"Agar stok tidak perlu dicatat","correct":false,"explanation":"Akurasi stok tetap penting."},{"id":"c","label":"Agar semua transaksi diberi diskon","correct":false,"explanation":"Diskon bukan solusi universal."}]},{"id":"q3","prompt":"Apa risiko insentif hanya berbasis omzet?","options":[{"id":"a","label":"Mendorong diskon berlebihan, mis-selling, atau pelanggaran SOP","correct":true,"explanation":"Metrik tunggal dapat menghasilkan perilaku yang tidak diinginkan."},{"id":"b","label":"Selalu meningkatkan loyalitas","correct":false,"explanation":"Loyalitas perlu diukur secara terpisah."},{"id":"c","label":"Menghilangkan kebutuhan supervisi","correct":false,"explanation":"Pengawasan dan coaching tetap dibutuhkan."}]},{"id":"q4","prompt":"Apa informasi yang harus dikonfirmasi sebelum closing?","options":[{"id":"a","label":"SKU, jumlah, harga, syarat, pembayaran, alamat, dan ketersediaan","correct":true,"explanation":"Verifikasi mengurangi kesalahan order."},{"id":"b","label":"Hanya nama pelanggan","correct":false,"explanation":"Informasi transaksi lebih luas."},{"id":"c","label":"Hanya target harian sales","correct":false,"explanation":"Target bukan detail pesanan."}]},{"id":"q5","prompt":"Bagaimana mengelola pipeline secara sehat?","options":[{"id":"a","label":"Gunakan tahap terdefinisi, bukti, probabilitas, dan next step","correct":true,"explanation":"Pipeline harus mencerminkan peluang yang nyata."},{"id":"b","label":"Mencatat semua kontak sebagai peluang pasti","correct":false,"explanation":"Kontak belum tentu memiliki peluang transaksi."},{"id":"c","label":"Mengubah probabilitas agar forecast terlihat besar","correct":false,"explanation":"Forecast harus objektif dan dapat ditelusuri."}]}]'::jsonb,passing_score=70,updated_at=now() where document_id='34682abd-bbc7-4ba5-ad6a-59f8e43dd08d'::uuid;