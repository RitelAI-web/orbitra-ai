with topic as (
 select c.id,c.chapter_number,c.title,
 case c.chapter_number
 when 1 then 'Bedakan data vektor dan raster, lakukan overlay batas toko dengan jaringan jalan, lalu audit skala, CRS, resolusi, dan kesalahan topologi. Uji satu pertanyaan: wilayah mana yang belum terlayani dalam waktu akses 10 menit?'
 when 2 then 'Bangun katalog layer dengan pemilik, lisensi, tanggal akuisisi, skala, CRS, resolusi, metode pengumpulan, missingness, dan batas penggunaan. Tolak layer tanpa provenance atau izin pemakaian.'
 when 3 then 'Bandingkan geocoding alamat ke koordinat, normalisasi alamat, geocoding confidence, positional error, datum dan proyeksi. Validasi sampel terhadap titik lapangan; jangan mengukur jarak dalam derajat.'
 when 4 then 'Bentuk profil zona dari rumah tangga, kelompok umur, pekerjaan, komuter, pendapatan/pengeluaran yang tersedia secara sah. Gunakan denominator sebanding dan hindari menyimpulkan karakter individu dari rata-rata wilayah.'
 when 5 then 'Bandingkan radius Euclidean dengan isochrone jaringan, asal pelanggan aktual, sungai, tol, rel, dan pintu masuk. Pisahkan primary, secondary, serta fringe trade area berdasarkan proporsi kunjungan.'
 when 6 then 'Agregasikan transaksi ke grid atau hexagon, pilih ukuran sel dan bandwidth, bandingkan density per luas dan jumlah pelanggan aktif. Terapkan suppression untuk sel kecil agar rumah tangga tidak teridentifikasi.'
 when 7 then 'Klasifikasikan pesaing menurut format, kategori, jam buka, overlap assortment, harga, parkir, akses pejalan kaki, transit, dan hambatan masuk. Verifikasi daftar pesaing melalui observasi bertanggal.'
 when 8 then 'Rancang hitung traffic per arah dan interval waktu, pisahkan kendaraan lewat, pedestrian, kunjungan masuk, dwell time, dan transaksi. Kendalikan weekday/weekend, cuaca, event, serta akses berhenti.'
 when 9 then 'Bangun matriks origin-destination pada jaringan jalan dengan mode, turn restriction, peak/off-peak, dan waktu layanan. Bandingkan jarak lurus dengan waktu tempuh aktual serta rute logistik.'
 when 10 then 'Terapkan hard constraints lebih dahulu: zonasi, banjir, akses loading, luas minimum, dan batas sewa. Setelah lokasi layak, normalisasi skor berbobot dan uji perubahan ranking ketika bobot berubah.'
 when 11 then 'Estimasi omzet dari rumah tangga reachable, belanja kategori, capture share, frekuensi, basket size, ramp-up, dan margin kontribusi. Sajikan skenario low/base/high serta transaksi break-even.'
 when 12 then 'Hitung overlap catchment cabang eksisting dan kandidat, estimasi transfer sales, kapasitas jaringan, white space, dan biaya distribusi. Laporkan incremental network sales setelah cannibalization.'
 when 13 then 'Pilih choropleth untuk rate, proportional symbols untuk magnitude, dan heatmap untuk density. Tambahkan legenda, kelas, skala, sumber, tanggal, filter periode, denominator, dan caveat.'
 when 14 then 'Audit positional error, missingness, sampling bias, MAUP, ecological fallacy, temporal drift, dan risiko re-identification. Terapkan agregasi, suppression, least privilege, serta retensi terbatas.'
 when 15 then 'Gabungkan peta catchment, demografi, pesaing, akses, site visit, foto audit, biaya sewa, fit-out, loading, dan customer journey. Revisi skor bila bukti lapangan membantah model.'
 when 16 then 'Susun business case ekspansi dengan opsi lokasi, peta trade area, capex, forecast range, sensitivity, payback, pilot gate, PIC, timeline, dan KPI pascapembukaan 30/60/90 hari.'
 end as method
 from public.retail_course_chapters c
 join public.retail_knowledge_documents d on d.id=c.document_id
 where d.title='Semester 6 — Ritel, SIG dan Geodemografi'
), changed as (
 update public.retail_course_chapters c
 set content = regexp_replace(c.content,
   'Analisis spasial menggabungkan data lokasi, batas wilayah, jaringan jalan, fasilitas, demografi, dan perilaku untuk menjawab pertanyaan geografis\.[^\n]*',
   '', 'g')
   || E'\n\n## Metode inti khusus bab\n' || t.method
   || E'\n\n## Praktik keputusan ritel\nGunakan satu lokasi kandidat dan satu pembanding. Catat sumber, tanggal, unit analisis, CRS, skala, parameter, asumsi, dan keterbatasan. Buat keputusan yang dapat ditelusuri dari bukti; kedekatan pada peta bukan bukti kausalitas.'
   || E'\n\n## Pemeriksaan hasil\nSertakan tabel input-output, validasi sampel, satu skenario sensitivitas, risiko salah tafsir, serta alasan menerima atau menolak rekomendasi.',
 learning_objectives=jsonb_build_array(
   'Menjelaskan konsep dan pertanyaan keputusan yang khas pada '||t.title||'.',
   'Menerapkan metode berikut: '||t.method,
   'Mengevaluasi bukti, keterbatasan, dan rekomendasi untuk '||t.title||' dengan unit analisis dan indikator yang tepat.'
 ),
 visualization=jsonb_build_object(
   'type','process_flow',
   'title','Praktik spasial — '||t.title,
   'caption','Alur kerja dari pertanyaan operasional menuju keputusan berbasis bukti.',
   'steps',jsonb_build_array(
      'Rumuskan pertanyaan keputusan: '||t.title,
      'Pilih data dan periksa kualitas: '||t.method,
      'Analisis kandidat dan pembanding pada unit yang konsisten.',
      'Validasi hasil, dokumentasikan keterbatasan, lalu tetapkan rekomendasi dan KPI.'
   )
 ),
 updated_at=now()
 from topic t where c.id=t.id
 returning c.id
)
select count(*) as updated_chapters from changed;