-- Targeted cross-course enrichment: replace generic exercise boilerplate with
-- topic-specific retail decisions. Structural changes deliberately return chapters
-- to review; semantic approval remains a human review responsibility.
begin;

update public.retail_course_chapters
set
  content = $content$
# Bab 9 — Operasi, pemasok, dan standar layanan

## Capaian pembelajaran
Mahasiswa mampu merancang kendali operasi ritel dari pemilihan pemasok sampai layanan pelanggan, menghitung kinerja pemenuhan, mendiagnosis variasi lead time, dan menetapkan tindakan korektif yang memiliki pemilik serta bukti.

## Konteks keputusan ritel
Operasi ritel menghubungkan perencanaan permintaan, pemesanan, penerimaan, penyimpanan, replenishment, penjualan, retur, dan layanan. Kegagalan satu mata rantai dapat terlihat sebagai rak kosong, stok berlebih, barang rusak, antrean, atau janji pengiriman yang tidak terpenuhi. Karena itu, evaluasi pemasok tidak cukup memakai harga beli. Manajer perlu melihat total landed cost, mutu, ketepatan, fleksibilitas, dan risiko ketergantungan.

## Mengukur kinerja pemasok
OTIF (on time, in full) dihitung sebagai jumlah pesanan yang tiba tepat waktu dan lengkap dibagi seluruh pesanan yang jatuh tempo pada periode yang sama. Tetapkan definisi tepat waktu, toleransi kuantitas, unit pesanan, serta perlakuan pesanan yang dibatalkan sebelum membandingkan pemasok. Lead time rata-rata perlu dibaca bersama median dan variasinya; rata-rata dapat menyembunyikan keterlambatan ekstrem yang mengganggu stok pengaman.

Total landed cost per unit mencakup harga beli, angkut, asuransi, bea atau biaya relevan, inspeksi, penanganan, dan biaya cacat yang dapat ditelusuri. Jangan menghitung biaya yang sama dua kali. Harga termurah belum tentu paling ekonomis bila tingkat kerusakan dan keterlambatannya tinggi.

## Contoh perhitungan
Dalam satu bulan terdapat 40 pesanan jatuh tempo. Sebanyak 31 pesanan diterima tepat waktu dan lengkap. OTIF = 31/40 × 100% = 77,5%. Jika 6 dari 40 pesanan terlambat dan 5 tidak lengkap, sebagian pesanan mungkin masuk kedua kategori; jangan menjumlahkan kategori itu untuk menghitung kegagalan unik tanpa memeriksa irisan datanya.

Pemasok A menawarkan harga Rp18.000 per unit dengan angkut Rp1.200, inspeksi Rp300, dan estimasi biaya cacat Rp250 per unit. Landed cost indikatif = Rp19.750. Pemasok B menawarkan Rp18.700 dengan angkut Rp500, inspeksi Rp150, dan biaya cacat Rp100, sehingga total indikatif Rp19.450. Keputusan tetap perlu mempertimbangkan reliabilitas, kapasitas, syarat pembayaran, dan risiko pasokan.

## Standar layanan dan kontrol proses
SOP yang dapat dijalankan harus menyebut pemicu proses, peran pelaksana dan pemeriksa, batas waktu, bukti yang disimpan, pengecualian, serta jalur eskalasi. Pada penerimaan, cocokkan purchase order, surat jalan, jumlah fisik, kondisi, batch atau tanggal kedaluwarsa bila relevan, dan hasil pemeriksaan. Selisih tidak boleh diam-diam disesuaikan: buat berita acara, tahan barang bermasalah, dan minta persetujuan sesuai matriks kewenangan.

Untuk layanan toko, tetapkan standar antrean, ketersediaan informasi, penanganan keluhan, retur, dan pemulihan layanan. Ukur waktu tunggu dengan definisi titik mulai dan selesai yang konsisten. Pantau juga penyelesaian pada kontak pertama, keluhan berulang, serta kepatuhan SOP per shift.

