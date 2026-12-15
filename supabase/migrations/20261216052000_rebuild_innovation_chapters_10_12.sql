-- Correct three misaligned chapters in Semester I innovation course.
update public.retail_course_chapters
set
 content = $c10$# Bab 10 — Pengukuran Dampak dan KPI Inovasi

## Capaian pembelajaran
Setelah mempelajari bab ini, mahasiswa mampu:
1. Membedakan output, outcome, dan dampak dari suatu inovasi ritel.
2. Menetapkan baseline, target, definisi operasional, dan sumber data KPI.
3. Menghitung perubahan absolut, persentase perubahan, dan indikator operasional yang relevan.
4. Menilai hasil pilot dengan guardrail agar perbaikan satu metrik tidak merusak aspek lain.

## 1. Dari aktivitas ke dampak
Inovasi tidak otomatis berhasil hanya karena fitur selesai dibuat atau SOP baru sudah dibagikan. Pisahkan tiga lapisan pengukuran. **Output** adalah hasil langsung pekerjaan, misalnya 12 kasir dilatih. **Outcome** adalah perubahan perilaku atau proses, misalnya kepatuhan pemindaian meningkat. **Dampak** adalah manfaat yang lebih luas, misalnya selisih stok dan kehilangan penjualan menurun tanpa menambah beban kerja berlebihan.

Rantai logika yang dapat diuji adalah sumber daya → aktivitas → output → outcome → dampak. Setiap panah memuat asumsi. Pelatihan kasir, misalnya, hanya dapat menurunkan kesalahan transaksi bila materi dipahami, perangkat bekerja, dan prosedur dipakai pada jam sibuk.

## 2. Menentukan baseline dan definisi KPI
Baseline adalah kondisi pembanding sebelum intervensi. Catat periode, cabang, kategori, jam operasi, dan definisi yang sama dengan periode pilot. Jangan membandingkan minggu promo dengan minggu normal tanpa memberi penjelasan. Kamus KPI setidaknya memuat nama, definisi, pembilang, penyebut, satuan, sumber, frekuensi, pemilik, baseline, target, dan batas peringatan.

Contoh KPI inovasi replenishment:
- **Stockout rate** = jumlah pemeriksaan SKU-lokasi yang kosong ÷ seluruh pemeriksaan SKU-lokasi × 100%.
- **Shelf replenishment time** = waktu selesai pengisian dikurangi waktu permintaan pengisian, dalam menit.
- **On-shelf availability** = pemeriksaan saat produk tersedia di rak ÷ seluruh pemeriksaan × 100%.
- **Overstock value** = nilai persediaan di atas batas kebijakan, dalam rupiah.
- **Labor minutes per replenishment** = total menit kerja pengisian ÷ jumlah tugas pengisian.

Pilih sedikit KPI yang benar-benar menjawab tujuan. Pasangkan indikator hasil dengan indikator proses dan guardrail: stockout dapat turun tetapi lembur meningkat; kecepatan kasir dapat naik tetapi kesalahan scan juga naik.

## 3. Mengolah perubahan secara benar
Perubahan absolut = nilai sesudah − nilai sebelum. Perubahan relatif (%) = (nilai sesudah − nilai sebelum) ÷ nilai sebelum × 100%. Untuk metrik yang diharapkan turun, seperti stockout, hasil negatif berarti perbaikan. Sebutkan arah yang diinginkan agar angka tidak disalahartikan.

**Contoh simulasi:** stockout rate baseline 12% dan pilot 8%. Perubahan absolut = 8% − 12% = −4 poin persentase. Perubahan relatif = −4 ÷ 12 × 100% = −33,3%. Artinya tingkat stockout turun sekitar sepertiga relatif terhadap baseline, bukan turun 33,3 poin. Angka ini belum membuktikan inovasi sebagai satu-satunya penyebab; periksa promosi, pasokan, komposisi SKU, dan musim.

## 4. Desain evaluasi pilot
Tetapkan pertanyaan evaluasi sebelum melihat hasil. Bila memungkinkan gunakan cabang pembanding dengan karakteristik serupa. Dokumentasikan perbedaan volume, jam sibuk, promosi, dan ketersediaan tenaga kerja. Gunakan periode yang cukup untuk menangkap variasi hari kerja dan akhir pekan. Bila tidak ada pembanding, nyatakan keterbatasan desain sebelum menyimpulkan sebab-akibat.

Tetapkan aturan keputusan:
- **Lanjutkan** bila outcome utama membaik, guardrail aman, dan biaya masuk akal.
- **Ubah** bila hasil campuran atau ada hambatan proses yang dapat diperbaiki.
- **Hentikan** bila risiko pelanggan/pekerja meningkat atau biaya melampaui manfaat yang realistis.

