-- Reproducible content update for Semester 4 — Penulisan Ilmiah, chapters 14–16.
-- Run against the ORBITRA Supabase project after reviewing the content.
begin;
update public.retail_course_chapters set content='# Bab 16 — Proposal, Laporan, dan Presentasi Riset

## Misi: yakinkan pembaca dengan rancangan yang layak dan bukti yang jujur
Seorang mahasiswa mengusulkan studi untuk mengurangi pembatalan transaksi di tiga minimarket. Proposal yang baik tidak menjanjikan hasil sebelum data dikumpulkan. Ia menjelaskan masalah, pertanyaan, teori, desain, sampel, instrumen, analisis, etika, jadwal, biaya, dan risiko. Setelah riset selesai, laporan harus membedakan rencana dari pelaksanaan dan temuan nyata.

## Capaian belajar
1. Menyusun proposal dengan kesinambungan masalah, tujuan, teori, metode, dan rencana analisis.
2. Menulis laporan yang memisahkan metode, hasil, pembahasan, keterbatasan, dan implikasi.
3. Memilih tabel, grafik, dan kutipan yang menjawab pertanyaan tanpa menyesatkan.
4. Menyampaikan temuan secara ringkas dan menanggapi pertanyaan dengan bukti.

## 1. Arsitektur proposal
Bagian awal: judul spesifik, ringkasan, latar belakang berbasis bukti, rumusan masalah, tujuan, manfaat, serta batasan. Tinjauan literatur membandingkan studi dan membangun kerangka konseptual. Metode menjelaskan desain, populasi, unit analisis, sampling, definisi operasional, instrumen, prosedur, kualitas data, rencana analisis, etika, dan keterbatasan. Tambahkan jadwal, anggaran, dan daftar pustaka sesuai pedoman kampus.

Periksa konsistensi dengan matriks: pertanyaan → variabel/konstruk → sumber data → teknik analisis → bentuk hasil. Jika pertanyaan menanyakan alasan pelanggan membatalkan, survei tertutup saja mungkin tidak cukup; wawancara atau pertanyaan terbuka dapat melengkapi. Jika ingin menguji dampak perubahan proses, desain perlu pembanding atau strategi identifikasi yang lebih kuat daripada sekadar sebelum-sesudah.

## 2. Laporan hasil penelitian
Struktur umum: abstrak; pendahuluan; tinjauan/kerangka; metode; hasil; pembahasan; kesimpulan; keterbatasan; rekomendasi; referensi; lampiran. Ikuti format institusi. Metode melaporkan apa yang benar-benar dilakukan, termasuk perubahan dari proposal. Hasil melaporkan angka dan tema tanpa menyisipkan opini berlebihan. Pembahasan menafsirkan, membandingkan literatur, menguraikan penjelasan alternatif, dan menjelaskan implikasi. Kesimpulan menjawab pertanyaan sesuai bukti, bukan memperluas klaim.

## 3. Tabel dan grafik yang jujur
Tabel cocok untuk angka rinci dan definisi; grafik garis untuk perubahan waktu; batang untuk perbandingan kategori; scatterplot untuk hubungan dua variabel; peta proses untuk alur. Mulai sumbu dari nol untuk grafik batang bila tidak ada alasan kuat lain. Beri judul informatif, satuan, periode, sumber, jumlah sampel, dan catatan definisi. Jangan memotong sumbu atau memilih skala untuk membesar-besarkan perubahan. Tampilkan interval/ketidakpastian jika relevan dan tersedia.

## 4. Menulis abstrak dan ringkasan eksekutif
Abstrak ringkas biasanya memuat konteks/tujuan, metode, hasil utama, dan kesimpulan. Jangan memasukkan angka yang tidak muncul di bagian hasil. Ringkasan eksekutif untuk manajer menekankan keputusan yang perlu dibuat, bukti kunci, risiko, dan tindakan; istilah teknis dijelaskan. Hindari menyamakan “berhubungan” dengan “menyebabkan”.

## 5. Presentasi ilmiah
Susun alur: masalah dan mengapa penting; pertanyaan; metode dan sampel; dua atau tiga hasil utama; interpretasi; keterbatasan; rekomendasi. Satu slide sebaiknya menyampaikan satu pesan. Gunakan visual yang terbaca, kontras memadai, label dan satuan, serta sumber data. Jangan menaruh seluruh paragraf laporan pada slide. Siapkan lampiran untuk detail instrumen, definisi, dan analisis tambahan.

