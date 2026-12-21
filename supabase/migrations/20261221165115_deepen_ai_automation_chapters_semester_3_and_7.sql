UPDATE public.retail_course_chapters
SET
  content = $content$# Bab 13 — AI, Otomasi, dan Batas Penggunaan

## Capaian pembelajaran
Setelah mempelajari bab ini, mahasiswa mampu membedakan otomasi berbasis aturan, analitik prediktif, dan AI generatif; memetakan kebutuhan keputusan pada sistem informasi manajemen; menilai kesiapan data; serta merancang pilot AI dengan pengawasan manusia, pengukuran manfaat, dan kontrol risiko.

## Konteks mata kuliah
Mata kuliah: Semester 3 — Sistem Informasi Manajemen. Fokus bab adalah bagaimana data operasional berubah menjadi informasi yang dapat dipakai manajer untuk mengendalikan toko dan mengambil keputusan lintas cabang. AI bukan pengganti sistem informasi, melainkan salah satu komponen yang harus terhubung dengan proses, pemilik data, hak akses, dan prosedur kerja.

## Materi inti: dari transaksi menjadi keputusan
Sistem informasi manajemen menghubungkan sistem sumber (POS, inventori, pembelian, jadwal tenaga kerja, CRM) dengan proses pengumpulan, validasi, penyimpanan, analisis, dan penyajian informasi. Data transaksi harus memiliki definisi yang konsisten: waktu transaksi, SKU, cabang, satuan, harga neto, diskon, retur, dan status stok. Tanpa definisi tersebut, dashboard dapat menampilkan angka yang tampak presisi tetapi tidak dapat dibandingkan.

Bedakan tiga jenis otomasi. Otomasi deterministik menjalankan aturan yang ditetapkan, misalnya membuat peringatan ketika stok di bawah reorder point. Analitik prediktif memperkirakan hasil berdasarkan pola data, misalnya permintaan SKU per cabang. AI generatif menghasilkan atau merangkum teks dan dapat membantu menyusun ringkasan pengecualian, tetapi jawabannya harus diperiksa karena dapat menyampaikan informasi yang tidak didukung sumber. Pemilihan teknologi dimulai dari keputusan yang ingin diperbaiki, bukan dari tren teknologi.

## Arsitektur informasi untuk replenishment
Contoh alur: POS mengirim transaksi; inventori memperbarui saldo stok; sistem pembelian menyimpan lead time dan pesanan terbuka; data warehouse menyatukan histori per SKU-cabang-hari; dashboard menampilkan stock cover, stockout, dan rekomendasi pemesanan. Setiap tahap memerlukan pemilik dan pemeriksaan kualitas. SKU yang tidak aktif, transaksi batal, retur, promosi, dan hari toko tutup harus ditandai agar tidak dianggap sebagai permintaan normal.

Manajer perlu membedakan stok fisik, stok tersedia, stok dipesan, dan stok dalam perjalanan. Stok tersedia dapat dihitung sebagai stok fisik dikurangi reservasi dan barang rusak yang belum dapat dijual. Rekomendasi pembelian harus mempertimbangkan permintaan selama lead time, stok pengaman, pesanan terbuka, kapasitas rak, minimum order, dan anggaran. Prediksi tidak boleh langsung menjadi purchase order tanpa batas otorisasi.

## Kualitas data dan definisi indikator
Periksa kelengkapan, keunikan, validitas, konsistensi, ketepatan waktu, dan keterlacakan. Contoh: penjualan negatif bisa merupakan retur, bukan kesalahan; karena itu jenis transaksi harus dibedakan. Perubahan SKU, satuan karton ke pcs, dan pergantian kode cabang memerlukan tabel referensi yang memiliki tanggal efektif. Catat sumber, periode, zona waktu, versi transformasi, dan pihak yang menyetujui perubahan.

