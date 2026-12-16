begin;
update public.retail_course_chapters set
content=$c$# Bab 5 — Etika Transaksi dan Perlindungan Konsumen

## Tujuan belajar
Mahasiswa mampu mengaudit kejujuran transaksi, mengenali praktik penjualan yang menyesatkan, menangani keluhan berbasis bukti, dan merancang perlindungan pelanggan dari informasi hingga purnajual.

## Prinsip etika transaksi
Transaksi yang etis memenuhi empat syarat: informasi material disampaikan sebelum pembayaran; harga, satuan, diskon, dan syarat promosi konsisten; keputusan pelanggan tidak diperoleh melalui tekanan atau manipulasi; dan bukti transaksi dapat diperiksa. Perlindungan konsumen bukan hanya tugas kasir. Tim kategori menjaga klaim produk, pemasaran menjaga ketentuan promosi, sistem menjaga harga POS, gudang menjaga mutu dan tanggal kedaluwarsa, sedangkan supervisor memastikan mekanisme keluhan berjalan.

Bedakan kesalahan, kelalaian proses, dan kesengajaan. Selisih harga dapat berasal dari label lama, jadwal promosi yang salah, sinkronisasi POS terlambat, atau tindakan individu. Jangan menuduh sebelum memeriksa kronologi, log perubahan, versi materi promosi, dan struk. Namun, ketidakpastian penyebab tidak boleh menjadi alasan menunda perlindungan pelanggan.

## Titik kendali perjalanan transaksi
**Sebelum pembelian:** iklan dan label harus akurat, stok dan syarat promo jelas, serta klaim kesehatan/keamanan tidak melampaui bukti.
**Saat pemilihan:** staf menjawab berdasarkan spesifikasi yang disetujui, tidak menyembunyikan biaya atau alternatif yang relevan.
**Saat pembayaran:** POS menampilkan harga dan total yang dapat diperiksa; diskon dan metode pembayaran dijelaskan.
**Setelah pembayaran:** struk, retur, garansi, pengaduan, dan penarikan produk ditangani sesuai kebijakan dan ketentuan resmi yang berlaku.

## Uji klaim dan promosi
Untuk setiap klaim, catat kalimat persis, media, masa berlaku, sumber bukti, pemilik persetujuan, dan risiko salah tafsir. Kata “termurah”, “gratis”, “aman”, atau “100%” membutuhkan definisi dan bukti yang sesuai. Syarat yang mengubah keputusan pembelian tidak boleh disembunyikan dalam tulisan yang sulit ditemukan. Periksa pula konsistensi harga per unit, batas pembelian, wilayah, waktu, dan pengecualian.

## Studi kasus: cashback yang tidak masuk
Promo digital menyatakan cashback Rp10.000 untuk pembelian dua produk tertentu. Pelanggan membeli dua unit, tetapi POS hanya mencatat satu SKU karena barcode kemasan promosi berbeda. Ada 23 transaksi serupa pada hari itu. Tim harus menjaga bukti transaksi, memeriksa syarat kampanye dan mapping SKU, menentukan cakupan pelanggan terdampak, serta menyusun pemulihan yang telah disetujui. Data 23 transaksi adalah skenario latihan, bukan data toko nyata.

## Latihan berpembahasan
1. **Audit promosi:** sebutkan lima bukti sebelum menyimpulkan pelanggan tidak memenuhi syarat. **Pembahasan:** materi kampanye dan versinya, periode/wilayah, SKU dan barcode, struk/waktu transaksi, serta log POS atau mapping promosi.
2. **Segmentasi dampak:** bagaimana mengidentifikasi transaksi lain yang terdampak tanpa membuka data pribadi berlebihan? **Pembahasan:** gunakan query transaksi berdasarkan SKU, waktu, cabang, dan aturan promo; batasi akses; tampilkan identitas hanya kepada petugas yang perlu menghubungi pelanggan.
3. **Pemulihan:** susun alur untuk 23 transaksi. **Pembahasan:** verifikasi aturan; hitung transaksi valid; minta otorisasi; hubungi melalui kanal sah bila diperlukan; koreksi manfaat; rekonsiliasi dan dokumentasikan.
4. **Pencegahan:** tentukan tiga kontrol dan KPI. **Pembahasan:** uji barcode sebelum kampanye, rekonsiliasi POS terhadap aturan promo, serta alert kegagalan redemption; ukur redemption error, keluhan per 1.000 transaksi, dan waktu penyelesaian.