## Kasus terapan
Jaringan 12 toko menerima 40 pesanan dari pemasok utama. OTIF hanya 77,5%; enam pesanan terlambat, lima tidak lengkap, dan tiga di antaranya termasuk kedua kategori. Tiga toko mengalami stockout produk cepat laku. Pemasok menawarkan diskon jika volume dinaikkan 20%. Tim pembelian ingin menerima tawaran tersebut, sedangkan kepala toko meminta pemasok cadangan.

Analisis harus memisahkan akar masalah: kapasitas pemasok, akurasi forecast, jadwal pemesanan, proses penerimaan, atau transfer antarcabang. Diskon tidak menyelesaikan ketidakpastian pasokan. Uji data per SKU dan toko, cek kalender promosi, bandingkan lead time aktual dengan janji, dan hitung biaya stockout sebelum mengubah volume kontrak.

## Rencana implementasi dan evaluasi
Mulai dengan baseline minimal empat minggu, definisi KPI, dan segmentasi SKU kritis. Tetapkan pemilik data, pembeli, penerima, kepala toko, dan pemasok. Jalankan perbaikan terbatas pada kategori berisiko tinggi; review mingguan terhadap OTIF, variasi lead time, tingkat cacat, stockout, dan total biaya. Perluas hanya jika hasil dapat direproduksi dan indikator penjaga tidak memburuk.