## 6. Studi kasus: proposal antrean minimarket
Proposal mahasiswa menilai apakah penambahan kasir pada jam sibuk berkaitan dengan penurunan pembatalan. Unit analisis adalah episode antrean; data mencakup waktu mulai antre, waktu dilayani, jumlah kasir aktif, ukuran keranjang, dan status batal. Desain awal observasional sebelum-sesudah berisiko tercampur promosi, perubahan staf, dan musim. Proposal harus menyebutkan confounder, periode pembanding, kriteria inklusi, dan rencana sensitivitas. Laporan tidak boleh mengklaim “penambahan kasir menyebabkan penurunan” jika faktor lain tidak dikendalikan.

## 7. Pemeriksaan mutu sebelum diserahkan
- Apakah judul, pertanyaan, tujuan, dan kesimpulan selaras?
- Apakah setiap variabel memiliki definisi, skala, dan sumber?
- Apakah metode cukup rinci untuk direplikasi?
- Apakah hasil dapat ditelusuri ke data dan analisis?
- Apakah grafik memiliki satuan, periode, denominator, dan sumber?
- Apakah keterbatasan dan hasil negatif dilaporkan?
- Apakah kutipan dan daftar pustaka cocok dua arah?
- Apakah lampiran menghapus data pribadi dan rahasia bisnis?

## 8. Ringkasan
Proposal adalah kontrak rencana penelitian; laporan adalah rekam jejak apa yang benar-benar dilakukan dan ditemukan. Presentasi menyampaikan pesan utama, bukan mengganti bukti. Konsistensi antarbagian dan transparansi keterbatasan lebih penting daripada desain visual yang ramai.

## Referensi metodologis
- American Psychological Association (2020). *Publication Manual of the American Psychological Association* (7th ed.).
- Creswell, J. W., & Creswell, J. D. (2018). *Research Design* (5th ed.). SAGE.
- Day, R. A., & Gastel, B. (2012). *How to Write and Publish a Scientific Paper* (7th ed.). Cambridge University Press.
', learning_objectives='["Menyusun proposal dengan keselarasan masalah, pertanyaan, teori, metode, analisis, etika, jadwal, dan biaya.","Membedakan isi proposal sebagai rencana dengan laporan sebagai catatan pelaksanaan dan temuan.","Memilih tabel, grafik, dan visual yang memiliki satuan, denominator, periode, serta sumber.","Menyajikan kesimpulan dan rekomendasi yang tidak melampaui kekuatan desain penelitian."]'::jsonb, case_study='{"brief":"Mahasiswa ingin menilai apakah penambahan kasir pada jam sibuk berkaitan dengan penurunan pembatalan. Unit analisis adalah episode antrean; data meliputi waktu masuk antre, waktu dilayani, jumlah kasir aktif, ukuran keranjang, dan status batal. Pada periode yang sama ada promosi dan pergantian supervisor. Proposal harus menjelaskan confounder, periode pembanding, rencana analisis, dan batas klaim.","title":"Proposal dampak penambahan kasir pada pembatalan antrean","discussion_questions":["Buat matriks pertanyaan–variabel–sumber–analisis untuk studi tersebut.","Apa yang harus ditulis di metode jika prosedur berubah dari proposal?","Grafik apa yang tepat untuk menampilkan waktu tunggu per jam dan mengapa?","Bagaimana kesimpulan ditulis jika desain observasional tidak mengendalikan promosi?"]}'::jsonb, exercises='[{"type":"alignment_matrix","answer":"Prediktor: waktu tunggu (menit) dari timestamp masuk antre hingga mulai dilayani; outcome: pembatalan (ya/tidak) per episode; sumber: log antrean/POS; analisis: ringkasan distribusi dan regresi logistik atau perbandingan proporsi yang sesuai, dengan pemeriksaan cabang, jam, ukuran keranjang, dan asumsi.","prompt":"Buat satu baris matriks keselarasan untuk pertanyaan: “Bagaimana hubungan waktu tunggu dengan pembatalan episode antrean?” Tentukan variabel, sumber, dan analisis yang sesuai.","explanation":"Matriks memeriksa bahwa pertanyaan dapat dijawab oleh variabel dan data yang benar-benar tersedia. Pemilihan model akhir bergantung ukuran sampel, kualitas timestamp, dan struktur pengelompokan."},{"type":"chart_choice","answer":"Gunakan grafik garis untuk pola waktu tunggu per jam sepanjang hari; gunakan grafik batang/dot plot untuk membandingkan proporsi pembatalan antar cabang. Sertakan satuan menit atau persen, rentang waktu, jumlah observasi/denominator, definisi pembatalan, dan sumber data.","prompt":"Kamu memiliki data waktu tunggu rata-rata per jam selama tujuh hari dan proporsi pembatalan menurut cabang. Pilih grafik untuk masing-masing dan sebutkan elemen wajib.","explanation":"Grafik harus menjawab pertanyaan pembaca. Rata-rata tanpa jumlah observasi atau distribusi dapat menyembunyikan variasi."},{"type":"claim_limit","answer":"“Proporsi pembatalan tercatat turun dari 8% menjadi 5% setelah penambahan kasir. Karena promosi dan supervisor juga berubah dan tidak ada kelompok pembanding, data sebelum-sesudah ini belum dapat mengisolasi pengaruh penambahan kasir.”","prompt":"Setelah jumlah kasir ditambah, pembatalan turun dari 8% menjadi 5%, tetapi periode sesudah juga memiliki promosi berbeda dan supervisor baru. Tulis kesimpulan yang jujur.","explanation":"Laporan menyatakan perubahan teramati dan confounder. Klaim kausal memerlukan desain dan analisis yang mendukung."}]'::jsonb, simulation='{"title":"Research Report & Defense Studio","inputs":["Rumusan masalah dan matriks keselarasan","Metode, sampel, instrumen, dan perubahan pelaksanaan","Tabel/grafik hasil serta sumber","Temuan, literatur, keterbatasan, dan rekomendasi"],"outputs":["Outline proposal dan laporan","Abstrak dan ringkasan eksekutif","Storyboard presentasi 7–10 slide","Daftar pertanyaan penguji dan jawaban berbasis bukti"],"description":"Mahasiswa mengubah proposal menjadi kerangka laporan dan presentasi. Lab memeriksa keselarasan pertanyaan, data, analisis, visual, kesimpulan, serta keterbatasan.","success_criteria":["Pertanyaan dijawab oleh hasil yang dilaporkan","Angka dapat ditelusuri ke tabel/data","Grafik memiliki label, satuan, periode, dan denominator","Kesimpulan mengakui keterbatasan desain"]}'::jsonb, visualization='{"type":"process_flow","steps":["Rumuskan masalah, pertanyaan, tujuan, dan kontribusi.","Bangun literatur serta kerangka konseptual.","Rancang metode, sampel, instrumen, etika, dan analisis.","Kumpulkan data; dokumentasikan perubahan dari rencana.","Sajikan hasil dengan tabel/grafik dan bukti kualitatif.","Bahas literatur, penjelasan alternatif, keterbatasan, dan implikasi.","Susun kesimpulan, rekomendasi, referensi, serta presentasi."],"title":"Alur dari proposal ke sidang hasil","caption":"Proposal mendeskripsikan rencana; laporan mendokumentasikan pelaksanaan dan temuan aktual."}'::jsonb, key_terms='["Proposal","Laporan","dan","Presentasi","Riset"]'::jsonb, updated_at=now() where id='4695bb05-a7d8-4b66-a17f-85df09b9e120';
update public.retail_course_chapters set content='# Bab 14 — Etika Riset, Privasi, dan Sitasi

