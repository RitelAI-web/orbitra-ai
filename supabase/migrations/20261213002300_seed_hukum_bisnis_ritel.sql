-- ORBITRA reviewed teaching draft: Hukum Bisnis Ritel, Semester 3.
-- Instructor / legal-accounting expert review required before publication.
update public.retail_course_chapters c set content=v.content,key_terms=v.key_terms,case_study=v.case_study,exercises=v.exercises,simulation=v.simulation,publication_status='review',updated_at=now() from (values
(1, $lesson$# Landasan hukum dan etika usaha ritel

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Usaha ritel beroperasi dalam kerangka hukum perdata, perdagangan, perlindungan konsumen, ketenagakerjaan, perpajakan, perizinan, persaingan, lingkungan, dan perlindungan data. Etika bisnis melengkapi kepatuhan melalui kejujuran, tanggung jawab, keadilan, transparansi, dan penghormatan terhadap hak pihak lain.

Bedakan kewajiban hukum, standar industri, kebijakan internal, dan keputusan etis. Satu perbuatan dapat menimbulkan risiko kontraktual, administratif, perdata, atau pidana bergantung fakta dan aturan yang berlaku. Verifikasi versi peraturan, status keberlakuan, dan konteks penerapannya dari sumber resmi.

## Studi kasus
Toko membuat klaim produk yang tidak dapat dibuktikan. Petakan risiko hukum dan etika.

## Praktikum
Buat peta kepatuhan hukum untuk satu toko ritel.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["kepatuhan","konsumen","kontrak","risiko hukum","tata kelola"]'::jsonb, '{"title":"Landasan hukum dan etika usaha ritel","brief":"Toko membuat klaim produk yang tidak dapat dibuktikan. Petakan risiko hukum dan etika.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Toko membuat klaim produk yang tidak dapat dibuktikan. Petakan risiko hukum dan etika."},{"type":"praktikum","prompt":"Buat peta kepatuhan hukum untuk satu toko ritel."}]'::jsonb, '{"title":"Lab kepatuhan bisnis ritel","description":"Buat peta kepatuhan hukum untuk satu toko ritel.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(2, $lesson$# Bentuk badan usaha dan tanggung jawab pemilik

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Pemilihan bentuk usaha memengaruhi pendirian, kewenangan, tanggung jawab, tata kelola, pajak, dan akses pembiayaan. Bentuk seperti usaha perseorangan, persekutuan, koperasi, dan perseroan memiliki karakteristik berbeda. Pemisahan harta dan tanggung jawab perlu dipahami sesuai bentuk hukum yang dipilih.

Keputusan harus mempertimbangkan skala, jumlah pemilik, kebutuhan modal, risiko, dan rencana ekspansi. Jangan menganggap semua bentuk usaha memberi perlindungan tanggung jawab yang sama. Dokumen pendirian, kewenangan penandatangan, dan pencatatan perubahan perlu dijaga.

## Studi kasus
Dua pendiri toko ingin membuka cabang dan menerima investor. Bandingkan pertimbangan bentuk usaha.

## Praktikum
Buat matriks pemilihan bentuk badan usaha berdasarkan skenario.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["kepatuhan","konsumen","kontrak","risiko hukum","tata kelola"]'::jsonb, '{"title":"Bentuk badan usaha dan tanggung jawab pemilik","brief":"Dua pendiri toko ingin membuka cabang dan menerima investor. Bandingkan pertimbangan bentuk usaha.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Dua pendiri toko ingin membuka cabang dan menerima investor. Bandingkan pertimbangan bentuk usaha."},{"type":"praktikum","prompt":"Buat matriks pemilihan bentuk badan usaha berdasarkan skenario."}]'::jsonb, '{"title":"Lab kepatuhan bisnis ritel","description":"Buat matriks pemilihan bentuk badan usaha berdasarkan skenario.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(3, $lesson$# Perizinan berusaha dan OSS berbasis risiko

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Perizinan berusaha di Indonesia menggunakan pendekatan berbasis risiko melalui sistem OSS sesuai ketentuan yang berlaku. Persyaratan dapat berbeda menurut kegiatan usaha, skala, lokasi, tingkat risiko, dan persyaratan sektoral. NIB dan perizinan/sertifikat standar atau izin terkait harus dipahami sesuai klasifikasi kegiatan.

Jangan menebak kode KBLI atau menganggap satu dokumen cukup untuk semua aktivitas. Periksa kesesuaian kegiatan nyata, lokasi, tata ruang, dan persyaratan tambahan melalui OSS serta instansi resmi. Simpan bukti penerbitan dan tanggal pemenuhan kewajiban.

## Studi kasus
Toko menjual makanan olahan dan kosmetik di kanal daring. Susun daftar hal yang harus diverifikasi sebelum beroperasi.

## Praktikum
Buat checklist due diligence perizinan dengan sumber OSS dan instansi sektoral.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["kepatuhan","konsumen","kontrak","risiko hukum","tata kelola"]'::jsonb, '{"title":"Perizinan berusaha dan OSS berbasis risiko","brief":"Toko menjual makanan olahan dan kosmetik di kanal daring. Susun daftar hal yang harus diverifikasi sebelum beroperasi.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Toko menjual makanan olahan dan kosmetik di kanal daring. Susun daftar hal yang harus diverifikasi sebelum beroperasi."},{"type":"praktikum","prompt":"Buat checklist due diligence perizinan dengan sumber OSS dan instansi sektoral."}]'::jsonb, '{"title":"Lab kepatuhan bisnis ritel","description":"Buat checklist due diligence perizinan dengan sumber OSS dan instansi sektoral.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(4, $lesson$# Hak dan kewajiban pelaku usaha

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Pelaku usaha memiliki kewajiban menyediakan informasi yang benar, menjaga mutu dan keamanan barang/jasa, melayani konsumen secara patut, serta memenuhi ketentuan yang berlaku. Hak pelaku usaha juga perlu dipahami, termasuk menerima pembayaran dan memperoleh perlindungan hukum ketika menjalankan usaha secara sah.

Kebijakan toko tidak boleh menghapus hak konsumen yang diberikan undang-undang. Syarat layanan harus jelas dan tidak menyesatkan. Dokumentasikan prosedur komplain, penarikan produk, pengembalian, dan komunikasi pelanggan.

## Studi kasus
Kebijakan toko menyatakan semua barang tidak dapat dikembalikan dalam kondisi apa pun. Evaluasi risiko dan susun kebijakan yang lebih tepat.

## Praktikum
Buat daftar hak dan kewajiban pelaku usaha untuk proses penjualan.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["kepatuhan","konsumen","kontrak","risiko hukum","tata kelola"]'::jsonb, '{"title":"Hak dan kewajiban pelaku usaha","brief":"Kebijakan toko menyatakan semua barang tidak dapat dikembalikan dalam kondisi apa pun. Evaluasi risiko dan susun kebijakan yang lebih tepat.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Kebijakan toko menyatakan semua barang tidak dapat dikembalikan dalam kondisi apa pun. Evaluasi risiko dan susun kebijakan yang lebih tepat."},{"type":"praktikum","prompt":"Buat daftar hak dan kewajiban pelaku usaha untuk proses penjualan."}]'::jsonb, '{"title":"Lab kepatuhan bisnis ritel","description":"Buat daftar hak dan kewajiban pelaku usaha untuk proses penjualan.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(5, $lesson$# Perlindungan konsumen dan informasi produk

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Perlindungan konsumen menuntut informasi yang benar, jelas, dan jujur mengenai kondisi, harga, manfaat, risiko, serta cara penggunaan produk. Informasi yang menyesatkan, klaim berlebihan, atau penghilangan fakta penting dapat merugikan konsumen dan menimbulkan tanggung jawab hukum.

Periksa label, komposisi, ukuran, tanggal kedaluwarsa, petunjuk, garansi, dan klaim khusus sesuai kategori produk. Produk tertentu memiliki aturan sektoral tambahan. Prosedur penarikan produk harus dapat mengidentifikasi lot, pemasok, pelanggan terdampak, dan tindakan korektif.

## Studi kasus
Label promosi menyembunyikan batasan penting. Rancang pemeriksaan informasi sebelum produk dipasarkan.

## Praktikum
Audit label dan halaman produk menggunakan checklist informasi konsumen.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["kepatuhan","konsumen","kontrak","risiko hukum","tata kelola"]'::jsonb, '{"title":"Perlindungan konsumen dan informasi produk","brief":"Label promosi menyembunyikan batasan penting. Rancang pemeriksaan informasi sebelum produk dipasarkan.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Label promosi menyembunyikan batasan penting. Rancang pemeriksaan informasi sebelum produk dipasarkan."},{"type":"praktikum","prompt":"Audit label dan halaman produk menggunakan checklist informasi konsumen."}]'::jsonb, '{"title":"Lab kepatuhan bisnis ritel","description":"Audit label dan halaman produk menggunakan checklist informasi konsumen.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(6, $lesson$# Kontrak pemasok dan perjanjian komersial

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Kontrak pemasok mengatur identitas pihak, objek, spesifikasi, harga, kuantitas, pengiriman, penerimaan, pembayaran, mutu, retur, garansi, kerahasiaan, penghentian, dan penyelesaian sengketa. Klausul harus jelas dan selaras dengan proses operasional. Periksa kewenangan pihak yang menandatangani.

Simpan versi final, lampiran, perubahan, bukti pengiriman, dan komunikasi penting. Jangan mengandalkan janji lisan untuk kewajiban material tanpa dokumentasi. Klausul standar perlu ditinjau sesuai risiko dan hukum yang berlaku.

## Studi kasus
Barang datang tidak sesuai spesifikasi dan kontrak tidak mengatur prosedur klaim. Identifikasi kekurangan klausul.

## Praktikum
Buat checklist review kontrak pemasok dan daftar bukti pelaksanaan.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["kepatuhan","konsumen","kontrak","risiko hukum","tata kelola"]'::jsonb, '{"title":"Kontrak pemasok dan perjanjian komersial","brief":"Barang datang tidak sesuai spesifikasi dan kontrak tidak mengatur prosedur klaim. Identifikasi kekurangan klausul.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Barang datang tidak sesuai spesifikasi dan kontrak tidak mengatur prosedur klaim. Identifikasi kekurangan klausul."},{"type":"praktikum","prompt":"Buat checklist review kontrak pemasok dan daftar bukti pelaksanaan."}]'::jsonb, '{"title":"Lab kepatuhan bisnis ritel","description":"Buat checklist review kontrak pemasok dan daftar bukti pelaksanaan.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(7, $lesson$# Transaksi elektronik dan perdagangan melalui sistem elektronik

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Penjualan online melibatkan informasi penawaran, identitas pelaku usaha, pesanan, pembayaran, bukti elektronik, pengiriman, layanan, dan penyelesaian komplain. Sistem perlu menampilkan syarat transaksi secara jelas dan menyimpan catatan yang relevan. Periksa aturan perdagangan elektronik dan perlindungan konsumen yang berlaku.

Pastikan informasi harga, stok, ongkir, estimasi pengiriman, pembatalan, dan pengembalian tidak menyesatkan. Bukti elektronik perlu dijaga integritas dan aksesnya. Penggunaan platform pihak ketiga tidak otomatis menghapus tanggung jawab penjual atas kewajiban yang melekat padanya.

## Studi kasus
Pelanggan menyatakan harga checkout berbeda dari halaman produk. Susun proses penelusuran bukti elektronik.

## Praktikum
Buat alur kepatuhan transaksi e-commerce dari penawaran sampai komplain.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["kepatuhan","konsumen","kontrak","risiko hukum","tata kelola"]'::jsonb, '{"title":"Transaksi elektronik dan perdagangan melalui sistem elektronik","brief":"Pelanggan menyatakan harga checkout berbeda dari halaman produk. Susun proses penelusuran bukti elektronik.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pelanggan menyatakan harga checkout berbeda dari halaman produk. Susun proses penelusuran bukti elektronik."},{"type":"praktikum","prompt":"Buat alur kepatuhan transaksi e-commerce dari penawaran sampai komplain."}]'::jsonb, '{"title":"Lab kepatuhan bisnis ritel","description":"Buat alur kepatuhan transaksi e-commerce dari penawaran sampai komplain.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(8, $lesson$# Ketenagakerjaan dan keselamatan kerja ritel

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Hubungan kerja mencakup hak dan kewajiban, perjanjian kerja, waktu kerja, istirahat, upah, cuti, keselamatan, dan penyelesaian perselisihan. Pengusaha harus memahami ketentuan sesuai status pekerja dan karakter kegiatan. Jadwal shift, lembur, dan target tidak boleh mengabaikan aturan atau keselamatan.

Simpan dokumen kerja secara aman dan batasi akses data personal. Kebijakan internal harus ditinjau terhadap aturan resmi terbaru. Untuk kasus konkret seperti pemutusan hubungan kerja, upah, atau perselisihan, diperlukan pemeriksaan fakta dan nasihat profesional yang berwenang.

## Studi kasus
Jadwal shift melewati batas istirahat yang berlaku. Buat daftar pemeriksaan dan eskalasi.

## Praktikum
Buat checklist audit administrasi ketenagakerjaan toko.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["kepatuhan","konsumen","kontrak","risiko hukum","tata kelola"]'::jsonb, '{"title":"Ketenagakerjaan dan keselamatan kerja ritel","brief":"Jadwal shift melewati batas istirahat yang berlaku. Buat daftar pemeriksaan dan eskalasi.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Jadwal shift melewati batas istirahat yang berlaku. Buat daftar pemeriksaan dan eskalasi."},{"type":"praktikum","prompt":"Buat checklist audit administrasi ketenagakerjaan toko."}]'::jsonb, '{"title":"Lab kepatuhan bisnis ritel","description":"Buat checklist audit administrasi ketenagakerjaan toko.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(9, $lesson$# Pajak, retribusi, dan dokumentasi transaksi

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Kewajiban pajak bergantung pada bentuk usaha, omzet, jenis transaksi, status perpajakan, dan aturan yang berlaku. Toko perlu memahami pencatatan omzet, faktur atau bukti pungut yang relevan, pajak atas transaksi, pemotongan, dan pelaporan sesuai kondisi. Jangan menerapkan tarif atau skema tanpa memeriksa aturan terkini.

Rekonsiliasi data POS, pembukuan, pembayaran, dan pelaporan. Simpan dokumen sesuai masa retensi yang diwajibkan. Periksa sumber resmi Direktorat Jenderal Pajak dan konsultasikan kasus khusus kepada tenaga pajak yang kompeten.

## Studi kasus
Data omzet POS berbeda dari pembukuan pajak. Rancang rekonsiliasi dan bukti audit.

## Praktikum
Buat daftar dokumen pajak dan rekonsiliasi penjualan bulanan.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["kepatuhan","konsumen","kontrak","risiko hukum","tata kelola"]'::jsonb, '{"title":"Pajak, retribusi, dan dokumentasi transaksi","brief":"Data omzet POS berbeda dari pembukuan pajak. Rancang rekonsiliasi dan bukti audit.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Data omzet POS berbeda dari pembukuan pajak. Rancang rekonsiliasi dan bukti audit."},{"type":"praktikum","prompt":"Buat daftar dokumen pajak dan rekonsiliasi penjualan bulanan."}]'::jsonb, '{"title":"Lab kepatuhan bisnis ritel","description":"Buat daftar dokumen pajak dan rekonsiliasi penjualan bulanan.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(10, $lesson$# Persaingan usaha dan hubungan dengan pemasok

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Persaingan usaha yang sehat mendorong efisiensi dan pilihan konsumen. Praktik yang berisiko antara lain persekongkolan, pembagian pasar, pengaturan harga, penyalahgunaan posisi dominan, atau pembatasan persaingan sesuai ketentuan. Perjanjian dengan pesaing atau pemasok perlu dinilai berdasarkan substansi dan dampaknya.

Hindari berbagi informasi sensitif harga atau strategi dengan pesaing. Kebijakan harga dan promosi harus disusun secara independen dan terdokumentasi. Isu persaingan memerlukan analisis hukum khusus; jangan menyimpulkan pelanggaran hanya dari kemiripan harga.

## Studi kasus
Pemasok meminta beberapa toko pesaing menyepakati harga minimum. Identifikasi risiko dan tindakan aman.

## Praktikum
Buat skenario pelatihan antipersaingan untuk tim pembelian.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["kepatuhan","konsumen","kontrak","risiko hukum","tata kelola"]'::jsonb, '{"title":"Persaingan usaha dan hubungan dengan pemasok","brief":"Pemasok meminta beberapa toko pesaing menyepakati harga minimum. Identifikasi risiko dan tindakan aman.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pemasok meminta beberapa toko pesaing menyepakati harga minimum. Identifikasi risiko dan tindakan aman."},{"type":"praktikum","prompt":"Buat skenario pelatihan antipersaingan untuk tim pembelian."}]'::jsonb, '{"title":"Lab kepatuhan bisnis ritel","description":"Buat skenario pelatihan antipersaingan untuk tim pembelian.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(11, $lesson$# Privasi data pelanggan dan keamanan informasi

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Data pelanggan seperti identitas, kontak, riwayat transaksi, dan preferensi harus diproses berdasarkan tujuan dan dasar yang sah, transparan, serta aman. Prinsip penting mencakup minimisasi, akurasi, pembatasan akses, retensi, pemenuhan hak subjek data, dan penanganan insiden. UU Perlindungan Data Pribadi menjadi rujukan utama Indonesia, dengan aturan pelaksana dan konteks penerapan yang perlu diperiksa.

Vendor CRM, marketplace, dan penyedia pembayaran perlu dievaluasi. Jangan mengekspor database ke perangkat pribadi atau membagikan data untuk tujuan baru tanpa pemeriksaan yang diperlukan. Buat prosedur akses, koreksi, penghapusan, dan respons kebocoran.

## Studi kasus
Staf mengirim daftar nomor pelanggan ke grup pribadi untuk promosi. Buat respons dan kontrol.

## Praktikum
Buat inventaris pemrosesan data pelanggan dan matriks akses berbasis peran.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["kepatuhan","konsumen","kontrak","risiko hukum","tata kelola"]'::jsonb, '{"title":"Privasi data pelanggan dan keamanan informasi","brief":"Staf mengirim daftar nomor pelanggan ke grup pribadi untuk promosi. Buat respons dan kontrol.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Staf mengirim daftar nomor pelanggan ke grup pribadi untuk promosi. Buat respons dan kontrol."},{"type":"praktikum","prompt":"Buat inventaris pemrosesan data pelanggan dan matriks akses berbasis peran."}]'::jsonb, '{"title":"Lab kepatuhan bisnis ritel","description":"Buat inventaris pemrosesan data pelanggan dan matriks akses berbasis peran.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(12, $lesson$# Merek, hak cipta, dan kekayaan intelektual

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Merek, hak cipta, desain industri, paten, dan rahasia dagang memiliki objek serta perlindungan yang berbeda. Ritel menggunakan aset intelektual pada nama toko, logo, foto, musik, materi promosi, desain kemasan, perangkat lunak, dan konten digital.

Pastikan izin penggunaan aset pihak ketiga, simpan bukti lisensi, dan lakukan pemeriksaan merek sebelum memakai nama atau logo. Jangan menganggap gambar yang ditemukan di internet bebas digunakan. Periksa basis data dan panduan resmi Direktorat Jenderal Kekayaan Intelektual.

## Studi kasus
Materi promosi memakai foto dari internet tanpa izin. Susun langkah mitigasi dan pencegahan.

## Praktikum
Buat checklist hak penggunaan foto, musik, merek, dan konten.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["kepatuhan","konsumen","kontrak","risiko hukum","tata kelola"]'::jsonb, '{"title":"Merek, hak cipta, dan kekayaan intelektual","brief":"Materi promosi memakai foto dari internet tanpa izin. Susun langkah mitigasi dan pencegahan.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Materi promosi memakai foto dari internet tanpa izin. Susun langkah mitigasi dan pencegahan."},{"type":"praktikum","prompt":"Buat checklist hak penggunaan foto, musik, merek, dan konten."}]'::jsonb, '{"title":"Lab kepatuhan bisnis ritel","description":"Buat checklist hak penggunaan foto, musik, merek, dan konten.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(13, $lesson$# Produk aman, standar, label, dan penarikan

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Produk ritel dapat tunduk pada standar mutu, keamanan, label, sertifikasi, dan ketentuan sektoral. Persyaratan berbeda antara pangan, kosmetik, obat, elektronik, mainan, dan barang lainnya. Pengecer perlu memastikan pemasok, dokumen, label, dan prosedur penyimpanan sesuai kewajiban.

Jika ditemukan produk berbahaya atau tidak sesuai, lakukan isolasi stok, hentikan penjualan bila diperlukan, telusuri lot, beri informasi yang tepat, dan koordinasikan tindakan dengan pemasok serta otoritas. Catat keputusan dan bukti agar tindakan dapat ditelusuri.

## Studi kasus
Produk dengan nomor lot tertentu ditarik pemasok. Rancang prosedur traceability dan komunikasi.

## Praktikum
Buat simulasi penarikan produk dari rak sampai pelanggan.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["kepatuhan","konsumen","kontrak","risiko hukum","tata kelola"]'::jsonb, '{"title":"Produk aman, standar, label, dan penarikan","brief":"Produk dengan nomor lot tertentu ditarik pemasok. Rancang prosedur traceability dan komunikasi.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Produk dengan nomor lot tertentu ditarik pemasok. Rancang prosedur traceability dan komunikasi."},{"type":"praktikum","prompt":"Buat simulasi penarikan produk dari rak sampai pelanggan."}]'::jsonb, '{"title":"Lab kepatuhan bisnis ritel","description":"Buat simulasi penarikan produk dari rak sampai pelanggan.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(14, $lesson$# Lingkungan, limbah, dan tanggung jawab sosial

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Operasi ritel menghasilkan kemasan, limbah makanan, limbah elektronik, bahan berbahaya tertentu, konsumsi energi, dan emisi transportasi. Kewajiban lingkungan bergantung pada kegiatan, lokasi, skala, dan aturan. Praktik tanggung jawab sosial harus terukur, tidak sekadar klaim pemasaran.

Terapkan pemilahan, pengurangan limbah, pengelolaan pihak ketiga, efisiensi energi, dan bukti pengangkutan sesuai ketentuan. Klaim ramah lingkungan harus dapat dibuktikan. Periksa perizinan dan tanggung jawab pengelolaan limbah pada sumber resmi.

## Studi kasus
Toko mengklaim “100% hijau” tetapi belum mengukur dampaknya. Perbaiki klaim dan program.

## Praktikum
Buat audit limbah dan rencana pengurangan dampak operasional.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["kepatuhan","konsumen","kontrak","risiko hukum","tata kelola"]'::jsonb, '{"title":"Lingkungan, limbah, dan tanggung jawab sosial","brief":"Toko mengklaim “100% hijau” tetapi belum mengukur dampaknya. Perbaiki klaim dan program.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Toko mengklaim “100% hijau” tetapi belum mengukur dampaknya. Perbaiki klaim dan program."},{"type":"praktikum","prompt":"Buat audit limbah dan rencana pengurangan dampak operasional."}]'::jsonb, '{"title":"Lab kepatuhan bisnis ritel","description":"Buat audit limbah dan rencana pengurangan dampak operasional.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(15, $lesson$# Pengaduan, sengketa, dan penyelesaian masalah

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Pengaduan konsumen perlu dicatat, diverifikasi, diklasifikasikan, dan ditangani dalam batas kewenangan serta ketentuan. Bukti dapat berupa struk, foto, nomor pesanan, rekaman komunikasi yang sah, dan dokumen produk. Komunikasi harus empatik, jelas, dan tidak menjanjikan sesuatu di luar kewenangan.

Penyelesaian dapat melalui negosiasi, mekanisme internal, mediasi, lembaga penyelesaian sengketa konsumen, arbitrase, atau pengadilan sesuai konteks. Simpan kronologi dan hasil penyelesaian. Analisis akar masalah untuk mencegah pengulangan.

## Studi kasus
Komplain kualitas produk viral di media sosial. Susun respons awal dan jalur eskalasi.

## Praktikum
Buat SOP pengaduan, bukti, eskalasi, dan evaluasi akar masalah.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["kepatuhan","konsumen","kontrak","risiko hukum","tata kelola"]'::jsonb, '{"title":"Pengaduan, sengketa, dan penyelesaian masalah","brief":"Komplain kualitas produk viral di media sosial. Susun respons awal dan jalur eskalasi.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Komplain kualitas produk viral di media sosial. Susun respons awal dan jalur eskalasi."},{"type":"praktikum","prompt":"Buat SOP pengaduan, bukti, eskalasi, dan evaluasi akar masalah."}]'::jsonb, '{"title":"Lab kepatuhan bisnis ritel","description":"Buat SOP pengaduan, bukti, eskalasi, dan evaluasi akar masalah.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(16, $lesson$# Audit kepatuhan dan tata kelola bisnis ritel

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Tata kelola memastikan keputusan memiliki kewenangan, pengawasan, transparansi, dan akuntabilitas. Audit kepatuhan memeriksa perizinan, kontrak, konsumen, tenaga kerja, pajak, data, produk, dan lingkungan sesuai profil risiko. Buat daftar kewajiban, pemilik, bukti, tenggat, dan status.

Gunakan pendekatan berbasis risiko untuk memprioritaskan temuan. Rekomendasi harus memiliki tindakan, pemilik, tenggat, dan verifikasi penutupan. Perubahan aturan perlu dipantau dan diterjemahkan ke SOP. Audit internal bukan pengganti pendapat hukum untuk sengketa atau transaksi kompleks.

## Studi kasus
Cabang baru belum memiliki register izin dan SOP komplain. Buat rencana remediasi.

## Praktikum
Susun compliance register dan kalender pemantauan regulasi.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["kepatuhan","konsumen","kontrak","risiko hukum","tata kelola"]'::jsonb, '{"title":"Audit kepatuhan dan tata kelola bisnis ritel","brief":"Cabang baru belum memiliki register izin dan SOP komplain. Buat rencana remediasi.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Cabang baru belum memiliki register izin dan SOP komplain. Buat rencana remediasi."},{"type":"praktikum","prompt":"Susun compliance register dan kalender pemantauan regulasi."}]'::jsonb, '{"title":"Lab kepatuhan bisnis ritel","description":"Susun compliance register dan kalender pemantauan regulasi.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb),
(17, $lesson$# Studi kasus hukum dan etika ritel

## Capaian pembelajaran
Mahasiswa mampu menjelaskan konsep, menerapkan prosedur pada operasi ritel, menganalisis bukti, serta menyusun rekomendasi yang terukur dan bertanggung jawab.

## Materi inti
Kasus integratif dapat mencakup promosi menyesatkan, data pelanggan, kontrak pemasok, keselamatan produk, pekerja, dan kewajiban izin. Analisis dimulai dengan kronologi dan fakta terverifikasi, pihak terkait, dokumen, aturan yang mungkin berlaku, risiko, dan opsi tindakan.

Pisahkan fakta, asumsi, dan isu yang memerlukan penasihat hukum. Rekomendasi harus menjaga hak konsumen dan pekerja, mengurangi dampak, mempertahankan bukti, serta memperbaiki kontrol. Jangan menyimpulkan tanggung jawab hukum final tanpa pemeriksaan fakta dan aturan terkini.

## Studi kasus
Toko menjual produk tidak sesuai label, mengumpulkan data tanpa kejelasan, dan pemasok menolak retur. Buat analisis terpadu.

## Praktikum
Tulis memo kasus dengan isu, fakta, aturan yang perlu diverifikasi, risiko, dan tindakan.

## Evaluasi mandiri
1. Identifikasi fakta, data, dan dokumen yang diperlukan.
2. Jelaskan proses, kontrol, serta pihak yang bertanggung jawab.
3. Nyatakan asumsi, risiko, dan indikator keberhasilan.

## Catatan akademik
Materi merupakan bahan ajar untuk diskusi dan latihan. Penerapan akuntansi, pajak, atau hukum pada kasus nyata harus diverifikasi terhadap standar dan ketentuan resmi terkini.$lesson$, '["kepatuhan","konsumen","kontrak","risiko hukum","tata kelola"]'::jsonb, '{"title":"Studi kasus hukum dan etika ritel","brief":"Toko menjual produk tidak sesuai label, mengumpulkan data tanpa kejelasan, dan pemasok menolak retur. Buat analisis terpadu.","discussion_questions":["Apa fakta dan bukti yang relevan?","Siapa pemilik proses dan kontrol apa yang berlaku?","Apa risiko dan tindakan korektif yang tepat?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Toko menjual produk tidak sesuai label, mengumpulkan data tanpa kejelasan, dan pemasok menolak retur. Buat analisis terpadu."},{"type":"praktikum","prompt":"Tulis memo kasus dengan isu, fakta, aturan yang perlu diverifikasi, risiko, dan tindakan."}]'::jsonb, '{"title":"Lab kepatuhan bisnis ritel","description":"Tulis memo kasus dengan isu, fakta, aturan yang perlu diverifikasi, risiko, dan tindakan.","inputs":["data kasus","dokumen pendukung","aturan atau kebijakan yang relevan"],"outputs":["analisis","daftar kontrol","rekomendasi tindakan"]}'::jsonb)
) as v(chapter_number,content,key_terms,case_study,exercises,simulation) where c.document_id='384a6bda-31e7-440c-82e8-39bdea2fac42'::uuid and c.chapter_number=v.chapter_number;
insert into public.retail_course_sources (chapter_id,source_type,title,authors,publication,publication_year,url,citation,access_note)
select c.id,s.source_type,s.title,s.authors,s.publication,s.publication_year,s.url,s.citation,s.access_note from public.retail_course_chapters c cross join (values ('government','Undang-Undang Nomor 8 Tahun 1999 tentang Perlindungan Konsumen','Republik Indonesia','JDIH BPK RI',1999,'https://peraturan.bpk.go.id/Details/45288/uu-no-8-tahun-1999','Republik Indonesia. UU No. 8 Tahun 1999 tentang Perlindungan Konsumen.','Periksa status dan aturan pelaksana terkini.'),('government','Undang-Undang Nomor 27 Tahun 2022 tentang Pelindungan Data Pribadi','Republik Indonesia','JDIH BPK RI',2022,'https://peraturan.bpk.go.id/Details/229798/uu-no-27-tahun-2022','Republik Indonesia. UU No. 27 Tahun 2022 tentang Pelindungan Data Pribadi.','Rujukan utama PDP; periksa peraturan pelaksana dan penerapan.'),('government','Online Single Submission (OSS)','Kementerian Investasi dan Hilirisasi/BKPM','OSS Indonesia',2025,'https://oss.go.id/','OSS Indonesia. Portal Perizinan Berusaha.','Gunakan panduan dan persyaratan sesuai KBLI serta tingkat risiko.'),('government','Direktorat Jenderal Kekayaan Intelektual','Kementerian Hukum Republik Indonesia','DJKI',2025,'https://www.dgip.go.id/','DJKI. Informasi Kekayaan Intelektual.','Portal resmi informasi merek dan kekayaan intelektual.')) s(source_type,title,authors,publication,publication_year,url,citation,access_note) where c.document_id='384a6bda-31e7-440c-82e8-39bdea2fac42'::uuid and not exists(select 1 from public.retail_course_sources x where x.chapter_id=c.id and x.title=s.title);
update public.retail_learning_assessments set title='Evaluasi Kompetensi: Hukum Bisnis Ritel',questions='[{"id":"q1","prompt":"Apa prinsip utama dalam hukum bisnis ritel?","options":[{"id":"a","label":"Mencatat fakta, bukti, kewenangan, dan kontrol secara konsisten","correct":true,"explanation":"Jejak bukti dan kontrol membuat proses dapat ditelusuri."},{"id":"b","label":"Mengubah catatan agar hasil terlihat sesuai target","correct":false,"explanation":"Catatan harus mencerminkan fakta."},{"id":"c","label":"Mengabaikan transaksi yang sulit direkonsiliasi","correct":false,"explanation":"Selisih harus diselidiki dan didokumentasikan."}]},{"id":"q2","prompt":"Bagaimana menangani perbedaan data atau dokumen?","options":[{"id":"a","label":"Telusuri sumber, cocokkan bukti, catat selisih, dan eskalasi","correct":true,"explanation":"Proses ini menjaga integritas dan akuntabilitas."},{"id":"b","label":"Hapus data yang tidak cocok","correct":false,"explanation":"Penghapusan tanpa bukti merusak audit trail."},{"id":"c","label":"Menyalahkan petugas tanpa investigasi","correct":false,"explanation":"Kesimpulan perlu didasarkan pada bukti."}]},{"id":"q3","prompt":"Apa manfaat SOP dan pemisahan tugas?","options":[{"id":"a","label":"Mengurangi kesalahan dan konflik kepentingan serta memperjelas tanggung jawab","correct":true,"explanation":"Kontrol membantu mencegah dan mendeteksi risiko."},{"id":"b","label":"Menjamin tidak ada risiko sama sekali","correct":false,"explanation":"Kontrol mengurangi risiko, bukan menghilangkannya."},{"id":"c","label":"Menghapus kebutuhan pengawasan","correct":false,"explanation":"Pengawasan tetap dibutuhkan."}]},{"id":"q4","prompt":"Apa yang harus dilakukan sebelum mengambil keputusan berdasarkan laporan?","options":[{"id":"a","label":"Memeriksa definisi, periode, kelengkapan, asumsi, dan keterbatasan","correct":true,"explanation":"Kualitas keputusan bergantung pada kualitas bukti."},{"id":"b","label":"Memilih angka yang paling menguntungkan","correct":false,"explanation":"Pemilihan selektif menghasilkan bias."},{"id":"c","label":"Mengabaikan sumber data","correct":false,"explanation":"Sumber dan metodologi harus diketahui."}]},{"id":"q5","prompt":"Bagaimana memastikan materi dan prosedur tetap relevan?","options":[{"id":"a","label":"Meninjau berkala terhadap bukti, standar, dan aturan resmi terbaru","correct":true,"explanation":"Kebijakan perlu diperbarui saat konteks berubah."},{"id":"b","label":"Menggunakan satu aturan lama untuk semua kondisi","correct":false,"explanation":"Aturan dapat berubah dan penerapannya kontekstual."},{"id":"c","label":"Mengandalkan asumsi pribadi","correct":false,"explanation":"Keputusan perlu sumber yang dapat diverifikasi."}]}]'::jsonb,passing_score=70,updated_at=now() where document_id='384a6bda-31e7-440c-82e8-39bdea2fac42'::uuid;