## Praktikum — Consumer Protection Desk
Peserta menerima contoh materi promo, struk, daftar SKU, dan log POS sintetis. Hasil kerja berupa audit klaim, daftar transaksi terdampak, keputusan pemulihan, pesan pelanggan yang transparan, dan kontrol pencegahan. Nilai praktik berdasarkan ketepatan bukti, privasi, kewenangan, dan kejelasan komunikasi.

## Visualisasi: jalur perlindungan konsumen
Petakan alur: materi dan klaim disetujui → harga/SKU diuji → pelanggan menerima informasi → POS memvalidasi transaksi → bukti disimpan → keluhan ditriase → pemulihan diotorisasi → akar masalah dan kontrol diperbaiki.

## Refleksi
Perlindungan yang baik tidak berhenti pada pengembalian uang. Organisasi harus menjelaskan apa yang diketahui, memperbaiki dampak secara proporsional, menjaga privasi, dan mencegah kejadian berulang. Periksa peraturan konsumen dan kebijakan promosi resmi yang berlaku sebelum mengambil keputusan hukum atau operasional.$c$,
learning_objectives='["Mengaudit kejujuran informasi harga, klaim, dan syarat promosi pada setiap tahap transaksi.","Membedakan kesalahan sistem, kelalaian proses, dan dugaan kesengajaan berdasarkan bukti.","Menyusun pemulihan keluhan yang transparan, berotorisasi, dan menjaga privasi pelanggan.","Merancang kontrol promosi dan KPI perlindungan konsumen."]'::jsonb,
key_terms='["transparansi harga","klaim promosi","redemption","bukti transaksi","service recovery","privasi pelanggan","audit trail"]'::jsonb,
case_study='{"title":"Cashback tidak masuk akibat mapping SKU","brief":"Promo dua produk menjanjikan cashback Rp10.000, tetapi POS hanya mengenali satu SKU. Terdapat 23 transaksi serupa dalam skenario latihan.","discussion_questions":["Bukti apa yang harus diperiksa?","Bagaimana menemukan transaksi terdampak dengan minimisasi data?","Siapa yang mengotorisasi pemulihan?","Kontrol apa mencegah pengulangan?"]}'::jsonb,
exercises='[{"type":"audit","prompt":"Sebutkan lima bukti untuk memeriksa kelayakan cashback.","answer":"Versi materi kampanye, periode dan wilayah, SKU/barcode, struk/waktu, log POS dan mapping promo.","explanation":"Kesimpulan harus mengacu pada syarat yang berlaku ketika transaksi terjadi."},{"type":"privacy","prompt":"Bagaimana mengidentifikasi transaksi terdampak tanpa membuka data pribadi berlebihan?","answer":"Filter SKU, waktu, cabang, dan aturan; batasi akses; gunakan identitas hanya saat tindak lanjut yang sah.","explanation":"Penyelesaian keluhan memerlukan data secukupnya dan akses berbasis peran."},{"type":"recovery","prompt":"Rancang pemulihan 23 transaksi.","answer":"Verifikasi syarat, hitung transaksi valid, minta otorisasi, hubungi pelanggan melalui kanal sah, koreksi manfaat, rekonsiliasi, dokumentasikan.","explanation":"Pemulihan harus konsisten dan dapat diaudit."},{"type":"controls","prompt":"Pilih tiga kontrol dan KPI.","answer":"Uji barcode pra-kampanye, rekonsiliasi aturan-POS, alert redemption gagal; ukur error, keluhan per 1.000 transaksi, waktu penyelesaian.","explanation":"Kontrol perlu pemilik dan indikator yang terukur."}]'::jsonb,
simulation='{"title":"Consumer Protection Desk","description":"Audit promo sintetis, struk, SKU, dan log POS; tentukan transaksi valid dan susun pemulihan.","inputs":["materi promo dan versinya","struk sintetis","daftar SKU/barcode","log POS dan waktu"],"outputs":["audit klaim","daftar dampak","keputusan pemulihan","pesan pelanggan","rencana kontrol"]}'::jsonb,
visualization='{"type":"process_flow","title":"Consumer transaction protection","steps":["Setujui materi dan bukti klaim","Uji harga, SKU, periode dan syarat promo","Sampaikan informasi yang mudah dipahami","Validasi transaksi di POS","Simpan bukti secara aman","Triage keluhan dan verifikasi dampak","Otorisasi pemulihan dan komunikasi","Analisis akar masalah dan perbaiki kontrol"]}'::jsonb,
updated_at=now()
where document_id='0e0f98c6-b598-4c72-add5-a524e0594723' and chapter_number=5;

update public.retail_course_chapters set
content=$c$# Bab 6 — Bentuk Badan Usaha dan Perizinan

