-- Reproducible enrichment for Semester 2 — Kewarganegaraan (16 chapters).
-- Adds chapter-specific field labs, worked responses, and React-supported process-flow steps.
begin;
update public.retail_course_chapters c
set content=c.content || E'\\n\\n' || '## Field Lab — Landasan Nilai, Hukum, dan Etika
Gunakan uji empat lapis pada keputusan toko: legalitas, keadilan, dampak stakeholder, dan keterlacakan. Pisahkan fakta dari asumsi serta cantumkan aturan/SOP dan tanggal verifikasi.

## Standar bukti dan refleksi
Berkas praktik wajib memuat fakta yang dapat diverifikasi, asumsi yang belum terbukti, pihak terdampak, dasar aturan/SOP yang perlu diperiksa, keputusan dalam batas kewenangan, pemilik tindakan, tenggat, dan indikator hasil. Untuk regulasi, catat sumber resmi dan tanggal akses; jangan mengandalkan tarif atau ketentuan lama. Data contoh wajib diberi label simulasi.
',
 exercises=coalesce(c.exercises,'[]'::jsonb) || jsonb_build_array('{"type":"kewarganegaraan_field_lab","answer":"Pertahankan timestamp asli, amankan barang, buat berita acara dengan saksi, simpan log serah-terima, dan eskalasi permintaan perubahan catatan.","prompt":"Supervisor meminta kasir mengubah tanggal penemuan barang hilang. Susun catatan keputusan yang melindungi pemilik barang dan petugas.","explanation":"Pembahasan harus menghubungkan konsep bab dengan fakta kasus, hak dan kewajiban, batas kewenangan, bukti yang diperlukan, mitigasi risiko, serta tindak lanjut yang dapat diuji."}'::jsonb),
 visualization='{"type":"process_flow","steps":[{"title":"Kunci kronologi","outcome":"Fakta tidak dimanipulasi.","description":"Catat waktu, lokasi, saksi, dan log asli."},{"title":"Uji aturan","outcome":"Dasar tindakan terverifikasi.","description":"Periksa SOP barang temuan dan batas kewenangan."},{"title":"Nilai dampak","outcome":"Risiko tiap pihak terlihat.","description":"Timbang hak pemilik, petugas, dan organisasi."},{"title":"Dokumentasikan","outcome":"Audit trail utuh.","description":"Buat berita acara dan jalur eskalasi."}],"title":"Landasan Nilai, Hukum, dan Etika — decision pathway","caption":"Alur keputusan khusus kasus bab. Tiap tahap menunjukkan bukti dan hasil yang perlu diverifikasi."}'::jsonb,
 updated_at=now()
from public.retail_knowledge_documents d
where d.id=c.document_id and d.title='Semester 2 — Kewarganegaraan'
and d.content_kind='course_material' and c.chapter_number=1
and not exists(select 1 from jsonb_array_elements(coalesce(c.exercises,'[]'::jsonb)) e where e->>'type'='kewarganegaraan_field_lab');

update public.retail_course_chapters c
set content=c.content || E'\\n\\n' || '## Field Lab — Hak, Kewajiban, dan Tanggung Jawab
Petakan hak pelanggan, pekerja, pemasok, dan pemilik usaha bersama kewajiban yang melekat. Gunakan RACI agar pemulihan pelanggan tidak dibebankan seluruhnya pada kasir.

## Standar bukti dan refleksi
Berkas praktik wajib memuat fakta yang dapat diverifikasi, asumsi yang belum terbukti, pihak terdampak, dasar aturan/SOP yang perlu diperiksa, keputusan dalam batas kewenangan, pemilik tindakan, tenggat, dan indikator hasil. Untuk regulasi, catat sumber resmi dan tanggal akses; jangan mengandalkan tarif atau ketentuan lama. Data contoh wajib diberi label simulasi.
',
 exercises=coalesce(c.exercises,'[]'::jsonb) || jsonb_build_array('{"type":"kewarganegaraan_field_lab","answer":"Kasir menahan klaim dan memanggil supervisor; admin harga memeriksa master serta waktu perubahan; manajer mengesahkan solusi sesuai kebijakan; PIC toko memperbaiki label dan mengaudit sampel.","prompt":"Label rak berbeda dari POS. Buat RACI dan alur penyelesaian sebelum transaksi ditutup.","explanation":"Pembahasan harus menghubungkan konsep bab dengan fakta kasus, hak dan kewajiban, batas kewenangan, bukti yang diperlukan, mitigasi risiko, serta tindak lanjut yang dapat diuji."}'::jsonb),
 visualization='{"type":"process_flow","steps":[{"title":"Identifikasi pihak","outcome":"Pihak terdampak terpetakan.","description":"Daftar hak dan kebutuhan pelanggan, pekerja, dan toko."},{"title":"Tetapkan peran","outcome":"Tidak ada tugas menggantung.","description":"Bedakan pelaksana, penanggung jawab, pemberi persetujuan, dan penerima info."},{"title":"Pulihkan transaksi","outcome":"Pelanggan mendapat kepastian.","description":"Verifikasi bukti dan berikan penjelasan serta opsi yang sah."},{"title":"Cegah ulang","outcome":"Akar proses ditangani.","description":"Perbaiki sumber harga dan audit label."}],"title":"Hak, Kewajiban, dan Tanggung Jawab — decision pathway","caption":"Alur keputusan khusus kasus bab. Tiap tahap menunjukkan bukti dan hasil yang perlu diverifikasi."}'::jsonb,
 updated_at=now()
from public.retail_knowledge_documents d
where d.id=c.document_id and d.title='Semester 2 — Kewarganegaraan'
and d.content_kind='course_material' and c.chapter_number=2
and not exists(select 1 from jsonb_array_elements(coalesce(c.exercises,'[]'::jsonb)) e where e->>'type'='kewarganegaraan_field_lab');

