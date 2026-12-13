-- ORBITRA teaching draft: Manajemen Keuangan, Semester 3.
-- Subject expert review required before publication.
update public.retail_course_chapters c set content=v.content,key_terms=v.key_terms,case_study=v.case_study,exercises=v.exercises,simulation=v.simulation,publication_status='review',updated_at=now() from (values
(1, $lesson$# Peran manajemen keuangan dalam ritel

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Manajemen keuangan memastikan keputusan investasi, pendanaan, dan modal kerja mendukung tujuan usaha. Dalam ritel, keputusan mencakup pembukaan cabang, pembelian stok, promosi, teknologi, tenaga kerja, dan pengelolaan kas. Fokusnya bukan hanya laba, tetapi juga likuiditas, risiko, dan nilai jangka panjang.

Manajer keuangan menghubungkan strategi dengan anggaran, forecast, kontrol, dan evaluasi. Informasi harus tepat waktu dan dapat ditelusuri. Bedakan hasil akuntansi historis dengan proyeksi yang bergantung asumsi.

## Studi kasus
Toko mencatat laba namun sering terlambat membayar pemasok. Jelaskan konflik antara profitabilitas dan likuiditas.

## Praktikum
Buat peta keputusan investasi, pendanaan, dan modal kerja untuk toko.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Peran manajemen keuangan dalam ritel","brief":"Toko mencatat laba namun sering terlambat membayar pemasok. Jelaskan konflik antara profitabilitas dan likuiditas.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Toko mencatat laba namun sering terlambat membayar pemasok. Jelaskan konflik antara profitabilitas dan likuiditas."},{"type":"praktikum","prompt":"Buat peta keputusan investasi, pendanaan, dan modal kerja untuk toko."}]'::jsonb, '{"title":"Lab keputusan keuangan ritel","description":"Buat peta keputusan investasi, pendanaan, dan modal kerja untuk toko.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(2, $lesson$# Analisis laporan keuangan untuk keputusan

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Laporan laba rugi, posisi keuangan, dan arus kas memberikan sudut pandang berbeda. Analisis dimulai dengan memeriksa periode, kebijakan, kelengkapan, dan konsistensi. Bandingkan tren, komposisi, serta rasio dengan konteks model usaha.

Rasio tidak boleh ditafsirkan sendiri. Margin yang tinggi dapat disertai stok lambat; current ratio tinggi dapat menunjukkan persediaan berlebih. Gunakan analisis horizontal, vertikal, dan rasio lalu hubungkan dengan operasi.

## Studi kasus
Penjualan tumbuh tetapi arus kas operasi turun. Tentukan pos dan rasio yang perlu diperiksa.

## Praktikum
Analisis laporan latihan selama tiga periode dan buat ringkasan manajemen.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Analisis laporan keuangan untuk keputusan","brief":"Penjualan tumbuh tetapi arus kas operasi turun. Tentukan pos dan rasio yang perlu diperiksa.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Penjualan tumbuh tetapi arus kas operasi turun. Tentukan pos dan rasio yang perlu diperiksa."},{"type":"praktikum","prompt":"Analisis laporan latihan selama tiga periode dan buat ringkasan manajemen."}]'::jsonb, '{"title":"Lab keputusan keuangan ritel","description":"Analisis laporan latihan selama tiga periode dan buat ringkasan manajemen.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(3, $lesson$# Perencanaan keuangan dan asumsi bisnis

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Perencanaan keuangan mengubah strategi menjadi proyeksi pendapatan, HPP, biaya, aset, kewajiban, dan kas. Asumsi utama ritel meliputi trafik, conversion, basket size, harga, bauran kategori, margin, hari persediaan, dan termin pemasok.

Pisahkan asumsi yang dapat dikendalikan dan faktor eksternal. Buat skenario serta sensitivitas agar manajemen memahami rentang hasil. Dokumentasikan sumber asumsi dan pemiliknya.

## Studi kasus
Rencana cabang baru hanya memakai pertumbuhan omzet optimistis. Perbaiki model.

## Praktikum
Susun proyeksi laba rugi, posisi keuangan, dan kas untuk 12 bulan.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Perencanaan keuangan dan asumsi bisnis","brief":"Rencana cabang baru hanya memakai pertumbuhan omzet optimistis. Perbaiki model.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Rencana cabang baru hanya memakai pertumbuhan omzet optimistis. Perbaiki model."},{"type":"praktikum","prompt":"Susun proyeksi laba rugi, posisi keuangan, dan kas untuk 12 bulan."}]'::jsonb, '{"title":"Lab keputusan keuangan ritel","description":"Susun proyeksi laba rugi, posisi keuangan, dan kas untuk 12 bulan.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(4, $lesson$# Manajemen modal kerja

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Modal kerja mengelola kas, piutang, persediaan, dan utang usaha untuk menjaga operasi. Ritel dapat memiliki penjualan tunai tetapi tetap kekurangan kas akibat pembelian stok terlalu awal, persediaan lambat, atau jatuh tempo pemasok. Siklus konversi kas menghubungkan hari persediaan, hari piutang, dan hari utang.

Optimasi modal kerja tidak berarti menunda kewajiban tanpa kesepakatan atau mengurangi stok kritis. Seimbangkan ketersediaan, biaya simpan, layanan, dan hubungan pemasok.

## Studi kasus
Persediaan meningkat menjelang musim ramai namun kas menipis. Buat rencana pembelian dan pembayaran.

## Praktikum
Hitung cash conversion cycle dan simulasi perubahan DIO serta DPO.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Manajemen modal kerja","brief":"Persediaan meningkat menjelang musim ramai namun kas menipis. Buat rencana pembelian dan pembayaran.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Persediaan meningkat menjelang musim ramai namun kas menipis. Buat rencana pembelian dan pembayaran."},{"type":"praktikum","prompt":"Hitung cash conversion cycle dan simulasi perubahan DIO serta DPO."}]'::jsonb, '{"title":"Lab keputusan keuangan ritel","description":"Hitung cash conversion cycle dan simulasi perubahan DIO serta DPO.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(5, $lesson$# Pengelolaan kas dan likuiditas

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Kas digunakan untuk membayar pemasok, upah, sewa, pajak, dan biaya harian. Pengelolaan kas mencakup proyeksi penerimaan/pengeluaran, saldo minimum, rekening, otorisasi, rekonsiliasi, dan fasilitas pendanaan darurat.

Forecast kas jangka pendek sebaiknya diperbarui dengan data aktual dan tanggal settlement. Pisahkan kas yang dibatasi penggunaannya dari kas bebas. Hindari menempatkan seluruh dana pada instrumen yang tidak likuid ketika kebutuhan operasi belum aman.

## Studi kasus
Settlement marketplace terlambat saat payroll jatuh tempo. Rancang prioritas dan mitigasi kas.

## Praktikum
Buat cash forecast mingguan 13 minggu dengan asumsi eksplisit.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Pengelolaan kas dan likuiditas","brief":"Settlement marketplace terlambat saat payroll jatuh tempo. Rancang prioritas dan mitigasi kas.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Settlement marketplace terlambat saat payroll jatuh tempo. Rancang prioritas dan mitigasi kas."},{"type":"praktikum","prompt":"Buat cash forecast mingguan 13 minggu dengan asumsi eksplisit."}]'::jsonb, '{"title":"Lab keputusan keuangan ritel","description":"Buat cash forecast mingguan 13 minggu dengan asumsi eksplisit.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(6, $lesson$# Piutang, utang, dan kebijakan kredit

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Piutang muncul dari penjualan kredit, sedangkan utang usaha timbul dari pembelian pemasok. Kebijakan kredit menetapkan kelayakan, limit, tenor, jaminan bila relevan, penagihan, dan eskalasi. Umur piutang dan utang membantu memantau keterlambatan.

Ritel yang melayani pelanggan bisnis perlu menilai risiko gagal bayar dan biaya administrasi. Diskon pembayaran awal harus dibandingkan dengan biaya pendanaan. Jangan mengubah tanggal jatuh tempo atau menghapus saldo tanpa otorisasi dan bukti.

## Studi kasus
Pelanggan grosir menunggak sementara pemasok menagih. Buat kebijakan kredit dan collection.

## Praktikum
Susun aging piutang, aging utang, dan prioritas penagihan.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Piutang, utang, dan kebijakan kredit","brief":"Pelanggan grosir menunggak sementara pemasok menagih. Buat kebijakan kredit dan collection.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pelanggan grosir menunggak sementara pemasok menagih. Buat kebijakan kredit dan collection."},{"type":"praktikum","prompt":"Susun aging piutang, aging utang, dan prioritas penagihan."}]'::jsonb, '{"title":"Lab keputusan keuangan ritel","description":"Susun aging piutang, aging utang, dan prioritas penagihan.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(7, $lesson$# Biaya modal dan struktur pendanaan

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Pendanaan dapat berasal dari modal pemilik, laba ditahan, pinjaman, leasing, atau investor. Setiap sumber memiliki biaya, risiko, jaminan, tenor, covenant, dan dampak kendali. Struktur modal perlu sesuai kemampuan arus kas dan ketahanan usaha.

Biaya modal merefleksikan biaya sumber dana dan risiko. Jangan membandingkan pinjaman hanya dari cicilan bulanan; periksa bunga efektif, biaya administrasi, penalti, jaminan, dan total pembayaran. Proyeksikan debt service coverage dengan skenario tekanan.

## Studi kasus
Toko memilih pinjaman jangka pendek untuk aset berumur panjang. Evaluasi mismatch tenor.

## Praktikum
Bandingkan alternatif pendanaan dengan biaya total dan risiko.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Biaya modal dan struktur pendanaan","brief":"Toko memilih pinjaman jangka pendek untuk aset berumur panjang. Evaluasi mismatch tenor.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Toko memilih pinjaman jangka pendek untuk aset berumur panjang. Evaluasi mismatch tenor."},{"type":"praktikum","prompt":"Bandingkan alternatif pendanaan dengan biaya total dan risiko."}]'::jsonb, '{"title":"Lab keputusan keuangan ritel","description":"Bandingkan alternatif pendanaan dengan biaya total dan risiko.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(8, $lesson$# Nilai waktu uang dan bunga

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Nilai waktu uang menyatakan nilai dana dipengaruhi waktu, risiko, dan tingkat pengembalian. Nilai masa depan dan nilai kini membantu membandingkan arus kas pada waktu berbeda. Bunga sederhana dihitung pada pokok awal; bunga majemuk memperhitungkan akumulasi bunga sesuai periode.

Pastikan tingkat bunga, periode, frekuensi kapitalisasi, dan arus kas dinyatakan konsisten. Untuk pembiayaan, pahami perbedaan suku bunga nominal dan efektif. Perhitungan merupakan model, bukan pengganti peninjauan kontrak.

## Studi kasus
Dua penawaran pinjaman memiliki nominal bunga berbeda dan periode kapitalisasi berbeda. Bandingkan secara adil.

## Praktikum
Hitung PV, FV, dan cicilan ilustratif dengan asumsi yang jelas.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Nilai waktu uang dan bunga","brief":"Dua penawaran pinjaman memiliki nominal bunga berbeda dan periode kapitalisasi berbeda. Bandingkan secara adil.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Dua penawaran pinjaman memiliki nominal bunga berbeda dan periode kapitalisasi berbeda. Bandingkan secara adil."},{"type":"praktikum","prompt":"Hitung PV, FV, dan cicilan ilustratif dengan asumsi yang jelas."}]'::jsonb, '{"title":"Lab keputusan keuangan ritel","description":"Hitung PV, FV, dan cicilan ilustratif dengan asumsi yang jelas.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(9, $lesson$# Capital budgeting dan evaluasi proyek

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Capital budgeting menilai investasi jangka panjang seperti renovasi, sistem POS, gudang, kendaraan, dan cabang. Proyeksi arus kas incremental harus memasukkan investasi awal, modal kerja, biaya operasi tambahan, pajak yang relevan, dan nilai sisa.

NPV membandingkan nilai kini arus kas dengan investasi; IRR adalah tingkat diskonto yang membuat NPV nol; payback mengukur waktu pemulihan modal. Setiap metode memiliki keterbatasan. Gunakan sensitivitas dan skenario, bukan satu estimasi pasti.

## Studi kasus
Investasi freezer mengurangi spoilage tetapi membutuhkan biaya energi. Susun analisis incremental.

## Praktikum
Hitung NPV, IRR, dan payback dari skenario latihan.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Capital budgeting dan evaluasi proyek","brief":"Investasi freezer mengurangi spoilage tetapi membutuhkan biaya energi. Susun analisis incremental.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Investasi freezer mengurangi spoilage tetapi membutuhkan biaya energi. Susun analisis incremental."},{"type":"praktikum","prompt":"Hitung NPV, IRR, dan payback dari skenario latihan."}]'::jsonb, '{"title":"Lab keputusan keuangan ritel","description":"Hitung NPV, IRR, dan payback dari skenario latihan.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(10, $lesson$# Risiko keuangan dan sensitivitas

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Risiko keuangan mencakup likuiditas, kredit, suku bunga, nilai tukar, konsentrasi pemasok, dan volatilitas permintaan. Identifikasi sumber risiko, kemungkinan, dampak, indikator dini, dan kontrol. Analisis sensitivitas mengubah satu asumsi; skenario mengubah beberapa asumsi secara koheren.

Rencana mitigasi dapat berupa buffer kas, diversifikasi pemasok, limit kredit, kontrak yang sesuai, atau penyesuaian stok. Jangan menggunakan hedging atau instrumen kompleks tanpa memahami eksposur dan biaya.

## Studi kasus
Kurs berubah saat toko mengimpor produk. Buat peta eksposur dan opsi mitigasi.

## Praktikum
Bangun matriks risiko dan stress test arus kas.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Risiko keuangan dan sensitivitas","brief":"Kurs berubah saat toko mengimpor produk. Buat peta eksposur dan opsi mitigasi.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Kurs berubah saat toko mengimpor produk. Buat peta eksposur dan opsi mitigasi."},{"type":"praktikum","prompt":"Bangun matriks risiko dan stress test arus kas."}]'::jsonb, '{"title":"Lab keputusan keuangan ritel","description":"Bangun matriks risiko dan stress test arus kas.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(11, $lesson$# Anggaran dan pengendalian kinerja

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Anggaran menetapkan target dan sumber daya, sedangkan kontrol membandingkan aktual dengan rencana. Anggaran penjualan perlu diterjemahkan ke pembelian, tenaga kerja, biaya toko, promosi, dan kas. Varians dapat disebabkan volume, harga, bauran, efisiensi, atau timing.

Gunakan rolling forecast saat kondisi berubah. Evaluasi tidak boleh hanya menyalahkan pemilik anggaran; periksa asumsi dan faktor eksternal. Tindakan korektif harus spesifik dan terukur.

## Studi kasus
Biaya logistik melonjak akibat perubahan rute. Pisahkan varians harga, volume, dan efisiensi.

## Praktikum
Buat budget-versus-actual dashboard dan rencana korektif.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Anggaran dan pengendalian kinerja","brief":"Biaya logistik melonjak akibat perubahan rute. Pisahkan varians harga, volume, dan efisiensi.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Biaya logistik melonjak akibat perubahan rute. Pisahkan varians harga, volume, dan efisiensi."},{"type":"praktikum","prompt":"Buat budget-versus-actual dashboard dan rencana korektif."}]'::jsonb, '{"title":"Lab keputusan keuangan ritel","description":"Buat budget-versus-actual dashboard dan rencana korektif.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(12, $lesson$# Keputusan harga, margin, dan profitabilitas

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Keputusan harga memengaruhi volume, margin, positioning, dan arus kas. Analisis harus menggunakan harga neto setelah diskon, HPP, biaya kanal, komisi, retur, dan biaya variabel. Contribution margin membantu mengukur dana yang tersedia untuk menutup biaya tetap dan laba.

Perubahan harga perlu diuji terhadap elastisitas dan respons pesaing. Jangan mengejar omzet jika setiap transaksi menghasilkan kontribusi negatif. Bauran produk dan promosi dapat mengubah margin total meskipun harga per SKU tetap.

## Studi kasus
Produk populer memiliki margin negatif setelah komisi marketplace. Tentukan opsi perbaikan.

## Praktikum
Simulasikan harga, diskon, biaya kanal, volume, dan contribution margin.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Keputusan harga, margin, dan profitabilitas","brief":"Produk populer memiliki margin negatif setelah komisi marketplace. Tentukan opsi perbaikan.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Produk populer memiliki margin negatif setelah komisi marketplace. Tentukan opsi perbaikan."},{"type":"praktikum","prompt":"Simulasikan harga, diskon, biaya kanal, volume, dan contribution margin."}]'::jsonb, '{"title":"Lab keputusan keuangan ritel","description":"Simulasikan harga, diskon, biaya kanal, volume, dan contribution margin.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(13, $lesson$# Profitabilitas cabang dan alokasi biaya

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Analisis cabang membandingkan pendapatan, HPP, biaya langsung, biaya bersama, aset, dan modal kerja. Biaya langsung dapat ditelusuri ke cabang; biaya bersama dialokasikan dengan dasar yang konsisten dan relevan. Jangan membebankan semua biaya pusat ke cabang tanpa metodologi.

Bandingkan cabang sejenis dan normalisasi terhadap luas, jam operasi, atau transaksi jika relevan. Ukur profitabilitas bersama kualitas layanan dan potensi pasar. Keputusan menutup cabang memerlukan analisis biaya yang dapat dihindari serta dampak jaringan.

## Studi kasus
Cabang kecil terlihat rugi setelah alokasi biaya pusat. Uji metode alokasi dan biaya yang benar-benar dapat dihindari.

## Praktikum
Buat segment reporting tiga cabang dan analisis contribution profit.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Profitabilitas cabang dan alokasi biaya","brief":"Cabang kecil terlihat rugi setelah alokasi biaya pusat. Uji metode alokasi dan biaya yang benar-benar dapat dihindari.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Cabang kecil terlihat rugi setelah alokasi biaya pusat. Uji metode alokasi dan biaya yang benar-benar dapat dihindari."},{"type":"praktikum","prompt":"Buat segment reporting tiga cabang dan analisis contribution profit."}]'::jsonb, '{"title":"Lab keputusan keuangan ritel","description":"Buat segment reporting tiga cabang dan analisis contribution profit.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(14, $lesson$# Pendanaan pertumbuhan dan ekspansi

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Ekspansi membutuhkan modal untuk stok awal, renovasi, deposit sewa, SDM, pemasaran, teknologi, dan modal kerja. Pertumbuhan yang cepat dapat menghabiskan kas sebelum cabang mencapai titik impas. Rencana pendanaan perlu menyelaraskan tenor sumber dana dengan umur aset dan arus kas proyek.

Tahapan ekspansi dapat memakai pilot, milestone, dan go/no-go. Tetapkan kebutuhan dana, batas kerugian, covenant, dan indikator kinerja. Pertimbangkan dampak dilusi kepemilikan jika menerima investor.

## Studi kasus
Rencana membuka tiga cabang sekaligus dengan kas terbatas. Buat alternatif bertahap.

## Praktikum
Susun model pendanaan dan cash runway untuk ekspansi.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Pendanaan pertumbuhan dan ekspansi","brief":"Rencana membuka tiga cabang sekaligus dengan kas terbatas. Buat alternatif bertahap.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Rencana membuka tiga cabang sekaligus dengan kas terbatas. Buat alternatif bertahap."},{"type":"praktikum","prompt":"Susun model pendanaan dan cash runway untuk ekspansi."}]'::jsonb, '{"title":"Lab keputusan keuangan ritel","description":"Susun model pendanaan dan cash runway untuk ekspansi.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(15, $lesson$# Tata kelola keuangan dan pengendalian internal

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Tata kelola keuangan menetapkan kewenangan, otorisasi, pelaporan, pengawasan, dan pengelolaan konflik kepentingan. Kontrol meliputi pemisahan tugas, limit transaksi, rekonsiliasi, audit trail, inventarisasi, dan review independen. Akses sistem mengikuti kebutuhan kerja.

Kebijakan harus jelas dan dijalankan secara konsisten. Fraud risk assessment membantu mengidentifikasi skema seperti vendor fiktif, pembayaran ganda, refund palsu, atau manipulasi stok. Kontrol yang baik perlu diuji efektivitasnya.

## Studi kasus
Satu orang membuat vendor, menyetujui faktur, dan mengirim pembayaran. Rancang segregasi tugas.

## Praktikum
Buat matriks otorisasi dan kontrol keuangan untuk toko multi-cabang.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Tata kelola keuangan dan pengendalian internal","brief":"Satu orang membuat vendor, menyetujui faktur, dan mengirim pembayaran. Rancang segregasi tugas.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Satu orang membuat vendor, menyetujui faktur, dan mengirim pembayaran. Rancang segregasi tugas."},{"type":"praktikum","prompt":"Buat matriks otorisasi dan kontrol keuangan untuk toko multi-cabang."}]'::jsonb, '{"title":"Lab keputusan keuangan ritel","description":"Buat matriks otorisasi dan kontrol keuangan untuk toko multi-cabang.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb),
(16, $lesson$# Proyek keputusan investasi dan keuangan ritel

## Capaian pembelajaran
Mahasiswa mampu menganalisis keputusan keuangan dan operasi ritel, menerapkan metode kuantitatif dasar, mengelola risiko, serta menyusun rekomendasi yang dapat diukur.

## Materi inti
Proyek akhir mengintegrasikan forecast, modal kerja, capital budgeting, risiko, pendanaan, dan KPI. Mulai dengan masalah keputusan, alternatif, data, dan asumsi. Hitung arus kas incremental serta dampak pada likuiditas dan operasi.

Rekomendasi harus menyertakan skenario downside, syarat go/no-go, pemilik tindakan, dan mekanisme evaluasi pascaimplementasi. Bedakan fakta historis dari proyeksi dan tampilkan sensitivitas. Model tidak menjamin hasil masa depan.

## Studi kasus
Manajemen mempertimbangkan pembukaan cabang atau investasi digital. Susun memo keputusan berbasis NPV dan risiko.

## Praktikum
Buat investment memo dengan proyeksi, skenario, risiko, dan KPI.

## Evaluasi mandiri
1. Identifikasi data, bukti, dan asumsi.
2. Tunjukkan metode atau proses yang digunakan.
3. Jelaskan risiko, dampak, dan indikator keberhasilan.

## Catatan akademik
Contoh merupakan latihan. Keputusan keuangan aktual memerlukan validasi data, asumsi, kontrak, serta ketentuan yang berlaku.$lesson$, '["ritel","analisis kinerja","risiko","perencanaan","pengendalian"]'::jsonb, '{"title":"Proyek keputusan investasi dan keuangan ritel","brief":"Manajemen mempertimbangkan pembukaan cabang atau investasi digital. Susun memo keputusan berbasis NPV dan risiko.","discussion_questions":["Data apa yang paling menentukan keputusan?","Apa risiko dan keterbatasan model?","Bagaimana menguji hasil dan tindak lanjut?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Manajemen mempertimbangkan pembukaan cabang atau investasi digital. Susun memo keputusan berbasis NPV dan risiko."},{"type":"praktikum","prompt":"Buat investment memo dengan proyeksi, skenario, risiko, dan KPI."}]'::jsonb, '{"title":"Lab keputusan keuangan ritel","description":"Buat investment memo dengan proyeksi, skenario, risiko, dan KPI.","inputs":["data operasional","asumsi dan batasan","target kinerja"],"outputs":["perhitungan atau rancangan proses","analisis risiko","rekomendasi"]}'::jsonb)
) as v(chapter_number,content,key_terms,case_study,exercises,simulation) where c.document_id='f007c8d1-d211-439e-bb95-ab84841611c0'::uuid and c.chapter_number=v.chapter_number;
insert into public.retail_course_sources (chapter_id,source_type,title,authors,publication,publication_year,url,citation,access_note)
select c.id,s.source_type,s.title,s.authors,s.publication,s.publication_year,s.url,s.citation,s.access_note from public.retail_course_chapters c cross join (values ('book','Principles of Finance','OpenStax','OpenStax',2022,'https://openstax.org/details/books/principles-finance','OpenStax. Principles of Finance.','Open textbook covering financial decision-making.'),('book','Fundamentals of Corporate Finance','Stephen A. Ross, Randolph W. Westerfield, and Bradford D. Jordan','McGraw Hill',2022,'https://www.mheducation.com/','Ross, Westerfield, & Jordan. Fundamentals of Corporate Finance.','Textbook reference; use institutional edition.'),('website','Otoritas Jasa Keuangan','Otoritas Jasa Keuangan Republik Indonesia','OJK',2025,'https://www.ojk.go.id/','OJK. Official financial-sector information.','Official source for regulated financial-sector information.')) s(source_type,title,authors,publication,publication_year,url,citation,access_note) where c.document_id='f007c8d1-d211-439e-bb95-ab84841611c0'::uuid and not exists(select 1 from public.retail_course_sources x where x.chapter_id=c.id and x.title=s.title);
update public.retail_learning_assessments set title='Evaluasi Kompetensi: Manajemen Keuangan',questions='[{"id":"q1","prompt":"Apa tujuan utama manajemen keuangan?","options":[{"id":"a","label":"Menyelaraskan proses, sumber daya, data, dan kontrol dengan kebutuhan pelanggan","correct":true,"explanation":"Kinerja ritel memerlukan koordinasi proses ujung ke ujung."},{"id":"b","label":"Mengejar satu KPI tanpa melihat dampak lain","correct":false,"explanation":"Optimasi satu metrik dapat merusak layanan atau kontrol."},{"id":"c","label":"Menghilangkan semua prosedur","correct":false,"explanation":"Prosedur yang tepat menjaga konsistensi dan keselamatan."}]},{"id":"q2","prompt":"Bagaimana menyelidiki selisih operasional?","options":[{"id":"a","label":"Telusuri bukti, alur proses, waktu, dan pihak terkait sebelum koreksi","correct":true,"explanation":"Investigasi berbasis bukti mencegah koreksi yang keliru."},{"id":"b","label":"Menghapus selisih dari sistem","correct":false,"explanation":"Selisih perlu dicatat dan ditindaklanjuti."},{"id":"c","label":"Menyalahkan staf tanpa pemeriksaan","correct":false,"explanation":"Akar sebab bisa berasal dari proses atau sistem."}]},{"id":"q3","prompt":"Mengapa KPI harus memiliki definisi dan pemilik?","options":[{"id":"a","label":"Agar pengukuran konsisten dan tindakan korektif jelas","correct":true,"explanation":"Definisi dan akuntabilitas membuat KPI dapat digunakan."},{"id":"b","label":"Agar target dapat diubah setelah hasil terlihat","correct":false,"explanation":"Perubahan target harus transparan dan terdokumentasi."},{"id":"c","label":"Agar tidak perlu memeriksa kualitas data","correct":false,"explanation":"Validitas data tetap diperlukan."}]},{"id":"q4","prompt":"Apa prinsip perbaikan proses yang baik?","options":[{"id":"a","label":"Tetapkan baseline, uji solusi, ukur hasil, lalu standardisasi","correct":true,"explanation":"Perbaikan perlu bukti dan pembelajaran."},{"id":"b","label":"Mengubah banyak hal sekaligus tanpa pengukuran","correct":false,"explanation":"Penyebab perubahan sulit diketahui."},{"id":"c","label":"Menghapus kontrol keselamatan untuk mempercepat proses","correct":false,"explanation":"Keselamatan dan kepatuhan tidak boleh dikorbankan."}]},{"id":"q5","prompt":"Apa yang harus diperhatikan saat merancang kapasitas?","options":[{"id":"a","label":"Variasi permintaan, waktu layanan, kompetensi, dan batas kerja aman","correct":true,"explanation":"Kapasitas harus memenuhi permintaan tanpa merusak layanan."},{"id":"b","label":"Rata-rata bulanan saja","correct":false,"explanation":"Puncak permintaan dan variasi interval perlu dipertimbangkan."},{"id":"c","label":"Jumlah pegawai tanpa melihat keterampilan","correct":false,"explanation":"Kompetensi juga menentukan kapasitas efektif."}]}]'::jsonb,passing_score=70,updated_at=now() where document_id='f007c8d1-d211-439e-bb95-ab84841611c0'::uuid;