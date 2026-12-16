-- Rebuild Semester II Akhlak dan Etika chapter 1 with topic-specific instruction.
-- Audit status intentionally remains needs_revision until independent review and render evidence.
update public.retail_course_chapters
set
 learning_objectives = '["Membedakan nilai, norma, etika, hukum, dan kebijakan organisasi serta menjelaskan hubungan dan batas kewenangannya.","Menganalisis dilema etis di toko dengan memisahkan fakta, asumsi, pihak terdampak, dan konflik nilai.","Menggunakan prinsip Pancasila, hak konsumen, dan kewajiban pelaku usaha sebagai kerangka pertimbangan tanpa menggantikan nasihat hukum.","Menyusun keputusan etis yang transparan, proporsional, terdokumentasi, dan dapat dievaluasi."]'::jsonb,
 key_terms = '["nilai","norma","etika terapan","kepatuhan hukum","dilema etis","pemangku kepentingan","integritas","akuntabilitas","proporsionalitas"]'::jsonb,
 content = $lesson$# Bab 1 — Landasan Nilai, Hukum, dan Etika

## Mengapa keputusan ritel perlu landasan etis?

Toko ritel membuat ratusan keputusan kecil setiap hari: menampilkan harga, menerima retur, mengelola data pelanggan, membagi jadwal, menangani barang rusak, dan menetapkan target penjualan. Keputusan yang tampak sederhana dapat memengaruhi hak konsumen, martabat pekerja, kepercayaan pemasok, dan reputasi usaha. Karena itu, keputusan tidak cukup dinilai dari cepat atau menguntungkan; proses dan dampaknya juga harus dapat dipertanggungjawabkan.

Etika adalah penalaran tentang tindakan yang patut dilakukan dengan mempertimbangkan nilai, kewajiban, hak, keadilan, dan akibat. Hukum menetapkan batas yang mengikat dan konsekuensi formal. SOP menerjemahkan kewajiban dan standar organisasi ke langkah operasional. Ketiganya berhubungan, tetapi tidak sama: tindakan yang belum secara eksplisit dilarang SOP belum tentu etis, sedangkan kebiasaan toko tidak boleh mengalahkan ketentuan hukum.

## 1. Membedakan nilai, norma, etika, hukum, dan SOP

**Nilai** adalah prinsip yang dianggap penting, misalnya kejujuran, keadilan, kepedulian, dan tanggung jawab. **Norma** adalah harapan perilaku dalam kelompok atau masyarakat. **Etika** membantu menilai alasan dan konsekuensi suatu tindakan. **Hukum** merupakan aturan formal yang dibuat melalui kewenangan negara. **SOP** menjelaskan siapa melakukan apa, kapan, dengan bukti apa, dan bagaimana eskalasinya.

Contoh: kasir menemukan selisih uang. Nilai kejujuran mendorong pelaporan apa adanya; norma kerja mengharapkan keterbukaan; etika menuntut pemeriksaan yang adil; hukum dan kebijakan perusahaan menentukan tata kelola transaksi serta ketenagakerjaan; SOP mengatur rekonsiliasi kas, saksi, dan dokumentasi. Menuduh kasir tanpa memeriksa log transaksi melanggar prinsip keadilan meskipun manajer merasa sedang melindungi aset toko.

## 2. Kerangka pertimbangan etis untuk keputusan operasional

Gunakan urutan berikut sebelum memutuskan:
1. **Fakta:** apa yang benar-benar diketahui dari struk, log POS, jadwal, foto barang, atau keterangan saksi? Pisahkan fakta dari dugaan.
2. **Pihak terdampak:** siapa yang memperoleh manfaat, menanggung biaya, atau berisiko dirugikan—pelanggan, pekerja, pemasok, pemilik, dan komunitas?
3. **Hak dan kewajiban:** hak apa yang perlu dihormati dan kewajiban siapa yang harus dipenuhi?
4. **Konflik nilai:** apakah kecepatan berbenturan dengan ketelitian, target dengan kejujuran, atau efisiensi dengan keselamatan?
5. **Pilihan:** buat lebih dari satu alternatif, termasuk opsi menunda keputusan sambil mengumpulkan bukti.
6. **Uji dampak dan proporsionalitas:** apakah tindakan sebanding dengan masalah, tidak diskriminatif, dan tidak membuka data pribadi secara berlebihan?
7. **Akuntabilitas:** catat alasan, persetujuan, pemilik tindakan, jalur keberatan, dan waktu evaluasi.

