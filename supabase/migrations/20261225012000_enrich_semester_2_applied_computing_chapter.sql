-- Enrich the Semester 2 applied-computing chapter without changing semantic audit status.
DO $$
DECLARE
  changed_rows integer;
BEGIN
  UPDATE public.retail_course_chapters
  SET
    learning_objectives = '[
      "Memetakan kebutuhan kerja ritel menjadi alur input, validasi, pemrosesan, keluaran, dan kontrol digital.",
      "Membuat spreadsheet operasional dengan tipe data, rumus, validasi, filter, dan pemeriksaan kesalahan yang dapat diaudit.",
      "Menilai kualitas informasi berdasarkan akurasi, kelengkapan, konsistensi, ketepatan waktu, dan relevansi.",
      "Memilih aplikasi kolaborasi dan format pertukaran data dengan mempertimbangkan akses, versi, privasi, dan pemulihan.",
      "Menyusun prototipe laporan sederhana yang dapat ditelusuri kembali ke sumber transaksi."
    ]'::jsonb,
    content = $lesson$
# Bab 13 — AI, Otomasi, dan Batas Penggunaan

## Capaian pembelajaran
Setelah mempelajari bab ini, mahasiswa mampu menerjemahkan pekerjaan administrasi ritel menjadi alur digital yang dapat diperiksa; mengolah data dengan spreadsheet secara benar; membedakan data mentah, informasi, dan keputusan; serta memilih alat digital dengan mempertimbangkan keamanan, kolaborasi, dan jejak perubahan.

## Konteks mata kuliah
Mata kuliah: Semester 2 — Komputer Terapan. Bab ini berfokus pada keterampilan menggunakan komputer untuk menyelesaikan pekerjaan nyata di toko dan kantor ritel. Kompetensi bukan sekadar mengetahui nama aplikasi, melainkan mampu membuat berkas kerja yang rapi, memeriksa hasil, menjelaskan rumus, dan menjaga agar informasi tidak rusak ketika dipindahkan atau dibagikan.

## 1. Mulai dari pekerjaan, bukan dari aplikasi
Sebelum membuka spreadsheet atau aplikasi presentasi, tuliskan pekerjaan yang hendak diselesaikan. Contoh pekerjaan: merekap penerimaan barang, memeriksa selisih kas, menyusun jadwal, membandingkan harga pemasok, atau membuat laporan penjualan harian. Untuk setiap pekerjaan, identifikasi lima unsur:
1. **Input** — dokumen atau data yang diterima, misalnya nomor bukti, SKU, tanggal, kuantitas, dan harga.
2. **Validasi** — pemeriksaan format, nilai wajib, duplikasi, rentang angka, dan hubungan antar kolom.
3. **Proses** — perhitungan, pengelompokan, pencocokan, atau persetujuan.
4. **Output** — daftar pengecualian, ringkasan, laporan, atau dokumen yang siap ditindaklanjuti.
5. **Kontrol** — pemilik proses, hak akses, versi, waktu pembaruan, dan bukti persetujuan.

Contoh penerimaan barang: petugas menerima surat jalan dan pesanan pembelian; mencocokkan pemasok, SKU, satuan, serta jumlah; mencatat barang diterima dan rusak secara terpisah; meminta pemeriksaan jika selisih melebihi toleransi; lalu menyimpan bukti penerimaan. Memasukkan angka ke komputer tanpa pemeriksaan sumber hanya memindahkan kesalahan kertas ke layar.

## 2. Struktur data spreadsheet yang dapat dipercaya
Satu baris sebaiknya mewakili satu kejadian atau satu objek yang konsisten. Dalam tabel penjualan, satu baris dapat mewakili satu item transaksi, dengan kolom: tanggal transaksi, nomor struk, cabang, SKU, kuantitas, harga satuan, diskon, pajak bila relevan, dan nilai bersih. Jangan menggabungkan beberapa SKU dalam satu sel atau menaruh subtotal di tengah data mentah karena hal itu menyulitkan filter dan analisis.