Untuk mengukur prediksi, MAE = rata-rata nilai absolut selisih aktual dan prediksi. WAPE = jumlah absolut error dibagi jumlah aktual, bila denominator tidak nol. Ukur juga bias forecast agar kesalahan yang terus-menerus terlalu tinggi atau terlalu rendah terlihat. Jangan membandingkan model antar kategori tanpa mempertimbangkan volume, pola musiman, promosi, dan kejadian stockout. Forecast yang baik pada data historis belum tentu menghasilkan keputusan yang baik bila biaya kehabisan stok dan biaya kelebihan stok berbeda.

## Hak akses, audit, dan penggunaan AI yang bertanggung jawab
Terapkan least privilege: kasir tidak memerlukan akses ke seluruh data pelanggan atau konfigurasi model; analis hanya memperoleh dataset yang diperlukan; perubahan master data dan parameter replenishment perlu jejak audit. Hindari memasukkan data pribadi pelanggan ke prompt jika agregat sudah cukup. Tetapkan retensi, tujuan pemrosesan, kontrol ekspor, dan prosedur insiden. Simpan input, versi model, waktu rekomendasi, alasan override, keputusan akhir, serta hasil aktual untuk evaluasi.

Gunakan human-in-the-loop untuk rekomendasi berdampak pada pembelian, harga, tenaga kerja, dan pelanggan. Sistem harus menampilkan sumber data, periode, tingkat ketidakpastian, serta alasan rekomendasi. Jika data terlambat, kualitas turun, atau model tidak yakin, gunakan fallback berbasis aturan dan minta pemeriksaan planner. Jangan mengotomasi keputusan yang tidak memiliki pemilik, batas kewenangan, atau mekanisme koreksi.

## Studi kasus: dashboard stok yang menyesatkan
Jaringan minimarket memiliki 24 cabang. Dashboard pusat menyatakan stok aman untuk minuman kemasan, tetapi enam cabang mengalami stockout pada jam sore. Setelah diperiksa, data pusat menggabungkan stok fisik dengan stok dalam perjalanan dan tidak mengecualikan barang rusak. Transaksi promosi juga tercatat dengan kode SKU lama. Manajer harus menentukan apakah masalah berasal dari data, proses replenishment, atau perubahan permintaan.

Diagnosis yang benar dimulai dengan rekonsiliasi stok per cabang, pemetaan kode SKU lama-baru, pemeriksaan waktu sinkronisasi, serta perbandingan penjualan saat promosi dan hari normal. Jangan langsung membeli lebih banyak untuk seluruh jaringan: cabang dengan stok berlebih dapat menambah biaya simpan. Pilot dilakukan pada kelompok cabang yang memiliki karakter permintaan sebanding, dengan cabang pembanding dan aturan penghentian.

## Praktikum sistem informasi
1. Buat kamus data minimal untuk SKU, cabang, tanggal, penjualan bersih, stok fisik, stok tersedia, pesanan terbuka, dan lead time.
2. Buat diagram aliran POS → inventori → data mart → dashboard → keputusan planner. Tandai pemilik data, validasi, dan titik audit.
3. Hitung stock cover = stok tersedia / rata-rata permintaan harian hanya jika permintaan harian positif dan periode pengamatan jelas.
4. Buat daftar pengecualian: SKU tidak aktif, transaksi batal, retur, promosi, data terlambat, dan stok rusak.
5. Tulis rekomendasi yang memisahkan perbaikan data, perbaikan proses, dan penggunaan model.

## Latihan beserta pembahasan
**Latihan 1.** Data penjualan harian suatu SKU adalah 18, 20, 0, 22, dan 20 unit. Hari ketiga toko tutup. Apakah rata-rata permintaan lima hari adalah 16 unit?
**Jawaban dan pembahasan:** Tidak tepat memakai 16 unit sebagai estimasi permintaan harian karena hari ketiga bukan hari operasional. Untuk empat hari buka, rata-rata penjualan adalah (18+20+22+20)/4 = 20 unit per hari. Simpan status toko tutup agar nol penjualan tidak dibaca sebagai permintaan nol.