Uji sederhana: bersediakah keputusan ini dijelaskan secara terbuka kepada pelanggan dan pekerja yang terdampak, dengan tetap menjaga data rahasia? Jika alasan keputusan hanya dapat dipertahankan dengan menyembunyikan fakta atau mengubah catatan, keputusan perlu dihentikan dan ditinjau.

## 3. Pancasila dan tanggung jawab dalam layanan ritel

Pancasila dapat menjadi kerangka refleksi nilai dalam organisasi: penghormatan martabat manusia, persatuan di tengah keberagaman, musyawarah, dan keadilan sosial. Penerapannya bukan sekadar memasang slogan. Dalam praktik, toko perlu menyediakan layanan yang tidak merendahkan pelanggan, memperlakukan pekerja secara manusiawi, menghindari diskriminasi, mendengar keberatan, dan membagi beban kerja secara wajar.

Musyawarah bukan berarti semua pihak harus setuju. Artinya, pihak terdampak diberi kesempatan menyampaikan informasi, alasan keputusan dijelaskan, dan mekanisme keberatan tersedia. Keputusan akhir tetap harus mengikuti kewenangan serta aturan yang berlaku.

## 4. Hak konsumen dan tanggung jawab pelaku usaha

Informasi harga, ukuran, jumlah, mutu, promosi, masa berlaku, dan syarat transaksi harus disampaikan secara jelas serta tidak menyesatkan. Contoh dilema: label rak menunjukkan harga promosi, tetapi POS menampilkan harga normal. Staf tidak boleh menyalahkan pelanggan atau menghapus bukti. Tahan transaksi bila perlu, cocokkan periode dan syarat promosi, periksa label serta konfigurasi POS, lalu berikan penyelesaian sesuai ketentuan yang berlaku dan kewenangan toko.

UU No. 8 Tahun 1999 tentang Perlindungan Konsumen merupakan salah satu rujukan utama untuk memahami hak konsumen dan kewajiban pelaku usaha. Mahasiswa harus membaca ketentuan resmi dan membedakan ringkasan pembelajaran dari interpretasi hukum. Kasus khusus, sengketa, atau keputusan yang berdampak hukum harus dieskalasikan kepada fungsi berwenang; materi ini bukan nasihat hukum.

## 5. Integritas data dan perlakuan adil kepada pekerja

Etika ritel juga berlaku pada data dan relasi kerja. Data pelanggan hanya boleh diakses untuk tujuan yang sah dan sesuai kewenangan. Jangan mengirim nomor telepon, alamat, atau riwayat belanja ke grup pribadi untuk menyelesaikan komplain. Gunakan kanal resmi, minimalkan data yang dibagikan, dan simpan bukti sesuai kebijakan retensi.

Dalam pengelolaan pekerja, target penjualan tidak membenarkan manipulasi jam kerja, penghinaan, ancaman, atau pembebanan kesalahan tanpa pemeriksaan. Evaluasi harus menggunakan kriteria yang relevan, konsisten, dan dapat dijelaskan. Pekerja perlu mengetahui jalur konsultasi dan pengaduan tanpa pembalasan.

## 6. Studi kasus: promosi salah harga dan tekanan target

Sebuah minimarket menampilkan label rak Rp18.900 untuk kopi kemasan. POS menampilkan Rp21.500. Pada saat yang sama, supervisor meminta kasir menghapus catatan keluhan agar skor layanan cabang tidak turun. Pelanggan memiliki foto label, sedangkan staf belum tahu apakah label tertinggal setelah periode promosi berakhir.