Gunakan satu jenis data per kolom. Tanggal disimpan sebagai tanggal, kuantitas sebagai angka, kode SKU sebagai teks agar nol di depan tidak hilang, dan status sebagai pilihan terstandar. Bedakan sel kosong, nol, dan tanda “tidak berlaku”: ketiganya memiliki arti berbeda. Buat kamus data yang menjelaskan nama kolom, definisi, tipe, satuan, sumber, aturan wajib, dan contoh nilai valid.

Hindari mengubah data sumber secara diam-diam. Simpan salinan sumber yang tidak diedit, lakukan pembersihan pada lembar kerja terpisah, dan catat aturan transformasi. Jika kode cabang berubah, gunakan tabel pemetaan dengan tanggal berlaku; jangan mengganti kode lama tanpa catatan karena laporan periode lalu dapat berubah makna.

## 3. Rumus dasar dan pemeriksaan hasil
Untuk nilai baris sederhana, nilai bersih sebelum pajak dapat dihitung sebagai:
**Nilai bersih = kuantitas × harga satuan − diskon.**
Rumus ini hanya benar bila diskon dinyatakan dalam rupiah per baris. Jika diskon berbentuk persentase, definisikan basis perhitungannya secara eksplisit. Jangan mencampur diskon per unit dengan diskon per transaksi.

Contoh: 12 unit dengan harga Rp8.500 dan diskon baris Rp6.000 menghasilkan 12 × 8.500 − 6.000 = Rp96.000. Periksa apakah kuantitas berupa bilangan bulat, harga tidak negatif, dan diskon tidak melebihi nilai kotor. Gunakan fungsi SUM untuk total, COUNTIF untuk menghitung status, dan SUMIF/SUMIFS untuk menjumlahkan nilai berdasarkan cabang, periode, atau kategori. Referensi absolut seperti $B$2 berguna ketika parameter tarif atau target dipakai oleh banyak rumus.

Rumus bukan bukti bahwa hasil benar. Uji sedikitnya tiga baris secara manual, bandingkan total dengan dokumen sumber, periksa baris kosong, dan pastikan filter tidak menyembunyikan transaksi. Waspadai angka yang tersimpan sebagai teks, pemisah desimal berbeda, tanggal yang dibaca sebagai format lain, serta pembulatan mata uang.

## 4. Validasi, rekonsiliasi, dan kualitas informasi
Periksa lima dimensi kualitas:
- **Akurasi:** angka cocok dengan bukti sumber.
- **Kelengkapan:** kolom wajib dan seluruh transaksi periode tersedia.
- **Konsistensi:** kode, satuan, dan definisi dipakai seragam.
- **Ketepatan waktu:** data masuk sebelum keputusan harus dibuat.
- **Relevansi:** laporan menjawab pertanyaan operasional, bukan sekadar menampilkan banyak angka.

Contoh rekonsiliasi kas: cocokkan saldo awal + penerimaan − pengeluaran dengan saldo akhir menurut catatan, lalu bandingkan dengan uang fisik dan mutasi bank. Selisih tidak boleh langsung “ditutup” dengan mengubah angka. Catat nominal, waktu, bukti, petugas, kemungkinan penyebab, dan pihak yang memeriksa. Koreksi dilakukan melalui catatan penyesuaian yang dapat ditelusuri.

Gunakan validasi data untuk membatasi pilihan status, mencegah kuantitas negatif, dan menandai nomor bukti duplikat. Terapkan format bersyarat untuk menyoroti pengecualian, bukan untuk menggantikan pemeriksaan. Lindungi formula dan lembar referensi dari perubahan tidak sengaja, tetapi jangan menganggap proteksi lembar sebagai pengganti kontrol akses akun.

## 5. Berkas, kolaborasi, dan keamanan
Nama berkas sebaiknya menyebut proses, periode, dan versi, misalnya `Rekap_Penerimaan_Cabang03_2026-12_v02.xlsx`. Hindari nama seperti “final-baru-fix-terakhir”. Tetapkan satu sumber resmi, pemilik, lokasi penyimpanan, aturan versi, dan masa retensi. Sebelum membagikan tautan, periksa apakah penerima hanya perlu melihat atau memang perlu mengedit.

