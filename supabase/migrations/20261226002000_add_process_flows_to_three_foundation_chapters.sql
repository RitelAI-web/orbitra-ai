-- Add renderer-supported, course-specific process flows to three existing chapters.
-- Keep chapters in review; this migration does not grant semantic audit approval.
DO $$
DECLARE changed_rows integer;
BEGIN
  UPDATE public.retail_course_chapters c
  SET visualization = jsonb_build_object(
    'type','process_flow',
    'title','Siklus briefing shift yang memastikan pemahaman',
    'caption','Alur komunikasi dua arah dari persiapan sampai konfirmasi tindak lanjut.',
    'steps',jsonb_build_array(
      jsonb_build_object('title','Siapkan fakta dan tujuan','description','Kumpulkan kondisi toko, target shift, perubahan prosedur, risiko layanan, dan data yang perlu diketahui tim.','outcome','Briefing memiliki tujuan dan sumber yang jelas.'),
      jsonb_build_object('title','Sampaikan pesan terstruktur','description','Jelaskan kondisi, target, pembagian peran, standar layanan, risiko, dan batas kewenangan dengan bahasa konkret.','outcome','Setiap anggota mengetahui tugas dan prioritasnya.'),
      jsonb_build_object('title','Minta read-back','description','Minta penerima mengulang instruksi kritis dengan kata-katanya sendiri; luruskan istilah atau urutan yang keliru.','outcome','Salah paham terdeteksi sebelum pekerjaan dimulai.'),
      jsonb_build_object('title','Dengarkan hambatan tim','description','Buka kesempatan menyampaikan masalah stok, pelanggan, alat, jadwal, atau kebutuhan eskalasi tanpa menyalahkan pelapor.','outcome','Hambatan dan risiko operasional tercatat.'),
      jsonb_build_object('title','Tetapkan pemilik dan tindak lanjut','description','Rangkum keputusan, PIC, tenggat, jalur eskalasi, dan waktu pengecekan ulang; catat perubahan untuk shift berikutnya.','outcome','Briefing dapat ditelusuri dan dievaluasi.')
    )
  ),
  publication_status='review',
  updated_at=now()
  FROM public.retail_knowledge_documents d
  WHERE c.document_id=d.id AND d.title='Semester 1 — Bahasa Indonesia'
    AND c.chapter_number=8 AND c.title='Komunikasi Lisan dan Briefing Tim'
    AND NULLIF(c.visualization->>'type','') IS NULL;
  GET DIAGNOSTICS changed_rows=ROW_COUNT;
  IF changed_rows<>1 THEN RAISE EXCEPTION 'Expected one briefing chapter, updated %',changed_rows; END IF;

  UPDATE public.retail_course_chapters c
  SET visualization = jsonb_build_object(
    'type','process_flow',
    'title','Pengendalian rantai dingin dari pemasok ke rak',
    'caption','Setiap perpindahan produk memiliki titik pemeriksaan, bukti, dan keputusan penahanan.',
    'steps',jsonb_build_array(
      jsonb_build_object('title','Tetapkan persyaratan produk','description','Catat rentang suhu, masa simpan, kemasan, pemisahan produk, dan dokumen pemasok berdasarkan spesifikasi yang berlaku.','outcome','Kriteria penerimaan dapat diperiksa.'),
      jsonb_build_object('title','Periksa kendaraan dan serah terima','description','Periksa kebersihan, kondisi pendingin, segel, waktu perjalanan, dan bukti suhu sesuai prosedur.','outcome','Risiko selama transportasi teridentifikasi.'),
      jsonb_build_object('title','Ukur saat penerimaan','description','Gunakan alat ukur yang sesuai dan terkalibrasi; catat waktu, hasil, SKU, lot, petugas, dan kondisi kemasan.','outcome','Bukti penerimaan terhubung ke lot produk.'),
      jsonb_build_object('title','Pisahkan dan putuskan pengecualian','description','Tahan produk yang menyimpang; jangan campurkan dengan stok layak jual sebelum penilaian petugas berwenang.','outcome','Produk berisiko tidak masuk penjualan.'),
      jsonb_build_object('title','Simpan, pantau, dan eskalasi','description','Pantau suhu penyimpanan, catat penyimpangan, lakukan tindakan koreksi, dan telusuri lot terdampak.','outcome','Rantai dingin dan keputusan koreksi dapat diaudit.')
    )
  ),
  publication_status='review',
  updated_at=now()
  FROM public.retail_knowledge_documents d
  WHERE c.document_id=d.id AND d.title='Semester 1 — Ilmu Kealaman Dasar'
    AND c.chapter_number=4 AND c.title='Keamanan pangan dan rantai dingin'
    AND NULLIF(c.visualization->>'type','') IS NULL;
  GET DIAGNOSTICS changed_rows=ROW_COUNT;
  IF changed_rows<>1 THEN RAISE EXCEPTION 'Expected one cold-chain chapter, updated %',changed_rows; END IF;

  UPDATE public.retail_course_chapters c
  SET visualization = jsonb_build_object(
    'type','process_flow',
    'title','Menerjemahkan strategi ritel menjadi struktur kerja',
    'caption','Struktur organisasi dibangun dari sasaran, proses, kewenangan, dan mekanisme koordinasi.',
    'steps',jsonb_build_array(
      jsonb_build_object('title','Petakan sasaran dan proses','description','Identifikasi sasaran layanan, penjualan, kepatuhan, persediaan, dan proses yang harus berjalan di toko maupun kantor pusat.','outcome','Kebutuhan organisasi berangkat dari pekerjaan nyata.'),
      jsonb_build_object('title','Kelompokkan tanggung jawab','description','Kelompokkan tugas pembelian, penerimaan, penjualan, kas, SDM, layanan, dan pengendalian berdasarkan kompetensi serta risiko.','outcome','Peran dan keluaran tiap fungsi terdefinisi.'),
      jsonb_build_object('title','Tetapkan kewenangan dan batas kontrol','description','Tentukan siapa mengusulkan, menyetujui, menjalankan, dan memeriksa transaksi; pisahkan tugas yang berkonflik.','outcome','Akuntabilitas dan segregasi tugas terlihat.'),
      jsonb_build_object('title','Rancang koordinasi dan rentang kendali','description','Tentukan jalur pelaporan, forum koordinasi, cakupan supervisor, dan mekanisme eskalasi lintas fungsi atau cabang.','outcome','Keputusan tidak terhambat oleh tumpang tindih peran.'),
      jsonb_build_object('title','Uji struktur dengan skenario','description','Simulasikan selisih stok, keluhan pelanggan, gangguan kasir, dan lonjakan permintaan; revisi peran jika respons tidak jelas.','outcome','Struktur dapat diuji terhadap situasi operasional.')
    )
  ),
  publication_status='review',
  updated_at=now()
  FROM public.retail_knowledge_documents d
  WHERE c.document_id=d.id AND d.title='Semester 1 — Pengantar Manajemen'
    AND c.chapter_number=5 AND c.title='Pengorganisasian dan desain struktur'
    AND NULLIF(c.visualization->>'type','') IS NULL;
  GET DIAGNOSTICS changed_rows=ROW_COUNT;
  IF changed_rows<>1 THEN RAISE EXCEPTION 'Expected one organization-design chapter, updated %',changed_rows; END IF;
END $$;
