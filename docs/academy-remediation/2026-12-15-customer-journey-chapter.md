# Akademi remediation — Customer journey dan touchpoint ritel

Tanggal: 15 Desember 2026

## Acuan pembelajaran

Menggunakan presentasi Library **Materi 13_Analisis Customer Journey dan Rekomendasi Perbaikan.pptx** (20 slide), mata kuliah Manajemen Operasi Ritel, sebagai standar cakupan dan kedalaman—bukan disalin sebagai slide. Cakupan yang dipakai: definisi dan manfaat customer journey; lima tahap perjalanan; touchpoint; komponen journey map; metode pengumpulan data; pain points dan moments of truth; analisis pra-pembelian, pembelian/pemenuhan, dan purnajual; prioritas masalah; CSAT, NPS, customer effort dan metrik operasi; rekomendasi, implementasi, dan evaluasi.

## Perubahan data

Supabase `retail_course_chapters`, mata kuliah Semester 5 — Manajemen Hubungan Pelanggan, Bab 2 **Customer journey dan touchpoint ritel**.

- Naskah diperbarui menjadi pembelajaran berbasis misi Experience Detective dengan lima tahap journey dan touchpoint omnichannel.
- Tujuan pembelajaran dibuat spesifik (5 butir).
- Rumus conversion antar-tahap, CSAT, NPS, CES, dan skor prioritas heuristik diberi definisi, satuan/skala, contoh hitung, dan batas interpretasi.
- Studi kasus Rani membeli blender diberi angka simulasi yang diberi label jelas.
- Tiga latihan disertai jawaban dan pembahasan spesifik.
- Simulasi Experience Detective Lab memiliki input, output, dan kriteria keberhasilan.
- Visualisasi `customer_journey` berisi lima tahap, aktivitas, touchpoint, emosi, pain point, peluang, pemilik proses, dan metrik.

ID bab: `09c446f1-f2a4-4945-9f70-a39dc5e34afb`.

## Renderer

Commit kode menambahkan renderer khusus `customer_journey` pada `src/components/LearningCenter.tsx`. Setiap tahap ditampilkan sebagai kartu dengan aktivitas pelanggan, chip touchpoint, emosi, pain point, peluang perbaikan, PIC, dan metrik. Completion gate memeriksa lima tahap dan field penting. Renderer bukan hanya menyimpan JSON: ia memetakan data ke komponen React.

## Verifikasi

Query setelah update mengembalikan:
- panjang konten: 11.221 karakter;
- 5 tujuan pembelajaran;
- 3 latihan;
- 5 tahap visualisasi `customer_journey`;
- studi kasus dan simulasi memiliki judul khusus.

Status audit akademik tidak diubah. Belum ada klaim bahwa browser telah merender bab ini atau bahwa seluruh 864 bab lulus. Workflow GitHub Actions pada commit renderer masih berjalan saat checkpoint dibuat.

## Referensi yang tercantum pada presentasi

Berman, B., Evans, J. R., & Chatterjee, P. (2018). *Retail Management: A Strategic Approach* (13th ed.). Pearson.

Chopra, S. (2019). *Supply Chain Management: Strategy, Planning, and Operation* (7th ed.). Pearson.

Heizer, J., Render, B., & Munson, C. (2020). *Operations Management: Sustainability and Supply Chain Management* (13th ed.). Pearson.

Hübner, A., Holzapfel, A., & Kuhn, H. (2016). *Operations Management in Retailing: From Distribution to Omnichannel Fulfillment*. Springer.

Kotler, P., Keller, K. L., & Chernev, A. (2022). *Marketing Management* (16th ed.). Pearson.

Levy, M., Weitz, B., & Grewal, D. (2019). *Retailing Management* (10th ed.). McGraw-Hill Education.

Slack, N., & Brandon-Jones, A. (2022). *Operations Management* (10th ed.). Pearson.