update public.retail_course_chapters c
set content=c.content || E'\\n\\n' || '## Field Lab — Integritas dan Pencegahan Konflik Kepentingan
Konflik kepentingan harus diungkap sebelum keputusan. Terapkan recusal, pemisahan tugas, kriteria pemasok berbobot, dan larangan memakai informasi penawaran pesaing untuk keuntungan pihak terkait.

## Standar bukti dan refleksi
Berkas praktik wajib memuat fakta yang dapat diverifikasi, asumsi yang belum terbukti, pihak terdampak, dasar aturan/SOP yang perlu diperiksa, keputusan dalam batas kewenangan, pemilik tindakan, tenggat, dan indikator hasil. Untuk regulasi, catat sumber resmi dan tanggal akses; jangan mengandalkan tarif atau ketentuan lama. Data contoh wajib diberi label simulasi.
',
 exercises=coalesce(c.exercises,'[]'::jsonb) || jsonb_build_array('{"type":"kewarganegaraan_field_lab","answer":"Deklarasikan hubungan, keluarkan penilai dari akses dan skor, tunjuk evaluator independen, gunakan kriteria seragam, dan simpan notulen serta jejak akses dokumen.","prompt":"Penilai tender kemasan memiliki hubungan keluarga dengan salah satu pemasok. Rancang mitigasi dan catatan keputusan.","explanation":"Pembahasan harus menghubungkan konsep bab dengan fakta kasus, hak dan kewajiban, batas kewenangan, bukti yang diperlukan, mitigasi risiko, serta tindak lanjut yang dapat diuji."}'::jsonb),
 visualization='{"type":"process_flow","steps":[{"title":"Ungkap relasi","outcome":"Konflik terlihat sejak awal.","description":"Catat hubungan, jenis kepentingan, dan proses terdampak."},{"title":"Batasi akses","outcome":"Informasi terlindungi.","description":"Cabut peran evaluasi dan akses penawaran bila perlu."},{"title":"Evaluasi independen","outcome":"Perbandingan objektif.","description":"Gunakan bobot kualitas, total biaya, lead time, dan kepatuhan."},{"title":"Simpan bukti","outcome":"Keputusan dapat diaudit.","description":"Arsipkan deklarasi, skor, dan persetujuan."}],"title":"Integritas dan Pencegahan Konflik Kepentingan — decision pathway","caption":"Alur keputusan khusus kasus bab. Tiap tahap menunjukkan bukti dan hasil yang perlu diverifikasi."}'::jsonb,
 updated_at=now()
from public.retail_knowledge_documents d
where d.id=c.document_id and d.title='Semester 2 — Kewarganegaraan'
and d.content_kind='course_material' and c.chapter_number=3
and not exists(select 1 from jsonb_array_elements(coalesce(c.exercises,'[]'::jsonb)) e where e->>'type'='kewarganegaraan_field_lab');

update public.retail_course_chapters c
set content=c.content || E'\\n\\n' || '## Field Lab — Keadilan, Inklusi, dan Kesetaraan
Audit aksesibilitas toko dari pintu hingga kasir. Bedakan kesamaan perlakuan dari akomodasi yang adil; tanyakan bantuan yang diinginkan tanpa menebak kebutuhan dari penampilan.

## Standar bukti dan refleksi
Berkas praktik wajib memuat fakta yang dapat diverifikasi, asumsi yang belum terbukti, pihak terdampak, dasar aturan/SOP yang perlu diperiksa, keputusan dalam batas kewenangan, pemilik tindakan, tenggat, dan indikator hasil. Untuk regulasi, catat sumber resmi dan tanggal akses; jangan mengandalkan tarif atau ketentuan lama. Data contoh wajib diberi label simulasi.
',
 exercises=coalesce(c.exercises,'[]'::jsonb) || jsonb_build_array('{"type":"kewarganegaraan_field_lab","answer":"Pindahkan produk penting ke rentang jangkau aman, sediakan bantuan yang diminta, periksa lebar lorong dan signage, lalu uji bersama pengguna dan ukur waktu penyelesaian.","prompt":"Pelanggan pengguna kursi roda tidak dapat menjangkau produk promo di rak atas. Susun rencana perbaikan yang dapat diuji.","explanation":"Pembahasan harus menghubungkan konsep bab dengan fakta kasus, hak dan kewajiban, batas kewenangan, bukti yang diperlukan, mitigasi risiko, serta tindak lanjut yang dapat diuji."}'::jsonb),
 visualization='{"type":"process_flow","steps":[{"title":"Petakan hambatan","outcome":"Daftar hambatan faktual.","description":"Periksa pintu, lorong, rak, kasir, signage, dan kanal bantuan."},{"title":"Prioritaskan","outcome":"Urutan perbaikan jelas.","description":"Nilai keselamatan, dampak, frekuensi, dan biaya."},{"title":"Rancang akomodasi","outcome":"Pelanggan tetap mandiri.","description":"Sediakan akses produk dan pilihan komunikasi."},{"title":"Uji dengan pengguna","outcome":"Perbaikan tervalidasi.","description":"Observasi ulang dan catat umpan balik."}],"title":"Keadilan, Inklusi, dan Kesetaraan — decision pathway","caption":"Alur keputusan khusus kasus bab. Tiap tahap menunjukkan bukti dan hasil yang perlu diverifikasi."}'::jsonb,
 updated_at=now()
from public.retail_knowledge_documents d
where d.id=c.document_id and d.title='Semester 2 — Kewarganegaraan'
and d.content_kind='course_material' and c.chapter_number=4
and not exists(select 1 from jsonb_array_elements(coalesce(c.exercises,'[]'::jsonb)) e where e->>'type'='kewarganegaraan_field_lab');