## Referensi belajar
Gunakan konsep retail operations, supplier performance, inventory control, dan service quality dari bahan ajar mata kuliah serta buku teks operasi ritel dan manajemen rantai pasok yang tercantum dalam daftar pustaka program. Verifikasi edisi dan halaman pada sumber perpustakaan sebelum mengutip langsung.
$content$,
  case_study = jsonb_build_object(
    'title','Diskon pemasok atau reliabilitas pasokan?',
    'brief','Jaringan 12 toko menerima 40 pesanan. Hanya 31 pesanan OTIF; enam terlambat, lima tidak lengkap, dan tiga masuk kedua kategori. Tiga toko mengalami stockout SKU cepat laku. Pemasok menawarkan diskon untuk kenaikan volume 20%.',
    'data',jsonb_build_object('orders_due',40,'on_time_in_full',31,'late_orders',6,'incomplete_orders',5,'overlap_late_incomplete',3,'stores',12,'stores_with_stockout',3),
    'discussion_questions',jsonb_build_array(
      'Hitung OTIF dan jelaskan mengapa jumlah pesanan terlambat serta tidak lengkap tidak boleh langsung dijumlahkan.',
      'Data SKU, toko, promosi, dan lead time apa yang diperlukan untuk membedakan masalah pemasok dari masalah perencanaan?',
      'Bandingkan diskon volume dengan biaya stockout, persediaan tambahan, dan risiko konsentrasi pemasok.',
      'Rancang pilot pemasok cadangan dengan batas kewenangan dan indikator penghentian.'
    )
  ),
  exercises = jsonb_build_array(
    jsonb_build_object('type','calculation','prompt','Dari 40 pesanan jatuh tempo, 31 diterima tepat waktu dan lengkap. Hitung OTIF dan nyatakan denominator yang digunakan.','answer','31 ÷ 40 × 100% = 77,5%. Denominator adalah seluruh pesanan yang jatuh tempo pada periode pengukuran.','explanation','OTIF menggabungkan ketepatan waktu dan kelengkapan pada pesanan yang sama. Kategori keterlambatan dan kekurangan kuantitas dapat beririsan.'),
    jsonb_build_object('type','root_cause_analysis','prompt','Tiga toko stockout sementara pemasok mencatat pengiriman selesai. Susun empat pemeriksaan untuk menentukan akar masalah.','answer','Rekonsiliasi waktu penerimaan dan posting stok; cocokkan SKU dan satuan; periksa barang rusak atau tertahan; telusuri alokasi serta transfer antarcabang dan penjualan selama lead time.','explanation','Status kirim pemasok tidak sama dengan stok siap jual. Setiap tahap memiliki timestamp, pemilik, dan bukti yang perlu direkonsiliasi.'),
    jsonb_build_object('type','decision_design','prompt','Tentukan rancangan pilot pemasok cadangan selama enam minggu tanpa langsung menaikkan seluruh volume pembelian.','answer','Pilih SKU kritis dan sebagian toko; tetapkan batas volume, standar mutu, OTIF, landed cost, aturan penerimaan, persetujuan pembelian, dan trigger penghentian.','explanation','Pilot yang dibatasi menjaga reversibilitas dan menghasilkan pembanding. Diskon tidak boleh menjadi satu-satunya metrik keputusan.')
  ),
  simulation = jsonb_build_object(
    'title','Lab scorecard pemasok dan pemulihan layanan',
    'description','Mahasiswa mengubah ketepatan kirim, kelengkapan, variasi lead time, cacat, biaya angkut, dan biaya stockout. Sistem latihan meminta mahasiswa membandingkan pemasok, mengidentifikasi irisan kegagalan, lalu memilih tindakan yang dapat diuji.',
    'inputs',jsonb_build_array('Pesanan jatuh tempo dan timestamp janji serta penerimaan','Kuantitas dipesan, diterima, ditolak, dan satuan SKU','Harga, angkut, inspeksi, cacat, serta estimasi biaya stockout','Kapasitas toko, kalender promosi, dan pemasok alternatif'),
    'outputs',jsonb_build_array('OTIF dengan denominator dan periode eksplisit','Landed cost per unit beserta asumsi biaya','Pohon penyebab stockout dan daftar bukti yang kurang','Rencana pilot, PIC, guardrail, dan jadwal review'),
    'success_criteria',jsonb_build_array('Tidak menghitung ganda pesanan yang terlambat sekaligus tidak lengkap','Memisahkan stok fisik, stok layak jual, dan stok dalam perjalanan','Keputusan menyebut biaya total, risiko, pemilik, dan trigger')
  ),
  visualization = jsonb_build_object(
    'kind','process_flow',
    'title','Alur kendali pemasok sampai rak toko',
    'caption','Setiap tahap membutuhkan bukti dan rekonsiliasi; status pengiriman bukan bukti bahwa stok sudah siap dijual.',
    'steps',jsonb_build_array(
      jsonb_build_object('title','Rencanakan kebutuhan','description','Segmentasikan SKU, kalender promosi, stok pengaman, dan batas anggaran.','outcome','Usulan pembelian memiliki asumsi dan pemilik.'),
      jsonb_build_object('title','Evaluasi pemasok','description','Bandingkan OTIF, variasi lead time, mutu, landed cost, kapasitas, dan risiko konsentrasi.','outcome','Scorecard memakai definisi dan periode konsisten.'),
      jsonb_build_object('title','Pesan dan terima','description','Cocokkan purchase order, surat jalan, kuantitas fisik, kondisi, batch, dan dokumen.','outcome','Selisih tercatat dan barang bermasalah ditahan.'),
      jsonb_build_object('title','Siapkan stok jual','description','Posting penerimaan, pisahkan barang rusak atau tertahan, dan rekonsiliasi transfer toko.','outcome','Stok siap jual dapat ditelusuri.'),
      jsonb_build_object('title','Pantau dan koreksi','description','Review OTIF, stockout, biaya, keluhan, serta hasil pilot bersama pemilik proses.','outcome','Perbaikan dilanjutkan, direvisi, atau dihentikan dengan bukti.')
    )
  ),
  publication_status = 'review',
  updated_at = now()
where id = '50c1b104-3770-4716-8d01-a176bcc86c4c'::uuid;

update public.retail_course_chapters
set
  content = $content$
# Bab 10 — Neraca pembayaran dan arus modal