## Misi: riset yang berguna tanpa mengorbankan pelanggan
Tim analis minimarket ingin menghubungkan rekaman CCTV, nomor telepon, riwayat transaksi, dan keluhan untuk mempelajari pembatalan pembelian. Kemampuan menggabungkan data bukan berarti semua data boleh digunakan. Peneliti harus menunjukkan tujuan yang sah, kebutuhan minimum, kewenangan akses, perlindungan responden, serta masa simpan yang jelas.

## Capaian belajar
1. Membedakan integritas ilmiah, etika partisipasi, privasi data, dan keamanan informasi.
2. Menilai dasar penggunaan data, tujuan, proporsionalitas, minimisasi, dan risiko identifikasi ulang.
3. Menulis sitasi dan daftar pustaka yang dapat ditelusuri serta menghindari plagiarisme dan fabrikasi.
4. Menyusun protokol pengelolaan data, persetujuan, akses, retensi, dan pemusnahan.

## 1. Empat lapisan tanggung jawab
**Integritas ilmiah** menuntut data dan hasil dilaporkan jujur: tidak membuat data, mengubah hasil agar cocok dengan hipotesis, atau menyembunyikan hasil yang tidak mendukung. **Etika partisipasi** melindungi otonomi, keselamatan, martabat, dan hak responden. **Privasi** mengatur bagaimana informasi seseorang dikumpulkan, digunakan, dibagikan, dan disimpan. **Keamanan** melindungi data dari akses, perubahan, kehilangan, atau kebocoran yang tidak sah. Keempatnya berkaitan, tetapi tidak saling menggantikan.