Jangan menaruh kata sandi, token, data identitas pelanggan, atau informasi pembayaran sensitif dalam spreadsheet yang dibagikan luas. Gunakan data agregat atau samaran untuk latihan. Berikan akses minimum, cabut akses ketika tugas selesai, aktifkan autentikasi berlapis bila tersedia, dan hindari mengirim lampiran sensitif melalui kanal yang tidak disetujui organisasi. Salinan cadangan harus dapat dipulihkan; keberadaan file cadangan saja belum membuktikan proses pemulihan pernah diuji.

## 6. Menyajikan informasi untuk keputusan
Laporan yang baik dimulai dengan pertanyaan. Jika pertanyaannya “cabang mana yang mengalami selisih penerimaan?”, tampilkan jumlah dokumen, nilai selisih, tingkat penyelesaian, dan umur kasus per cabang. Jangan memakai diagram lingkaran untuk membandingkan banyak cabang dengan nilai yang berdekatan; tabel berurutan atau diagram batang lebih mudah dibaca. Cantumkan periode, satuan, definisi indikator, sumber, waktu pembaruan, dan batasan data.

Pisahkan fakta, interpretasi, dan rekomendasi. Fakta: tiga dokumen memiliki selisih kuantitas. Interpretasi: selisih terkonsentrasi pada satu pemasok. Rekomendasi: cocokkan satuan kemasan dan periksa bukti timbang sebelum penerimaan berikutnya. Dengan pemisahan ini, pembaca dapat menilai apakah kesimpulan didukung data.

## Studi kasus: rekap penerimaan yang tampak seimbang
Toko menerima tiga kiriman. Spreadsheet menunjukkan total 120 unit, sama dengan jumlah pada pesanan. Setelah pemeriksaan fisik, ditemukan 8 unit rusak dan 5 unit berasal dari SKU yang berbeda. Petugas sebelumnya menjumlahkan kuantitas tanpa memisahkan status barang dan tanpa mencocokkan SKU.

Tugas analis bukan mengganti total menjadi 107. Ia harus memisahkan kuantitas diterima sesuai SKU, kuantitas rusak, kuantitas salah kirim, dan kuantitas yang diterima untuk dijual. Catatan penerimaan harus tetap merujuk ke dokumen sumber dan menyimpan siapa yang menyetujui perlakuan atas barang bermasalah. Total kuantitas fisik, kuantitas layak jual, dan kuantitas sesuai pesanan merupakan tiga indikator berbeda.

## Praktikum terarah
1. Buat tabel penerimaan dengan kolom nomor bukti, tanggal, pemasok, SKU, satuan, jumlah pesanan, jumlah fisik, jumlah rusak, dan jumlah salah SKU.
2. Tambahkan validasi agar jumlah tidak negatif dan nomor bukti tidak kosong.
3. Hitung selisih fisik terhadap pesanan serta kuantitas layak jual; jelaskan definisi setiap rumus.
4. Buat ringkasan per pemasok dan cabang, lalu urutkan kasus berdasarkan nilai atau umur penyelesaian.
5. Buat lembar pengecualian yang mencatat bukti, penanggung jawab, status, keputusan, dan tanggal tindak lanjut.
6. Minta rekan memeriksa tiga baris sampel terhadap dokumen sumber dan catat koreksi.

## Latihan dan pembahasan
**Latihan 1.** Sebuah baris penerimaan mencatat 18 unit dipesan, 16 unit ditemukan secara fisik, 2 unit rusak, dan 1 unit salah SKU. Berapa unit yang layak dijual jika barang rusak dan salah SKU dipisahkan dari penerimaan layak jual?

**Pembahasan:** Jika 16 unit fisik terdiri atas 2 unit rusak dan 1 unit salah SKU, maka kuantitas layak jual adalah 16 − 2 − 1 = 13 unit. Selisih terhadap pesanan adalah 18 − 16 = 2 unit. Jangan menjumlahkan selisih pesanan dengan barang rusak karena keduanya menjelaskan jenis masalah berbeda.

**Latihan 2.** Harga satuan Rp8.500, kuantitas 12, dan diskon rupiah Rp6.000. Hitung nilai bersih dan sebutkan dua pemeriksaan yang perlu dilakukan.