## 5. Contoh kerja: jadwal pengisian rak
Sebuah minimarket menguji daftar pengisian berdasarkan penjualan dan pemeriksaan rak. Tim mengukur stockout, waktu pengisian, nilai overstock, dan menit kerja. Sebelum pilot, supervisor menyepakati definisi kapan sebuah rak dinilai kosong, siapa yang mencatat, serta bagaimana transaksi batal dan barang di backroom diperlakukan. Tanpa aturan ini, cabang dapat menghasilkan angka yang tampak berbeda hanya karena cara pencatatan.

Dashboard yang baik menampilkan tren per minggu, perbandingan cabang pilot dan pembanding, volume sampel, serta catatan kejadian khusus. Jangan hanya menampilkan angka agregat: satu kategori dengan perbaikan besar dapat menutupi kategori lain yang memburuk.

## 6. Risiko interpretasi dan etika
Waspadai perubahan komposisi, data hilang, duplikasi, definisi yang berubah, dan regresi menuju rata-rata. Hindari memberi insentif pada KPI tunggal yang mendorong perilaku manipulatif, seperti menutup tugas tanpa memastikan rak terisi. Data karyawan dan pelanggan harus dibatasi sesuai tujuan, hak akses, serta kebijakan retensi. Sajikan hasil secara proporsional dan jangan mengklaim hubungan kausal jika desain hanya menunjukkan korelasi.

## Workshop: scorecard evaluasi inovasi
Buat scorecard satu halaman berisi masalah, hipotesis perubahan, baseline, target, lima KPI maksimum, sumber dan pemilik data, jadwal pengukuran, guardrail, hasil pilot, keterbatasan, dan keputusan. Sertakan satu grafik tren dan satu tabel definisi metrik. Setiap rekomendasi harus dapat ditelusuri ke angka dan observasi.

## Refleksi
- Output apa yang dihasilkan, dan outcome apa yang benar-benar berubah?
- Apakah baseline dan periode pembanding setara?
- KPI apa yang dapat dimanipulasi jika dijadikan target tunggal?
- Efek samping apa yang harus dipantau sebelum inovasi diperluas?

## Latihan dan pembahasan
1. Baseline stockout 10%, pilot 7%. Hitung perubahan absolut dan relatif. **Pembahasan:** −3 poin persentase; −3/10 × 100% = −30% relatif.
2. Waktu pengisian turun dari 15 menjadi 12 menit, tetapi lembur naik 20%. Apakah pilot sukses? **Pembahasan:** belum dapat disebut sukses; waktu proses membaik, namun guardrail biaya/tenaga kerja memburuk. Cari penyebab lembur dan hitung biaya total.
3. Mengapa jumlah staf yang dilatih bukan bukti dampak pelanggan? **Pembahasan:** pelatihan adalah output. Dampak perlu dibuktikan lewat perubahan proses dan hasil seperti akurasi transaksi, waktu tunggu, atau keluhan.
4. Sebutkan tiga faktor pengganggu pada evaluasi sebelum-sesudah. **Pembahasan:** promosi, perubahan pasokan, komposisi SKU, hari libur, volume pelanggan, dan perubahan jadwal staf dapat memengaruhi hasil.