## 2. Sebelum mengumpulkan data
Tuliskan protokol satu halaman: tujuan spesifik; jenis data; siapa subjeknya; sumber dan kewenangan akses; dasar pemrosesan/izin yang berlaku; risiko; manfaat; pihak yang boleh mengakses; lokasi penyimpanan; masa retensi; cara menghapus; dan kontak penanggung jawab. Jika data dapat dijawab dengan agregat transaksi, jangan mengambil nama atau nomor telepon. Jika wawancara diperlukan, jelaskan tujuan, durasi, penggunaan kutipan, sifat sukarela, dan cara menarik persetujuan sesuai prosedur institusi.

Data yang telah dihapus namanya belum tentu anonim. Kombinasi cabang kecil, jam transaksi, nilai belanja, dan kategori produk dapat mengidentifikasi orang. Pseudonimisasi mengganti pengenal langsung dengan kode, tetapi kunci penghubung tetap harus dijaga terpisah dan data tetap berisiko diidentifikasi ulang.

## 3. Siklus hidup data penelitian
1. **Rencanakan:** inventarisasi kolom dan justifikasi setiap kolom.
2. **Kumpulkan:** akses melalui pihak berwenang; hindari menyalin data mentah ke perangkat pribadi.
3. **Minimalkan:** buang kolom yang tidak diperlukan; gunakan rentang waktu atau agregat bila cukup.
4. **Lindungi:** batasi peran, enkripsi saat transit dan penyimpanan, gunakan autentikasi kuat, dan catat akses.
5. **Analisis:** jangan menampilkan sel berisi sangat sedikit orang; pisahkan identitas dari dataset analitik.
6. **Bagikan:** gunakan hasil agregat dan tinjau risiko pengungkapan sebelum mengirim.
7. **Retensi/pemusnahan:** patuhi jadwal institusi dan kewajiban hukum; hapus salinan serta cadangan sesuai kebijakan.

## 4. Persetujuan dan hubungan kuasa
Persetujuan harus dipahami, spesifik, sukarela, dan diberikan sebelum kegiatan yang memerlukannya. Karyawan yang diwawancarai oleh atasannya mungkin merasa tidak bebas menolak. Pisahkan rekrutmen dari penilaian kerja, jangan menjanjikan manfaat yang tidak dapat dipenuhi, dan sediakan pilihan tidak menjawab. Untuk observasi ruang publik atau data sekunder, tetap periksa aturan institusi, ketentuan pemilik data, dan risiko terhadap individu.

## 5. Sitasi sebagai jejak bukti
Kutipan langsung memakai tanda kutip dan nomor halaman bila tersedia. Parafrasa tetap wajib mencantumkan sumber karena gagasan berasal dari penulis lain. Catat metadata saat membaca: penulis, tahun, judul, penerbit/jurnal, volume, halaman, DOI/URL, dan tanggal akses bila diwajibkan gaya sitasi. Cocokkan setiap sitasi dalam teks dengan daftar pustaka dan sebaliknya. Jangan mengutip sumber yang belum dibaca seolah-olah sudah diperiksa; telusuri sumber primer bila klaim penting.

Plagiarisme mencakup penyalinan kata atau struktur gagasan tanpa atribusi. Fabrikasi membuat data yang tidak pernah dikumpulkan; falsifikasi mengubah atau menghilangkan data secara tidak jujur. Penggunaan AI untuk membantu bahasa atau ide harus mengikuti kebijakan kampus/jurnal, diverifikasi penulis, dan tidak boleh menciptakan sumber, data, atau kutipan fiktif.

## 6. Kasus: analisis pembatalan transaksi
Sebuah minimarket ingin mengetahui apakah antrean panjang berkaitan dengan pembatalan. Manajer menawarkan CCTV dan nomor telepon pelanggan. Desain awal yang lebih proporsional: gunakan timestamp POS, jumlah kasir aktif, panjang antrean hasil observasi terstruktur, dan flag pembatalan per episode transaksi. Bila wawancara tindak lanjut benar-benar dibutuhkan, rekrut sukarela melalui mekanisme yang disetujui dan simpan kontak terpisah dari jawaban. Hasil dipublikasikan per rentang waktu/cabang dengan pemeriksaan sel kecil agar tidak mengungkap individu.

## 7. Latihan keputusan etis
Untuk setiap proyek, buat matriks: data yang diminta, tujuan, kebutuhan, risiko, pengendalian, pemilik akses, dan keputusan (pakai/agregasikan/tolak). Jangan menganggap persetujuan manajer otomatis menggantikan persetujuan individu atau kewenangan pemilik data.