**Analisis:** fakta yang tersedia adalah perbedaan harga dan adanya foto label; penyebab perbedaan belum diketahui. Pihak terdampak meliputi pelanggan, kasir, supervisor, dan perusahaan. Konflik nilai terjadi antara pencapaian target dan integritas pencatatan. Tindakan yang dapat dipertanggungjawabkan ialah menjaga bukti, memeriksa masa berlaku promosi serta log perubahan harga, menyelesaikan transaksi berdasarkan aturan dan kewenangan yang berlaku, lalu mengoreksi sumber kesalahan. Keluhan tidak boleh dihapus untuk mempercantik indikator.

**Pertanyaan diskusi:**
- Data apa yang harus diperiksa sebelum menyimpulkan siapa yang salah?
- Bagaimana melindungi pelanggan dan kasir selama pemeriksaan?
- Apa risiko jika catatan keluhan dihapus?
- Perubahan kontrol apa yang mencegah label kedaluwarsa tetap terpajang?

## 7. Artefak praktik: lembar keputusan etis

Buat lembar satu halaman berisi kronologi, bukti terverifikasi, informasi yang belum diketahui, pihak terdampak, hak/kewajiban, alternatif tindakan, risiko tiap alternatif, keputusan dan alasannya, persetujuan yang diperlukan, serta jadwal evaluasi. Beri label sumber bukti dan jangan mencantumkan data pribadi yang tidak diperlukan.

## 8. Mengukur kualitas penerapan

Jangan mengukur etika hanya dari jumlah komplain. Gunakan kombinasi indikator: persentase keluhan yang ditangani sesuai SLA, jumlah selisih harga yang ditemukan dalam audit label, kelengkapan dokumentasi pemeriksaan, penyelesaian pengaduan pekerja, serta pengulangan masalah. Angka rendah tidak otomatis berarti kondisi baik—bisa jadi pelaporan terhambat. Lengkapi data kuantitatif dengan wawancara dan pemeriksaan proses.

## Ringkasan

Landasan etika membantu organisasi ritel membuat keputusan yang menghormati martabat manusia, jujur terhadap bukti, adil bagi pihak terdampak, patuh pada hukum, dan dapat diaudit. Nilai menjadi arah, etika menjadi cara menimbang, hukum menetapkan kewajiban formal, sedangkan SOP memastikan tindakan konsisten. Keputusan yang baik menjelaskan fakta, pilihan, alasan, risiko, pemilik tindakan, dan mekanisme koreksi.

## Latihan dan pembahasan

**1. Analisis konsep.** Jelaskan perbedaan nilai, etika, hukum, dan SOP menggunakan contoh perbedaan harga rak dan POS.

**Jawaban:** nilai kejujuran mendorong keterbukaan; etika menimbang hak pelanggan dan keadilan pemeriksaan; hukum menetapkan kewajiban formal pelaku usaha; SOP mengatur verifikasi label, eskalasi, dan pencatatan. SOP tidak boleh dipakai untuk menghapus hak yang dijamin hukum.

**2. Analisis bukti.** Supervisor menyatakan kasir lalai karena harga POS berbeda. Sebutkan minimal empat bukti yang perlu diperiksa sebelum menetapkan tanggung jawab.

**Jawaban:** foto label beserta waktu pengambilan, periode dan syarat promosi, log perubahan harga POS, struk/riwayat transaksi, jadwal pemasangan label, serta catatan komunikasi perubahan promosi. Bukti harus diperiksa silang; satu foto tidak menjelaskan seluruh penyebab.

**3. Pengambilan keputusan.** Bandingkan pilihan menghapus keluhan, langsung menyalahkan kasir, atau mengamankan bukti dan memeriksa sumber selisih. Pilih tindakan dan jelaskan alasannya.

**Jawaban:** pilihan ketiga paling dapat dipertanggungjawabkan karena melindungi hak pelanggan, menjaga integritas catatan, dan menghindari kesimpulan tanpa bukti. Tindakan sementara harus sesuai kewenangan dan tidak menunda pemulihan pelanggan secara tidak wajar.

**4. Rancang kontrol.** Buat tiga kontrol untuk mencegah label promosi kedaluwarsa dan manipulasi catatan keluhan.