**Latihan 2.** Sistem merekomendasikan 300 unit, sementara stok tersedia 90 unit, pesanan terbuka 120 unit, dan kebutuhan selama lead time 250 unit. Dengan asumsi tidak ada stok pengaman, berapa kebutuhan tambahan?
**Jawaban dan pembahasan:** Kebutuhan tambahan = 250 − 90 − 120 = 40 unit. Rekomendasi 300 unit tidak konsisten dengan asumsi yang diberikan. Periksa apakah rekomendasi memasukkan stok pengaman, minimum order, atau horizon yang berbeda sebelum menyetujui pesanan.

**Latihan 3.** Sebutkan dua alasan forecast model tidak boleh langsung mengeluarkan purchase order.
**Jawaban dan pembahasan:** Model dapat memakai data yang terlambat atau salah; selain itu, rekomendasi harus tunduk pada anggaran, MOQ, kapasitas, otorisasi, dan perubahan promosi. Sistem menyiapkan usulan, sedangkan pemegang kewenangan menyetujui atau menolak dengan alasan yang tercatat.

## Simulasi keputusan
Mahasiswa bertindak sebagai analis sistem informasi. Ubah status hari toko, promosi, dan stok rusak; bandingkan hasil dashboard sebelum dan sesudah koreksi. Pilih tindakan: koreksi data, gunakan aturan reorder point, atau uji forecast. Setiap pilihan harus menyebutkan data yang dibutuhkan, risiko, pemilik persetujuan, dan indikator keberhasilan. Keberhasilan bukan sekadar akurasi model, tetapi berkurangnya stockout tanpa kenaikan persediaan berlebih.