## Ringkasan
- Data yang tersedia belum tentu data yang boleh digunakan.
- Anonimisasi harus dinilai terhadap kemungkinan penggabungan dengan sumber lain.
- Persetujuan, minimisasi, kontrol akses, retensi, dan sitasi merupakan bagian desain riset.
- Penulis bertanggung jawab atas akurasi sumber, data, analisis, dan pengungkapan penggunaan alat bantu.

## Referensi untuk ditelusuri
- Association of Internet Researchers (2019). *Internet Research: Ethical Guidelines 3.0*.
- American Psychological Association (2020). *Publication Manual of the American Psychological Association* (7th ed.).
- Republik Indonesia. Undang-Undang Nomor 27 Tahun 2022 tentang Pelindungan Data Pribadi.
- Committee on Publication Ethics (COPE). *Core Practices*.
', learning_objectives='["Membedakan integritas ilmiah, etika partisipasi, privasi, dan keamanan informasi.","Menyusun protokol minimisasi data, dasar akses, persetujuan, retensi, dan penghapusan.","Mengenali risiko identifikasi ulang pada data transaksi dan observasi ritel.","Membuat sitasi yang dapat ditelusuri serta menghindari plagiarisme, fabrikasi, dan falsifikasi."]'::jsonb, case_study='{"brief":"Sebuah jaringan minimarket ingin menguji hubungan waktu tunggu dan pembatalan transaksi. Manajer menawarkan rekaman CCTV dan nomor telepon. Peneliti sebenarnya dapat memakai timestamp POS, jumlah kasir aktif, observasi antrean, dan flag pembatalan. Wawancara hanya diperlukan untuk memahami alasan yang tidak terekam. Tim harus memutuskan data mana yang benar-benar dibutuhkan dan bagaimana melindunginya.","title":"CCTV atau timestamp POS? Memilih data minimum untuk riset antrean","discussion_questions":["Kolom apa yang diperlukan untuk pertanyaan riset dan kolom apa yang harus ditolak?","Mengapa menghapus nama belum tentu membuat dataset anonim?","Bagaimana mengurangi tekanan terhadap karyawan atau pelanggan yang diminta diwawancarai?","Apa yang harus dicatat dalam protokol akses, retensi, dan pemusnahan?"]}'::jsonb, exercises='[{"type":"data_minimization","answer":"Minimum yang lazim: timestamp masuk antrean, mulai dilayani, timestamp pembayaran bila relevan, kode cabang yang dibatasi, dan flag batal per episode. Nilai transaksi hanya bila menjadi variabel penelitian. Nomor telepon dan ID pelanggan langsung tidak diperlukan untuk pertanyaan tersebut; jika perlu menghubungkan kunjungan berulang, gunakan token pseudonim dengan kunci terpisah dan otorisasi.","prompt":"Riset ingin mengukur hubungan waktu tunggu dan pembatalan transaksi. Pilih kolom minimum dari: ID pelanggan, nomor telepon, timestamp masuk antrean, timestamp mulai dilayani, timestamp pembayaran, cabang, nilai transaksi, dan flag batal. Jelaskan alasan setiap pilihan.","explanation":"Minimisasi dimulai dari pertanyaan riset dan unit analisis. Data tambahan meningkatkan risiko tanpa otomatis menambah nilai analisis."},{"type":"reidentification","answer":"Kombinasi atribut dapat dicocokkan dengan struk, jadwal, atau informasi lain sehingga seseorang dikenali. Pengendalian: agregasikan waktu menjadi blok lebih lebar dan nilai ke rentang; sembunyikan atau gabungkan sel berfrekuensi kecil; batasi akses ke data rinci.","prompt":"Dataset tidak memiliki nama, tetapi memuat cabang kecil, tanggal, jam hingga menit, dan nilai transaksi unik. Jelaskan risiko dan dua pengendalian.","explanation":"Anonimisasi dinilai terhadap konteks dan data eksternal yang mungkin tersedia, bukan hanya keberadaan kolom nama."},{"type":"citation_integrity","answer":"Parafrasa tanpa atribusi tetap plagiarisme. Referensi yang dibuat tetapi tidak diverifikasi berisiko fabrikasi sitasi. Tulis ulang dengan pemahaman sendiri, cantumkan sitasi, buka dan periksa sumber asli, cocokkan metadata, serta ungkap penggunaan AI sesuai kebijakan institusi.","prompt":"Mahasiswa menyalin definisi dari artikel, mengganti beberapa kata, lalu tidak mencantumkan sumber. Ia juga memakai AI untuk membuat dua referensi yang belum diperiksa. Identifikasi pelanggaran dan perbaikannya.","explanation":"Penulis bertanggung jawab atas setiap sumber yang dicantumkan. Alat bantu tidak mengalihkan tanggung jawab verifikasi."}]'::jsonb, simulation='{"title":"Research Data Ethics Gate","inputs":["Pertanyaan dan unit analisis riset","Daftar kolom dan asal data","Dasar akses serta persetujuan","Risiko identifikasi dan pihak terdampak","Retensi, akses, dan rencana pemusnahan"],"outputs":["Matriks pakai/agregasikan/tolak","Protokol akses dan penyimpanan","Lembar informasi dan persetujuan bila diperlukan","Jadwal retensi dan penghapusan"],"description":"Mahasiswa menilai setiap kolom data berdasarkan tujuan, kebutuhan, risiko identifikasi, kewenangan akses, dan masa simpan sebelum dataset boleh digunakan.","success_criteria":["Setiap kolom memiliki justifikasi","Pengenal langsung tidak dikumpulkan tanpa kebutuhan sah","Risiko identifikasi ulang dinilai","Akses, retensi, dan penghapusan ditetapkan"]}'::jsonb, visualization='{"type":"process_flow","steps":["Tentukan tujuan, pertanyaan, dan unit analisis.","Inventarisasi kolom, sumber, kewenangan, serta dasar akses.","Uji kebutuhan: hapus, agregasikan, atau pseudonimkan data berlebih.","Nilai risiko terhadap pelanggan, staf, dan pihak lain.","Tetapkan persetujuan, akses berbasis peran, keamanan, serta retensi.","Tinjau sitasi dan integritas; baru gunakan dataset yang disetujui."],"title":"Gerbang etika sebelum dataset dianalisis","caption":"Jika kebutuhan dan kewenangan tidak jelas, hentikan pengambilan data dan minta peninjauan institusi/pemilik data."}'::jsonb, key_terms='["Etika","Riset","Privasi","dan","Sitasi"]'::jsonb, updated_at=now() where id='4f758896-4794-49fa-89eb-6c4cfcdbee53';
update public.retail_course_chapters set content='# Bab 15 — Analisis Kasus dan Penyusunan Temuan