## Referensi untuk pendalaman
Parmenter, D. (2015). *Key Performance Indicators* (3rd ed.). Wiley. Slack, N. & Brandon-Jones, A. (2022). *Operations Management*. Pearson. Heizer, J., Render, B., & Munson, C. (2020). *Operations Management*. Pearson.$c10$,
 learning_objectives = '["Membedakan output, outcome, dan dampak inovasi ritel.","Menyusun kamus KPI dengan baseline, target, sumber, frekuensi, dan pemilik.","Menghitung perubahan absolut serta relatif dengan satuan yang tepat.","Mengevaluasi pilot menggunakan KPI hasil dan guardrail."]'::jsonb,
 key_terms = '["output","outcome","dampak","baseline","KPI","stockout rate","guardrail","poin persentase","evaluasi pilot"]'::jsonb,
 case_study = '{"title":"Evaluasi inovasi pengisian rak","brief":"Minimarket menguji jadwal replenishment berbasis permintaan. Nilai apakah perubahan stockout dan waktu pengisian sepadan dengan biaya tenaga kerja serta risiko overstock.","discussion_questions":["Tentukan definisi operasional empat KPI dan sumber datanya.","Hitung perubahan absolut dan relatif dari baseline dan pilot simulasi.","Tentukan guardrail dan aturan lanjut, ubah, atau hentikan."]}'::jsonb,
 exercises = '[{"type":"perhitungan","prompt":"Stockout turun dari 10% menjadi 7%. Hitung perubahan absolut dan relatif.","answer":"−3 poin persentase dan −30% relatif.","explanation":"(7−10) poin = −3; (7−10)/10 × 100% = −30%.","steps":["Tentukan nilai sebelum dan sesudah.","Kurangkan untuk perubahan absolut.","Bagi perubahan dengan baseline lalu kalikan 100%."]},{"type":"analisis","prompt":"Waktu pengisian turun 20%, tetapi lembur naik 20%. Apa keputusan awal?","answer":"Jangan langsung scale-up; lakukan diagnosis dan evaluasi biaya serta beban kerja.","explanation":"KPI proses membaik tetapi guardrail memburuk. Keputusan harus mempertimbangkan total biaya dan keberlanjutan."},{"type":"desain","prompt":"Rancang evaluasi pilot dua cabang untuk inovasi replenishment.","answer":"Tetapkan baseline, periode setara, cabang pembanding, definisi KPI, volume sampel, PIC, dan aturan keputusan.","explanation":"Desain pembanding membantu memisahkan dampak intervensi dari faktor musiman atau promosi."},{"type":"refleksi","prompt":"Mengapa jumlah staf terlatih tidak cukup menjadi bukti dampak?","answer":"Karena jumlah pelatihan adalah output; outcome dan dampak harus diukur dari perubahan perilaku, proses, dan hasil pelanggan.","explanation":"Rantai logika output–outcome–dampak mencegah klaim keberhasilan yang terlalu dini."}]'::jsonb,
 simulation = '{"title":"Innovation Impact Scorecard Lab","description":"Uji hasil pilot pengisian rak. Masukkan baseline dan hasil pilot untuk menghitung perubahan absolut serta relatif, lalu periksa guardrail sebelum memilih keputusan.","inputs":["Stockout baseline dan pilot (%)","Waktu pengisian baseline dan pilot (menit)","Biaya tenaga kerja","Nilai overstock","Periode dan cabang pembanding"],"outputs":["Perubahan poin persentase","Perubahan relatif (%)","Status guardrail","Keputusan lanjut, ubah, atau hentikan"],"rules":["Gunakan periode pembanding yang setara.","Laporkan satuan dan ukuran sampel.","Jangan menyimpulkan sebab-akibat tanpa desain yang mendukung."]}'::jsonb,
 visualization = '{"kind":"dashboard","title":"Innovation Impact Scorecard","caption":"Hubungkan output, outcome, dampak, dan guardrail. Semua metrik harus memiliki definisi dan pemilik data.","sections":[{"label":"Rantai dampak","items":["Input dan aktivitas","Output langsung","Outcome perilaku/proses","Dampak pelanggan dan bisnis"]},{"label":"KPI hasil","items":["Stockout rate (%)","On-shelf availability (%)","Waktu pengisian (menit)"]},{"label":"KPI pengaman","items":["Lembur dan menit kerja","Nilai overstock","Keluhan dan kesalahan pencatatan"]},{"label":"Kualitas evaluasi","items":["Baseline dan periode setara","Cabang pembanding","Volume sampel dan faktor pengganggu"]},{"label":"Keputusan pilot","items":["Lanjut bila hasil dan guardrail memenuhi target","Ubah bila hasil campuran","Hentikan bila risiko atau biaya tidak dapat diterima"]}]}'::jsonb,
 updated_at=now()
where document_id='092caecb-de1b-4ed6-b7fa-be2ed9343565' and chapter_number=10;

update public.retail_course_chapters
set
 content = $c11$# Bab 11 — Inovasi Model Bisnis dan Proposisi Nilai

## Capaian pembelajaran
Mahasiswa mampu:
1. Menjelaskan bagaimana model bisnis menciptakan, menyampaikan, dan menangkap nilai.
2. Merumuskan segmen pelanggan, pekerjaan pelanggan, proposisi nilai, dan kanal.
3. Memetakan aktivitas, sumber daya, mitra, pendapatan, dan struktur biaya.
4. Menguji kelayakan awal model bisnis ritel dengan asumsi dan unit economics sederhana.

## 1. Model bisnis bukan sekadar ide produk
Model bisnis menjelaskan logika usaha: siapa pelanggan yang dilayani, masalah apa yang diselesaikan, manfaat apa yang dijanjikan, bagaimana manfaat disampaikan, dan bagaimana usaha memperoleh pendapatan untuk menutup biaya. Dua toko yang menjual produk serupa dapat memiliki model berbeda karena segmen, kanal, layanan, pemasok, frekuensi transaksi, dan struktur biayanya berbeda.

