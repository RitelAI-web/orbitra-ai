-- Add the AI and automation competency explicitly to the applied-computing chapter.
-- Idempotent: do not duplicate the section when this migration is replayed.
DO $$
DECLARE
  changed_rows integer;
BEGIN
  UPDATE public.retail_course_chapters c
  SET content = replace(
    c.content,
    E'## Studi kasus: rekap penerimaan yang tampak seimbang',
    E'## 7. AI dan otomasi: gunakan dengan batas yang dapat diuji\n\nAI dapat membantu pekerjaan ritel yang memiliki pola berulang, misalnya mengelompokkan keluhan pelanggan, merangkum catatan shift, menandai anomali penjualan, atau menyusun draf deskripsi produk. Otomasi berbasis aturan lebih tepat untuk tugas deterministik seperti memindahkan data setelah validasi, mengirim pengingat stok minimum, atau membuat daftar dokumen yang belum lengkap. Jangan menyebut setiap rumus spreadsheet sebagai AI: rumus mengikuti aturan yang ditulis manusia, sedangkan model AI menghasilkan prediksi atau keluaran berdasarkan pola data dan tetap dapat keliru.\n\nSebelum memakai AI, tentukan tujuan, pemilik keputusan, sumber data yang diizinkan, indikator keberhasilan, dan kondisi berhenti. Jangan memasukkan identitas pelanggan, kredensial, data pembayaran, atau dokumen internal ke layanan yang belum disetujui organisasi. Gunakan data sintetis atau tersamarkan untuk latihan. Periksa ketentuan retensi, lokasi pemrosesan, hak akses, dan apakah masukan dipakai untuk melatih layanan.\n\nContoh kontrol: model menandai penjualan harian yang jauh di atas pola cabang. Sistem hanya membuat tiket pemeriksaan; petugas membandingkan struk, promosi, jam operasional, dan gangguan sinkronisasi sebelum menyimpulkan ada kesalahan atau kecurangan. Untuk keputusan yang berdampak pada pekerja, pelanggan, harga, atau pembayaran, AI tidak boleh menjadi satu-satunya pemberi keputusan. Catat masukan, versi model atau aturan, keluaran, pemeriksa, keputusan akhir, dan alasan koreksi.\n\nUji otomasi dengan data normal, data kosong, duplikasi, nilai ekstrem, perubahan format, dan kegagalan koneksi. Tetapkan ambang eskalasi dan jalur manual agar operasi tetap berjalan saat layanan AI tidak tersedia. Ukur waktu proses, tingkat kesalahan, proporsi rekomendasi yang ditolak, serta dampak terhadap pelanggan; hentikan atau ubah sistem bila manfaat tidak terbukti atau risikonya meningkat.\n\n## Studi kasus: rekap penerimaan yang tampak seimbang'
  ),
  updated_at = now()
  FROM public.retail_knowledge_documents d
  WHERE d.id = c.document_id
    AND d.title = 'Semester 2 — Komputer Terapan'
    AND c.chapter_number = 13
    AND c.title = 'AI, Otomasi, dan Batas Penggunaan'
    AND c.content NOT LIKE '%## 7. AI dan otomasi: gunakan dengan batas yang dapat diuji%';
  GET DIAGNOSTICS changed_rows = ROW_COUNT;
  IF changed_rows > 1 THEN
    RAISE EXCEPTION 'Expected at most one target chapter, updated % rows', changed_rows;
  END IF;
END $$;
