-- Repair the 16-chapter Semester 3 Manajemen Operasi Ritel batch.
-- Keep semantic audit status unchanged; this migration only repairs instructional data.
update public.retail_course_chapters
set
 learning_objectives = case chapter_number
 when 1 then '["Membedakan proposisi nilai, proposisi layanan, dan model operasi toko.","Menyusun service blueprint yang memisahkan aktivitas pelanggan, frontstage, backstage, dan sistem pendukung.","Menetapkan ukuran layanan yang menguji janji kecepatan tanpa mengorbankan akurasi dan keselamatan."]'::jsonb
 when 2 then '["Menyiapkan data permintaan dengan menandai stock-out, promosi, hari libur, dan perubahan assortment.","Menghitung moving average dan weighted forecast dari data mingguan serta mengukur MAE atau MAPE secara tepat.","Menerjemahkan forecast menjadi kebutuhan kapasitas staf, ruang, dan replenishment dengan asumsi yang dinyatakan."]'::jsonb
 when 3 then '["Memetakan input, aktivitas, keputusan, output, pemilik, dan bukti dalam proses toko.","Menyusun SOP yang memiliki titik kontrol, kondisi pengecualian, dan jalur eskalasi.","Menguji rancangan proses melalui walkthrough dan mengukur kesalahan, waktu siklus, serta pekerjaan ulang."]'::jsonb
 when 4 then '["Membandingkan layout grid, racetrack, free-flow, dan hybrid berdasarkan misi belanja dan karakter kategori.","Membuat zoning serta customer-flow map yang menjaga aksesibilitas dan jalur evakuasi.","Mengevaluasi perubahan layout memakai waktu pencarian, kepadatan, conversion, dan penjualan per luas."]'::jsonb
 when 5 then '["Mengukur arrival rate, service rate, utilisasi kasir, dan variasi waktu layanan pada interval sibuk.","Membandingkan single-line dan multi-line serta menghitung kapasitas layanan pada skenario berbeda.","Merancang staffing trigger dan fallback checkout dengan indikator waktu tunggu, abandoned queue, dan kesalahan transaksi."]'::jsonb
 when 6 then '["Memeriksa kesesuaian purchase order, surat jalan, kuantitas, mutu, lot, dan tanggal kedaluwarsa.","Merancang zona inbound, karantina, penyimpanan, dan put-away dengan prinsip keselamatan serta FEFO/FIFO sesuai kategori.","Merekonsiliasi selisih penerimaan dan menyusun bukti untuk klaim pemasok sebelum stok dibukukan."]'::jsonb
 when 7 then '["Menghitung reorder point dari permintaan selama lead time dan safety stock dengan satuan yang konsisten.","Membedakan on-hand, available, display, reserved, dan in-transit stock untuk mendiagnosis shelf gap.","Membuat aturan replenishment display berdasarkan penjualan, minimum facing, jadwal tugas, dan pengecualian."]'::jsonb
 when 8 then '["Menerapkan ABC analysis dengan nilai pemakaian dan menambahkan faktor kritikalitas serta risiko kehilangan.","Menyusun kalender cycle count berbasis kelas risiko dan frekuensi transaksi.","Menyelidiki variance stok dengan jejak penerimaan, penjualan, transfer, retur, waste, dan adjustment yang disetujui."]'::jsonb
 when 9 then '["Menghitung supplier OTIF, fill rate, defect rate, dan lead-time variability dari data penerimaan.","Membandingkan pemasok dengan total landed cost dan risiko kontinuitas, bukan harga beli saja.","Menyusun scorecard, SLA, corrective action, dan mekanisme eskalasi pemasok."]'::jsonb
 when 10 then '["Membedakan quality assurance, quality control, dan tindakan korektif pada operasi toko.","Menyusun inspeksi berbasis risiko untuk produk, label harga, kebersihan, dan keamanan area.","Menjalankan containment dan traceability ketika ditemukan produk rusak atau berpotensi tidak aman."]'::jsonb
 when 11 then '["Mengubah pola transaksi, trafik, dan tugas rutin menjadi kebutuhan tenaga kerja per interval waktu.","Menghitung produktivitas tenaga kerja bersama indikator mutu layanan dan keselamatan.","Menyusun roster yang mencakup kompetensi kritis, waktu istirahat, serah terima, dan lonjakan beban kerja."]'::jsonb
 when 12 then '["Mengidentifikasi bahaya di area penjualan, kasir, gudang, receiving, dan fasilitas pendukung.","Menilai risiko dengan matriks kemungkinan-dampak serta memilih kontrol menurut hierarki pengendalian.","Membuat respons insiden, near-miss reporting, PIC, tenggat, dan verifikasi efektivitas kontrol."]'::jsonb
 when 13 then '["Membandingkan ship-from-store, click-and-collect, dan ship-from-warehouse berdasarkan stok dan janji layanan.","Merancang reservasi stok, picking, handover, proof of delivery, dan notifikasi pengecualian.","Menentukan disposition retur serta mengukur perfect order rate, cycle time, dan biaya reverse logistics."]'::jsonb
 when 14 then '["Mengidentifikasi waste pada aliran pelanggan, informasi, barang, dan pekerjaan staf tanpa menghapus kontrol wajib.","Membuat current-state dan future-state value stream map dengan waktu proses serta waktu tunggu.","Menjalankan eksperimen PDCA dengan baseline, hipotesis, guardrail, hasil, dan standardisasi."]'::jsonb
 when 15 then '["Mendefinisikan KPI operasi beserta formula, satuan, sumber data, frekuensi, pemilik, dan ambang eskalasi.","Membangun balanced dashboard yang menghubungkan ketersediaan, layanan, produktivitas, mutu, dan risiko.","Menafsirkan anomali KPI serta mengubahnya menjadi tindakan mingguan yang memiliki PIC dan tenggat."]'::jsonb
 when 16 then '["Menulis project charter peningkatan operasi dengan masalah, ruang lingkup, baseline, dan target yang dapat diuji.","Menyusun analisis akar sebab, opsi solusi, pilot, biaya, risiko, serta indikator pengaman.","Mengevaluasi hasil sebelum-sesudah dan mempresentasikan keputusan lanjut, revisi, atau penghentian proyek."]'::jsonb
 else learning_objectives end,
 case_study = jsonb_set(case_study,'{discussion_questions}',case chapter_number
 when 1 then '["Di titik mana janji layanan cepat gagal: antrean, pencarian barang, atau serah terima? Bukti apa yang membedakannya?","Bagaimana blueprint menunjukkan pekerjaan backstage yang tidak terlihat pelanggan?","KPI apa yang menguji kecepatan sekaligus akurasi dan aksesibilitas?"]'::jsonb
 when 2 then '["Bagaimana mengoreksi demand yang tersensor akibat stock-out sebelum membuat forecast?","Kapan moving average kalah dari weighted forecast pada pola musiman?","Bagaimana forecast diterjemahkan menjadi roster dan kapasitas receiving?"]'::jsonb
 when 3 then '["Input apa yang membuat data penerimaan harus diketik dua kali?","Kontrol mana yang mencegah barang salah masuk stok tanpa memperlambat proses?","Bagaimana menguji SOP baru pada satu shift sebelum diberlakukan luas?"]'::jsonb
 when 4 then '["Apa misi belanja dominan dan bagaimana layout memengaruhi rute pelanggan?","Bagaimana membuktikan signage baru mengurangi waktu pencarian?","Batas keselamatan dan aksesibilitas apa yang tidak boleh berubah?"]'::jsonb
 when 5 then '["Berapa arrival rate dan service rate pada interval puncak, bukan rata-rata harian?","Kapan membuka kasir tambahan dan siapa yang menjadi backup?","Bagaimana memastikan express lane tidak mendiskriminasi pelanggan yang membutuhkan bantuan?"]'::jsonb
 when 6 then '["Dokumen mana yang menjadi dasar menerima, menolak, atau mengarantina kiriman?","Bagaimana lot dan tanggal kedaluwarsa ditelusuri saat terjadi selisih?","Siapa menyetujui adjustment dan bagaimana bukti klaim dipertahankan?"]'::jsonb
 when 7 then '["Apakah stok tinggi benar-benar tersedia untuk dijual atau tertahan di gudang/reservasi?","Bagaimana menghitung buffer saat lead time pemasok berubah?","Apa trigger pengisian display yang realistis untuk setiap shift?"]'::jsonb
 when 8 then '["SKU mana yang perlu dihitung lebih sering karena nilai, risiko, atau volatilitasnya?","Bagaimana membedakan shrinkage dari kesalahan receiving dan transfer?","Kontrol apa yang mencegah petugas mengoreksi stok tanpa otorisasi?"]'::jsonb
 when 9 then '["Bagaimana keterlambatan dan kekurangan kiriman memengaruhi biaya total?","Bobot scorecard apa yang sesuai dengan kategori kritis?","Apa corrective action dan konsekuensi SLA yang dapat diverifikasi?"]'::jsonb
 when 10 then '["Apa tindakan containment pertama ketika satu lot produk rusak ditemukan?","Bagaimana menentukan cakupan pemeriksaan lot lain?","Indikator apa yang membuktikan tindakan korektif mencegah kejadian berulang?"]'::jsonb
 when 11 then '["Interval mana yang kekurangan kompetensi meski jumlah staf terlihat cukup?","Apa trade-off produktivitas dengan waktu tunggu dan kesalahan layanan?","Bagaimana roster menjaga istirahat dan pemerataan beban?"]'::jsonb
 when 12 then '["Siapa yang berpotensi terpapar dan bagaimana area diamankan segera?","Kontrol mana yang menghilangkan sumber bahaya dibanding sekadar mengingatkan?","Bagaimana efektivitas kontrol diperiksa setelah tindakan selesai?"]'::jsonb
 when 13 then '["Kapan stok harus direservasi agar pesanan toko dan online tidak oversell?","Bagaimana pelanggan diberi tahu saat picking gagal atau pickup terlambat?","Bagaimana kondisi barang menentukan refund, restock, refurbish, atau retur pemasok?"]'::jsonb
 when 14 then '["Waste mana yang dirasakan pelanggan dan mana yang hanya memindahkan beban ke pekerja?","Apa baseline yang membuat hasil pilot dapat dibandingkan?","Guardrail apa yang mencegah pengurangan waktu mengorbankan keselamatan?"]'::jsonb
 when 15 then '["KPI mana yang saling bertentangan dan perlu dibaca sebagai satu sistem?","Bagaimana menelusuri anomali dashboard sampai transaksi atau observasi sumber?","Tindakan siapa yang harus selesai sebelum review berikutnya?"]'::jsonb
 when 16 then '["Apa batas ruang lingkup agar proyek selesai dalam 60 hari?","Bagaimana membedakan dampak solusi dari perubahan trafik atau musim?","Kriteria apa yang membuat pilot diperluas, direvisi, atau dihentikan?"]'::jsonb
 else case_study->'discussion_questions' end),
 simulation = jsonb_set(simulation,'{title}',to_jsonb(case chapter_number
 when 1 then 'Service blueprint studio'
 when 2 then 'Demand forecast & capacity planner'
 when 3 then 'SOP process redesign lab'
 when 4 then 'Store layout & shopper flow lab'
 when 5 then 'Checkout queue capacity simulator'
 when 6 then 'Receiving and put-away control lab'
 when 7 then 'Shelf replenishment planner'
 when 8 then 'Cycle count variance investigation'
 when 9 then 'Supplier scorecard workshop'
 when 10 then 'Retail quality containment drill'
 when 11 then 'Workforce interval roster planner'
 when 12 then 'Operational risk control exercise'
 when 13 then 'Omnichannel order orchestration lab'
 when 14 then 'Lean PDCA experiment studio'
 when 15 then 'Store operations KPI review'
 when 16 then '60-day operations improvement capstone'
 else simulation->>'title' end)),
 visualization = jsonb_set(visualization,'{steps}',case chapter_number
 when 1 then '["Janji layanan dan segmen pelanggan","Frontstage: cari produk, bertanya, antre, membayar","Backstage: stok, tenaga kerja, POS, replenishment","Bukti layanan dan KPI: waktu, akurasi, keluhan"]'::jsonb
 when 2 then '["Bersihkan data penjualan dan tandai stock-out","Pisahkan pola dasar, musim, promosi, dan kalender","Hitung baseline forecast dan error","Terjemahkan forecast ke kapasitas staf dan stok"]'::jsonb
 when 3 then '["Tetapkan pelanggan proses dan batas SOP","Petakan input, aktivitas, keputusan, dan handoff","Pasang kontrol, bukti, dan jalur pengecualian","Walkthrough, ukur error, revisi, dan setujui"]'::jsonb
 when 4 then '["Tentukan misi belanja dan kategori tujuan","Zoning: kebutuhan harian, fresh, promo, layanan","Uji rute, signage, aksesibilitas, dan evakuasi","Bandingkan waktu pencarian dan hasil penjualan"]'::jsonb
 when 5 then '["Ukur kedatangan pelanggan per interval","Ukur waktu layanan dan kapasitas kasir","Uji skenario kasir aktif dan antrean tunggal","Terapkan trigger backup dan pantau guardrail"]'::jsonb
 when 6 then '["Cocokkan PO, surat jalan, dan jadwal kirim","Hitung serta inspeksi mutu, lot, dan expiry","Pisahkan selisih ke area karantina","Put-away, bukti penerimaan, dan rekonsiliasi"]'::jsonb
 when 7 then '["Baca demand, lead time, dan safety stock","Periksa on-hand, reserved, transit, dan display","Hitung reorder point dan kebutuhan pengisian","Eksekusi replenishment dan cek shelf availability"]'::jsonb
 when 8 then '["Klasifikasikan SKU menurut nilai dan risiko","Jadwalkan cycle count berbasis prioritas","Hitung variance fisik terhadap catatan sistem","Telusuri penyebab dan setujui koreksi berbukti"]'::jsonb
 when 9 then '["Kumpulkan data OTIF, fill rate, defect, dan lead time","Hitung total landed cost dan risiko pasokan","Nilai pemasok dengan scorecard berbobot","Sepakati SLA, corrective action, dan review"]'::jsonb
 when 10 then '["Deteksi ketidaksesuaian produk atau layanan","Containment: tahan lot dan lindungi pelanggan","Telusuri sumber, cakupan, dan bukti inspeksi","Corrective action dan verifikasi efektivitas"]'::jsonb
 when 11 then '["Ukur trafik, transaksi, dan beban tugas per interval","Petakan kompetensi minimum setiap shift","Susun roster dan backup pada jam puncak","Uji produktivitas bersama mutu dan kesejahteraan"]'::jsonb
 when 12 then '["Identifikasi bahaya dan pihak yang terpapar","Nilai kemungkinan, dampak, dan tingkat risiko","Pilih eliminasi hingga APD sesuai hierarki","Tetapkan PIC, tenggat, pelaporan, dan verifikasi"]'::jsonb
 when 13 then '["Terima order dan validasi ketersediaan lintas kanal","Reservasi stok dan rilis picking task","Packing, pickup atau dispatch, lalu konfirmasi","Kelola gagal kirim, retur, refund, dan disposition"]'::jsonb
 when 14 then '["Gambarkan current-state dan waktu tunggu","Identifikasi waste serta dampak ke pelanggan/pekerja","Uji perubahan kecil dengan baseline dan guardrail","Evaluasi PDCA dan standardisasi hasil yang aman"]'::jsonb
 when 15 then '["Definisikan KPI, formula, sumber, dan pemilik","Gabungkan indikator stok, layanan, mutu, dan tenaga kerja","Telusuri anomali ke bukti transaksi atau observasi","Tetapkan tindakan, PIC, tenggat, dan review"]'::jsonb
 when 16 then '["Pilih masalah dan susun project charter","Bangun baseline dan uji akar penyebab","Jalankan pilot dengan biaya dan guardrail","Evaluasi dampak, putuskan scale/revise/stop"]'::jsonb
 else visualization->'steps' end),
 updated_at = now()