## Referensi dan batas penggunaan
Gunakan dokumentasi resmi sistem yang dianalisis, buku sistem informasi manajemen, literatur peramalan permintaan, serta regulasi perlindungan data yang berlaku. Catat sumber dan tanggal akses. Contoh angka dalam bab ini adalah data latihan, bukan data empiris perusahaan tertentu.$content$,
  learning_objectives = '["Membedakan otomasi berbasis aturan, analitik prediktif, dan AI generatif pada sistem informasi ritel.","Memetakan aliran data POS, inventori, pembelian, dan dashboard beserta pemilik serta kontrolnya.","Mengevaluasi kualitas data dan indikator forecast untuk keputusan replenishment.","Merancang pilot sistem informasi dengan hak akses, human review, fallback, dan audit trail."]'::jsonb,
  key_terms = '["sistem informasi manajemen","data warehouse","data mart","master data","stock cover","reorder point","lead time","MAE","WAPE","human-in-the-loop","audit trail"]'::jsonb,
  case_study = '{"title":"Dashboard stok yang menyesatkan","brief":"Jaringan 24 cabang mengalami stockout meskipun dashboard pusat menyatakan stok aman. Data pusat menggabungkan stok fisik dan stok dalam perjalanan, tidak mengecualikan barang rusak, dan belum memetakan kode SKU lama setelah promosi. Mahasiswa harus merekonsiliasi data dan membedakan masalah data dari masalah replenishment.","discussion_questions":["Data apa yang harus direkonsiliasi per cabang dan pada timestamp mana?","Bagaimana status toko tutup, retur, promosi, dan barang rusak memengaruhi forecast?","Kapan aturan reorder point lebih layak daripada model prediktif?","Siapa yang berwenang menyetujui pembelian dan bagaimana override dicatat?"]}'::jsonb,
  exercises = '[{"type":"analisis_data","prompt":"Penjualan SKU adalah 18, 20, 0, 22, 20 unit; hari ketiga toko tutup. Hitung rata-rata permintaan pada hari operasional dan jelaskan perlakuan hari tutup.","answer":"20 unit per hari operasional.","explanation":"Rata-rata dihitung dari empat hari buka: (18+20+22+20)/4. Hari tutup bukan observasi permintaan nol dan harus diberi kalender operasional."},{"type":"perhitungan_replenishment","prompt":"Kebutuhan selama lead time 250 unit; stok tersedia 90 unit; pesanan terbuka 120 unit; tanpa stok pengaman. Hitung kebutuhan tambahan.","answer":"40 unit.","explanation":"250 − 90 − 120 = 40 unit. Periksa MOQ dan stok pengaman terpisah agar rekomendasi tidak mencampur asumsi."},{"type":"desain_kontrol","prompt":"Tentukan tiga kontrol sebelum rekomendasi model menjadi purchase order.","answer":"Validasi data dan freshness; pemeriksaan planner atas promosi, stok rusak, MOQ, dan anggaran; persetujuan berjenjang dengan audit trail.","explanation":"Forecast adalah masukan keputusan, bukan otorisasi transaksi. Setiap exception harus memiliki pemilik dan fallback."}]'::jsonb,
  simulation = '{"title":"Lab rekonsiliasi dashboard stok","description":"Uji bagaimana hari toko tutup, promosi, stok rusak, dan pesanan terbuka mengubah rekomendasi replenishment. Bandingkan keputusan berbasis aturan dengan forecast setelah data divalidasi.","inputs":["Penjualan harian dan kalender operasional","Stok fisik, reservasi, barang rusak, dan pesanan terbuka","Lead time, MOQ, stok pengaman, dan anggaran"],"outputs":["Kebutuhan tambahan yang dapat dijelaskan","Daftar exception data dan pemilik perbaikan","Rekomendasi pilot dan KPI stockout serta overstock"],"decision_prompt":"Pilih koreksi data, aturan reorder point, atau pilot forecast; jelaskan bukti dan batas kewenangan sebelum pembelian disetujui.","success_criteria":["Hari tutup dan promosi tidak diperlakukan sebagai permintaan normal tanpa penanda","Perhitungan stok dan kebutuhan dapat direproduksi","Override, sumber data, dan persetujuan tercatat"]}'::jsonb,
  visualization = '{"type":"process_flow","title":"Arsitektur keputusan replenishment berbasis data","caption":"Ikuti data dari transaksi sampai keputusan; setiap tahap mempunyai pemilik, validasi, dan bukti audit.","steps":[{"title":"Kumpulkan data sumber","description":"Tarik POS, stok, pesanan terbuka, kalender toko, dan promosi.","outcome":"Dataset per SKU-cabang-hari terbentuk."},{"title":"Validasi dan rekonsiliasi","description":"Tandai retur, transaksi batal, stok rusak, SKU lama, dan keterlambatan sinkronisasi.","outcome":"Angka stok dan permintaan memiliki definisi konsisten."},{"title":"Hitung kebutuhan","description":"Bandingkan permintaan selama lead time dengan stok tersedia, pesanan terbuka, dan stok pengaman.","outcome":"Usulan kuantitas dapat dijelaskan."},{"title":"Review dan otorisasi","description":"Planner memeriksa exception, anggaran, MOQ, kapasitas, dan kewenangan.","outcome":"Keputusan disetujui atau di-override dengan alasan."},{"title":"Pantau hasil","description":"Ukur stockout, overstock, forecast error, dan biaya persediaan.","outcome":"Pilot dievaluasi dan model diperbaiki atau dihentikan."}]}'::jsonb,
  updated_at = now()
WHERE id = '383c42f4-e7e8-4c81-bf31-04d262404db1'::uuid;

UPDATE public.retail_course_chapters
SET
  content = $content$# Bab 13 — AI, Otomasi, dan Batas Penggunaan

## Capaian pembelajaran
Setelah mempelajari bab ini, mahasiswa mampu menyusun business case adopsi AI; menilai kesiapan proses, data, manusia, dan teknologi; merancang pilot dengan baseline dan kelompok pembanding; serta menetapkan tata kelola model, pengawasan manusia, dan kriteria scale, revise, atau stop.