update public.retail_course_chapters c
set content=c.content || E'\\n\\n' || '## Field Lab — Etika Transaksi dan Perlindungan Konsumen
Jaga transparansi harga, syarat promo, retur, garansi, dan bukti transaksi. Petugas tidak boleh mengarang hak atau menolak keluhan; verifikasi ketentuan yang berlaku dan eskalasi isu keselamatan produk.

## Standar bukti dan refleksi
Berkas praktik wajib memuat fakta yang dapat diverifikasi, asumsi yang belum terbukti, pihak terdampak, dasar aturan/SOP yang perlu diperiksa, keputusan dalam batas kewenangan, pemilik tindakan, tenggat, dan indikator hasil. Untuk regulasi, catat sumber resmi dan tanggal akses; jangan mengandalkan tarif atau ketentuan lama. Data contoh wajib diberi label simulasi.
',
 exercises=coalesce(c.exercises,'[]'::jsonb) || jsonb_build_array('{"type":"kewarganegaraan_field_lab","answer":"Hentikan klaim yang ambigu, tampilkan SKU, periode, stok, batas pembelian, dan pengecualian; koreksi materi dan beri penjelasan yang sama pada kanal digital serta toko.","prompt":"Promo buy-one-get-one tidak menampilkan batas SKU dan periode secara jelas. Audit informasi sebelum transaksi.","explanation":"Pembahasan harus menghubungkan konsep bab dengan fakta kasus, hak dan kewajiban, batas kewenangan, bukti yang diperlukan, mitigasi risiko, serta tindak lanjut yang dapat diuji."}'::jsonb),
 visualization='{"type":"process_flow","steps":[{"title":"Inventarisir janji","outcome":"Semua klaim diperiksa.","description":"Kumpulkan label, banner, halaman produk, dan skrip kasir."},{"title":"Uji kejelasan","outcome":"Tidak ada syarat tersembunyi.","description":"Pastikan harga akhir, syarat, periode, dan pengecualian terbaca."},{"title":"Sinkronkan kanal","outcome":"Informasi konsisten.","description":"Bandingkan aplikasi, label, POS, dan materi promosi."},{"title":"Tangani komplain","outcome":"Hak konsumen dihormati.","description":"Sediakan bukti, opsi pemulihan, dan PIC."}],"title":"Etika Transaksi dan Perlindungan Konsumen — decision pathway","caption":"Alur keputusan khusus kasus bab. Tiap tahap menunjukkan bukti dan hasil yang perlu diverifikasi."}'::jsonb,
 updated_at=now()
from public.retail_knowledge_documents d
where d.id=c.document_id and d.title='Semester 2 — Kewarganegaraan'
and d.content_kind='course_material' and c.chapter_number=5
and not exists(select 1 from jsonb_array_elements(coalesce(c.exercises,'[]'::jsonb)) e where e->>'type'='kewarganegaraan_field_lab');

update public.retail_course_chapters c
set content=c.content || E'\\n\\n' || '## Field Lab — Bentuk Badan Usaha dan Perizinan
Pilih bentuk usaha dan perizinan berdasarkan skala, risiko, aktivitas, struktur kepemilikan, dan tanggung jawab. Gunakan sumber resmi terbaru untuk memeriksa klasifikasi kegiatan, NIB, izin/sertifikat sektoral, dan kewajiban daerah; materi ini bukan nasihat hukum.

## Standar bukti dan refleksi
Berkas praktik wajib memuat fakta yang dapat diverifikasi, asumsi yang belum terbukti, pihak terdampak, dasar aturan/SOP yang perlu diperiksa, keputusan dalam batas kewenangan, pemilik tindakan, tenggat, dan indikator hasil. Untuk regulasi, catat sumber resmi dan tanggal akses; jangan mengandalkan tarif atau ketentuan lama. Data contoh wajib diberi label simulasi.
',
 exercises=coalesce(c.exercises,'[]'::jsonb) || jsonb_build_array('{"type":"kewarganegaraan_field_lab","answer":"Petakan kegiatan dan produk, bentuk badan usaha, lokasi, KBLI yang sesuai, NIB dan perizinan berbasis risiko, ketentuan produk/label, pajak, serta izin tambahan yang diverifikasi di portal resmi.","prompt":"UMKM membuka toko kosmetik dan ingin menambah kanal marketplace. Buat daftar pemeriksaan perizinan sebelum ekspansi.","explanation":"Pembahasan harus menghubungkan konsep bab dengan fakta kasus, hak dan kewajiban, batas kewenangan, bukti yang diperlukan, mitigasi risiko, serta tindak lanjut yang dapat diuji."}'::jsonb),
 visualization='{"type":"process_flow","steps":[{"title":"Petakan kegiatan","outcome":"Ruang lingkup usaha jelas.","description":"Daftar aktivitas toko, kanal, produk, dan lokasi."},{"title":"Tentukan struktur","outcome":"Bentuk usaha punya alasan.","description":"Bandingkan tanggung jawab, modal, dan tata kelola."},{"title":"Periksa izin","outcome":"Persyaratan terkini terdata.","description":"Verifikasi KBLI, NIB, risiko, dan izin sektoral di sumber resmi."},{"title":"Buat kalender","outcome":"Kepatuhan berkelanjutan.","description":"Tetapkan PIC, masa berlaku, dan pengingat pembaruan."}],"title":"Bentuk Badan Usaha dan Perizinan — decision pathway","caption":"Alur keputusan khusus kasus bab. Tiap tahap menunjukkan bukti dan hasil yang perlu diverifikasi."}'::jsonb,
 updated_at=now()
from public.retail_knowledge_documents d
where d.id=c.document_id and d.title='Semester 2 — Kewarganegaraan'
and d.content_kind='course_material' and c.chapter_number=6
and not exists(select 1 from jsonb_array_elements(coalesce(c.exercises,'[]'::jsonb)) e where e->>'type'='kewarganegaraan_field_lab');

