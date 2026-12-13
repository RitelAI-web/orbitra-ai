-- ORBITRA teaching draft: Manajemen Hubungan Pelanggan, Semester 5.
-- Instructor and privacy review required before publication.
update public.retail_course_chapters c set title=v.title,content=v.content,key_terms=v.key_terms,case_study=v.case_study,exercises=v.exercises,simulation=v.simulation,publication_status='review',updated_at=now() from (values
(1, 'Strategi CRM dan nilai hubungan pelanggan', $lesson$# Strategi CRM dan nilai hubungan pelanggan

## Capaian pembelajaran
Mahasiswa mampu merancang pengelolaan hubungan pelanggan ritel berbasis proses, data, pengalaman, etika, dan pengukuran hasil.

## Materi inti
Customer Relationship Management (CRM) adalah strategi dan kapabilitas untuk membangun hubungan pelanggan yang bernilai melalui proses, manusia, data, dan teknologi. CRM bukan sekadar aplikasi penyimpan kontak. Dalam ritel, CRM menghubungkan transaksi, layanan, keluhan, preferensi, loyalitas, dan komunikasi lintas kanal.

Nilai CRM harus dinilai dari pengalaman dan hasil bisnis: retensi, frekuensi, margin kontribusi, biaya layanan, serta kepercayaan. Tetapkan tujuan, pemilik proses, definisi pelanggan, dan metrik sebelum memilih perangkat lunak.

## Studi kasus
Toko menyimpan kontak pelanggan tetapi tidak memiliki strategi hubungan. Susun tujuan CRM.

## Praktikum
Buat CRM strategy map dengan tujuan, proses, data, dan KPI.

## Evaluasi mandiri
1. Identifikasi kebutuhan pelanggan dan tujuan bisnis.
2. Nyatakan sumber data, dasar penggunaan, dan kontrol.
3. Tentukan metrik, risiko, dan tindak lanjut.

## Catatan akademik
Contoh menggunakan data pelanggan anonim. Pemrosesan data nyata harus mematuhi aturan privasi dan kebijakan organisasi yang berlaku.$lesson$, '["CRM","customer journey","retensi","CLV","VoC","privasi data"]'::jsonb, '{"title":"Strategi CRM dan nilai hubungan pelanggan","brief":"Toko menyimpan kontak pelanggan tetapi tidak memiliki strategi hubungan. Susun tujuan CRM.","discussion_questions":["Apa kebutuhan pelanggan yang hendak dipenuhi?","Data dan kontrol apa yang diperlukan?","Bagaimana mengukur dampak tanpa melanggar privasi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Toko menyimpan kontak pelanggan tetapi tidak memiliki strategi hubungan. Susun tujuan CRM."},{"type":"praktikum","prompt":"Buat CRM strategy map dengan tujuan, proses, data, dan KPI."}]'::jsonb, '{"title":"Lab CRM dan customer experience","description":"Buat CRM strategy map dengan tujuan, proses, data, dan KPI.","inputs":["data transaksi anonim","journey dan segmentasi","target retensi dan layanan"],"outputs":["rencana CRM","KPI pelanggan","kontrol privasi"]}'::jsonb),
(2, 'Customer journey dan touchpoint ritel', $lesson$# Customer journey dan touchpoint ritel

## Capaian pembelajaran
Mahasiswa mampu merancang pengelolaan hubungan pelanggan ritel berbasis proses, data, pengalaman, etika, dan pengukuran hasil.

## Materi inti
Customer journey memetakan pengalaman dari kebutuhan muncul, pencarian, kunjungan, pembelian, penggunaan, hingga layanan purnajual. Touchpoint dapat berupa toko, kasir, website, marketplace, media sosial, pesan, kurir, dan pusat bantuan.

Petakan tujuan pelanggan, pertanyaan, emosi, hambatan, kanal, dan bukti yang tersedia pada setiap tahap. Perjalanan tidak selalu linear. Gunakan data observasi dan riset untuk menguji asumsi serta menemukan titik gesekan.

## Studi kasus
Pelanggan berpindah kanal dan harus mengulang cerita saat menghubungi layanan. Petakan journey.

## Praktikum
Gambar customer journey dan tandai pain point serta peluang.

## Evaluasi mandiri
1. Identifikasi kebutuhan pelanggan dan tujuan bisnis.
2. Nyatakan sumber data, dasar penggunaan, dan kontrol.
3. Tentukan metrik, risiko, dan tindak lanjut.

## Catatan akademik
Contoh menggunakan data pelanggan anonim. Pemrosesan data nyata harus mematuhi aturan privasi dan kebijakan organisasi yang berlaku.$lesson$, '["CRM","customer journey","retensi","CLV","VoC","privasi data"]'::jsonb, '{"title":"Customer journey dan touchpoint ritel","brief":"Pelanggan berpindah kanal dan harus mengulang cerita saat menghubungi layanan. Petakan journey.","discussion_questions":["Apa kebutuhan pelanggan yang hendak dipenuhi?","Data dan kontrol apa yang diperlukan?","Bagaimana mengukur dampak tanpa melanggar privasi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pelanggan berpindah kanal dan harus mengulang cerita saat menghubungi layanan. Petakan journey."},{"type":"praktikum","prompt":"Gambar customer journey dan tandai pain point serta peluang."}]'::jsonb, '{"title":"Lab CRM dan customer experience","description":"Gambar customer journey dan tandai pain point serta peluang.","inputs":["data transaksi anonim","journey dan segmentasi","target retensi dan layanan"],"outputs":["rencana CRM","KPI pelanggan","kontrol privasi"]}'::jsonb),
(3, 'Riset pelanggan dan voice of customer', $lesson$# Riset pelanggan dan voice of customer

## Capaian pembelajaran
Mahasiswa mampu merancang pengelolaan hubungan pelanggan ritel berbasis proses, data, pengalaman, etika, dan pengukuran hasil.

## Materi inti
Voice of Customer (VoC) mengumpulkan kebutuhan dan pengalaman melalui survei, wawancara, ulasan, keluhan, observasi, dan analisis interaksi. Metode harus sesuai pertanyaan dan menghindari bias pertanyaan atau sampel. Pisahkan frekuensi keluhan dari tingkat keparahan dan dampaknya.

Tutup loop dengan memberi respons kepada pelanggan dan mengubah proses internal. Jangan mengumpulkan umpan balik jika organisasi tidak memiliki rencana tindak lanjut. Lindungi identitas responden dan gunakan data sesuai tujuan.

## Studi kasus
Keluhan berulang tidak pernah ditindaklanjuti oleh tim produk. Rancang VoC loop.

## Praktikum
Rancang survei VoC dan klasifikasi keluhan.

## Evaluasi mandiri
1. Identifikasi kebutuhan pelanggan dan tujuan bisnis.
2. Nyatakan sumber data, dasar penggunaan, dan kontrol.
3. Tentukan metrik, risiko, dan tindak lanjut.

## Catatan akademik
Contoh menggunakan data pelanggan anonim. Pemrosesan data nyata harus mematuhi aturan privasi dan kebijakan organisasi yang berlaku.$lesson$, '["CRM","customer journey","retensi","CLV","VoC","privasi data"]'::jsonb, '{"title":"Riset pelanggan dan voice of customer","brief":"Keluhan berulang tidak pernah ditindaklanjuti oleh tim produk. Rancang VoC loop.","discussion_questions":["Apa kebutuhan pelanggan yang hendak dipenuhi?","Data dan kontrol apa yang diperlukan?","Bagaimana mengukur dampak tanpa melanggar privasi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Keluhan berulang tidak pernah ditindaklanjuti oleh tim produk. Rancang VoC loop."},{"type":"praktikum","prompt":"Rancang survei VoC dan klasifikasi keluhan."}]'::jsonb, '{"title":"Lab CRM dan customer experience","description":"Rancang survei VoC dan klasifikasi keluhan.","inputs":["data transaksi anonim","journey dan segmentasi","target retensi dan layanan"],"outputs":["rencana CRM","KPI pelanggan","kontrol privasi"]}'::jsonb),
(4, 'Customer database dan kualitas data', $lesson$# Customer database dan kualitas data

## Capaian pembelajaran
Mahasiswa mampu merancang pengelolaan hubungan pelanggan ritel berbasis proses, data, pengalaman, etika, dan pengukuran hasil.

## Materi inti
Customer database menggabungkan identitas, transaksi, layanan, preferensi, dan persetujuan sesuai kebutuhan. Master customer ID membantu mengurangi duplikasi lintas kanal, tetapi pencocokan identitas harus memiliki aturan dan tingkat keyakinan. Data yang salah dapat menghasilkan pesan keliru dan keputusan tidak adil.

Tentukan data minimum, sumber, pemilik, validasi, retensi, hak akses, dan proses koreksi. Hindari menyatukan profil dengan asumsi tanpa verifikasi. Dokumentasikan lineage dan perubahan.

## Studi kasus
Data pelanggan ganda menyebabkan pesan terkirim dua kali. Buat aturan kualitas data.

## Praktikum
Buat data dictionary dan aturan deduplikasi customer ID.

## Evaluasi mandiri
1. Identifikasi kebutuhan pelanggan dan tujuan bisnis.
2. Nyatakan sumber data, dasar penggunaan, dan kontrol.
3. Tentukan metrik, risiko, dan tindak lanjut.

## Catatan akademik
Contoh menggunakan data pelanggan anonim. Pemrosesan data nyata harus mematuhi aturan privasi dan kebijakan organisasi yang berlaku.$lesson$, '["CRM","customer journey","retensi","CLV","VoC","privasi data"]'::jsonb, '{"title":"Customer database dan kualitas data","brief":"Data pelanggan ganda menyebabkan pesan terkirim dua kali. Buat aturan kualitas data.","discussion_questions":["Apa kebutuhan pelanggan yang hendak dipenuhi?","Data dan kontrol apa yang diperlukan?","Bagaimana mengukur dampak tanpa melanggar privasi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Data pelanggan ganda menyebabkan pesan terkirim dua kali. Buat aturan kualitas data."},{"type":"praktikum","prompt":"Buat data dictionary dan aturan deduplikasi customer ID."}]'::jsonb, '{"title":"Lab CRM dan customer experience","description":"Buat data dictionary dan aturan deduplikasi customer ID.","inputs":["data transaksi anonim","journey dan segmentasi","target retensi dan layanan"],"outputs":["rencana CRM","KPI pelanggan","kontrol privasi"]}'::jsonb),
(5, 'Segmentasi pelanggan dan RFM', $lesson$# Segmentasi pelanggan dan RFM

## Capaian pembelajaran
Mahasiswa mampu merancang pengelolaan hubungan pelanggan ritel berbasis proses, data, pengalaman, etika, dan pengukuran hasil.

## Materi inti
Segmentasi pelanggan mengelompokkan berdasarkan perilaku dan kebutuhan yang relevan. RFM menggunakan recency, frequency, dan monetary value sebagai cara ringkas membaca pola transaksi. Skor RFM harus disesuaikan dengan siklus pembelian kategori dan tidak boleh dianggap sebagai gambaran lengkap nilai pelanggan.

Gabungkan segmen dengan kebutuhan, margin, biaya layanan, dan potensi pertumbuhan. Hindari diskriminasi dan penggunaan atribut sensitif. Validasi apakah segmen dapat dijangkau dengan tindakan yang relevan.

## Studi kasus
Segmen berdasarkan omzet mengabaikan margin dan biaya layanan. Perbaiki segmentasi.

## Praktikum
Hitung RFM dari data transaksi anonim dan interpretasikan segmen.

## Evaluasi mandiri
1. Identifikasi kebutuhan pelanggan dan tujuan bisnis.
2. Nyatakan sumber data, dasar penggunaan, dan kontrol.
3. Tentukan metrik, risiko, dan tindak lanjut.

## Catatan akademik
Contoh menggunakan data pelanggan anonim. Pemrosesan data nyata harus mematuhi aturan privasi dan kebijakan organisasi yang berlaku.$lesson$, '["CRM","customer journey","retensi","CLV","VoC","privasi data"]'::jsonb, '{"title":"Segmentasi pelanggan dan RFM","brief":"Segmen berdasarkan omzet mengabaikan margin dan biaya layanan. Perbaiki segmentasi.","discussion_questions":["Apa kebutuhan pelanggan yang hendak dipenuhi?","Data dan kontrol apa yang diperlukan?","Bagaimana mengukur dampak tanpa melanggar privasi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Segmen berdasarkan omzet mengabaikan margin dan biaya layanan. Perbaiki segmentasi."},{"type":"praktikum","prompt":"Hitung RFM dari data transaksi anonim dan interpretasikan segmen."}]'::jsonb, '{"title":"Lab CRM dan customer experience","description":"Hitung RFM dari data transaksi anonim dan interpretasikan segmen.","inputs":["data transaksi anonim","journey dan segmentasi","target retensi dan layanan"],"outputs":["rencana CRM","KPI pelanggan","kontrol privasi"]}'::jsonb),
(6, 'Customer lifecycle dan onboarding', $lesson$# Customer lifecycle dan onboarding

## Capaian pembelajaran
Mahasiswa mampu merancang pengelolaan hubungan pelanggan ritel berbasis proses, data, pengalaman, etika, dan pengukuran hasil.

## Materi inti
Customer lifecycle mencakup prospek, pelanggan pertama kali, aktif, berkembang, berisiko, dorman, dan kembali. Onboarding membantu pelanggan memahami manfaat, kanal bantuan, program loyalitas, dan cara menggunakan produk. Tahapan harus disesuaikan dengan kategori dan pola pembelian.

Definisikan trigger, pesan, frekuensi, kanal, pemilik, dan exit criteria. Jangan mengirim semua pesan kepada semua pelanggan. Ukur aktivasi, pembelian kedua, waktu menuju repeat, dan keluhan.

## Studi kasus
Pelanggan pertama kali tidak kembali setelah pembelian. Rancang onboarding.

## Praktikum
Buat lifecycle trigger map untuk pelanggan baru sampai dorman.

## Evaluasi mandiri
1. Identifikasi kebutuhan pelanggan dan tujuan bisnis.
2. Nyatakan sumber data, dasar penggunaan, dan kontrol.
3. Tentukan metrik, risiko, dan tindak lanjut.

## Catatan akademik
Contoh menggunakan data pelanggan anonim. Pemrosesan data nyata harus mematuhi aturan privasi dan kebijakan organisasi yang berlaku.$lesson$, '["CRM","customer journey","retensi","CLV","VoC","privasi data"]'::jsonb, '{"title":"Customer lifecycle dan onboarding","brief":"Pelanggan pertama kali tidak kembali setelah pembelian. Rancang onboarding.","discussion_questions":["Apa kebutuhan pelanggan yang hendak dipenuhi?","Data dan kontrol apa yang diperlukan?","Bagaimana mengukur dampak tanpa melanggar privasi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pelanggan pertama kali tidak kembali setelah pembelian. Rancang onboarding."},{"type":"praktikum","prompt":"Buat lifecycle trigger map untuk pelanggan baru sampai dorman."}]'::jsonb, '{"title":"Lab CRM dan customer experience","description":"Buat lifecycle trigger map untuk pelanggan baru sampai dorman.","inputs":["data transaksi anonim","journey dan segmentasi","target retensi dan layanan"],"outputs":["rencana CRM","KPI pelanggan","kontrol privasi"]}'::jsonb),
(7, 'Loyalty program dan value proposition', $lesson$# Loyalty program dan value proposition

## Capaian pembelajaran
Mahasiswa mampu merancang pengelolaan hubungan pelanggan ritel berbasis proses, data, pengalaman, etika, dan pengukuran hasil.

## Materi inti
Program loyalitas memberi alasan bagi pelanggan untuk kembali melalui poin, tier, benefit, layanan, atau kemitraan. Desain perlu memiliki proposisi manfaat, aturan perolehan dan penukaran, masa berlaku, biaya reward, fraud control, serta komunikasi yang mudah dipahami.

Evaluasi incremental behavior, margin, redemption, breakage, dan biaya operasional. Pendaftaran anggota bukan bukti loyalitas. Bandingkan hasil dengan kelompok atau baseline yang sesuai.

## Studi kasus
Program poin banyak diikuti tetapi margin turun. Evaluasi unit economics.

## Praktikum
Hitung biaya reward dan incremental margin program loyalitas.

## Evaluasi mandiri
1. Identifikasi kebutuhan pelanggan dan tujuan bisnis.
2. Nyatakan sumber data, dasar penggunaan, dan kontrol.
3. Tentukan metrik, risiko, dan tindak lanjut.

## Catatan akademik
Contoh menggunakan data pelanggan anonim. Pemrosesan data nyata harus mematuhi aturan privasi dan kebijakan organisasi yang berlaku.$lesson$, '["CRM","customer journey","retensi","CLV","VoC","privasi data"]'::jsonb, '{"title":"Loyalty program dan value proposition","brief":"Program poin banyak diikuti tetapi margin turun. Evaluasi unit economics.","discussion_questions":["Apa kebutuhan pelanggan yang hendak dipenuhi?","Data dan kontrol apa yang diperlukan?","Bagaimana mengukur dampak tanpa melanggar privasi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Program poin banyak diikuti tetapi margin turun. Evaluasi unit economics."},{"type":"praktikum","prompt":"Hitung biaya reward dan incremental margin program loyalitas."}]'::jsonb, '{"title":"Lab CRM dan customer experience","description":"Hitung biaya reward dan incremental margin program loyalitas.","inputs":["data transaksi anonim","journey dan segmentasi","target retensi dan layanan"],"outputs":["rencana CRM","KPI pelanggan","kontrol privasi"]}'::jsonb),
(8, 'Personalisasi dan rekomendasi produk', $lesson$# Personalisasi dan rekomendasi produk

## Capaian pembelajaran
Mahasiswa mampu merancang pengelolaan hubungan pelanggan ritel berbasis proses, data, pengalaman, etika, dan pengukuran hasil.

## Materi inti
Personalisasi menyesuaikan rekomendasi, konten, atau penawaran dengan kebutuhan pelanggan. Rekomendasi dapat menggunakan aturan kategori, item yang sering dibeli bersama, atau model statistik. Data historis tidak selalu memprediksi kebutuhan masa depan dan dapat memperkuat bias.

Sediakan kontrol pelanggan, batas frekuensi, transparansi, dan pengawasan. Ukur relevansi, conversion, margin tambahan, unsubscribe, dan keluhan. Jangan menggunakan data yang tidak diperlukan atau sensitif.

## Studi kasus
Rekomendasi produk terasa invasif dan tidak relevan. Rancang batas personalisasi.

## Praktikum
Buat aturan rekomendasi berbasis kategori dengan batas frekuensi.

## Evaluasi mandiri
1. Identifikasi kebutuhan pelanggan dan tujuan bisnis.
2. Nyatakan sumber data, dasar penggunaan, dan kontrol.
3. Tentukan metrik, risiko, dan tindak lanjut.

## Catatan akademik
Contoh menggunakan data pelanggan anonim. Pemrosesan data nyata harus mematuhi aturan privasi dan kebijakan organisasi yang berlaku.$lesson$, '["CRM","customer journey","retensi","CLV","VoC","privasi data"]'::jsonb, '{"title":"Personalisasi dan rekomendasi produk","brief":"Rekomendasi produk terasa invasif dan tidak relevan. Rancang batas personalisasi.","discussion_questions":["Apa kebutuhan pelanggan yang hendak dipenuhi?","Data dan kontrol apa yang diperlukan?","Bagaimana mengukur dampak tanpa melanggar privasi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Rekomendasi produk terasa invasif dan tidak relevan. Rancang batas personalisasi."},{"type":"praktikum","prompt":"Buat aturan rekomendasi berbasis kategori dengan batas frekuensi."}]'::jsonb, '{"title":"Lab CRM dan customer experience","description":"Buat aturan rekomendasi berbasis kategori dengan batas frekuensi.","inputs":["data transaksi anonim","journey dan segmentasi","target retensi dan layanan"],"outputs":["rencana CRM","KPI pelanggan","kontrol privasi"]}'::jsonb),
(9, 'Omnichannel service dan customer identity', $lesson$# Omnichannel service dan customer identity

## Capaian pembelajaran
Mahasiswa mampu merancang pengelolaan hubungan pelanggan ritel berbasis proses, data, pengalaman, etika, dan pengukuran hasil.

## Materi inti
Omnichannel service menghubungkan identitas dan riwayat interaksi pelanggan pada toko, website, aplikasi, marketplace, dan pusat bantuan. Customer identity resolution perlu menghindari penggabungan akun yang salah. Agen layanan hanya boleh melihat informasi yang dibutuhkan untuk tugasnya.

Sinkronkan status pesanan, retur, pembayaran, dan komplain. Tetapkan fallback ketika sistem tidak tersedia. Ukur first contact resolution, response time, customer effort, dan konsistensi penyelesaian.

## Studi kasus
Agen toko tidak melihat status retur dari marketplace. Perbaiki integrasi layanan.

## Praktikum
Rancang service history lintas kanal dan role-based access.

## Evaluasi mandiri
1. Identifikasi kebutuhan pelanggan dan tujuan bisnis.
2. Nyatakan sumber data, dasar penggunaan, dan kontrol.
3. Tentukan metrik, risiko, dan tindak lanjut.

## Catatan akademik
Contoh menggunakan data pelanggan anonim. Pemrosesan data nyata harus mematuhi aturan privasi dan kebijakan organisasi yang berlaku.$lesson$, '["CRM","customer journey","retensi","CLV","VoC","privasi data"]'::jsonb, '{"title":"Omnichannel service dan customer identity","brief":"Agen toko tidak melihat status retur dari marketplace. Perbaiki integrasi layanan.","discussion_questions":["Apa kebutuhan pelanggan yang hendak dipenuhi?","Data dan kontrol apa yang diperlukan?","Bagaimana mengukur dampak tanpa melanggar privasi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Agen toko tidak melihat status retur dari marketplace. Perbaiki integrasi layanan."},{"type":"praktikum","prompt":"Rancang service history lintas kanal dan role-based access."}]'::jsonb, '{"title":"Lab CRM dan customer experience","description":"Rancang service history lintas kanal dan role-based access.","inputs":["data transaksi anonim","journey dan segmentasi","target retensi dan layanan"],"outputs":["rencana CRM","KPI pelanggan","kontrol privasi"]}'::jsonb),
(10, 'Customer service dan complaint management', $lesson$# Customer service dan complaint management

## Capaian pembelajaran
Mahasiswa mampu merancang pengelolaan hubungan pelanggan ritel berbasis proses, data, pengalaman, etika, dan pengukuran hasil.

## Materi inti
Customer service menyelesaikan pertanyaan, kendala, dan keluhan secara empatik serta akurat. Proses complaint management meliputi mendengar, klarifikasi, verifikasi, klasifikasi, opsi penyelesaian, persetujuan, tindak lanjut, dan analisis akar sebab.

Tetapkan kewenangan kompensasi dan eskalasi. Jangan menjanjikan hal di luar kebijakan atau menyalahkan pelanggan. Catat kronologi, bukti, waktu, dan hasil secara proporsional.

## Studi kasus
Keluhan viral dijawab berbeda oleh tiap kanal. Buat SOP respons terpadu.

## Praktikum
Buat complaint workflow dengan SLA dan eskalasi.

## Evaluasi mandiri
1. Identifikasi kebutuhan pelanggan dan tujuan bisnis.
2. Nyatakan sumber data, dasar penggunaan, dan kontrol.
3. Tentukan metrik, risiko, dan tindak lanjut.

## Catatan akademik
Contoh menggunakan data pelanggan anonim. Pemrosesan data nyata harus mematuhi aturan privasi dan kebijakan organisasi yang berlaku.$lesson$, '["CRM","customer journey","retensi","CLV","VoC","privasi data"]'::jsonb, '{"title":"Customer service dan complaint management","brief":"Keluhan viral dijawab berbeda oleh tiap kanal. Buat SOP respons terpadu.","discussion_questions":["Apa kebutuhan pelanggan yang hendak dipenuhi?","Data dan kontrol apa yang diperlukan?","Bagaimana mengukur dampak tanpa melanggar privasi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Keluhan viral dijawab berbeda oleh tiap kanal. Buat SOP respons terpadu."},{"type":"praktikum","prompt":"Buat complaint workflow dengan SLA dan eskalasi."}]'::jsonb, '{"title":"Lab CRM dan customer experience","description":"Buat complaint workflow dengan SLA dan eskalasi.","inputs":["data transaksi anonim","journey dan segmentasi","target retensi dan layanan"],"outputs":["rencana CRM","KPI pelanggan","kontrol privasi"]}'::jsonb),
(11, 'Customer retention, churn, dan win-back', $lesson$# Customer retention, churn, dan win-back

## Capaian pembelajaran
Mahasiswa mampu merancang pengelolaan hubungan pelanggan ritel berbasis proses, data, pengalaman, etika, dan pengukuran hasil.

## Materi inti
Retensi mengukur pelanggan yang tetap aktif pada periode tertentu; churn mengukur pelanggan yang berhenti menurut definisi yang ditetapkan. Win-back mencoba mengaktifkan pelanggan dorman melalui pesan atau penawaran relevan. Definisi aktif harus mempertimbangkan siklus pembelian kategori.

Analisis churn memerlukan cohort, alasan, perilaku, dan faktor layanan. Jangan menyamakan korelasi dengan sebab. Uji intervensi dan hitung biaya win-back terhadap kontribusi yang mungkin dihasilkan.

## Studi kasus
Repeat purchase turun pada satu cohort. Analisis churn dan rencana win-back.

## Praktikum
Hitung churn cohort dan rancang win-back test.

## Evaluasi mandiri
1. Identifikasi kebutuhan pelanggan dan tujuan bisnis.
2. Nyatakan sumber data, dasar penggunaan, dan kontrol.
3. Tentukan metrik, risiko, dan tindak lanjut.

## Catatan akademik
Contoh menggunakan data pelanggan anonim. Pemrosesan data nyata harus mematuhi aturan privasi dan kebijakan organisasi yang berlaku.$lesson$, '["CRM","customer journey","retensi","CLV","VoC","privasi data"]'::jsonb, '{"title":"Customer retention, churn, dan win-back","brief":"Repeat purchase turun pada satu cohort. Analisis churn dan rencana win-back.","discussion_questions":["Apa kebutuhan pelanggan yang hendak dipenuhi?","Data dan kontrol apa yang diperlukan?","Bagaimana mengukur dampak tanpa melanggar privasi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Repeat purchase turun pada satu cohort. Analisis churn dan rencana win-back."},{"type":"praktikum","prompt":"Hitung churn cohort dan rancang win-back test."}]'::jsonb, '{"title":"Lab CRM dan customer experience","description":"Hitung churn cohort dan rancang win-back test.","inputs":["data transaksi anonim","journey dan segmentasi","target retensi dan layanan"],"outputs":["rencana CRM","KPI pelanggan","kontrol privasi"]}'::jsonb),
(12, 'Customer lifetime value dan unit economics', $lesson$# Customer lifetime value dan unit economics

## Capaian pembelajaran
Mahasiswa mampu merancang pengelolaan hubungan pelanggan ritel berbasis proses, data, pengalaman, etika, dan pengukuran hasil.

## Materi inti
Customer Lifetime Value (CLV) memperkirakan kontribusi ekonomi pelanggan sepanjang hubungan. Model sederhana dapat menggunakan margin kontribusi per periode, frekuensi, retensi, biaya layanan, dan tingkat diskonto. CLV adalah estimasi yang sensitif pada asumsi, bukan nilai pasti individu.

Bandingkan CLV dengan acquisition cost dan biaya retensi. Jangan memakai omzet sebagai CLV tanpa mengurangi biaya. Evaluasi berdasarkan cohort dan kategori serta hindari keputusan yang merugikan pelanggan bernilai rendah.

## Studi kasus
Pelanggan beromzet tinggi tetapi sering menggunakan diskon besar. Hitung CLV kontribusi.

## Praktikum
Buat CLV sederhana dan bandingkan dengan CAC.

## Evaluasi mandiri
1. Identifikasi kebutuhan pelanggan dan tujuan bisnis.
2. Nyatakan sumber data, dasar penggunaan, dan kontrol.
3. Tentukan metrik, risiko, dan tindak lanjut.

## Catatan akademik
Contoh menggunakan data pelanggan anonim. Pemrosesan data nyata harus mematuhi aturan privasi dan kebijakan organisasi yang berlaku.$lesson$, '["CRM","customer journey","retensi","CLV","VoC","privasi data"]'::jsonb, '{"title":"Customer lifetime value dan unit economics","brief":"Pelanggan beromzet tinggi tetapi sering menggunakan diskon besar. Hitung CLV kontribusi.","discussion_questions":["Apa kebutuhan pelanggan yang hendak dipenuhi?","Data dan kontrol apa yang diperlukan?","Bagaimana mengukur dampak tanpa melanggar privasi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Pelanggan beromzet tinggi tetapi sering menggunakan diskon besar. Hitung CLV kontribusi."},{"type":"praktikum","prompt":"Buat CLV sederhana dan bandingkan dengan CAC."}]'::jsonb, '{"title":"Lab CRM dan customer experience","description":"Buat CLV sederhana dan bandingkan dengan CAC.","inputs":["data transaksi anonim","journey dan segmentasi","target retensi dan layanan"],"outputs":["rencana CRM","KPI pelanggan","kontrol privasi"]}'::jsonb),
(13, 'CRM campaign automation dan komunikasi', $lesson$# CRM campaign automation dan komunikasi

## Capaian pembelajaran
Mahasiswa mampu merancang pengelolaan hubungan pelanggan ritel berbasis proses, data, pengalaman, etika, dan pengukuran hasil.

## Materi inti
CRM automation menjalankan pesan atau tugas berdasarkan trigger seperti pendaftaran, transaksi, keranjang tertinggal, komplain, atau masa tidak aktif. Workflow perlu memiliki aturan masuk, pengecualian, frekuensi, kanal, persetujuan, logging, dan mekanisme berhenti.

Uji duplikasi, keterlambatan, kesalahan segmentasi, dan kegagalan integrasi. Sediakan kontrol opt-out dan suppression list. Otomasi harus meningkatkan relevansi, bukan memperbanyak spam.

## Studi kasus
Automation mengirim promo setelah pelanggan mengajukan komplain. Perbaiki trigger dan suppression.

## Praktikum
Gambar workflow automation dengan opt-out dan suppression.

## Evaluasi mandiri
1. Identifikasi kebutuhan pelanggan dan tujuan bisnis.
2. Nyatakan sumber data, dasar penggunaan, dan kontrol.
3. Tentukan metrik, risiko, dan tindak lanjut.

## Catatan akademik
Contoh menggunakan data pelanggan anonim. Pemrosesan data nyata harus mematuhi aturan privasi dan kebijakan organisasi yang berlaku.$lesson$, '["CRM","customer journey","retensi","CLV","VoC","privasi data"]'::jsonb, '{"title":"CRM campaign automation dan komunikasi","brief":"Automation mengirim promo setelah pelanggan mengajukan komplain. Perbaiki trigger dan suppression.","discussion_questions":["Apa kebutuhan pelanggan yang hendak dipenuhi?","Data dan kontrol apa yang diperlukan?","Bagaimana mengukur dampak tanpa melanggar privasi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Automation mengirim promo setelah pelanggan mengajukan komplain. Perbaiki trigger dan suppression."},{"type":"praktikum","prompt":"Gambar workflow automation dengan opt-out dan suppression."}]'::jsonb, '{"title":"Lab CRM dan customer experience","description":"Gambar workflow automation dengan opt-out dan suppression.","inputs":["data transaksi anonim","journey dan segmentasi","target retensi dan layanan"],"outputs":["rencana CRM","KPI pelanggan","kontrol privasi"]}'::jsonb),
(14, 'Customer analytics dan dashboard', $lesson$# Customer analytics dan dashboard

## Capaian pembelajaran
Mahasiswa mampu merancang pengelolaan hubungan pelanggan ritel berbasis proses, data, pengalaman, etika, dan pengukuran hasil.

## Materi inti
Customer analytics mengukur retensi, repeat rate, churn, RFM, CLV, complaint rate, NPS/CSAT bila digunakan, dan efektivitas kampanye. Setiap metrik perlu definisi, denominator, periode, sumber, dan segmentasi yang konsisten.

Dashboard harus menampilkan tren, cohort, target, serta tindakan yang harus diambil. Hindari vanity metrics. Periksa missing data, perubahan definisi, dan bias kanal sebelum menyimpulkan.

## Studi kasus
Dashboard hanya menampilkan jumlah anggota program. Tentukan KPI hubungan pelanggan.

## Praktikum
Rancang dashboard retention dan customer experience.

## Evaluasi mandiri
1. Identifikasi kebutuhan pelanggan dan tujuan bisnis.
2. Nyatakan sumber data, dasar penggunaan, dan kontrol.
3. Tentukan metrik, risiko, dan tindak lanjut.

## Catatan akademik
Contoh menggunakan data pelanggan anonim. Pemrosesan data nyata harus mematuhi aturan privasi dan kebijakan organisasi yang berlaku.$lesson$, '["CRM","customer journey","retensi","CLV","VoC","privasi data"]'::jsonb, '{"title":"Customer analytics dan dashboard","brief":"Dashboard hanya menampilkan jumlah anggota program. Tentukan KPI hubungan pelanggan.","discussion_questions":["Apa kebutuhan pelanggan yang hendak dipenuhi?","Data dan kontrol apa yang diperlukan?","Bagaimana mengukur dampak tanpa melanggar privasi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Dashboard hanya menampilkan jumlah anggota program. Tentukan KPI hubungan pelanggan."},{"type":"praktikum","prompt":"Rancang dashboard retention dan customer experience."}]'::jsonb, '{"title":"Lab CRM dan customer experience","description":"Rancang dashboard retention dan customer experience.","inputs":["data transaksi anonim","journey dan segmentasi","target retensi dan layanan"],"outputs":["rencana CRM","KPI pelanggan","kontrol privasi"]}'::jsonb),
(15, 'Privasi data, consent, dan tata kelola', $lesson$# Privasi data, consent, dan tata kelola

## Capaian pembelajaran
Mahasiswa mampu merancang pengelolaan hubungan pelanggan ritel berbasis proses, data, pengalaman, etika, dan pengukuran hasil.

## Materi inti
Data pelanggan harus diproses sesuai tujuan dan dasar yang sah, transparan, aman, serta proporsional. Prinsip tata kelola meliputi minimisasi, akurasi, pembatasan akses, retensi, pemenuhan hak subjek data, dan respons insiden. UU Pelindungan Data Pribadi Indonesia menjadi rujukan utama; aturan pelaksana dan konteks penerapan harus diperiksa.

Vendor CRM dan mitra kanal perlu dievaluasi. Jangan mengekspor database ke perangkat pribadi atau memakai data untuk tujuan baru tanpa pemeriksaan yang diperlukan. Buat inventaris pemrosesan dan kontrol akses.

## Studi kasus
Database pelanggan diekspor ke perangkat pribadi. Rancang kontrol dan respons.

## Praktikum
Buat data inventory dan matriks akses pelanggan.

## Evaluasi mandiri
1. Identifikasi kebutuhan pelanggan dan tujuan bisnis.
2. Nyatakan sumber data, dasar penggunaan, dan kontrol.
3. Tentukan metrik, risiko, dan tindak lanjut.

## Catatan akademik
Contoh menggunakan data pelanggan anonim. Pemrosesan data nyata harus mematuhi aturan privasi dan kebijakan organisasi yang berlaku.$lesson$, '["CRM","customer journey","retensi","CLV","VoC","privasi data"]'::jsonb, '{"title":"Privasi data, consent, dan tata kelola","brief":"Database pelanggan diekspor ke perangkat pribadi. Rancang kontrol dan respons.","discussion_questions":["Apa kebutuhan pelanggan yang hendak dipenuhi?","Data dan kontrol apa yang diperlukan?","Bagaimana mengukur dampak tanpa melanggar privasi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Database pelanggan diekspor ke perangkat pribadi. Rancang kontrol dan respons."},{"type":"praktikum","prompt":"Buat data inventory dan matriks akses pelanggan."}]'::jsonb, '{"title":"Lab CRM dan customer experience","description":"Buat data inventory dan matriks akses pelanggan.","inputs":["data transaksi anonim","journey dan segmentasi","target retensi dan layanan"],"outputs":["rencana CRM","KPI pelanggan","kontrol privasi"]}'::jsonb),
(16, 'Proyek strategi CRM dan evaluasi dampak', $lesson$# Proyek strategi CRM dan evaluasi dampak

## Capaian pembelajaran
Mahasiswa mampu merancang pengelolaan hubungan pelanggan ritel berbasis proses, data, pengalaman, etika, dan pengukuran hasil.

## Materi inti
Proyek CRM menggabungkan tujuan, journey, database, segmentasi, lifecycle, loyalty, service, automation, analytics, dan tata kelola. Mulai dari masalah pelanggan yang terukur, baseline, kelompok sasaran, dan hipotesis.

Rencana memuat biaya, pemilik, timeline, metrik hasil dan penjaga, risiko, privasi, serta kriteria penghentian. Evaluasi hasil dengan pembanding yang layak dan dokumentasikan keterbatasan. Rekomendasi harus dapat dijalankan tim toko dan layanan.

## Studi kasus
Buat rencana CRM 90 hari untuk meningkatkan repeat purchase secara etis.

## Praktikum
Presentasikan proyek CRM dengan baseline, eksperimen, dan evaluasi.

## Evaluasi mandiri
1. Identifikasi kebutuhan pelanggan dan tujuan bisnis.
2. Nyatakan sumber data, dasar penggunaan, dan kontrol.
3. Tentukan metrik, risiko, dan tindak lanjut.

## Catatan akademik
Contoh menggunakan data pelanggan anonim. Pemrosesan data nyata harus mematuhi aturan privasi dan kebijakan organisasi yang berlaku.$lesson$, '["CRM","customer journey","retensi","CLV","VoC","privasi data"]'::jsonb, '{"title":"Proyek strategi CRM dan evaluasi dampak","brief":"Buat rencana CRM 90 hari untuk meningkatkan repeat purchase secara etis.","discussion_questions":["Apa kebutuhan pelanggan yang hendak dipenuhi?","Data dan kontrol apa yang diperlukan?","Bagaimana mengukur dampak tanpa melanggar privasi?"]}'::jsonb, '[{"type":"analisis kasus","prompt":"Buat rencana CRM 90 hari untuk meningkatkan repeat purchase secara etis."},{"type":"praktikum","prompt":"Presentasikan proyek CRM dengan baseline, eksperimen, dan evaluasi."}]'::jsonb, '{"title":"Lab CRM dan customer experience","description":"Presentasikan proyek CRM dengan baseline, eksperimen, dan evaluasi.","inputs":["data transaksi anonim","journey dan segmentasi","target retensi dan layanan"],"outputs":["rencana CRM","KPI pelanggan","kontrol privasi"]}'::jsonb)
) as v(chapter_number,title,content,key_terms,case_study,exercises,simulation) where c.document_id='6041c4de-f23f-4614-8f77-2a6bb9bccdb2'::uuid and c.chapter_number=v.chapter_number;
insert into public.retail_course_sources (chapter_id,source_type,title,authors,publication,publication_year,url,citation,access_note)
select c.id,s.source_type,s.title,s.authors,s.publication,s.publication_year,s.url,s.citation,s.access_note from public.retail_course_chapters c cross join (values ('book','Customer Relationship Management: Concept, Strategy, and Tools','Francis Buttle and Stan Maklan','Routledge',2019,'https://www.routledge.com/','Buttle, F., & Maklan, S. Customer Relationship Management: Concept, Strategy, and Tools.','CRM textbook reference; consult institutional library.'),('journal','The impact of customer relationship management on customer retention','Relevant peer-reviewed CRM literature','Journal literature',2020,'https://scholar.google.com/scholar?q=customer+relationship+management+customer+retention+retail','Peer-reviewed CRM and customer retention research.','Use specific papers and verify metadata through institutional databases.'),('government','Undang-Undang Nomor 27 Tahun 2022 tentang Pelindungan Data Pribadi','Republik Indonesia','JDIH BPK RI',2022,'https://peraturan.bpk.go.id/Details/229798/uu-no-27-tahun-2022','Republik Indonesia. UU No. 27 Tahun 2022 tentang Pelindungan Data Pribadi.','Check current implementing regulations and applicability.')) s(source_type,title,authors,publication,publication_year,url,citation,access_note) where c.document_id='6041c4de-f23f-4614-8f77-2a6bb9bccdb2'::uuid and not exists(select 1 from public.retail_course_sources x where x.chapter_id=c.id and x.title=s.title);
update public.retail_learning_assessments set title='Evaluasi Kompetensi: Manajemen Hubungan Pelanggan',questions='[{"id":"q1","prompt":"Apa pengertian CRM yang tepat?","options":[{"id":"a","label":"Strategi dan kapabilitas mengelola hubungan melalui proses, manusia, data, dan teknologi","correct":true,"explanation":"CRM bukan hanya aplikasi database."},{"id":"b","label":"Daftar kontak tanpa proses layanan","correct":false,"explanation":"Kontak saja tidak membangun hubungan."},{"id":"c","label":"Promosi sebanyak mungkin kepada semua orang","correct":false,"explanation":"Komunikasi harus relevan dan sesuai preferensi."}]},{"id":"q2","prompt":"Apa yang perlu diperiksa sebelum melakukan segmentasi RFM?","options":[{"id":"a","label":"Siklus pembelian kategori, definisi periode, margin, dan kualitas data","correct":true,"explanation":"RFM perlu konteks dan data yang konsisten."},{"id":"b","label":"Hanya total omzet tanpa periode","correct":false,"explanation":"Recency dan frequency memerlukan periode."},{"id":"c","label":"Atribut sensitif pelanggan","correct":false,"explanation":"Gunakan data minimum dan relevan."}]},{"id":"q3","prompt":"Apa tujuan complaint management?","options":[{"id":"a","label":"Menyelesaikan masalah pelanggan dan menemukan akar penyebab","correct":true,"explanation":"Keluhan juga menjadi masukan perbaikan proses."},{"id":"b","label":"Menghapus keluhan dari sistem","correct":false,"explanation":"Riwayat harus ditangani dan ditelusuri."},{"id":"c","label":"Menyalahkan pelanggan","correct":false,"explanation":"Penanganan harus empatik dan berbasis bukti."}]},{"id":"q4","prompt":"Mengapa CLV harus dihitung dari kontribusi, bukan omzet saja?","options":[{"id":"a","label":"Karena biaya produk, layanan, retensi, dan akuisisi memengaruhi nilai ekonomi","correct":true,"explanation":"Omzet tidak menunjukkan kontribusi bersih."},{"id":"b","label":"Karena semua pelanggan memiliki nilai sama","correct":false,"explanation":"Pola dan biaya hubungan berbeda."},{"id":"c","label":"Karena CLV adalah nilai pasti","correct":false,"explanation":"CLV merupakan estimasi berbasis asumsi."}]},{"id":"q5","prompt":"Apa prinsip utama tata kelola data pelanggan?","options":[{"id":"a","label":"Tujuan yang sah, transparansi, minimisasi, keamanan, dan akses terbatas","correct":true,"explanation":"Data pelanggan perlu diproses secara bertanggung jawab."},{"id":"b","label":"Mengumpulkan semua data tanpa batas","correct":false,"explanation":"Pengumpulan berlebihan meningkatkan risiko."},{"id":"c","label":"Membagikan database ke semua pihak","correct":false,"explanation":"Pembagian harus dibatasi dan memiliki dasar."}]}]'::jsonb,passing_score=70,updated_at=now() where document_id='6041c4de-f23f-4614-8f77-2a6bb9bccdb2'::uuid;