## Konteks mata kuliah
Mata kuliah: Semester 7 — Manajemen Inovasi dan Teknologi. Fokus bab adalah keputusan inovasi: kapan AI memberi nilai tambah, bagaimana mengelola perubahan, dan bagaimana mencegah organisasi mengadopsi teknologi tanpa kebutuhan yang jelas. Keberhasilan inovasi dinilai dari manfaat yang terukur, penerimaan pengguna, pengendalian risiko, dan kemampuan operasi mempertahankan solusi setelah pilot.

## Materi inti: mulai dari masalah dan nilai
Adopsi AI dimulai dengan merumuskan keputusan yang lambat, mahal, tidak konsisten, atau sulit diskalakan. Tuliskan kondisi saat ini, pihak terdampak, frekuensi keputusan, biaya kesalahan, dan hasil yang diharapkan. Bandingkan AI dengan alternatif yang lebih sederhana: memperbaiki master data, menyusun SOP, menambah aturan, memperbaiki integrasi, atau memberi pelatihan. Jika aturan sederhana menyelesaikan masalah dengan biaya dan risiko lebih rendah, AI bukan pilihan yang wajib.

Pisahkan use case menjadi prediksi, klasifikasi, optimasi, pencarian, dan generasi konten. Forecast permintaan memprediksi kuantitas; klasifikasi keluhan mengelompokkan tiket; optimasi menyusun alokasi dengan batas kapasitas; pencarian mengambil dokumen yang relevan; AI generatif merangkum atau menyusun draf. Setiap jenis memiliki ukuran keberhasilan dan risiko yang berbeda. Jangan memakai satu skor akurasi untuk semua use case.

## Kesiapan organisasi dan data
Nilai kualitas proses sebelum menilai model. Proses yang belum memiliki definisi pemilik, input, output, exception, dan eskalasi akan sulit diotomasi. Audit data mencakup kelengkapan, representativitas, label, perubahan definisi, data sensitif, hak penggunaan, dan periode. Data historis dapat memuat bias keputusan lama; model yang menirunya tidak otomatis membuat keputusan lebih adil atau lebih tepat.

Buat peta tanggung jawab: sponsor bisnis menetapkan tujuan dan batas risiko; product owner mengelola prioritas; data owner menyetujui akses dan definisi; tim teknologi mengelola integrasi dan keamanan; pengguna operasional menguji kegunaan; fungsi risiko atau kepatuhan meninjau dampak. Tetapkan siapa yang dapat menyetujui perubahan model, menghentikan pilot, dan memulihkan proses manual.

## Business case dan evaluasi manfaat
Hitung total cost of ownership, bukan hanya biaya lisensi. Komponen dapat mencakup integrasi, pembersihan data, infrastruktur, pelatihan, review manusia, monitoring, keamanan, dukungan vendor, dan biaya keluar. Manfaat harus dikaitkan dengan baseline: jam kerja yang benar-benar dihemat, pengurangan stockout, penurunan error, waktu respons, atau kontribusi margin tambahan. Hindari menghitung manfaat yang sama dua kali.

Pilot perlu hipotesis yang dapat dibantah. Contoh: rekomendasi forecast mengurangi stockout pada 20 SKU terpilih tanpa menaikkan hari persediaan di atas batas. Tetapkan kelompok perlakuan dan pembanding yang sebanding, periode, metrik utama, guardrail, ukuran sampel, dan aturan penghentian. Jika hanya ada satu toko atau sampel kecil, nyatakan keterbatasan dan jangan mengklaim dampak kausal yang kuat.

