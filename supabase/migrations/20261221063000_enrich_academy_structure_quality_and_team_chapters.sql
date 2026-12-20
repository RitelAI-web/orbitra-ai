UPDATE public.retail_course_chapters AS c
SET content =
  left(c.content, strpos(c.content, '## Pendalaman lanjutan: keputusan profesional pada topik ini') - 1)
  || '## ' || v.heading || chr(10) || chr(10) || v.body || chr(10)
FROM (VALUES
(
 'bb275099-eec8-402c-9551-953d6a2c989f'::uuid,
 'RACI, pemisahan tugas, dan desain lintas cabang',
 'Turunkan proses penerimaan barang menjadi keputusan yang memiliki satu pemilik akuntabilitas. Buat RACI terpisah untuk pemesanan, persetujuan, penerimaan fisik, pencatatan, penyimpanan, dan pembayaran; jangan memberi dua pihak status Accountable pada keputusan yang sama tanpa aturan eskalasi. Uji matriks pada toko tunggal dan jaringan lima cabang, lalu tandai aktivitas yang perlu distandardisasi pusat dan aktivitas yang harus menyesuaikan kondisi lokal. Buat kontrol pemisahan tugas: pembuat purchase order tidak menjadi satu-satunya pemeriksa barang dan penyetuju pembayaran. Ukur waktu penyelesaian, persentase serah-terima lengkap, selisih penerimaan, transaksi tanpa otorisasi, serta keputusan yang tertunda karena hak keputusan tidak jelas.'
),
(
 '0bc1008e-5fb3-4b5c-a28e-152df2a8a334'::uuid,
 'Quality assurance, traceability, dan tindakan korektif',
 'Saat ada laporan produk rusak, hentikan penjualan unit dan lot terkait sesuai SOP, beri identitas karantina, catat SKU/batch/tanggal/lokasi, lalu telusuri transaksi penerimaan dan distribusi. Bedakan containment segera dari analisis akar penyebab dan tindakan pencegahan. Gunakan checklist inspeksi yang menyebut kriteria lulus/gagal, metode sampling, alat, petugas, bukti foto bila diizinkan, dan pihak yang berwenang melepas karantina. Untuk setiap temuan, buat CAPA berisi masalah terukur, penyebab yang diuji, tindakan, pemilik, tenggat, serta verifikasi efektivitas. Pantau defect rate, keluhan per seribu transaksi, waktu penahanan, pengulangan temuan, dan persentase tindakan korektif yang terbukti efektif; jangan menyimpulkan aman hanya karena keluhan berhenti.'
),
(
 'eb8671bc-d0b8-4e9f-a312-4f7607e9983e'::uuid,
 'Kontrak tim, coaching, dan budaya kerja usaha',
 'Susun team charter untuk usaha ritel yang sedang tumbuh: tujuan bersama, perilaku layanan, standar keselamatan, cara berbagi informasi, hak mengambil keputusan, dan jalur penyelesaian konflik. Hubungkan setiap peran dengan hasil kerja, kompetensi minimum, indikator yang dapat dikendalikan, serta dukungan yang disediakan pendiri. Buat ritme one-on-one dan review tim yang membahas bukti kerja, hambatan proses, kebutuhan pelatihan, dan komitmen tindak lanjut; hindari evaluasi yang hanya memakai omzet sehingga mendorong tekanan penjualan atau manipulasi. Dalam simulasi konflik jadwal, kekurangan stok, atau komplain, latih umpan balik berbasis perilaku dan dampak, bukan serangan pribadi. Ukur kejelasan peran, penyelesaian komitmen, kesiapan pengganti untuk tugas kritis, retensi, serta rasa aman menyampaikan masalah.'
)
) AS v(id,heading,body)
WHERE c.id=v.id
  AND strpos(c.content, '## Pendalaman lanjutan: keputusan profesional pada topik ini') > 0;