## Tujuan belajar
Mahasiswa dapat membedakan bentuk organisasi usaha, menilai konsekuensi tanggung jawab dan tata kelola, serta menyusun peta pemeriksaan perizinan usaha ritel tanpa menganggap satu izin berlaku untuk semua kegiatan.

## Memilih bentuk badan usaha
Bentuk usaha memengaruhi siapa pemiliknya, siapa yang berwenang mengambil keputusan, bagaimana modal dihimpun, bagaimana laba dibagikan, dan bagaimana tanggung jawab ditanggung. Usaha perseorangan relatif sederhana untuk dimulai, tetapi pemilik memikul tanggung jawab usaha secara langsung sesuai ketentuan yang berlaku. Persekutuan mengandalkan kesepakatan para sekutu; kewenangan dan tanggung jawab bergantung pada bentuk dan aturan yang mengaturnya. Perseroan memiliki kepribadian hukum terpisah, organ tata kelola, pencatatan, dan kewajiban formal yang lebih terstruktur. Koperasi menempatkan anggota sebagai pemilik sekaligus pengguna/penggerak usaha dengan prinsip dan tata kelola koperasi.

Jangan memilih hanya berdasarkan biaya pendirian. Pertimbangkan jumlah pendiri, kebutuhan investor, risiko produk, rencana ekspansi, pemisahan aset pribadi-usaha, akuntabilitas, dan kemampuan memenuhi pelaporan.

## Peta perizinan berbasis kegiatan
Perizinan ditentukan oleh identitas pelaku usaha, lokasi, skala, tingkat risiko, KBLI/kegiatan, produk, dan fasilitas. Nomor Induk Berusaha melalui sistem OSS merupakan identitas dasar pelaku usaha, tetapi tidak otomatis menggantikan seluruh persyaratan. Kegiatan tertentu dapat memerlukan sertifikat standar, izin, persetujuan lokasi/bangunan, pemenuhan standar produk, atau kewajiban sektoral. Penjualan pangan olahan, obat, kosmetik, alkohol, produk segar, dan layanan tertentu dapat memiliki persyaratan berbeda. Periksa sumber resmi OSS dan instansi sektoral pada saat pengajuan; jangan memakai daftar lama sebagai nasihat hukum.

## Matriks kesiapan pembukaan gerai
Catat: badan usaha dan pengurus; NIB dan KBLI sesuai aktivitas nyata; alamat dan kesesuaian ruang; persyaratan bangunan dan keselamatan; izin/standar produk bila relevan; kewajiban pajak dan ketenagakerjaan; kontrak sewa dan utilitas; serta dokumen lingkungan sesuai skala dan aturan. Setiap item harus memiliki status, sumber resmi, PIC, tanggal pemeriksaan, bukti, dan masa berlaku jika ada.

## Studi kasus: minimarket memperluas layanan
Dua pendiri ingin membuka minimarket yang juga menerima pembayaran tagihan dan menjual makanan siap saji. Mereka berencana menambah cabang dalam dua tahun. Pilihan badan usaha harus mempertimbangkan pembagian kepemilikan, investasi, pengendalian, dan risiko. Peta izin perlu memisahkan kegiatan perdagangan umum, fasilitas pembayaran melalui mitra berwenang, dan pengolahan/penyajian pangan. Jangan menyimpulkan izin spesifik tanpa memeriksa KBLI, lokasi, skala, dan regulasi terkini.

## Latihan berpembahasan
1. **Pemilihan bentuk:** mengapa usaha perseorangan belum tentu ideal bagi dua pendiri yang ingin menerima investor? **Pembahasan:** struktur kepemilikan, hak suara, pengalihan bagian, tanggung jawab, dan tata kelola perlu jelas; bentuk perseroan mungkin lebih sesuai, tetapi keputusan memerlukan kajian biaya dan hukum.
2. **Klasifikasi kegiatan:** apakah NIB otomatis mengizinkan seluruh aktivitas gerai? **Pembahasan:** tidak. Kegiatan dan tingkat risiko menentukan persyaratan lanjutan; cocokkan KBLI dan periksa OSS/instansi sektoral.
3. **Audit dokumen:** buat register izin. **Pembahasan:** kolom minimal: kegiatan, dasar persyaratan resmi, dokumen, status, PIC, tanggal verifikasi, masa berlaku, dan tautan bukti.
4. **Ekspansi:** apa yang harus diperiksa sebelum cabang baru dibuka? **Pembahasan:** lokasi dan zonasi, kegiatan aktual, standar bangunan/keselamatan, produk, tenaga kerja, pajak, kontrak, serta kewajiban daerah.