## Tata kelola model dan human oversight
Dokumentasikan sumber data, versi dataset, versi model, konfigurasi, tanggal evaluasi, batas penggunaan, dan pihak yang menyetujui. Uji performa per cabang, kategori, periode, dan kondisi promosi agar rata-rata tidak menutupi kelompok yang dirugikan. Pantau data drift, concept drift, error, latensi, biaya per keputusan, tingkat override, serta keluhan pengguna. Perubahan model harus melalui pengujian regresi dan persetujuan.

Sediakan penjelasan yang dapat dipakai operator: faktor utama, data yang digunakan, tingkat ketidakpastian, dan alasan rekomendasi. Pengguna harus dapat menolak, mengoreksi, atau mengeskalasi. Untuk keputusan yang berdampak pada harga, kredit, pekerja, pelanggan, keselamatan, atau hak seseorang, jangan menyerahkan keputusan final pada model tanpa kontrol manusia dan dasar kebijakan yang sah. Sediakan fallback manual ketika layanan gagal, model tidak yakin, atau data tidak lengkap.

## Vendor, keamanan, dan keberlanjutan inovasi
Periksa lokasi pemrosesan data, subprosesor, retensi, pelatihan model oleh vendor, enkripsi, kontrol akses, audit, SLA, portability, dan mekanisme penghapusan. Nilai risiko lock-in melalui format data, API, biaya migrasi, dan ketersediaan alternatif. Kontrak harus menjelaskan kepemilikan output, batas tanggung jawab, pemberitahuan insiden, dan dukungan saat penghentian layanan. Hindari memasukkan rahasia dagang atau data pribadi ke layanan yang belum disetujui.

Inovasi berkelanjutan membutuhkan change management. Libatkan pengguna sejak penentuan masalah; jelaskan apa yang berubah dan apa yang tidak berubah; latih cara membaca rekomendasi dan mengajukan keberatan; ukur adopsi tanpa menghukum pelaporan kesalahan. Umpan balik lapangan menjadi masukan untuk memperbaiki proses, bukan alasan untuk menghapus kontrol.

## Studi kasus: pilot forecast setelah promosi
Jaringan ritel menjalankan pilot forecast pada 30 cabang. Pada bulan pertama, error turun dibanding baseline. Setelah promosi nasional dan perubahan harga, permintaan melonjak, tetapi model tetap merekomendasikan stok rendah. Planner mulai mengabaikan rekomendasi dan membeli berdasarkan intuisi. Vendor menawarkan model baru dengan biaya lisensi lebih tinggi.

Keputusan yang bertanggung jawab bukan langsung membeli model baru. Tim perlu memeriksa apakah kalender promosi dan perubahan harga masuk ke fitur, apakah data stockout membatasi observasi permintaan, apakah ada drift, dan apakah model dievaluasi pada periode promosi. Bandingkan biaya memperbaiki data dan proses dengan migrasi vendor. Tentukan apakah pilot diperpanjang dengan batas SKU, apakah rekomendasi dibatasi pada confidence tertentu, atau apakah fallback manual diaktifkan.

## Praktikum business case dan pilot
1. Tulis problem statement satu paragraf yang memuat baseline, keputusan, pihak terdampak, dan biaya kesalahan.
2. Bandingkan minimal dua solusi: perbaikan proses/aturan dan AI. Nilai manfaat, TCO, risiko, kesiapan data, dan reversibilitas.
3. Susun pilot dengan hipotesis, kelompok pembanding, periode, metrik utama, guardrail, serta aturan scale/revise/stop.
4. Buat model card ringkas: tujuan, data, versi, batas penggunaan, metrik per segmen, risiko, pemilik, dan fallback.
5. Buat rencana perubahan kerja yang memuat pelatihan, kanal umpan balik, dan pemilik eskalasi.

## Latihan beserta pembahasan
**Latihan 1.** Model memiliki WAPE 12% pada bulan normal dan 31% saat promosi. Rata-rata bulanan terlihat 16%. Apakah model layak dipakai tanpa batas?
**Jawaban dan pembahasan:** Tidak. Rata-rata menutupi performa pada kondisi penting. Laporkan metrik per kondisi, masukkan kalender promosi atau buat aturan khusus, batasi rekomendasi ketika confidence rendah, dan evaluasi ulang sebelum scale.

