with revision(chapter_number,obj1,obj2,obj3,transfer_prompt,transfer_answer,measurement_prompt,measurement_answer,q1,q2,q3) as (values
(1,'Merumuskan pertanyaan ilmiah yang dapat diuji pada kondisi toko.','Membedakan hasil observasi, interpretasi, dan hipotesis penyebab.','Menyusun protokol pengamatan dengan alat, satuan, waktu, dan pencatatan yang dapat diulang.'),
(2,'Mengelompokkan sifat fisik, kimia, dan biologis produk yang memengaruhi mutu.','Menafsirkan spesifikasi dan kondisi kemasan tanpa menyimpulkan keamanan dari penampilan saja.','Menentukan pemeriksaan penerimaan dan penyimpanan berdasarkan karakteristik kategori produk.'),
(3,'Menjelaskan perpindahan panas dan pengaruh suhu terhadap stabilitas produk.','Membaca tren suhu dengan mempertimbangkan sensor, beban, pintu, dan sirkulasi udara.','Menyusun respons deviasi suhu sesuai label, SOP, dan kewenangan.'),
(4,'Memetakan titik kendali penerimaan, penyimpanan, display, dan pengiriman produk dingin.','Mengidentifikasi bukti putusnya rantai dingin dan risiko kontaminasi.','Menetapkan keputusan terima, tahan, atau tolak berdasarkan persyaratan produk dan SOP.'),
(5,'Membedakan kontaminasi biologis, kimia, dan fisik pada aktivitas ritel.','Menjelaskan jalur perpindahan mikroorganisme melalui tangan, alat, permukaan, dan pangan.','Memilih kontrol pencegahan kontaminasi silang yang sesuai risiko.'),
(6,'Membedakan pembersihan, pembilasan, sanitasi, dan verifikasi kebersihan.','Menggunakan bahan sanitasi sesuai label, konsentrasi, waktu kontak, dan kompatibilitas permukaan.','Membuat jadwal sanitasi dengan PIC, frekuensi, bukti, dan tindakan koreksi.'),
(7,'Mengidentifikasi praktik higiene yang memengaruhi keamanan produk dan pelanggan.','Menentukan kapan cuci tangan, pergantian sarung tangan, dan pelaporan kondisi kesehatan diperlukan.','Menyusun briefing higiene yang dapat diamati dan diaudit.'),
(8,'Mengenali tanda aktivitas hama dan kondisi yang menarik hama di area toko.','Menilai dampak terhadap produk, kemasan, fasilitas, dan keselamatan pekerja.','Menyusun tindakan containment, pelaporan, dan pencegahan berulang.'),
(9,'Mengklasifikasikan limbah umum, organik, daur ulang, dan limbah berbahaya sesuai ketentuan.','Mendesain alur pemilahan, penyimpanan sementara, dan serah terima limbah.','Mengukur volume limbah dan mengevaluasi pengurangan tanpa memindahkan risiko.'),
(10,'Mengidentifikasi beban energi dan air utama pada operasi toko.','Menghitung intensitas pemakaian dengan denominator yang konsisten.','Mengevaluasi tindakan efisiensi beserta dampaknya pada mutu dan keselamatan.'),
(11,'Mengidentifikasi bahaya fisik, kimia, ergonomi, dan listrik di toko.','Menggunakan hierarki pengendalian risiko sebelum mengandalkan APD.','Menerapkan isolasi area, pelabelan, SDS, dan eskalasi insiden.'),
(12,'Menafsirkan informasi label, lot, tanggal, dan identitas pemasok untuk keputusan ritel.','Menelusuri produk dari penerimaan ke lokasi stok dan transaksi terkait.','Menjalankan simulasi penarikan produk dengan rekonsiliasi jumlah.'),
(13,'Menerapkan FEFO/FIFO sesuai karakteristik produk dan kebijakan kategori.','Mengaudit kondisi rak, gudang, segregasi, dan integritas kemasan.','Menyusun temuan audit dengan akar masalah yang diuji dan tindakan korektif.'),
(14,'Menyusun kronologi insiden dari bukti yang dapat diverifikasi.','Menentukan cakupan lot, waktu, lokasi, dan pelanggan/produk terdampak.','Membedakan containment, investigasi akar masalah, koreksi, dan pencegahan.'),
(15,'Memilih alat ukur sesuai rentang, akurasi, dan tujuan pemeriksaan.','Menghitung selisih dan variasi hasil pengukuran secara benar.','Menilai kelayakan alat dan menentukan kebutuhan kalibrasi/verifikasi.'),
(16,'Menetapkan baseline dan prioritas dampak lingkungan toko.','Menyusun target, KPI, PIC, anggaran, jadwal, dan mekanisme evaluasi.','Menilai trade-off lingkungan, biaya, mutu produk, dan pengalaman pelanggan.')
)
update retail_course_chapters c
set learning_objectives=jsonb_build_array(r.obj1,r.obj2,r.obj3),
 exercises=jsonb_build_array(
   c.exercises->0,
   jsonb_build_object('type','applied_field_lab','prompt',r.transfer_prompt,'answer',r.transfer_answer,'explanation','Gunakan bukti terukur, prosedur yang berlaku, dan batas kewenangan. Catat asumsi secara terpisah dari hasil pemeriksaan.'),
   jsonb_build_object('type','measurement_and_decision','prompt',r.measurement_prompt,'answer',r.measurement_answer,'explanation','Keputusan yang dapat diaudit menghubungkan data, kriteria, risiko, pemilik tindakan, dan verifikasi hasil.')
 ),
 case_study=jsonb_set(c.case_study,'{discussion_questions}',jsonb_build_array(r.q1,r.q2,r.q3),true),
 updated_at=now()
from revision r
where c.document_id='7a2b9755-4363-4313-a2bd-bdc118cf0fa0' and c.chapter_number=r.chapter_number;