update public.retail_course_chapters c
set content=c.content || E'\\n\\n' || '## Field Lab — Kontrak, Bukti, dan Tanggung Jawab Hukum
Kontrak pemasok dan mitra harus menjelaskan objek, spesifikasi, harga, satuan, pengiriman, penerimaan, pembayaran, retur, force majeure, penyelesaian sengketa, dan bukti persetujuan. Jangan menganggap chat informal menggantikan kontrak yang diwajibkan.

## Standar bukti dan refleksi
Berkas praktik wajib memuat fakta yang dapat diverifikasi, asumsi yang belum terbukti, pihak terdampak, dasar aturan/SOP yang perlu diperiksa, keputusan dalam batas kewenangan, pemilik tindakan, tenggat, dan indikator hasil. Untuk regulasi, catat sumber resmi dan tanggal akses; jangan mengandalkan tarif atau ketentuan lama. Data contoh wajib diberi label simulasi.
',
 exercises=coalesce(c.exercises,'[]'::jsonb) || jsonb_build_array('{"type":"kewarganegaraan_field_lab","answer":"Cocokkan PO, kontrak, surat jalan, hasil pemeriksaan, foto, dan komunikasi; karantina barang, buat berita acara, lalu gunakan klausul klaim dan eskalasi.","prompt":"Barang datang tidak sesuai spesifikasi PO dan pemasok menolak retur. Buat berkas bukti dan jalur penyelesaian.","explanation":"Pembahasan harus menghubungkan konsep bab dengan fakta kasus, hak dan kewajiban, batas kewenangan, bukti yang diperlukan, mitigasi risiko, serta tindak lanjut yang dapat diuji."}'::jsonb),
 visualization='{"type":"process_flow","steps":[{"title":"Periksa dokumen","outcome":"Kewajiban disepakati jelas.","description":"Cocokkan PO, kontrak, spesifikasi, dan otorisasi."},{"title":"Buktikan selisih","outcome":"Klaim punya dasar.","description":"Catat kuantitas, mutu, batch, foto, dan waktu."},{"title":"Terapkan klausul","outcome":"Hak kontraktual dijalankan.","description":"Gunakan prosedur penolakan, penggantian, atau kredit."},{"title":"Tutup sengketa","outcome":"Risiko tidak berulang.","description":"Catat persetujuan dan bukti penyelesaian."}],"title":"Kontrak, Bukti, dan Tanggung Jawab Hukum — decision pathway","caption":"Alur keputusan khusus kasus bab. Tiap tahap menunjukkan bukti dan hasil yang perlu diverifikasi."}'::jsonb,
 updated_at=now()
from public.retail_knowledge_documents d
where d.id=c.document_id and d.title='Semester 2 — Kewarganegaraan'
and d.content_kind='course_material' and c.chapter_number=7
and not exists(select 1 from jsonb_array_elements(coalesce(c.exercises,'[]'::jsonb)) e where e->>'type'='kewarganegaraan_field_lab');

update public.retail_course_chapters c
set content=c.content || E'\\n\\n' || '## Field Lab — Ketenagakerjaan dan Hak Pekerja
Kelola hubungan kerja dengan kontrak dan pencatatan yang benar, jadwal, upah, waktu kerja, istirahat, keselamatan, perlindungan dari pelecehan, dan kanal keluhan. Verifikasi ketentuan terbaru karena aturan ketenagakerjaan dapat berubah.

## Standar bukti dan refleksi
Berkas praktik wajib memuat fakta yang dapat diverifikasi, asumsi yang belum terbukti, pihak terdampak, dasar aturan/SOP yang perlu diperiksa, keputusan dalam batas kewenangan, pemilik tindakan, tenggat, dan indikator hasil. Untuk regulasi, catat sumber resmi dan tanggal akses; jangan mengandalkan tarif atau ketentuan lama. Data contoh wajib diberi label simulasi.
',
 exercises=coalesce(c.exercises,'[]'::jsonb) || jsonb_build_array('{"type":"kewarganegaraan_field_lab","answer":"Rekonsiliasi jadwal aktual, absensi, lembur, istirahat, dan persetujuan; koreksi roster, hitung hak sesuai aturan terkini, serta sediakan kanal pengaduan aman.","prompt":"Jadwal shift berulang membuat pekerja melewati batas jam dan tidak memperoleh istirahat yang layak. Audit dan perbaiki roster.","explanation":"Pembahasan harus menghubungkan konsep bab dengan fakta kasus, hak dan kewajiban, batas kewenangan, bukti yang diperlukan, mitigasi risiko, serta tindak lanjut yang dapat diuji."}'::jsonb),
 visualization='{"type":"process_flow","steps":[{"title":"Audit kondisi","outcome":"Kesenjangan ditemukan.","description":"Bandingkan kontrak, roster, absensi, dan kondisi kerja."},{"title":"Uji kepatuhan","outcome":"Risiko dipetakan.","description":"Periksa jam, istirahat, upah, lembur, dan K3."},{"title":"Pulihkan hak","outcome":"Pekerja terlindungi.","description":"Koreksi jadwal dan pembayaran melalui proses resmi."},{"title":"Pantau","outcome":"Pelanggaran terdeteksi dini.","description":"Review roster dan keluhan secara berkala."}],"title":"Ketenagakerjaan dan Hak Pekerja — decision pathway","caption":"Alur keputusan khusus kasus bab. Tiap tahap menunjukkan bukti dan hasil yang perlu diverifikasi."}'::jsonb,
 updated_at=now()
from public.retail_knowledge_documents d
where d.id=c.document_id and d.title='Semester 2 — Kewarganegaraan'
and d.content_kind='course_material' and c.chapter_number=8
and not exists(select 1 from jsonb_array_elements(coalesce(c.exercises,'[]'::jsonb)) e where e->>'type'='kewarganegaraan_field_lab');