## Misi: ubah data lapangan menjadi temuan yang dapat dipertanggungjawabkan
Sebuah toko mencatat banyak keluhan tentang rak kosong. Menulis “replenishment buruk” belum merupakan temuan. Peneliti perlu menelusuri waktu stockout, jadwal pengiriman, catatan penerimaan, akurasi stok sistem, dan observasi rak; kemudian menunjukkan pola, bukti yang mendukung, penjelasan alternatif, serta batas kesimpulan.

## Capaian belajar
1. Menata bukti kasus menjadi kronologi, unit analisis, dan tema yang relevan.
2. Menganalisis data kuantitatif/kualitatif tanpa mencampur fakta, interpretasi, dan asumsi.
3. Menguji penjelasan alternatif serta menilai kualitas dan keterbatasan bukti.
4. Menulis temuan dengan kutipan/tabel/grafik yang tepat dan rekomendasi yang terkait langsung dengan bukti.

## 1. Struktur analisis kasus
Mulai dengan konteks organisasi dan keputusan yang perlu dibuat. Definisikan batas kasus: cabang, kategori produk, periode, proses, serta pihak yang terlibat. Susun kronologi dan peta proses sebelum menafsirkan penyebab. Gunakan beberapa sumber bila tersedia: POS, inventory ledger, receiving log, observasi rak, wawancara staf, dan keluhan pelanggan. Sumber yang berbeda dapat saling menguatkan atau justru menunjukkan ketidaksesuaian yang harus dijelaskan.

## 2. Pisahkan tiga lapisan
- **Fakta:** “Pada 12 dari 40 observasi pukul 17.00–19.00, rak kategori susu UHT kosong.”
- **Interpretasi:** “Ketersediaan rak pada jam tersebut lebih rendah daripada periode pagi dalam sampel observasi.”
- **Asumsi/hipotesis:** “Keterlambatan replenishment menyebabkan kekosongan.”
Interpretasi harus mengikuti definisi indikator dan desain sampling. Hipotesis penyebab memerlukan bukti proses tambahan; jangan menyajikannya sebagai fakta.

## 3. Analisis kuantitatif sederhana
Jika 12 dari 40 observasi menunjukkan rak kosong, proporsi stockout sampel adalah 12/40 = 0,30 atau 30%. Laporkan unit observasi dan metode sampling. Bila observasi berulang pada rak yang sama, pengamatan tidak selalu independen; jangan memperlakukan semua catatan sebagai unit berbeda tanpa memeriksa struktur data.

Untuk membandingkan dua periode, gunakan denominator yang sesuai: jumlah observasi rak, SKU-jam, atau kesempatan penjualan. Jumlah kejadian mentah tidak adil bila durasi pengamatan berbeda. Untuk data berpasangan (rak yang sama sebelum/sesudah), gunakan analisis berpasangan; untuk kelompok independen, gunakan metode yang sesuai jenis outcome dan asumsi.