## Praktikum — Retail Business Readiness Mapper
Mahasiswa membandingkan dua bentuk usaha untuk skenario dua pendiri, lalu membuat checklist berbasis aktivitas dan risiko. Hasil harus menyertakan asumsi, sumber resmi yang diperiksa, item yang belum pasti, dan keputusan go/no-go yang dapat dipertanggungjawabkan.

## Visualisasi: peta pendirian dan kepatuhan
Pilih bentuk usaha → tetapkan pendiri, modal dan tata kelola → tentukan kegiatan dan KBLI → periksa lokasi dan tingkat risiko → identifikasi izin/standar tambahan → kumpulkan bukti dan PIC → verifikasi pada OSS/instansi → jadwalkan pembaruan.

## Refleksi
Legalitas bukan pekerjaan sekali saat membuka toko. Perubahan lokasi, produk, layanan, skala, atau struktur kepemilikan dapat mengubah kewajiban. Gunakan portal pemerintah dan penasihat berwenang untuk keputusan kasus nyata.$c$,
learning_objectives='["Membandingkan bentuk usaha berdasarkan kepemilikan, modal, tata kelola, dan tanggung jawab.","Menjelaskan fungsi NIB dan keterbatasannya terhadap persyaratan kegiatan berisiko.","Menyusun register perizinan berdasarkan KBLI, lokasi, skala, produk, dan layanan.","Mengevaluasi kesiapan pembukaan atau ekspansi gerai dengan bukti dan PIC."]'::jsonb,
key_terms='["badan usaha","perseroan","persekutuan","koperasi","NIB","KBLI","OSS","tingkat risiko","sertifikat standar"]'::jsonb,
case_study='{"title":"Minimarket dua pendiri dengan layanan tambahan","brief":"Dua pendiri merencanakan minimarket, pembayaran tagihan melalui mitra, dan makanan siap saji, lalu ekspansi cabang dalam dua tahun.","discussion_questions":["Bentuk usaha apa yang perlu dibandingkan?","Kegiatan mana yang harus dipetakan terpisah?","Bagaimana memastikan persyaratan terbaru?","Apa syarat go/no-go sebelum cabang dibuka?"]}'::jsonb,
exercises='[{"type":"entity_choice","prompt":"Mengapa usaha perseorangan belum tentu tepat bagi dua pendiri yang mencari investor?","answer":"Hak kepemilikan, suara, pengalihan kepentingan, tanggung jawab, dan tata kelola perlu diatur; bandingkan bentuk yang memiliki struktur tersebut.","explanation":"Pilihan harus mengikuti kebutuhan modal, risiko, dan tata kelola, bukan sekadar biaya awal."},{"type":"licensing","prompt":"Apakah NIB otomatis mengizinkan semua aktivitas gerai?","answer":"Tidak. Cocokkan kegiatan dan KBLI, tingkat risiko, serta persyaratan sektoral/lokasi di OSS dan instansi terkait.","explanation":"Identitas usaha tidak selalu menggantikan izin atau standar kegiatan."},{"type":"register","prompt":"Buat register kepatuhan minimum.","answer":"Kegiatan, sumber persyaratan, dokumen, status, PIC, tanggal verifikasi, masa berlaku, dan bukti.","explanation":"Register membuat kewajiban dapat dipantau dan diperbarui."},{"type":"expansion","prompt":"Sebutkan pemeriksaan sebelum cabang baru dibuka.","answer":"Lokasi, kegiatan/KBLI, bangunan dan keselamatan, produk, pekerja, pajak, kontrak, dan kewajiban daerah.","explanation":"Kepatuhan melekat pada aktivitas dan lokasi, bukan hanya nama perusahaan."}]'::jsonb,
simulation='{"title":"Retail Business Readiness Mapper","description":"Bandingkan bentuk usaha dan susun peta izin berbasis aktivitas, lokasi, skala, dan risiko.","inputs":["profil pendiri dan modal","daftar kegiatan gerai","lokasi dan luas","jenis produk dan layanan","sumber persyaratan resmi"],"outputs":["matriks bentuk usaha","register dokumen dan PIC","daftar ketidakpastian","rekomendasi go/no-go"]}'::jsonb,
visualization='{"type":"process_flow","title":"Business formation and licensing map","steps":["Tentukan pendiri, modal, dan tujuan ekspansi","Bandingkan bentuk usaha dan tanggung jawab","Daftarkan kegiatan nyata dan KBLI","Periksa lokasi, skala, dan tingkat risiko","Identifikasi NIB serta izin atau standar tambahan","Verifikasi persyaratan di OSS dan instansi resmi","Simpan bukti, PIC, masa berlaku dan jadwal review"]}'::jsonb,
updated_at=now()
where document_id='0e0f98c6-b598-4c72-add5-a524e0594723' and chapter_number=6;