update public.retail_course_chapters c
set content=c.content || E'\\n\\n' || '## Field Lab — Pajak, Retribusi, dan Kepatuhan
Pisahkan omzet, dasar pengenaan pajak, pajak keluaran/masukan bila relevan, bukti potong, dan kewajiban daerah. Jangan memakai tarif hafalan tanpa memeriksa status wajib pajak, jenis transaksi, periode, dan aturan terbaru.

## Standar bukti dan refleksi
Berkas praktik wajib memuat fakta yang dapat diverifikasi, asumsi yang belum terbukti, pihak terdampak, dasar aturan/SOP yang perlu diperiksa, keputusan dalam batas kewenangan, pemilik tindakan, tenggat, dan indikator hasil. Untuk regulasi, catat sumber resmi dan tanggal akses; jangan mengandalkan tarif atau ketentuan lama. Data contoh wajib diberi label simulasi.
',
 exercises=coalesce(c.exercises,'[]'::jsonb) || jsonb_build_array('{"type":"kewarganegaraan_field_lab","answer":"Pisahkan akun kas, rekonsiliasi POS-bank-faktur, validasi dokumen, kalender setor/lapor, dan review oleh pihak berwenang; tarif dan kewajiban diverifikasi pada kanal resmi.","prompt":"Pemilik toko mencampur uang kas harian dengan dana pajak dan tidak merekonsiliasi faktur. Rancang kontrol bulanan.","explanation":"Pembahasan harus menghubungkan konsep bab dengan fakta kasus, hak dan kewajiban, batas kewenangan, bukti yang diperlukan, mitigasi risiko, serta tindak lanjut yang dapat diuji."}'::jsonb),
 visualization='{"type":"process_flow","steps":[{"title":"Petakan transaksi","outcome":"Basis pencatatan bersih.","description":"Klasifikasikan penjualan, retur, pembelian, dan biaya."},{"title":"Rekonsiliasi","outcome":"Selisih teridentifikasi.","description":"Cocokkan POS, bank, kas, dan dokumen pajak."},{"title":"Verifikasi aturan","outcome":"Perhitungan berdasar aturan.","description":"Periksa status, objek, tarif, dan tenggat resmi."},{"title":"Kontrol pelaporan","outcome":"Kewajiban terpantau.","description":"Tetapkan reviewer, arsip, dan kalender."}],"title":"Pajak, Retribusi, dan Kepatuhan — decision pathway","caption":"Alur keputusan khusus kasus bab. Tiap tahap menunjukkan bukti dan hasil yang perlu diverifikasi."}'::jsonb,
 updated_at=now()
from public.retail_knowledge_documents d
where d.id=c.document_id and d.title='Semester 2 — Kewarganegaraan'
and d.content_kind='course_material' and c.chapter_number=9
and not exists(select 1 from jsonb_array_elements(coalesce(c.exercises,'[]'::jsonb)) e where e->>'type'='kewarganegaraan_field_lab');

update public.retail_course_chapters c
set content=c.content || E'\\n\\n' || '## Field Lab — Persaingan Usaha dan Praktik Perdagangan
Hindari perjanjian harga, pembagian pasar, boikot, atau koordinasi tender yang dapat merusak persaingan. Promosi kompetitif harus transparan, tidak menyesatkan, dan tidak memakai praktik predatori; eskalasi tinjauan hukum untuk keputusan berisiko.

## Standar bukti dan refleksi
Berkas praktik wajib memuat fakta yang dapat diverifikasi, asumsi yang belum terbukti, pihak terdampak, dasar aturan/SOP yang perlu diperiksa, keputusan dalam batas kewenangan, pemilik tindakan, tenggat, dan indikator hasil. Untuk regulasi, catat sumber resmi dan tanggal akses; jangan mengandalkan tarif atau ketentuan lama. Data contoh wajib diberi label simulasi.
',
 exercises=coalesce(c.exercises,'[]'::jsonb) || jsonb_build_array('{"type":"kewarganegaraan_field_lab","answer":"Tolak koordinasi harga dan pertukaran informasi sensitif, dokumentasikan kontak, teruskan ke fungsi kepatuhan, dan susun strategi harga mandiri dari data yang sah.","prompt":"Beberapa toko pesaing mengajak menyepakati harga jual minimum dan bertukar data harga mendatang. Buat respons staf.","explanation":"Pembahasan harus menghubungkan konsep bab dengan fakta kasus, hak dan kewajiban, batas kewenangan, bukti yang diperlukan, mitigasi risiko, serta tindak lanjut yang dapat diuji."}'::jsonb),
 visualization='{"type":"process_flow","steps":[{"title":"Kenali sinyal","outcome":"Risiko terdeteksi.","description":"Tandai ajakan harga bersama, pasar, tender, atau boikot."},{"title":"Hentikan pertukaran","outcome":"Koordinasi tidak terjadi.","description":"Jangan berbagi rencana harga atau data sensitif ke pesaing."},{"title":"Eskalasi","outcome":"Respons terkontrol.","description":"Catat fakta dan minta tinjauan kepatuhan."},{"title":"Bangun strategi mandiri","outcome":"Persaingan sehat.","description":"Gunakan biaya, pelanggan, dan data publik yang sah."}],"title":"Persaingan Usaha dan Praktik Perdagangan — decision pathway","caption":"Alur keputusan khusus kasus bab. Tiap tahap menunjukkan bukti dan hasil yang perlu diverifikasi."}'::jsonb,
 updated_at=now()
from public.retail_knowledge_documents d
where d.id=c.document_id and d.title='Semester 2 — Kewarganegaraan'
and d.content_kind='course_material' and c.chapter_number=10
and not exists(select 1 from jsonb_array_elements(coalesce(c.exercises,'[]'::jsonb)) e where e->>'type'='kewarganegaraan_field_lab');

