-- ORBITRA teaching draft: Manajemen Ekspor Impor, Semester 5.
-- Trade compliance review required before publication or operational use.
update public.retail_course_chapters c set title=v.title,content=v.content,key_terms=v.key_terms,case_study=v.case_study,exercises=v.exercises,simulation=v.simulation,publication_status='review',updated_at=now() from (values
(1, 'Pengantar perdagangan internasional dan peran ritel', $lesson$# Pengantar perdagangan internasional dan peran ritel

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan mengevaluasi transaksi perdagangan internasional untuk kebutuhan ritel dengan memperhatikan dokumen, biaya, kepatuhan, dan risiko.

## Materi inti
Perdagangan internasional memungkinkan ritel memperoleh produk, bahan, dan pasar dari negara lain. Proses melibatkan eksportir, importir, freight forwarder, carrier, bank, perusahaan asuransi, bea cukai, dan otoritas sektoral. Keputusan harus menyeimbangkan harga, mutu, lead time, modal kerja, dan risiko.

Sebelum transaksi, tentukan tujuan, komoditas, negara asal/tujuan, volume, klasifikasi, izin, dan kemampuan distribusi. Perdagangan lintas batas bukan hanya pembelian murah; biaya kepatuhan dan keterlambatan dapat besar.

## Studi kasus
Produk impor murah memiliki biaya kepatuhan dan lead time tinggi. Hitung trade-off total.

## Praktikum
Buat peta pihak dan alur dokumen ekspor-impor.

## Evaluasi mandiri
1. Identifikasi komoditas, pihak, dan aturan yang relevan.
2. Verifikasi dokumen, biaya, dan asumsi.
3. Jelaskan risiko, mitigasi, dan pihak yang perlu dikonfirmasi.

## Catatan kepatuhan
Ketentuan ekspor-impor berubah menurut komoditas dan waktu. Verifikasi klasifikasi, tarif, izin, dan prosedur pada portal resmi Bea Cukai serta instansi sektoral sebelum transaksi nyata.$lesson$, '["HS Code","Incoterms","customs clearance","landed cost","freight","compliance"]'::jsonb, '{"title":"Pengantar perdagangan internasional dan peran ritel","brief":"Produk impor murah memiliki biaya kepatuhan dan lead time tinggi. Hitung trade-off total.","discussion_questions":["Dokumen dan aturan apa yang berlaku?","Bagaimana biaya total dan risiko dihitung?","Apa yang harus diverifikasi sebelum transaksi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Produk impor murah memiliki biaya kepatuhan dan lead time tinggi. Hitung trade-off total."},{"type":"praktikum","prompt":"Buat peta pihak dan alur dokumen ekspor-impor."}]'::jsonb, '{"title":"Lab perdagangan internasional","description":"Buat peta pihak dan alur dokumen ekspor-impor.","inputs":["komoditas dan negara","dokumen dan Incoterms","biaya dan jadwal"],"outputs":["checklist kepatuhan","landed cost","risk register"]}'::jsonb),
(2, 'Klasifikasi barang dan HS Code', $lesson$# Klasifikasi barang dan HS Code

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan mengevaluasi transaksi perdagangan internasional untuk kebutuhan ritel dengan memperhatikan dokumen, biaya, kepatuhan, dan risiko.

## Materi inti
HS Code mengklasifikasikan barang untuk kepabeanan dan statistik perdagangan. Klasifikasi mempertimbangkan karakter, bahan, fungsi, dan aturan interpretasi. Kode yang salah dapat memengaruhi tarif, larangan/pembatasan, dokumen, dan pemeriksaan.

Jangan menentukan kode hanya dari nama dagang. Gunakan uraian teknis, komposisi, katalog, dan konsultasi resmi bila perlu. Simpan dasar klasifikasi dan keputusan yang digunakan.

## Studi kasus
Produk memiliki bahan campuran dan kode HS diperdebatkan. Buat daftar bukti klasifikasi.

## Praktikum
Gunakan uraian teknis untuk menyiapkan analisis HS Code.

## Evaluasi mandiri
1. Identifikasi komoditas, pihak, dan aturan yang relevan.
2. Verifikasi dokumen, biaya, dan asumsi.
3. Jelaskan risiko, mitigasi, dan pihak yang perlu dikonfirmasi.

## Catatan kepatuhan
Ketentuan ekspor-impor berubah menurut komoditas dan waktu. Verifikasi klasifikasi, tarif, izin, dan prosedur pada portal resmi Bea Cukai serta instansi sektoral sebelum transaksi nyata.$lesson$, '["HS Code","Incoterms","customs clearance","landed cost","freight","compliance"]'::jsonb, '{"title":"Klasifikasi barang dan HS Code","brief":"Produk memiliki bahan campuran dan kode HS diperdebatkan. Buat daftar bukti klasifikasi.","discussion_questions":["Dokumen dan aturan apa yang berlaku?","Bagaimana biaya total dan risiko dihitung?","Apa yang harus diverifikasi sebelum transaksi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Produk memiliki bahan campuran dan kode HS diperdebatkan. Buat daftar bukti klasifikasi."},{"type":"praktikum","prompt":"Gunakan uraian teknis untuk menyiapkan analisis HS Code."}]'::jsonb, '{"title":"Lab perdagangan internasional","description":"Gunakan uraian teknis untuk menyiapkan analisis HS Code.","inputs":["komoditas dan negara","dokumen dan Incoterms","biaya dan jadwal"],"outputs":["checklist kepatuhan","landed cost","risk register"]}'::jsonb),
(3, 'Incoterms dan pembagian risiko', $lesson$# Incoterms dan pembagian risiko

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan mengevaluasi transaksi perdagangan internasional untuk kebutuhan ritel dengan memperhatikan dokumen, biaya, kepatuhan, dan risiko.

## Materi inti
Incoterms menetapkan pembagian kewajiban, biaya, dan risiko antara penjual dan pembeli pada titik tertentu. Aturan seperti EXW, FCA, FOB, CIF, CPT, CIP, DAP, dan DDP memiliki cakupan berbeda. Aturan harus menyebut versi dan named place yang tepat.

Incoterms tidak mengatur semua aspek kontrak seperti kepemilikan barang, pembayaran, atau mutu. Jangan memilih istilah hanya karena sering digunakan. Pastikan moda dan titik serah sesuai aturan.

## Studi kasus
Kontrak menyebut FOB tetapi pengiriman multimoda. Evaluasi ketepatan istilah.

## Praktikum
Bandingkan kewajiban pembeli dan penjual pada beberapa Incoterms.

## Evaluasi mandiri
1. Identifikasi komoditas, pihak, dan aturan yang relevan.
2. Verifikasi dokumen, biaya, dan asumsi.
3. Jelaskan risiko, mitigasi, dan pihak yang perlu dikonfirmasi.

## Catatan kepatuhan
Ketentuan ekspor-impor berubah menurut komoditas dan waktu. Verifikasi klasifikasi, tarif, izin, dan prosedur pada portal resmi Bea Cukai serta instansi sektoral sebelum transaksi nyata.$lesson$, '["HS Code","Incoterms","customs clearance","landed cost","freight","compliance"]'::jsonb, '{"title":"Incoterms dan pembagian risiko","brief":"Kontrak menyebut FOB tetapi pengiriman multimoda. Evaluasi ketepatan istilah.","discussion_questions":["Dokumen dan aturan apa yang berlaku?","Bagaimana biaya total dan risiko dihitung?","Apa yang harus diverifikasi sebelum transaksi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Kontrak menyebut FOB tetapi pengiriman multimoda. Evaluasi ketepatan istilah."},{"type":"praktikum","prompt":"Bandingkan kewajiban pembeli dan penjual pada beberapa Incoterms."}]'::jsonb, '{"title":"Lab perdagangan internasional","description":"Bandingkan kewajiban pembeli dan penjual pada beberapa Incoterms.","inputs":["komoditas dan negara","dokumen dan Incoterms","biaya dan jadwal"],"outputs":["checklist kepatuhan","landed cost","risk register"]}'::jsonb),
(4, 'Perencanaan ekspor dan analisis pasar tujuan', $lesson$# Perencanaan ekspor dan analisis pasar tujuan

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan mengevaluasi transaksi perdagangan internasional untuk kebutuhan ritel dengan memperhatikan dokumen, biaya, kepatuhan, dan risiko.

## Materi inti
Perencanaan ekspor dimulai dari analisis permintaan, regulasi negara tujuan, pesaing, harga, saluran distribusi, dan kemampuan pasokan. Riset pasar harus memeriksa standar produk, label, bahasa, sertifikasi, dan preferensi pelanggan.

Hitung harga ekspor dengan biaya produksi, pengemasan, dokumen, transportasi, asuransi, bea, dan margin. Validasi mitra dan metode pembayaran. Jangan menganggap produk yang legal dijual di Indonesia otomatis dapat masuk negara lain.

## Studi kasus
Produk lokal ingin diekspor ke pasar baru. Buat market-entry checklist.

## Praktikum
Buat market-entry brief untuk satu negara tujuan.

## Evaluasi mandiri
1. Identifikasi komoditas, pihak, dan aturan yang relevan.
2. Verifikasi dokumen, biaya, dan asumsi.
3. Jelaskan risiko, mitigasi, dan pihak yang perlu dikonfirmasi.

## Catatan kepatuhan
Ketentuan ekspor-impor berubah menurut komoditas dan waktu. Verifikasi klasifikasi, tarif, izin, dan prosedur pada portal resmi Bea Cukai serta instansi sektoral sebelum transaksi nyata.$lesson$, '["HS Code","Incoterms","customs clearance","landed cost","freight","compliance"]'::jsonb, '{"title":"Perencanaan ekspor dan analisis pasar tujuan","brief":"Produk lokal ingin diekspor ke pasar baru. Buat market-entry checklist.","discussion_questions":["Dokumen dan aturan apa yang berlaku?","Bagaimana biaya total dan risiko dihitung?","Apa yang harus diverifikasi sebelum transaksi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Produk lokal ingin diekspor ke pasar baru. Buat market-entry checklist."},{"type":"praktikum","prompt":"Buat market-entry brief untuk satu negara tujuan."}]'::jsonb, '{"title":"Lab perdagangan internasional","description":"Buat market-entry brief untuk satu negara tujuan.","inputs":["komoditas dan negara","dokumen dan Incoterms","biaya dan jadwal"],"outputs":["checklist kepatuhan","landed cost","risk register"]}'::jsonb),
(5, 'Perizinan ekspor dan kepatuhan asal barang', $lesson$# Perizinan ekspor dan kepatuhan asal barang

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan mengevaluasi transaksi perdagangan internasional untuk kebutuhan ritel dengan memperhatikan dokumen, biaya, kepatuhan, dan risiko.

## Materi inti
Perizinan ekspor dapat bergantung pada komoditas, status pelaku usaha, negara tujuan, dan aturan sektoral. Barang tertentu memerlukan izin, rekomendasi, sertifikat, atau pembatasan. Ketentuan dapat berubah sehingga harus diperiksa pada sumber pemerintah terkini.

Pastikan data eksportir, HS Code, asal barang, dan dokumen konsisten. Simpan bukti pemenuhan persyaratan dan jangan membuat deklarasi yang tidak sesuai fakta.

## Studi kasus
Produk termasuk kategori terbatas. Susun due diligence perizinan.

## Praktikum
Susun regulatory checklist berbasis komoditas.

## Evaluasi mandiri
1. Identifikasi komoditas, pihak, dan aturan yang relevan.
2. Verifikasi dokumen, biaya, dan asumsi.
3. Jelaskan risiko, mitigasi, dan pihak yang perlu dikonfirmasi.

## Catatan kepatuhan
Ketentuan ekspor-impor berubah menurut komoditas dan waktu. Verifikasi klasifikasi, tarif, izin, dan prosedur pada portal resmi Bea Cukai serta instansi sektoral sebelum transaksi nyata.$lesson$, '["HS Code","Incoterms","customs clearance","landed cost","freight","compliance"]'::jsonb, '{"title":"Perizinan ekspor dan kepatuhan asal barang","brief":"Produk termasuk kategori terbatas. Susun due diligence perizinan.","discussion_questions":["Dokumen dan aturan apa yang berlaku?","Bagaimana biaya total dan risiko dihitung?","Apa yang harus diverifikasi sebelum transaksi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Produk termasuk kategori terbatas. Susun due diligence perizinan."},{"type":"praktikum","prompt":"Susun regulatory checklist berbasis komoditas."}]'::jsonb, '{"title":"Lab perdagangan internasional","description":"Susun regulatory checklist berbasis komoditas.","inputs":["komoditas dan negara","dokumen dan Incoterms","biaya dan jadwal"],"outputs":["checklist kepatuhan","landed cost","risk register"]}'::jsonb),
(6, 'Dokumen ekspor dan proses kepabeanan', $lesson$# Dokumen ekspor dan proses kepabeanan

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan mengevaluasi transaksi perdagangan internasional untuk kebutuhan ritel dengan memperhatikan dokumen, biaya, kepatuhan, dan risiko.

## Materi inti
Dokumen ekspor dapat mencakup commercial invoice, packing list, dokumen angkut, pemberitahuan ekspor, certificate of origin, sertifikat mutu atau karantina bila relevan. Dokumen harus konsisten pada uraian, jumlah, berat, nilai, pihak, dan negara asal.

Kesalahan dapat menyebabkan pemeriksaan, biaya, atau penundaan. Gunakan checklist pra-pengapalan dan proses review dua pihak. Persyaratan aktual bergantung komoditas dan aturan.

## Studi kasus
Invoice dan packing list memiliki berat berbeda. Buat proses koreksi dokumen.

## Praktikum
Buat document checklist ekspor dan validasi data.

## Evaluasi mandiri
1. Identifikasi komoditas, pihak, dan aturan yang relevan.
2. Verifikasi dokumen, biaya, dan asumsi.
3. Jelaskan risiko, mitigasi, dan pihak yang perlu dikonfirmasi.

## Catatan kepatuhan
Ketentuan ekspor-impor berubah menurut komoditas dan waktu. Verifikasi klasifikasi, tarif, izin, dan prosedur pada portal resmi Bea Cukai serta instansi sektoral sebelum transaksi nyata.$lesson$, '["HS Code","Incoterms","customs clearance","landed cost","freight","compliance"]'::jsonb, '{"title":"Dokumen ekspor dan proses kepabeanan","brief":"Invoice dan packing list memiliki berat berbeda. Buat proses koreksi dokumen.","discussion_questions":["Dokumen dan aturan apa yang berlaku?","Bagaimana biaya total dan risiko dihitung?","Apa yang harus diverifikasi sebelum transaksi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Invoice dan packing list memiliki berat berbeda. Buat proses koreksi dokumen."},{"type":"praktikum","prompt":"Buat document checklist ekspor dan validasi data."}]'::jsonb, '{"title":"Lab perdagangan internasional","description":"Buat document checklist ekspor dan validasi data.","inputs":["komoditas dan negara","dokumen dan Incoterms","biaya dan jadwal"],"outputs":["checklist kepatuhan","landed cost","risk register"]}'::jsonb),
(7, 'Perencanaan impor dan evaluasi pemasok global', $lesson$# Perencanaan impor dan evaluasi pemasok global

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan mengevaluasi transaksi perdagangan internasional untuk kebutuhan ritel dengan memperhatikan dokumen, biaya, kepatuhan, dan risiko.

## Materi inti
Impor perlu mengevaluasi pemasok, spesifikasi, kapasitas, reliabilitas, negara asal, lead time, risiko geopolitik, dan biaya total. Due diligence memeriksa identitas, legalitas, referensi, mutu, dan ketentuan pembayaran.

Sourcing global dapat mengurangi harga unit tetapi menambah modal dalam perjalanan, persediaan pengaman, dan risiko mata uang. Bandingkan dengan alternatif lokal secara total cost of ownership.

## Studi kasus
Pemasok global menawarkan harga rendah tetapi tidak memiliki rekam jejak. Evaluasi.

## Praktikum
Buat supplier due diligence scorecard.

## Evaluasi mandiri
1. Identifikasi komoditas, pihak, dan aturan yang relevan.
2. Verifikasi dokumen, biaya, dan asumsi.
3. Jelaskan risiko, mitigasi, dan pihak yang perlu dikonfirmasi.

## Catatan kepatuhan
Ketentuan ekspor-impor berubah menurut komoditas dan waktu. Verifikasi klasifikasi, tarif, izin, dan prosedur pada portal resmi Bea Cukai serta instansi sektoral sebelum transaksi nyata.$lesson$, '["HS Code","Incoterms","customs clearance","landed cost","freight","compliance"]'::jsonb, '{"title":"Perencanaan impor dan evaluasi pemasok global","brief":"Pemasok global menawarkan harga rendah tetapi tidak memiliki rekam jejak. Evaluasi.","discussion_questions":["Dokumen dan aturan apa yang berlaku?","Bagaimana biaya total dan risiko dihitung?","Apa yang harus diverifikasi sebelum transaksi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pemasok global menawarkan harga rendah tetapi tidak memiliki rekam jejak. Evaluasi."},{"type":"praktikum","prompt":"Buat supplier due diligence scorecard."}]'::jsonb, '{"title":"Lab perdagangan internasional","description":"Buat supplier due diligence scorecard.","inputs":["komoditas dan negara","dokumen dan Incoterms","biaya dan jadwal"],"outputs":["checklist kepatuhan","landed cost","risk register"]}'::jsonb),
(8, 'Kontrak internasional dan metode pembayaran', $lesson$# Kontrak internasional dan metode pembayaran

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan mengevaluasi transaksi perdagangan internasional untuk kebutuhan ritel dengan memperhatikan dokumen, biaya, kepatuhan, dan risiko.

## Materi inti
Kontrak internasional mengatur barang, spesifikasi, harga, kuantitas, pengiriman, Incoterms, pembayaran, inspeksi, klaim, force majeure, hukum yang berlaku, dan penyelesaian sengketa. Metode pembayaran dapat mencakup advance payment, open account, documentary collection, atau letter of credit.

Risiko pihak lawan, dokumen, dan negara perlu dinilai. Jangan menandatangani kontrak yang tidak dipahami atau tanpa kewenangan. Untuk transaksi besar, minta review hukum dan perbankan.

## Studi kasus
Letter of credit memiliki dokumen yang tidak cocok. Identifikasi risiko.

## Praktikum
Bandingkan metode pembayaran dan risiko pihak lawan.

## Evaluasi mandiri
1. Identifikasi komoditas, pihak, dan aturan yang relevan.
2. Verifikasi dokumen, biaya, dan asumsi.
3. Jelaskan risiko, mitigasi, dan pihak yang perlu dikonfirmasi.

## Catatan kepatuhan
Ketentuan ekspor-impor berubah menurut komoditas dan waktu. Verifikasi klasifikasi, tarif, izin, dan prosedur pada portal resmi Bea Cukai serta instansi sektoral sebelum transaksi nyata.$lesson$, '["HS Code","Incoterms","customs clearance","landed cost","freight","compliance"]'::jsonb, '{"title":"Kontrak internasional dan metode pembayaran","brief":"Letter of credit memiliki dokumen yang tidak cocok. Identifikasi risiko.","discussion_questions":["Dokumen dan aturan apa yang berlaku?","Bagaimana biaya total dan risiko dihitung?","Apa yang harus diverifikasi sebelum transaksi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Letter of credit memiliki dokumen yang tidak cocok. Identifikasi risiko."},{"type":"praktikum","prompt":"Bandingkan metode pembayaran dan risiko pihak lawan."}]'::jsonb, '{"title":"Lab perdagangan internasional","description":"Bandingkan metode pembayaran dan risiko pihak lawan.","inputs":["komoditas dan negara","dokumen dan Incoterms","biaya dan jadwal"],"outputs":["checklist kepatuhan","landed cost","risk register"]}'::jsonb),
(9, 'Dokumen impor, PIB, dan customs clearance', $lesson$# Dokumen impor, PIB, dan customs clearance

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan mengevaluasi transaksi perdagangan internasional untuk kebutuhan ritel dengan memperhatikan dokumen, biaya, kepatuhan, dan risiko.

## Materi inti
Dokumen impor meliputi invoice, packing list, dokumen angkut, asal barang, izin sektoral, dan pemberitahuan impor sesuai sistem yang berlaku. Customs clearance membutuhkan kesesuaian data dan pembayaran kewajiban yang benar.

Importir perlu mengelola dokumen sejak sebelum barang berangkat. Periksa jadwal, nomor kontainer, berat, nilai, HS Code, dan dokumen pendukung. Gunakan sumber resmi bea cukai untuk prosedur aktual.

## Studi kasus
Barang tiba sebelum dokumen izin lengkap. Susun langkah mitigasi.

## Praktikum
Buat timeline customs clearance dan kontrol dokumen.

## Evaluasi mandiri
1. Identifikasi komoditas, pihak, dan aturan yang relevan.
2. Verifikasi dokumen, biaya, dan asumsi.
3. Jelaskan risiko, mitigasi, dan pihak yang perlu dikonfirmasi.

## Catatan kepatuhan
Ketentuan ekspor-impor berubah menurut komoditas dan waktu. Verifikasi klasifikasi, tarif, izin, dan prosedur pada portal resmi Bea Cukai serta instansi sektoral sebelum transaksi nyata.$lesson$, '["HS Code","Incoterms","customs clearance","landed cost","freight","compliance"]'::jsonb, '{"title":"Dokumen impor, PIB, dan customs clearance","brief":"Barang tiba sebelum dokumen izin lengkap. Susun langkah mitigasi.","discussion_questions":["Dokumen dan aturan apa yang berlaku?","Bagaimana biaya total dan risiko dihitung?","Apa yang harus diverifikasi sebelum transaksi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Barang tiba sebelum dokumen izin lengkap. Susun langkah mitigasi."},{"type":"praktikum","prompt":"Buat timeline customs clearance dan kontrol dokumen."}]'::jsonb, '{"title":"Lab perdagangan internasional","description":"Buat timeline customs clearance dan kontrol dokumen.","inputs":["komoditas dan negara","dokumen dan Incoterms","biaya dan jadwal"],"outputs":["checklist kepatuhan","landed cost","risk register"]}'::jsonb),
(10, 'Tarif, bea masuk, pajak, dan landed cost', $lesson$# Tarif, bea masuk, pajak, dan landed cost

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan mengevaluasi transaksi perdagangan internasional untuk kebutuhan ritel dengan memperhatikan dokumen, biaya, kepatuhan, dan risiko.

## Materi inti
Bea masuk dan pajak impor bergantung pada klasifikasi, nilai pabean, asal barang, fasilitas, dan aturan. Landed cost mencakup harga barang, freight, insurance, bea, pajak, handling, biaya pelabuhan, dan biaya distribusi domestik.

Jangan memakai tarif atau nilai tukar tanpa tanggal dan sumber. Buat skenario kurs, tarif, keterlambatan, dan biaya tambahan. Konsultasikan perhitungan aktual dengan ahli kepabeanan/pajak.

## Studi kasus
Nilai tukar berubah sebelum clearance. Hitung skenario landed cost.

## Praktikum
Hitung landed cost dengan skenario kurs dan tarif.

## Evaluasi mandiri
1. Identifikasi komoditas, pihak, dan aturan yang relevan.
2. Verifikasi dokumen, biaya, dan asumsi.
3. Jelaskan risiko, mitigasi, dan pihak yang perlu dikonfirmasi.

## Catatan kepatuhan
Ketentuan ekspor-impor berubah menurut komoditas dan waktu. Verifikasi klasifikasi, tarif, izin, dan prosedur pada portal resmi Bea Cukai serta instansi sektoral sebelum transaksi nyata.$lesson$, '["HS Code","Incoterms","customs clearance","landed cost","freight","compliance"]'::jsonb, '{"title":"Tarif, bea masuk, pajak, dan landed cost","brief":"Nilai tukar berubah sebelum clearance. Hitung skenario landed cost.","discussion_questions":["Dokumen dan aturan apa yang berlaku?","Bagaimana biaya total dan risiko dihitung?","Apa yang harus diverifikasi sebelum transaksi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Nilai tukar berubah sebelum clearance. Hitung skenario landed cost."},{"type":"praktikum","prompt":"Hitung landed cost dengan skenario kurs dan tarif."}]'::jsonb, '{"title":"Lab perdagangan internasional","description":"Hitung landed cost dengan skenario kurs dan tarif.","inputs":["komoditas dan negara","dokumen dan Incoterms","biaya dan jadwal"],"outputs":["checklist kepatuhan","landed cost","risk register"]}'::jsonb),
(11, 'Transportasi internasional dan freight forwarding', $lesson$# Transportasi internasional dan freight forwarding

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan mengevaluasi transaksi perdagangan internasional untuk kebutuhan ritel dengan memperhatikan dokumen, biaya, kepatuhan, dan risiko.

## Materi inti
Freight forwarding mengoordinasikan moda, booking, dokumen, konsolidasi, dan pelacakan. Pilihan laut, udara, darat, atau multimoda bergantung volume, urgensi, karakter barang, biaya, dan reliabilitas.

Periksa chargeable weight, cut-off, transshipment, demurrage, detention, dan free time. Bandingkan penawaran secara apples-to-apples. Ukur on-time delivery, damage rate, dan total biaya.

## Studi kasus
Freight murah memiliki banyak transshipment. Bandingkan biaya dan risiko.

## Praktikum
Bandingkan penawaran freight forwarder.

## Evaluasi mandiri
1. Identifikasi komoditas, pihak, dan aturan yang relevan.
2. Verifikasi dokumen, biaya, dan asumsi.
3. Jelaskan risiko, mitigasi, dan pihak yang perlu dikonfirmasi.

## Catatan kepatuhan
Ketentuan ekspor-impor berubah menurut komoditas dan waktu. Verifikasi klasifikasi, tarif, izin, dan prosedur pada portal resmi Bea Cukai serta instansi sektoral sebelum transaksi nyata.$lesson$, '["HS Code","Incoterms","customs clearance","landed cost","freight","compliance"]'::jsonb, '{"title":"Transportasi internasional dan freight forwarding","brief":"Freight murah memiliki banyak transshipment. Bandingkan biaya dan risiko.","discussion_questions":["Dokumen dan aturan apa yang berlaku?","Bagaimana biaya total dan risiko dihitung?","Apa yang harus diverifikasi sebelum transaksi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Freight murah memiliki banyak transshipment. Bandingkan biaya dan risiko."},{"type":"praktikum","prompt":"Bandingkan penawaran freight forwarder."}]'::jsonb, '{"title":"Lab perdagangan internasional","description":"Bandingkan penawaran freight forwarder.","inputs":["komoditas dan negara","dokumen dan Incoterms","biaya dan jadwal"],"outputs":["checklist kepatuhan","landed cost","risk register"]}'::jsonb),
(12, 'Asuransi kargo dan manajemen risiko pengiriman', $lesson$# Asuransi kargo dan manajemen risiko pengiriman

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan mengevaluasi transaksi perdagangan internasional untuk kebutuhan ritel dengan memperhatikan dokumen, biaya, kepatuhan, dan risiko.

## Materi inti
Asuransi kargo melindungi risiko tertentu selama perjalanan sesuai polis dan pengecualian. Nilai pertanggungan, deductible, periode, rute, jenis barang, dan prosedur klaim perlu dipahami. Tidak semua kerugian otomatis dijamin.

Dokumentasikan kondisi barang sebelum pengiriman, saat stuffing, dan saat penerimaan. Laporkan insiden sesuai tenggat polis. Risiko dapat dikurangi dengan kemasan, segel, pemilihan carrier, dan monitoring.

## Studi kasus
Kontainer rusak dan klaim terlambat. Susun bukti dan prosedur.

## Praktikum
Buat cargo risk register dan checklist klaim.

## Evaluasi mandiri
1. Identifikasi komoditas, pihak, dan aturan yang relevan.
2. Verifikasi dokumen, biaya, dan asumsi.
3. Jelaskan risiko, mitigasi, dan pihak yang perlu dikonfirmasi.

## Catatan kepatuhan
Ketentuan ekspor-impor berubah menurut komoditas dan waktu. Verifikasi klasifikasi, tarif, izin, dan prosedur pada portal resmi Bea Cukai serta instansi sektoral sebelum transaksi nyata.$lesson$, '["HS Code","Incoterms","customs clearance","landed cost","freight","compliance"]'::jsonb, '{"title":"Asuransi kargo dan manajemen risiko pengiriman","brief":"Kontainer rusak dan klaim terlambat. Susun bukti dan prosedur.","discussion_questions":["Dokumen dan aturan apa yang berlaku?","Bagaimana biaya total dan risiko dihitung?","Apa yang harus diverifikasi sebelum transaksi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Kontainer rusak dan klaim terlambat. Susun bukti dan prosedur."},{"type":"praktikum","prompt":"Buat cargo risk register dan checklist klaim."}]'::jsonb, '{"title":"Lab perdagangan internasional","description":"Buat cargo risk register dan checklist klaim.","inputs":["komoditas dan negara","dokumen dan Incoterms","biaya dan jadwal"],"outputs":["checklist kepatuhan","landed cost","risk register"]}'::jsonb),
(13, 'Kualitas, inspeksi, dan klaim perdagangan', $lesson$# Kualitas, inspeksi, dan klaim perdagangan

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan mengevaluasi transaksi perdagangan internasional untuk kebutuhan ritel dengan memperhatikan dokumen, biaya, kepatuhan, dan risiko.

## Materi inti
Inspeksi memastikan jumlah, mutu, kemasan, label, dan spesifikasi sesuai kontrak. Sampling plan dan acceptance criteria harus disepakati. Sertifikat inspeksi tidak menghilangkan kebutuhan pemeriksaan dokumen dan traceability.

Klaim perlu kronologi, bukti foto, laporan surveyor bila relevan, dokumen angkut, dan komunikasi. Patuhi tenggat pemberitahuan. Pisahkan barang yang diperselisihkan agar tidak dijual sebelum keputusan.

## Studi kasus
Barang gagal inspeksi setelah tiba. Buat klaim dan disposition.

## Praktikum
Susun inspection plan dan non-conformity report.

## Evaluasi mandiri
1. Identifikasi komoditas, pihak, dan aturan yang relevan.
2. Verifikasi dokumen, biaya, dan asumsi.
3. Jelaskan risiko, mitigasi, dan pihak yang perlu dikonfirmasi.

## Catatan kepatuhan
Ketentuan ekspor-impor berubah menurut komoditas dan waktu. Verifikasi klasifikasi, tarif, izin, dan prosedur pada portal resmi Bea Cukai serta instansi sektoral sebelum transaksi nyata.$lesson$, '["HS Code","Incoterms","customs clearance","landed cost","freight","compliance"]'::jsonb, '{"title":"Kualitas, inspeksi, dan klaim perdagangan","brief":"Barang gagal inspeksi setelah tiba. Buat klaim dan disposition.","discussion_questions":["Dokumen dan aturan apa yang berlaku?","Bagaimana biaya total dan risiko dihitung?","Apa yang harus diverifikasi sebelum transaksi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Barang gagal inspeksi setelah tiba. Buat klaim dan disposition."},{"type":"praktikum","prompt":"Susun inspection plan dan non-conformity report."}]'::jsonb, '{"title":"Lab perdagangan internasional","description":"Susun inspection plan dan non-conformity report.","inputs":["komoditas dan negara","dokumen dan Incoterms","biaya dan jadwal"],"outputs":["checklist kepatuhan","landed cost","risk register"]}'::jsonb),
(14, 'Logistik pelabuhan, kontainer, dan last mile', $lesson$# Logistik pelabuhan, kontainer, dan last mile

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan mengevaluasi transaksi perdagangan internasional untuk kebutuhan ritel dengan memperhatikan dokumen, biaya, kepatuhan, dan risiko.

## Materi inti
Pelabuhan mengelola kapal, kontainer, terminal, dokumen, pemeriksaan, dan arus barang. Keterlambatan dapat menimbulkan demurrage, detention, storage, dan biaya lain. Perencanaan harus menghubungkan jadwal kapal dengan kesiapan dokumen dan fasilitas penerimaan.

Setelah clearance, rencanakan drayage, gudang, distribusi, dan penerimaan toko. Kontainer dan barang harus ditangani sesuai berat, jenis, dan keselamatan.

## Studi kasus
Kontainer terlambat keluar pelabuhan. Hitung potensi biaya dan perbaikan jadwal.

## Praktikum
Buat port-to-warehouse timeline dan biaya tambahan.

## Evaluasi mandiri
1. Identifikasi komoditas, pihak, dan aturan yang relevan.
2. Verifikasi dokumen, biaya, dan asumsi.
3. Jelaskan risiko, mitigasi, dan pihak yang perlu dikonfirmasi.

## Catatan kepatuhan
Ketentuan ekspor-impor berubah menurut komoditas dan waktu. Verifikasi klasifikasi, tarif, izin, dan prosedur pada portal resmi Bea Cukai serta instansi sektoral sebelum transaksi nyata.$lesson$, '["HS Code","Incoterms","customs clearance","landed cost","freight","compliance"]'::jsonb, '{"title":"Logistik pelabuhan, kontainer, dan last mile","brief":"Kontainer terlambat keluar pelabuhan. Hitung potensi biaya dan perbaikan jadwal.","discussion_questions":["Dokumen dan aturan apa yang berlaku?","Bagaimana biaya total dan risiko dihitung?","Apa yang harus diverifikasi sebelum transaksi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Kontainer terlambat keluar pelabuhan. Hitung potensi biaya dan perbaikan jadwal."},{"type":"praktikum","prompt":"Buat port-to-warehouse timeline dan biaya tambahan."}]'::jsonb, '{"title":"Lab perdagangan internasional","description":"Buat port-to-warehouse timeline dan biaya tambahan.","inputs":["komoditas dan negara","dokumen dan Incoterms","biaya dan jadwal"],"outputs":["checklist kepatuhan","landed cost","risk register"]}'::jsonb),
(15, 'Kepatuhan, sanksi, dan keberlanjutan perdagangan', $lesson$# Kepatuhan, sanksi, dan keberlanjutan perdagangan

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan mengevaluasi transaksi perdagangan internasional untuk kebutuhan ritel dengan memperhatikan dokumen, biaya, kepatuhan, dan risiko.

## Materi inti
Kepatuhan perdagangan mencakup larangan/pembatasan, sanksi, anti-penyuapan, asal barang, ketentuan produk, lingkungan, dan hak pekerja pada rantai pasok. Due diligence harus proporsional terhadap komoditas dan negara.

Periksa sumber resmi, daftar pembatasan yang berlaku, dan kontrak. Klaim keberlanjutan harus didukung data. Jangan menyamarkan asal barang atau nilai transaksi.

## Studi kasus
Pemasok tidak dapat membuktikan asal bahan. Evaluasi kepatuhan dan risiko.

## Praktikum
Buat compliance checklist untuk asal barang dan sanksi.

## Evaluasi mandiri
1. Identifikasi komoditas, pihak, dan aturan yang relevan.
2. Verifikasi dokumen, biaya, dan asumsi.
3. Jelaskan risiko, mitigasi, dan pihak yang perlu dikonfirmasi.

## Catatan kepatuhan
Ketentuan ekspor-impor berubah menurut komoditas dan waktu. Verifikasi klasifikasi, tarif, izin, dan prosedur pada portal resmi Bea Cukai serta instansi sektoral sebelum transaksi nyata.$lesson$, '["HS Code","Incoterms","customs clearance","landed cost","freight","compliance"]'::jsonb, '{"title":"Kepatuhan, sanksi, dan keberlanjutan perdagangan","brief":"Pemasok tidak dapat membuktikan asal bahan. Evaluasi kepatuhan dan risiko.","discussion_questions":["Dokumen dan aturan apa yang berlaku?","Bagaimana biaya total dan risiko dihitung?","Apa yang harus diverifikasi sebelum transaksi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pemasok tidak dapat membuktikan asal bahan. Evaluasi kepatuhan dan risiko."},{"type":"praktikum","prompt":"Buat compliance checklist untuk asal barang dan sanksi."}]'::jsonb, '{"title":"Lab perdagangan internasional","description":"Buat compliance checklist untuk asal barang dan sanksi.","inputs":["komoditas dan negara","dokumen dan Incoterms","biaya dan jadwal"],"outputs":["checklist kepatuhan","landed cost","risk register"]}'::jsonb),
(16, 'Simulasi transaksi ekspor-impor ritel', $lesson$# Simulasi transaksi ekspor-impor ritel

## Capaian pembelajaran
Mahasiswa mampu merencanakan dan mengevaluasi transaksi perdagangan internasional untuk kebutuhan ritel dengan memperhatikan dokumen, biaya, kepatuhan, dan risiko.

## Materi inti
Simulasi transaksi mengintegrasikan pemilihan pemasok, klasifikasi, kontrak, Incoterms, pembayaran, dokumen, pengiriman, clearance, biaya, dan penerimaan. Buat timeline dengan dependensi dan titik risiko.

Bandingkan skenario kurs, tarif, keterlambatan, kerusakan, dan perubahan permintaan. Hasil simulasi adalah estimasi, bukan jaminan. Rekomendasi harus menyebut asumsi, sumber, dan keputusan yang masih perlu dikonfirmasi.

## Studi kasus
Buat simulasi impor satu kategori barang sampai masuk gudang toko.

## Praktikum
Bangun simulasi biaya, waktu, dan risiko transaksi impor.

## Evaluasi mandiri
1. Identifikasi komoditas, pihak, dan aturan yang relevan.
2. Verifikasi dokumen, biaya, dan asumsi.
3. Jelaskan risiko, mitigasi, dan pihak yang perlu dikonfirmasi.

## Catatan kepatuhan
Ketentuan ekspor-impor berubah menurut komoditas dan waktu. Verifikasi klasifikasi, tarif, izin, dan prosedur pada portal resmi Bea Cukai serta instansi sektoral sebelum transaksi nyata.$lesson$, '["HS Code","Incoterms","customs clearance","landed cost","freight","compliance"]'::jsonb, '{"title":"Simulasi transaksi ekspor-impor ritel","brief":"Buat simulasi impor satu kategori barang sampai masuk gudang toko.","discussion_questions":["Dokumen dan aturan apa yang berlaku?","Bagaimana biaya total dan risiko dihitung?","Apa yang harus diverifikasi sebelum transaksi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Buat simulasi impor satu kategori barang sampai masuk gudang toko."},{"type":"praktikum","prompt":"Bangun simulasi biaya, waktu, dan risiko transaksi impor."}]'::jsonb, '{"title":"Lab perdagangan internasional","description":"Bangun simulasi biaya, waktu, dan risiko transaksi impor.","inputs":["komoditas dan negara","dokumen dan Incoterms","biaya dan jadwal"],"outputs":["checklist kepatuhan","landed cost","risk register"]}'::jsonb)
) as v(chapter_number,title,content,key_terms,case_study,exercises,simulation) where c.document_id='83b16b34-abdc-4611-8c71-780a53c58d65'::uuid and c.chapter_number=v.chapter_number;
insert into public.retail_course_sources (chapter_id,source_type,title,authors,publication,publication_year,url,citation,access_note) select c.id,s.source_type,s.title,s.authors,s.publication,s.publication_year,s.url,s.citation,s.access_note from public.retail_course_chapters c cross join (values ('government','Direktorat Jenderal Bea dan Cukai','Kementerian Keuangan Republik Indonesia','DJBC',2025,'https://www.beacukai.go.id/','Direktorat Jenderal Bea dan Cukai. Official customs guidance.','Verify current tariff, classification, and procedures.'),('website','Incoterms 2020','International Chamber of Commerce','ICC',2020,'https://iccwbo.org/business-solutions/incoterms-rules/','International Chamber of Commerce. Incoterms 2020.','Official ICC information; full rules are subject to ICC terms.'),('government','Indonesia National Single Window','Republik Indonesia','INSW',2025,'https://insw.go.id/','Indonesia National Single Window. Official trade facilitation portal.','Verify current licensing and trade requirements.'),('website','World Trade Organization','World Trade Organization','WTO',2025,'https://www.wto.org/','World Trade Organization. Trade topics and resources.','International trade policy and reference materials.')) s(source_type,title,authors,publication,publication_year,url,citation,access_note) where c.document_id='83b16b34-abdc-4611-8c71-780a53c58d65'::uuid and not exists(select 1 from public.retail_course_sources x where x.chapter_id=c.id and x.title=s.title);
update public.retail_learning_assessments set title='Evaluasi Kompetensi: Manajemen Ekspor Impor',questions='[{"id":"q1","prompt":"Apa fungsi HS Code?","options":[{"id":"a","label":"Mengklasifikasikan barang untuk kepabeanan dan statistik perdagangan","correct":true,"explanation":"Klasifikasi dapat memengaruhi tarif dan persyaratan."},{"id":"b","label":"Menentukan harga jual eceran","correct":false,"explanation":"Harga jual ditentukan oleh keputusan komersial."},{"id":"c","label":"Menggantikan dokumen asal barang","correct":false,"explanation":"Dokumen asal tetap diperlukan bila disyaratkan."}]},{"id":"q2","prompt":"Apa yang diatur Incoterms?","options":[{"id":"a","label":"Pembagian kewajiban, biaya, dan risiko penjual-pembeli pada titik yang ditentukan","correct":true,"explanation":"Incoterms tidak mengatur seluruh aspek kontrak."},{"id":"b","label":"Kepemilikan barang dan seluruh metode pembayaran","correct":false,"explanation":"Hal tersebut perlu diatur terpisah."},{"id":"c","label":"Tarif bea masuk untuk semua negara","correct":false,"explanation":"Tarif ditentukan aturan kepabeanan."}]},{"id":"q3","prompt":"Apa yang termasuk landed cost?","options":[{"id":"a","label":"Harga barang ditambah freight, asuransi, bea, pajak, handling, dan biaya terkait","correct":true,"explanation":"Landed cost menggambarkan biaya sampai barang tersedia di tujuan."},{"id":"b","label":"Harga invoice saja","correct":false,"explanation":"Biaya tambahan dapat material."},{"id":"c","label":"Biaya iklan saja","correct":false,"explanation":"Iklan bukan komponen landed cost impor."}]},{"id":"q4","prompt":"Apa tindakan tepat jika dokumen impor tidak konsisten?","options":[{"id":"a","label":"Hentikan proses terkait, verifikasi bukti, dan koreksi melalui prosedur resmi","correct":true,"explanation":"Dokumen harus konsisten dan dapat dipertanggungjawabkan."},{"id":"b","label":"Mengubah angka tanpa bukti","correct":false,"explanation":"Deklarasi harus sesuai fakta."},{"id":"c","label":"Mengabaikan selisih","correct":false,"explanation":"Ketidaksesuaian dapat menyebabkan risiko kepabeanan."}]},{"id":"q5","prompt":"Mengapa aturan ekspor-impor harus diverifikasi saat transaksi?","options":[{"id":"a","label":"Persyaratan bergantung komoditas, negara, dan perubahan regulasi","correct":true,"explanation":"Persyaratan tidak sama untuk semua barang."},{"id":"b","label":"Semua barang memiliki prosedur identik","correct":false,"explanation":"Persyaratan dapat berbeda."},{"id":"c","label":"Informasi lama selalu berlaku","correct":false,"explanation":"Aturan dan tarif dapat berubah."}]}]'::jsonb,passing_score=70,updated_at=now() where document_id='83b16b34-abdc-4611-8c71-780a53c58d65'::uuid;