## Capaian pembelajaran
Mahasiswa mampu membaca struktur neraca pembayaran, membedakan transaksi berjalan dan transaksi finansial, menjelaskan kemungkinan kanal perubahan arus modal terhadap kurs dan biaya ritel, serta menyusun skenario bisnis tanpa menganggap satu indikator sebagai prediksi pasti.

## Konsep dan struktur
Neraca pembayaran adalah catatan transaksi ekonomi antara penduduk suatu negara dan nonpenduduk selama periode tertentu. Penyajiannya mengikuti prinsip pencatatan berpasangan. Secara ringkas, transaksi berjalan mencakup barang, jasa, pendapatan primer, dan pendapatan sekunder. Akun modal mencatat transfer modal dan transaksi aset nonproduksi nonkeuangan tertentu. Akun finansial mencatat perubahan aset dan kewajiban finansial lintas negara, misalnya investasi langsung, investasi portofolio, derivatif, dan investasi lainnya. Perubahan cadangan devisa dicatat sesuai kerangka statistik yang digunakan.

Surplus atau defisit pada satu komponen tidak boleh dibaca sendirian. Periksa periode, revisi data, valuasi, klasifikasi, dan hubungan antar akun. Identitas akuntansi neraca pembayaran bukan berarti setiap perubahan komponen langsung menyebabkan perubahan kurs dengan besaran tertentu.

## Kanal transmisi ke bisnis ritel
Perubahan penerimaan ekspor, impor, arus modal, dan kondisi pembiayaan dapat memengaruhi pasar valuta asing serta ekspektasi pelaku pasar. Kurs kemudian dapat memengaruhi biaya barang impor, bahan baku, lisensi perangkat lunak, freight, dan kewajiban pembayaran valuta asing. Dampak ke toko bergantung pada mata uang kontrak, waktu penetapan harga, persediaan yang sudah tersedia, kebijakan lindung nilai, daya tawar pemasok, serta kemampuan meneruskan biaya ke harga jual.

Kenaikan biaya impor tidak otomatis sama dengan kenaikan harga pokok seluruh produk. Pisahkan SKU impor langsung, produk lokal dengan komponen impor, dan produk yang tidak memiliki eksposur material. Catat proporsi biaya valuta asing, tanggal pembayaran, tenor kontrak, dan jeda pengadaan.

## Contoh sensitivitas sederhana
Sebuah peritel memiliki tagihan pemasok USD 20.000 yang akan dibayar satu bulan lagi. Kurs anggaran Rp15.500/USD menghasilkan kebutuhan kas Rp310.000.000. Jika kurs penyelesaian hipotetis Rp15.900/USD, kebutuhan kas menjadi Rp318.000.000. Selisih sensitivitasnya Rp8.000.000 sebelum biaya bank atau instrumen lindung nilai.

Perhitungan tersebut adalah skenario aritmetika, bukan ramalan kurs. Jika perusahaan telah memiliki penerimaan USD atau kontrak dengan harga tetap, eksposur bersih dapat berbeda. Jangan menyebut keuntungan atau kerugian kurs tanpa memeriksa seluruh posisi dan tanggal arus kas.

## Kasus terapan
Sebuah jaringan ritel mengimpor perangkat pendingin dan beberapa kategori barang. Pemasok memperpendek masa berlaku penawaran dari 30 menjadi 10 hari. Pada saat yang sama, ringkasan publikasi menunjukkan perubahan transaksi berjalan dan arus portofolio. Tim pembelian mengusulkan menaikkan seluruh pesanan sebelum harga berubah; tim keuangan khawatir kas tertahan pada persediaan.

Mahasiswa harus memisahkan fakta statistik nasional dari eksposur perusahaan. Data yang dibutuhkan meliputi mata uang invoice, nilai dan tanggal jatuh tempo, persediaan yang sudah dibayar, kontrak pemasok, substitusi lokal, margin kategori, kapasitas gudang, serta proyeksi penjualan. Satu rilis makro tidak cukup untuk menyetujui pembelian besar.