update public.retail_course_chapters c
set content=c.content || E'\\n\\n' || '## Field Lab — Privasi, Data, dan Keamanan Informasi
Terapkan minimisasi data, tujuan spesifik, dasar pemrosesan yang sesuai, kontrol akses, keamanan, retensi, pemenuhan hak subjek data, dan respons insiden. Hindari menaruh identitas atau foto pelanggan di grup umum.

## Standar bukti dan refleksi
Berkas praktik wajib memuat fakta yang dapat diverifikasi, asumsi yang belum terbukti, pihak terdampak, dasar aturan/SOP yang perlu diperiksa, keputusan dalam batas kewenangan, pemilik tindakan, tenggat, dan indikator hasil. Untuk regulasi, catat sumber resmi dan tanggal akses; jangan mengandalkan tarif atau ketentuan lama. Data contoh wajib diberi label simulasi.
',
 exercises=coalesce(c.exercises,'[]'::jsonb) || jsonb_build_array('{"type":"kewarganegaraan_field_lab","answer":"Hapus akses melalui prosedur resmi, hentikan penerusan, laporkan ke PIC privasi/keamanan, nilai dampak dan kewajiban pemberitahuan, serta latih penggunaan kanal terbatas dan data tersamarkan.","prompt":"Kasir mengirim foto struk berisi nomor telepon ke grup pesan seluruh cabang. Susun containment dan pencegahan.","explanation":"Pembahasan harus menghubungkan konsep bab dengan fakta kasus, hak dan kewajiban, batas kewenangan, bukti yang diperlukan, mitigasi risiko, serta tindak lanjut yang dapat diuji."}'::jsonb),
 visualization='{"type":"process_flow","steps":[{"title":"Batasi data","outcome":"Data berlebih dihindari.","description":"Tentukan tujuan dan field minimum yang diperlukan."},{"title":"Atur akses","outcome":"Paparan dibatasi.","description":"Terapkan role, kanal resmi, dan autentikasi."},{"title":"Tanggapi insiden","outcome":"Insiden ditangani.","description":"Containment, dokumentasi, penilaian dampak, dan eskalasi."},{"title":"Tinjau retensi","outcome":"Data tidak disimpan berlebihan.","description":"Hapus atau anonimisasi sesuai jadwal dan dasar."}],"title":"Privasi, Data, dan Keamanan Informasi — decision pathway","caption":"Alur keputusan khusus kasus bab. Tiap tahap menunjukkan bukti dan hasil yang perlu diverifikasi."}'::jsonb,
 updated_at=now()
from public.retail_knowledge_documents d
where d.id=c.document_id and d.title='Semester 2 — Kewarganegaraan'
and d.content_kind='course_material' and c.chapter_number=11
and not exists(select 1 from jsonb_array_elements(coalesce(c.exercises,'[]'::jsonb)) e where e->>'type'='kewarganegaraan_field_lab');

update public.retail_course_chapters c
set content=c.content || E'\\n\\n' || '## Field Lab — Produk Aman, Label, dan Informasi
Informasi produk harus akurat, terbaca, sesuai bahasa dan ketentuan kategori, serta tidak menyesatkan mengenai komposisi, ukuran, asal, garansi, risiko, dan kedaluwarsa. Produk berisiko harus ditahan sampai verifikasi selesai.

## Standar bukti dan refleksi
Berkas praktik wajib memuat fakta yang dapat diverifikasi, asumsi yang belum terbukti, pihak terdampak, dasar aturan/SOP yang perlu diperiksa, keputusan dalam batas kewenangan, pemilik tindakan, tenggat, dan indikator hasil. Untuk regulasi, catat sumber resmi dan tanggal akses; jangan mengandalkan tarif atau ketentuan lama. Data contoh wajib diberi label simulasi.
',
 exercises=coalesce(c.exercises,'[]'::jsonb) || jsonb_build_array('{"type":"kewarganegaraan_field_lab","answer":"Hentikan penjualan batch terkait, pisahkan stok, cocokkan dokumen pemasok dan kemasan, eskalasi ke QA, koreksi data hanya setelah bukti, dan catat disposisi.","prompt":"Label pangan menunjukkan tanggal berbeda dari kemasan dan sistem. Rancang keputusan karantina dan koreksi.","explanation":"Pembahasan harus menghubungkan konsep bab dengan fakta kasus, hak dan kewajiban, batas kewenangan, bukti yang diperlukan, mitigasi risiko, serta tindak lanjut yang dapat diuji."}'::jsonb),
 visualization='{"type":"process_flow","steps":[{"title":"Tahan produk","outcome":"Risiko penjualan berhenti.","description":"Identifikasi SKU, batch, dan cakupan lot terdampak."},{"title":"Verifikasi label","outcome":"Sumber selisih ditemukan.","description":"Cocokkan kemasan, dokumen, dan data sistem."},{"title":"Tentukan disposisi","outcome":"Produk aman terkendali.","description":"Rilis, retur, atau musnahkan sesuai otorisasi."},{"title":"Pulihkan informasi","outcome":"Pelanggan terlindungi.","description":"Perbarui label dan audit batch lain."}],"title":"Produk Aman, Label, dan Informasi — decision pathway","caption":"Alur keputusan khusus kasus bab. Tiap tahap menunjukkan bukti dan hasil yang perlu diverifikasi."}'::jsonb,
 updated_at=now()
from public.retail_knowledge_documents d
where d.id=c.document_id and d.title='Semester 2 — Kewarganegaraan'
and d.content_kind='course_material' and c.chapter_number=12
and not exists(select 1 from jsonb_array_elements(coalesce(c.exercises,'[]'::jsonb)) e where e->>'type'='kewarganegaraan_field_lab');