update public.retail_course_chapters set
content=$c$# Bab 7 — Kontrak, Bukti, dan Tanggung Jawab Hukum

## Tujuan belajar
Mahasiswa mampu membaca elemen penting kontrak ritel, mengelola bukti transaksi dan pelaksanaan, mengenali wanprestasi atau sengketa potensial, serta menentukan eskalasi yang tepat tanpa memberi kesimpulan hukum prematur.

## Fungsi kontrak dalam rantai ritel
Kontrak menyelaraskan apa yang dijanjikan para pihak: barang/jasa, spesifikasi, kuantitas, harga, jadwal, tempat penyerahan, pembayaran, pemeriksaan, garansi, perubahan, penghentian, dan penyelesaian perselisihan. Kontrak yang baik juga menetapkan siapa yang berwenang menyetujui perubahan serta bagaimana pemberitahuan resmi disampaikan. Purchase order, surat jalan, berita acara, faktur, dan korespondensi dapat menjadi bagian dari rangkaian bukti; hubungan hukumnya perlu dibaca sesuai dokumen dan aturan yang berlaku.

Jangan menganggap tanda tangan saja menyelesaikan semua risiko. Pastikan pihak yang menandatangani berwenang, lampiran versi benar, ruang lingkup tidak ambigu, dan kewajiban dapat diukur. Klausul yang tidak dipahami harus diklarifikasi sebelum komitmen dibuat.

## Bukti dan rantai penguasaan
Bukti operasional mencakup kontrak dan addendum, PO, penerimaan barang, foto kondisi, nomor batch, faktur, bukti pembayaran, tiket keluhan, log sistem, serta notulen. Catat siapa membuat atau menerima bukti, kapan, dari sistem mana, perubahan yang terjadi, dan siapa yang mengaksesnya. Simpan dokumen asli atau salinan yang dapat diverifikasi; jangan mengedit foto atau menghapus pesan yang relevan. Batasi akses berdasarkan kebutuhan dan kebijakan retensi.

## Ketika kewajiban tidak terpenuhi
Pisahkan empat pertanyaan: kewajiban apa yang disepakati; bukti pelaksanaan apa yang tersedia; apa penyimpangan dan dampaknya; serta mekanisme pemberitahuan atau penyelesaian apa yang disepakati. Keterlambatan pemasok belum tentu otomatis menjadi wanprestasi tanpa melihat tanggal, toleransi, sebab, pemberitahuan, dan klausul. Tim toko harus menjaga barang dan data, membuat kronologi faktual, memberi tahu pihak berwenang, serta tidak mengakui atau menjanjikan kompensasi di luar kewenangan.

## Studi kasus: pemasok mengirim kulkas display terlambat
Kontrak menyebut 10 unit tiba sebelum pembukaan gerai. Delapan unit tiba sesuai jadwal; dua unit datang empat hari kemudian dan satu di antaranya tidak sesuai kapasitas. Cabang menunda penataan produk dingin. Tim harus memeriksa kontrak, spesifikasi lampiran, PO, berita acara, komunikasi perubahan, dan dampak operasional. Angka merupakan skenario latihan.

## Latihan berpembahasan
1. **Baca kewajiban:** dokumen apa yang menentukan kapasitas unit? **Pembahasan:** kontrak beserta spesifikasi/lampiran yang dirujuk dan versi yang disepakati; PO dan dokumen penerimaan membantu menghubungkan pemesanan serta pelaksanaan.
2. **Uji keterlambatan:** apakah empat hari terlambat otomatis membuktikan wanprestasi? **Pembahasan:** periksa klausul waktu, toleransi, perubahan jadwal, pemberitahuan, sebab, dan mekanisme cure/penyelesaian.
3. **Kelola bukti:** susun urutan bukti untuk satu unit yang salah spesifikasi. **Pembahasan:** simpan kontrak/lampiran, PO, foto dan serial unit, berita acara dengan catatan pengecualian, komunikasi, serta tiket tindak lanjut.
4. **Eskalasi:** apa yang boleh dilakukan supervisor cabang? **Pembahasan:** amankan unit, dokumentasikan dampak, kirim pemberitahuan faktual melalui kanal kontrak, dan eskalasi ke procurement/legal; jangan mengubah kontrak atau menyetujui penalti sendiri.