## 4. Analisis kualitatif
Baca transkrip/catatan beberapa kali. Beri kode pada potongan yang relevan, gabungkan kode menjadi tema, cari kasus yang bertentangan, lalu tulis definisi tema dan contoh bukti. Contoh kode: “stok sistem tersedia tetapi rak kosong”, “replenishment menunggu petugas”, “barang tertahan di receiving”. Tema tidak boleh hanya mengulang judul pertanyaan wawancara. Simpan jejak keputusan coding dan lindungi identitas informan.

## 5. Triangulasi dan penjelasan alternatif
Cocokkan klaim dengan sumber yang independen. Jika staf mengatakan pengiriman terlambat, periksa timestamp supplier dan receiving. Jika sistem menunjukkan stok tersedia, lakukan stock count untuk menilai inventory accuracy. Pertimbangkan alternatif: planogram tidak sesuai, barang rusak/karantina, promosi meningkatkan permintaan, atau pencatatan transaksi terlambat. Bukti yang tidak sejalan bukan gangguan yang harus disembunyikan; justru perlu dilaporkan.

## 6. Studi kasus: rak kosong pada jam sibuk
**Data simulasi:** 40 observasi rak susu UHT dilakukan selama empat hari. Sebanyak 12 observasi menunjukkan rak kosong. Pada 8 dari 12 kejadian, sistem mencatat stok positif; pada 5 kejadian, catatan receiving menunjukkan barang baru diterima kurang dari 30 menit sebelumnya. Angka dapat tumpang tindih antar kejadian. Wawancara staf menyebut replenishment dilakukan ketika ada waktu luang.

Analisis yang layak: proporsi stockout teramati 30%; terdapat indikasi ketidaksesuaian antara stok sistem dan ketersediaan rak; wawancara memberi hipotesis mengenai jeda replenishment. Data belum membuktikan bahwa staf adalah satu-satunya penyebab. Perlu audit stock count, observasi waktu receiving-ke-rak, permintaan per jam, dan aturan prioritas replenishment.

## 7. Menulis bagian temuan
Urutan yang mudah diikuti: (a) jawab pertanyaan riset; (b) sajikan hasil utama dengan tabel/grafik; (c) tunjukkan bukti kualitatif anonim; (d) bandingkan temuan dengan literatur; (e) bahas hasil yang berbeda atau tidak diharapkan; (f) nyatakan keterbatasan; (g) jelaskan implikasi yang proporsional. Hindari mengulang semua angka dalam paragraf bila sudah jelas di tabel.

## 8. Dari temuan ke rekomendasi
Setiap rekomendasi harus memiliki rantai: temuan → mekanisme yang mungkin → tindakan → PIC → metrik → risiko. Contoh pilot: ukur waktu dari receiving selesai hingga produk tersedia di rak; tetapkan SLA replenishment per kategori; uji pada satu cabang dan bandingkan dengan baseline. Indikator penjaga meliputi kesalahan picking, kerusakan, beban kerja, dan keselamatan.

## Ringkasan
- Batas kasus dan unit analisis menentukan apa yang dapat disimpulkan.
- Fakta, interpretasi, dan hipotesis harus dibedakan.
- Triangulasi membantu menguji klaim, bukan menjamin semua sumber benar.
- Temuan harus menyertakan denominator, konteks, bukti, kasus yang bertentangan, dan keterbatasan.
- Rekomendasi tidak boleh melampaui kekuatan bukti.