update public.retail_course_chapters c
set content=c.content || E'\\n\\n' || '## Field Lab — Tanggung Jawab Sosial dan Lingkungan
Ukur dampak lingkungan dengan baseline yang jelas: energi, air, kemasan, limbah, makanan terbuang, dan logistik. Hindari klaim hijau absolut tanpa bukti; intervensi harus memeriksa keselamatan pangan dan aturan donasi/limbah.

## Standar bukti dan refleksi
Berkas praktik wajib memuat fakta yang dapat diverifikasi, asumsi yang belum terbukti, pihak terdampak, dasar aturan/SOP yang perlu diperiksa, keputusan dalam batas kewenangan, pemilik tindakan, tenggat, dan indikator hasil. Untuk regulasi, catat sumber resmi dan tanggal akses; jangan mengandalkan tarif atau ketentuan lama. Data contoh wajib diberi label simulasi.
',
 exercises=coalesce(c.exercises,'[]'::jsonb) || jsonb_build_array('{"type":"kewarganegaraan_field_lab","answer":"Timbang limbah per kategori, catat produk rusak/kedaluwarsa, perbaiki FEFO, uji pengurangan kemasan, dan laporkan perubahan serta keterbatasan data.","prompt":"Toko mengklaim zero-waste tetapi belum menimbang limbah dan sering membuang produk mendekati kedaluwarsa. Buat pilot 4 minggu.","explanation":"Pembahasan harus menghubungkan konsep bab dengan fakta kasus, hak dan kewajiban, batas kewenangan, bukti yang diperlukan, mitigasi risiko, serta tindak lanjut yang dapat diuji."}'::jsonb),
 visualization='{"type":"process_flow","steps":[{"title":"Bangun baseline","outcome":"Kondisi awal terukur.","description":"Timbang limbah, kemasan, energi, dan produk terbuang."},{"title":"Pilih intervensi","outcome":"Aksi sesuai sumber dampak.","description":"Prioritaskan FEFO, pengadaan, dan pengurangan kemasan."},{"title":"Uji pilot","outcome":"Efek dapat dinilai.","description":"Bandingkan empat minggu dengan baseline."},{"title":"Laporkan jujur","outcome":"Tidak greenwashing.","description":"Sebut hasil, metode, dan batas klaim."}],"title":"Tanggung Jawab Sosial dan Lingkungan — decision pathway","caption":"Alur keputusan khusus kasus bab. Tiap tahap menunjukkan bukti dan hasil yang perlu diverifikasi."}'::jsonb,
 updated_at=now()
from public.retail_knowledge_documents d
where d.id=c.document_id and d.title='Semester 2 — Kewarganegaraan'
and d.content_kind='course_material' and c.chapter_number=13
and not exists(select 1 from jsonb_array_elements(coalesce(c.exercises,'[]'::jsonb)) e where e->>'type'='kewarganegaraan_field_lab');

update public.retail_course_chapters c
set content=c.content || E'\\n\\n' || '## Field Lab — Pengaduan, Sengketa, dan Penyelesaian
Tangani sengketa dengan intake netral, bukti terjaga, klasifikasi urgensi, SLA, kewenangan solusi, dan jalur eskalasi. Mediasi atau jalur formal dipilih sesuai sifat perkara dan ketentuan, bukan untuk menekan pengadu.

## Standar bukti dan refleksi
Berkas praktik wajib memuat fakta yang dapat diverifikasi, asumsi yang belum terbukti, pihak terdampak, dasar aturan/SOP yang perlu diperiksa, keputusan dalam batas kewenangan, pemilik tindakan, tenggat, dan indikator hasil. Untuk regulasi, catat sumber resmi dan tanggal akses; jangan mengandalkan tarif atau ketentuan lama. Data contoh wajib diberi label simulasi.
',
 exercises=coalesce(c.exercises,'[]'::jsonb) || jsonb_build_array('{"type":"kewarganegaraan_field_lab","answer":"Buat nomor kasus, amankan struk/serial dan kronologi, verifikasi garansi, berikan opsi dan waktu update realistis, serta eskalasi bila batas SLA atau keselamatan terlampaui.","prompt":"Produk elektronik rusak setelah pembelian; pelanggan meminta kepastian sebelum garansi selesai. Rancang case file dan komunikasi.","explanation":"Pembahasan harus menghubungkan konsep bab dengan fakta kasus, hak dan kewajiban, batas kewenangan, bukti yang diperlukan, mitigasi risiko, serta tindak lanjut yang dapat diuji."}'::jsonb),
 visualization='{"type":"process_flow","steps":[{"title":"Terima laporan","outcome":"Kasus terlacak.","description":"Catat kronologi, permintaan, dan bukti minimum."},{"title":"Klasifikasikan","outcome":"Prioritas jelas.","description":"Nilai keselamatan, nilai, urgensi, dan SLA."},{"title":"Pilih jalur","outcome":"Jalur proporsional.","description":"Verifikasi garansi, negosiasi, mediasi, atau eskalasi formal."},{"title":"Konfirmasi hasil","outcome":"Loop tertutup.","description":"Catat kesepakatan dan tindak lanjut."}],"title":"Pengaduan, Sengketa, dan Penyelesaian — decision pathway","caption":"Alur keputusan khusus kasus bab. Tiap tahap menunjukkan bukti dan hasil yang perlu diverifikasi."}'::jsonb,
 updated_at=now()
from public.retail_knowledge_documents d
where d.id=c.document_id and d.title='Semester 2 — Kewarganegaraan'
and d.content_kind='course_material' and c.chapter_number=14
and not exists(select 1 from jsonb_array_elements(coalesce(c.exercises,'[]'::jsonb)) e where e->>'type'='kewarganegaraan_field_lab');

