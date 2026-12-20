-- Add topic-specific reviewable case briefs and practice to two sales chapters,
-- and complete simulation descriptions for two supply-chain chapters.
UPDATE public.retail_course_chapters
SET case_study = COALESCE(case_study, '{}'::jsonb) || $json$
{
  "brief":"Toko Pagi Ceria mencatat 240 pengunjung dan 60 transaksi pada hari Sabtu; omzet Rp4.680.000 dan margin kotor rata-rata 25%. Sebanyak 90 kunjungan berkaitan dengan produk utama yang kosong dan 35 pelanggan kesulitan menemukan label harga; kedua kelompok dapat tumpang tindih. Target conversion 30%. Manajer mempertimbangkan diskon menyeluruh, audit ketersediaan, dan penambahan staf. Tentukan tindakan awal tanpa menganggap korelasi sebagai sebab.",
  "discussion_questions":[
    "Hitung conversion rate dan average transaction value; apakah target 30% tercapai?",
    "Data mana yang menunjukkan gejala, dan data apa yang masih diperlukan untuk membuktikan penyebab?",
    "Bandingkan diskon menyeluruh dengan audit stockout serta label harga dari sisi margin, pengalaman pelanggan, dan biaya.",
    "Rancang pilot satu minggu dengan PIC, baseline, guardrail, dan kriteria penghentian."
  ]
}$json$::jsonb,
exercises = COALESCE(exercises, '[]'::jsonb) || $json$
[
  {
    "type":"diagnosis",
    "prompt":"Dari 240 pengunjung, 60 transaksi, 90 kunjungan terkait stockout, dan 35 kesulitan label harga (kategori dapat tumpang tindih), buat pohon hipotesis untuk menjelaskan conversion 25%. Tentukan dua pengukuran tambahan yang dapat membedakan hambatan ketersediaan, navigasi, harga, dan kebutuhan pelanggan.",
    "answer":"Pisahkan conversion sebagai gejala dari penyebab yang belum terbukti. Ambil stockout per SKU dan jam, observasi pencarian produk, audit label harga, serta wawancara singkat pada sampel pengunjung yang tidak membeli. Jangan menjumlahkan 90 dan 35 sebagai 125 pelanggan unik karena overlap tidak diketahui.",
    "explanation":"Data kategori kejadian dapat tumpang tindih. Menggabungkan angka tanpa deduplikasi menghasilkan denominator yang keliru. Bukti proses diperlukan sebelum menetapkan intervensi."
  },
  {
    "type":"pilot_design",
    "prompt":"Rancang uji coba tujuh hari untuk memperbaiki ketersediaan produk utama dan keterbacaan label harga. Tentukan cabang atau zona pembanding, pemilik tugas, jadwal audit, metrik conversion, stockout, margin, keluhan, serta kondisi untuk menghentikan atau memperluas pilot.",
    "answer":"Gunakan baseline per jam dan kategori, tetapkan PIC replenishment dan price-check, lakukan audit pembukaan serta tengah hari, lalu bandingkan zona pilot dengan baseline atau zona pembanding. Perluasan hanya jika conversion membaik tanpa penurunan margin atau kenaikan keluhan yang material.",
    "explanation":"Pilot membatasi risiko dan membantu memisahkan dampak intervensi dari perubahan traffic, promosi, atau musim."
  }
]
$json$::jsonb
WHERE id = 'f14e7424-367e-430c-8f49-10f92a210d2b';