## Praktikum — Contract Evidence Room
Peserta mengurutkan dokumen, menandai klausul dan versi, membuat kronologi, lalu menyusun surat pemberitahuan fakta dan daftar pertanyaan untuk tim legal/procurement. Rubrik menilai keterlacakan bukti, ketepatan membaca klausul, netralitas bahasa, dan batas kewenangan.

## Visualisasi: dari komitmen ke penyelesaian
Verifikasi pihak dan kewenangan → sepakati ruang lingkup dan spesifikasi → simpan versi final dan PO → pantau pelaksanaan → catat pengecualian dengan bukti → kirim pemberitahuan sesuai klausul → eskalasi dan negosiasi oleh pihak berwenang → tutup kasus dan arsipkan.

## Refleksi
Dokumentasi yang rapi membantu organisasi menyelesaikan masalah secara adil, tetapi tidak menggantikan nasihat hukum. Untuk sengketa nyata, periksa kontrak lengkap, hukum yang berlaku, dan konsultasikan kepada profesional berwenang.$c$,
learning_objectives='["Mengidentifikasi elemen kontrak dan dokumen pendukung dalam pengadaan ritel.","Membangun rantai bukti yang utuh, bertanggal, dan memiliki kontrol akses.","Menganalisis penyimpangan kewajiban dengan memeriksa klausul, versi, dan kronologi.","Menyusun pemberitahuan faktual dan eskalasi sesuai batas kewenangan."]'::jsonb,
key_terms='["kontrak","addendum","purchase order","berita acara","wanprestasi","spesifikasi","rantai bukti","kewenangan"]'::jsonb,
case_study='{"title":"Pengiriman kulkas display terlambat dan tidak sesuai","brief":"Kontrak memuat 10 unit sebelum pembukaan gerai; delapan tiba tepat waktu, dua terlambat empat hari, satu tidak sesuai kapasitas.","discussion_questions":["Dokumen mana yang mengikat spesifikasi?","Apa yang harus diperiksa sebelum menyimpulkan wanprestasi?","Bagaimana menjaga bukti unit yang salah?","Siapa berwenang menyetujui solusi?"]}'::jsonb,
exercises='[{"type":"contract_reading","prompt":"Dokumen apa yang menentukan kapasitas unit yang dibeli?","answer":"Kontrak dan lampiran spesifikasi versi yang disepakati; PO serta berita acara menghubungkan pemesanan dan penerimaan.","explanation":"Baca dokumen yang dirujuk kontrak dan pastikan versinya."},{"type":"breach_analysis","prompt":"Apakah keterlambatan empat hari otomatis membuktikan wanprestasi?","answer":"Periksa tanggal dan toleransi, perubahan jadwal, pemberitahuan, sebab, klausul penyelesaian, dan bukti dampak.","explanation":"Kesimpulan hukum membutuhkan pembacaan kontrak dan fakta lengkap."},{"type":"evidence","prompt":"Susun bukti untuk unit yang salah kapasitas.","answer":"Kontrak/lampiran, PO, foto dan serial unit, berita acara pengecualian, korespondensi, dan tiket tindak lanjut.","explanation":"Bukti harus autentik, bertanggal, dan dapat ditelusuri."},{"type":"escalation","prompt":"Apa tindakan supervisor cabang?","answer":"Amankan unit, dokumentasikan dampak, beri pemberitahuan faktual sesuai kanal, dan eskalasi ke procurement/legal.","explanation":"Supervisor tidak boleh mengubah kontrak atau menyetujui penalti di luar kewenangan."}]'::jsonb,
simulation='{"title":"Contract Evidence Room","description":"Susun dokumen pengadaan, temukan klausul dan perbedaan spesifikasi, bangun kronologi, dan buat pemberitahuan faktual.","inputs":["kontrak dan lampiran","purchase order","berita acara penerimaan","foto/serial unit","korespondensi"],"outputs":["matriks kewajiban","timeline bukti","daftar pengecualian","draft pemberitahuan","eskalasi PIC"]}'::jsonb,
visualization='{"type":"process_flow","title":"Contract-to-remedy evidence trail","steps":["Verifikasi pihak dan kewenangan penandatangan","Sepakati ruang lingkup, spesifikasi, harga dan jadwal","Simpan kontrak final, lampiran dan PO","Pantau pelaksanaan dan penerimaan","Catat penyimpangan dengan bukti autentik","Kirim pemberitahuan sesuai klausul","Eskalasi penyelesaian ke pihak berwenang","Tutup kasus dan arsipkan jejak keputusan"]}'::jsonb,
updated_at=now()
where document_id='0e0f98c6-b598-4c72-add5-a524e0594723' and chapter_number=7;

