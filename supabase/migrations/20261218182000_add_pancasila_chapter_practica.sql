-- Add topic-specific, evidence-based Pancasila practice sections to all 16 chapters.
-- Does not change audit status; substantive review and renderer evidence remain required.
with lab(chapter_number, body) as (values (1,'### Praktikum historis: menguji kronologi dan sumber primer
Susun garis waktu BPUPKI, Panitia Sembilan, Piagam Jakarta, dan sidang PPKI. Pisahkan tanggal, forum, dokumen, serta kontribusi tokoh; jangan menyamakan usulan awal dengan rumusan konstitusional final. Bandingkan dua sumber sejarah, catat asal dokumen dan bagian yang saling menguatkan. **Artefak:** timeline beranotasi dan catatan kritik sumber. **Uji:** setiap peristiwa memiliki tanggal, lembaga, bukti, dan penjelasan perubahan rumusan.'),
(2,'### Laboratorium kedudukan Pancasila
Uji tiga keputusan hipotetis: penyusunan peraturan daerah, penetapan visi organisasi, dan penyelesaian konflik antarwarga. Untuk setiap keputusan, jelaskan apakah Pancasila berfungsi sebagai dasar negara, ideologi, atau pandangan hidup; boleh lebih dari satu jika alasannya dibedakan. **Artefak:** matriks keputusan–kedudukan–konsekuensi. **Uji:** definisi tidak tertukar dan implikasi tiap kedudukan dapat diamati.'),
(3,'### Peta argumentasi sistem filsafat
Ambil dilema pembatasan akses layanan bagi kelompok rentan. Hubungkan nilai ketuhanan, kemanusiaan, persatuan, musyawarah, dan keadilan sebagai sistem yang saling menguji. Tandai konflik nilai, asumsi, pihak terdampak, dan alasan memilih alternatif. **Artefak:** peta klaim–alasan–bukti–sanggahan. **Uji:** rekomendasi tidak mengorbankan satu sila tanpa pembenaran.'),
(4,'### Audit penerjemahan nilai
Pilih nilai keadilan dalam layanan toko. Telusuri rantai nilai dasar → aturan operasional → perilaku petugas → pengalaman pelanggan. Amati satu proses layanan, catat kesenjangan antara kebijakan tertulis dan praktik, lalu usulkan kontrol. **Artefak:** matriks nilai–aturan–perilaku–bukti. **Uji:** setiap tingkat memiliki contoh konkret dan indikator kepatuhan.'),
(5,'### Studi kasus kebebasan beragama di tempat kerja
Sebuah jadwal shift berbenturan dengan kebutuhan ibadah beberapa pekerja. Petakan hak individu, kebutuhan operasional, aturan ketenagakerjaan yang relevan, dan pilihan akomodasi yang tidak diskriminatif. Rancang prosedur permintaan penyesuaian jadwal yang konsisten. **Artefak:** opsi jadwal dan alasan keputusan. **Uji:** privasi terjaga, layanan tetap berjalan, dan perlakuan setara dapat dibuktikan.'),
(6,'### Uji martabat manusia dan perlakuan adil
Evaluasi prosedur pemeriksaan tas pekerja dan penanganan pelanggan yang dicurigai melakukan pencurian. Bedakan kebutuhan keamanan dari tindakan mempermalukan atau diskriminatif. Buat protokol berbasis bukti, saksi, kerahasiaan, dan jalur keberatan. **Artefak:** service protocol dan daftar risiko hak. **Uji:** tindakan proporsional, tidak menghakimi berdasarkan identitas, serta terdokumentasi.'),
(7,'### Pemetaan persatuan dalam keberagaman
Rancang kampanye toko yang melayani komunitas dengan bahasa, kebiasaan, dan kebutuhan berbeda. Identifikasi stereotip yang harus dihindari, simbol yang sensitif, dan saluran konsultasi komunitas. **Artefak:** stakeholder map dan kalender komunikasi inklusif. **Uji:** pesan tidak mengecualikan kelompok dan keputusan melibatkan suara yang terdampak.'),
(8,'### Simulasi musyawarah keputusan cabang
Tim harus memilih antara pengurangan jam operasional, perubahan jadwal, atau penataan ulang layanan saat biaya meningkat. Tetapkan aturan bicara, data bersama, opsi, keberatan, dan cara mencatat mufakat atau perbedaan pendapat. **Artefak:** notulen deliberasi dan matriks opsi. **Uji:** alasan keputusan merujuk data, suara minoritas dicatat, dan tindak lanjut memiliki penanggung jawab.'),
(9,'### Analisis distribusi manfaat dan beban
Bandingkan dua rancangan program diskon: potongan seragam dan bantuan terarah bagi pelanggan rentan. Hitung siapa yang menerima manfaat, siapa yang menanggung biaya, serta risiko salah sasaran. Tidak perlu rumus kompleks; gunakan proporsi penerima dan nilai manfaat bila datanya tersedia. **Artefak:** tabel distribusi dampak dan rekomendasi. **Uji:** keadilan dinilai dari dampak, bukan hanya kesamaan nominal.'),
(10,'### Telaah konstitusional kebijakan
Pilih kebijakan internal yang menyentuh privasi pelanggan atau kebebasan pekerja menyampaikan pendapat. Identifikasi hak konstitusional yang relevan, batas kewenangan organisasi, dan kebutuhan uji proporsionalitas. Bedakan norma konstitusi dari SOP perusahaan. **Artefak:** policy brief dengan rujukan pasal/sumber resmi. **Uji:** klaim hukum bersumber dan rekomendasi tidak melampaui kewenangan.'),
(11,'### Peta hak, kewajiban, dan partisipasi
Petakan hak konsumen atas informasi dan keamanan, kewajiban pelaku usaha, serta kanal partisipasi warga dalam pengawasan layanan. Buat alur pengaduan dari penerimaan sampai umpan balik, termasuk batas waktu dan perlindungan data. **Artefak:** citizen journey pengaduan. **Uji:** setiap tahap memiliki pemilik, bukti, dan mekanisme eskalasi.'),
(12,'### Investigasi integritas dan konflik kepentingan
Seorang pembeli menerima hadiah dari pemasok yang sedang mengikuti tender. Identifikasi konflik aktual/potensial, kewajiban pengungkapan, pemisahan tugas, dan langkah recusal. Buat register hadiah dan alur pelaporan tanpa mengasumsikan kesalahan sebelum pemeriksaan. **Artefak:** conflict-of-interest register. **Uji:** jejak keputusan dapat diaudit dan perlakuan konsisten.'),
(13,'### Dilema etika di tempat kerja ritel
Supervisor meminta kasir mengubah catatan retur untuk memenuhi target. Bandingkan pilihan patuh, menolak, dan melaporkan melalui kanal aman. Nilai dampak terhadap pelanggan, pekerja, perusahaan, dan kepercayaan publik. **Artefak:** kode perilaku dengan skenario uji. **Uji:** ada perlindungan pelapor, pencatatan bukti, dan koreksi transaksi.'),
(14,'### Praktik kewargaan digital
Periksa unggahan promosi yang memakai foto pelanggan dan klaim produk yang belum diverifikasi. Terapkan cek sumber, persetujuan, konteks, privasi, dan potensi ujaran diskriminatif sebelum publikasi. **Artefak:** checklist pra-publikasi dan revisi konten. **Uji:** sumber klaim tercatat, izin terdokumentasi, data pribadi diminimalkan.'),
(15,'### Analisis isu aktual berbasis bukti
Pilih isu seperti ketimpangan akses, intoleransi, korupsi, atau disinformasi. Kumpulkan minimal dua sumber tepercaya yang berbeda jenis, pisahkan fakta dan opini, petakan pihak terdampak, lalu bandingkan intervensi jangka pendek dan panjang. **Artefak:** policy memo dengan indikator outcome. **Uji:** kesimpulan dapat ditelusuri ke bukti dan keterbatasan data dinyatakan.'),
(16,'### Capstone aksi nilai Pancasila
Lakukan proyek kecil di lingkungan kampus atau toko: audit aksesibilitas, dialog pekerja-pelanggan, literasi informasi, atau pengurangan limbah yang diputuskan secara partisipatif. Tetapkan baseline, penerima manfaat, persetujuan, jadwal, biaya, risiko, dan evaluasi sebelum–sesudah. **Artefak:** proposal, bukti pelaksanaan, refleksi, dan rencana keberlanjutan. **Uji:** outcome terukur, partisipasi bermakna, serta privasi peserta terlindungi.'))
update public.retail_course_chapters c
set content = case
  when position('## Praktikum terarah — Pancasila' in c.content)=0
  then c.content || E'\n\n## Praktikum terarah — Pancasila\n\n' || lab.body
  else regexp_replace(c.content, '## Praktikum terarah — Pancasila[\\s\\S]*$', '## Praktikum terarah — Pancasila\n\n' || lab.body)
end,
updated_at = now()
from public.retail_knowledge_documents d, lab
where c.document_id=d.id and d.title='Semester 1 — Pancasila' and c.chapter_number=lab.chapter_number
returning c.chapter_number, c.title, length(c.content) as content_chars;
