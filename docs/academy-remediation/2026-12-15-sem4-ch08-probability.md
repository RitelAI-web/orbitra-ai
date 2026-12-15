# Semester 4 — Penulisan Ilmiah, Bab 8: Probabilitas dan Inferensi Statistik

## Perubahan langsung di Supabase

Row: `retail_course_chapters.id = 8d97ebe1-fabd-46d7-8910-bcca1740c785`.

Judul dipertahankan: **Probabilitas dan Inferensi Statistik**. Konten generik diganti dengan materi spesifik tentang ruang sampel, peluang bersyarat, independensi, binomial, parameter dan statistik, distribusi sampling, standard error, interval Wilson, perbedaan proporsi, sampling bias, dan clustering.

Hasil query setelah update:
- 7.695 karakter materi;
- 4 capaian pembelajaran;
- studi kasus stockout jam sibuk;
- 3 latihan dengan jawaban dan penjelasan;
- simulasi Sampling & Uncertainty Lab;
- visualisasi `dashboard` dengan empat bagian: rancang sampel, ringkas data, kuantifikasi ketidakpastian, dan tarik kesimpulan.

## Contoh hitung yang diajarkan

Sampel 100 pemeriksaan SKU-jam memiliki 12 stockout: p-hat = 0,12. Standard error pendekatan = sqrt(0,12 × 0,88 / 100) ≈ 0,0325. Interval Wilson 95% dihitung dengan z=1,96, center ≈ 0,151 dan half-width ≈ 0,064, sehingga interval sekitar 8,7%–21,5%. Materi menjelaskan interpretasi frequentist, keterbatasan asumsi, serta bahwa interval tidak mengoreksi bias sampling.

Kasus perbandingan jam sibuk dan non-sibuk memakai angka simulasi: 24/120 = 20% versus 18/180 = 10%. Materi menolak klaim kausal karena sampel terkonsentrasi pada cabang/promo tertentu.

## Verifikasi

Query write mengembalikan row yang sama dengan 7.695 karakter, 4 tujuan, 3 latihan, dan tipe visualisasi `dashboard`. Dashboard adalah salah satu tipe yang sudah mempunyai cabang renderer React di `LearningCenter.tsx`. Bukti browser screenshot belum tersedia; karena itu belum diklaim ter-render secara visual pada perangkat.

Audit status tidak diubah. Ini satu bab yang direvisi dalam run ini, bukan klaim seluruh mata kuliah atau 864 bab telah selesai.

## Batas reproduksibilitas

Perubahan isi diterapkan langsung melalui SQL pada database aktif. Pada run ini belum berhasil dibuatkan migration penuh yang mereproduksi seluruh teks bab; dokumentasi ini mencatat perubahan dan hasil verifikasi, bukan pengganti migration. Jangan menganggap file ini sebagai seed yang dapat memulihkan isi bab.
