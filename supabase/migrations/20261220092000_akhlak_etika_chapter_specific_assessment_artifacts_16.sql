-- Replace the repeated generic submission instruction in Akhlak dan Etika
-- with a chapter-specific assessment artifact. Audit states are intentionally unchanged.
update public.retail_course_chapters
set content = replace(
  content,
  '**Output yang dikumpulkan:** matriks bukti, decision log, PIC, tenggat, dan indikator uji ulang. Gunakan sumber resmi yang berlaku dan eskalasi isu hukum kepada fungsi berwenang.',
  case chapter_number
    when 1 then '**Artefak Bab 1:** lembar keputusan etis berisi kronologi, bukti terverifikasi, pihak terdampak, konflik nilai, tiga alternatif, alasan pilihan, otorisasi, dan tanggal evaluasi.'
    when 2 then '**Artefak Bab 2:** peta hak-kewajiban pelanggan, pekerja, pemasok, dan pelaku usaha; sertakan bukti pemenuhan, jalur pengaduan, serta matriks pemulihan per pihak.'
    when 3 then '**Artefak Bab 3:** register konflik kepentingan yang mencatat hubungan, manfaat, keputusan yang terpengaruh, deklarasi, recusal, reviewer independen, dan status tindak lanjut.'
    when 4 then '**Artefak Bab 4:** audit aksesibilitas gerai dengan peta hambatan, kebutuhan yang dikonfirmasi pengguna, alternatif akomodasi, foto area tanpa data pribadi, PIC, dan prioritas perbaikan.'
    when 5 then '**Artefak Bab 5:** audit perjalanan transaksi dari materi promosi hingga struk; tandai klaim, syarat, harga, titik salah paham, bukti koreksi, dan hasil uji pelanggan.'
    when 6 then '**Artefak Bab 6:** peta kesiapan legal gerai yang memisahkan bentuk usaha, izin kegiatan, persyaratan lokasi, kewajiban produk, pajak, pemilik dokumen, dan tanggal verifikasi sumber resmi.'
    when 7 then '**Artefak Bab 7:** contract-to-delivery evidence pack yang mencocokkan kontrak, PO, berita acara penerimaan, invoice, spesifikasi, tenggat, pengecualian, dan opsi eskalasi.'
    when 8 then '**Artefak Bab 8:** audit roster dan keselamatan kerja berisi jadwal versi awal/akhir, jam aktual, persetujuan, catatan lembur, risiko keselamatan, wawancara, serta rencana koreksi.'
    when 9 then '**Artefak Bab 9:** compliance register fiskal per lokasi dengan objek, dasar aturan, periode berlaku, pemilik, rekonsiliasi transaksi, selisih, tenggat, dan bukti pelaporan.'
    when 10 then '**Artefak Bab 10:** memo keputusan harga independen dengan sumber data publik bertanggal, pembanding yang setara, bukti persetujuan internal, dan pemeriksaan komunikasi pesaing.'
    when 11 then '**Artefak Bab 11:** data-flow map pelanggan yang memuat tujuan, dasar pemrosesan, kategori data, penerima, masa simpan, matriks akses, dan langkah containment insiden.'
    when 12 then '**Artefak Bab 12:** lot traceability ledger yang merekonsiliasi unit diterima, terjual, tersedia, dikarantina, dan dikembalikan beserta lokasi, waktu, petugas, serta bukti.'
    when 13 then '**Artefak Bab 13:** kartu dampak lingkungan dengan baseline, denominator, metode ukur, bukti tujuan akhir, pihak terdampak, target, PIC, dan pemeriksaan klaim.'
    when 14 then '**Artefak Bab 14:** complaint case file berisi kronologi, bukti transaksi, kebutuhan pelanggan, SLA pembaruan, opsi pemulihan, persetujuan, alasan penutupan, dan uji pembukaan ulang.'
    when 15 then '**Artefak Bab 15:** audit workpaper dengan kriteria, populasi, alasan sampling, bukti, pengecualian, temuan, CAPA owner, tenggat, dan hasil retest.'
    when 16 then '**Artefak Bab 16:** incident command pack berisi stakeholder map, fakta/asumsi, trigger eskalasi, keputusan sementara, PIC lintas fungsi, rekonsiliasi batch, dan evaluasi pascainsiden.'
  end
)
where document_id = '0e0f98c6-b598-4c72-add5-a524e0594723'
  and content like '%Output yang dikumpulkan:** matriks bukti, decision log, PIC, tenggat, dan indikator uji ulang.%';