Bedakan **proposisi nilai** dari slogan. Proposisi nilai menyatakan pelanggan sasaran, kebutuhan yang penting, manfaat yang diberikan, serta alasan pelanggan memilih tawaran tersebut dibanding alternatif. Klaim harus dapat dibuktikan oleh pengalaman dan operasi toko.

## 2. Mulai dari pelanggan dan pekerjaan yang ingin diselesaikan
Gunakan customer job, pain, dan gain sebagai lensa. Contoh: keluarga pekerja ingin belanja kebutuhan rumah tangga tanpa menghabiskan waktu setelah pulang kerja. Pain dapat berupa antrean, barang berat, stok tidak pasti, atau biaya kirim. Gain yang diharapkan mungkin kepastian ketersediaan, jadwal pengantaran, dan pengeluaran yang mudah diprediksi.

Jangan menganggap satu segmen mewakili semua pelanggan. Wawancarai beberapa tipe pengguna, amati perilaku, dan uji kesediaan membayar. Pernyataan “pelanggan pasti suka langganan” adalah hipotesis, bukan fakta.

## 3. Business Model Canvas untuk ritel
Sembilan blok saling terkait:
- **Customer segments:** kelompok pelanggan yang dilayani.
- **Value propositions:** manfaat spesifik yang dijanjikan.
- **Channels:** toko, aplikasi, marketplace, pengantaran, atau click-and-collect.
- **Customer relationships:** layanan mandiri, bantuan staf, komunitas, atau personalisasi yang bertanggung jawab.
- **Revenue streams:** penjualan satuan, paket, biaya layanan, atau komisi.
- **Key resources:** lokasi, stok, staf, sistem, merek, dan modal kerja.
- **Key activities:** pengadaan, replenishment, penjualan, pemenuhan pesanan, dan layanan.
- **Key partnerships:** pemasok, logistik, pembayaran, dan mitra teknologi.
- **Cost structure:** barang, sewa, tenaga kerja, pengiriman, sistem, promosi, dan retur.

Canvas adalah peta hipotesis. Setiap blok harus memiliki bukti atau rencana eksperimen. Misalnya, kanal aplikasi tidak layak hanya karena mudah dibuat; periksa kemampuan pelanggan menggunakannya dan biaya akuisisi serta pemenuhan.

## 4. Menguji unit economics
Gunakan angka simulasi yang dinyatakan secara jelas. **Margin kontribusi per pesanan** = pendapatan bersih per pesanan − biaya variabel per pesanan. Biaya variabel dapat mencakup HPP, kemasan, biaya pembayaran, picking, dan subsidi pengiriman.

Contoh simulasi: paket belanja dijual Rp250.000. HPP Rp190.000, picking/kemasan Rp8.000, biaya pembayaran Rp3.000, dan subsidi kirim Rp12.000. Margin kontribusi = 250.000 − 190.000 − 8.000 − 3.000 − 12.000 = Rp37.000 per pesanan. Bila biaya tetap tambahan Rp7.400.000 per bulan, titik impas tambahan = 7.400.000 ÷ 37.000 = 200 pesanan per bulan. Perhitungan ini belum memasukkan pajak, retur tak terduga, dan biaya akuisisi jika belum dimasukkan ke asumsi.

**Retention** dan **churn** harus didefinisikan menurut periode dan cohort. Pelanggan yang berhenti berlangganan tidak sama dengan pelanggan yang tidak bertransaksi dalam satu minggu. Gunakan definisi konsisten untuk membandingkan.

## 5. Omnichannel dan konsistensi janji
Model omnichannel menghubungkan kanal agar pelanggan tidak mengulang pekerjaan. Informasi harga dan stok, identitas pesanan, status pembayaran, pengambilan, retur, dan layanan perlu konsisten. Bila aplikasi menyatakan stok tersedia tetapi rak kosong, proposisi nilai justru rusak. Tetapkan sumber data utama, prosedur koreksi, dan pemilik proses.

## 6. Eksperimen model bisnis
Uji asumsi paling berisiko terlebih dahulu: apakah segmen benar-benar mengalami masalah, apakah solusi menyelesaikannya, apakah pelanggan bersedia membayar, dan apakah operasi dapat memenuhi janji dengan margin sehat. Eksperimen dapat berupa landing page, wawancara, pre-order terbatas, pop-up, atau pilot satu cabang. Tetapkan ukuran keberhasilan dan kondisi berhenti sebelum eksperimen dimulai.

## 7. Risiko dan tanggung jawab
Periksa ketergantungan pada satu pemasok, pemborosan kemasan, biaya pengiriman, privasi data, ketentuan pembatalan, dan akses pelanggan yang tidak nyaman memakai aplikasi. Hindari dark patterns seperti pembatalan langganan yang sengaja dipersulit. Harga, periode, manfaat, biaya tambahan, dan mekanisme pembatalan harus transparan.

