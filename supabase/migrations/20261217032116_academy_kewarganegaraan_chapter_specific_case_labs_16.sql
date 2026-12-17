-- Reproducible content snapshot for Semester 2 — Kewarganegaraan (16 chapter-specific case labs).
with snapshot(chapter_number,content,learning_objectives,exercises,visualization) as (values
(1,'# Bab 1 — Landasan Nilai, Hukum, dan Etika

## Capaian pembelajaran
- Menjelaskan konsep dan batas penerapannya secara tepat.
- Mengidentifikasi hak, risiko, dan pihak yang terdampak.
- Menganalisis kasus ritel menggunakan bukti dan aturan yang relevan.
- Menyusun keputusan, artefak kerja, dan indikator tindak lanjut.

## Konsep dan penerapan
Nilai adalah prinsip yang memberi arah penilaian; norma mengatur perilaku bersama; hukum menetapkan kewajiban yang dapat ditegakkan; etika menguji kepatutan alasan dan dampak. Keempatnya berhubungan tetapi tidak identik: tindakan dapat legal namun tetap tidak adil, atau dianggap biasa namun melanggar aturan. Dalam ritel, gunakan uji empat lapis: legalitas, keadilan, dampak bagi pihak rentan, dan keterlacakan keputusan. Bedakan fakta, interpretasi, dan preferensi sebelum mengambil sikap. Catat sumber aturan serta tanggal pemeriksaan karena regulasi dan kebijakan dapat berubah.

## Studi kasus terapan
Kasus: supervisor meminta kasir mengubah tanggal temuan dompet agar terlihat sudah diproses tepat waktu. Fakta yang tersedia ialah waktu penemuan, lokasi, saksi, dan log serah-terima. Risiko mencakup hilangnya barang, tuduhan terhadap petugas, dan rusaknya audit trail.

## Studio praktik
Buat matriks empat kolom: fakta terverifikasi, aturan/SOP, nilai yang berkonflik, dan pilihan tindakan. Tentukan siapa yang berwenang menerima eskalasi.

## Pembahasan acuan
Jangan mengubah waktu atau catatan. Amankan barang, buat berita acara sesuai waktu sebenarnya, minta saksi, dan eskalasi ke atasan berikutnya atau kanal kepatuhan. Transparansi menjaga hak pemilik dan melindungi petugas.

## Refleksi
Tuliskan fakta yang masih perlu diverifikasi, pihak yang harus dilibatkan, serta risiko apabila rekomendasi tidak dijalankan. Bedakan ketentuan hukum yang sudah diverifikasi dari asumsi; untuk keputusan operasional nyata, periksa sumber resmi terbaru dan eskalasikan persoalan di luar kewenangan.
','["Menjelaskan konsep utama pada bab 1 secara akurat.","Mengidentifikasi hak, kewajiban, risiko, dan stakeholder pada kasus yang relevan.","Mengevaluasi alternatif tindakan dengan bukti dan kriteria yang dapat dipertanggungjawabkan.","Menyusun artefak praktik serta indikator tindak lanjut."]'::jsonb,'[{"type":"analisis_kasus","answer":"Jangan mengubah waktu atau catatan. Amankan barang, buat berita acara sesuai waktu sebenarnya, minta saksi, dan eskalasi ke atasan berikutnya atau kanal kepatuhan. Transparansi menjaga hak pemilik dan melindungi petugas.","prompt":"Kasus: supervisor meminta kasir mengubah tanggal temuan dompet agar terlihat sudah diproses tepat waktu. Fakta yang tersedia ialah waktu penemuan, lokasi, saksi, dan log serah-terima. Risiko mencakup hilangnya barang, tuduhan terhadap petugas, dan rusaknya audit trail. Identifikasi fakta, hak pihak, risiko, dan tindakan yang patut.","explanation":"Jawaban dinilai dari pemisahan fakta dan asumsi, relevansi aturan, perlindungan pihak terdampak, dan alasan keputusan."},{"type":"studio_praktik","answer":"Jangan mengubah waktu atau catatan. Amankan barang, buat berita acara sesuai waktu sebenarnya, minta saksi, dan eskalasi ke atasan berikutnya atau kanal kepatuhan. Transparansi menjaga hak pemilik dan melindungi petugas.","prompt":"Buat matriks empat kolom: fakta terverifikasi, aturan/SOP, nilai yang berkonflik, dan pilihan tindakan. Tentukan siapa yang berwenang menerima eskalasi.","explanation":"Artefak harus dapat dipakai petugas toko, memiliki pemilik proses, bukti, dan langkah eskalasi."},{"type":"refleksi_keputusan","answer":"Jawaban yang kuat menyatakan batas data, alternatif yang ditolak beserta alasannya, penanggung jawab, tenggat, dan indikator.","prompt":"Gunakan alur bab ini untuk menyusun keputusan tertulis. Sebutkan satu risiko yang belum terselesaikan dan cara memantaunya.","explanation":"Penilaian menekankan penalaran, keterlacakan, dan proporsionalitas tindakan."}]'::jsonb,'{"type":"process_flow","steps":["Pisahkan fakta, asumsi, dan opini","Uji legalitas serta SOP yang berlaku","Bandingkan keadilan dan dampak stakeholder","Pilih tindakan dalam batas kewenangan","Dokumentasikan bukti dan eskalasi"],"title":"Alur praktik: Landasan Nilai, Hukum, dan Etika","caption":"Dari bukti dan hak stakeholder menuju keputusan ritel yang dapat diaudit."}'::jsonb),
(2,'# Bab 2 — Hak, Kewajiban, dan Tanggung Jawab

## Capaian pembelajaran
- Menjelaskan konsep dan batas penerapannya secara tepat.
- Mengidentifikasi hak, risiko, dan pihak yang terdampak.
- Menganalisis kasus ritel menggunakan bukti dan aturan yang relevan.
- Menyusun keputusan, artefak kerja, dan indikator tindak lanjut.

## Konsep dan penerapan
Hak merupakan kepentingan yang patut dilindungi; kewajiban adalah tindakan yang harus dilakukan; tanggung jawab berarti kesiapan menjelaskan konsekuensi dan memperbaiki kelalaian. Hak pelanggan atas informasi tidak menghapus kewajiban toko menjaga data. Hak pekerja atas keselamatan berkaitan dengan kewajiban perusahaan menyediakan prosedur dan sarana. Peta tanggung jawab membantu menghindari dua kesalahan: melempar seluruh beban kepada petugas garis depan atau menganggap pelanggan selalu benar tanpa pemeriksaan bukti.

## Studi kasus terapan
Kasus: pelanggan meminta pengembalian dana karena label rak berbeda dari harga POS. Kasir berhak meminta verifikasi, pelanggan berhak memperoleh penjelasan yang jujur, dan manajer bertanggung jawab memperbaiki sumber ketidaksesuaian.

## Studio praktik
Buat RACI mini untuk kasir, supervisor, admin harga, dan manajer: siapa menerima laporan, memverifikasi, menyetujui koreksi, dan mengaudit.

## Pembahasan acuan
Kasir menghentikan transaksi yang disengketakan dan memanggil supervisor; admin harga memeriksa master data serta waktu perubahan; manajer menyetujui penyelesaian sesuai kebijakan dan memastikan label diperbaiki. Catat hasil dan informasikan pelanggan tanpa menyalahkan pihak lain.

## Refleksi
Tuliskan fakta yang masih perlu diverifikasi, pihak yang harus dilibatkan, serta risiko apabila rekomendasi tidak dijalankan. Bedakan ketentuan hukum yang sudah diverifikasi dari asumsi; untuk keputusan operasional nyata, periksa sumber resmi terbaru dan eskalasikan persoalan di luar kewenangan.
','["Menjelaskan konsep utama pada bab 2 secara akurat.","Mengidentifikasi hak, kewajiban, risiko, dan stakeholder pada kasus yang relevan.","Mengevaluasi alternatif tindakan dengan bukti dan kriteria yang dapat dipertanggungjawabkan.","Menyusun artefak praktik serta indikator tindak lanjut."]'::jsonb,'[{"type":"analisis_kasus","answer":"Kasir menghentikan transaksi yang disengketakan dan memanggil supervisor; admin harga memeriksa master data serta waktu perubahan; manajer menyetujui penyelesaian sesuai kebijakan dan memastikan label diperbaiki. Catat hasil dan informasikan pelanggan tanpa menyalahkan pihak lain.","prompt":"Kasus: pelanggan meminta pengembalian dana karena label rak berbeda dari harga POS. Kasir berhak meminta verifikasi, pelanggan berhak memperoleh penjelasan yang jujur, dan manajer bertanggung jawab memperbaiki sumber ketidaksesuaian. Identifikasi fakta, hak pihak, risiko, dan tindakan yang patut.","explanation":"Jawaban dinilai dari pemisahan fakta dan asumsi, relevansi aturan, perlindungan pihak terdampak, dan alasan keputusan."},{"type":"studio_praktik","answer":"Kasir menghentikan transaksi yang disengketakan dan memanggil supervisor; admin harga memeriksa master data serta waktu perubahan; manajer menyetujui penyelesaian sesuai kebijakan dan memastikan label diperbaiki. Catat hasil dan informasikan pelanggan tanpa menyalahkan pihak lain.","prompt":"Buat RACI mini untuk kasir, supervisor, admin harga, dan manajer: siapa menerima laporan, memverifikasi, menyetujui koreksi, dan mengaudit.","explanation":"Artefak harus dapat dipakai petugas toko, memiliki pemilik proses, bukti, dan langkah eskalasi."},{"type":"refleksi_keputusan","answer":"Jawaban yang kuat menyatakan batas data, alternatif yang ditolak beserta alasannya, penanggung jawab, tenggat, dan indikator.","prompt":"Gunakan alur bab ini untuk menyusun keputusan tertulis. Sebutkan satu risiko yang belum terselesaikan dan cara memantaunya.","explanation":"Penilaian menekankan penalaran, keterlacakan, dan proporsionalitas tindakan."}]'::jsonb,'{"type":"process_flow","steps":["Identifikasi hak setiap pihak","Petakan kewajiban per peran","Tentukan pemilik keputusan dan eskalasi","Selesaikan dampak langsung secara adil","Audit apakah kewajiban sudah dipenuhi"],"title":"Alur praktik: Hak, Kewajiban, dan Tanggung Jawab","caption":"Dari bukti dan hak stakeholder menuju keputusan ritel yang dapat diaudit."}'::jsonb),
(3,'# Bab 3 — Integritas dan Pencegahan Konflik Kepentingan

## Capaian pembelajaran
- Menjelaskan konsep dan batas penerapannya secara tepat.
- Mengidentifikasi hak, risiko, dan pihak yang terdampak.
- Menganalisis kasus ritel menggunakan bukti dan aturan yang relevan.
- Menyusun keputusan, artefak kerja, dan indikator tindak lanjut.

## Konsep dan penerapan
Konflik kepentingan terjadi ketika kepentingan pribadi, keluarga, atau relasi dapat memengaruhi objektivitas keputusan organisasi. Konflik tidak selalu berarti korupsi, tetapi wajib diungkap dan dikelola. Dalam pembelian ritel, risiko muncul pada pemilihan pemasok, diskon pribadi, hadiah, komisi, dan akses informasi tender. Pengendalian yang sehat memakai deklarasi kepentingan, pemisahan tugas, kriteria evaluasi tertulis, jejak persetujuan, dan mekanisme pengunduran diri dari keputusan.

## Studi kasus terapan
Kasus: staf merchandise diminta memilih pemasok kemasan dan salah satu penawar adalah usaha milik kerabat dekat. Harga penawaran tampak kompetitif, tetapi staf memiliki akses terhadap penawaran pesaing.

## Studio praktik
Rancang formulir deklarasi konflik yang memuat hubungan, jenis kepentingan, proses terdampak, tanggal, dan mitigasi. Buat skor pemasok berbobot kualitas, harga total, ketepatan, dan kepatuhan.

## Pembahasan acuan
Staf mengungkap hubungan sebelum evaluasi, tidak membagikan data pesaing, dan tidak ikut memberi skor atau menyetujui pemasok. Komite independen menerapkan kriteria yang sama serta menyimpan notulen keputusan.

## Refleksi
Tuliskan fakta yang masih perlu diverifikasi, pihak yang harus dilibatkan, serta risiko apabila rekomendasi tidak dijalankan. Bedakan ketentuan hukum yang sudah diverifikasi dari asumsi; untuk keputusan operasional nyata, periksa sumber resmi terbaru dan eskalasikan persoalan di luar kewenangan.
','["Menjelaskan konsep utama pada bab 3 secara akurat.","Mengidentifikasi hak, kewajiban, risiko, dan stakeholder pada kasus yang relevan.","Mengevaluasi alternatif tindakan dengan bukti dan kriteria yang dapat dipertanggungjawabkan.","Menyusun artefak praktik serta indikator tindak lanjut."]'::jsonb,'[{"type":"analisis_kasus","answer":"Staf mengungkap hubungan sebelum evaluasi, tidak membagikan data pesaing, dan tidak ikut memberi skor atau menyetujui pemasok. Komite independen menerapkan kriteria yang sama serta menyimpan notulen keputusan.","prompt":"Kasus: staf merchandise diminta memilih pemasok kemasan dan salah satu penawar adalah usaha milik kerabat dekat. Harga penawaran tampak kompetitif, tetapi staf memiliki akses terhadap penawaran pesaing. Identifikasi fakta, hak pihak, risiko, dan tindakan yang patut.","explanation":"Jawaban dinilai dari pemisahan fakta dan asumsi, relevansi aturan, perlindungan pihak terdampak, dan alasan keputusan."},{"type":"studio_praktik","answer":"Staf mengungkap hubungan sebelum evaluasi, tidak membagikan data pesaing, dan tidak ikut memberi skor atau menyetujui pemasok. Komite independen menerapkan kriteria yang sama serta menyimpan notulen keputusan.","prompt":"Rancang formulir deklarasi konflik yang memuat hubungan, jenis kepentingan, proses terdampak, tanggal, dan mitigasi. Buat skor pemasok berbobot kualitas, harga total, ketepatan, dan kepatuhan.","explanation":"Artefak harus dapat dipakai petugas toko, memiliki pemilik proses, bukti, dan langkah eskalasi."},{"type":"refleksi_keputusan","answer":"Jawaban yang kuat menyatakan batas data, alternatif yang ditolak beserta alasannya, penanggung jawab, tenggat, dan indikator.","prompt":"Gunakan alur bab ini untuk menyusun keputusan tertulis. Sebutkan satu risiko yang belum terselesaikan dan cara memantaunya.","explanation":"Penilaian menekankan penalaran, keterlacakan, dan proporsionalitas tindakan."}]'::jsonb,'{"type":"process_flow","steps":["Kenali kepentingan pribadi yang relevan","Ungkapkan sebelum proses keputusan","Tentukan mitigasi dan pengganti independen","Evaluasi dengan kriteria konsisten","Simpan deklarasi dan jejak persetujuan"],"title":"Alur praktik: Integritas dan Pencegahan Konflik Kepentingan","caption":"Dari bukti dan hak stakeholder menuju keputusan ritel yang dapat diaudit."}'::jsonb),
(4,'# Bab 4 — Keadilan, Inklusi, dan Kesetaraan

## Capaian pembelajaran
- Menjelaskan konsep dan batas penerapannya secara tepat.
- Mengidentifikasi hak, risiko, dan pihak yang terdampak.
- Menganalisis kasus ritel menggunakan bukti dan aturan yang relevan.
- Menyusun keputusan, artefak kerja, dan indikator tindak lanjut.

## Konsep dan penerapan
Kesetaraan berarti hak dan martabat yang sama; keadilan dapat memerlukan dukungan berbeda agar akses menjadi setara; inklusi memastikan orang dapat berpartisipasi tanpa hambatan yang tidak perlu. Toko perlu menilai akses fisik, keterbacaan informasi, bahasa, antrean, metode pembayaran, dan perlakuan staf. Jangan mengasumsikan kebutuhan seseorang dari penampilan. Tanyakan bantuan yang diinginkan, jaga privasi, dan sediakan akomodasi yang aman serta layak.

## Studi kasus terapan
Kasus: pelanggan pengguna kursi roda tidak dapat menjangkau produk promosi di rak tinggi dan harus meminta bantuan berulang kali. Penempatan tersebut meningkatkan visibilitas tetapi menciptakan hambatan akses.

## Studio praktik
Jalankan audit akses pada pintu, lorong, rak, kasir, signage, dan kanal pengaduan. Prioritaskan temuan berdasarkan tingkat hambatan, jumlah pengguna terdampak, risiko keselamatan, dan biaya perbaikan.

## Pembahasan acuan
Pindahkan produk penting ke rentang jangkau yang aman, sediakan bantuan tanpa membuat pelanggan menunggu lama, dan uji ulang bersama pengguna. Catat waktu layanan dan jumlah hambatan yang berhasil dihilangkan.

## Refleksi
Tuliskan fakta yang masih perlu diverifikasi, pihak yang harus dilibatkan, serta risiko apabila rekomendasi tidak dijalankan. Bedakan ketentuan hukum yang sudah diverifikasi dari asumsi; untuk keputusan operasional nyata, periksa sumber resmi terbaru dan eskalasikan persoalan di luar kewenangan.
','["Menjelaskan konsep utama pada bab 4 secara akurat.","Mengidentifikasi hak, kewajiban, risiko, dan stakeholder pada kasus yang relevan.","Mengevaluasi alternatif tindakan dengan bukti dan kriteria yang dapat dipertanggungjawabkan.","Menyusun artefak praktik serta indikator tindak lanjut."]'::jsonb,'[{"type":"analisis_kasus","answer":"Pindahkan produk penting ke rentang jangkau yang aman, sediakan bantuan tanpa membuat pelanggan menunggu lama, dan uji ulang bersama pengguna. Catat waktu layanan dan jumlah hambatan yang berhasil dihilangkan.","prompt":"Kasus: pelanggan pengguna kursi roda tidak dapat menjangkau produk promosi di rak tinggi dan harus meminta bantuan berulang kali. Penempatan tersebut meningkatkan visibilitas tetapi menciptakan hambatan akses. Identifikasi fakta, hak pihak, risiko, dan tindakan yang patut.","explanation":"Jawaban dinilai dari pemisahan fakta dan asumsi, relevansi aturan, perlindungan pihak terdampak, dan alasan keputusan."},{"type":"studio_praktik","answer":"Pindahkan produk penting ke rentang jangkau yang aman, sediakan bantuan tanpa membuat pelanggan menunggu lama, dan uji ulang bersama pengguna. Catat waktu layanan dan jumlah hambatan yang berhasil dihilangkan.","prompt":"Jalankan audit akses pada pintu, lorong, rak, kasir, signage, dan kanal pengaduan. Prioritaskan temuan berdasarkan tingkat hambatan, jumlah pengguna terdampak, risiko keselamatan, dan biaya perbaikan.","explanation":"Artefak harus dapat dipakai petugas toko, memiliki pemilik proses, bukti, dan langkah eskalasi."},{"type":"refleksi_keputusan","answer":"Jawaban yang kuat menyatakan batas data, alternatif yang ditolak beserta alasannya, penanggung jawab, tenggat, dan indikator.","prompt":"Gunakan alur bab ini untuk menyusun keputusan tertulis. Sebutkan satu risiko yang belum terselesaikan dan cara memantaunya.","explanation":"Penilaian menekankan penalaran, keterlacakan, dan proporsionalitas tindakan."}]'::jsonb,'{"type":"process_flow","steps":["Amati hambatan tanpa memberi label pengguna","Kumpulkan masukan langsung secara hormat","Nilai dampak dan risiko akses","Rancang akomodasi yang proporsional","Uji bersama pengguna dan ukur perbaikan"],"title":"Alur praktik: Keadilan, Inklusi, dan Kesetaraan","caption":"Dari bukti dan hak stakeholder menuju keputusan ritel yang dapat diaudit."}'::jsonb),
(5,'# Bab 5 — Etika Transaksi dan Perlindungan Konsumen

## Capaian pembelajaran
- Menjelaskan konsep dan batas penerapannya secara tepat.
- Mengidentifikasi hak, risiko, dan pihak yang terdampak.
- Menganalisis kasus ritel menggunakan bukti dan aturan yang relevan.
- Menyusun keputusan, artefak kerja, dan indikator tindak lanjut.

## Konsep dan penerapan
Etika transaksi menuntut harga, kuantitas, mutu, syarat promosi, dan biaya tambahan disampaikan sebelum pembayaran. Perlindungan konsumen tidak berhenti pada kasir: klaim iklan, label, garansi, retur, dan penanganan keluhan harus konsisten. Praktik yang baik menghindari dark pattern, tekanan pembelian, klaim stok palsu, dan penyembunyian syarat. Simpan bukti versi materi promosi agar sengketa dapat ditelusuri.

## Studi kasus terapan
Kasus: banner menyebut potongan 30 persen, tetapi POS hanya memberi 20 persen karena SKU tertentu dikecualikan dalam catatan kecil yang sulit dibaca. Pelanggan baru mengetahui setelah pemindaian.

## Studio praktik
Periksa banner, syarat, daftar SKU, periode, POS, dan struk. Buat checklist pre-launch promosi serta simulasi transaksi untuk SKU yang termasuk dan dikecualikan.

## Pembahasan acuan
Jelaskan selisih sebelum pelanggan membayar, tawarkan penyelesaian sesuai aturan yang sah dan kebijakan yang diumumkan, lalu hentikan materi yang menyesatkan. Koreksi konfigurasi POS dan lakukan sampling cabang.

## Refleksi
Tuliskan fakta yang masih perlu diverifikasi, pihak yang harus dilibatkan, serta risiko apabila rekomendasi tidak dijalankan. Bedakan ketentuan hukum yang sudah diverifikasi dari asumsi; untuk keputusan operasional nyata, periksa sumber resmi terbaru dan eskalasikan persoalan di luar kewenangan.
','["Menjelaskan konsep utama pada bab 5 secara akurat.","Mengidentifikasi hak, kewajiban, risiko, dan stakeholder pada kasus yang relevan.","Mengevaluasi alternatif tindakan dengan bukti dan kriteria yang dapat dipertanggungjawabkan.","Menyusun artefak praktik serta indikator tindak lanjut."]'::jsonb,'[{"type":"analisis_kasus","answer":"Jelaskan selisih sebelum pelanggan membayar, tawarkan penyelesaian sesuai aturan yang sah dan kebijakan yang diumumkan, lalu hentikan materi yang menyesatkan. Koreksi konfigurasi POS dan lakukan sampling cabang.","prompt":"Kasus: banner menyebut potongan 30 persen, tetapi POS hanya memberi 20 persen karena SKU tertentu dikecualikan dalam catatan kecil yang sulit dibaca. Pelanggan baru mengetahui setelah pemindaian. Identifikasi fakta, hak pihak, risiko, dan tindakan yang patut.","explanation":"Jawaban dinilai dari pemisahan fakta dan asumsi, relevansi aturan, perlindungan pihak terdampak, dan alasan keputusan."},{"type":"studio_praktik","answer":"Jelaskan selisih sebelum pelanggan membayar, tawarkan penyelesaian sesuai aturan yang sah dan kebijakan yang diumumkan, lalu hentikan materi yang menyesatkan. Koreksi konfigurasi POS dan lakukan sampling cabang.","prompt":"Periksa banner, syarat, daftar SKU, periode, POS, dan struk. Buat checklist pre-launch promosi serta simulasi transaksi untuk SKU yang termasuk dan dikecualikan.","explanation":"Artefak harus dapat dipakai petugas toko, memiliki pemilik proses, bukti, dan langkah eskalasi."},{"type":"refleksi_keputusan","answer":"Jawaban yang kuat menyatakan batas data, alternatif yang ditolak beserta alasannya, penanggung jawab, tenggat, dan indikator.","prompt":"Gunakan alur bab ini untuk menyusun keputusan tertulis. Sebutkan satu risiko yang belum terselesaikan dan cara memantaunya.","explanation":"Penilaian menekankan penalaran, keterlacakan, dan proporsionalitas tindakan."}]'::jsonb,'{"type":"process_flow","steps":["Audit klaim dan syarat sebelum promosi","Cocokkan materi, SKU, dan aturan POS","Simulasikan skenario transaksi","Sampaikan harga akhir secara transparan","Tangani komplain dan koreksi sumber masalah"],"title":"Alur praktik: Etika Transaksi dan Perlindungan Konsumen","caption":"Dari bukti dan hak stakeholder menuju keputusan ritel yang dapat diaudit."}'::jsonb),
(6,'# Bab 6 — Bentuk Badan Usaha dan Perizinan

## Capaian pembelajaran
- Menjelaskan konsep dan batas penerapannya secara tepat.
- Mengidentifikasi hak, risiko, dan pihak yang terdampak.
- Menganalisis kasus ritel menggunakan bukti dan aturan yang relevan.
- Menyusun keputusan, artefak kerja, dan indikator tindak lanjut.

## Konsep dan penerapan
Bentuk badan usaha menentukan struktur tanggung jawab, kewenangan, kepemilikan, dan pelaporan. Pemilihan bentuk usaha perlu mempertimbangkan skala, jumlah pemilik, pemisahan aset, kebutuhan modal, risiko, dan rencana ekspansi. Perizinan bukan sekadar dokumen pembukaan toko: kegiatan, lokasi, produk, tenaga kerja, dan kewajiban sektoral dapat memerlukan pemenuhan yang berbeda. Gunakan OSS dan sumber resmi pemerintah untuk memeriksa persyaratan terkini; jangan mengandalkan daftar lama atau saran informal.

## Studi kasus terapan
Kasus: dua mahasiswa ingin membuka minimarket kecil berbadan usaha bersama, tetapi belum memisahkan uang pribadi dan kas toko serta belum memeriksa izin lokasi dan kategori kegiatan.

## Studio praktik
Bandingkan pilihan bentuk usaha melalui tabel: pendiri, tanggung jawab, tata kelola, modal, administrasi, dan kebutuhan izin. Susun daftar verifikasi lokasi, KBLI, NIB, dan persyaratan sektoral yang relevan.

## Pembahasan acuan
Pilih bentuk usaha setelah menilai risiko dan struktur kepemilikan, pisahkan rekening dan pembukuan, lalu konfirmasi klasifikasi serta izin melalui OSS dan instansi berwenang sebelum operasional.

## Refleksi
Tuliskan fakta yang masih perlu diverifikasi, pihak yang harus dilibatkan, serta risiko apabila rekomendasi tidak dijalankan. Bedakan ketentuan hukum yang sudah diverifikasi dari asumsi; untuk keputusan operasional nyata, periksa sumber resmi terbaru dan eskalasikan persoalan di luar kewenangan.
','["Menjelaskan konsep utama pada bab 6 secara akurat.","Mengidentifikasi hak, kewajiban, risiko, dan stakeholder pada kasus yang relevan.","Mengevaluasi alternatif tindakan dengan bukti dan kriteria yang dapat dipertanggungjawabkan.","Menyusun artefak praktik serta indikator tindak lanjut."]'::jsonb,'[{"type":"analisis_kasus","answer":"Pilih bentuk usaha setelah menilai risiko dan struktur kepemilikan, pisahkan rekening dan pembukuan, lalu konfirmasi klasifikasi serta izin melalui OSS dan instansi berwenang sebelum operasional.","prompt":"Kasus: dua mahasiswa ingin membuka minimarket kecil berbadan usaha bersama, tetapi belum memisahkan uang pribadi dan kas toko serta belum memeriksa izin lokasi dan kategori kegiatan. Identifikasi fakta, hak pihak, risiko, dan tindakan yang patut.","explanation":"Jawaban dinilai dari pemisahan fakta dan asumsi, relevansi aturan, perlindungan pihak terdampak, dan alasan keputusan."},{"type":"studio_praktik","answer":"Pilih bentuk usaha setelah menilai risiko dan struktur kepemilikan, pisahkan rekening dan pembukuan, lalu konfirmasi klasifikasi serta izin melalui OSS dan instansi berwenang sebelum operasional.","prompt":"Bandingkan pilihan bentuk usaha melalui tabel: pendiri, tanggung jawab, tata kelola, modal, administrasi, dan kebutuhan izin. Susun daftar verifikasi lokasi, KBLI, NIB, dan persyaratan sektoral yang relevan.","explanation":"Artefak harus dapat dipakai petugas toko, memiliki pemilik proses, bukti, dan langkah eskalasi."},{"type":"refleksi_keputusan","answer":"Jawaban yang kuat menyatakan batas data, alternatif yang ditolak beserta alasannya, penanggung jawab, tenggat, dan indikator.","prompt":"Gunakan alur bab ini untuk menyusun keputusan tertulis. Sebutkan satu risiko yang belum terselesaikan dan cara memantaunya.","explanation":"Penilaian menekankan penalaran, keterlacakan, dan proporsionalitas tindakan."}]'::jsonb,'{"type":"process_flow","steps":["Petakan pemilik, kegiatan, dan risiko usaha","Bandingkan bentuk badan usaha","Tentukan klasifikasi kegiatan dan lokasi","Verifikasi izin pada kanal resmi","Simpan dokumen dan kalender pembaruan"],"title":"Alur praktik: Bentuk Badan Usaha dan Perizinan","caption":"Dari bukti dan hak stakeholder menuju keputusan ritel yang dapat diaudit."}'::jsonb),
(7,'# Bab 7 — Kontrak, Bukti, dan Tanggung Jawab Hukum

## Capaian pembelajaran
- Menjelaskan konsep dan batas penerapannya secara tepat.
- Mengidentifikasi hak, risiko, dan pihak yang terdampak.
- Menganalisis kasus ritel menggunakan bukti dan aturan yang relevan.
- Menyusun keputusan, artefak kerja, dan indikator tindak lanjut.

## Konsep dan penerapan
Kontrak membentuk kesepakatan yang dapat menimbulkan hak dan kewajiban. Dalam perdagangan ritel, dokumen penting meliputi purchase order, perjanjian pasokan, SLA, bukti penerimaan, faktur, dan berita acara. Periksa identitas pihak, objek, spesifikasi, harga, pajak, jadwal, standar mutu, mekanisme perubahan, wanprestasi, penyelesaian sengketa, dan kewenangan penandatangan. Dokumen yang saling bertentangan harus diklarifikasi sebelum barang atau pembayaran diproses.

## Studi kasus terapan
Kasus: pemasok mengirim 90 karton padahal PO menyebut 100, lalu menagih penuh. Petugas gudang diminta menandatangani surat jalan tanpa catatan agar truk segera pergi.

## Studio praktik
Buat checklist tiga arah PO–surat jalan–hasil hitung fisik. Susun contoh berita acara selisih yang mencatat SKU, jumlah, kondisi, foto, waktu, saksi, dan tindak lanjut.

## Pembahasan acuan
Jangan menyatakan penerimaan penuh. Catat jumlah aktual dan kondisi, tandatangani dengan keterangan selisih bila prosedur mengizinkan, tahan proses pembayaran yang disengketakan, dan minta pemasok menerbitkan dokumen koreksi.

## Refleksi
Tuliskan fakta yang masih perlu diverifikasi, pihak yang harus dilibatkan, serta risiko apabila rekomendasi tidak dijalankan. Bedakan ketentuan hukum yang sudah diverifikasi dari asumsi; untuk keputusan operasional nyata, periksa sumber resmi terbaru dan eskalasikan persoalan di luar kewenangan.
','["Menjelaskan konsep utama pada bab 7 secara akurat.","Mengidentifikasi hak, kewajiban, risiko, dan stakeholder pada kasus yang relevan.","Mengevaluasi alternatif tindakan dengan bukti dan kriteria yang dapat dipertanggungjawabkan.","Menyusun artefak praktik serta indikator tindak lanjut."]'::jsonb,'[{"type":"analisis_kasus","answer":"Jangan menyatakan penerimaan penuh. Catat jumlah aktual dan kondisi, tandatangani dengan keterangan selisih bila prosedur mengizinkan, tahan proses pembayaran yang disengketakan, dan minta pemasok menerbitkan dokumen koreksi.","prompt":"Kasus: pemasok mengirim 90 karton padahal PO menyebut 100, lalu menagih penuh. Petugas gudang diminta menandatangani surat jalan tanpa catatan agar truk segera pergi. Identifikasi fakta, hak pihak, risiko, dan tindakan yang patut.","explanation":"Jawaban dinilai dari pemisahan fakta dan asumsi, relevansi aturan, perlindungan pihak terdampak, dan alasan keputusan."},{"type":"studio_praktik","answer":"Jangan menyatakan penerimaan penuh. Catat jumlah aktual dan kondisi, tandatangani dengan keterangan selisih bila prosedur mengizinkan, tahan proses pembayaran yang disengketakan, dan minta pemasok menerbitkan dokumen koreksi.","prompt":"Buat checklist tiga arah PO–surat jalan–hasil hitung fisik. Susun contoh berita acara selisih yang mencatat SKU, jumlah, kondisi, foto, waktu, saksi, dan tindak lanjut.","explanation":"Artefak harus dapat dipakai petugas toko, memiliki pemilik proses, bukti, dan langkah eskalasi."},{"type":"refleksi_keputusan","answer":"Jawaban yang kuat menyatakan batas data, alternatif yang ditolak beserta alasannya, penanggung jawab, tenggat, dan indikator.","prompt":"Gunakan alur bab ini untuk menyusun keputusan tertulis. Sebutkan satu risiko yang belum terselesaikan dan cara memantaunya.","explanation":"Penilaian menekankan penalaran, keterlacakan, dan proporsionalitas tindakan."}]'::jsonb,'{"type":"process_flow","steps":["Pastikan pihak dan kewenangan penandatangan","Cocokkan PO dengan barang dan dokumen","Catat bukti penerimaan secara akurat","Eskalasi ketidaksesuaian kontrak","Tutup selisih dengan dokumen koreksi"],"title":"Alur praktik: Kontrak, Bukti, dan Tanggung Jawab Hukum","caption":"Dari bukti dan hak stakeholder menuju keputusan ritel yang dapat diaudit."}'::jsonb),
(8,'# Bab 8 — Ketenagakerjaan dan Hak Pekerja

## Capaian pembelajaran
- Menjelaskan konsep dan batas penerapannya secara tepat.
- Mengidentifikasi hak, risiko, dan pihak yang terdampak.
- Menganalisis kasus ritel menggunakan bukti dan aturan yang relevan.
- Menyusun keputusan, artefak kerja, dan indikator tindak lanjut.

## Konsep dan penerapan
Hubungan kerja memerlukan kejelasan status, perjanjian, waktu kerja, istirahat, upah, keselamatan, perlindungan dari diskriminasi, dan mekanisme pengaduan. Jadwal shift harus mematuhi ketentuan yang berlaku dan memperhatikan kelelahan. Target penjualan tidak membenarkan kerja tanpa pencatatan atau pengabaian prosedur keselamatan. Pengelola perlu merujuk regulasi ketenagakerjaan terkini dan kebijakan resmi, karena rincian hak dapat berubah menurut status serta kondisi kerja.

## Studi kasus terapan
Kasus: staf diminta tetap bekerja setelah shift berakhir untuk menyelesaikan stok opname, tetapi jam tambahan tidak dicatat dan tidak ada pengaturan istirahat.

## Studio praktik
Buat audit jadwal dua minggu: jam mulai/selesai, jeda, hari istirahat, perubahan mendadak, dan jam tambahan. Identifikasi pola beban puncak serta kebutuhan tenaga.

## Pembahasan acuan
Catat jam aktual, laporkan kepada atasan/HR, dan koreksi perencanaan tenaga kerja. Kompensasi dan pengaturan waktu mengikuti peraturan serta perjanjian yang berlaku; jangan menghapus catatan kehadiran.

## Refleksi
Tuliskan fakta yang masih perlu diverifikasi, pihak yang harus dilibatkan, serta risiko apabila rekomendasi tidak dijalankan. Bedakan ketentuan hukum yang sudah diverifikasi dari asumsi; untuk keputusan operasional nyata, periksa sumber resmi terbaru dan eskalasikan persoalan di luar kewenangan.
','["Menjelaskan konsep utama pada bab 8 secara akurat.","Mengidentifikasi hak, kewajiban, risiko, dan stakeholder pada kasus yang relevan.","Mengevaluasi alternatif tindakan dengan bukti dan kriteria yang dapat dipertanggungjawabkan.","Menyusun artefak praktik serta indikator tindak lanjut."]'::jsonb,'[{"type":"analisis_kasus","answer":"Catat jam aktual, laporkan kepada atasan/HR, dan koreksi perencanaan tenaga kerja. Kompensasi dan pengaturan waktu mengikuti peraturan serta perjanjian yang berlaku; jangan menghapus catatan kehadiran.","prompt":"Kasus: staf diminta tetap bekerja setelah shift berakhir untuk menyelesaikan stok opname, tetapi jam tambahan tidak dicatat dan tidak ada pengaturan istirahat. Identifikasi fakta, hak pihak, risiko, dan tindakan yang patut.","explanation":"Jawaban dinilai dari pemisahan fakta dan asumsi, relevansi aturan, perlindungan pihak terdampak, dan alasan keputusan."},{"type":"studio_praktik","answer":"Catat jam aktual, laporkan kepada atasan/HR, dan koreksi perencanaan tenaga kerja. Kompensasi dan pengaturan waktu mengikuti peraturan serta perjanjian yang berlaku; jangan menghapus catatan kehadiran.","prompt":"Buat audit jadwal dua minggu: jam mulai/selesai, jeda, hari istirahat, perubahan mendadak, dan jam tambahan. Identifikasi pola beban puncak serta kebutuhan tenaga.","explanation":"Artefak harus dapat dipakai petugas toko, memiliki pemilik proses, bukti, dan langkah eskalasi."},{"type":"refleksi_keputusan","answer":"Jawaban yang kuat menyatakan batas data, alternatif yang ditolak beserta alasannya, penanggung jawab, tenggat, dan indikator.","prompt":"Gunakan alur bab ini untuk menyusun keputusan tertulis. Sebutkan satu risiko yang belum terselesaikan dan cara memantaunya.","explanation":"Penilaian menekankan penalaran, keterlacakan, dan proporsionalitas tindakan."}]'::jsonb,'{"type":"process_flow","steps":["Periksa perjanjian dan status kerja","Audit jadwal, istirahat, dan jam tambahan","Identifikasi bahaya dan beban berlebih","Penuhi hak dan catat penyelesaian","Evaluasi jadwal serta kanal pengaduan"],"title":"Alur praktik: Ketenagakerjaan dan Hak Pekerja","caption":"Dari bukti dan hak stakeholder menuju keputusan ritel yang dapat diaudit."}'::jsonb),
(9,'# Bab 9 — Pajak, Retribusi, dan Kepatuhan

## Capaian pembelajaran
- Menjelaskan konsep dan batas penerapannya secara tepat.
- Mengidentifikasi hak, risiko, dan pihak yang terdampak.
- Menganalisis kasus ritel menggunakan bukti dan aturan yang relevan.
- Menyusun keputusan, artefak kerja, dan indikator tindak lanjut.

## Konsep dan penerapan
Pajak dan retribusi merupakan kewajiban yang harus dipetakan berdasarkan bentuk usaha, transaksi, lokasi, dan ketentuan yang berlaku. Mahasiswa perlu membedakan pajak pusat, pajak daerah, retribusi, serta pungutan lain; jangan menganggap semua pungutan memiliki dasar dan perlakuan yang sama. Dalam ritel, kontrol mencakup pencatatan omzet, faktur, bukti potong bila relevan, rekonsiliasi POS dengan pembukuan, dan tenggat pelaporan. Tarif dan ambang batas wajib diverifikasi dari sumber resmi terbaru.

## Studi kasus terapan
Kasus: laporan POS menunjukkan penjualan harian Rp48.500.000, sedangkan setoran dan laporan akuntansi berbeda karena retur, voucher, dan transaksi non-tunai belum direkonsiliasi.

## Studio praktik
Buat rekonsiliasi harian dengan kolom penjualan bruto, diskon, retur, pajak yang dipungut bila relevan, pembayaran tunai, non-tunai, dan selisih. Tandai setiap angka dengan sumber dokumen.

## Pembahasan acuan
Jangan mengisi selisih sebagai pendapatan atau biaya tanpa bukti. Telusuri transaksi, cocokkan settlement, dokumentasikan koreksi, dan minta petugas pajak/akuntansi memvalidasi perlakuan berdasarkan aturan resmi.

## Refleksi
Tuliskan fakta yang masih perlu diverifikasi, pihak yang harus dilibatkan, serta risiko apabila rekomendasi tidak dijalankan. Bedakan ketentuan hukum yang sudah diverifikasi dari asumsi; untuk keputusan operasional nyata, periksa sumber resmi terbaru dan eskalasikan persoalan di luar kewenangan.
','["Menjelaskan konsep utama pada bab 9 secara akurat.","Mengidentifikasi hak, kewajiban, risiko, dan stakeholder pada kasus yang relevan.","Mengevaluasi alternatif tindakan dengan bukti dan kriteria yang dapat dipertanggungjawabkan.","Menyusun artefak praktik serta indikator tindak lanjut."]'::jsonb,'[{"type":"analisis_kasus","answer":"Jangan mengisi selisih sebagai pendapatan atau biaya tanpa bukti. Telusuri transaksi, cocokkan settlement, dokumentasikan koreksi, dan minta petugas pajak/akuntansi memvalidasi perlakuan berdasarkan aturan resmi.","prompt":"Kasus: laporan POS menunjukkan penjualan harian Rp48.500.000, sedangkan setoran dan laporan akuntansi berbeda karena retur, voucher, dan transaksi non-tunai belum direkonsiliasi. Identifikasi fakta, hak pihak, risiko, dan tindakan yang patut.","explanation":"Jawaban dinilai dari pemisahan fakta dan asumsi, relevansi aturan, perlindungan pihak terdampak, dan alasan keputusan."},{"type":"studio_praktik","answer":"Jangan mengisi selisih sebagai pendapatan atau biaya tanpa bukti. Telusuri transaksi, cocokkan settlement, dokumentasikan koreksi, dan minta petugas pajak/akuntansi memvalidasi perlakuan berdasarkan aturan resmi.","prompt":"Buat rekonsiliasi harian dengan kolom penjualan bruto, diskon, retur, pajak yang dipungut bila relevan, pembayaran tunai, non-tunai, dan selisih. Tandai setiap angka dengan sumber dokumen.","explanation":"Artefak harus dapat dipakai petugas toko, memiliki pemilik proses, bukti, dan langkah eskalasi."},{"type":"refleksi_keputusan","answer":"Jawaban yang kuat menyatakan batas data, alternatif yang ditolak beserta alasannya, penanggung jawab, tenggat, dan indikator.","prompt":"Gunakan alur bab ini untuk menyusun keputusan tertulis. Sebutkan satu risiko yang belum terselesaikan dan cara memantaunya.","explanation":"Penilaian menekankan penalaran, keterlacakan, dan proporsionalitas tindakan."}]'::jsonb,'{"type":"process_flow","steps":["Petakan kewajiban berdasarkan entitas dan transaksi","Kumpulkan bukti POS, faktur, dan settlement","Rekonsiliasi angka dan identifikasi selisih","Validasi tarif serta tenggat dari sumber resmi","Arsipkan pelaporan dan bukti pembayaran"],"title":"Alur praktik: Pajak, Retribusi, dan Kepatuhan","caption":"Dari bukti dan hak stakeholder menuju keputusan ritel yang dapat diaudit."}'::jsonb),
(10,'# Bab 10 — Persaingan Usaha dan Praktik Perdagangan

## Capaian pembelajaran
- Menjelaskan konsep dan batas penerapannya secara tepat.
- Mengidentifikasi hak, risiko, dan pihak yang terdampak.
- Menganalisis kasus ritel menggunakan bukti dan aturan yang relevan.
- Menyusun keputusan, artefak kerja, dan indikator tindak lanjut.

## Konsep dan penerapan
Persaingan usaha yang sehat mendorong efisiensi, inovasi, dan pilihan konsumen. Pelaku ritel perlu menghindari persekongkolan harga, pembagian wilayah, pengaturan tender, penyalahgunaan posisi dominan, serta praktik yang menghambat pesaing secara tidak patut. Diskon dan harga promosi dapat menjadi strategi sah, tetapi analisisnya perlu memperhatikan tujuan, struktur pasar, dampak, dan aturan. Jangan berkoordinasi dengan pesaing mengenai harga, margin, pelanggan, atau rencana komersial sensitif.

## Studi kasus terapan
Kasus: beberapa toko pesaing mengundang manajer area ke grup pesan untuk menyepakati harga minimum produk kebutuhan pokok agar tidak terjadi perang harga.

## Studio praktik
Identifikasi informasi sensitif dan titik kontak pesaing. Buat protokol rapat asosiasi: agenda tertulis, peserta, notulen, larangan pembahasan komersial sensitif, dan prosedur meninggalkan diskusi yang menyimpang.

## Pembahasan acuan
Manajer menolak kesepakatan harga, tidak membagikan data internal, menyimpan bukti ajakan, dan meminta arahan legal/compliance. Harga ditentukan secara independen berdasarkan biaya, permintaan, dan strategi yang sah.

## Refleksi
Tuliskan fakta yang masih perlu diverifikasi, pihak yang harus dilibatkan, serta risiko apabila rekomendasi tidak dijalankan. Bedakan ketentuan hukum yang sudah diverifikasi dari asumsi; untuk keputusan operasional nyata, periksa sumber resmi terbaru dan eskalasikan persoalan di luar kewenangan.
','["Menjelaskan konsep utama pada bab 10 secara akurat.","Mengidentifikasi hak, kewajiban, risiko, dan stakeholder pada kasus yang relevan.","Mengevaluasi alternatif tindakan dengan bukti dan kriteria yang dapat dipertanggungjawabkan.","Menyusun artefak praktik serta indikator tindak lanjut."]'::jsonb,'[{"type":"analisis_kasus","answer":"Manajer menolak kesepakatan harga, tidak membagikan data internal, menyimpan bukti ajakan, dan meminta arahan legal/compliance. Harga ditentukan secara independen berdasarkan biaya, permintaan, dan strategi yang sah.","prompt":"Kasus: beberapa toko pesaing mengundang manajer area ke grup pesan untuk menyepakati harga minimum produk kebutuhan pokok agar tidak terjadi perang harga. Identifikasi fakta, hak pihak, risiko, dan tindakan yang patut.","explanation":"Jawaban dinilai dari pemisahan fakta dan asumsi, relevansi aturan, perlindungan pihak terdampak, dan alasan keputusan."},{"type":"studio_praktik","answer":"Manajer menolak kesepakatan harga, tidak membagikan data internal, menyimpan bukti ajakan, dan meminta arahan legal/compliance. Harga ditentukan secara independen berdasarkan biaya, permintaan, dan strategi yang sah.","prompt":"Identifikasi informasi sensitif dan titik kontak pesaing. Buat protokol rapat asosiasi: agenda tertulis, peserta, notulen, larangan pembahasan komersial sensitif, dan prosedur meninggalkan diskusi yang menyimpang.","explanation":"Artefak harus dapat dipakai petugas toko, memiliki pemilik proses, bukti, dan langkah eskalasi."},{"type":"refleksi_keputusan","answer":"Jawaban yang kuat menyatakan batas data, alternatif yang ditolak beserta alasannya, penanggung jawab, tenggat, dan indikator.","prompt":"Gunakan alur bab ini untuk menyusun keputusan tertulis. Sebutkan satu risiko yang belum terselesaikan dan cara memantaunya.","explanation":"Penilaian menekankan penalaran, keterlacakan, dan proporsionalitas tindakan."}]'::jsonb,'{"type":"process_flow","steps":["Kenali bentuk koordinasi berisiko","Pisahkan keputusan harga independen","Hentikan diskusi informasi sensitif","Catat dan eskalasi indikasi pelanggaran","Tinjau praktik dagang secara berkala"],"title":"Alur praktik: Persaingan Usaha dan Praktik Perdagangan","caption":"Dari bukti dan hak stakeholder menuju keputusan ritel yang dapat diaudit."}'::jsonb),
(11,'# Bab 11 — Privasi, Data, dan Keamanan Informasi

## Capaian pembelajaran
- Menjelaskan konsep dan batas penerapannya secara tepat.
- Mengidentifikasi hak, risiko, dan pihak yang terdampak.
- Menganalisis kasus ritel menggunakan bukti dan aturan yang relevan.
- Menyusun keputusan, artefak kerja, dan indikator tindak lanjut.

## Konsep dan penerapan
Data pelanggan seperti nomor telepon, alamat, riwayat belanja, dan identitas transaksi harus diproses dengan tujuan yang jelas, dasar pemrosesan yang sesuai, akses terbatas, dan masa simpan yang wajar. Keamanan informasi mencakup manusia, proses, dan teknologi: akun individual, autentikasi kuat, pembatasan ekspor, penguncian perangkat, dan respons insiden. Jangan mengirim daftar pelanggan melalui akun pribadi atau menggunakan data untuk tujuan baru tanpa penilaian yang tepat.

## Studi kasus terapan
Kasus: staf mengunduh daftar nomor pelanggan program loyalti ke ponsel pribadi untuk mengirim promosi melalui aplikasi pesan. Ponsel kemudian hilang.

## Studio praktik
Petakan data, tujuan, pemilik sistem, akses, lokasi penyimpanan, penerima, dan masa retensi. Susun respons insiden yang mencatat waktu, cakupan, langkah pengamanan, dan jalur eskalasi.

## Pembahasan acuan
Segera laporkan kehilangan melalui kanal keamanan, cabut sesi dan kredensial yang berisiko, jangan menghapus bukti, serta biarkan tim berwenang menilai kewajiban pemberitahuan. Promosi berikutnya menggunakan kanal resmi dan akses minimum.

## Refleksi
Tuliskan fakta yang masih perlu diverifikasi, pihak yang harus dilibatkan, serta risiko apabila rekomendasi tidak dijalankan. Bedakan ketentuan hukum yang sudah diverifikasi dari asumsi; untuk keputusan operasional nyata, periksa sumber resmi terbaru dan eskalasikan persoalan di luar kewenangan.
','["Menjelaskan konsep utama pada bab 11 secara akurat.","Mengidentifikasi hak, kewajiban, risiko, dan stakeholder pada kasus yang relevan.","Mengevaluasi alternatif tindakan dengan bukti dan kriteria yang dapat dipertanggungjawabkan.","Menyusun artefak praktik serta indikator tindak lanjut."]'::jsonb,'[{"type":"analisis_kasus","answer":"Segera laporkan kehilangan melalui kanal keamanan, cabut sesi dan kredensial yang berisiko, jangan menghapus bukti, serta biarkan tim berwenang menilai kewajiban pemberitahuan. Promosi berikutnya menggunakan kanal resmi dan akses minimum.","prompt":"Kasus: staf mengunduh daftar nomor pelanggan program loyalti ke ponsel pribadi untuk mengirim promosi melalui aplikasi pesan. Ponsel kemudian hilang. Identifikasi fakta, hak pihak, risiko, dan tindakan yang patut.","explanation":"Jawaban dinilai dari pemisahan fakta dan asumsi, relevansi aturan, perlindungan pihak terdampak, dan alasan keputusan."},{"type":"studio_praktik","answer":"Segera laporkan kehilangan melalui kanal keamanan, cabut sesi dan kredensial yang berisiko, jangan menghapus bukti, serta biarkan tim berwenang menilai kewajiban pemberitahuan. Promosi berikutnya menggunakan kanal resmi dan akses minimum.","prompt":"Petakan data, tujuan, pemilik sistem, akses, lokasi penyimpanan, penerima, dan masa retensi. Susun respons insiden yang mencatat waktu, cakupan, langkah pengamanan, dan jalur eskalasi.","explanation":"Artefak harus dapat dipakai petugas toko, memiliki pemilik proses, bukti, dan langkah eskalasi."},{"type":"refleksi_keputusan","answer":"Jawaban yang kuat menyatakan batas data, alternatif yang ditolak beserta alasannya, penanggung jawab, tenggat, dan indikator.","prompt":"Gunakan alur bab ini untuk menyusun keputusan tertulis. Sebutkan satu risiko yang belum terselesaikan dan cara memantaunya.","explanation":"Penilaian menekankan penalaran, keterlacakan, dan proporsionalitas tindakan."}]'::jsonb,'{"type":"process_flow","steps":["Inventarisasi data dan tujuan pemrosesan","Batasi akses sesuai peran","Amankan perangkat dan kanal komunikasi","Respons insiden serta eskalasi tepat waktu","Hapus atau arsipkan sesuai retensi"],"title":"Alur praktik: Privasi, Data, dan Keamanan Informasi","caption":"Dari bukti dan hak stakeholder menuju keputusan ritel yang dapat diaudit."}'::jsonb),
(12,'# Bab 12 — Produk Aman, Label, dan Informasi

## Capaian pembelajaran
- Menjelaskan konsep dan batas penerapannya secara tepat.
- Mengidentifikasi hak, risiko, dan pihak yang terdampak.
- Menganalisis kasus ritel menggunakan bukti dan aturan yang relevan.
- Menyusun keputusan, artefak kerja, dan indikator tindak lanjut.

## Konsep dan penerapan
Produk aman memerlukan pengadaan dari sumber tepercaya, pemeriksaan kondisi, penyimpanan sesuai petunjuk, label yang terbaca, dan penanganan penarikan. Informasi produk harus akurat mengenai komposisi, ukuran, tanggal kedaluwarsa, peringatan, dan klaim. Produk pangan, kosmetik, obat, dan kategori khusus dapat memiliki persyaratan regulator yang berbeda. Petugas tidak boleh membuat klaim kesehatan atau keamanan yang tidak didukung bukti dan izin yang relevan.

## Studi kasus terapan
Kasus: petugas menemukan produk pangan dengan kemasan menggembung tetapi tanggal kedaluwarsa belum lewat. Supervisor meminta produk tetap dipajang sampai stok habis.

## Studio praktik
Rancang inspeksi penerimaan dan rak: kondisi kemasan, suhu/penyimpanan, batch, tanggal, label, dan tindakan karantina. Buat log produk ditahan dengan jumlah dan lokasi.

## Pembahasan acuan
Pisahkan produk dari penjualan, amankan area, catat batch dan foto, lalu eskalasi kepada penanggung jawab mutu/pemasok. Tanggal yang belum lewat tidak menghapus indikasi kerusakan; keputusan pelepasan harus berbasis pemeriksaan berwenang.

## Refleksi
Tuliskan fakta yang masih perlu diverifikasi, pihak yang harus dilibatkan, serta risiko apabila rekomendasi tidak dijalankan. Bedakan ketentuan hukum yang sudah diverifikasi dari asumsi; untuk keputusan operasional nyata, periksa sumber resmi terbaru dan eskalasikan persoalan di luar kewenangan.
','["Menjelaskan konsep utama pada bab 12 secara akurat.","Mengidentifikasi hak, kewajiban, risiko, dan stakeholder pada kasus yang relevan.","Mengevaluasi alternatif tindakan dengan bukti dan kriteria yang dapat dipertanggungjawabkan.","Menyusun artefak praktik serta indikator tindak lanjut."]'::jsonb,'[{"type":"analisis_kasus","answer":"Pisahkan produk dari penjualan, amankan area, catat batch dan foto, lalu eskalasi kepada penanggung jawab mutu/pemasok. Tanggal yang belum lewat tidak menghapus indikasi kerusakan; keputusan pelepasan harus berbasis pemeriksaan berwenang.","prompt":"Kasus: petugas menemukan produk pangan dengan kemasan menggembung tetapi tanggal kedaluwarsa belum lewat. Supervisor meminta produk tetap dipajang sampai stok habis. Identifikasi fakta, hak pihak, risiko, dan tindakan yang patut.","explanation":"Jawaban dinilai dari pemisahan fakta dan asumsi, relevansi aturan, perlindungan pihak terdampak, dan alasan keputusan."},{"type":"studio_praktik","answer":"Pisahkan produk dari penjualan, amankan area, catat batch dan foto, lalu eskalasi kepada penanggung jawab mutu/pemasok. Tanggal yang belum lewat tidak menghapus indikasi kerusakan; keputusan pelepasan harus berbasis pemeriksaan berwenang.","prompt":"Rancang inspeksi penerimaan dan rak: kondisi kemasan, suhu/penyimpanan, batch, tanggal, label, dan tindakan karantina. Buat log produk ditahan dengan jumlah dan lokasi.","explanation":"Artefak harus dapat dipakai petugas toko, memiliki pemilik proses, bukti, dan langkah eskalasi."},{"type":"refleksi_keputusan","answer":"Jawaban yang kuat menyatakan batas data, alternatif yang ditolak beserta alasannya, penanggung jawab, tenggat, dan indikator.","prompt":"Gunakan alur bab ini untuk menyusun keputusan tertulis. Sebutkan satu risiko yang belum terselesaikan dan cara memantaunya.","explanation":"Penilaian menekankan penalaran, keterlacakan, dan proporsionalitas tindakan."}]'::jsonb,'{"type":"process_flow","steps":["Periksa kondisi fisik dan dokumen produk","Validasi label serta klaim","Karantina produk yang diragukan","Telusuri batch dan koordinasi pemasok","Dokumentasikan pelepasan atau penarikan"],"title":"Alur praktik: Produk Aman, Label, dan Informasi","caption":"Dari bukti dan hak stakeholder menuju keputusan ritel yang dapat diaudit."}'::jsonb),
(13,'# Bab 13 — Tanggung Jawab Sosial dan Lingkungan

## Capaian pembelajaran
- Menjelaskan konsep dan batas penerapannya secara tepat.
- Mengidentifikasi hak, risiko, dan pihak yang terdampak.
- Menganalisis kasus ritel menggunakan bukti dan aturan yang relevan.
- Menyusun keputusan, artefak kerja, dan indikator tindak lanjut.

## Konsep dan penerapan
Tanggung jawab sosial dan lingkungan (TJSL) harus terhubung dengan dampak nyata, bukan hanya kampanye. Toko dapat mengukur energi, air, kemasan, limbah, makanan terbuang, akses kerja, dan kontribusi komunitas. Program yang kredibel memiliki baseline, sasaran, pemilik, anggaran, bukti pelaksanaan, dan indikator hasil. Hindari klaim hijau yang tidak terukur atau menyembunyikan dampak pada rantai pasok. Prioritaskan pengurangan dampak sebelum mengandalkan kompensasi.

## Studi kasus terapan
Kasus: toko mengiklankan diri sebagai zero waste, tetapi belum menimbang sampah dan masih membuang produk mendekati kedaluwarsa tanpa pencatatan.

## Studio praktik
Buat baseline empat minggu untuk berat sampah per kategori, produk terbuang, konsumsi listrik, dan penggunaan kemasan. Hitung perubahan persentase terhadap baseline setelah intervensi.

## Pembahasan acuan
Ganti klaim absolut dengan pernyataan yang dapat dibuktikan. Uji pengurangan kemasan, rotasi FEFO, dan donasi yang aman sesuai aturan; laporkan angka, batas pengukuran, serta hasil yang belum tercapai.

## Refleksi
Tuliskan fakta yang masih perlu diverifikasi, pihak yang harus dilibatkan, serta risiko apabila rekomendasi tidak dijalankan. Bedakan ketentuan hukum yang sudah diverifikasi dari asumsi; untuk keputusan operasional nyata, periksa sumber resmi terbaru dan eskalasikan persoalan di luar kewenangan.
','["Menjelaskan konsep utama pada bab 13 secara akurat.","Mengidentifikasi hak, kewajiban, risiko, dan stakeholder pada kasus yang relevan.","Mengevaluasi alternatif tindakan dengan bukti dan kriteria yang dapat dipertanggungjawabkan.","Menyusun artefak praktik serta indikator tindak lanjut."]'::jsonb,'[{"type":"analisis_kasus","answer":"Ganti klaim absolut dengan pernyataan yang dapat dibuktikan. Uji pengurangan kemasan, rotasi FEFO, dan donasi yang aman sesuai aturan; laporkan angka, batas pengukuran, serta hasil yang belum tercapai.","prompt":"Kasus: toko mengiklankan diri sebagai zero waste, tetapi belum menimbang sampah dan masih membuang produk mendekati kedaluwarsa tanpa pencatatan. Identifikasi fakta, hak pihak, risiko, dan tindakan yang patut.","explanation":"Jawaban dinilai dari pemisahan fakta dan asumsi, relevansi aturan, perlindungan pihak terdampak, dan alasan keputusan."},{"type":"studio_praktik","answer":"Ganti klaim absolut dengan pernyataan yang dapat dibuktikan. Uji pengurangan kemasan, rotasi FEFO, dan donasi yang aman sesuai aturan; laporkan angka, batas pengukuran, serta hasil yang belum tercapai.","prompt":"Buat baseline empat minggu untuk berat sampah per kategori, produk terbuang, konsumsi listrik, dan penggunaan kemasan. Hitung perubahan persentase terhadap baseline setelah intervensi.","explanation":"Artefak harus dapat dipakai petugas toko, memiliki pemilik proses, bukti, dan langkah eskalasi."},{"type":"refleksi_keputusan","answer":"Jawaban yang kuat menyatakan batas data, alternatif yang ditolak beserta alasannya, penanggung jawab, tenggat, dan indikator.","prompt":"Gunakan alur bab ini untuk menyusun keputusan tertulis. Sebutkan satu risiko yang belum terselesaikan dan cara memantaunya.","explanation":"Penilaian menekankan penalaran, keterlacakan, dan proporsionalitas tindakan."}]'::jsonb,'{"type":"process_flow","steps":["Pilih dampak prioritas dan baseline","Ukur sumber limbah dan konsumsi","Rancang intervensi yang dapat diuji","Verifikasi hasil dan batas klaim","Laporkan kemajuan secara transparan"],"title":"Alur praktik: Tanggung Jawab Sosial dan Lingkungan","caption":"Dari bukti dan hak stakeholder menuju keputusan ritel yang dapat diaudit."}'::jsonb),
(14,'# Bab 14 — Pengaduan, Sengketa, dan Penyelesaian

## Capaian pembelajaran
- Menjelaskan konsep dan batas penerapannya secara tepat.
- Mengidentifikasi hak, risiko, dan pihak yang terdampak.
- Menganalisis kasus ritel menggunakan bukti dan aturan yang relevan.
- Menyusun keputusan, artefak kerja, dan indikator tindak lanjut.

## Konsep dan penerapan
Penyelesaian sengketa dimulai dengan mendengar keluhan, mengamankan bukti, memahami harapan pihak, dan memeriksa aturan serta kontrak. Tahapan dapat berupa klarifikasi internal, negosiasi, mediasi, atau jalur formal sesuai sifat perkara. Petugas tidak boleh menjanjikan hasil di luar kewenangan, mengintimidasi pengadu, atau menghapus bukti. Catatan kasus perlu memuat kronologi, dokumen, keputusan, persetujuan, dan tindak lanjut.

## Studi kasus terapan
Kasus: pelanggan menyatakan barang elektronik rusak setelah pembelian. Toko memiliki rekaman transaksi, garansi pemasok, dan prosedur pemeriksaan, sementara pelanggan membutuhkan kepastian waktu penyelesaian.

## Studio praktik
Buat formulir intake sengketa: identitas minimum, kronologi, bukti, solusi yang diminta, tenggat respons, pemilik kasus, dan status. Buat pohon eskalasi berdasarkan nilai, risiko keselamatan, dan potensi pelanggaran.

## Pembahasan acuan
Terima laporan tanpa menyalahkan, berikan nomor kasus, periksa bukti dan ketentuan garansi, lalu sampaikan opsi serta estimasi waktu yang realistis. Jika tidak selesai pada tingkat toko, eskalasi melalui jalur yang disediakan.

## Refleksi
Tuliskan fakta yang masih perlu diverifikasi, pihak yang harus dilibatkan, serta risiko apabila rekomendasi tidak dijalankan. Bedakan ketentuan hukum yang sudah diverifikasi dari asumsi; untuk keputusan operasional nyata, periksa sumber resmi terbaru dan eskalasikan persoalan di luar kewenangan.
','["Menjelaskan konsep utama pada bab 14 secara akurat.","Mengidentifikasi hak, kewajiban, risiko, dan stakeholder pada kasus yang relevan.","Mengevaluasi alternatif tindakan dengan bukti dan kriteria yang dapat dipertanggungjawabkan.","Menyusun artefak praktik serta indikator tindak lanjut."]'::jsonb,'[{"type":"analisis_kasus","answer":"Terima laporan tanpa menyalahkan, berikan nomor kasus, periksa bukti dan ketentuan garansi, lalu sampaikan opsi serta estimasi waktu yang realistis. Jika tidak selesai pada tingkat toko, eskalasi melalui jalur yang disediakan.","prompt":"Kasus: pelanggan menyatakan barang elektronik rusak setelah pembelian. Toko memiliki rekaman transaksi, garansi pemasok, dan prosedur pemeriksaan, sementara pelanggan membutuhkan kepastian waktu penyelesaian. Identifikasi fakta, hak pihak, risiko, dan tindakan yang patut.","explanation":"Jawaban dinilai dari pemisahan fakta dan asumsi, relevansi aturan, perlindungan pihak terdampak, dan alasan keputusan."},{"type":"studio_praktik","answer":"Terima laporan tanpa menyalahkan, berikan nomor kasus, periksa bukti dan ketentuan garansi, lalu sampaikan opsi serta estimasi waktu yang realistis. Jika tidak selesai pada tingkat toko, eskalasi melalui jalur yang disediakan.","prompt":"Buat formulir intake sengketa: identitas minimum, kronologi, bukti, solusi yang diminta, tenggat respons, pemilik kasus, dan status. Buat pohon eskalasi berdasarkan nilai, risiko keselamatan, dan potensi pelanggaran.","explanation":"Artefak harus dapat dipakai petugas toko, memiliki pemilik proses, bukti, dan langkah eskalasi."},{"type":"refleksi_keputusan","answer":"Jawaban yang kuat menyatakan batas data, alternatif yang ditolak beserta alasannya, penanggung jawab, tenggat, dan indikator.","prompt":"Gunakan alur bab ini untuk menyusun keputusan tertulis. Sebutkan satu risiko yang belum terselesaikan dan cara memantaunya.","explanation":"Penilaian menekankan penalaran, keterlacakan, dan proporsionalitas tindakan."}]'::jsonb,'{"type":"process_flow","steps":["Terima keluhan dan jaga bukti","Klarifikasi fakta serta harapan pihak","Periksa hak, kontrak, dan kewenangan","Pilih negosiasi atau eskalasi formal","Catat kesepakatan dan tindak lanjut"],"title":"Alur praktik: Pengaduan, Sengketa, dan Penyelesaian","caption":"Dari bukti dan hak stakeholder menuju keputusan ritel yang dapat diaudit."}'::jsonb),
(15,'# Bab 15 — Audit Kepatuhan dan Tata Kelola

## Capaian pembelajaran
- Menjelaskan konsep dan batas penerapannya secara tepat.
- Mengidentifikasi hak, risiko, dan pihak yang terdampak.
- Menganalisis kasus ritel menggunakan bukti dan aturan yang relevan.
- Menyusun keputusan, artefak kerja, dan indikator tindak lanjut.

## Konsep dan penerapan
Audit kepatuhan menilai apakah kebijakan dijalankan dan bukti mendukung klaim organisasi. Tata kelola menetapkan siapa berwenang, bagaimana keputusan disetujui, konflik dikelola, dan penyimpangan diperbaiki. Audit yang baik berbasis risiko, memiliki kriteria, sampel, bukti, temuan, akar penyebab, pemilik tindakan, serta tanggal penyelesaian. Hindari audit yang hanya mengejar checklist tanpa menguji transaksi atau observasi nyata.

## Studi kasus terapan
Kasus: audit menemukan banyak koreksi void transaksi dilakukan menggunakan satu akun supervisor bersama. Log tidak dapat membedakan siapa yang menyetujui dan alasan koreksi.

## Studio praktik
Buat program audit: tujuan, risiko, kriteria, populasi, metode sampling, bukti yang diminta, dan prosedur wawancara. Susun matriks temuan dengan tingkat risiko, akar penyebab, tindakan korektif, pemilik, dan tenggat.

## Pembahasan acuan
Nonaktifkan praktik akun bersama melalui prosedur resmi, terapkan akun individual dan alasan wajib, lakukan review transaksi historis yang berisiko, lalu uji efektivitas kontrol setelah perbaikan.

## Refleksi
Tuliskan fakta yang masih perlu diverifikasi, pihak yang harus dilibatkan, serta risiko apabila rekomendasi tidak dijalankan. Bedakan ketentuan hukum yang sudah diverifikasi dari asumsi; untuk keputusan operasional nyata, periksa sumber resmi terbaru dan eskalasikan persoalan di luar kewenangan.
','["Menjelaskan konsep utama pada bab 15 secara akurat.","Mengidentifikasi hak, kewajiban, risiko, dan stakeholder pada kasus yang relevan.","Mengevaluasi alternatif tindakan dengan bukti dan kriteria yang dapat dipertanggungjawabkan.","Menyusun artefak praktik serta indikator tindak lanjut."]'::jsonb,'[{"type":"analisis_kasus","answer":"Nonaktifkan praktik akun bersama melalui prosedur resmi, terapkan akun individual dan alasan wajib, lakukan review transaksi historis yang berisiko, lalu uji efektivitas kontrol setelah perbaikan.","prompt":"Kasus: audit menemukan banyak koreksi void transaksi dilakukan menggunakan satu akun supervisor bersama. Log tidak dapat membedakan siapa yang menyetujui dan alasan koreksi. Identifikasi fakta, hak pihak, risiko, dan tindakan yang patut.","explanation":"Jawaban dinilai dari pemisahan fakta dan asumsi, relevansi aturan, perlindungan pihak terdampak, dan alasan keputusan."},{"type":"studio_praktik","answer":"Nonaktifkan praktik akun bersama melalui prosedur resmi, terapkan akun individual dan alasan wajib, lakukan review transaksi historis yang berisiko, lalu uji efektivitas kontrol setelah perbaikan.","prompt":"Buat program audit: tujuan, risiko, kriteria, populasi, metode sampling, bukti yang diminta, dan prosedur wawancara. Susun matriks temuan dengan tingkat risiko, akar penyebab, tindakan korektif, pemilik, dan tenggat.","explanation":"Artefak harus dapat dipakai petugas toko, memiliki pemilik proses, bukti, dan langkah eskalasi."},{"type":"refleksi_keputusan","answer":"Jawaban yang kuat menyatakan batas data, alternatif yang ditolak beserta alasannya, penanggung jawab, tenggat, dan indikator.","prompt":"Gunakan alur bab ini untuk menyusun keputusan tertulis. Sebutkan satu risiko yang belum terselesaikan dan cara memantaunya.","explanation":"Penilaian menekankan penalaran, keterlacakan, dan proporsionalitas tindakan."}]'::jsonb,'{"type":"process_flow","steps":["Tetapkan tujuan dan kriteria audit","Pilih sampel berbasis risiko","Uji bukti dan wawancara pelaksana","Nilai akar penyebab serta dampak","Pantau tindakan korektif sampai efektif"],"title":"Alur praktik: Audit Kepatuhan dan Tata Kelola","caption":"Dari bukti dan hak stakeholder menuju keputusan ritel yang dapat diaudit."}'::jsonb),
(16,'# Bab 16 — Analisis Kasus Etika dan Hukum Ritel

## Capaian pembelajaran
- Menjelaskan konsep dan batas penerapannya secara tepat.
- Mengidentifikasi hak, risiko, dan pihak yang terdampak.
- Menganalisis kasus ritel menggunakan bukti dan aturan yang relevan.
- Menyusun keputusan, artefak kerja, dan indikator tindak lanjut.

## Konsep dan penerapan
Analisis kasus terpadu menggabungkan fakta, nilai, hak, kewajiban, aturan, dampak, dan tata kelola. Jangan memulai dengan kesimpulan; susun kronologi dan daftar bukti terlebih dahulu. Nilai alternatif dari kepatuhan, keselamatan, keadilan, biaya, kepercayaan, dan kemungkinan pemulihan. Rekomendasi harus menyebut tindakan segera, pemilik, tenggat, sumber daya, indikator, serta mekanisme pencegahan agar masalah tidak berulang.

## Studi kasus terapan
Kasus capstone: sebuah toko mengiklankan produk diskon, tetapi label harga tidak diperbarui; kasir memakai akun supervisor untuk void; pelanggan mengunggah keluhan beserta foto struk. Audit menemukan perubahan harga tidak memiliki persetujuan yang dapat ditelusuri.

## Studio praktik
Buat berkas investigasi berisi kronologi, peta stakeholder, bukti, aturan yang perlu diverifikasi, analisis akar masalah, opsi keputusan, rencana komunikasi, dan 30-day corrective action plan.

## Pembahasan acuan
Pisahkan penyelesaian pelanggan dari investigasi internal. Koreksi informasi dan transaksi sesuai ketentuan, amankan log, batasi akses akun, telusuri perubahan master harga, dan laporkan hasil terverifikasi. Jangan menyimpulkan kesalahan individu sebelum bukti cukup.

## Refleksi
Tuliskan fakta yang masih perlu diverifikasi, pihak yang harus dilibatkan, serta risiko apabila rekomendasi tidak dijalankan. Bedakan ketentuan hukum yang sudah diverifikasi dari asumsi; untuk keputusan operasional nyata, periksa sumber resmi terbaru dan eskalasikan persoalan di luar kewenangan.
','["Menjelaskan konsep utama pada bab 16 secara akurat.","Mengidentifikasi hak, kewajiban, risiko, dan stakeholder pada kasus yang relevan.","Mengevaluasi alternatif tindakan dengan bukti dan kriteria yang dapat dipertanggungjawabkan.","Menyusun artefak praktik serta indikator tindak lanjut."]'::jsonb,'[{"type":"analisis_kasus","answer":"Pisahkan penyelesaian pelanggan dari investigasi internal. Koreksi informasi dan transaksi sesuai ketentuan, amankan log, batasi akses akun, telusuri perubahan master harga, dan laporkan hasil terverifikasi. Jangan menyimpulkan kesalahan individu sebelum bukti cukup.","prompt":"Kasus capstone: sebuah toko mengiklankan produk diskon, tetapi label harga tidak diperbarui; kasir memakai akun supervisor untuk void; pelanggan mengunggah keluhan beserta foto struk. Audit menemukan perubahan harga tidak memiliki persetujuan yang dapat ditelusuri. Identifikasi fakta, hak pihak, risiko, dan tindakan yang patut.","explanation":"Jawaban dinilai dari pemisahan fakta dan asumsi, relevansi aturan, perlindungan pihak terdampak, dan alasan keputusan."},{"type":"studio_praktik","answer":"Pisahkan penyelesaian pelanggan dari investigasi internal. Koreksi informasi dan transaksi sesuai ketentuan, amankan log, batasi akses akun, telusuri perubahan master harga, dan laporkan hasil terverifikasi. Jangan menyimpulkan kesalahan individu sebelum bukti cukup.","prompt":"Buat berkas investigasi berisi kronologi, peta stakeholder, bukti, aturan yang perlu diverifikasi, analisis akar masalah, opsi keputusan, rencana komunikasi, dan 30-day corrective action plan.","explanation":"Artefak harus dapat dipakai petugas toko, memiliki pemilik proses, bukti, dan langkah eskalasi."},{"type":"refleksi_keputusan","answer":"Jawaban yang kuat menyatakan batas data, alternatif yang ditolak beserta alasannya, penanggung jawab, tenggat, dan indikator.","prompt":"Gunakan alur bab ini untuk menyusun keputusan tertulis. Sebutkan satu risiko yang belum terselesaikan dan cara memantaunya.","explanation":"Penilaian menekankan penalaran, keterlacakan, dan proporsionalitas tindakan."}]'::jsonb,'{"type":"process_flow","steps":["Susun kronologi dan bukti terverifikasi","Petakan hak serta aturan yang relevan","Analisis akar masalah dan pilihan tindakan","Tetapkan pemilik, tenggat, dan indikator","Uji kontrol baru dan laporkan hasil"],"title":"Alur praktik: Analisis Kasus Etika dan Hukum Ritel","caption":"Dari bukti dan hak stakeholder menuju keputusan ritel yang dapat diaudit."}'::jsonb)
)
update public.retail_course_chapters c
set content=s.content, learning_objectives=s.learning_objectives, exercises=s.exercises, visualization=s.visualization
from snapshot s join public.retail_knowledge_documents d on d.id=c.document_id
where d.title='Semester 2 — Kewarganegaraan' and d.content_kind='course_material' and c.chapter_number=s.chapter_number;