## Menyusun skenario dan respons
Buat sekurang-kurangnya tiga skenario kurs untuk horizon yang sesuai dengan tanggal pembayaran: dasar, tekanan, dan pemulihan. Untuk setiap skenario, hitung kebutuhan kas, perubahan landed cost, margin kategori, dan kemungkinan penyesuaian harga. Uji pula respons nonfinansial: negosiasi masa berlaku penawaran, diversifikasi pemasok, substitusi produk, pengaturan ulang jadwal pembelian, dan pengurangan eksposur terbuka.

Tentukan trigger berdasarkan data yang benar-benar dimiliki perusahaan, misalnya persentase eksposur belum terlindungi, deviasi kurs dari anggaran, atau penurunan margin kategori. Tetapkan siapa yang boleh mengubah harga, menyetujui pembelian, atau menggunakan instrumen lindung nilai. Keputusan treasury harus mengikuti kebijakan dan kewenangan perusahaan, bukan spekulasi arah kurs.

## Sumber dan batas interpretasi
Gunakan publikasi neraca pembayaran dan statistik eksternal dari Bank Indonesia serta sumber resmi terkait. Catat tanggal rilis, periode observasi, satuan, definisi, dan revisi. Bandingkan seri yang konsisten. Data nasional memberi konteks risiko; keputusan toko tetap membutuhkan data kontrak, kategori, dan arus kas perusahaan.