## Referensi metodologis
- Yin, R. K. (2018). *Case Study Research and Applications* (6th ed.). SAGE.
- Miles, M. B., Huberman, A. M., & Saldaña, J. (2014). *Qualitative Data Analysis* (3rd ed.). SAGE.
- Creswell, J. W., & Creswell, J. D. (2018). *Research Design* (5th ed.). SAGE.
', learning_objectives='["Menetapkan batas kasus, periode, proses, dan unit analisis sebelum menafsirkan data.","Membedakan fakta, interpretasi, dan hipotesis penyebab dalam laporan.","Menggabungkan bukti kuantitatif dan kualitatif serta mencari penjelasan alternatif.","Menyusun temuan, keterbatasan, dan rekomendasi yang sebanding dengan kekuatan bukti."]'::jsonb, case_study='{"brief":"Kasus simulasi: 40 observasi rak susu UHT selama empat hari; 12 observasi menunjukkan rak kosong. Pada 8 kejadian sistem mencatat stok positif; pada 5 kejadian barang baru diterima kurang dari 30 menit sebelumnya. Wawancara menyebut replenishment dilakukan saat staf sempat. Angka receiving dapat tumpang tindih dengan kasus stok positif. Mahasiswa harus membedakan temuan dari dugaan sebab.","title":"Rak susu kosong meski sistem menunjukkan stok positif","discussion_questions":["Hitung proporsi stockout dan jelaskan unit observasinya.","Apa yang dapat disimpulkan dari ketidaksesuaian stok sistem dan rak?","Bukti apa yang dapat menguji hipotesis jeda replenishment?","Bagaimana menyajikan kasus yang tidak cocok dengan penjelasan awal?"]}'::jsonb, exercises='[{"type":"quantitative_evidence","answer":"12/40 = 0,30 = 30% pada sampel observasi tersebut.","prompt":"Dalam 40 observasi rak, 12 kosong. Hitung proporsi stockout. Mengapa angka ini belum otomatis menjadi estimasi tingkat stockout semua jam dan semua cabang?","explanation":"Generalisasi bergantung pada kerangka sampling, waktu, cabang, SKU, dan independensi observasi. Sampel yang hanya diambil saat jam sibuk tidak mewakili semua jam."},{"type":"triangulation","answer":"Kemungkinan: barang berada di backroom (cek lokasi dan waktu replenishment); stok sistem salah (cycle count dan audit transaksi); barang rusak/karantina (catatan shrink/quality hold); atau planogram tidak sesuai (audit lokasi rak).","prompt":"Sistem menunjukkan stok positif tetapi rak kosong. Sebutkan tiga penjelasan alternatif dan data yang diperlukan untuk membedakannya.","explanation":"Triangulasi menguji mekanisme melalui sumber berbeda. Jangan langsung menyalahkan petugas tanpa kronologi dan bukti."},{"type":"finding_writeup","answer":"Temuan: “Dalam 40 observasi rak susu UHT, 12 (30%) menunjukkan rak kosong; delapan dari kejadian tersebut terjadi ketika sistem mencatat stok positif.” Keterbatasan: “Observasi terbatas pada empat hari dan belum mewakili semua cabang atau jam operasi; penyebab ketidaksesuaian belum diverifikasi melalui stock count.”","prompt":"Tulis satu kalimat temuan yang proporsional dari data kasus dan satu kalimat keterbatasannya.","explanation":"Kalimat temuan menyatakan angka dan konteks. Keterbatasan mencegah pembaca menganggap asosiasi sebagai sebab."}]'::jsonb, simulation='{"title":"Case Evidence Board — stockout investigation","inputs":["Batas kasus, cabang, SKU, dan periode","Log transaksi, stok, receiving, dan observasi","Kutipan wawancara anonim","Hipotesis serta penjelasan alternatif"],"outputs":["Kronologi dan peta proses","Matriks triangulasi klaim-bukti","Temuan kuantitatif/kualitatif","Rekomendasi, PIC, metrik, dan keterbatasan"],"description":"Mahasiswa mengelompokkan bukti POS, inventory ledger, receiving, observasi rak, dan wawancara ke kronologi; kemudian menguji hipotesis dan menulis temuan beserta keterbatasan.","success_criteria":["Setiap klaim memiliki sumber bukti","Denominator dan unit analisis dijelaskan","Kasus yang bertentangan tidak disembunyikan","Rekomendasi tidak mengklaim sebab di luar desain"]}'::jsonb, visualization='{"type":"fishbone","title":"Kemungkinan penyebab rak kosong ketika stok sistem positif","caption":"Diagram hipotesis awal. Cabang penyebab harus diuji dengan timestamp, stock count, observasi, dan catatan proses; bukan dianggap hasil investigasi.","problem":"Rak kosong walau sistem menunjukkan stok positif","branches":[{"label":"Data persediaan","causes":["Transaksi belum tersinkron","Stock count terakhir sudah usang","Barang tercatat di lokasi yang salah"]},{"label":"Aliran barang","causes":["Receiving belum selesai","Barang tertahan di backroom","Replenishment belum dijadwalkan"]},{"label":"Permintaan & display","causes":["Lonjakan permintaan jam sibuk","Facing/kapasitas rak tidak cukup","Planogram atau label lokasi keliru"]},{"label":"Kualitas & kontrol","causes":["Barang rusak atau karantina","Proses koreksi stok terlambat","Tidak ada audit exception"]}]}'::jsonb, key_terms='["Analisis","Kasus","dan","Penyusunan","Temuan"]'::jsonb, updated_at=now() where id='f3e2ef3d-73ef-4454-97e4-ee56ac672bae';
commit;
