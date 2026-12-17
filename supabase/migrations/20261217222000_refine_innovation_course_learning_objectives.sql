-- Replace template learning objectives in the first nine chapters of Masalah dan Inovasi Ritel.
-- The content is scoped by the stable course title and chapter number; no audit status is changed.
update public.retail_course_chapters c
set learning_objectives = case c.chapter_number
 when 1 then jsonb_build_array(
  'Membedakan gejala, kesenjangan kinerja, kebutuhan pengguna, dan solusi menggunakan contoh toko.',
  'Menyusun problem statement yang memuat pengguna, proses, lokasi, periode, kondisi aktual, standar, bukti, dan dampak.',
  'Membuat pohon hipotesis yang memisahkan fakta, interpretasi, dan asumsi yang perlu diuji.',
  'Membandingkan peluang inovasi berdasarkan manfaat pelanggan, biaya, kelayakan, risiko, dan indikator pilot.'
 )
 when 2 then jsonb_build_array(
  'Menyusun protokol observasi anonim dengan tujuan, unit amatan, periode, definisi kejadian, dan aturan etika.',
  'Mencatat tindakan terlihat, touchpoint, waktu, hambatan, serta bantuan yang diminta tanpa menebak emosi pelanggan.',
  'Membangun customer journey yang membedakan bukti lapangan dari interpretasi peneliti.',
  'Memilih metrik pengalaman dengan pembilang, penyebut, periode, dan batas generalisasi yang jelas.'
 )
 when 3 then jsonb_build_array(
  'Menggunakan empathize dan define untuk mengubah kebutuhan pengguna menjadi POV berbasis bukti.',
  'Merumuskan pertanyaan How Might We yang terbuka dan tidak mengunci tim pada solusi tertentu.',
  'Menghasilkan alternatif layanan dan memilih prototype dengan fidelitas sesuai asumsi yang diuji.',
  'Menyusun usability test dengan tugas, peserta, observasi, metrik keberhasilan, dan aturan iterasi.'
 )
 when 4 then jsonb_build_array(
  'Merancang Voice of Customer dengan sampling, pertanyaan netral, persetujuan, dan perlindungan data.',
  'Membuat codebook yang memisahkan tema, kutipan anonim, frekuensi, tingkat dampak, dan segmen.',
  'Membedakan kebutuhan yang dinyatakan pelanggan dari kebutuhan laten yang didukung beberapa bukti.',
  'Memprioritaskan kebutuhan lintas segmen dengan transparansi bobot dan keterbatasan sampel.'
 )
 when 5 then jsonb_build_array(
  'Membangun fishbone dari kategori manusia, metode, sistem, material, pengukuran, dan lingkungan.',
  'Menerapkan 5 Why tanpa menganggap urutan jawaban sebagai bukti sebab-akibat.',
  'Menentukan data pembeda untuk menguji dua atau lebih hipotesis akar penyebab.',
  'Mendokumentasikan status bukti, faktor pengganggu, dan alasan menerima atau menolak hipotesis.'
 )
 when 6 then jsonb_build_array(
  'Memetakan current-state process dari pemicu layanan hingga hasil, termasuk handoff dan pengecualian.',
  'Mengukur waktu proses, waktu tunggu, antrean, rework, dan first-pass yield dengan unit yang konsisten.',
  'Mengidentifikasi bottleneck berdasarkan bukti kapasitas dan variasi beban, bukan dugaan visual semata.',
  'Mengusulkan future-state map dengan KPI hasil serta guardrail beban kerja dan mutu.'
 )
 when 7 then jsonb_build_array(
  'Menghasilkan alternatif inovasi melalui teknik ideasi yang melibatkan perspektif pelanggan dan staf.',
  'Menetapkan kriteria seleksi yang mencakup nilai pelanggan, dampak operasi, biaya, waktu, dan risiko.',
  'Menghitung skor matriks berbobot serta menguji perubahan peringkat saat bobot berubah.',
  'Membuat shortlist ide dengan asumsi, bukti yang dibutuhkan, pemilik, dan eksperimen berikutnya.'
 )
 when 8 then jsonb_build_array(
  'Memilih bentuk prototype layanan, produk, ruang, atau antarmuka sesuai pertanyaan yang hendak diuji.',
  'Membedakan desirability, usability, feasibility, dan viability agar hasil uji tidak tercampur.',
  'Menyusun skenario tugas, protokol observasi, dan pertanyaan umpan balik yang tidak menggiring.',
  'Mencatat temuan, kegagalan, perubahan versi, serta keputusan iterasi berdasarkan bukti.'
 )
 when 9 then jsonb_build_array(
  'Menyusun pilot dengan ruang lingkup gerai, segmen, periode, PIC, pelatihan, dan rencana pemulihan.',
  'Menentukan baseline, pembanding yang layak, KPI hasil, dan guardrail sebelum intervensi dimulai.',
  'Mengendalikan faktor pengganggu seperti promosi, stok, hari, cuaca, dan perubahan staf.',
  'Membuat kriteria go, revise, atau stop berdasarkan hasil, risiko, biaya, dan keselamatan.'
 )
 else c.learning_objectives
end,
updated_at = now()
from public.retail_knowledge_documents d
where c.document_id = d.id
  and d.title = 'Semester 1 — Masalah dan Inovasi Ritel'
  and c.chapter_number between 1 and 9;