## Workshop: kanvas dan eksperimen
Buat Business Model Canvas untuk layanan belanja kebutuhan rumah tangga. Tandai setiap blok sebagai fakta, asumsi, atau belum diketahui. Pilih tiga asumsi paling berisiko dan rancang eksperimen murah untuk mengujinya. Sertakan estimasi margin kontribusi dengan angka simulasi, sensitivitas terhadap biaya kirim, serta keputusan yang akan diambil berdasarkan hasil.

## Latihan dan pembahasan
1. Apa beda proposisi nilai dan slogan? **Pembahasan:** proposisi nilai menjelaskan segmen, kebutuhan, manfaat, dan pembeda yang dapat dibuktikan; slogan hanya ungkapan komunikasi.
2. Harga paket Rp250.000 dan seluruh biaya variabel Rp213.000. Hitung margin kontribusi. **Pembahasan:** Rp37.000 per pesanan.
3. Biaya tetap tambahan Rp7.400.000 dan margin kontribusi Rp37.000. Berapa pesanan impas? **Pembahasan:** 200 pesanan per bulan, dengan asumsi biaya dan margin stabil.
4. Mengapa pilot satu cabang perlu memantau stok dan pembatalan? **Pembahasan:** keduanya menguji apakah janji kanal dapat dipenuhi. Konversi tinggi tidak berarti model sehat bila pesanan batal atau stok tidak akurat.

## Referensi untuk pendalaman
Osterwalder, A. & Pigneur, Y. (2010). *Business Model Generation*. Wiley. Osterwalder, A. et al. (2014). *Value Proposition Design*. Wiley. Teece, D. J. (2010). Business Models, Business Strategy and Innovation. *Long Range Planning*, 43(2–3), 172–194.$c11$,
 learning_objectives = '["Menjelaskan penciptaan, penyampaian, dan penangkapan nilai dalam model bisnis ritel.","Menyusun sembilan blok Business Model Canvas dengan bukti dan asumsi yang jelas.","Menghitung margin kontribusi dan titik impas sederhana.","Merancang eksperimen untuk menguji proposisi nilai dan kelayakan operasi."]'::jsonb,
 key_terms = '["model bisnis","proposisi nilai","customer jobs","pain","gain","Business Model Canvas","margin kontribusi","unit economics","retention","churn"]'::jsonb,
 case_study = '{"title":"Layanan belanja berlangganan kebutuhan harian","brief":"Sebuah minimarket mempertimbangkan paket belanja bulanan untuk keluarga pekerja. Tim harus membuktikan kebutuhan pelanggan, kesediaan membayar, kemampuan pemenuhan, dan margin setelah biaya variabel.","discussion_questions":["Tentukan segmen dan pekerjaan pelanggan yang paling penting.","Isi sembilan blok Business Model Canvas dan tandai asumsi berisiko.","Hitung margin kontribusi dan titik impas dari data simulasi; uji sensitivitas biaya pengiriman."]}'::jsonb,
 exercises = '[{"type":"konsep","prompt":"Jelaskan perbedaan proposisi nilai dengan slogan promosi.","answer":"Proposisi nilai menyatakan segmen, kebutuhan, manfaat, dan pembeda yang dapat dibuktikan.","explanation":"Slogan adalah pesan ringkas; proposisi nilai harus didukung proses dan pengalaman yang konsisten."},{"type":"perhitungan","prompt":"Harga Rp250.000; HPP Rp190.000; picking Rp8.000; pembayaran Rp3.000; subsidi kirim Rp12.000. Hitung margin kontribusi.","answer":"Rp37.000 per pesanan.","explanation":"250.000 − 190.000 − 8.000 − 3.000 − 12.000 = 37.000."},{"type":"perhitungan","prompt":"Biaya tetap tambahan Rp7.400.000 per bulan dan margin kontribusi Rp37.000. Hitung titik impas pesanan.","answer":"200 pesanan per bulan.","explanation":"7.400.000 ÷ 37.000 = 200, dengan asumsi biaya dan margin stabil."},{"type":"eksperimen","prompt":"Pilih tiga asumsi paling berisiko pada layanan berlangganan dan rancang eksperimen murah.","answer":"Uji kebutuhan, kesediaan membayar, dan kemampuan memenuhi pesanan melalui wawancara, pre-order terbatas, dan pilot cabang.","explanation":"Eksperimen harus memiliki sampel, metrik, periode, ambang keputusan, dan perlindungan pelanggan."}]'::jsonb,
 simulation = '{"title":"Retail Business Model Canvas Lab","description":"Rancang layanan belanja berlangganan. Hubungkan kebutuhan pelanggan dengan kanal, aktivitas pemenuhan, sumber pendapatan, biaya, dan risiko. Uji margin kontribusi sebelum memilih model.","inputs":["Segmen dan customer job","Manfaat dan pembeda","Harga dan frekuensi","HPP serta biaya variabel","Biaya tetap dan kapasitas pemenuhan"],"outputs":["Business Model Canvas sembilan blok","Margin kontribusi per pesanan","Estimasi titik impas","Daftar asumsi dan eksperimen validasi"],"rules":["Pisahkan fakta dari hipotesis.","Gunakan biaya lengkap dan satuan yang konsisten.","Jangan scale-up sebelum operasi dan pengalaman pelanggan tervalidasi."]}'::jsonb,
 visualization = '{"kind":"dashboard","title":"Retail Business Model Canvas","caption":"Sembilan blok membentuk satu sistem. Perubahan segmen atau kanal harus ditelusuri dampaknya ke aktivitas, biaya, dan pendapatan.","sections":[{"label":"Pelanggan dan nilai","items":["Customer segments","Customer jobs, pains, gains","Value propositions yang dapat dibuktikan"]},{"label":"Penyampaian nilai","items":["Channels online dan toko","Customer relationships","Pengalaman dan layanan omnichannel"]},{"label":"Mesin operasi","items":["Key activities","Key resources","Key partnerships"]},{"label":"Penangkapan nilai","items":["Revenue streams","Cost structure","Margin kontribusi dan titik impas"]},{"label":"Validasi dan risiko","items":["Asumsi paling berisiko","Eksperimen dan ambang keputusan","Privasi, pembatalan, pemasok, dan limbah"]}]}'::jsonb,
 updated_at=now()