## Referensi belajar
Pelajari konsep neraca pembayaran, nilai tukar, arus modal, dan manajemen risiko keuangan internasional melalui buku ekonomi makro serta publikasi statistik resmi. Verifikasi judul, edisi, periode, dan halaman sumber sebelum mencantumkan kutipan.
$content$,
  case_study = jsonb_build_object(
    'title','Eksposur kurs pada pembelian impor ritel',
    'brief','Peritel memiliki invoice USD 20.000 jatuh tempo satu bulan lagi. Kurs anggaran Rp15.500/USD. Pemasok memperpendek masa berlaku penawaran dan meminta kepastian pembelian lebih cepat. Tim pembelian ingin menambah seluruh volume, sementara tim keuangan khawatir modal kerja terkunci.',
    'data',jsonb_build_object('invoice_usd',20000,'budget_rate',15500,'stress_rate_scenario',15900,'budget_cash_idr',310000000,'stress_cash_idr',318000000),
    'discussion_questions',jsonb_build_array(
      'Hitung sensitivitas kebutuhan kas pada dua asumsi kurs dan jelaskan mengapa hasilnya bukan prediksi.',
      'Data kontrak dan arus kas apa yang diperlukan untuk menghitung eksposur bersih?',
      'Bagaimana membedakan dampak transaksi berjalan dan arus finansial dari keputusan pembelian perusahaan?',
      'Bandingkan negosiasi pemasok, substitusi lokal, penjadwalan pembelian, dan kebijakan lindung nilai.'
    )
  ),
  exercises = jsonb_build_array(
    jsonb_build_object('type','calculation','prompt','Invoice USD 20.000. Kurs anggaran Rp15.500/USD dan skenario tekanan Rp15.900/USD. Hitung kebutuhan kas dan selisihnya.','answer','Kebutuhan kas anggaran Rp310.000.000; skenario tekanan Rp318.000.000; selisih Rp8.000.000.','explanation','Kalikan nominal valuta asing dengan masing-masing asumsi kurs. Hasil adalah sensitivitas, belum memasukkan biaya bank, kontrak lindung nilai, atau penerimaan valuta asing.'),
    jsonb_build_object('type','conceptual_analysis','prompt','Jelaskan perbedaan transaksi berjalan dan akun finansial serta mengapa keduanya tidak boleh dipakai sebagai sinyal kurs tunggal.','answer','Transaksi berjalan mencatat barang, jasa, pendapatan primer dan sekunder; akun finansial mencatat perubahan aset dan kewajiban finansial lintas negara. Kurs dipengaruhi banyak faktor, ekspektasi, kebijakan, dan kondisi pasar.','explanation','Gunakan definisi dan periode statistik yang konsisten. Identitas akuntansi tidak membuktikan hubungan kausal langsung dengan kurs.'),
    jsonb_build_object('type','risk_response','prompt','Susun tiga kontrol sebelum perusahaan menyetujui pembelian impor tambahan karena berita arus modal.','answer','Petakan invoice dan tanggal jatuh tempo; hitung eksposur bersih serta sensitivitas margin; bandingkan alternatif pemasok dan tetapkan persetujuan serta trigger risiko.','explanation','Berita makro adalah konteks. Otorisasi pembelian memerlukan bukti eksposur perusahaan, anggaran, kebutuhan stok, dan batas kewenangan.')
  ),
  simulation = jsonb_build_object(
    'title','Lab sensitivitas kurs dan keputusan pembelian',
    'description','Ubah nilai invoice, kurs anggaran, kurs skenario, tanggal jatuh tempo, persediaan tersedia, dan margin kategori. Bandingkan kebutuhan kas serta alternatif respons operasional. Semua kurs masukan adalah asumsi latihan, bukan feed prediksi.',
    'inputs',jsonb_build_array('Nilai invoice dan mata uang kontrak','Kurs anggaran dan skenario yang dipilih pengguna','Tanggal jatuh tempo dan arus kas valuta asing lain','Margin kategori, stok tersedia, dan opsi pemasok'),
    'outputs',jsonb_build_array('Kebutuhan kas per skenario dan selisih sensitivitas','Eksposur bersih setelah memperhitungkan arus valuta asing yang relevan','Perbandingan respons operasional dan risiko residual','Trigger, pemilik keputusan, dan daftar data yang belum tersedia'),
    'success_criteria',jsonb_build_array('Skenario diberi label asumsi, bukan ramalan','Perhitungan menyertakan mata uang, periode, dan denominator','Rekomendasi mempertimbangkan kas, stok, margin, serta kewenangan')
  ),
  visualization = jsonb_build_object(
    'kind','argument_map',
    'title','Dari data eksternal ke keputusan eksposur ritel',
    'caption','Hubungan pada peta adalah kanal yang perlu diuji dengan kontrak dan data perusahaan, bukan kepastian kausal atau prediksi kurs.',
    'nodes',jsonb_build_array(
      jsonb_build_object('id','current','label','Transaksi berjalan'),
      jsonb_build_object('id','financial','label','Akun finansial dan arus modal'),
      jsonb_build_object('id','market','label','Kondisi pasar dan ekspektasi'),
      jsonb_build_object('id','fx','label','Kurs dan biaya valuta asing'),
      jsonb_build_object('id','contract','label','Invoice, tenor, dan pemasok'),
      jsonb_build_object('id','retail','label','Landed cost, margin, dan kas'),
      jsonb_build_object('id','decision','label','Pembelian dan mitigasi risiko')
    ),
    'edges',jsonb_build_array(
      jsonb_build_object('from','current','to','market'),
      jsonb_build_object('from','financial','to','market'),
      jsonb_build_object('from','market','to','fx'),
      jsonb_build_object('from','fx','to','contract'),
      jsonb_build_object('from','contract','to','retail'),
      jsonb_build_object('from','retail','to','decision')
    )
  ),
  publication_status = 'review',
  updated_at = now()
where id = 'a09c85a0-0583-4747-bbfc-7a9e9a46de05'::uuid;

update public.retail_course_chapter_quality_audit
set semantic_status = 'needs_revision',
    audited_at = null,
    reviewer_notes = concat_ws(E'\n', nullif(reviewer_notes,''), 'Materi diperbarui pada 2026-12-26; menunggu review substantif manusia dan verifikasi render. Tidak otomatis disetujui.')
where chapter_id in (
  '50c1b104-3770-4716-8d01-a176bcc86c4c'::uuid,
  'a09c85a0-0583-4747-bbfc-7a9e9a46de05'::uuid
);

commit;
