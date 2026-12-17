-- Reproducible content seed for Semester 2 — Akhlak dan Etika.
-- Applied remote content includes expanded case-specific instructions and discussion.
with lab(chapter_id,body) as (values
('915953bc-2ea0-4f35-a35d-bf1734042e22'::uuid,'Audit selisih harga rak dan POS; pisahkan bukti, asumsi, hak pelanggan, otorisasi koreksi, dan jejak keputusan.'),
('09d69fee-4108-464d-8953-9719132cb9fa'::uuid,'Petakan hak pelanggan, kasir, supervisor, dan kantor pusat pada delapan transaksi salah harga; bedakan pemulihan pelanggan dari evaluasi akar sebab.'),
('8a2b1d2a-654f-4aa7-b992-45c4d50d0373'::uuid,'Simulasikan hadiah pemasok saat tender; buat register konflik, deklarasi, recusal, dan peninjauan independen.'),
('ba5eaa7e-e1d7-439c-a23f-c122622342ba'::uuid,'Lakukan accessibility walk-through dari pintu masuk sampai kanal komplain; catat hambatan teramati, dampak, alternatif sementara, dan PIC.'),
('5e72717e-0537-463b-8a0d-7bb953d5c299'::uuid,'Audit klaim iklan hingga struk; tandai syarat tersembunyi dan rancang verifikasi materi sebelum promosi tayang.'),
('556a1d3f-fac0-499a-a955-f9d67424dfdb'::uuid,'Bandingkan bentuk usaha, pemisahan aset, tanggung jawab, administrasi, dan izin berbasis lokasi serta kategori produk.'),
('c2ce4122-c6d1-4534-9ae5-fa6dbd8eafeb'::uuid,'Cocokkan kontrak pemasok, purchase order, bukti penerimaan, dan invoice; tandai selisih spesifikasi, kuantitas, mutu, dan otorisasi.'),
('47cc057a-c92f-4dff-8044-d3b3c3be0472'::uuid,'Investigasi perubahan shift melalui roster versi, cap waktu, jam aktual, komunikasi, persetujuan, dan mekanisme keberatan.'),
('968dd010-f3d9-44b4-8512-59c227869319'::uuid,'Rekonsiliasi sampel struk, klasifikasi barang, ketentuan pajak efektif, pembatalan, dan laporan POS dengan sumber resmi.'),
('8fe42218-e769-4497-b8bc-d3b65810c0d2'::uuid,'Tinjau permintaan eksklusivitas pemasok; dokumentasikan proposal, dampak pilihan konsumen, dan kebutuhan telaah legal/compliance.'),
('9c3f43fb-8547-4974-88df-4657d93332ce'::uuid,'Petakan aliran data loyalitas, tujuan, akses, vendor, retensi, dan containment saat ekspor data ke perangkat pribadi.'),
('5fed6e83-e181-408c-b210-bc3930aecff7'::uuid,'Lakukan traceability drill nomor batch dari penerimaan, lot, rak, stok, transaksi, karantina, sampai rekonsiliasi penarikan.'),
('0cf130a9-91ef-40bc-908a-5b142354f128'::uuid,'Bangun impact register limbah, pangan kedaluwarsa, energi pendingin, dan pemasok lokal dengan baseline serta bukti hasil.'),
('7ceafbb3-ea7d-4c8f-9600-db4cab586ed5'::uuid,'Role-play retur tanpa struk; verifikasi bukti alternatif secara proporsional, buat tiket, SLA, eskalasi, dan indikator penyelesaian tuntas.'),
('8aa2e3df-a5f5-403c-b7d9-ff1a06d4c53d'::uuid,'Audit sampel diskon manual melalui alasan, akun, otorisasi, bukti promosi, log, temuan, corrective action, dan uji ulang.'),
('dd7d98e7-2b08-415e-8c94-d543d93b1729'::uuid,'Pimpin insiden batch 36 unit dengan decision log lintas fungsi, rekonsiliasi stok, tindakan pencegahan, dan verifikasi penutupan.')
)
update public.retail_course_chapters c
set content = coalesce(c.content,'') || E'\\n\\n## Applied Ethics Lab — Praktik Keputusan Ritel\\n\\n' || lab.body || E'\\n\\nOutput: matriks bukti, decision log, PIC, tenggat, dan indikator uji ulang. Validasi sumber resmi dan eskalasi isu hukum kepada fungsi berwenang.',
    exercises = coalesce(c.exercises,'[]'::jsonb) || jsonb_build_array(jsonb_build_object('type','applied_ethics_lab','prompt','Susun keputusan dan bukti untuk skenario ini: ' || lab.body,'answer','Dokumentasikan fakta, data yang belum tersedia, pihak terdampak, kewenangan, alternatif, alasan keputusan, pemilik tindakan, dan verifikasi hasil.','explanation','Penilaian menekankan bukti, proporsionalitas, privasi, akuntabilitas, dan auditability.'))
from lab
where c.id=lab.chapter_id
  and c.document_id='0e0f98c6-b598-4c72-add5-a524e0594723'::uuid
  and c.content not like '%Applied Ethics Lab — Praktik Keputusan Ritel%';