UPDATE public.retail_course_chapters
SET case_study = COALESCE(case_study, '{}'::jsonb) || $json$
{
  "brief":"Target penjualan kategori minuman dinaikkan 25% untuk promosi mingguan, tetapi pemasok baru mengonfirmasi 70% dari kebutuhan awal dan lead time empat hari. Forecast, target, dan pasokan tersedia belum selaras. Manajer harus memilih antara menahan promosi, mengalihkan exposure ke SKU substitusi yang disetujui, atau mencari pasokan alternatif dengan biaya dan risiko berbeda.",
  "discussion_questions":[
    "Mengapa target 25% tidak boleh langsung diperlakukan sebagai forecast permintaan?",
    "Bagaimana menghitung gap pasokan dan risiko stockout selama lead time empat hari?",
    "Apa syarat kelayakan SKU substitusi agar informasi harga dan manfaat tetap jujur?",
    "Kapan sales plan harus direvisi dan siapa yang berwenang menyetujuinya?"
  ]
}$json$::jsonb,
exercises = COALESCE(exercises, '[]'::jsonb) || $json$
[
  {
    "type":"scenario_planning",
    "prompt":"Buat tiga skenario forecast mingguan (rendah, dasar, tinggi) untuk promosi minuman. Nyatakan baseline, asumsi uplift, proporsi pasokan terkonfirmasi 70%, lead time empat hari, dan kebutuhan stok pengaman. Tunjukkan gap unit untuk setiap skenario tanpa mengarang data yang tidak tersedia.",
    "answer":"Tampilkan rumus dan variabel terlebih dahulu. Jika baseline mingguan B dan uplift skenario u, forecast = B × (1+u). Pasokan terkonfirmasi = 0,70 × kebutuhan awal; gap = forecast − stok tersedia − pasokan terkonfirmasi. Nilai numerik final memerlukan baseline dan stok aktual cabang.",
    "explanation":"Skenario transparan memisahkan input yang diketahui dari asumsi. Angka yang belum tersedia harus diminta, bukan diisi dengan tebakan."
  },
  {
    "type":"sales_governance",
    "prompt":"Buat aturan eskalasi saat sell-through aktual menyimpang dari forecast atau fill rate pemasok turun. Tentukan ambang review, pemilik keputusan, cara memperbarui target, dan pesan yang harus disampaikan kepada staf agar target tidak mendorong diskon berlebihan atau manipulasi transaksi.",
    "answer":"Tetapkan review harian selama promosi; eskalasi saat fill rate berada di bawah 70% rencana atau proyeksi cover lebih pendek daripada lead time. Manajer kategori dan kepala cabang menyetujui revisi; staf menerima target dan substitusi yang realistis serta larangan memaksa pelanggan.",
    "explanation":"Target yang dikelola tanpa kontrol pasokan dapat mendorong stockout dan perilaku penjualan tidak etis. Eskalasi menghubungkan forecast, stok, dan batas kewenangan."
  }
]
$json$::jsonb
WHERE id = '7eb189ba-e706-49ea-841b-655464967cab';

UPDATE public.retail_course_chapters
SET simulation = COALESCE(simulation, '{}'::jsonb) || $json$
{
  "description":"Petakan rantai pasok sebagai tiga aliran yang saling terkait: perpindahan barang dari pemasok–DC–cabang, sinyal informasi POS/forecast/PO/ASN, serta invoice dan pembayaran. Gunakan kasus air mineral: permintaan cabang A 18 karton per hari dengan stok 8; cabang B stok 75 dan permintaan 5 per hari; DC 120. Bandingkan transfer 20 dan 30 karton, hitung cover donor dan penerima, lalu tentukan bukti handoff serta PIC."
}$json$::jsonb
WHERE id = '485dbb18-8f92-4532-993d-a6dabafa9c08';

UPDATE public.retail_course_chapters
SET simulation = COALESCE(simulation, '{}'::jsonb) || $json$
{
  "description":"Bersihkan data POS 12 minggu per SKU–toko–hari dengan penanda stockout, promosi, dan hari tutup. Bandingkan moving average tiga periode dengan weighted moving average berbobot 20/30/50; uji uplift promosi 20% pada baseline yang relevan. Hitung MAE dan bias terhadap aktual, lalu rekomendasikan forecast serta kebutuhan pasokan dengan asumsi dan batas ketidakpastian yang dinyatakan."
}$json$::jsonb
WHERE id = '2a979047-87bb-44c3-ae24-8b76f2f41212';
