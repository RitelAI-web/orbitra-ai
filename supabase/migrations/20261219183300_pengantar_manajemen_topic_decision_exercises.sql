-- Topic-specific decision exercises for Semester 1 Pengantar Manajemen.
-- Idempotent: append one chapter-specific exercise only when its type is absent.
with additions(chapter_number, exercise_type, prompt, answer, explanation) as (
 values
 (1,'organization_design_review',
 'Toko dengan dua shift mengalami tugas penerimaan barang yang saling dilempar. Buat aturan handover yang menetapkan satu penanggung jawab, pemeriksa silang, dan jalur eskalasi.',
 'Tetapkan petugas penerimaan sebagai responsible, supervisor shift sebagai accountable, kru gudang sebagai consulted, dan kepala toko sebagai escalation owner. Gunakan checklist jumlah, kondisi, dokumen, selisih, serta tanda tangan digital atau manual bertanggal.',
 'Desain organisasi dinilai dari kejelasan satu pemilik keputusan, pemisahan tugas yang berisiko, dan bukti serah terima. Hindari dua pihak sama-sama dianggap penanggung jawab akhir.'),
 (2,'management_theory_comparison',
 'Toko menerapkan standar waktu pelayanan yang ketat tetapi keluhan staf meningkat. Rancang uji coba yang membandingkan pendekatan ilmiah dan hubungan manusia selama dua minggu.',
 'Bandingkan baseline waktu layanan, kesalahan transaksi, absensi, dan pulse survey staf. Pertahankan standar inti, tambahkan coaching serta sesi umpan balik, lalu evaluasi hasil per shift.',
 'Perbandingan teori harus menghasilkan hipotesis terukur dan menjaga faktor pembanding. Produktivitas tidak boleh dinilai tanpa mutu layanan dan dampak pada pekerja.'),
 (3,'environmental_signal_assessment',
 'Pesaing membuka layanan pesan-antar, sementara biaya pemasok naik 8%. Pilih tiga sinyal lingkungan yang perlu dipantau dan tentukan respons awal toko.',
 'Pantau perubahan konversi pelanggan, biaya per pengiriman, dan margin kontribusi per kategori. Uji layanan antar untuk radius terbatas, negosiasi pemasok, dan evaluasi substitusi produk tanpa mengorbankan mutu.',
 'Sinyal harus punya sumber, frekuensi, ambang pemicu, dan pemilik. Bedakan fakta teramati dari asumsi tentang perilaku pesaing atau pelanggan.'),
 (4,'target_scenario_planning',
 'Target penjualan bulanan ditetapkan naik 20% tanpa data trafik. Susun ulang target dengan skenario konservatif, dasar, dan optimistis.',
 'Gunakan baseline transaksi dan nilai keranjang; buat asumsi trafik, conversion, dan average basket terpisah. Tetapkan target dasar yang dapat ditelusuri, serta trigger revisi bila trafik aktual menyimpang.',
 'Target yang baik memiliki baseline, rumus, asumsi, pemilik, periode, dan batas kapasitas. Skenario mencegah target menjadi angka aspiratif tanpa rencana eksekusi.'),
 (5,'raci_authority_mapping',
 'Tentukan RACI untuk perubahan harga promo, pengadaan stok, jadwal staf, dan kompensasi keluhan pada jaringan tiga cabang.',
 'Kantor pusat menjadi accountable untuk kebijakan harga; kepala toko accountable untuk jadwal dan eksekusi stok lokal sesuai batas; layanan pelanggan memproses keluhan dan eskalasi kompensasi mengikuti limit tertulis.',
 'Setiap aktivitas sebaiknya memiliki satu accountable. RACI harus selaras dengan limit otorisasi, pemisahan tugas, dan mekanisme eskalasi.'),
 (6,'decision_tree_tradeoff',
 'Stok produk utama terlambat datang. Bandingkan tiga keputusan: substitusi, transfer antarcabang, atau menunggu pemasok.',
 'Nilai waktu pemenuhan, margin, biaya transfer, kesesuaian substitusi, dan dampak pelanggan. Pilih transfer untuk kebutuhan mendesak jika stok cabang donor aman; tawarkan substitusi dengan persetujuan pelanggan.',
 'Keputusan yang kuat mengungkap kriteria dan trade-off, bukan hanya memilih opsi. Catat asumsi, risiko, pemilik, dan kondisi untuk mengubah keputusan.'),
 (7,'leadership_coaching_plan',
 'Seorang kasir baru sering salah memindai promo dan kehilangan kepercayaan diri. Buat rencana coaching satu minggu.',
 'Hari pertama observasi tanpa menyalahkan; hari kedua demonstrasi dan latihan; hari ketiga praktik didampingi; hari keempat umpan balik berbasis contoh; hari kelima evaluasi akurasi dan kepercayaan diri.',
 'Coaching memisahkan kesalahan proses, pengetahuan, dan perilaku. Target harus spesifik dan dukungan diberikan sebelum konsekuensi kinerja.'),
 (8,'shift_handover_protocol',
 'Selisih kas dan pesanan click-and-collect tertunda tidak tercatat saat pergantian shift. Rancang protokol komunikasi 10 menit.',
 'Gunakan daftar status kas, transaksi tertunda, pesanan menunggu, stok kritis, insiden, dan tugas terbuka. Pemberi dan penerima shift memeriksa bersama; item kritis diberi pemilik dan tenggat.',
 'Handover efektif bersifat dua arah, tercatat, dan berorientasi pada pengecualian. Pesan harus menyebut kondisi, tindakan, pemilik, dan waktu tindak lanjut.'),
 (9,'kpi_root_cause_drill',
 'Dashboard menunjukkan penjualan naik 6% tetapi laba kotor turun 3%. Tentukan analisis lanjutan sebelum manajer mengambil tindakan.',
 'Pisahkan perubahan volume, harga jual, diskon, product mix, harga pokok, shrinkage, dan retur. Bandingkan per kategori serta cabang; validasi definisi periode dan data transaksi.',
 'KPI tunggal dapat menyembunyikan trade-off. Analisis harus memeriksa driver, kualitas data, segmentasi, dan efek samping sebelum menetapkan intervensi.'),
 (10,'store_process_bottleneck',
 'Antrean kasir meningkat setiap pukul 18.00 sementara pengisian rak juga tertunda. Petakan bottleneck dan buat eksperimen operasional.',
 'Catat kedatangan pelanggan dan waktu layanan per interval; jadwalkan kasir tambahan pada puncak, pindahkan tugas replenishment ke jam lebih sepi, dan uji selama satu minggu.',
 'Perbaikan proses perlu baseline, observasi aliran kerja, batas kapasitas, dan pengukuran waktu tunggu serta ketersediaan rak. Hindari memindahkan bottleneck tanpa mengukurnya.'),
 (11,'workforce_capacity_plan',
 'Absensi mendadak membuat satu shift kekurangan dua orang. Buat keputusan penjadwalan yang menjaga layanan dan keselamatan kerja.',
 'Prioritaskan fungsi kritis, aktifkan daftar staf terlatih lintas tugas, batasi pekerjaan nonkritis, dan minta persetujuan lembur sesuai aturan. Dokumentasikan rasio staf terhadap trafik dan risiko kelelahan.',
 'Perencanaan SDM menyeimbangkan kebutuhan kompetensi, jam kerja, kepatuhan, biaya, dan beban manusia; bukan sekadar mengisi semua slot roster.'),
 (12,'ethical_control_scenario',
 'Supervisor meminta kasir membatalkan transaksi lalu memproses ulang agar target void terlihat lebih baik. Tentukan respons dan kontrol.',
 'Tolak manipulasi pencatatan, simpan bukti transaksi, laporkan melalui jalur kepatuhan, dan minta pemeriksaan log POS oleh pihak berwenang. Lindungi pelapor dari pembalasan.',
 'Tata kelola membutuhkan integritas data, pemisahan kewenangan, jejak audit, dan kanal pelaporan aman. Target kinerja tidak membenarkan perubahan catatan.'),
 (13,'digital_solution_selection',
 'Toko mempertimbangkan aplikasi stok baru tetapi data SKU belum konsisten. Buat keputusan go/no-go dan rencana pilot.',
 'Tunda rollout penuh; bersihkan master SKU, tetapkan pemilik data, uji integrasi POS pada satu kategori dan satu cabang, lalu ukur akurasi stok, waktu proses, error, serta adopsi staf.',
 'Teknologi tidak memperbaiki proses dan data yang belum siap secara otomatis. Pilot harus memiliki kriteria masuk, keamanan, dukungan pengguna, dan kriteria stop.'),
 (14,'customer_journey_recovery',
 'Pelanggan membayar melalui aplikasi, tetapi staf toko tidak melihat pesanan. Susun pemulihan layanan dan perbaikan omnichannel.',
 'Verifikasi bukti pembayaran dan status order, komunikasikan waktu penyelesaian, sediakan pemenuhan atau refund sesuai kebijakan, lalu telusuri integrasi order dan sinkronisasi status.',
 'Pemulihan harus menyelesaikan kebutuhan pelanggan tanpa mengabaikan kontrol pembayaran. Perbaikan sistem mengukur kegagalan antar kanal dan waktu resolusi.'),
 (15,'business_continuity_tabletop',
 'Internet dan listrik padam saat jam ramai. Buat urutan tindakan 30 menit pertama dan syarat membuka kembali transaksi.',
 'Amankan pelanggan dan produk sensitif, aktifkan prosedur darurat, komunikasikan gangguan, gunakan pencatatan manual bernomor hanya bila kebijakan mengizinkan, lalu rekonsiliasi sebelum sistem kembali normal.',
 'Rencana kontinuitas harus menentukan otoritas aktivasi, keselamatan, pencatatan, komunikasi, dan rekonsiliasi. Jangan memproses transaksi tanpa kontrol yang disetujui.'),
 (16,'integrated_branch_decision',
 'Pemilik ingin membuka cabang kedua meski cabang pertama memiliki stockout, turnover staf, dan arus kas tipis. Susun rekomendasi go/no-go bersyarat.',
 'Rekomendasikan menunda ekspansi sampai service level, stabilitas roster, kualitas SOP, dan kas operasi memenuhi ambang yang ditetapkan. Jalankan pilot perbaikan 30 hari dan uji sensitivitas arus kas sebelum investasi.',
 'Keputusan integratif menilai kesiapan operasi, pelanggan, SDM, keuangan, data, dan risiko secara bersamaan. Syarat go harus dapat diuji dan memiliki pemilik serta tenggat.')
)
update retail_course_chapters c
set exercises = coalesce(c.exercises,'[]'::jsonb) || jsonb_build_array(
 jsonb_build_object('type',a.exercise_type,'prompt',a.prompt,'answer',a.answer,'explanation',a.explanation)
), updated_at = now()
from additions a
where c.document_id = 'ef4768c3-b1e1-403a-9676-e252312291fd'
  and c.chapter_number = a.chapter_number
  and not exists (
    select 1 from jsonb_array_elements(coalesce(c.exercises,'[]'::jsonb)) e
    where e->>'type' = a.exercise_type
  );