**Latihan 2.** Vendor menawarkan lisensi Rp120 juta per tahun. Integrasi Rp40 juta, pelatihan Rp15 juta, monitoring Rp20 juta per tahun. Penghematan tenaga kerja yang dapat diverifikasi Rp90 juta per tahun dan pengurangan kerugian stockout Rp55 juta per tahun. Hitung manfaat bersih tahun pertama sebelum biaya lain.
**Jawaban dan pembahasan:** Total manfaat terukur Rp145 juta. Biaya tahun pertama Rp175 juta (120+40+15), ditambah monitoring Rp20 juta jika belum termasuk lisensi, sehingga manfaat bersih −Rp50 juta. Periksa apakah ada biaya review manusia, pajak, infrastruktur, dan biaya keluar. Angka ini bukan keputusan final tanpa asumsi yang diverifikasi.

**Latihan 3.** Tentukan tiga alasan pilot harus dihentikan sementara.
**Jawaban dan pembahasan:** Data input tidak lengkap atau melanggar izin; model melewati guardrail dampak atau error; layanan tidak dapat diaudit atau fallback manual tidak tersedia. Penghentian sementara adalah kontrol, bukan kegagalan inovasi.

## Simulasi keputusan inovasi
Pilih antara aturan reorder point, forecast model, dan layanan AI vendor. Ubah asumsi biaya integrasi, error saat promosi, tingkat override, serta kapasitas tim. Simulasi menampilkan TCO, manfaat terukur, risiko residual, dan kesiapan operasi. Rekomendasi scale hanya muncul bila metrik utama tercapai, guardrail aman, pemilik tersedia, dan fallback telah diuji.