where document_id='092caecb-de1b-4ed6-b7fa-be2ed9343565' and chapter_number=11;

update public.retail_course_chapters
set
 content = $c12$# Bab 12 — Inovasi Teknologi dalam Operasi Ritel

## Capaian pembelajaran
Mahasiswa mampu:
1. Mengidentifikasi masalah operasi yang layak dibantu teknologi dan yang lebih tepat diperbaiki melalui SOP.
2. Membandingkan barcode, POS, RFID, sensor, aplikasi tugas, dan analitik sesuai kebutuhan proses.
3. Memetakan aliran data, integrasi, kontrol manusia, dan prosedur cadangan.
4. Merancang pilot teknologi dengan indikator akurasi, adopsi, ketersediaan sistem, dan biaya.

## 1. Teknologi mengikuti masalah proses
Teknologi bukan tujuan. Mulai dari gejala yang terukur: selisih stok, barang terlambat dipajang, transaksi salah, antrean, atau pesanan tidak terpenuhi. Petakan proses saat ini dan cari penyebab. Jika akar masalah adalah SOP penerimaan tidak jelas, membeli perangkat baru tidak otomatis menyelesaikannya. Perbaiki definisi, peran, dan disiplin proses sebelum atau bersamaan dengan digitalisasi.

Nilai teknologi dari kecocokan dengan volume, variasi SKU, kecepatan, akurasi, biaya, kemampuan staf, lingkungan toko, dan integrasi sistem. Solusi paling canggih belum tentu paling ekonomis untuk toko kecil.

## 2. Pilihan teknologi operasi
- **Barcode dan scanner:** identifikasi SKU cepat dan relatif terjangkau; memerlukan label terbaca, master data benar, serta disiplin scan.
- **POS terintegrasi:** menghubungkan transaksi, harga, promosi, pembayaran, dan pengurangan stok. Kontrol harga dan void harus memiliki otorisasi.
- **RFID:** membaca banyak tag tanpa line-of-sight langsung; biaya tag dan infrastruktur perlu dibandingkan dengan manfaat inventori.
- **Sensor/IoT:** memantau suhu chiller, energi, atau kondisi aset. Sensor perlu kalibrasi, konektivitas, dan prosedur respons alarm.
- **Task management digital:** membagikan tugas, tenggat, bukti penyelesaian, dan eskalasi. Hindari sekadar mengejar checklist tanpa verifikasi hasil.
- **Analitik permintaan:** membantu forecast dan replenishment, tetapi keputusan perlu mempertimbangkan promo, musim, lead time, dan judgement staf.

## 3. Aliran data dan titik kontrol
Contoh alur penerimaan barang: purchase order → barang datang → hitung fisik → scan SKU → cocokkan jumlah dan kondisi → catat selisih → persetujuan → stok diperbarui → barang dipajang. Setiap langkah memiliki aktor dan bukti. Jika jumlah fisik berbeda dari dokumen, sistem harus menahan finalisasi atau meminta otorisasi, bukan diam-diam menimpa data.

