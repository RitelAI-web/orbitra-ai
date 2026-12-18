-- Correct chapter 15 title/content mismatch; preserve semantic audit status for reviewer.
update public.retail_course_chapters ch
set content = $body$# Bab 15 — Etika, Privasi, dan Kejelasan Informasi

## Capaian pembelajaran
Mahasiswa mampu membedakan fakta dan dugaan, mengklasifikasikan informasi, menerapkan minimisasi data, serta menulis pesan ritel yang transparan.

## Etika informasi
Dokumen toko memengaruhi pelanggan, staf, pemasok, dan manajer. Penulis wajib memisahkan fakta terverifikasi, keterangan pihak lain, interpretasi, dugaan, dan opini. Contoh: “stok fisik belum ditemukan saat pemeriksaan pukul 14.00” tidak sama dengan “stok dicuri” jika penyebab belum diperiksa. Jangan mengubah angka, menghilangkan konteks, membuat kutipan palsu, atau menyajikan data simulasi sebagai data lapangan.

## Klasifikasi dan akses
Informasi publik dapat mencakup jam operasional dan syarat promosi yang disahkan. Informasi internal mencakup jadwal dan instruksi kerja. Data pribadi mencakup nama, nomor telepon, alamat, identitas akun, dan rincian transaksi yang dapat mengidentifikasi orang. Informasi rahasia dapat mencakup kredensial, data pembayaran, kontrak, dan strategi harga. Klasifikasi mengikuti isi, tujuan, kebijakan organisasi, dan aturan yang berlaku.

Terapkan minimisasi data: sertakan hanya informasi yang diperlukan untuk tujuan tertentu. Untuk eskalasi keluhan di grup operasional, gunakan nomor tiket, cabang, kategori masalah, status, PIC, dan tenggat. Jangan lampirkan foto struk lengkap atau nomor telepon bila tidak diperlukan. Bukti lengkap disimpan di sistem resmi dengan akses terbatas. Jangan membagikan kata sandi atau OTP melalui pesan.

## Kejelasan klaim
Klaim harga, diskon, manfaat, ketersediaan, garansi, dan kompensasi harus memiliki sumber, periode, serta otorisasi. Bedakan “tersedia di sistem” dari “terverifikasi secara fisik”. Jika terjadi kesalahan, koreksi seluruh kanal terdampak, beri tahu penerima relevan, dan simpan jejak perubahan.

## Studi kasus
Staf mengirim foto struk dan nomor telepon pelanggan ke grup lintas cabang, lalu menyatakan kasir bersalah sebelum transaksi diperiksa. Buat ulang laporan: gunakan nomor tiket dan cabang, tandai penyebab sebagai “perlu verifikasi”, tetapkan pemeriksa dan tenggat, serta simpan bukti lengkap pada sistem terbatas.

## Latihan dan pembahasan
**1.** Ubah laporan “Pelanggan A, 0812..., belanja Rp850.000, kasir salah input dan harus ganti rugi” menjadi eskalasi aman.
**Pembahasan:** Gunakan nomor tiket, cabang, kategori masalah, status perlu verifikasi, PIC, dan tenggat. Hilangkan identitas dan nominal rinci dari grup luas jika tidak diperlukan. Jangan menyimpulkan kesalahan sebelum bukti diperiksa.

**2.** Pisahkan isi poster publik tentang retur dari catatan investigasi internal.
**Pembahasan:** Poster memuat syarat yang disahkan, batas waktu, bukti, pengecualian, dan kanal bantuan. Identitas pelanggan, bukti transaksi individual, catatan investigasi, serta otorisasi internal tetap pada sistem terbatas.

**3.** Harga promo yang sudah berakhir masih tampil di katalog. Susun koreksi.
**Pembahasan:** Verifikasi harga dan periode resmi, koreksi semua kanal terdampak, informasikan tim layanan, simpan versi sebelum/sesudah, dan tetapkan PIC pemeriksa silang.

## Simulasi: audit privasi dan kejelasan laporan
Peserta menerima laporan sintetis berisi data pribadi, dugaan penyebab, dan janji kompensasi yang belum disetujui. Buat versi internal terbatas dan ringkasan operasional minim data. Tandai fakta, dugaan, data yang dihapus, penerima berwenang, serta bukti yang masih dibutuhkan.
Kriteria: data minimum, fakta terpisah dari dugaan, klaim sesuai bukti/otorisasi, dan tindakan-PIC-tenggat jelas.