update public.retail_course_chapters c
set content=c.content || E'\\n\\n' || '## Field Lab — Audit Kepatuhan dan Tata Kelola
Program audit harus punya tujuan, kriteria, populasi, sampel berbasis risiko, bukti, independensi, temuan, akar penyebab, CAPA, owner, dan uji efektivitas. Checklist tanpa pengujian transaksi tidak cukup untuk menyatakan patuh.

## Standar bukti dan refleksi
Berkas praktik wajib memuat fakta yang dapat diverifikasi, asumsi yang belum terbukti, pihak terdampak, dasar aturan/SOP yang perlu diperiksa, keputusan dalam batas kewenangan, pemilik tindakan, tenggat, dan indikator hasil. Untuk regulasi, catat sumber resmi dan tanggal akses; jangan mengandalkan tarif atau ketentuan lama. Data contoh wajib diberi label simulasi.
',
 exercises=coalesce(c.exercises,'[]'::jsonb) || jsonb_build_array('{"type":"kewarganegaraan_field_lab","answer":"Uji log dan sampel void, identifikasi akun bersama, aktifkan identitas individual sesuai prosedur, wajibkan alasan/otorisasi, review historis, dan tes ulang kontrol.","prompt":"Void transaksi memakai akun supervisor bersama. Susun prosedur audit dan rencana remediasi kontrol.","explanation":"Pembahasan harus menghubungkan konsep bab dengan fakta kasus, hak dan kewajiban, batas kewenangan, bukti yang diperlukan, mitigasi risiko, serta tindak lanjut yang dapat diuji."}'::jsonb),
 visualization='{"type":"process_flow","steps":[{"title":"Rencanakan audit","outcome":"Scope dapat dipertanggungjawabkan.","description":"Tetapkan risiko, kriteria, populasi, dan sampling."},{"title":"Uji bukti","outcome":"Temuan faktual.","description":"Telusuri log, transaksi, wawancara, dan observasi."},{"title":"Analisis akar","outcome":"CAPA tepat sasaran.","description":"Pisahkan penyebab sistem, kebijakan, dan perilaku."},{"title":"Uji efektivitas","outcome":"Kontrol terbukti berjalan.","description":"Tes sampel pascaperbaikan dan tutup temuan berdasar bukti."}],"title":"Audit Kepatuhan dan Tata Kelola — decision pathway","caption":"Alur keputusan khusus kasus bab. Tiap tahap menunjukkan bukti dan hasil yang perlu diverifikasi."}'::jsonb,
 updated_at=now()
from public.retail_knowledge_documents d
where d.id=c.document_id and d.title='Semester 2 — Kewarganegaraan'
and d.content_kind='course_material' and c.chapter_number=15
and not exists(select 1 from jsonb_array_elements(coalesce(c.exercises,'[]'::jsonb)) e where e->>'type'='kewarganegaraan_field_lab');

update public.retail_course_chapters c
set content=c.content || E'\\n\\n' || '## Field Lab — Analisis Kasus Etika dan Hukum Ritel
Capstone mengintegrasikan hak, aturan, risiko, bukti, komunikasi, dan tata kelola. Pisahkan pemulihan pelanggan dari investigasi internal; tetapkan containment segera dan rencana 30 hari dengan indikator serta review independen.

## Standar bukti dan refleksi
Berkas praktik wajib memuat fakta yang dapat diverifikasi, asumsi yang belum terbukti, pihak terdampak, dasar aturan/SOP yang perlu diperiksa, keputusan dalam batas kewenangan, pemilik tindakan, tenggat, dan indikator hasil. Untuk regulasi, catat sumber resmi dan tanggal akses; jangan mengandalkan tarif atau ketentuan lama. Data contoh wajib diberi label simulasi.
',
 exercises=coalesce(c.exercises,'[]'::jsonb) || jsonb_build_array('{"type":"kewarganegaraan_field_lab","answer":"Pulihkan pelanggan secara sah, amankan log harga/POS, batasi akses data, selidiki akar masalah, tetapkan CAPA lintas fungsi, dan ukur mismatch, void tanpa alasan, serta insiden privasi.","prompt":"Kasus gabungan: promo tidak sinkron, void memakai akun bersama, dan foto struk pelanggan tersebar. Buat berkas investigasi dan rencana 30 hari.","explanation":"Pembahasan harus menghubungkan konsep bab dengan fakta kasus, hak dan kewajiban, batas kewenangan, bukti yang diperlukan, mitigasi risiko, serta tindak lanjut yang dapat diuji."}'::jsonb),
 visualization='{"type":"process_flow","steps":[{"title":"Amankan keadaan","outcome":"Dampak langsung terkendali.","description":"Lindungi pelanggan, transaksi, bukti, dan data pribadi."},{"title":"Bangun kronologi","outcome":"Fakta dan asumsi terpisah.","description":"Satukan timestamp, dokumen, log, dan pihak terkait."},{"title":"Rancang CAPA","outcome":"Rencana dapat dijalankan.","description":"Tetapkan kontrol, owner, biaya, tenggat, dan guardrail."},{"title":"Evaluasi 30 hari","outcome":"Perbaikan berkelanjutan.","description":"Uji sampel, ukur KPI, dan putuskan tindak lanjut."}],"title":"Analisis Kasus Etika dan Hukum Ritel — decision pathway","caption":"Alur keputusan khusus kasus bab. Tiap tahap menunjukkan bukti dan hasil yang perlu diverifikasi."}'::jsonb,
 updated_at=now()
from public.retail_knowledge_documents d
where d.id=c.document_id and d.title='Semester 2 — Kewarganegaraan'
and d.content_kind='course_material' and c.chapter_number=16
and not exists(select 1 from jsonb_array_elements(coalesce(c.exercises,'[]'::jsonb)) e where e->>'type'='kewarganegaraan_field_lab');
commit;
