-- ORBITRA teaching draft: Semester 2 Pengantar Akuntansi (16 chapters).
-- Academic review required before publication.
update public.retail_course_chapters c set content=v.content,key_terms=v.key_terms,case_study=v.case_study,exercises=v.exercises,simulation=v.simulation,publication_status='review',updated_at=now() from (values
(1, $lesson$# Konsep dasar dan bahasa keuangan

## Capaian pembelajaran
Mahasiswa mampu mencatat dan menganalisis transaksi, menyusun laporan keuangan dasar, menghitung indikator ritel, serta menggunakan informasi keuangan untuk keputusan bisnis.

## Materi inti
Akuntansi menyediakan informasi terstruktur mengenai transaksi dan posisi keuangan untuk membantu keputusan. Persamaan dasar akuntansi adalah aset = liabilitas + ekuitas. Pendapatan meningkatkan ekuitas melalui laba, sedangkan beban menguranginya. Pemilik perlu membedakan uang kas, laba, aset, utang, modal, pendapatan, dan biaya.

Akuntansi berbasis akrual mengakui transaksi ketika hak atau kewajiban timbul sesuai standar, bukan hanya saat kas bergerak. Dalam ritel, penjualan tunai, penjualan kredit, pembelian stok, retur, diskon, dan pembayaran pemasok memengaruhi akun berbeda. Bukti transaksi menjadi dasar pencatatan.

## Studi kasus
Pemilik menganggap saldo bank sama dengan laba. Jelaskan perbedaan kas, laba, persediaan, dan utang.

## Praktikum
Buat daftar akun dasar untuk toko kecil dan kelompokkan aset, liabilitas, ekuitas, pendapatan, dan beban.

## Evaluasi mandiri
1. Tunjukkan rumus dan asumsi yang digunakan.
2. Pisahkan fakta, estimasi, dan interpretasi.
3. Jelaskan dampak keputusan pada laba, kas, modal kerja, dan risiko.

## Catatan
Contoh angka merupakan latihan. Perlakuan pajak dan akuntansi aktual harus mengikuti standar serta ketentuan resmi yang berlaku.$lesson$, '["aset","liabilitas","pendapatan","beban","margin","arus kas"]'::jsonb, '{"brief":"Pemilik menganggap saldo bank sama dengan laba. Jelaskan perbedaan kas, laba, persediaan, dan utang.","title":"Konsep dasar dan bahasa keuangan","discussion_questions":["Akun atau indikator apa yang terpengaruh?","Asumsi dan bukti apa yang diperlukan?","Apa risiko dan dampak keputusan terhadap kas serta laba?"]}'::jsonb, '[{"type":"analisis","prompt":"Pemilik menganggap saldo bank sama dengan laba. Jelaskan perbedaan kas, laba, persediaan, dan utang."},{"type":"praktikum","prompt":"Buat daftar akun dasar untuk toko kecil dan kelompokkan aset, liabilitas, ekuitas, pendapatan, dan beban."}]'::jsonb, '{"title":"Lab akuntansi dan keuangan ritel","inputs":["transaksi atau asumsi","harga dan biaya","periode analisis"],"outputs":["perhitungan","indikator keuangan","rekomendasi"],"description":"Buat daftar akun dasar untuk toko kecil dan kelompokkan aset, liabilitas, ekuitas, pendapatan, dan beban."}'::jsonb),
(2, $lesson$# Siklus akuntansi dan bagan akun

## Capaian pembelajaran
Mahasiswa mampu mencatat dan menganalisis transaksi, menyusun laporan keuangan dasar, menghitung indikator ritel, serta menggunakan informasi keuangan untuk keputusan bisnis.

## Materi inti
Siklus akuntansi dimulai dari identifikasi transaksi, analisis bukti, jurnal, posting ke buku besar, neraca saldo, penyesuaian, laporan keuangan, dan penutupan periode. Bagan akun memberi kode dan struktur untuk mengelompokkan transaksi. Kode harus konsisten dan tidak terlalu rinci hingga sulit dipelihara.

Dokumen sumber dapat berupa faktur, kuitansi, bukti transfer, laporan POS, nota retur, dan rekonsiliasi bank. Tentukan periode pencatatan, pemilik proses, otorisasi, dan jejak audit. Kesalahan klasifikasi akan memengaruhi laporan dan keputusan.

## Studi kasus
Pembelian rak toko dicatat sebagai beban persediaan. Evaluasi klasifikasi dan bukti yang diperlukan.

## Praktikum
Susun bagan akun sederhana untuk penjualan, persediaan, kas, utang, dan biaya toko.

## Evaluasi mandiri
1. Tunjukkan rumus dan asumsi yang digunakan.
2. Pisahkan fakta, estimasi, dan interpretasi.
3. Jelaskan dampak keputusan pada laba, kas, modal kerja, dan risiko.

## Catatan
Contoh angka merupakan latihan. Perlakuan pajak dan akuntansi aktual harus mengikuti standar serta ketentuan resmi yang berlaku.$lesson$, '["aset","liabilitas","pendapatan","beban","margin","arus kas"]'::jsonb, '{"brief":"Pembelian rak toko dicatat sebagai beban persediaan. Evaluasi klasifikasi dan bukti yang diperlukan.","title":"Siklus akuntansi dan bagan akun","discussion_questions":["Akun atau indikator apa yang terpengaruh?","Asumsi dan bukti apa yang diperlukan?","Apa risiko dan dampak keputusan terhadap kas serta laba?"]}'::jsonb, '[{"type":"analisis","prompt":"Pembelian rak toko dicatat sebagai beban persediaan. Evaluasi klasifikasi dan bukti yang diperlukan."},{"type":"praktikum","prompt":"Susun bagan akun sederhana untuk penjualan, persediaan, kas, utang, dan biaya toko."}]'::jsonb, '{"title":"Lab akuntansi dan keuangan ritel","inputs":["transaksi atau asumsi","harga dan biaya","periode analisis"],"outputs":["perhitungan","indikator keuangan","rekomendasi"],"description":"Susun bagan akun sederhana untuk penjualan, persediaan, kas, utang, dan biaya toko."}'::jsonb),
(3, $lesson$# Jurnal dan buku besar

## Capaian pembelajaran
Mahasiswa mampu mencatat dan menganalisis transaksi, menyusun laporan keuangan dasar, menghitung indikator ritel, serta menggunakan informasi keuangan untuk keputusan bisnis.

## Materi inti
Setiap transaksi dicatat dengan prinsip debit dan kredit yang seimbang. Debit bukan selalu penambahan dan kredit bukan selalu pengurangan; dampaknya bergantung pada jenis akun. Aset dan beban umumnya bertambah di debit, sedangkan liabilitas, ekuitas, dan pendapatan umumnya bertambah di kredit.

Jurnal kronologis mencatat tanggal, akun, uraian, referensi, debit, dan kredit. Posting memindahkan nilai ke akun buku besar. Sistem POS dapat menghasilkan ringkasan transaksi, tetapi rekonsiliasi dengan kas, pembayaran elektronik, retur, dan pajak tetap diperlukan.

## Studi kasus
Penjualan tunai dan pembelian stok terjadi pada hari yang sama. Buat jurnal dan jelaskan dampak akun.

## Praktikum
Catat sepuluh transaksi sederhana lalu posting ke buku besar.

## Evaluasi mandiri
1. Tunjukkan rumus dan asumsi yang digunakan.
2. Pisahkan fakta, estimasi, dan interpretasi.
3. Jelaskan dampak keputusan pada laba, kas, modal kerja, dan risiko.

## Catatan
Contoh angka merupakan latihan. Perlakuan pajak dan akuntansi aktual harus mengikuti standar serta ketentuan resmi yang berlaku.$lesson$, '["aset","liabilitas","pendapatan","beban","margin","arus kas"]'::jsonb, '{"brief":"Penjualan tunai dan pembelian stok terjadi pada hari yang sama. Buat jurnal dan jelaskan dampak akun.","title":"Jurnal dan buku besar","discussion_questions":["Akun atau indikator apa yang terpengaruh?","Asumsi dan bukti apa yang diperlukan?","Apa risiko dan dampak keputusan terhadap kas serta laba?"]}'::jsonb, '[{"type":"analisis","prompt":"Penjualan tunai dan pembelian stok terjadi pada hari yang sama. Buat jurnal dan jelaskan dampak akun."},{"type":"praktikum","prompt":"Catat sepuluh transaksi sederhana lalu posting ke buku besar."}]'::jsonb, '{"title":"Lab akuntansi dan keuangan ritel","inputs":["transaksi atau asumsi","harga dan biaya","periode analisis"],"outputs":["perhitungan","indikator keuangan","rekomendasi"],"description":"Catat sepuluh transaksi sederhana lalu posting ke buku besar."}'::jsonb),
(4, $lesson$# Neraca saldo dan penyesuaian

## Capaian pembelajaran
Mahasiswa mampu mencatat dan menganalisis transaksi, menyusun laporan keuangan dasar, menghitung indikator ritel, serta menggunakan informasi keuangan untuk keputusan bisnis.

## Materi inti
Neraca saldo menguji keseimbangan total debit dan kredit, tetapi tidak menjamin semua transaksi benar. Kesalahan akun, transaksi terlewat, atau nilai salah dapat tetap menghasilkan saldo seimbang. Penyesuaian akhir periode dapat mencakup beban dibayar di muka, penyusutan, beban masih harus dibayar, pendapatan diterima di muka, dan persediaan akhir.

Gunakan bukti dan estimasi yang dapat dijelaskan. Penyesuaian harus disetujui dan didokumentasikan. Setelah penyesuaian, susun neraca saldo disesuaikan sebagai dasar laporan keuangan.

## Studi kasus
Neraca saldo seimbang tetapi biaya listrik bulan berjalan belum dicatat. Jelaskan koreksi akrual.

## Praktikum
Buat jurnal penyesuaian untuk sewa dibayar di muka dan penyusutan peralatan.

## Evaluasi mandiri
1. Tunjukkan rumus dan asumsi yang digunakan.
2. Pisahkan fakta, estimasi, dan interpretasi.
3. Jelaskan dampak keputusan pada laba, kas, modal kerja, dan risiko.

## Catatan
Contoh angka merupakan latihan. Perlakuan pajak dan akuntansi aktual harus mengikuti standar serta ketentuan resmi yang berlaku.$lesson$, '["aset","liabilitas","pendapatan","beban","margin","arus kas"]'::jsonb, '{"brief":"Neraca saldo seimbang tetapi biaya listrik bulan berjalan belum dicatat. Jelaskan koreksi akrual.","title":"Neraca saldo dan penyesuaian","discussion_questions":["Akun atau indikator apa yang terpengaruh?","Asumsi dan bukti apa yang diperlukan?","Apa risiko dan dampak keputusan terhadap kas serta laba?"]}'::jsonb, '[{"type":"analisis","prompt":"Neraca saldo seimbang tetapi biaya listrik bulan berjalan belum dicatat. Jelaskan koreksi akrual."},{"type":"praktikum","prompt":"Buat jurnal penyesuaian untuk sewa dibayar di muka dan penyusutan peralatan."}]'::jsonb, '{"title":"Lab akuntansi dan keuangan ritel","inputs":["transaksi atau asumsi","harga dan biaya","periode analisis"],"outputs":["perhitungan","indikator keuangan","rekomendasi"],"description":"Buat jurnal penyesuaian untuk sewa dibayar di muka dan penyusutan peralatan."}'::jsonb),
(5, $lesson$# Laporan laba rugi dan posisi keuangan

## Capaian pembelajaran
Mahasiswa mampu mencatat dan menganalisis transaksi, menyusun laporan keuangan dasar, menghitung indikator ritel, serta menggunakan informasi keuangan untuk keputusan bisnis.

## Materi inti
Laporan laba rugi menyajikan pendapatan, HPP, laba kotor, beban, dan laba bersih selama periode. Laporan posisi keuangan menunjukkan aset, liabilitas, dan ekuitas pada tanggal tertentu. Keduanya saling terhubung melalui laba dan perubahan ekuitas.

Ritel perlu memisahkan pendapatan penjualan, retur, diskon, HPP, biaya pegawai, sewa, utilitas, dan biaya pemasaran. Perbandingan antarperiode harus menggunakan kebijakan akuntansi dan klasifikasi yang konsisten. Laporan harus menyebut periode, mata uang, dan dasar penyusunan.

## Studi kasus
Omzet meningkat tetapi laba bersih menurun. Identifikasi pos laporan yang perlu dianalisis.

## Praktikum
Susun laporan laba rugi sederhana dan posisi keuangan dari data transaksi latihan.

## Evaluasi mandiri
1. Tunjukkan rumus dan asumsi yang digunakan.
2. Pisahkan fakta, estimasi, dan interpretasi.
3. Jelaskan dampak keputusan pada laba, kas, modal kerja, dan risiko.

## Catatan
Contoh angka merupakan latihan. Perlakuan pajak dan akuntansi aktual harus mengikuti standar serta ketentuan resmi yang berlaku.$lesson$, '["aset","liabilitas","pendapatan","beban","margin","arus kas"]'::jsonb, '{"brief":"Omzet meningkat tetapi laba bersih menurun. Identifikasi pos laporan yang perlu dianalisis.","title":"Laporan laba rugi dan posisi keuangan","discussion_questions":["Akun atau indikator apa yang terpengaruh?","Asumsi dan bukti apa yang diperlukan?","Apa risiko dan dampak keputusan terhadap kas serta laba?"]}'::jsonb, '[{"type":"analisis","prompt":"Omzet meningkat tetapi laba bersih menurun. Identifikasi pos laporan yang perlu dianalisis."},{"type":"praktikum","prompt":"Susun laporan laba rugi sederhana dan posisi keuangan dari data transaksi latihan."}]'::jsonb, '{"title":"Lab akuntansi dan keuangan ritel","inputs":["transaksi atau asumsi","harga dan biaya","periode analisis"],"outputs":["perhitungan","indikator keuangan","rekomendasi"],"description":"Susun laporan laba rugi sederhana dan posisi keuangan dari data transaksi latihan."}'::jsonb),
(6, $lesson$# Arus kas dan modal kerja

## Capaian pembelajaran
Mahasiswa mampu mencatat dan menganalisis transaksi, menyusun laporan keuangan dasar, menghitung indikator ritel, serta menggunakan informasi keuangan untuk keputusan bisnis.

## Materi inti
Arus kas menunjukkan penerimaan dan pengeluaran kas, yang berbeda dari laba akrual. Arus operasi berkaitan dengan aktivitas utama, investasi dengan aset jangka panjang, dan pendanaan dengan modal serta pinjaman. Modal kerja menghubungkan aset lancar dan liabilitas lancar.

Ritel dapat mencatat laba tetapi mengalami kekurangan kas karena stok menumpuk, piutang lambat tertagih, atau pembayaran pemasok jatuh tempo lebih cepat. Pantau saldo kas, siklus konversi kas, umur persediaan, dan jadwal kewajiban. Forecast kas membantu mengantisipasi kekurangan sebelum terjadi.

## Studi kasus
Toko untung di laporan tetapi tidak cukup kas membayar pemasok. Jelaskan kemungkinan penyebab.

## Praktikum
Buat proyeksi arus kas 13 minggu dengan asumsi penerimaan dan pembayaran.

## Evaluasi mandiri
1. Tunjukkan rumus dan asumsi yang digunakan.
2. Pisahkan fakta, estimasi, dan interpretasi.
3. Jelaskan dampak keputusan pada laba, kas, modal kerja, dan risiko.

## Catatan
Contoh angka merupakan latihan. Perlakuan pajak dan akuntansi aktual harus mengikuti standar serta ketentuan resmi yang berlaku.$lesson$, '["aset","liabilitas","pendapatan","beban","margin","arus kas"]'::jsonb, '{"brief":"Toko untung di laporan tetapi tidak cukup kas membayar pemasok. Jelaskan kemungkinan penyebab.","title":"Arus kas dan modal kerja","discussion_questions":["Akun atau indikator apa yang terpengaruh?","Asumsi dan bukti apa yang diperlukan?","Apa risiko dan dampak keputusan terhadap kas serta laba?"]}'::jsonb, '[{"type":"analisis","prompt":"Toko untung di laporan tetapi tidak cukup kas membayar pemasok. Jelaskan kemungkinan penyebab."},{"type":"praktikum","prompt":"Buat proyeksi arus kas 13 minggu dengan asumsi penerimaan dan pembayaran."}]'::jsonb, '{"title":"Lab akuntansi dan keuangan ritel","inputs":["transaksi atau asumsi","harga dan biaya","periode analisis"],"outputs":["perhitungan","indikator keuangan","rekomendasi"],"description":"Buat proyeksi arus kas 13 minggu dengan asumsi penerimaan dan pembayaran."}'::jsonb),
(7, $lesson$# Persediaan, HPP, dan metode penilaian

## Capaian pembelajaran
Mahasiswa mampu mencatat dan menganalisis transaksi, menyusun laporan keuangan dasar, menghitung indikator ritel, serta menggunakan informasi keuangan untuk keputusan bisnis.

## Materi inti
Persediaan merupakan aset sampai barang dijual; saat penjualan, biaya terkait diakui sebagai HPP sesuai metode dan standar yang berlaku. Catatan stok perlu direkonsiliasi dengan hasil hitung fisik. Selisih dapat berasal dari kesalahan penerimaan, retur, shrinkage, pencatatan, atau unit ukur.

Metode penilaian seperti FIFO dan rata-rata tertimbang memiliki implikasi berbeda terhadap HPP dan nilai persediaan ketika harga berubah. Kebijakan harus konsisten dan sesuai standar akuntansi. FEFO digunakan sebagai prinsip rotasi operasional untuk produk bertanggal kedaluwarsa; jangan menyamakan FEFO dengan metode akuntansi penilaian.

## Studi kasus
Harga beli naik selama periode. Bandingkan dampak FIFO dan rata-rata pada HPP secara ilustratif.

## Praktikum
Hitung HPP dan nilai stok akhir dari transaksi pembelian dan penjualan sederhana.

## Evaluasi mandiri
1. Tunjukkan rumus dan asumsi yang digunakan.
2. Pisahkan fakta, estimasi, dan interpretasi.
3. Jelaskan dampak keputusan pada laba, kas, modal kerja, dan risiko.

## Catatan
Contoh angka merupakan latihan. Perlakuan pajak dan akuntansi aktual harus mengikuti standar serta ketentuan resmi yang berlaku.$lesson$, '["aset","liabilitas","pendapatan","beban","margin","arus kas"]'::jsonb, '{"brief":"Harga beli naik selama periode. Bandingkan dampak FIFO dan rata-rata pada HPP secara ilustratif.","title":"Persediaan, HPP, dan metode penilaian","discussion_questions":["Akun atau indikator apa yang terpengaruh?","Asumsi dan bukti apa yang diperlukan?","Apa risiko dan dampak keputusan terhadap kas serta laba?"]}'::jsonb, '[{"type":"analisis","prompt":"Harga beli naik selama periode. Bandingkan dampak FIFO dan rata-rata pada HPP secara ilustratif."},{"type":"praktikum","prompt":"Hitung HPP dan nilai stok akhir dari transaksi pembelian dan penjualan sederhana."}]'::jsonb, '{"title":"Lab akuntansi dan keuangan ritel","inputs":["transaksi atau asumsi","harga dan biaya","periode analisis"],"outputs":["perhitungan","indikator keuangan","rekomendasi"],"description":"Hitung HPP dan nilai stok akhir dari transaksi pembelian dan penjualan sederhana."}'::jsonb),
(8, $lesson$# Harga pokok, markup, dan margin

## Capaian pembelajaran
Mahasiswa mampu mencatat dan menganalisis transaksi, menyusun laporan keuangan dasar, menghitung indikator ritel, serta menggunakan informasi keuangan untuk keputusan bisnis.

## Materi inti
HPP adalah biaya barang yang dijual. Markup dihitung terhadap biaya, sedangkan margin dihitung terhadap harga jual. Jika biaya Rp60.000 dan harga jual Rp100.000, markup terhadap biaya adalah 66,7%, sedangkan margin kotor adalah 40%. Keduanya tidak boleh dipertukarkan.

Harga jual perlu mempertimbangkan HPP, biaya kanal, diskon, pajak yang relevan, biaya operasional, posisi pesaing, dan nilai pelanggan. Margin kotor bukan laba bersih karena masih ada biaya lain. Gunakan perhitungan harga neto setelah diskon dan cek dampak terhadap kontribusi.

## Studi kasus
Produk berharga Rp80.000 dengan HPP Rp50.000. Hitung margin dan markup lalu jelaskan bedanya.

## Praktikum
Buat kalkulator sederhana untuk harga jual, diskon, HPP, margin, dan markup.

## Evaluasi mandiri
1. Tunjukkan rumus dan asumsi yang digunakan.
2. Pisahkan fakta, estimasi, dan interpretasi.
3. Jelaskan dampak keputusan pada laba, kas, modal kerja, dan risiko.

## Catatan
Contoh angka merupakan latihan. Perlakuan pajak dan akuntansi aktual harus mengikuti standar serta ketentuan resmi yang berlaku.$lesson$, '["aset","liabilitas","pendapatan","beban","margin","arus kas"]'::jsonb, '{"brief":"Produk berharga Rp80.000 dengan HPP Rp50.000. Hitung margin dan markup lalu jelaskan bedanya.","title":"Harga pokok, markup, dan margin","discussion_questions":["Akun atau indikator apa yang terpengaruh?","Asumsi dan bukti apa yang diperlukan?","Apa risiko dan dampak keputusan terhadap kas serta laba?"]}'::jsonb, '[{"type":"analisis","prompt":"Produk berharga Rp80.000 dengan HPP Rp50.000. Hitung margin dan markup lalu jelaskan bedanya."},{"type":"praktikum","prompt":"Buat kalkulator sederhana untuk harga jual, diskon, HPP, margin, dan markup."}]'::jsonb, '{"title":"Lab akuntansi dan keuangan ritel","inputs":["transaksi atau asumsi","harga dan biaya","periode analisis"],"outputs":["perhitungan","indikator keuangan","rekomendasi"],"description":"Buat kalkulator sederhana untuk harga jual, diskon, HPP, margin, dan markup."}'::jsonb),
(9, $lesson$# Diskon, pajak, bunga, dan nilai waktu

## Capaian pembelajaran
Mahasiswa mampu mencatat dan menganalisis transaksi, menyusun laporan keuangan dasar, menghitung indikator ritel, serta menggunakan informasi keuangan untuk keputusan bisnis.

## Materi inti
Diskon dapat berbentuk persentase, nominal, bertingkat, bundling, atau syarat minimum belanja. Hitung harga akhir dengan urutan yang jelas dan pastikan syarat promosi tidak ambigu. Pajak harus mengikuti ketentuan resmi yang berlaku dan perlakuan transaksi yang tepat; jangan mengasumsikan semua produk memiliki perlakuan sama.

Bunga sederhana dan majemuk berbeda dalam cara menghitung biaya atau hasil pembiayaan. Nilai waktu uang menjelaskan bahwa uang saat ini dan masa depan memiliki nilai berbeda karena waktu, risiko, dan biaya modal. Dalam keputusan ritel, gunakan asumsi transparan dan hindari menjanjikan hasil investasi.

## Studi kasus
Promo diskon 20% ditambah voucher nominal. Hitung harga akhir dan cek syarat yang harus dijelaskan.

## Praktikum
Buat tabel skenario diskon, pajak, dan bunga dengan asumsi yang dinyatakan.

## Evaluasi mandiri
1. Tunjukkan rumus dan asumsi yang digunakan.
2. Pisahkan fakta, estimasi, dan interpretasi.
3. Jelaskan dampak keputusan pada laba, kas, modal kerja, dan risiko.

## Catatan
Contoh angka merupakan latihan. Perlakuan pajak dan akuntansi aktual harus mengikuti standar serta ketentuan resmi yang berlaku.$lesson$, '["aset","liabilitas","pendapatan","beban","margin","arus kas"]'::jsonb, '{"brief":"Promo diskon 20% ditambah voucher nominal. Hitung harga akhir dan cek syarat yang harus dijelaskan.","title":"Diskon, pajak, bunga, dan nilai waktu","discussion_questions":["Akun atau indikator apa yang terpengaruh?","Asumsi dan bukti apa yang diperlukan?","Apa risiko dan dampak keputusan terhadap kas serta laba?"]}'::jsonb, '[{"type":"analisis","prompt":"Promo diskon 20% ditambah voucher nominal. Hitung harga akhir dan cek syarat yang harus dijelaskan."},{"type":"praktikum","prompt":"Buat tabel skenario diskon, pajak, dan bunga dengan asumsi yang dinyatakan."}]'::jsonb, '{"title":"Lab akuntansi dan keuangan ritel","inputs":["transaksi atau asumsi","harga dan biaya","periode analisis"],"outputs":["perhitungan","indikator keuangan","rekomendasi"],"description":"Buat tabel skenario diskon, pajak, dan bunga dengan asumsi yang dinyatakan."}'::jsonb),
(10, $lesson$# Anggaran operasional dan pengendalian biaya

## Capaian pembelajaran
Mahasiswa mampu mencatat dan menganalisis transaksi, menyusun laporan keuangan dasar, menghitung indikator ritel, serta menggunakan informasi keuangan untuk keputusan bisnis.

## Materi inti
Anggaran menerjemahkan rencana keuangan menjadi target pendapatan, pembelian, tenaga kerja, sewa, utilitas, promosi, dan investasi. Bedakan biaya tetap, variabel, dan semi-variabel. Anggaran harus memiliki asumsi volume, harga, kapasitas, dan waktu.

Analisis varians membandingkan aktual dengan anggaran dan memisahkan dampak volume, harga, dan efisiensi bila data memungkinkan. Jangan memotong biaya yang menjaga keselamatan atau mutu tanpa analisis. Revisi anggaran harus memiliki alasan, otorisasi, dan catatan perubahan.

## Studi kasus
Biaya tenaga kerja lebih tinggi dari anggaran tetapi trafik meningkat. Analisis varians dan tindakan.

## Praktikum
Buat anggaran bulanan toko dengan skenario dasar, optimistis, dan pesimistis.

## Evaluasi mandiri
1. Tunjukkan rumus dan asumsi yang digunakan.
2. Pisahkan fakta, estimasi, dan interpretasi.
3. Jelaskan dampak keputusan pada laba, kas, modal kerja, dan risiko.

## Catatan
Contoh angka merupakan latihan. Perlakuan pajak dan akuntansi aktual harus mengikuti standar serta ketentuan resmi yang berlaku.$lesson$, '["aset","liabilitas","pendapatan","beban","margin","arus kas"]'::jsonb, '{"brief":"Biaya tenaga kerja lebih tinggi dari anggaran tetapi trafik meningkat. Analisis varians dan tindakan.","title":"Anggaran operasional dan pengendalian biaya","discussion_questions":["Akun atau indikator apa yang terpengaruh?","Asumsi dan bukti apa yang diperlukan?","Apa risiko dan dampak keputusan terhadap kas serta laba?"]}'::jsonb, '[{"type":"analisis","prompt":"Biaya tenaga kerja lebih tinggi dari anggaran tetapi trafik meningkat. Analisis varians dan tindakan."},{"type":"praktikum","prompt":"Buat anggaran bulanan toko dengan skenario dasar, optimistis, dan pesimistis."}]'::jsonb, '{"title":"Lab akuntansi dan keuangan ritel","inputs":["transaksi atau asumsi","harga dan biaya","periode analisis"],"outputs":["perhitungan","indikator keuangan","rekomendasi"],"description":"Buat anggaran bulanan toko dengan skenario dasar, optimistis, dan pesimistis."}'::jsonb),
(11, $lesson$# Analisis rasio dan kinerja keuangan

## Capaian pembelajaran
Mahasiswa mampu mencatat dan menganalisis transaksi, menyusun laporan keuangan dasar, menghitung indikator ritel, serta menggunakan informasi keuangan untuk keputusan bisnis.

## Materi inti
Rasio membantu membaca likuiditas, profitabilitas, efisiensi, dan solvabilitas. Contoh: current ratio, gross margin, net margin, inventory turnover, days inventory outstanding, dan debt-to-equity. Rasio harus dihitung dengan definisi konsisten dan dibandingkan dengan tren atau konteks usaha yang relevan.

Tidak ada rasio tunggal yang menyatakan bisnis sehat. Margin tinggi dengan perputaran rendah dapat mengikat modal; perputaran tinggi dengan margin tipis dapat menekan laba. Analisis perlu melihat hubungan antar metrik, musiman, dan kualitas data.

## Studi kasus
Toko memiliki margin tinggi tetapi perputaran stok rendah. Jelaskan trade-off dan data tambahan.

## Praktikum
Hitung lima rasio dari laporan latihan dan tulis interpretasi beserta keterbatasannya.

## Evaluasi mandiri
1. Tunjukkan rumus dan asumsi yang digunakan.
2. Pisahkan fakta, estimasi, dan interpretasi.
3. Jelaskan dampak keputusan pada laba, kas, modal kerja, dan risiko.

## Catatan
Contoh angka merupakan latihan. Perlakuan pajak dan akuntansi aktual harus mengikuti standar serta ketentuan resmi yang berlaku.$lesson$, '["aset","liabilitas","pendapatan","beban","margin","arus kas"]'::jsonb, '{"brief":"Toko memiliki margin tinggi tetapi perputaran stok rendah. Jelaskan trade-off dan data tambahan.","title":"Analisis rasio dan kinerja keuangan","discussion_questions":["Akun atau indikator apa yang terpengaruh?","Asumsi dan bukti apa yang diperlukan?","Apa risiko dan dampak keputusan terhadap kas serta laba?"]}'::jsonb, '[{"type":"analisis","prompt":"Toko memiliki margin tinggi tetapi perputaran stok rendah. Jelaskan trade-off dan data tambahan."},{"type":"praktikum","prompt":"Hitung lima rasio dari laporan latihan dan tulis interpretasi beserta keterbatasannya."}]'::jsonb, '{"title":"Lab akuntansi dan keuangan ritel","inputs":["transaksi atau asumsi","harga dan biaya","periode analisis"],"outputs":["perhitungan","indikator keuangan","rekomendasi"],"description":"Hitung lima rasio dari laporan latihan dan tulis interpretasi beserta keterbatasannya."}'::jsonb),
(12, $lesson$# Elastisitas, permintaan, dan penawaran

## Capaian pembelajaran
Mahasiswa mampu mencatat dan menganalisis transaksi, menyusun laporan keuangan dasar, menghitung indikator ritel, serta menggunakan informasi keuangan untuk keputusan bisnis.

## Materi inti
Permintaan dipengaruhi harga, pendapatan, preferensi, substitusi, musim, dan ekspektasi. Penawaran dipengaruhi biaya input, teknologi, kapasitas, dan jumlah pemasok. Elastisitas harga mengukur respons kuantitas terhadap perubahan harga. Produk kebutuhan, produk premium, dan produk substitusi dapat memiliki sensitivitas berbeda.

Gunakan elastisitas sebagai alat analisis, bukan angka universal. Estimasi dari data historis perlu mempertimbangkan promosi, musim, ketersediaan, dan perubahan kanal. Harga optimal juga harus memperhatikan margin dan tujuan jangka panjang.

## Studi kasus
Harga naik 5% dan unit terjual turun 2%. Hitung elastisitas sederhana dan interpretasikan keterbatasannya.

## Praktikum
Analisis skenario harga dan permintaan untuk tiga kategori produk.

## Evaluasi mandiri
1. Tunjukkan rumus dan asumsi yang digunakan.
2. Pisahkan fakta, estimasi, dan interpretasi.
3. Jelaskan dampak keputusan pada laba, kas, modal kerja, dan risiko.

## Catatan
Contoh angka merupakan latihan. Perlakuan pajak dan akuntansi aktual harus mengikuti standar serta ketentuan resmi yang berlaku.$lesson$, '["aset","liabilitas","pendapatan","beban","margin","arus kas"]'::jsonb, '{"brief":"Harga naik 5% dan unit terjual turun 2%. Hitung elastisitas sederhana dan interpretasikan keterbatasannya.","title":"Elastisitas, permintaan, dan penawaran","discussion_questions":["Akun atau indikator apa yang terpengaruh?","Asumsi dan bukti apa yang diperlukan?","Apa risiko dan dampak keputusan terhadap kas serta laba?"]}'::jsonb, '[{"type":"analisis","prompt":"Harga naik 5% dan unit terjual turun 2%. Hitung elastisitas sederhana dan interpretasikan keterbatasannya."},{"type":"praktikum","prompt":"Analisis skenario harga dan permintaan untuk tiga kategori produk."}]'::jsonb, '{"title":"Lab akuntansi dan keuangan ritel","inputs":["transaksi atau asumsi","harga dan biaya","periode analisis"],"outputs":["perhitungan","indikator keuangan","rekomendasi"],"description":"Analisis skenario harga dan permintaan untuk tiga kategori produk."}'::jsonb),
(13, $lesson$# Titik impas dan unit economics

## Capaian pembelajaran
Mahasiswa mampu mencatat dan menganalisis transaksi, menyusun laporan keuangan dasar, menghitung indikator ritel, serta menggunakan informasi keuangan untuk keputusan bisnis.

## Materi inti
Titik impas terjadi ketika total pendapatan sama dengan total biaya. Dalam model sederhana, BEP unit = biaya tetap dibagi kontribusi per unit. Kontribusi per unit adalah harga neto dikurangi biaya variabel per unit. Unit economics menguji pendapatan dan biaya pada unit transaksi, pelanggan, pesanan, atau produk.

Model harus menyatakan asumsi kapasitas, bauran produk, diskon, biaya kanal, dan perubahan biaya. Jika kontribusi nol atau negatif, peningkatan volume dapat memperbesar kerugian. Gunakan sensitivitas untuk menguji perubahan harga, volume, dan biaya.

## Studi kasus
Biaya tetap Rp30 juta, kontribusi per unit Rp15 ribu. Hitung BEP dan jelaskan asumsi.

## Praktikum
Buat model BEP dengan slider volume, harga, biaya variabel, dan biaya tetap.

## Evaluasi mandiri
1. Tunjukkan rumus dan asumsi yang digunakan.
2. Pisahkan fakta, estimasi, dan interpretasi.
3. Jelaskan dampak keputusan pada laba, kas, modal kerja, dan risiko.

## Catatan
Contoh angka merupakan latihan. Perlakuan pajak dan akuntansi aktual harus mengikuti standar serta ketentuan resmi yang berlaku.$lesson$, '["aset","liabilitas","pendapatan","beban","margin","arus kas"]'::jsonb, '{"brief":"Biaya tetap Rp30 juta, kontribusi per unit Rp15 ribu. Hitung BEP dan jelaskan asumsi.","title":"Titik impas dan unit economics","discussion_questions":["Akun atau indikator apa yang terpengaruh?","Asumsi dan bukti apa yang diperlukan?","Apa risiko dan dampak keputusan terhadap kas serta laba?"]}'::jsonb, '[{"type":"analisis","prompt":"Biaya tetap Rp30 juta, kontribusi per unit Rp15 ribu. Hitung BEP dan jelaskan asumsi."},{"type":"praktikum","prompt":"Buat model BEP dengan slider volume, harga, biaya variabel, dan biaya tetap."}]'::jsonb, '{"title":"Lab akuntansi dan keuangan ritel","inputs":["transaksi atau asumsi","harga dan biaya","periode analisis"],"outputs":["perhitungan","indikator keuangan","rekomendasi"],"description":"Buat model BEP dengan slider volume, harga, biaya variabel, dan biaya tetap."}'::jsonb),
(14, $lesson$# Perencanaan investasi dan pembiayaan

## Capaian pembelajaran
Mahasiswa mampu mencatat dan menganalisis transaksi, menyusun laporan keuangan dasar, menghitung indikator ritel, serta menggunakan informasi keuangan untuk keputusan bisnis.

## Materi inti
Investasi ritel dapat berupa renovasi, peralatan, sistem POS, kendaraan, atau pembukaan cabang. Evaluasi arus kas tambahan, umur manfaat, biaya pemeliharaan, modal kerja, risiko, dan nilai sisa. Metode seperti payback period, NPV, dan IRR memerlukan estimasi arus kas dan tingkat diskonto yang masuk akal.

Sumber pembiayaan dapat berupa modal pemilik, pinjaman, leasing, atau investor. Bandingkan biaya total, jadwal pembayaran, jaminan, fleksibilitas, dan dampak kepemilikan. Jangan menggunakan proyeksi optimistis tanpa uji sensitivitas.

## Studi kasus
Toko mempertimbangkan membeli freezer baru atau menyewa. Bandingkan biaya dan arus kas.

## Praktikum
Buat analisis investasi sederhana dengan tiga skenario arus kas.

## Evaluasi mandiri
1. Tunjukkan rumus dan asumsi yang digunakan.
2. Pisahkan fakta, estimasi, dan interpretasi.
3. Jelaskan dampak keputusan pada laba, kas, modal kerja, dan risiko.

## Catatan
Contoh angka merupakan latihan. Perlakuan pajak dan akuntansi aktual harus mengikuti standar serta ketentuan resmi yang berlaku.$lesson$, '["aset","liabilitas","pendapatan","beban","margin","arus kas"]'::jsonb, '{"brief":"Toko mempertimbangkan membeli freezer baru atau menyewa. Bandingkan biaya dan arus kas.","title":"Perencanaan investasi dan pembiayaan","discussion_questions":["Akun atau indikator apa yang terpengaruh?","Asumsi dan bukti apa yang diperlukan?","Apa risiko dan dampak keputusan terhadap kas serta laba?"]}'::jsonb, '[{"type":"analisis","prompt":"Toko mempertimbangkan membeli freezer baru atau menyewa. Bandingkan biaya dan arus kas."},{"type":"praktikum","prompt":"Buat analisis investasi sederhana dengan tiga skenario arus kas."}]'::jsonb, '{"title":"Lab akuntansi dan keuangan ritel","inputs":["transaksi atau asumsi","harga dan biaya","periode analisis"],"outputs":["perhitungan","indikator keuangan","rekomendasi"],"description":"Buat analisis investasi sederhana dengan tiga skenario arus kas."}'::jsonb),
(15, $lesson$# Pengendalian internal dan kepatuhan

## Capaian pembelajaran
Mahasiswa mampu mencatat dan menganalisis transaksi, menyusun laporan keuangan dasar, menghitung indikator ritel, serta menggunakan informasi keuangan untuk keputusan bisnis.

## Materi inti
Pengendalian internal melindungi aset, meningkatkan keandalan laporan, dan mendukung kepatuhan. Kontrol meliputi otorisasi, pemisahan tugas, rekonsiliasi, pembatasan akses, pemeriksaan fisik, dan audit trail. Risiko ritel mencakup void transaksi, diskon tanpa otorisasi, selisih kas, retur fiktif, dan manipulasi stok.

Kontrol harus proporsional dan tidak menghambat layanan. Dokumentasikan siapa yang menyetujui, siapa yang menjalankan, dan siapa yang memeriksa. Patuhi standar akuntansi, pajak, dan aturan yang berlaku; verifikasi sumber resmi terbaru.

## Studi kasus
Kasir dapat memberi diskon dan menyetujui void sendiri. Identifikasi risiko dan rancang pemisahan tugas.

## Praktikum
Buat matriks risiko-kontrol untuk kas, pembelian, stok, dan retur.

## Evaluasi mandiri
1. Tunjukkan rumus dan asumsi yang digunakan.
2. Pisahkan fakta, estimasi, dan interpretasi.
3. Jelaskan dampak keputusan pada laba, kas, modal kerja, dan risiko.

## Catatan
Contoh angka merupakan latihan. Perlakuan pajak dan akuntansi aktual harus mengikuti standar serta ketentuan resmi yang berlaku.$lesson$, '["aset","liabilitas","pendapatan","beban","margin","arus kas"]'::jsonb, '{"brief":"Kasir dapat memberi diskon dan menyetujui void sendiri. Identifikasi risiko dan rancang pemisahan tugas.","title":"Pengendalian internal dan kepatuhan","discussion_questions":["Akun atau indikator apa yang terpengaruh?","Asumsi dan bukti apa yang diperlukan?","Apa risiko dan dampak keputusan terhadap kas serta laba?"]}'::jsonb, '[{"type":"analisis","prompt":"Kasir dapat memberi diskon dan menyetujui void sendiri. Identifikasi risiko dan rancang pemisahan tugas."},{"type":"praktikum","prompt":"Buat matriks risiko-kontrol untuk kas, pembelian, stok, dan retur."}]'::jsonb, '{"title":"Lab akuntansi dan keuangan ritel","inputs":["transaksi atau asumsi","harga dan biaya","periode analisis"],"outputs":["perhitungan","indikator keuangan","rekomendasi"],"description":"Buat matriks risiko-kontrol untuk kas, pembelian, stok, dan retur."}'::jsonb),
(16, $lesson$# Studi kasus keuangan dan keputusan bisnis

## Capaian pembelajaran
Mahasiswa mampu mencatat dan menganalisis transaksi, menyusun laporan keuangan dasar, menghitung indikator ritel, serta menggunakan informasi keuangan untuk keputusan bisnis.

## Materi inti
Studi kasus mengintegrasikan pencatatan, laporan, arus kas, persediaan, harga, anggaran, dan risiko. Mulai dari validasi data dan asumsi. Susun alternatif, hitung dampak keuangan, pertimbangkan dampak pelanggan dan pekerja, lalu rekomendasikan tindakan dengan indikator evaluasi.

Pisahkan fakta aktual dari proyeksi. Tampilkan sensitivitas dan batas model. Keputusan yang baik tidak hanya menghasilkan angka menarik, tetapi juga dapat dijalankan, diaudit, dan diperbaiki ketika bukti berubah.

## Studi kasus
Toko berencana membuka cabang kedua dengan arus kas terbatas. Buat analisis go/no-go.

## Praktikum
Tulis memo keputusan dengan laporan ringkas, skenario, risiko, dan KPI.

## Evaluasi mandiri
1. Tunjukkan rumus dan asumsi yang digunakan.
2. Pisahkan fakta, estimasi, dan interpretasi.
3. Jelaskan dampak keputusan pada laba, kas, modal kerja, dan risiko.

## Catatan
Contoh angka merupakan latihan. Perlakuan pajak dan akuntansi aktual harus mengikuti standar serta ketentuan resmi yang berlaku.$lesson$, '["aset","liabilitas","pendapatan","beban","margin","arus kas"]'::jsonb, '{"brief":"Toko berencana membuka cabang kedua dengan arus kas terbatas. Buat analisis go/no-go.","title":"Studi kasus keuangan dan keputusan bisnis","discussion_questions":["Akun atau indikator apa yang terpengaruh?","Asumsi dan bukti apa yang diperlukan?","Apa risiko dan dampak keputusan terhadap kas serta laba?"]}'::jsonb, '[{"type":"analisis","prompt":"Toko berencana membuka cabang kedua dengan arus kas terbatas. Buat analisis go/no-go."},{"type":"praktikum","prompt":"Tulis memo keputusan dengan laporan ringkas, skenario, risiko, dan KPI."}]'::jsonb, '{"title":"Lab akuntansi dan keuangan ritel","inputs":["transaksi atau asumsi","harga dan biaya","periode analisis"],"outputs":["perhitungan","indikator keuangan","rekomendasi"],"description":"Tulis memo keputusan dengan laporan ringkas, skenario, risiko, dan KPI."}'::jsonb)
) as v(chapter_number,content,key_terms,case_study,exercises,simulation) where c.document_id='1dd7872c-b6c5-4e1f-ac9b-e3c5053f0b27'::uuid and c.chapter_number=v.chapter_number;
insert into public.retail_course_sources (chapter_id,source_type,title,authors,publication,publication_year,url,citation,access_note)
select c.id,s.source_type,s.title,s.authors,s.publication,s.publication_year,s.url,s.citation,s.access_note from public.retail_course_chapters c cross join (values
('book','Principles of Financial Accounting','Mitchell Franklin, Patty Graybeal, and Dixon Cooper','OpenStax',2019,'https://openstax.org/details/books/principles-financial-accounting','Franklin, M., Graybeal, P., & Cooper, D. (2019). Principles of Financial Accounting. OpenStax.','Open textbook for introductory financial accounting.'),
('standard','Conceptual Framework for Financial Reporting','International Accounting Standards Board','IFRS Foundation',2018,'https://www.ifrs.org/issued-standards/list-of-standards/conceptual-framework/','International Accounting Standards Board. (2018). Conceptual Framework for Financial Reporting.','Consult current standards and local adoption requirements.')
) s(source_type,title,authors,publication,publication_year,url,citation,access_note) where c.document_id='1dd7872c-b6c5-4e1f-ac9b-e3c5053f0b27'::uuid and not exists(select 1 from public.retail_course_sources x where x.chapter_id=c.id and x.title=s.title);
update public.retail_learning_assessments set title='Evaluasi Kompetensi: Pengantar Akuntansi',questions='[{"id":"q1","prompt":"Apa persamaan dasar akuntansi?","options":[{"id":"a","label":"Aset = Liabilitas + Ekuitas","correct":true,"explanation":"Persamaan ini menunjukkan sumber pendanaan aset."},{"id":"b","label":"Aset = Pendapatan - Beban","correct":false,"explanation":"Pendapatan dan beban memengaruhi laba dan ekuitas, bukan persamaan dasar."},{"id":"c","label":"Kas = Laba","correct":false,"explanation":"Kas dan laba berbeda karena akrual dan transaksi nonkas."}]},{"id":"q2","prompt":"Apa fungsi neraca saldo?","options":[{"id":"a","label":"Memeriksa keseimbangan total debit dan kredit","correct":true,"explanation":"Keseimbangan tidak menjamin seluruh transaksi telah benar."},{"id":"b","label":"Menjamin semua transaksi tidak salah","correct":false,"explanation":"Kesalahan klasifikasi atau transaksi terlewat masih mungkin terjadi."},{"id":"c","label":"Menggantikan laporan arus kas","correct":false,"explanation":"Neraca saldo dan arus kas memiliki tujuan berbeda."}]},{"id":"q3","prompt":"Apa perbedaan margin dan markup?","options":[{"id":"a","label":"Margin dihitung dari harga jual, markup dari biaya","correct":true,"explanation":"Penyebut yang berbeda menghasilkan persentase berbeda."},{"id":"b","label":"Keduanya selalu sama","correct":false,"explanation":"Nilainya umumnya berbeda."},{"id":"c","label":"Markup dihitung dari omzet total","correct":false,"explanation":"Markup biasanya dibandingkan terhadap biaya barang."}]},{"id":"q4","prompt":"Mengapa bisnis yang untung dapat kekurangan kas?","options":[{"id":"a","label":"Kas terikat pada persediaan, piutang, atau kewajiban jatuh tempo","correct":true,"explanation":"Laba akrual tidak sama dengan saldo kas."},{"id":"b","label":"Laba selalu sama dengan kas","correct":false,"explanation":"Pengakuan pendapatan dan biaya dapat berbeda dari arus kas."},{"id":"c","label":"Karena persediaan tidak memengaruhi modal kerja","correct":false,"explanation":"Persediaan merupakan bagian penting modal kerja."}]},{"id":"q5","prompt":"Bagaimana menghitung BEP unit pada model sederhana?","options":[{"id":"a","label":"Biaya tetap dibagi kontribusi per unit","correct":true,"explanation":"Kontribusi per unit adalah harga neto dikurangi biaya variabel per unit."},{"id":"b","label":"Biaya tetap dikali harga jual","correct":false,"explanation":"Rumus tersebut tidak menghasilkan unit impas."},{"id":"c","label":"Omzet dibagi jumlah pemasok","correct":false,"explanation":"Jumlah pemasok tidak menentukan rumus BEP."}]}]'::jsonb,passing_score=70,updated_at=now() where document_id='1dd7872c-b6c5-4e1f-ac9b-e3c5053f0b27'::uuid;