## Refleksi
Bagaimana menjaga pesan tetap lengkap bagi pengambil keputusan tanpa menyebarkan data pribadi kepada pihak yang tidak membutuhkannya?$body$,
 learning_objectives='["Membedakan data pribadi, informasi rahasia, informasi internal, dan informasi publik.","Memisahkan fakta terverifikasi, dugaan, interpretasi, dan opini dalam laporan ritel.","Menerapkan minimisasi data, pembatasan penerima, serta koreksi informasi yang transparan."]'::jsonb,
 case_study='{"title":"Laporan keluhan yang membuka data pribadi","brief":"Foto struk dan nomor telepon pelanggan dibagikan ke grup lintas cabang disertai tuduhan yang belum diverifikasi.","discussion_questions":["Data apa yang diperlukan untuk investigasi?","Siapa yang berwenang mengakses bukti lengkap?","Bagaimana menulis ringkasan yang aman dan akurat?"]}'::jsonb,
 exercises='[{"type":"redaksi_privasi","prompt":"Ubah laporan keluhan berisi nama, nomor telepon, nominal, dan tuduhan belum terverifikasi menjadi eskalasi aman.","answer":"Gunakan nomor tiket, cabang, status perlu verifikasi, PIC, dan tenggat; simpan bukti lengkap pada sistem terbatas.","explanation":"Minimisasi data dan pemisahan fakta dari dugaan mengurangi risiko privasi serta salah tuduh."},{"type":"klasifikasi_informasi","prompt":"Pisahkan informasi poster retur publik dari catatan investigasi internal.","answer":"Publik: syarat yang disahkan, batas waktu, bukti, pengecualian, kanal bantuan. Internal terbatas: identitas, bukti transaksi, catatan investigasi, otorisasi.","explanation":"Penerima hanya memperoleh informasi yang diperlukan untuk tujuan yang sah."},{"type":"koreksi_informasi","prompt":"Susun tindakan ketika harga promo yang sudah berakhir masih tampil di katalog.","answer":"Verifikasi harga/periode, koreksi seluruh kanal, beri tahu tim layanan, simpan jejak versi, dan tetapkan PIC.","explanation":"Koreksi harus konsisten, dapat ditelusuri, dan disampaikan kepada pihak terdampak."}]'::jsonb,
 simulation='{"title":"Audit privasi dan kejelasan laporan insiden","description":"Peserta mengolah laporan sintetis menjadi versi internal terbatas dan ringkasan operasional yang aman.","inputs":["laporan keluhan sintetis","daftar penerima dan kewenangan","tujuan komunikasi","kebijakan akses dan retensi"],"outputs":["versi internal terbatas","ringkasan minim data","daftar fakta dan dugaan","log koreksi, PIC, dan tenggat"],"success_criteria":["data pribadi diminimalkan","fakta dipisahkan dari dugaan","klaim sesuai bukti dan otorisasi","penerima serta kanal tepat"]}'::jsonb,
 visualization='{"type":"editing_checklist","title":"Gerbang Etika dan Privasi Sebelum Mengirim","caption":"Centang pemeriksaan yang telah dilakukan sebelum laporan dibagikan.","steps":["Tujuan pesan dan penerima yang berwenang sudah ditentukan.","Data pribadi dibatasi pada informasi minimum yang diperlukan.","Bukti transaksi lengkap disimpan pada sistem berakses terbatas.","Fakta terverifikasi dipisahkan dari dugaan, opini, dan tuduhan.","Klaim, harga, kompensasi, dan tenggat memiliki bukti serta otorisasi.","Versi publik dan internal memuat detail sesuai kebutuhan audiens.","PIC, tenggat verifikasi, kanal koreksi, dan jejak perubahan dicatat."]}'::jsonb,
 updated_at=now()
from public.retail_knowledge_documents d
where ch.document_id=d.id and d.title='Semester 1 — Bahasa Indonesia' and ch.chapter_number=15;

update public.retail_course_chapter_quality_audit a
set structural_checks=coalesce(a.structural_checks,'{}'::jsonb)||'{"content_updated":true,"title_aligned":true,"objectives_present":true,"case_study_present":true,"exercises_with_answers":true,"simulation_present":true,"supported_visualization":"editing_checklist","review_note":"Konten diperbaiki melalui migration; semantic status tetap menunggu review dan bukti render."}'::jsonb,
updated_at=now()
from public.retail_course_chapters ch
join public.retail_knowledge_documents d on d.id=ch.document_id
where a.chapter_id=ch.id and d.title='Semester 1 — Bahasa Indonesia' and ch.chapter_number=15;