**Jawaban:** daftar label dengan tanggal mulai/akhir dan PIC; checklist penarikan label serta verifikasi sampling saat pergantian promosi; log keluhan yang tidak dapat dihapus oleh petugas pencatat, dengan akses koreksi terbatas, alasan perubahan, jejak audit, dan kanal eskalasi.

$lesson$,
 case_study = '{"title":"Kasus dilema etis: label promosi berbeda dengan POS","brief":"Minimarket menampilkan harga kopi Rp18.900, tetapi POS menunjukkan Rp21.500. Pelanggan memotret label. Supervisor meminta kasir menghapus keluhan agar skor layanan cabang tidak turun. Masa berlaku promosi belum diverifikasi. Mahasiswa harus memisahkan fakta dan dugaan, memetakan hak pihak terdampak, memeriksa bukti, serta merancang pemulihan dan kontrol pencegahan.","expected_analysis":"Jawaban kuat menjaga bukti, memeriksa periode promosi dan log POS, menghormati hak pelanggan sesuai aturan, menolak manipulasi catatan, melindungi pekerja dari tuduhan prematur, serta menetapkan PIC dan kontrol pencegahan.","discussion_questions":["Bukti apa yang diperlukan untuk memastikan penyebab selisih harga?","Hak dan kewajiban pelanggan, kasir, supervisor, dan pelaku usaha apa yang relevan?","Mengapa menghapus keluhan merusak akuntabilitas?","Kontrol apa yang mencegah label promosi kedaluwarsa dan perubahan catatan tanpa jejak?"]}'::jsonb,
 exercises = '[{"type":"analisis konsep","prompt":"Jelaskan perbedaan nilai, etika, hukum, dan SOP menggunakan contoh perbedaan harga rak dan POS.","answer":"Nilai kejujuran mendorong keterbukaan; etika menimbang hak pelanggan dan keadilan pemeriksaan; hukum menetapkan kewajiban formal pelaku usaha; SOP mengatur verifikasi label, eskalasi, dan pencatatan. SOP tidak boleh dipakai untuk menghapus hak yang dijamin hukum.","explanation":"Jawaban harus membedakan prinsip moral, proses penalaran, aturan formal negara, dan prosedur organisasi."},{"type":"analisis bukti","prompt":"Supervisor menyatakan kasir lalai karena harga POS berbeda. Sebutkan minimal empat bukti yang perlu diperiksa sebelum menetapkan tanggung jawab.","answer":"Foto label beserta waktu pengambilan, periode dan syarat promosi, log perubahan harga POS, struk/riwayat transaksi, jadwal pemasangan label, serta catatan komunikasi perubahan promosi.","explanation":"Bukti perlu diperiksa silang; satu foto tidak menjelaskan seluruh penyebab."},{"type":"pengambilan keputusan","prompt":"Bandingkan pilihan menghapus keluhan, langsung menyalahkan kasir, atau mengamankan bukti dan memeriksa sumber selisih. Pilih tindakan dan jelaskan alasannya.","answer":"Pilihan ketiga paling dapat dipertanggungjawabkan karena melindungi hak pelanggan, menjaga integritas catatan, dan menghindari kesimpulan tanpa bukti.","explanation":"Penilaian melihat keadilan prosedural, perlindungan pelanggan, integritas catatan, dan proporsionalitas."},{"type":"rancang kontrol","prompt":"Buat tiga kontrol untuk mencegah label promosi kedaluwarsa dan manipulasi catatan keluhan.","answer":"Daftar label dengan tanggal mulai/akhir dan PIC; checklist penarikan label serta verifikasi sampling saat pergantian promosi; log keluhan dengan akses koreksi terbatas, alasan perubahan, jejak audit, dan kanal eskalasi.","explanation":"Kontrol harus mempunyai pemilik, bukti pelaksanaan, dan mekanisme audit."}]'::jsonb,
 simulation = '{"title":"Ethical Decision Desk: Price Integrity & Complaint Handling","description":"Anda menjadi asisten manajer cabang. Selidiki selisih harga, pilih bukti yang layak, lindungi pelanggan dan pekerja, lalu tetapkan keputusan serta kontrol yang dapat diaudit.","inputs":["Foto label dan waktu pengambilan","Periode promosi dan syarat penawaran","Log perubahan harga POS dan struk","Catatan keluhan serta kewenangan pengguna"],"outputs":["Kronologi fakta dan daftar informasi yang belum diketahui","Peta hak dan pihak terdampak","Keputusan beserta alasan dan risiko","Rencana koreksi, PIC, tenggat, dan indikator"],"scenarios":[{"choice":"Hapus keluhan agar skor cabang aman","impact":"Integritas data rusak; akar masalah tidak ditemukan dan kepercayaan turun."},{"choice":"Salahkan kasir tanpa pemeriksaan","impact":"Risiko ketidakadilan meningkat dan sumber sistemik mungkin terlewat."},{"choice":"Amankan bukti, verifikasi promosi, pulihkan pelanggan, dan dokumentasikan","impact":"Keputusan lebih adil dan dapat diaudit; membutuhkan koordinasi serta pencatatan."}]}'::jsonb,
 visualization = '{"type":"process_flow","title":"Ethical Retail Decision Path","caption":"Alur interaktif konseptual dari bukti hingga tindakan korektif; setiap langkah menghasilkan artefak yang dapat diperiksa.","steps":["Catat kronologi dan amankan bukti tanpa mengubah data asli","Pisahkan fakta, dugaan, dan informasi yang belum tersedia","Petakan pelanggan, pekerja, pelaku usaha, hak, serta kewajiban","Bandingkan alternatif dengan uji keadilan dan proporsionalitas","Ambil keputusan sesuai kewenangan dan aturan yang berlaku","Tetapkan PIC, tenggat, komunikasi, serta jalur keberatan","Audit hasil dan perbaiki kontrol label harga serta pencatatan keluhan"],"key_terms":["nilai","etika","hukum","SOP","integritas","keadilan","akuntabilitas"],"case_title":"Label promosi berbeda dengan POS"}'::jsonb,
 updated_at = now()