where document_id='d67253ad-83c4-49e0-8aac-a74fc46c3918'
and chapter_number between 1 and 16;

update public.retail_course_chapters
set content = content || E'\n\n## Studio penerapan khusus bab\nGunakan data latihan yang diberi label simulasi, bukan angka seolah-olah berasal dari cabang nyata. Susun lembar keputusan dengan kolom: kondisi awal, bukti yang tersedia, asumsi, metode, hasil, risiko, pemilik tindakan, tenggat, dan ukuran verifikasi. Bandingkan kondisi sebelum dan sesudah uji coba pada periode serta kelompok yang sebanding. Jika data tidak cukup, nyatakan keterbatasannya dan tentukan pengukuran tambahan sebelum mengambil keputusan.\n\n## Rubrik artefak praktik\nNilai artefak berdasarkan ketepatan konsep (25%), keterlacakan data dan perhitungan (25%), kelayakan tindakan operasional (20%), pengendalian risiko dan dampak pelanggan/pekerja (15%), serta kejelasan PIC, tenggat, dan evaluasi (15%). Nilai penuh mensyaratkan satuan konsisten, asumsi terbuka, bukti dapat diperiksa, dan indikator pengaman tidak diabaikan.\n'
where document_id='d67253ad-83c4-49e0-8aac-a74fc46c3918'
and chapter_number between 1 and 16;
