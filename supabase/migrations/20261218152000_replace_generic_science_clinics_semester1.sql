-- Replace the repeated generic application clinic in all 16 Semester 1 Natural Science chapters.
-- Keep the authored core lesson, case study, exercises, simulation, visualization and audit fields.
with studio(chapter_number, body) as (
 values
 (1, $s$## Field investigation: observasi yang dapat direplikasi

**Skenario:** dua petugas memberi kesimpulan berbeda tentang kondisi area penerimaan. Satu menyebut “kotor”; petugas lain menyatakan “masih layak”. Ubah kesan tersebut menjadi variabel yang dapat diamati: lokasi, luas area, jenis residu yang terlihat, waktu sejak pembersihan, kondisi pencahayaan, dan checklist SOP yang berlaku.

**Praktik:** tulis protokol sebelum turun ke area. Lakukan dua pengamatan independen pada titik dan waktu yang sama, bandingkan perbedaan pencatatan, lalu revisi definisi operasional agar dua pengamat mengukur hal yang sama.

**Output dan pembahasan:** protokol, data mentah bertimestamp, daftar bias, serta kesimpulan terbatas. Jika hasil berbeda, jangan merata-ratakan label subjektif; telusuri definisi, metode, dan kondisi pengamatan.$s$),
 (2, $s$## Lab karakteristik bahan dan keputusan penerimaan

**Skenario:** tiga produk datang: botol minuman dengan segel utuh, kemasan makanan dengan kebocoran, dan perangkat elektronik dengan penyok pada sudut karton. Buat matriks yang memisahkan sifat produk, fungsi kemasan, bukti kerusakan, dan risiko yang mungkin timbul.

**Praktik:** gunakan label, spesifikasi pemasok, foto penerimaan, dan dokumen lot. Jangan membuka pangan atau bahan kimia dan jangan melakukan uji destruktif. Tentukan status simulasi: diterima, ditahan untuk pemeriksaan, atau ditolak sesuai otoritas dan SOP.

**Pembahasan:** tampilan luar bukan bukti lengkap keamanan atau fungsi. Keputusan harus mengacu pada spesifikasi kategori, kondisi segel, ketertelusuran lot, dan pemeriksaan petugas berwenang. Serahkan matriks sifat-kriteria-bukti dan alasan disposisi.$s$),
 (3, $s$## Eksperimen meja: kestabilan suhu dan beban chiller

**Skenario:** log simulasi menunjukkan suhu berbeda antara rak atas, tengah, dan dekat pintu setelah periode pintu sering dibuka. Jangan menganggap satu pembacaan mewakili seluruh unit.

**Praktik:** plot pembacaan menurut lokasi dan waktu; tandai pembukaan pintu, waktu pemulihan, beban rak, serta kondisi sensor. Bandingkan hanya dengan batas produk dan prosedur yang sudah diverifikasi. Susun urutan pemeriksaan: sensor, penempatan, aliran udara, gasket, beban, lalu teknisi berwenang.

**Pembahasan:** perubahan bersamaan tidak membuktikan penyebab tunggal. Pisahkan korelasi dari bukti mekanisme. Output berupa peta titik ukur, grafik waktu-lokasi, log kejadian, dan tindakan eskalasi; jangan membuat ambang suhu universal.$s$),
 (4, $s$## Cold-chain decision drill: keamanan pangan dan rantai dingin

**Skenario:** satu tote produk dingin tertinggal di area staging; waktu paparan tidak tercatat lengkap dan sebagian data suhu hilang.

**Praktik:** identifikasi lot, jenis produk, label penyimpanan, waktu penerimaan, riwayat perpindahan, catatan suhu, serta prosedur deviasi. Simulasikan keputusan menahan lot, memisahkan dari stok jual, memberi label status, dan menghubungi penanggung jawab keamanan pangan.

**Pembahasan:** jangan menyatakan produk aman hanya karena tampak normal atau karena satu suhu terakhir sesuai. Keputusan rilis memerlukan bukti paparan dan ketentuan produk yang relevan. Output: timeline lot, missing-data register, hold tag, dan rekomendasi eskalasi.$s$),
 (5, $s$## Kontrol kontaminasi: pemetaan jalur dan titik kendali

**Skenario:** kemasan bahan pangan mentah bocor di troli yang juga membawa barang siap konsumsi.

**Praktik:** gambar jalur perpindahan dari penerimaan ke penyimpanan dan rak. Tandai kontak langsung/tidak langsung, permukaan bersama, alat, tangan, dan titik pemisahan. Buat urutan isolasi area, pemisahan produk terdampak, pembersihan sesuai SOP, dokumentasi lot, dan verifikasi sebelum area digunakan kembali.

**Pembahasan:** risiko kontaminasi ditentukan jalur dan jenis bahaya; tidak semua kontaminasi terlihat. Jangan melakukan kultur mikroba atau uji pangan tanpa fasilitas dan prosedur yang sah. Serahkan peta alir, daftar titik kendali, serta bukti verifikasi pembersihan.$s$),
 (6, $s$## Sanitasi area: pemilihan metode dan verifikasi

**Skenario:** meja persiapan dibersihkan, tetapi catatan konsentrasi larutan, waktu kontak, dan petugas tidak tersedia.

**Praktik:** cocokkan bahan pembersih dengan label dan SDS, periksa kompatibilitas permukaan, alat pelindung, urutan pembersihan, pengenceran yang ditetapkan produsen, serta waktu kontak. Rancang checklist sebelum-selama-sesudah dan metode verifikasi yang memang ditetapkan SOP.

**Pembahasan:** “sudah disemprot” tidak membuktikan sanitasi efektif. Jangan mencampur bahan kimia atau membuat dosis sendiri. Output: matriks permukaan-metode, checklist, catatan pelaksanaan, dan temuan yang perlu diulang.$s$),
 (7, $s$## Audit higiene personal dan kesiapan kerja

**Skenario:** petugas akan menangani produk terbuka setelah berpindah dari tugas membersihkan area.

**Praktik:** susun urutan cuci tangan, pergantian sarung tangan bila diwajibkan, pakaian kerja, penanganan luka, kondisi sakit, dan larangan kontak silang sesuai SOP. Buat observasi perilaku yang tidak merekam data kesehatan pribadi yang tidak diperlukan.

**Pembahasan:** sarung tangan bukan pengganti cuci tangan dan dapat menjadi sumber perpindahan kontaminan bila digunakan lintas tugas. Output: alur transisi tugas, checklist observasi, rencana coaching, serta batas privasi pencatatan.$s$),
 (8, $s$## Risk walk: hama, bahan berisiko, dan pencegahan

**Skenario:** ditemukan jejak hama dekat area penyimpanan dan satu kemasan pest-control tanpa label yang jelas.

**Praktik:** petakan bukti tanpa menyentuh atau memindahkan bahan. Tandai akses masuk, sumber pangan/air, celah bangunan, lokasi temuan, dan produk yang mungkin terdampak. Periksa SDS serta identitas bahan melalui petugas berwenang; amankan area sesuai prosedur.

**Pembahasan:** jangan mengidentifikasi bahan dari warna atau bau dan jangan melakukan aplikasi pestisida sendiri. Output: peta temuan, matriks risiko, daftar bukti, tiket pengendalian hama, dan eskalasi fasilitas/K3.$s$),
 (9, $s$## Waste-flow lab: pemilahan dan ketertelusuran limbah

**Skenario:** kardus bersih, kemasan terkontaminasi, sisa pangan, dan baterai bekas tercampur di satu titik.

**Praktik:** petakan asal, karakteristik, wadah, label, penanggung jawab, frekuensi pengangkutan, dan tujuan akhir setiap aliran. Bedakan limbah umum dengan kategori yang memerlukan penanganan khusus berdasarkan aturan lokal dan prosedur perusahaan.

**Pembahasan:** pemilahan di sumber mengurangi kontaminasi silang dan memungkinkan pencatatan volume. Jangan menyimpulkan limbah berbahaya hanya dari bentuk; verifikasi klasifikasi resmi. Output: diagram aliran limbah, instruksi area, log berat/volume, dan bukti serah terima.$s$),
 (10, $s$## Energy-water baseline: cari pemborosan tanpa mengganggu layanan

**Skenario:** konsumsi energi meningkat, sementara jam operasi dan volume penjualan juga berubah.

**Praktik:** susun data meter per periode, jam operasi, luas area, cuaca atau faktor relevan yang tersedia, dan aktivitas peralatan. Bandingkan periode sepadan; hitung intensitas penggunaan dengan denominator yang dijelaskan. Periksa kebocoran air dan jadwal perawatan melalui tim fasilitas.

**Pembahasan:** total konsumsi saja tidak cukup untuk menyimpulkan efisiensi jika skala operasi berubah. Jangan mengutak-atik panel listrik atau instalasi. Output: baseline, grafik tren, daftar hipotesis, dan usulan pilot dengan indikator sebelum-sesudah.$s$),
 (11, $s$## Safety case: pengendalian paparan bahan berisiko

**Skenario:** botol pembersih berpindah ke rak tanpa label yang terbaca dan pekerja tidak menemukan SDS.

**Praktik:** hentikan penggunaan, batasi akses, identifikasi produk melalui pemasok/petugas K3, cari SDS versi resmi, dan tentukan penyimpanan serta APD berdasarkan dokumen. Simulasikan pelaporan near-miss dan pemeriksaan kelengkapan label.

**Pembahasan:** jangan menebak komposisi, mencampur bahan, atau memberi instruksi penanganan berdasarkan aroma. Jika ada paparan, ikuti prosedur darurat dan layanan medis yang berlaku. Output: incident card, SDS retrieval log, kontrol akses, dan daftar tindakan korektif.$s$),
 (12, $s$## Traceability lab: dari label ke lot dan pelanggan

**Skenario:** ada perubahan label pemasok untuk satu SKU, tetapi master data toko masih menampilkan informasi versi lama.

**Praktik:** hubungkan SKU, GTIN bila tersedia, lot/batch, tanggal penerimaan, versi label, master data, lokasi stok, dan kanal penjualan. Simulasikan penahanan perubahan sampai verifikasi, koreksi data, serta penelusuran transaksi terdampak.

**Pembahasan:** ketertelusuran harus menghubungkan identitas produk fisik dan data digital. Jangan mengubah label atau klaim tanpa persetujuan pemilik regulasi/kategori. Output: lineage map, change log, daftar kanal terdampak, dan checklist persetujuan.$s$),
 (13, $s$## Storage audit: evaluasi kondisi dan pola penyimpangan

**Skenario:** audit menemukan variasi suhu dan kelembapan antar zona gudang serta produk yang disimpan di luar lokasi yang ditetapkan.

**Praktik:** buat denah zona, petakan titik ukur, kategori barang, sensor, waktu pencatatan, kapasitas, jarak dari sumber panas/air, dan status kalibrasi. Kelompokkan deviasi berdasarkan lokasi dan durasi; jangan menyamakan semua kategori produk.

**Pembahasan:** kondisi penyimpanan harus dibandingkan dengan spesifikasi masing-masing kategori. Output: heatmap lokasi, daftar deviasi terverifikasi, prioritas inspeksi, PIC, dan jadwal pengukuran ulang.$s$),
 (14, $s$## Incident investigation: perubahan mutu produk

**Skenario:** beberapa produk dingin berubah kondisi; satu log suhu hilang dan terdapat pergantian shift di tengah periode.

**Praktik:** bangun kronologi dari penerimaan, penempatan, pembacaan alat, pembukaan pintu, perpindahan stok, pergantian petugas, hingga penemuan. Pisahkan fakta, kesaksian, data hilang, dan hipotesis. Susun tindakan pengamanan sebelum analisis akar penyebab.

**Pembahasan:** satu data hilang tidak boleh diisi dengan perkiraan. Uji hipotesis melalui bukti tambahan dan pemeriksaan alat; tetapkan siapa yang berwenang memutuskan disposisi produk. Output: timeline, fishbone hipotesis, evidence gap, dan action register.$s$),
 (15, $s$## Measurement practicum: validasi alat dan ketidakpastian

**Skenario:** dua termometer simulasi menunjukkan hasil berbeda pada titik yang sama.

**Praktik:** periksa identitas alat, rentang kerja, resolusi, status kalibrasi, waktu stabilisasi, posisi probe, dan metode pembacaan. Ulangi pengukuran sesuai prosedur, simpan data mentah, hitung selisih antar alat, dan jelaskan ketidakpastian tanpa menghapus pencilan.

**Pembahasan:** alat yang menampilkan angka lebih presisi belum tentu lebih akurat. Jangan mengubah hasil agar sesuai batas; minta verifikasi atau alat rujukan. Output: lembar kalibrasi/verifikasi, tabel ulangan, grafik perbandingan, dan keputusan kelayakan alat.$s$),
 (16, $s$## Sustainability capstone: rencana lingkungan cabang 90 hari

**Skenario:** cabang ingin mengurangi limbah kemasan, konsumsi energi, dan penggunaan air, tetapi anggaran serta dukungan pemasok terbatas.

**Praktik:** tetapkan baseline terverifikasi, pilih maksimal tiga prioritas, hitung kebutuhan sumber daya, petakan risiko perpindahan dampak, dan buat roadmap 30-60-90 hari. Setiap inisiatif harus memiliki pemilik, biaya, indikator, sumber data, serta metode validasi klaim.

**Pembahasan:** jangan mengklaim penghematan tanpa baseline pembanding dan jangan mengganti kemasan jika keamanan atau ketertelusuran menurun. Output: business case, KPI dashboard, stakeholder map, jadwal pilot, dan review pascaimplementasi.$s$)
)
update public.retail_course_chapters c
set content = left(c.content, strpos(c.content, '## Klinik penerapan:') - 1)
              || E'\n\n' || studio.body || E'\n',
    updated_at = now()
from public.retail_knowledge_documents d, studio
where c.document_id=d.id and d.title='Semester 1 — Ilmu Kealaman Dasar'
  and c.chapter_number=studio.chapter_number
  and strpos(c.content, '## Klinik penerapan:') > 0;