**Pembahasan:** Nilai kotor 12 × Rp8.500 = Rp102.000; nilai bersih Rp102.000 − Rp6.000 = Rp96.000. Periksa apakah diskon memang diskon baris dalam rupiah dan apakah bukti transaksi menyetujui nilai tersebut. Pastikan kuantitas dan harga adalah angka, bukan teks.

**Latihan 3.** Tim mengirim spreadsheet pelanggan ke semua anggota grup agar cepat ditinjau. Apa risiko dan alternatifnya?

**Pembahasan:** Penyebaran data melebihi kebutuhan dapat membuka informasi pribadi dan memperbanyak salinan yang sulit dikendalikan. Bagikan ringkasan tersamarkan kepada peninjau umum, batasi akses detail kepada petugas berwenang, tetapkan masa akses, dan simpan bukti persetujuan.

**Latihan 4.** Total laporan berbeda dari dokumen sumber sebesar Rp25.000. Apakah analis boleh mengubah satu baris agar total sama?

**Pembahasan:** Tidak. Telusuri baris, filter, duplikasi, retur, pembulatan, dan periode. Koreksi hanya berdasarkan bukti, dengan catatan nilai lama, nilai baru, alasan, pelaksana, dan pemeriksa.

## Simulasi keputusan: audit berkas penerimaan
Mahasiswa berperan sebagai admin toko. Ubah status baris menjadi sesuai, kurang, rusak, atau salah SKU; periksa bagaimana perubahan status memengaruhi kuantitas layak jual dan daftar tindak lanjut. Pilih tindakan: menerima, menahan, atau meminta pemeriksaan ulang. Sistem latihan harus menampilkan alasan, bukti yang diperlukan, dan peran yang berwenang. Tidak ada tombol yang boleh mengubah catatan sumber tanpa jejak koreksi.

## Kriteria keberhasilan
- Struktur tabel memiliki satu makna per kolom dan definisi yang terdokumentasi.
- Rumus dapat dihitung ulang secara manual pada sampel.
- Barang rusak dan salah SKU tidak dihitung sebagai stok layak jual.
- Pengecualian mempunyai bukti, pemilik, status, dan tindak lanjut.
- Laporan mencantumkan periode, satuan, sumber, dan batasan.
- Data pribadi hanya dibagikan kepada pihak yang berwenang.