update public.retail_course_chapters set
content=$c$# Bab 8 — Ketenagakerjaan dan Hak Pekerja

## Tujuan belajar
Mahasiswa mampu mengidentifikasi isu hubungan kerja di toko, membaca roster dan pencatatan jam kerja, mengenali risiko keselamatan serta diskriminasi, dan merancang penanganan yang adil dengan merujuk aturan resmi terkini.

## Hubungan kerja dalam operasi toko
Operasi ritel bergantung pada kasir, pramuniaga, picker, petugas gudang, keamanan, supervisor, dan pekerja pendukung. Setiap peran memerlukan uraian tugas, pelatihan, pengawasan, alat kerja, dan jalur eskalasi yang jelas. Hak pekerja mencakup perlakuan bermartabat, keselamatan, pembayaran dan waktu kerja sesuai ketentuan, istirahat, perlindungan dari diskriminasi atau pelecehan, serta proses pengaduan yang adil. Kewajiban pekerja harus dibaca bersama kewajiban pemberi kerja; target penjualan tidak membenarkan praktik yang melanggar hak.

## Roster, waktu kerja, dan keadilan
Jadwal harus direncanakan dengan mempertimbangkan kebutuhan layanan, kompetensi, ketersediaan, istirahat, dan ketentuan waktu kerja. Perubahan shift perlu dikomunikasikan dan dicatat. Jangan mengubah timesheet untuk menyesuaikan anggaran atau target. Selisih absensi harus diperiksa melalui sumber yang sah, memberi kesempatan klarifikasi, dan menjaga data pribadi. Ketentuan jam kerja, lembur, upah, cuti, dan hubungan kerja dapat berubah; gunakan peraturan resmi terbaru dan kebijakan perusahaan saat menilai kasus nyata.

## Keselamatan dan kesehatan kerja
Bahaya toko antara lain lantai basah, rak tidak stabil, pengangkatan beban, pisau cutter, listrik, bahan pembersih, kebakaran, dan kekerasan pelanggan. Gunakan identifikasi bahaya, penilaian risiko, pengendalian berjenjang, pelatihan, inspeksi, dan pelaporan near miss. APD bukan pengganti perbaikan sumber bahaya. Pekerja harus dapat menghentikan dan melaporkan kondisi berbahaya melalui prosedur tanpa intimidasi.

## Perlakuan adil dan pencegahan pelecehan
Rekrutmen, pembagian shift, penilaian, promosi, dan disiplin harus memakai kriteria terkait pekerjaan. Hindari keputusan berdasarkan stereotip gender, usia, disabilitas, agama, atau latar belakang. Sediakan kanal pengaduan yang aman, kerahasiaan yang wajar, pemeriksaan imparsial, perlindungan dari pembalasan, dan kesempatan pihak terkait menyampaikan keterangan.

## Studi kasus: lembur dan roster yang berubah
Menjelang hari raya, supervisor mengubah roster dua hari sebelum pelaksanaan. Tiga pekerja diminta memperpanjang shift, tetapi pencatatan lembur belum disetujui dan seorang pekerja mengaku tidak memperoleh waktu istirahat. Cabang sedang ramai dan target antrean meningkat. Mahasiswa harus mengamankan catatan roster versi lama/baru, absensi, instruksi, dan keterangan; memeriksa aturan serta kebijakan; mengatur keselamatan dan layanan sementara; lalu menentukan eskalasi tanpa menghapus jam aktual.

## Latihan berpembahasan
1. **Audit waktu:** data apa yang dibandingkan untuk memeriksa lembur? **Pembahasan:** roster, clock-in/out, instruksi perubahan, persetujuan, catatan istirahat, dan kebijakan/peraturan yang berlaku.
2. **Keselamatan:** lantai basah terjadi saat kekurangan staf. Apa prioritas? **Pembahasan:** amankan area dan pelanggan, pasang penanda/barrier, bersihkan dengan prosedur, laporkan bahaya, dan atur tenaga; jangan menunda pengendalian demi target antrean.
3. **Keadilan roster:** bagaimana memeriksa dugaan favoritisme? **Pembahasan:** tetapkan kriteria objektif, bandingkan pola shift dan ketersediaan, dengarkan klarifikasi, lindungi privasi, dan lakukan review independen.
4. **Kanal keluhan:** sebutkan unsur sistem pengaduan yang aman. **Pembahasan:** akses mudah, kerahasiaan, pencatatan, pemeriksa imparsial, tenggat, larangan pembalasan, dan mekanisme banding.

