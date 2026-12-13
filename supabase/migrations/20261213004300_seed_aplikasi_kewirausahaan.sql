-- ORBITRA teaching draft: Aplikasi Kewirausahaan, Semester 6.
-- Instructor and business-law review required before publication.
update public.retail_course_chapters c set title=v.title,content=v.content,key_terms=v.key_terms,case_study=v.case_study,exercises=v.exercises,simulation=v.simulation,publication_status='review',updated_at=now() from (values
(1, 'Dari ide ke eksperimen usaha ritel', $lesson$# Dari ide ke eksperimen usaha ritel

## Capaian pembelajaran
Mahasiswa mampu menerapkan proses kewirausahaan melalui validasi pelanggan, perancangan model bisnis, operasi, keuangan, kepatuhan, dan evaluasi usaha ritel.

## Materi inti
Aplikasi kewirausahaan menerapkan konsep bisnis pada eksperimen nyata atau simulasi. Mulai dari masalah pelanggan, hipotesis, sumber daya, dan batasan. Ide harus diterjemahkan menjadi tindakan kecil yang dapat diuji sebelum komitmen modal besar.

Gunakan experiment log untuk mencatat hipotesis, metode, sampel, hasil, dan keputusan. Bedakan bukti perilaku dari opini. Jangan melakukan transaksi atau mengumpulkan data pribadi tanpa izin dan kepatuhan yang diperlukan.

## Studi kasus
Pendiri menghabiskan modal sebelum menguji permintaan. Rancang eksperimen murah.

## Praktikum
Buat experiment backlog dan log validasi.

## Evaluasi mandiri
1. Nyatakan hipotesis dan bukti yang dikumpulkan.
2. Hitung kebutuhan sumber daya serta ekonomi unit.
3. Tetapkan kontrol, risiko, dan kriteria keputusan.

## Catatan akademik
Contoh adalah latihan. Usaha nyata harus memverifikasi izin, pajak, keselamatan produk, kontrak, dan privasi sesuai aturan terbaru.$lesson$, '["customer discovery","MVP","BMC","POS","BEP","pilot"]'::jsonb, '{"title":"Dari ide ke eksperimen usaha ritel","brief":"Pendiri menghabiskan modal sebelum menguji permintaan. Rancang eksperimen murah.","discussion_questions":["Apa asumsi utama yang diuji?","Bagaimana usaha memenuhi pelanggan dan menghasilkan kontribusi?","Apa syarat peluncuran dan batas risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pendiri menghabiskan modal sebelum menguji permintaan. Rancang eksperimen murah."},{"type":"praktikum","prompt":"Buat experiment backlog dan log validasi."}]'::jsonb, '{"title":"Lab aplikasi kewirausahaan ritel","description":"Buat experiment backlog dan log validasi.","inputs":["data pelanggan","produk, lokasi, dan pemasok","modal serta biaya"],"outputs":["rancangan usaha","simulasi unit economics","rencana peluncuran dan evaluasi"]}'::jsonb),
(2, 'Customer discovery dan validasi masalah', $lesson$# Customer discovery dan validasi masalah

## Capaian pembelajaran
Mahasiswa mampu menerapkan proses kewirausahaan melalui validasi pelanggan, perancangan model bisnis, operasi, keuangan, kepatuhan, dan evaluasi usaha ritel.

## Materi inti
Customer discovery mencari pemahaman mendalam tentang kebutuhan, alternatif, hambatan, dan konteks pelanggan. Wawancara sebaiknya meminta cerita pengalaman nyata, bukan sekadar bertanya apakah ide disukai. Observasi dapat mengungkap perilaku yang tidak diingat responden.

Pilih responden sesuai segmen target dan dokumentasikan bias. Jangan mengarahkan jawaban. Sintesis temuan menjadi job-to-be-done, pain, gain, dan hipotesis prioritas.

## Studi kasus
Wawancara hanya meminta opini tentang ide. Perbaiki customer discovery.

## Praktikum
Lakukan 5 interview discovery dan sintesis insight.

## Evaluasi mandiri
1. Nyatakan hipotesis dan bukti yang dikumpulkan.
2. Hitung kebutuhan sumber daya serta ekonomi unit.
3. Tetapkan kontrol, risiko, dan kriteria keputusan.

## Catatan akademik
Contoh adalah latihan. Usaha nyata harus memverifikasi izin, pajak, keselamatan produk, kontrak, dan privasi sesuai aturan terbaru.$lesson$, '["customer discovery","MVP","BMC","POS","BEP","pilot"]'::jsonb, '{"title":"Customer discovery dan validasi masalah","brief":"Wawancara hanya meminta opini tentang ide. Perbaiki customer discovery.","discussion_questions":["Apa asumsi utama yang diuji?","Bagaimana usaha memenuhi pelanggan dan menghasilkan kontribusi?","Apa syarat peluncuran dan batas risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Wawancara hanya meminta opini tentang ide. Perbaiki customer discovery."},{"type":"praktikum","prompt":"Lakukan 5 interview discovery dan sintesis insight."}]'::jsonb, '{"title":"Lab aplikasi kewirausahaan ritel","description":"Lakukan 5 interview discovery dan sintesis insight.","inputs":["data pelanggan","produk, lokasi, dan pemasok","modal serta biaya"],"outputs":["rancangan usaha","simulasi unit economics","rencana peluncuran dan evaluasi"]}'::jsonb),
(3, 'Pemetaan pasar dan kompetitor lokal', $lesson$# Pemetaan pasar dan kompetitor lokal

## Capaian pembelajaran
Mahasiswa mampu menerapkan proses kewirausahaan melalui validasi pelanggan, perancangan model bisnis, operasi, keuangan, kepatuhan, dan evaluasi usaha ritel.

## Materi inti
Pemetaan pasar lokal mengidentifikasi segmen, area, misi belanja, pesaing, substitusi, harga, dan potensi permintaan. Kunjungan lapangan dan observasi melengkapi data sekunder. Perhatikan hari, jam, musim, akses, dan karakter wilayah.

Gunakan peta pesaing dan matriks positioning. Jangan menyamakan keramaian jalan dengan potensi penjualan. Validasi kebutuhan dan daya beli pada segmen yang benar-benar dapat dijangkau.

## Studi kasus
Lokasi ramai tidak menghasilkan transaksi. Periksa trade area dan segmen.

## Praktikum
Buat market map dan competitor audit.

## Evaluasi mandiri
1. Nyatakan hipotesis dan bukti yang dikumpulkan.
2. Hitung kebutuhan sumber daya serta ekonomi unit.
3. Tetapkan kontrol, risiko, dan kriteria keputusan.

## Catatan akademik
Contoh adalah latihan. Usaha nyata harus memverifikasi izin, pajak, keselamatan produk, kontrak, dan privasi sesuai aturan terbaru.$lesson$, '["customer discovery","MVP","BMC","POS","BEP","pilot"]'::jsonb, '{"title":"Pemetaan pasar dan kompetitor lokal","brief":"Lokasi ramai tidak menghasilkan transaksi. Periksa trade area dan segmen.","discussion_questions":["Apa asumsi utama yang diuji?","Bagaimana usaha memenuhi pelanggan dan menghasilkan kontribusi?","Apa syarat peluncuran dan batas risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Lokasi ramai tidak menghasilkan transaksi. Periksa trade area dan segmen."},{"type":"praktikum","prompt":"Buat market map dan competitor audit."}]'::jsonb, '{"title":"Lab aplikasi kewirausahaan ritel","description":"Buat market map dan competitor audit.","inputs":["data pelanggan","produk, lokasi, dan pemasok","modal serta biaya"],"outputs":["rancangan usaha","simulasi unit economics","rencana peluncuran dan evaluasi"]}'::jsonb),
(4, 'Uji produk dan MVP toko', $lesson$# Uji produk dan MVP toko

## Capaian pembelajaran
Mahasiswa mampu menerapkan proses kewirausahaan melalui validasi pelanggan, perancangan model bisnis, operasi, keuangan, kepatuhan, dan evaluasi usaha ritel.

## Materi inti
MVP ritel dapat berupa pop-up, katalog terbatas, pre-order, landing page, atau layanan manual. Pilih bentuk yang menguji risiko utama seperti permintaan, harga, fulfillment, dan kualitas. Tetapkan kriteria keberhasilan sebelum eksperimen.

MVP tetap harus aman, legal, dan jujur kepada pelanggan. Jangan menjual produk yang belum memenuhi persyaratan. Batasi biaya dan durasi, lalu evaluasi hasil.

## Studi kasus
MVP mengumpulkan pesanan tetapi belum siap fulfillment. Rancang batas uji.

## Praktikum
Buat MVP plan dan success criteria.

## Evaluasi mandiri
1. Nyatakan hipotesis dan bukti yang dikumpulkan.
2. Hitung kebutuhan sumber daya serta ekonomi unit.
3. Tetapkan kontrol, risiko, dan kriteria keputusan.

## Catatan akademik
Contoh adalah latihan. Usaha nyata harus memverifikasi izin, pajak, keselamatan produk, kontrak, dan privasi sesuai aturan terbaru.$lesson$, '["customer discovery","MVP","BMC","POS","BEP","pilot"]'::jsonb, '{"title":"Uji produk dan MVP toko","brief":"MVP mengumpulkan pesanan tetapi belum siap fulfillment. Rancang batas uji.","discussion_questions":["Apa asumsi utama yang diuji?","Bagaimana usaha memenuhi pelanggan dan menghasilkan kontribusi?","Apa syarat peluncuran dan batas risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"MVP mengumpulkan pesanan tetapi belum siap fulfillment. Rancang batas uji."},{"type":"praktikum","prompt":"Buat MVP plan dan success criteria."}]'::jsonb, '{"title":"Lab aplikasi kewirausahaan ritel","description":"Buat MVP plan dan success criteria.","inputs":["data pelanggan","produk, lokasi, dan pemasok","modal serta biaya"],"outputs":["rancangan usaha","simulasi unit economics","rencana peluncuran dan evaluasi"]}'::jsonb),
(5, 'Perancangan model bisnis operasional', $lesson$# Perancangan model bisnis operasional

## Capaian pembelajaran
Mahasiswa mampu menerapkan proses kewirausahaan melalui validasi pelanggan, perancangan model bisnis, operasi, keuangan, kepatuhan, dan evaluasi usaha ritel.

## Materi inti
Model bisnis menjelaskan segmen, proposisi nilai, kanal, hubungan pelanggan, pendapatan, biaya, sumber daya, aktivitas, dan mitra. Untuk toko, model juga mencakup format, jam operasi, lokasi, stok, supplier, dan proses layanan.

Pastikan setiap pilihan saling konsisten. Model yang menjanjikan harga rendah tetapi memiliki biaya fulfillment tinggi perlu diuji ulang. Susun asumsi dan risiko setiap blok.

## Studi kasus
Model bisnis menjanjikan gratis tetapi tidak jelas pendapatan. Perbaiki.

## Praktikum
Susun BMC dan daftar asumsi kritis.

## Evaluasi mandiri
1. Nyatakan hipotesis dan bukti yang dikumpulkan.
2. Hitung kebutuhan sumber daya serta ekonomi unit.
3. Tetapkan kontrol, risiko, dan kriteria keputusan.

## Catatan akademik
Contoh adalah latihan. Usaha nyata harus memverifikasi izin, pajak, keselamatan produk, kontrak, dan privasi sesuai aturan terbaru.$lesson$, '["customer discovery","MVP","BMC","POS","BEP","pilot"]'::jsonb, '{"title":"Perancangan model bisnis operasional","brief":"Model bisnis menjanjikan gratis tetapi tidak jelas pendapatan. Perbaiki.","discussion_questions":["Apa asumsi utama yang diuji?","Bagaimana usaha memenuhi pelanggan dan menghasilkan kontribusi?","Apa syarat peluncuran dan batas risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Model bisnis menjanjikan gratis tetapi tidak jelas pendapatan. Perbaiki."},{"type":"praktikum","prompt":"Susun BMC dan daftar asumsi kritis."}]'::jsonb, '{"title":"Lab aplikasi kewirausahaan ritel","description":"Susun BMC dan daftar asumsi kritis.","inputs":["data pelanggan","produk, lokasi, dan pemasok","modal serta biaya"],"outputs":["rancangan usaha","simulasi unit economics","rencana peluncuran dan evaluasi"]}'::jsonb),
(6, 'Uji harga, margin, dan kesediaan membayar', $lesson$# Uji harga, margin, dan kesediaan membayar

## Capaian pembelajaran
Mahasiswa mampu menerapkan proses kewirausahaan melalui validasi pelanggan, perancangan model bisnis, operasi, keuangan, kepatuhan, dan evaluasi usaha ritel.

## Materi inti
Uji harga melalui riset, eksperimen yang etis, penawaran pilot, dan analisis biaya. Kesediaan membayar dapat berbeda dari niat membeli. Hitung harga neto setelah diskon, HPP, biaya kanal, pengiriman, retur, dan pajak relevan.

Jangan menyimpulkan harga optimal dari satu responden. Uji beberapa titik harga dengan desain yang adil dan transparan. Pantau conversion dan contribution margin.

## Studi kasus
Harga dipilih dari pesaing tanpa menghitung biaya. Buat unit economics.

## Praktikum
Hitung harga, margin, dan willingness-to-pay test.

## Evaluasi mandiri
1. Nyatakan hipotesis dan bukti yang dikumpulkan.
2. Hitung kebutuhan sumber daya serta ekonomi unit.
3. Tetapkan kontrol, risiko, dan kriteria keputusan.

## Catatan akademik
Contoh adalah latihan. Usaha nyata harus memverifikasi izin, pajak, keselamatan produk, kontrak, dan privasi sesuai aturan terbaru.$lesson$, '["customer discovery","MVP","BMC","POS","BEP","pilot"]'::jsonb, '{"title":"Uji harga, margin, dan kesediaan membayar","brief":"Harga dipilih dari pesaing tanpa menghitung biaya. Buat unit economics.","discussion_questions":["Apa asumsi utama yang diuji?","Bagaimana usaha memenuhi pelanggan dan menghasilkan kontribusi?","Apa syarat peluncuran dan batas risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Harga dipilih dari pesaing tanpa menghitung biaya. Buat unit economics."},{"type":"praktikum","prompt":"Hitung harga, margin, dan willingness-to-pay test."}]'::jsonb, '{"title":"Lab aplikasi kewirausahaan ritel","description":"Hitung harga, margin, dan willingness-to-pay test.","inputs":["data pelanggan","produk, lokasi, dan pemasok","modal serta biaya"],"outputs":["rancangan usaha","simulasi unit economics","rencana peluncuran dan evaluasi"]}'::jsonb),
(7, 'Simulasi lokasi dan kapasitas usaha', $lesson$# Simulasi lokasi dan kapasitas usaha

## Capaian pembelajaran
Mahasiswa mampu menerapkan proses kewirausahaan melalui validasi pelanggan, perancangan model bisnis, operasi, keuangan, kepatuhan, dan evaluasi usaha ritel.

## Materi inti
Lokasi dipilih berdasarkan segmen, akses, kompetisi, sewa, utilitas, trade area, dan risiko. Kapasitas usaha mencakup ruang, jam kerja, stok, kasir, dan kemampuan fulfillment. Simulasi membantu membandingkan skenario sebelum sewa atau investasi.

Gunakan data dan kunjungan lapangan. Periksa perizinan lokasi, keselamatan, dan biaya tersembunyi. Buat kriteria go/no-go.

## Studi kasus
Sewa lokasi ditandatangani sebelum izin dan traffic diperiksa. Buat gate.

## Praktikum
Buat location scorecard dan capacity model.

## Evaluasi mandiri
1. Nyatakan hipotesis dan bukti yang dikumpulkan.
2. Hitung kebutuhan sumber daya serta ekonomi unit.
3. Tetapkan kontrol, risiko, dan kriteria keputusan.

## Catatan akademik
Contoh adalah latihan. Usaha nyata harus memverifikasi izin, pajak, keselamatan produk, kontrak, dan privasi sesuai aturan terbaru.$lesson$, '["customer discovery","MVP","BMC","POS","BEP","pilot"]'::jsonb, '{"title":"Simulasi lokasi dan kapasitas usaha","brief":"Sewa lokasi ditandatangani sebelum izin dan traffic diperiksa. Buat gate.","discussion_questions":["Apa asumsi utama yang diuji?","Bagaimana usaha memenuhi pelanggan dan menghasilkan kontribusi?","Apa syarat peluncuran dan batas risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Sewa lokasi ditandatangani sebelum izin dan traffic diperiksa. Buat gate."},{"type":"praktikum","prompt":"Buat location scorecard dan capacity model."}]'::jsonb, '{"title":"Lab aplikasi kewirausahaan ritel","description":"Buat location scorecard dan capacity model.","inputs":["data pelanggan","produk, lokasi, dan pemasok","modal serta biaya"],"outputs":["rancangan usaha","simulasi unit economics","rencana peluncuran dan evaluasi"]}'::jsonb),
(8, 'Sourcing, pembelian, dan negosiasi pemasok', $lesson$# Sourcing, pembelian, dan negosiasi pemasok

## Capaian pembelajaran
Mahasiswa mampu menerapkan proses kewirausahaan melalui validasi pelanggan, perancangan model bisnis, operasi, keuangan, kepatuhan, dan evaluasi usaha ritel.

## Materi inti
Sourcing memilih pemasok berdasarkan mutu, harga, lead time, minimum order, reliabilitas, dan kepatuhan. Negosiasi harus mencakup spesifikasi, retur, pembayaran, pengiriman, dan bukti kesepakatan.

Jangan memilih hanya karena harga unit rendah. Hitung total landed cost dan risiko ketergantungan. Mulai dengan pilot order yang terkontrol bila layak.

## Studi kasus
Pemasok meminta MOQ tinggi untuk usaha baru. Susun negosiasi.

## Praktikum
Buat supplier shortlist dan negotiation checklist.

## Evaluasi mandiri
1. Nyatakan hipotesis dan bukti yang dikumpulkan.
2. Hitung kebutuhan sumber daya serta ekonomi unit.
3. Tetapkan kontrol, risiko, dan kriteria keputusan.

## Catatan akademik
Contoh adalah latihan. Usaha nyata harus memverifikasi izin, pajak, keselamatan produk, kontrak, dan privasi sesuai aturan terbaru.$lesson$, '["customer discovery","MVP","BMC","POS","BEP","pilot"]'::jsonb, '{"title":"Sourcing, pembelian, dan negosiasi pemasok","brief":"Pemasok meminta MOQ tinggi untuk usaha baru. Susun negosiasi.","discussion_questions":["Apa asumsi utama yang diuji?","Bagaimana usaha memenuhi pelanggan dan menghasilkan kontribusi?","Apa syarat peluncuran dan batas risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pemasok meminta MOQ tinggi untuk usaha baru. Susun negosiasi."},{"type":"praktikum","prompt":"Buat supplier shortlist dan negotiation checklist."}]'::jsonb, '{"title":"Lab aplikasi kewirausahaan ritel","description":"Buat supplier shortlist dan negotiation checklist.","inputs":["data pelanggan","produk, lokasi, dan pemasok","modal serta biaya"],"outputs":["rancangan usaha","simulasi unit economics","rencana peluncuran dan evaluasi"]}'::jsonb),
(9, 'Setup POS, stok, dan pencatatan keuangan', $lesson$# Setup POS, stok, dan pencatatan keuangan

## Capaian pembelajaran
Mahasiswa mampu menerapkan proses kewirausahaan melalui validasi pelanggan, perancangan model bisnis, operasi, keuangan, kepatuhan, dan evaluasi usaha ritel.

## Materi inti
POS mencatat penjualan, pembayaran, diskon, retur, dan pembaruan stok. Sistem stok harus memiliki SKU unik, unit, lokasi, dan pergerakan. Pencatatan keuangan menghubungkan transaksi dengan kas, persediaan, utang, pendapatan, dan biaya.

Lakukan rekonsiliasi kas dan settlement, backup, serta pembatasan akses. Jangan menggunakan akun bersama untuk transaksi penting. Uji proses void, refund, dan stok.

## Studi kasus
POS tidak merekam retur dan stok menjadi tidak akurat. Perbaiki setup.

## Praktikum
Rancang POS, SKU, dan cash reconciliation.

## Evaluasi mandiri
1. Nyatakan hipotesis dan bukti yang dikumpulkan.
2. Hitung kebutuhan sumber daya serta ekonomi unit.
3. Tetapkan kontrol, risiko, dan kriteria keputusan.

## Catatan akademik
Contoh adalah latihan. Usaha nyata harus memverifikasi izin, pajak, keselamatan produk, kontrak, dan privasi sesuai aturan terbaru.$lesson$, '["customer discovery","MVP","BMC","POS","BEP","pilot"]'::jsonb, '{"title":"Setup POS, stok, dan pencatatan keuangan","brief":"POS tidak merekam retur dan stok menjadi tidak akurat. Perbaiki setup.","discussion_questions":["Apa asumsi utama yang diuji?","Bagaimana usaha memenuhi pelanggan dan menghasilkan kontribusi?","Apa syarat peluncuran dan batas risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"POS tidak merekam retur dan stok menjadi tidak akurat. Perbaiki setup."},{"type":"praktikum","prompt":"Rancang POS, SKU, dan cash reconciliation."}]'::jsonb, '{"title":"Lab aplikasi kewirausahaan ritel","description":"Rancang POS, SKU, dan cash reconciliation.","inputs":["data pelanggan","produk, lokasi, dan pemasok","modal serta biaya"],"outputs":["rancangan usaha","simulasi unit economics","rencana peluncuran dan evaluasi"]}'::jsonb),
(10, 'Perancangan layanan dan SOP operasional', $lesson$# Perancangan layanan dan SOP operasional

## Capaian pembelajaran
Mahasiswa mampu menerapkan proses kewirausahaan melalui validasi pelanggan, perancangan model bisnis, operasi, keuangan, kepatuhan, dan evaluasi usaha ritel.

## Materi inti
Layanan usaha ritel perlu SOP pembukaan, penerimaan, display, checkout, kebersihan, keamanan, komplain, dan penutupan. SOP harus jelas, praktis, dan memiliki pemilik serta bukti.

Rancang service recovery dan kewenangan kompensasi. Uji SOP dengan simulasi staf. Perbaiki langkah yang membingungkan dan pastikan keselamatan serta aksesibilitas.

## Studi kasus
SOP layanan hanya ada di kepala pemilik. Buat dokumentasi dan latihan.

## Praktikum
Tulis SOP buka-tutup, checkout, retur, dan komplain.

## Evaluasi mandiri
1. Nyatakan hipotesis dan bukti yang dikumpulkan.
2. Hitung kebutuhan sumber daya serta ekonomi unit.
3. Tetapkan kontrol, risiko, dan kriteria keputusan.

## Catatan akademik
Contoh adalah latihan. Usaha nyata harus memverifikasi izin, pajak, keselamatan produk, kontrak, dan privasi sesuai aturan terbaru.$lesson$, '["customer discovery","MVP","BMC","POS","BEP","pilot"]'::jsonb, '{"title":"Perancangan layanan dan SOP operasional","brief":"SOP layanan hanya ada di kepala pemilik. Buat dokumentasi dan latihan.","discussion_questions":["Apa asumsi utama yang diuji?","Bagaimana usaha memenuhi pelanggan dan menghasilkan kontribusi?","Apa syarat peluncuran dan batas risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"SOP layanan hanya ada di kepala pemilik. Buat dokumentasi dan latihan."},{"type":"praktikum","prompt":"Tulis SOP buka-tutup, checkout, retur, dan komplain."}]'::jsonb, '{"title":"Lab aplikasi kewirausahaan ritel","description":"Tulis SOP buka-tutup, checkout, retur, dan komplain.","inputs":["data pelanggan","produk, lokasi, dan pemasok","modal serta biaya"],"outputs":["rancangan usaha","simulasi unit economics","rencana peluncuran dan evaluasi"]}'::jsonb),
(11, 'Pemasaran digital dan akuisisi pelanggan', $lesson$# Pemasaran digital dan akuisisi pelanggan

## Capaian pembelajaran
Mahasiswa mampu menerapkan proses kewirausahaan melalui validasi pelanggan, perancangan model bisnis, operasi, keuangan, kepatuhan, dan evaluasi usaha ritel.

## Materi inti
Pemasaran digital menggunakan konten, pencarian, media sosial, marketplace, pesan, dan iklan. Pilih kanal sesuai perilaku segmen dan biaya akuisisi. Konten harus menjelaskan manfaat, bukti, harga, syarat, dan cara membeli.

Ukur reach, engagement, click, conversion, CAC, dan contribution margin. Jangan membeli followers atau membuat klaim palsu. Pastikan izin penggunaan foto, musik, dan testimoni.

## Studi kasus
Iklan ramai tetapi CAC melebihi margin. Evaluasi kanal.

## Praktikum
Buat 30-day digital marketing plan dan CAC target.

## Evaluasi mandiri
1. Nyatakan hipotesis dan bukti yang dikumpulkan.
2. Hitung kebutuhan sumber daya serta ekonomi unit.
3. Tetapkan kontrol, risiko, dan kriteria keputusan.

## Catatan akademik
Contoh adalah latihan. Usaha nyata harus memverifikasi izin, pajak, keselamatan produk, kontrak, dan privasi sesuai aturan terbaru.$lesson$, '["customer discovery","MVP","BMC","POS","BEP","pilot"]'::jsonb, '{"title":"Pemasaran digital dan akuisisi pelanggan","brief":"Iklan ramai tetapi CAC melebihi margin. Evaluasi kanal.","discussion_questions":["Apa asumsi utama yang diuji?","Bagaimana usaha memenuhi pelanggan dan menghasilkan kontribusi?","Apa syarat peluncuran dan batas risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Iklan ramai tetapi CAC melebihi margin. Evaluasi kanal."},{"type":"praktikum","prompt":"Buat 30-day digital marketing plan dan CAC target."}]'::jsonb, '{"title":"Lab aplikasi kewirausahaan ritel","description":"Buat 30-day digital marketing plan dan CAC target.","inputs":["data pelanggan","produk, lokasi, dan pemasok","modal serta biaya"],"outputs":["rancangan usaha","simulasi unit economics","rencana peluncuran dan evaluasi"]}'::jsonb),
(12, 'Penjualan, retensi, dan program loyalitas', $lesson$# Penjualan, retensi, dan program loyalitas

## Capaian pembelajaran
Mahasiswa mampu menerapkan proses kewirausahaan melalui validasi pelanggan, perancangan model bisnis, operasi, keuangan, kepatuhan, dan evaluasi usaha ritel.

## Materi inti
Penjualan membangun hubungan melalui discovery, rekomendasi, transaksi, dan tindak lanjut. Retensi dapat didorong oleh kualitas, ketersediaan, layanan, dan program loyalitas. Program harus memiliki manfaat serta biaya yang terukur.

Ukur repeat purchase, complaint, churn, redemption, dan margin. Hindari spam dan penggunaan data pelanggan tanpa dasar yang sah. Perbaiki masalah pengalaman sebelum memberi diskon berulang.

## Studi kasus
Program loyalitas memberi diskon besar tanpa repeat. Perbaiki desain.

## Praktikum
Rancang retention journey dan loyalty economics.

## Evaluasi mandiri
1. Nyatakan hipotesis dan bukti yang dikumpulkan.
2. Hitung kebutuhan sumber daya serta ekonomi unit.
3. Tetapkan kontrol, risiko, dan kriteria keputusan.

## Catatan akademik
Contoh adalah latihan. Usaha nyata harus memverifikasi izin, pajak, keselamatan produk, kontrak, dan privasi sesuai aturan terbaru.$lesson$, '["customer discovery","MVP","BMC","POS","BEP","pilot"]'::jsonb, '{"title":"Penjualan, retensi, dan program loyalitas","brief":"Program loyalitas memberi diskon besar tanpa repeat. Perbaiki desain.","discussion_questions":["Apa asumsi utama yang diuji?","Bagaimana usaha memenuhi pelanggan dan menghasilkan kontribusi?","Apa syarat peluncuran dan batas risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Program loyalitas memberi diskon besar tanpa repeat. Perbaiki desain."},{"type":"praktikum","prompt":"Rancang retention journey dan loyalty economics."}]'::jsonb, '{"title":"Lab aplikasi kewirausahaan ritel","description":"Rancang retention journey dan loyalty economics.","inputs":["data pelanggan","produk, lokasi, dan pemasok","modal serta biaya"],"outputs":["rancangan usaha","simulasi unit economics","rencana peluncuran dan evaluasi"]}'::jsonb),
(13, 'Proyeksi kas, BEP, dan skenario risiko', $lesson$# Proyeksi kas, BEP, dan skenario risiko

## Capaian pembelajaran
Mahasiswa mampu menerapkan proses kewirausahaan melalui validasi pelanggan, perancangan model bisnis, operasi, keuangan, kepatuhan, dan evaluasi usaha ritel.

## Materi inti
Proyeksi kas memperhitungkan penerimaan, pembelian stok, biaya tetap, gaji, sewa, pajak, investasi, dan kewajiban. BEP sederhana menggunakan biaya tetap dibagi kontribusi per unit. Skenario menguji perubahan volume, harga, biaya, dan waktu pembayaran.

Buat forecast mingguan dan buffer. Pisahkan kas pribadi dan usaha. Jangan menganggap laba sama dengan kas. Tetapkan batas kerugian dan tindakan jika hasil menyimpang.

## Studi kasus
Usaha untung di laporan tetapi kas negatif. Analisis forecast.

## Praktikum
Buat cash forecast 13 minggu dan BEP model.

## Evaluasi mandiri
1. Nyatakan hipotesis dan bukti yang dikumpulkan.
2. Hitung kebutuhan sumber daya serta ekonomi unit.
3. Tetapkan kontrol, risiko, dan kriteria keputusan.

## Catatan akademik
Contoh adalah latihan. Usaha nyata harus memverifikasi izin, pajak, keselamatan produk, kontrak, dan privasi sesuai aturan terbaru.$lesson$, '["customer discovery","MVP","BMC","POS","BEP","pilot"]'::jsonb, '{"title":"Proyeksi kas, BEP, dan skenario risiko","brief":"Usaha untung di laporan tetapi kas negatif. Analisis forecast.","discussion_questions":["Apa asumsi utama yang diuji?","Bagaimana usaha memenuhi pelanggan dan menghasilkan kontribusi?","Apa syarat peluncuran dan batas risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Usaha untung di laporan tetapi kas negatif. Analisis forecast."},{"type":"praktikum","prompt":"Buat cash forecast 13 minggu dan BEP model."}]'::jsonb, '{"title":"Lab aplikasi kewirausahaan ritel","description":"Buat cash forecast 13 minggu dan BEP model.","inputs":["data pelanggan","produk, lokasi, dan pemasok","modal serta biaya"],"outputs":["rancangan usaha","simulasi unit economics","rencana peluncuran dan evaluasi"]}'::jsonb),
(14, 'Legalitas, perizinan, dan kesiapan peluncuran', $lesson$# Legalitas, perizinan, dan kesiapan peluncuran

## Capaian pembelajaran
Mahasiswa mampu menerapkan proses kewirausahaan melalui validasi pelanggan, perancangan model bisnis, operasi, keuangan, kepatuhan, dan evaluasi usaha ritel.

## Materi inti
Kesiapan peluncuran memerlukan bentuk usaha, perizinan, kewajiban pajak, kontrak, ketenagakerjaan, perlindungan konsumen, keamanan produk, dan data pribadi. Persyaratan tergantung kegiatan, lokasi, skala, dan kategori produk.

Gunakan OSS dan instansi resmi untuk memverifikasi persyaratan. Buat compliance register dengan pemilik dan tenggat. Jangan meluncurkan produk yang belum memenuhi persyaratan keselamatan atau izin.

## Studi kasus
Produk diluncurkan sebelum kewajiban izin diperiksa. Susun compliance checklist.

## Praktikum
Buat compliance register untuk usaha yang dipilih.

## Evaluasi mandiri
1. Nyatakan hipotesis dan bukti yang dikumpulkan.
2. Hitung kebutuhan sumber daya serta ekonomi unit.
3. Tetapkan kontrol, risiko, dan kriteria keputusan.

## Catatan akademik
Contoh adalah latihan. Usaha nyata harus memverifikasi izin, pajak, keselamatan produk, kontrak, dan privasi sesuai aturan terbaru.$lesson$, '["customer discovery","MVP","BMC","POS","BEP","pilot"]'::jsonb, '{"title":"Legalitas, perizinan, dan kesiapan peluncuran","brief":"Produk diluncurkan sebelum kewajiban izin diperiksa. Susun compliance checklist.","discussion_questions":["Apa asumsi utama yang diuji?","Bagaimana usaha memenuhi pelanggan dan menghasilkan kontribusi?","Apa syarat peluncuran dan batas risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Produk diluncurkan sebelum kewajiban izin diperiksa. Susun compliance checklist."},{"type":"praktikum","prompt":"Buat compliance register untuk usaha yang dipilih."}]'::jsonb, '{"title":"Lab aplikasi kewirausahaan ritel","description":"Buat compliance register untuk usaha yang dipilih.","inputs":["data pelanggan","produk, lokasi, dan pemasok","modal serta biaya"],"outputs":["rancangan usaha","simulasi unit economics","rencana peluncuran dan evaluasi"]}'::jsonb),
(15, 'Pilot, pengukuran, dan perbaikan model', $lesson$# Pilot, pengukuran, dan perbaikan model

## Capaian pembelajaran
Mahasiswa mampu menerapkan proses kewirausahaan melalui validasi pelanggan, perancangan model bisnis, operasi, keuangan, kepatuhan, dan evaluasi usaha ritel.

## Materi inti
Pilot menjalankan model pada skala terbatas untuk menguji permintaan, proses, layanan, dan ekonomi unit. Tetapkan baseline, target, guardrail, durasi, serta aturan keputusan. Pantau stok, waktu layanan, retur, kas, dan feedback.

Hasil pilot dapat mengarah pada lanjut, iterasi, pivot, atau berhenti. Dokumentasikan alasan dan keterbatasan. Jangan memperluas sebelum risiko utama dan kapasitas teruji.

## Studi kasus
Pilot berhasil pada satu hari tetapi gagal di minggu berikutnya. Perbaiki evaluasi.

## Praktikum
Buat pilot scorecard dan keputusan pivot/continue.

## Evaluasi mandiri
1. Nyatakan hipotesis dan bukti yang dikumpulkan.
2. Hitung kebutuhan sumber daya serta ekonomi unit.
3. Tetapkan kontrol, risiko, dan kriteria keputusan.

## Catatan akademik
Contoh adalah latihan. Usaha nyata harus memverifikasi izin, pajak, keselamatan produk, kontrak, dan privasi sesuai aturan terbaru.$lesson$, '["customer discovery","MVP","BMC","POS","BEP","pilot"]'::jsonb, '{"title":"Pilot, pengukuran, dan perbaikan model","brief":"Pilot berhasil pada satu hari tetapi gagal di minggu berikutnya. Perbaiki evaluasi.","discussion_questions":["Apa asumsi utama yang diuji?","Bagaimana usaha memenuhi pelanggan dan menghasilkan kontribusi?","Apa syarat peluncuran dan batas risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pilot berhasil pada satu hari tetapi gagal di minggu berikutnya. Perbaiki evaluasi."},{"type":"praktikum","prompt":"Buat pilot scorecard dan keputusan pivot/continue."}]'::jsonb, '{"title":"Lab aplikasi kewirausahaan ritel","description":"Buat pilot scorecard dan keputusan pivot/continue.","inputs":["data pelanggan","produk, lokasi, dan pemasok","modal serta biaya"],"outputs":["rancangan usaha","simulasi unit economics","rencana peluncuran dan evaluasi"]}'::jsonb),
(16, 'Capstone: menjalankan usaha ritel dari nol', $lesson$# Capstone: menjalankan usaha ritel dari nol

## Capaian pembelajaran
Mahasiswa mampu menerapkan proses kewirausahaan melalui validasi pelanggan, perancangan model bisnis, operasi, keuangan, kepatuhan, dan evaluasi usaha ritel.

## Materi inti
Capstone menggabungkan riset pelanggan, model bisnis, lokasi, produk, pemasok, POS, stok, layanan, pemasaran, keuangan, legalitas, dan KPI. Rencana harus dapat dijalankan dari tahap pra-peluncuran hingga 90 hari operasi.

Tampilkan asumsi, modal, proyeksi kas, BEP, risiko, jadwal, pemilik, dan kriteria go/no-go. Simulasi bukan jaminan hasil; pelaksanaan nyata memerlukan validasi dan persetujuan yang sesuai.

## Studi kasus
Rancang usaha ritel dari nol sampai rencana operasi 90 hari.

## Praktikum
Presentasikan capstone bisnis ritel dari nol dengan bukti.

## Evaluasi mandiri
1. Nyatakan hipotesis dan bukti yang dikumpulkan.
2. Hitung kebutuhan sumber daya serta ekonomi unit.
3. Tetapkan kontrol, risiko, dan kriteria keputusan.

## Catatan akademik
Contoh adalah latihan. Usaha nyata harus memverifikasi izin, pajak, keselamatan produk, kontrak, dan privasi sesuai aturan terbaru.$lesson$, '["customer discovery","MVP","BMC","POS","BEP","pilot"]'::jsonb, '{"title":"Capstone: menjalankan usaha ritel dari nol","brief":"Rancang usaha ritel dari nol sampai rencana operasi 90 hari.","discussion_questions":["Apa asumsi utama yang diuji?","Bagaimana usaha memenuhi pelanggan dan menghasilkan kontribusi?","Apa syarat peluncuran dan batas risiko?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Rancang usaha ritel dari nol sampai rencana operasi 90 hari."},{"type":"praktikum","prompt":"Presentasikan capstone bisnis ritel dari nol dengan bukti."}]'::jsonb, '{"title":"Lab aplikasi kewirausahaan ritel","description":"Presentasikan capstone bisnis ritel dari nol dengan bukti.","inputs":["data pelanggan","produk, lokasi, dan pemasok","modal serta biaya"],"outputs":["rancangan usaha","simulasi unit economics","rencana peluncuran dan evaluasi"]}'::jsonb)
) as v(chapter_number,title,content,key_terms,case_study,exercises,simulation) where c.document_id='146222c3-dbce-467f-ac27-a37fb1426496'::uuid and c.chapter_number=v.chapter_number;
insert into public.retail_course_sources (chapter_id,source_type,title,authors,publication,publication_year,url,citation,access_note) select c.id,s.source_type,s.title,s.authors,s.publication,s.publication_year,s.url,s.citation,s.access_note from public.retail_course_chapters c cross join (values ('book','The Lean Startup','Eric Ries','Crown Business',2011,'https://theleanstartup.com/','Ries, E. The Lean Startup.','Validated learning and MVP reference.'),('book','Business Model Generation','Alexander Osterwalder and Yves Pigneur','Wiley',2010,'https://www.strategyzer.com/library/business-model-generation','Osterwalder, A., & Pigneur, Y. Business Model Generation.','Business model design reference.'),('government','Online Single Submission (OSS)','Kementerian Investasi dan Hilirisasi/BKPM','OSS Indonesia',2025,'https://oss.go.id/','OSS Indonesia. Portal Perizinan Berusaha.','Verify current licensing requirements.'),('government','Direktorat Jenderal Pajak','Kementerian Keuangan Republik Indonesia','DJP',2025,'https://www.pajak.go.id/','Direktorat Jenderal Pajak. Portal resmi perpajakan.','Verify current tax obligations.')) s(source_type,title,authors,publication,publication_year,url,citation,access_note) where c.document_id='146222c3-dbce-467f-ac27-a37fb1426496'::uuid and not exists(select 1 from public.retail_course_sources x where x.chapter_id=c.id and x.title=s.title);
update public.retail_learning_assessments set title='Evaluasi Kompetensi: Aplikasi Kewirausahaan',questions='[{"id":"q1","prompt":"Apa tujuan utama customer discovery?","options":[{"id":"a","label":"Memahami masalah, konteks, dan perilaku nyata pelanggan","correct":true,"explanation":"Discovery menguji masalah sebelum membangun solusi."},{"id":"b","label":"Meyakinkan semua responden bahwa ide bagus","correct":false,"explanation":"Wawancara tidak boleh mengarahkan jawaban."},{"id":"c","label":"Mengumpulkan kontak sebanyak mungkin","correct":false,"explanation":"Kontak bukan bukti kebutuhan."}]},{"id":"q2","prompt":"Apa yang harus diuji melalui MVP?","options":[{"id":"a","label":"Asumsi bisnis paling berisiko dengan solusi minimum yang aman dan layak","correct":true,"explanation":"MVP membantu belajar sebelum investasi besar."},{"id":"b","label":"Semua fitur sekaligus","correct":false,"explanation":"Ruang lingkup perlu dibatasi."},{"id":"c","label":"Menghindari seluruh kewajiban izin","correct":false,"explanation":"Kepatuhan tetap berlaku."}]},{"id":"q3","prompt":"Mengapa POS dan pencatatan stok harus terhubung?","options":[{"id":"a","label":"Agar penjualan, retur, dan pergerakan stok dapat direkonsiliasi","correct":true,"explanation":"Data transaksi memengaruhi stok dan laporan."},{"id":"b","label":"Agar tidak perlu hitung fisik","correct":false,"explanation":"Cycle count dan rekonsiliasi tetap dibutuhkan."},{"id":"c","label":"Agar semua staf memakai satu akun","correct":false,"explanation":"Akses individual dan audit trail diperlukan."}]},{"id":"q4","prompt":"Apa indikator utama kelayakan ekonomi unit?","options":[{"id":"a","label":"Kontribusi setelah biaya variabel dan biaya akuisisi/layanan yang relevan","correct":true,"explanation":"Omzet saja tidak menunjukkan profitabilitas."},{"id":"b","label":"Jumlah followers","correct":false,"explanation":"Followers bukan ukuran kontribusi."},{"id":"c","label":"Jumlah ide produk","correct":false,"explanation":"Ide tidak sama dengan hasil ekonomi."}]},{"id":"q5","prompt":"Apa yang perlu dilakukan setelah pilot?","options":[{"id":"a","label":"Bandingkan hasil dengan kriteria awal lalu lanjut, iterasi, pivot, atau berhenti","correct":true,"explanation":"Keputusan harus mengikuti bukti dan guardrail."},{"id":"b","label":"Langsung ekspansi tanpa evaluasi","correct":false,"explanation":"Pilot perlu menghasilkan pembelajaran."},{"id":"c","label":"Menghapus hasil negatif","correct":false,"explanation":"Hasil negatif adalah informasi penting."}]}]'::jsonb,passing_score=70,updated_at=now() where document_id='146222c3-dbce-467f-ac27-a37fb1426496'::uuid;