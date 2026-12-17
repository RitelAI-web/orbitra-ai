-- Targeted depth repair for the five shortest chapters in Akhlak dan Etika.
-- Does not alter publication/audit status. Existing cases, exercises and visuals are preserved.
with enrichment(chapter_number, body, lab_output) as (
  values
  (9, $body$
## Praktik lanjutan: audit fiskal dari sumber transaksi hingga setoran

Jangan mulai rekonsiliasi dengan mengubah angka agar laporan cocok. Tetapkan lebih dahulu periode, lokasi, jenis transaksi, dan definisi nilai yang dibandingkan. Pisahkan penjualan bruto, diskon, retur, pembatalan, dasar pengenaan, pungutan, serta jumlah yang benar-benar disetor. Dua laporan dapat berbeda karena cut-off waktu, transaksi tertunda, pemetaan kategori, atau pembulatan; selisih bukan otomatis bukti penggelapan.

**Contoh kerja.** POS mencatat Rp48.000.000 sedangkan rekap pusat Rp46.800.000. Buat jembatan rekonsiliasi per hari dan terminal: saldo awal, penjualan, retur, void, koreksi berotorisasi, dan saldo akhir. Selisih Rp1.200.000 tetap menjadi item terbuka sampai setiap komponen memiliki bukti. Jangan menganggap angka contoh sebagai tarif atau dasar pajak.

**Uji keputusan.** Jika selisih hanya muncul pada satu terminal setelah pergantian konfigurasi, periksa versi master, waktu sinkronisasi, akun pengubah, dan transaksi sebelum/sesudah perubahan. Jika tersebar pada banyak cabang, uji kemungkinan kesalahan pemetaan pusat. Perubahan tarif atau klasifikasi hanya dilakukan oleh pejabat berwenang setelah validasi sumber resmi dan uji pada lingkungan nonproduksi.

**Artefak mahasiswa:** matriks kewajiban per lokasi, rekonsiliasi berkolom nilai sumber dan bukti, daftar pengecualian, serta memo eskalasi. Cantumkan tanggal akses, nomor/versi peraturan resmi, periode berlaku, dan pihak yang memverifikasi. Ukur persentase transaksi yang cocok, umur selisih terbuka, ketepatan tenggat, dan jumlah perubahan konfigurasi tanpa persetujuan. Nilai keberhasilan bukan sekadar selisih nol, melainkan selisih yang dijelaskan dan dapat ditelusuri.
$body$, 'Buat rekonsiliasi jembatan POS–rekap–setoran dan daftar pengecualian dengan pemilik serta bukti.'),
  (10, $body$
## Praktik lanjutan: menjaga independensi keputusan komersial

Persaingan sehat menuntut keputusan harga, promosi, wilayah layanan, dan pemasok dibuat secara mandiri. Bedakan tiga hal: perilaku yang terlihat mirip, komunikasi antarpesaing, dan bukti koordinasi. Harga dua toko yang sama belum cukup untuk menyimpulkan adanya kesepakatan; kesamaan dapat berasal dari biaya, pemasok, atau kondisi pasar yang serupa. Sebaliknya, percakapan informal tentang harga mendatang atau pembagian pelanggan dapat menciptakan risiko serius meskipun tidak ada kontrak tertulis.

**Protokol saat menerima ajakan koordinasi:** jangan menyetujui, mengusulkan angka bersama, atau membagikan rencana sensitif; hentikan pembahasan secara sopan; simpan konteks komunikasi sesuai kebijakan; laporkan melalui kanal compliance; dan minta arahan sebelum merespons lebih lanjut. Jangan menghapus pesan atau melakukan penyelidikan sendiri yang melampaui kewenangan.

**Contoh analisis promosi.** Klaim “termurah di kota” harus mempunyai definisi pesaing, wilayah, tanggal observasi, SKU yang benar-benar sebanding, kondisi promosi, serta bukti harga. Perbandingan yang tidak setara—ukuran kemasan, periode, atau syarat berbeda—dapat menyesatkan pelanggan. Data publik dicatat sumber dan tanggalnya; data rahasia pesaing tidak boleh diperoleh melalui akses tanpa hak.

**Artefak mahasiswa:** memo keputusan harga independen, daftar sumber data yang sah, bukti pemeriksaan klaim promosi, dan catatan eskalasi. Uji setiap rekomendasi dengan pertanyaan: siapa yang memutuskan, data apa yang digunakan, apakah komunikasi dengan pesaing terjadi, siapa yang menyetujui, dan apakah pelanggan memperoleh informasi yang jelas. Indikator kontrol meliputi persentase klaim yang memiliki bukti pembanding, pelatihan staf, serta tindak lanjut laporan compliance—bukan target jumlah laporan yang ditekan.
$body$, 'Susun memo keputusan harga mandiri, bukti pembanding promosi, dan catatan eskalasi komunikasi berisiko.'),
  (11, $body$
## Praktik lanjutan: minimisasi data dan respons insiden

Terapkan prinsip purpose limitation dan data minimization pada setiap permintaan data. Sebelum mengekspor data loyalitas, jawab lima pertanyaan: tujuan spesifik apa yang hendak dicapai; elemen data minimum apa yang diperlukan; siapa penerima dan dasar aksesnya; berapa lama data diperlukan; serta bagaimana penghapusan dan pembuktiannya dilakukan. Jika analisis cukup memakai jumlah transaksi per cabang dan kelompok usia agregat, nama, nomor telepon, alamat, dan identitas transaksi individual tidak perlu ikut diekspor.

**Contoh kerja.** File pelanggan terkirim ke grup yang salah. Petugas pertama tidak boleh meneruskan file untuk meminta bantuan. Hentikan akses melalui kanal resmi, catat waktu dan penerima, amankan log, laporkan kepada incident owner, dan jangan menghapus bukti. Tim berwenang menilai jenis data, jumlah subjek, kemungkinan unduhan lanjutan, risiko, kewajiban pemberitahuan, dan tenggat berdasarkan aturan yang berlaku. Jangan menjanjikan bahwa insiden “aman” sebelum penilaian selesai.

**Kontrol pencegahan:** role-based access, akun individual, MFA, ekspor dengan persetujuan, masking untuk lingkungan uji, tautan berbatas waktu, DLP bila tersedia, serta review akses berkala. Uji pemulihan backup dan pencabutan akses; kebijakan tertulis tanpa pengujian tidak membuktikan kontrol berjalan.

**Artefak mahasiswa:** data-flow map, register tujuan-retensi-penerima, matriks akses, kronologi insiden, dan rencana perbaikan. KPI yang relevan antara lain jumlah ekspor tanpa persetujuan, waktu containment, cakupan akun yang ditinjau, dan persentase permintaan penghapusan yang selesai dengan bukti. Gunakan data sintetis saat latihan; jangan memasukkan data pelanggan nyata ke tugas.
$body$, 'Buat data-flow map, matriks akses minimum, kronologi insiden sintetis, dan rencana containment.'),
  (12, $body$
## Praktik lanjutan: kendali produk tidak aman dari rak hingga pelanggan

Keamanan produk adalah rangkaian kontrol, bukan inspeksi visual sesaat. Saat barang datang, cocokkan SKU, pemasok, batch/lot, jumlah, kondisi segel, tanggal, suhu bila relevan, dan dokumen kategori. Saat penyimpanan, jaga segregasi serta kondisi yang disyaratkan. Saat display, pastikan label dan peringatan terbaca serta tidak tertutup materi promosi. Saat ada sinyal masalah, hentikan penjualan sesuai prosedur, pindahkan ke area karantina, dan cegah barang kembali ke rak tanpa otorisasi pelepasan.

**Contoh kerja.** Dua kemasan makanan memiliki segel rusak dan satu pelanggan mengeluhkan informasi alergen. Jangan menyimpulkan seluruh batch berbahaya, tetapi jangan menjual sisa stok sambil menunggu. Catat lot, jumlah diterima, terjual, tersisa, dan lokasi; simpan foto serta sampel sesuai prosedur; eskalasi ke quality/compliance; dan gunakan instruksi resmi untuk menentukan cakupan tindakan. Komunikasi kepada pelanggan harus disetujui pihak berwenang dan menggunakan data minimum yang sah.

**Traceability drill:** telusuri satu lot dari dokumen penerimaan ke lokasi rak, perpindahan gudang, transaksi, retur, karantina, dan pengembalian pemasok. Setiap perpindahan memiliki waktu, jumlah, pelaksana, dan referensi bukti. Rekonsiliasi harus memenuhi persamaan unit diterima = unit terjual + unit tersedia + unit dikarantina + unit dikembalikan/ditangani, dengan penjelasan untuk setiap selisih.

**Artefak mahasiswa:** kartu karantina, ledger lot, checklist label per kategori, dan laporan penutupan. Ukur waktu menghentikan penjualan, persentase unit terlacak, selisih rekonsiliasi, serta kepatuhan kondisi penyimpanan.
$body$, 'Buat ledger lot end-to-end dan rekonsiliasi seluruh unit diterima, terjual, tersedia, dikarantina, serta dikembalikan.'),
  (15, $body$
## Praktik lanjutan: mengubah temuan menjadi kontrol yang terbukti efektif

Audit yang baik membedakan desain kontrol, implementasi, dan efektivitas operasi. SOP yang ditandatangani hanya membuktikan dokumen tersedia. Untuk menyimpulkan kontrol berjalan, auditor perlu melihat bukti pada periode yang diuji, menguji sampel yang dapat ditelusuri, memeriksa pengecualian, dan memastikan tindakan korektif menurunkan risiko. Tetapkan populasi, unit sampel, kriteria, periode, serta metode pemilihan sebelum menarik kesimpulan.

**Contoh kerja.** Dari 27 diskon manual, kelompokkan menurut cabang, pengguna, nilai, alasan, waktu, dan otorisasi. Uji seluruh transaksi bernilai/risiko tinggi dan sampel terpilih dari kelompok lain. Cocokkan log POS dengan tiket persetujuan, bukti promosi, struk, dan jurnal. Jangan menyebut penyalahgunaan tanpa bukti niat; tulis kondisi faktual dan batas pemeriksaan.

**Format temuan:** kriteria yang berlaku; kondisi teramati; sebab yang telah didukung bukti atau masih berupa hipotesis; dampak/risiko; rekomendasi; pemilik; tenggat; serta bukti yang akan diuji ulang. Prioritaskan temuan berdasarkan dampak pelanggan, potensi kerugian, frekuensi, dan kelemahan kontrol. Jangan memakai jumlah temuan sebagai ukuran kinerja auditor.

**Retest:** pilih transaksi baru setelah tanggal implementasi, periksa konfigurasi akses, otorisasi, jejak perubahan, dan penanganan pengecualian. Jika sampel gagal, perluas pengujian dan buka kembali tindakan korektif. Tutup hanya setelah kriteria keberhasilan yang disepakati terbukti.

**Artefak mahasiswa:** audit program, sampling rationale, kertas kerja, lembar temuan, CAPA register, dan retest memo. KPI: temuan berulang, overdue action, tingkat pengecualian pada sampel retest, dan waktu penyelesaian—selalu disertai definisi denominator.
$body$, 'Serahkan audit program, alasan sampling, lembar temuan, CAPA register, dan memo retest berbasis sampel baru.')
)
update public.retail_course_chapters c
set content = c.content || E'\n\n' || e.body,
    simulation = jsonb_set(
      jsonb_set(
        coalesce(c.simulation,'{}'::jsonb),
        '{description}',
        to_jsonb(coalesce(c.simulation->>'description','') || E'\n\nPraktikum lanjutan: ' || e.lab_output),
        true
      ),
      '{outputs}',
      coalesce(c.simulation->'outputs','[]'::jsonb) || jsonb_build_array(e.lab_output),
      true
    ),
    updated_at = now()
from enrichment e
where c.document_id = '0e0f98c6-b598-4c72-add5-a524e0594723'
  and c.chapter_number = e.chapter_number;