Data master SKU harus memiliki kode unik, satuan, barcode, kategori, pemasok, dan status aktif. Perubahan harga, diskon, retur, void, dan penyesuaian stok perlu jejak audit. Batasi hak akses sesuai peran dan lakukan rekonsiliasi fisik berkala.

## 4. Integrasi dan kontinuitas operasi
Sistem POS, inventori, pembelian, dan kanal online perlu menyepakati identitas SKU, satuan, lokasi, serta waktu pembaruan. Sinkronisasi yang terlambat dapat membuat kanal menjanjikan stok yang sebenarnya sudah habis. Tetapkan sumber data utama dan penanganan konflik.

Siapkan mode kerja saat jaringan atau perangkat gagal: prosedur transaksi offline yang sah, pencatatan bernomor, batas waktu sinkronisasi, dan rekonsiliasi setelah sistem pulih. Backup harus diuji melalui restore. Tentukan siapa yang boleh mengaktifkan mode darurat dan bagaimana mencegah transaksi ganda.

## 5. Memilih solusi dengan matriks keputusan
Nilai alternatif menurut akurasi yang dibutuhkan, volume, biaya total kepemilikan, waktu implementasi, integrasi, kemudahan penggunaan, risiko, dan dukungan vendor. Biaya total bukan hanya harga perangkat: masukkan label/tag, jaringan, lisensi, pelatihan, pemeliharaan, downtime, migrasi data, dan pergantian perangkat.

Gunakan pilot terbatas pada kategori atau cabang yang mewakili variasi operasi. Ukur baseline sebelum memasang solusi. Tetapkan kriteria go/no-go dan siapkan rollback. Libatkan kasir, pramuniaga, supervisor, admin stok, dan pelanggan yang terdampak.

## 6. Studi kasus: akurasi stok cabang
Cabang menemukan selisih stok pada kategori minuman. Pilihan intervensi meliputi scan saat penerimaan dan perpindahan, cycle counting terjadwal, perbaikan SOP, atau RFID untuk kategori bernilai tinggi. Tim harus mengidentifikasi titik kehilangan data, bukan langsung memilih alat. Uji pada beberapa SKU, bandingkan hasil hitung fisik, catat kepatuhan scan, waktu kerja, downtime, dan biaya.

## 7. Keamanan, privasi, dan adopsi
Gunakan akun individual, least privilege, MFA untuk akses penting, pembaruan perangkat, enkripsi sesuai kemampuan sistem, dan log perubahan. Jangan berbagi akun supervisor. Data pelanggan hanya dipakai untuk tujuan yang sah dan dibatasi. Latih staf dengan skenario nyata, sediakan panduan ringkas, kanal bantuan, dan prosedur koreksi kesalahan. Pantau beban kerja agar otomasi tidak sekadar memindahkan pekerjaan ke staf.

## Workshop: rancangan pilot teknologi
Buat peta proses sebelum dan sesudah, matriks opsi, aliran data, peran pengguna, kontrol pengecualian, rencana pelatihan, prosedur manual cadangan, baseline, target, dan risiko. Tulis keputusan go/no-go dengan bukti yang diperlukan.

## Latihan dan pembahasan
1. Selisih stok terjadi karena petugas tidak mencatat perpindahan antar rak. Apakah RFID selalu menjadi solusi pertama? **Pembahasan:** tidak. Perjelas SOP dan pencatatan perpindahan; pilih teknologi setelah kebutuhan akurasi, volume, dan biaya dianalisis.
2. Mengapa scan barcode yang berhasil tidak selalu berarti stok akurat? **Pembahasan:** master SKU, satuan, transaksi retur, penerimaan, dan perpindahan harus benar; scan hanya satu titik kontrol.
3. Sebutkan empat kontrol untuk POS. **Pembahasan:** akun individual, otorisasi void/discount, log audit, rekonsiliasi kas dan transaksi, serta review perubahan harga.
4. Apa yang harus dilakukan setelah sistem kembali dari downtime? **Pembahasan:** sinkronkan transaksi bernomor, deteksi duplikasi, rekonsiliasi stok/kas, dokumentasikan selisih, dan tutup mode darurat oleh petugas berwenang.