## Referensi dan batas penggunaan
Gunakan literatur tata kelola AI, manajemen inovasi, manajemen risiko, dokumentasi vendor, standar keamanan, dan regulasi yang berlaku. Verifikasi versi dan tanggal sumber. Angka dalam latihan adalah asumsi pendidikan, bukan penawaran vendor atau hasil perusahaan tertentu.$content$,
  learning_objectives = '["Merumuskan use case AI dari masalah bisnis dan membandingkannya dengan solusi non-AI.","Menghitung TCO dan manfaat inovasi berdasarkan baseline yang dapat diverifikasi.","Merancang pilot AI dengan hipotesis, pembanding, metrik, guardrail, dan aturan scale/revise/stop.","Menyusun tata kelola model, human oversight, keamanan vendor, dan rencana perubahan organisasi."]'::jsonb,
  key_terms = '["business case","total cost of ownership","pilot","baseline","guardrail","model card","data drift","concept drift","human oversight","vendor lock-in","fallback"]'::jsonb,
  case_study = '{"title":"Pilot forecast setelah promosi","brief":"Pilot forecast pada 30 cabang membaik pada bulan normal tetapi error meningkat saat promosi nasional. Planner mengabaikan rekomendasi dan vendor menawarkan model baru yang lebih mahal. Mahasiswa harus menguji data promosi, drift, biaya perbaikan, dan kelayakan scale atau stop.","discussion_questions":["Apakah hasil rata-rata cukup untuk menyatakan pilot berhasil?","Data dan metrik apa yang perlu dipisahkan untuk periode promosi?","Bagaimana membandingkan perbaikan data dengan pembelian model baru?","Apa guardrail dan kondisi penghentian yang harus ditetapkan?"]}'::jsonb,
  exercises = '[{"type":"evaluasi_model","prompt":"WAPE model 12% pada bulan normal dan 31% saat promosi; rata-rata bulanan 16%. Apakah model boleh dipakai tanpa batas?","answer":"Tidak. Model harus dievaluasi per kondisi dan dibatasi ketika error atau ketidakpastian melewati guardrail.","explanation":"Rata-rata dapat menyembunyikan kegagalan pada periode kritis. Masukkan fitur promosi, lakukan backtest khusus, dan sediakan fallback."},{"type":"business_case","prompt":"Lisensi Rp120 juta/tahun, integrasi Rp40 juta, pelatihan Rp15 juta, monitoring Rp20 juta/tahun. Manfaat terverifikasi Rp90 juta penghematan tenaga kerja dan Rp55 juta pengurangan kerugian stockout. Hitung manfaat bersih tahun pertama.","answer":"Manfaat Rp145 juta; biaya Rp195 juta bila monitoring tahun pertama dihitung terpisah; manfaat bersih −Rp50 juta.","explanation":"Jangan menghilangkan biaya monitoring. Tambahkan biaya review manusia, infrastruktur, pajak, dan exit bila relevan sebelum keputusan."},{"type":"governance","prompt":"Sebutkan kondisi yang mewajibkan pilot dihentikan sementara.","answer":"Pelanggaran izin atau kualitas data, guardrail dampak/error terlampaui, audit trail tidak tersedia, atau fallback manual gagal.","explanation":"Kondisi penghentian melindungi pelanggan dan operasi sambil tim melakukan diagnosis dan perbaikan."}]'::jsonb,
  simulation = '{"title":"Gerbang keputusan investasi AI","description":"Bandingkan aturan sederhana, pengembangan model internal, dan layanan vendor. Ubah TCO, error saat promosi, tingkat override, kapasitas tim, serta risiko vendor untuk menentukan apakah pilot dilanjutkan, direvisi, atau dihentikan.","inputs":["Biaya lisensi, integrasi, monitoring, pelatihan, dan review manusia","Manfaat terukur dari baseline dan kelompok pembanding","Error per segmen, tingkat override, kesiapan data, dan risiko residual"],"outputs":["TCO dan manfaat bersih tahun pertama","Skor kesiapan operasi dan risiko","Keputusan scale, revise, atau stop beserta alasan"],"decision_prompt":"Pilih solusi yang paling reversibel dan memiliki bukti manfaat. Tetapkan ambang error, pemilik model, human review, dan fallback sebelum scale.","success_criteria":["Asumsi biaya dan manfaat dipisahkan serta dapat diverifikasi","Kinerja dilaporkan per kondisi penting, bukan hanya rata-rata","Keputusan memiliki guardrail, pemilik, dan rencana fallback"]}'::jsonb,
  visualization = '{"type":"process_flow","title":"Stage-gate adopsi AI yang bertanggung jawab","caption":"Setiap gerbang membutuhkan bukti dan pemilik keputusan; pilot tidak otomatis menjadi implementasi penuh.","steps":[{"title":"Framing masalah","description":"Definisikan keputusan, baseline, pihak terdampak, dan biaya kesalahan.","outcome":"Use case dan hasil yang diharapkan jelas."},{"title":"Bandingkan alternatif","description":"Nilai perbaikan proses, aturan, model internal, dan vendor berdasarkan TCO serta risiko.","outcome":"Pilihan teknologi memiliki alasan bisnis."},{"title":"Uji kesiapan dan pilot","description":"Audit data, tetapkan pembanding, metrik, guardrail, dan ruang lingkup terbatas.","outcome":"Bukti pilot dapat direproduksi."},{"title":"Tata kelola dan review manusia","description":"Tetapkan model card, akses, override, monitoring drift, dan fallback manual.","outcome":"Operasi aman dan dapat diaudit."},{"title":"Gerbang scale atau stop","description":"Evaluasi manfaat, biaya, dampak per segmen, adopsi, dan risiko residual.","outcome":"Keputusan scale, revise, atau stop disetujui pemilik."}]}'::jsonb,
  updated_at = now()
WHERE id = '4e5738ee-9399-430a-882a-d60d04c776ac'::uuid;