where id = '915953bc-2ea0-4f35-a35d-bf1734042e22';

delete from public.retail_course_sources where chapter_id='915953bc-2ea0-4f35-a35d-bf1734042e22';
insert into public.retail_course_sources
(chapter_id,source_type,title,authors,publication,publication_year,url,citation,access_note)
values
('915953bc-2ea0-4f35-a35d-bf1734042e22','government','Undang-Undang Nomor 8 Tahun 1999 tentang Perlindungan Konsumen','Republik Indonesia','Lembaran Negara Republik Indonesia Tahun 1999 Nomor 42',1999,'https://peraturan.bpk.go.id/Details/45288/uu-no-8-tahun-1999','Republik Indonesia. (1999). Undang-Undang Nomor 8 Tahun 1999 tentang Perlindungan Konsumen.','Rujukan hukum primer; baca naskah resmi dan periksa status/peraturan terkait sebelum penerapan.'),
('915953bc-2ea0-4f35-a35d-bf1734042e22','government','Undang-Undang Dasar Negara Republik Indonesia Tahun 1945','Majelis Permusyawaratan Rakyat Republik Indonesia','Naskah UUD NRI 1945',1945,'https://www.mpr.go.id/','Majelis Permusyawaratan Rakyat Republik Indonesia. Undang-Undang Dasar Negara Republik Indonesia Tahun 1945.','Gunakan naskah resmi untuk konteks konstitusional; materi ini bukan interpretasi hukum.');
update public.retail_course_chapter_quality_audit
set semantic_status='needs_revision',
 reviewer_notes='Materi direkonstruksi dengan kasus harga rak/POS dan integritas keluhan, latihan berpembahasan, simulasi keputusan etis, visual process_flow, serta rujukan hukum primer. Belum ada review akademik independen dan bukti render browser; status sengaja tidak dinaikkan.',
 updated_at=now()
where chapter_id='915953bc-2ea0-4f35-a35d-bf1734042e22';
