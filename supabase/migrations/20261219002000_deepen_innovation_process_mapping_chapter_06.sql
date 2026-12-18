update public.retail_course_chapters set content='# Bab 6 — Pemetaan Proses dan Titik Hambatan Operasional

## Capaian pembelajaran
Setelah menyelesaikan bab ini, mahasiswa mampu:
1. Menetapkan batas proses, pelanggan proses, pemilik, input, dan output yang terukur.
2. Menggambar current-state map dengan aktor, keputusan, antrean, handoff, rework, serta kontrol.
3. Menghitung processing time, waiting time, lead time, throughput, dan utilisasi secara konsisten.
4. Menentukan bottleneck berdasarkan data beberapa periode dan merancang future-state pilot dengan guardrail.

## 1. Proses sebagai aliran nilai
Proses ritel adalah rangkaian aktivitas lintas peran yang mengubah kebutuhan menjadi hasil yang diterima pelanggan. Contoh replenishment tidak berhenti ketika barang dipindahkan dari gudang. Proses baru selesai ketika barang yang benar tersedia di rak, label dan harga cocok, serta perubahan stok tercatat. Definisi output seperti ini mencegah tim mengejar kecepatan pemindahan tetapi mengabaikan akurasi dan ketersediaan.

Sebelum memetakan, tulis pemicu, titik akhir, pelanggan proses, pemilik, dan pengecualian. Untuk penerimaan barang: pemicu adalah kendaraan tiba dengan dokumen; output adalah barang diterima atau ditolak dengan alasan, kuantitas tercatat, dan lokasi penyimpanan ditetapkan. Pelanggan proses berikutnya adalah pengelola stok dan tim replenishment.

## 2. Current-state map dan swimlane
Gunakan flowchart untuk urutan aktivitas dan swimlane untuk memperlihatkan siapa melakukan apa. Minimal catat: aktor, aktivitas, keputusan, dokumen/sistem, waktu mulai-selesai, antrean, perpindahan fisik, rework, serta bukti kontrol. Tandai handoff secara eksplisit: siapa menyerahkan apa kepada siapa, melalui media apa, dan bagaimana penerima mengonfirmasi.

Peta kondisi aktual harus menggambarkan praktik yang benar-benar diamati, bukan SOP ideal. Lakukan observasi pada jam sepi dan jam sibuk serta lebih dari satu shift. Catat pengecualian seperti barcode tidak terbaca, dokumen pemasok berbeda dengan fisik, stok sistem belum diperbarui, atau petugas kunci sedang tidak tersedia.

## 3. Ukuran waktu dan kapasitas
Processing time adalah waktu kerja aktif pada suatu tahap. Waiting time adalah waktu pekerjaan menunggu sebelum diproses atau diteruskan. Lead time adalah selang dari pemicu sampai output tersedia, sehingga mencakup kerja aktif dan jeda. Cycle time menyatakan interval penyelesaian unit pada aliran yang berulang; jelaskan definisi yang dipakai agar perbandingan tidak rancu.

Contoh: pemeriksaan 60 karton memerlukan 30 menit, input 45 menit, pemindahan 20 menit, dan pengisian rak 55 menit. Kerja aktif = 30 + 45 + 20 + 55 = 150 menit. Jika antrean sebelum input 40 menit dan sebelum pengisian 35 menit, lead time = 225 menit. Angka tersebut menunjukkan 75 menit waktu tunggu, tetapi belum menjelaskan penyebabnya. Ulangi pengukuran dan catat volume serta jumlah petugas.

Throughput adalah jumlah unit yang selesai per satuan waktu. Jika satu tahap hanya mampu menyelesaikan 12 karton/jam sementara pasokan ke tahap itu 20 karton/jam, antrean berpotensi bertambah. Kapasitas teoritis tidak sama dengan kapasitas aktual karena istirahat, variasi barang, gangguan sistem, dan pemeriksaan wajib.

## 4. Menemukan bottleneck dengan bukti
Bottleneck adalah kendala yang membatasi keluaran keseluruhan. Tahap dengan durasi terlama belum tentu bottleneck bila dikerjakan paralel atau memiliki kapasitas longgar. Periksa throughput tiap tahap, antrean yang terus tumbuh, utilisasi, frekuensi rework, variasi antarshift, serta ketergantungan pada satu orang atau perangkat.

Pisahkan fakta dan dugaan. Fakta: 18 dari 60 karton menunggu input selama lebih dari 30 menit pada dua shift. Dugaan: hanya satu terminal tersedia. Uji dugaan dengan memeriksa log perangkat dan roster. Jangan menyalahkan pekerja sebelum hambatan sistem, tata letak, prioritas, dan pembagian kerja diperiksa.

## 5. Merancang future-state tanpa melemahkan kontrol
Pilih satu hambatan yang didukung data. Tetapkan baseline, perubahan terbatas, pemilik, periode uji, ukuran hasil, dan guardrail. Contoh: menyiapkan daftar penerimaan sebelum kendaraan tiba dapat mengurangi waktu input; kontrol pencocokan SKU, jumlah fisik, kondisi, dan otorisasi selisih tetap wajib.