## Referensi belajar
Gunakan dokumentasi resmi spreadsheet yang dipakai di laboratorium, panduan keamanan informasi organisasi, serta buku literasi data dan sistem informasi. Untuk setiap tugas, cantumkan versi aplikasi, tanggal pengambilan data, dan dokumen sumber yang digunakan. Contoh angka pada bab ini adalah skenario latihan, bukan catatan transaksi perusahaan tertentu.
$lesson$,
    key_terms = '["alur kerja digital","kamus data","validasi data","rekonsiliasi","referensi absolut","SUMIFS","kualitas informasi","jejak audit","least privilege","pengecualian penerimaan","kuantitas layak jual"]'::jsonb,
    case_study = '{
      "title":"Rekap penerimaan yang tampak seimbang",
      "brief":"Spreadsheet menunjukkan 120 unit sesuai pesanan, tetapi pemeriksaan fisik menemukan barang rusak dan salah SKU. Mahasiswa harus memisahkan kuantitas fisik, layak jual, dan sesuai pesanan serta menjaga bukti koreksi.",
      "discussion_questions":[
        "Kolom dan definisi apa yang perlu dipisahkan agar angka tidak menyesatkan?",
        "Bagaimana menghitung kuantitas layak jual dan selisih pesanan?",
        "Bukti apa yang diperlukan sebelum koreksi disetujui?",
        "Siapa yang boleh melihat dan mengubah data pemasok atau pelanggan?"
      ]
    }'::jsonb,
    exercises = '[
      {"type":"analisis_data","prompt":"Pesanan 18 unit; fisik 16; rusak 2; salah SKU 1. Hitung unit layak jual dan selisih pesanan.","answer":"13 unit layak jual; selisih pesanan 2 unit.","explanation":"Kuantitas layak jual = 16 - 2 - 1 = 13. Selisih pesanan = 18 - 16 = 2. Kedua indikator tidak boleh digabung."},
      {"type":"perhitungan_spreadsheet","prompt":"Harga Rp8.500, kuantitas 12, diskon baris Rp6.000. Hitung nilai bersih.","answer":"Rp96.000.","explanation":"12 x 8.500 = 102.000; dikurangi diskon 6.000 menjadi 96.000. Pastikan diskon adalah nilai rupiah per baris."},
      {"type":"kontrol_akses","prompt":"Tentukan cara membagikan spreadsheet pelanggan kepada tim yang hanya perlu meninjau tren.","answer":"Bagikan ringkasan tersamarkan dan batasi akses detail kepada petugas berwenang.","explanation":"Minimalkan data, lingkup penerima, hak edit, dan masa akses; catat persetujuan serta pencabutan akses."},
      {"type":"audit","prompt":"Total laporan berbeda Rp25.000 dari sumber. Apa urutan pemeriksaan sebelum koreksi?","answer":"Periksa periode, filter, duplikasi, retur, pembulatan, dan bukti baris; koreksi dengan jejak audit.","explanation":"Angka tidak boleh diubah hanya agar total cocok. Simpan nilai awal, alasan, pelaksana, pemeriksa, dan bukti."}
    ]'::jsonb,
    simulation = '{
      "title":"Audit berkas penerimaan toko",
      "description":"Uji pengaruh status sesuai, kurang, rusak, dan salah SKU terhadap kuantitas layak jual dan daftar tindak lanjut.",
      "inputs":["Jumlah pesanan per SKU","Jumlah fisik hasil pemeriksaan","Jumlah rusak dan salah SKU","Bukti penerimaan dan peran pemeriksa"],
      "outputs":["Kuantitas layak jual","Selisih pesanan per SKU","Daftar pengecualian dengan pemilik dan status"],
      "decision_prompt":"Pilih menerima, menahan, atau meminta pemeriksaan ulang; jelaskan bukti dan otorisasi yang diperlukan.",
      "success_criteria":["Barang rusak dan salah SKU dipisahkan dari stok layak jual","Setiap selisih dapat ditelusuri ke bukti sumber","Koreksi memiliki pelaksana, pemeriksa, alasan, dan waktu"]
    }'::jsonb,
    visualization = '{
      "type":"process_flow",
      "title":"Alur kerja data penerimaan yang terkendali",
      "caption":"Ikuti bukti dari dokumen sumber sampai laporan; pisahkan validasi, koreksi, dan persetujuan.",
      "steps":[
        {"title":"Terima dokumen sumber","description":"Catat nomor pesanan, pemasok, tanggal, SKU, satuan, dan jumlah yang dipesan.","outcome":"Sumber dan periode data teridentifikasi."},
        {"title":"Input terstruktur","description":"Satu baris per SKU dan satu makna per kolom; simpan kode sebagai teks dan angka sebagai angka.","outcome":"Tabel siap difilter dan dihitung."},
        {"title":"Validasi fisik dan format","description":"Cocokkan jumlah fisik, barang rusak, salah SKU, duplikasi bukti, dan kolom wajib.","outcome":"Pengecualian terpisah dari barang layak jual."},
        {"title":"Rekonsiliasi dan review","description":"Hitung selisih, telusuri bukti, tetapkan pemilik, dan minta persetujuan atas koreksi.","outcome":"Keputusan dapat diaudit."},
        {"title":"Laporan dan tindak lanjut","description":"Ringkas hasil per cabang dan pemasok; tampilkan periode, satuan, sumber, dan status kasus.","outcome":"Manajer menerima informasi yang dapat ditindaklanjuti."}
      ]
    }'::jsonb,
    publication_status = 'review',
    updated_at = now()
  WHERE id IN (
    SELECT c.id
    FROM public.retail_course_chapters c
    JOIN public.retail_knowledge_documents d ON d.id = c.document_id
    WHERE d.title = 'Semester 2 — Komputer Terapan'
      AND c.chapter_number = 13
      AND c.title = 'AI, Otomasi, dan Batas Penggunaan'
  );
  GET DIAGNOSTICS changed_rows = ROW_COUNT;
  IF changed_rows <> 1 THEN
    RAISE EXCEPTION 'Expected to enrich exactly one Semester 2 chapter, updated % rows', changed_rows;
  END IF;
END $$;