## Praktikum — Fair Shift & Safety Review
Peserta memeriksa roster sintetis, catatan jam, matriks bahaya, dan pengaduan. Mereka membuat daftar anomali, rencana pengendalian risiko, opsi penjadwalan yang patuh, dan dashboard indikator seperti perubahan roster mendadak, lembur belum disetujui, near miss, serta waktu penyelesaian keluhan.

## Visualisasi: siklus perlindungan pekerja
Rencanakan kebutuhan dan kompetensi → susun roster sesuai aturan → komunikasikan perubahan → catat waktu aktual → kendalikan bahaya dan laporkan insiden → tangani pengaduan secara imparsial → perbaiki jadwal, pelatihan, dan kontrol.

## Refleksi
Kinerja toko yang sehat tidak dibangun dengan mengorbankan keselamatan atau martabat pekerja. Gunakan sumber resmi ketenagakerjaan dan K3 terkini; eskalasi kasus individual kepada HR, petugas K3, atau penasihat yang berwenang.$c$,
learning_objectives='["Menjelaskan hak dan kewajiban pekerja serta pemberi kerja dalam konteks operasional ritel.","Mengaudit roster, jam aktual, lembur, dan istirahat menggunakan bukti yang relevan.","Mengidentifikasi bahaya K3 dan menerapkan pengendalian sebelum mengejar target layanan.","Merancang proses pengaduan dan penilaian roster yang adil, rahasia, dan bebas pembalasan."]'::jsonb,
key_terms='["hubungan kerja","roster","jam kerja","lembur","K3","near miss","diskriminasi","anti-retaliasi"]'::jsonb,
case_study='{"title":"Perubahan roster dan dugaan lembur tidak tercatat","brief":"Roster diubah dua hari sebelum hari raya; tiga pekerja memperpanjang shift, persetujuan lembur belum tercatat, dan satu pekerja menyatakan tidak mendapat istirahat.","discussion_questions":["Bukti apa yang perlu diamankan?","Bagaimana melindungi pekerja dan pelanggan saat toko ramai?","Bagaimana memeriksa jam aktual dan aturan yang berlaku?","Apa unsur pemeriksaan yang adil?"]}'::jsonb,
exercises='[{"type":"time_audit","prompt":"Apa yang dibandingkan untuk memeriksa lembur?","answer":"Roster versi lama/baru, clock-in/out, instruksi perubahan, persetujuan, istirahat, dan aturan/kebijakan terkini.","explanation":"Jangan mengubah timesheet untuk menyesuaikan target atau anggaran."},{"type":"safety","prompt":"Lantai basah terjadi saat staf kurang. Apa prioritas?","answer":"Amankan area, pasang penanda/barrier, bersihkan sesuai prosedur, laporkan bahaya, dan atur bantuan staf.","explanation":"Pengendalian sumber bahaya lebih penting daripada mempertahankan kecepatan antrean."},{"type":"fairness","prompt":"Bagaimana menguji dugaan favoritisme roster?","answer":"Tetapkan kriteria objektif, bandingkan pola shift dan ketersediaan, dengarkan klarifikasi, jaga privasi, lakukan review independen.","explanation":"Pola perlu diperiksa sebelum menyimpulkan niat atau pelanggaran."},{"type":"grievance","prompt":"Apa unsur kanal pengaduan pekerja yang aman?","answer":"Akses mudah, kerahasiaan wajar, pencatatan, pemeriksa imparsial, tenggat, perlindungan pembalasan, dan banding.","explanation":"Kanal tanpa tindak lanjut dan perlindungan tidak memberi rasa aman."}]'::jsonb,
simulation='{"title":"Fair Shift & Safety Review","description":"Audit roster, catatan jam, matriks bahaya dan pengaduan sintetis; susun rencana koreksi dan indikator.","inputs":["roster dua versi","log kehadiran","catatan istirahat dan persetujuan","matriks bahaya toko","pengaduan pekerja"],"outputs":["daftar anomali","rencana pengendalian K3","opsi roster dan PIC","rencana pemeriksaan adil","dashboard KPI"]}'::jsonb,
visualization='{"type":"process_flow","title":"Worker rights and safe-shift cycle","steps":["Rencanakan kebutuhan staf dan kompetensi","Susun roster dengan aturan dan waktu istirahat","Komunikasikan dan dokumentasikan perubahan","Catat jam aktual dan persetujuan","Identifikasi bahaya dan kendalikan risiko","Periksa pengaduan secara imparsial","Evaluasi indikator dan perbaiki proses"]}'::jsonb,
updated_at=now()
where document_id='0e0f98c6-b598-4c72-add5-a524e0594723' and chapter_number=8;
commit;