Rumus sederhana yang relevan:
- Lead time = total processing time + total waiting time pada alur serial.
- Throughput = unit selesai / durasi pengamatan.
- Utilisasi tahap = waktu sibuk / waktu tersedia × 100%.
Gunakan satuan yang konsisten dan jangan menjumlahkan durasi aktivitas paralel seolah-olah serial.

## 6. Praktik lapangan
Amati satu proses dari barang datang sampai produk siap dijual. Catat minimal lima timestamp, aktor, volume, antrean, keputusan, dan pengecualian. Buat peta current-state, tandai satu bottleneck yang didukung data, lalu gambarkan future-state. Minta supervisor memeriksa apakah perubahan mempertahankan pemisahan tugas dan kontrol penerimaan.

## Studi kasus
Minimarket menerima 60 karton pada awal shift. Pemasok menyerahkan surat jalan; petugas receiving menghitung fisik; admin memasukkan hasil ke sistem; gudang memindahkan barang; pramuniaga mengisi rak. Pada tiga pengamatan, antrean muncul sebelum input stok dan sebelum replenishment. Sebagian label karton tidak sesuai SKU sehingga terjadi pemeriksaan ulang. Manajer mengusulkan melewati pemeriksaan fisik agar rak lebih cepat terisi.

Analisis harus memisahkan antrean karena kapasitas, kesalahan label, dan keterlambatan informasi. Usulkan pilot yang mengurangi waktu tunggu tanpa menghilangkan pencocokan dokumen-fisik maupun verifikasi SKU.

## Latihan dan pembahasan
1. **Hitung lead time.** Kerja aktif empat tahap adalah 30, 45, 20, dan 55 menit; antrean 40 dan 35 menit. Berapa lead time serialnya?  
   **Jawaban:** 225 menit. Kerja aktif 150 menit ditambah waktu tunggu 75 menit. Angka ini hanya berlaku bila urutan tahap serial dan tidak tumpang tindih.
2. **Identifikasi bottleneck.** Tahap A menerima 20 karton/jam, tahap B memproses 12 karton/jam, dan tahap C memproses 18 karton/jam. Apa dugaan awal dan bukti lanjut yang diperlukan?  
   **Jawaban:** B berpotensi menjadi kendala karena kapasitas terendah. Periksa antrean, variasi, downtime, kualitas keluaran, dan apakah kapasitas tersebut benar-benar terpakai pada jam pengamatan.
3. **Rancang pengamatan.** Susun lembar time study untuk proses receiving hingga rak.  
   **Pembahasan:** Kolom minimum: tanggal/shift, SKU/karton, timestamp masuk-keluar tiap tahap, aktor, waktu tunggu, rework, alasan pengecualian, dan bukti sistem. Amati beberapa siklus dan lindungi data pribadi pekerja.
4. **Nilai usulan manajer.** Apakah pemeriksaan fisik boleh dihapus demi kecepatan?  
   **Jawaban:** Tidak tanpa kontrol pengganti yang tervalidasi. Pilot dapat memperbaiki persiapan dokumen atau pembagian tugas, tetapi pencocokan jumlah, SKU, kondisi, dan otorisasi selisih harus tetap terjaga.

## Simulasi keputusan
Masukkan waktu kerja dan waktu tunggu untuk empat tahap: pemeriksaan, input, pemindahan, dan pengisian. Bandingkan kondisi dasar dengan skenario perbaikan. Simulasi menghitung total kerja aktif, waktu tunggu, lead time, serta throughput berdasarkan volume dan durasi. Uji dua opsi: persiapan dokumen sebelum kedatangan dan penjadwalan ulang replenishment. Catat konsekuensi terhadap akurasi stok, keselamatan, beban shift, dan rework sebelum memilih opsi.

