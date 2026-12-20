-- Add topic-specific applied case briefs and simulations to research and omnichannel chapters.
UPDATE public.retail_course_chapters
SET case_study = COALESCE(case_study, '{}'::jsonb) || $json$
{
  "brief":"Dua cabang mengalami penurunan penjualan selama enam minggu, tetapi data POS, jam operasional, komposisi SKU, dan catatan stockout belum direkonsiliasi. Direktur meminta riset yang dapat membedakan perubahan traffic, conversion, ketersediaan, dan efek promosi tanpa mengklaim sebab-akibat dari korelasi sederhana.",
  "discussion_questions":[
    "Ubah gejala penjualan turun menjadi satu masalah keputusan dan dua pertanyaan riset yang terukur.",
    "Tentukan unit analisis, populasi, periode, variabel, sumber data, dan kriteria inklusi.",
    "Apa bias, data hilang, faktor pengganggu, serta batas kesimpulan yang harus dinyatakan?",
    "Bagaimana menjaga privasi pelanggan dan memastikan rekomendasi dapat ditelusuri ke bukti?"
  ]
}$json$::jsonb,
simulation = COALESCE(simulation, '{}'::jsonb) || $json$
{
  "description":"Susun protokol riset untuk dua cabang dengan penjualan turun selama enam minggu. Mulai dari gejala bisnis, rumuskan pertanyaan yang netral, tetapkan unit analisis dan periode, buat definisi operasional conversion/traffic/stockout, pilih sumber POS dan observasi, tentukan sampel serta kontrol bias, lalu tulis batas inferensi dan persetujuan etika. Hasil akhir berupa problem statement, matriks variabel-sumber, rencana pengumpulan data, dan memo keputusan sementara."
}$json$::jsonb
WHERE id = 'fc26bb90-cc1b-47d8-a062-b8940633838c';

UPDATE public.retail_course_chapters
SET case_study = COALESCE(case_study, '{}'::jsonb) || $json$
{
  "brief":"Tim riset menemukan 18 artikel tentang loyalty program ritel dengan hasil yang berbeda: sebagian melaporkan peningkatan kunjungan ulang, sementara yang lain menemukan efek kecil setelah mengendalikan diskon, kategori, dan frekuensi belanja. Mahasiswa harus menyusun sintesis yang membedakan konteks, definisi loyalitas, desain penelitian, dan keterbatasan, bukan memilih kutipan yang mendukung dugaan awal.",
  "discussion_questions":[
    "Buat kriteria inklusi dan eksklusi agar pencarian literatur dapat direproduksi.",
    "Bagaimana membandingkan definisi loyalitas, sampel, metode, dan konteks antarartikel?",
    "Apa research gap yang benar-benar muncul dari sintesis, bukan sekadar topik yang belum dibahas?",
    "Gambarkan hubungan konseptual antara kualitas program, perceived value, kepuasan, dan repeat purchase serta jelaskan arah hipotesisnya."
  ]
}$json$::jsonb,
simulation = COALESCE(simulation, '{}'::jsonb) || $json$
{
  "description":"Bangun tinjauan literatur tentang loyalty program ritel. Susun kata kunci dan database, catat tanggal pencarian serta kriteria inklusi/eksklusi, isi matriks penulis-tahun-konteks-sampel-metode-temuan-keterbatasan, kelompokkan hasil yang konsisten dan bertentangan, lalu rumuskan gap dan kerangka konseptual. Jangan membuat metadata atau hasil artikel; gunakan sumber yang benar-benar dapat diverifikasi."
}$json$::jsonb
WHERE id = 'ade9b150-1341-41f1-bead-77e588c6ecc1';

UPDATE public.retail_course_chapters
SET case_study = COALESCE(case_study, '{}'::jsonb) || $json$
{
  "brief":"Pelanggan melihat produk di Instagram, memeriksa ketersediaan di website, membeli melalui marketplace, lalu mengambil barang di toko. Harga promo tidak sinkron dan petugas toko tidak melihat status pesanan sehingga pelanggan harus menjelaskan ulang. Rancang operating model yang menyatukan janji kanal dengan kemampuan stok, order, fulfillment, layanan, dan pengukuran biaya.",
  "discussion_questions":[
    "Apa peran unik setiap kanal dan proses mana yang wajib konsisten?",
    "Data apa yang menjadi sumber kebenaran untuk harga, stok, identitas pesanan, dan SLA?",
    "Bagaimana membandingkan biaya layanan dan kontribusi tiap kanal tanpa menghitung omzet ganda?",
    "Kontrol privasi, akses, dan pemulihan apa yang diperlukan saat integrasi gagal?"
  ]
}$json$::jsonb,
simulation = COALESCE(simulation, '{}'::jsonb) || $json$
{
  "description":"Rancang strategi omnichannel untuk perjalanan pelanggan dari Instagram ke website, marketplace, lalu click-and-collect di toko. Tetapkan peran kanal, source of truth harga dan stok, identitas order, SLA handoff, biaya fulfillment, pemilik proses, serta fallback saat sinkronisasi terlambat. Buat operating model, matriks RACI, KPI lintas kanal, dan roadmap pilot dengan guardrail privasi."
}$json$::jsonb
WHERE id = '7c14a67d-3888-458e-bfa4-5843e1378b8a';

UPDATE public.retail_course_chapters
SET case_study = COALESCE(case_study, '{}'::jsonb) || $json$
{
  "brief":"Pelanggan memulai pencarian produk melalui media sosial, membandingkan spesifikasi di website, membeli di marketplace, mengambil pesanan di cabang, lalu mengajukan retur melalui customer service. Pada setiap perpindahan pelanggan mengulang nomor pesanan dan bukti pembelian. Petakan emosi, touchpoint, data yang harus terbawa, risiko privasi, dan titik handoff yang menimbulkan friksi.",
  "discussion_questions":[
    "Tahap journey mana yang paling berisiko kehilangan konteks dan bukti apa yang menunjukkan friksi?",
    "Data minimum apa yang harus diteruskan antar kanal agar pelanggan tidak mengulang informasi?",
    "Bagaimana merancang journey map dan service blueprint yang membedakan tindakan pelanggan, frontstage, backstage, dan sistem?",
    "Pilih metrik journey yang mengukur resolusi, waktu, effort, dan keluhan tanpa mengumpulkan data berlebihan."
  ]
}$json$::jsonb,
simulation = COALESCE(simulation, '{}'::jsonb) || $json$
{
  "description":"Buat customer journey lintas kanal untuk skenario discovery di media sosial, consideration di website, pembelian marketplace, click-and-collect di cabang, dan retur melalui customer service. Petakan tujuan pelanggan, touchpoint, emosi, pain point, data/order context, frontstage-backstage, pemilik handoff, serta KPI seperti repeat-contact rate, fulfillment lead time, first-contact resolution, dan customer effort. Rekomendasikan pilot yang menjaga minimisasi data."
}$json$::jsonb
WHERE id = '9301f5e2-ddea-444f-b703-49ba14203e20';