## Referensi untuk pendalaman
Levy, M., Weitz, B. A., & Grewal, D. (2019). *Retailing Management*. McGraw-Hill. Hübner, A., Holzapfel, A., & Kuhn, H. (2016). Operations Management in Retailing: From Distribution to Omnichannel Fulfillment. *International Journal of Retail & Distribution Management*. Chopra, S. (2019). *Supply Chain Management*. Pearson.$c12$,
 learning_objectives = '["Mendiagnosis masalah operasi sebelum memilih teknologi.","Membandingkan teknologi identifikasi, transaksi, sensor, dan analitik berdasarkan kebutuhan toko.","Merancang aliran data, integrasi, kontrol pengecualian, dan prosedur kontinuitas.","Menyusun pilot teknologi dengan baseline, KPI, guardrail, dan keputusan go/no-go."]'::jsonb,
 key_terms = '["barcode","POS","RFID","IoT","master data SKU","integrasi","cycle counting","least privilege","audit trail","downtime"]'::jsonb,
 case_study = '{"title":"Pemindaian untuk meningkatkan akurasi stok","brief":"Cabang mengalami selisih stok pada kategori minuman. Bandingkan perbaikan SOP, barcode scanning pada penerimaan/perpindahan, cycle counting, dan RFID untuk SKU terpilih.","discussion_questions":["Petakan titik proses tempat data stok dapat hilang atau salah.","Bandingkan biaya total, akurasi, integrasi, pelatihan, dan downtime setiap opsi.","Rancang pilot dan rekonsiliasi fisik sebelum serta sesudah implementasi."]}'::jsonb,
 exercises = '[{"type":"diagnosis","prompt":"Selisih stok terjadi karena perpindahan antar rak tidak dicatat. Apakah RFID solusi pertama?","answer":"Belum tentu; perbaiki SOP perpindahan dan kontrol pencatatan lebih dahulu, lalu nilai kebutuhan teknologi.","explanation":"Teknologi tidak menggantikan proses dan tanggung jawab yang belum jelas."},{"type":"konsep","prompt":"Mengapa barcode scan tidak otomatis menjamin akurasi stok?","answer":"Karena master data, satuan, retur, penerimaan, dan perpindahan juga harus benar.","explanation":"Barcode mengidentifikasi item; kualitas saldo bergantung pada seluruh transaksi dan rekonsiliasi."},{"type":"kontrol","prompt":"Sebutkan empat kontrol POS untuk mencegah penyalahgunaan.","answer":"Akun individual, otorisasi void/diskon, audit log, dan rekonsiliasi kas-transaksi.","explanation":"Kontrol preventif dan detektif harus saling melengkapi."},{"type":"kontinuitas","prompt":"Apa langkah setelah jaringan dan POS pulih dari downtime?","answer":"Sinkronkan transaksi bernomor, deteksi duplikasi, rekonsiliasi stok/kas, dokumentasikan selisih, lalu tutup mode darurat dengan persetujuan.","explanation":"Pemulihan teknis belum cukup tanpa rekonsiliasi transaksi dan saldo."}]'::jsonb,
 simulation = '{"title":"Retail Technology Selection & Pilot Lab","description":"Pilih teknologi untuk masalah akurasi stok. Petakan proses, bandingkan opsi, tetapkan kontrol, dan rancang pilot dengan fallback manual.","inputs":["Masalah dan titik proses","Jumlah SKU dan transaksi","Kebutuhan akurasi dan kecepatan","Biaya perangkat, lisensi, pelatihan, dan integrasi","Kesiapan jaringan dan staf"],"outputs":["Matriks pilihan teknologi","Peta aliran data dan kontrol","Rencana pilot dan baseline","Prosedur downtime dan rekonsiliasi"],"rules":["Perbaiki proses sebelum mengotomasi proses yang rusak.","Hitung total cost of ownership.","Sertakan kontrol manusia dan prosedur cadangan."]}'::jsonb,
 visualization = '{"kind":"process_flow","title":"Alur kontrol penerimaan dan pembaruan stok","caption":"Alur ini menunjukkan titik verifikasi, pengecualian, dan pembaruan saldo yang harus dapat ditelusuri.","nodes":[{"id":"po","label":"Purchase order dan data master SKU"},{"id":"receive","label":"Barang datang dan pemeriksaan fisik"},{"id":"scan","label":"Scan SKU dan hitung kuantitas"},{"id":"match","label":"Cocokkan dokumen, jumlah, dan kondisi"},{"id":"exception","label":"Tahan transaksi dan eskalasi selisih"},{"id":"approve","label":"Persetujuan petugas berwenang"},{"id":"update","label":"Perbarui saldo stok dan audit trail"},{"id":"shelf","label":"Pajang barang dan verifikasi rak"}],"edges":[{"from":"po","to":"receive"},{"from":"receive","to":"scan"},{"from":"scan","to":"match"},{"from":"match","to":"exception"},{"from":"exception","to":"approve"},{"from":"approve","to":"update"},{"from":"update","to":"shelf"}]}'::jsonb,
 updated_at=now()
where document_id='092caecb-de1b-4ed6-b7fa-be2ed9343565' and chapter_number=12;

-- Keep audit status unchanged; substantive review and rendered evidence are still required.