## Referensi
- American Society for Quality. Value Stream Mapping. https://asq.org/quality-resources/lean/value-stream-mapping
- Lean Enterprise Institute. What is Value-Stream Mapping? https://www.lean.org/lexicon-terms/value-stream-mapping/
', learning_objectives='["Menetapkan batas proses, pelanggan proses, pemilik, input, dan output yang terukur.","Menggambar current-state map dengan aktor, keputusan, antrean, handoff, rework, serta kontrol.","Menghitung processing time, waiting time, lead time, throughput, dan utilisasi secara konsisten.","Menentukan bottleneck berdasarkan data beberapa periode dan merancang future-state pilot dengan guardrail."]'::jsonb, case_study='{"title":"Penerimaan 60 karton hingga produk siap dijual","brief":"Minimarket menerima 60 karton pada awal shift. Receiving menghitung fisik, admin memasukkan hasil ke sistem, gudang memindahkan barang, dan pramuniaga mengisi rak. Pengamatan tiga shift menemukan antrean sebelum input dan replenishment serta label karton yang tidak sesuai SKU. Manajer mengusulkan melewati pemeriksaan fisik. Tim harus membedakan kendala kapasitas, kesalahan label, dan keterlambatan informasi sebelum memilih pilot.","discussion_questions":["Buat swimlane pemasok, receiving, admin stok, gudang, dan pramuniaga; tunjukkan dokumen serta konfirmasi pada setiap handoff.","Data apa yang membuktikan bahwa input stok merupakan bottleneck, bukan sekadar tahap yang terlihat lama?","Rancang pilot yang mengurangi waktu tunggu tanpa menghilangkan pencocokan SKU, kuantitas, kondisi, dan otorisasi selisih."]}'::jsonb, exercises='[{"type":"calculation","prompt":"Empat tahap serial memerlukan 30, 45, 20, dan 55 menit. Antrean sebelum input 40 menit dan sebelum pengisian 35 menit. Hitung kerja aktif, waktu tunggu, dan lead time.","answer":"Kerja aktif 150 menit; waktu tunggu 75 menit; lead time 225 menit.","explanation":"Jumlahkan durasi proses dan antrean secara terpisah. Rumus lead time serial adalah total processing time ditambah total waiting time."},{"type":"diagnosis","prompt":"Tahap A menerima 20 karton/jam, B memproses 12 karton/jam, dan C memproses 18 karton/jam. Tentukan dugaan bottleneck dan data validasi.","answer":"Tahap B adalah dugaan awal karena kapasitas nominalnya paling rendah. Validasi dengan tren antrean, downtime, variasi per shift, rework, dan throughput aktual.","explanation":"Kapasitas nominal tidak otomatis menunjukkan kendala aktual; periksa apakah aliran memang tertahan pada B."},{"type":"field_practice","prompt":"Rancang lembar observasi receiving sampai rak yang dapat digunakan pada tiga shift.","answer":"Catat tanggal/shift, volume dan SKU, timestamp masuk-keluar tiap tahap, aktor, antrean, rework, alasan pengecualian, serta bukti sistem. Bandingkan hasil antarshift.","explanation":"Definisi awal-akhir dan satuan harus konsisten. Hindari menyimpulkan dari satu siklus atau mengumpulkan data pribadi yang tidak diperlukan."},{"type":"control_decision","prompt":"Manajer ingin menghapus pemeriksaan fisik agar lead time turun. Putuskan apakah usulan dapat diterapkan dan rancang alternatif.","answer":"Jangan menghapus kontrol tanpa pengganti tervalidasi. Uji persiapan dokumen sebelum kedatangan, penjadwalan replenishment, atau pembagian tugas sambil mempertahankan pencocokan fisik dan otorisasi selisih.","explanation":"Perbaikan kecepatan harus disertai guardrail akurasi stok, keamanan, pemisahan tugas, dan beban kerja."}]'::jsonb, simulation='{"title":"Laboratorium lead time receiving-to-shelf","description":"Bandingkan empat tahap receiving, input, pemindahan, dan pengisian berdasarkan waktu kerja, antrean, volume, serta kapasitas. Pilih perubahan proses dan periksa dampaknya pada waktu total, throughput, akurasi, dan beban kerja.","inputs":["Waktu aktif per tahap (menit)","Waktu tunggu antar tahap (menit)","Volume karton dan durasi pengamatan","Kapasitas petugas dan frekuensi rework"],"outputs":["Total processing time dan waiting time","Lead time serial dan throughput","Tahap dengan antrean berulang untuk divalidasi","Perbandingan baseline dan skenario pilot"],"evidence_required":"Time study tiga shift, log penerimaan, catatan selisih SKU, antrean, dan persetujuan pemilik kontrol.","decision_checkpoint":"Pilih pilot hanya jika lead time membaik dan akurasi stok, keselamatan, serta beban kerja tidak memburuk."}'::jsonb, visualization='{"kind":"process_flow","type":"process_flow","title":"Swimlane penerimaan sampai rak","caption":"Alur bukti dan serah-terima; bottleneck harus diverifikasi melalui waktu dan antrean.","steps":["Pemasok menyerahkan barang dan surat jalan; receiving mencatat waktu kedatangan.","Receiving menghitung jumlah, memeriksa kondisi, dan mencocokkan SKU dengan dokumen.","Admin stok memasukkan hasil; selisih dikembalikan ke proses klarifikasi, bukan disembunyikan.","Gudang menetapkan lokasi dan memindahkan barang; waktu tunggu serta perpindahan dicatat.","Pramuniaga mengisi rak, memeriksa label harga, lalu mengonfirmasi ketersediaan dan pencatatan akhir."]}'::jsonb, updated_at=now() where id='139dc662-631c-47e8-b25c-1223c0c8a95a' and document_id='092caecb-de1b-4ed6-b7fa-be2ed9343565' and chapter_number=6;