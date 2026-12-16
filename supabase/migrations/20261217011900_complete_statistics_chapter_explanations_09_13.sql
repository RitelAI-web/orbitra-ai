-- Add missing, topic-specific answer explanations to Statistical Business Retail chapters 9–13.
-- Safe to reapply: jsonb_set overwrites the same explanation keys deterministically.
with patches(chapter_number, explanations) as (
 values
 (9, array[
 'p-value mengondisikan probabilitas pada H0 dan asumsi model. Ia tidak menyatakan probabilitas hipotesis alternatif; keputusan juga perlu melihat interval, desain, dan relevansi praktis.',
 'Interval kepercayaan yang melintasi nol menunjukkan data masih kompatibel dengan tidak ada selisih maupun beberapa efek positif. Laporkan estimasi dan ketidakpastian, bukan hanya arah titik estimasi.',
 'Signifikansi statistik tidak menjamin manfaat operasional. Bandingkan estimasi efek dengan ambang manfaat, biaya implementasi, risiko, dan aturan keputusan yang ditetapkan sebelumnya.'
 ]),
 (10, array[
 'Korelasi negatif berarti dua variabel bergerak berlawanan dalam sampel. Harga dapat berkaitan dengan bauran produk, promosi, musim, atau lokasi; korelasi saja tidak mengisolasi efek harga.',
 'Koefisien 0,4 adalah perubahan nilai prediksi outcome untuk kenaikan satu unit traffic dengan prediktor lain tetap. Periksa satuan, rentang data, dan apakah hubungan linear masuk akal.',
 'R-kuadrat mengukur proporsi variasi outcome dalam sampel yang diterangkan model menurut definisinya. Itu bukan persentase prediksi yang benar dan tidak membuktikan model valid di cabang atau periode lain.'
 ]),
 (11, array[
 'Moving average tiga periode memberi bobot sama pada tiga observasi terakhir. Hasil 83,33 adalah perkiraan dasar; evaluasi bias dan error pada periode uji yang tidak dipakai melatih model.',
 'Pembaruan exponential smoothing menggabungkan forecast lama dan aktual terbaru. Alpha kecil merespons lebih lambat; alpha besar lebih sensitif terhadap perubahan terbaru.',
 'Random split dapat menempatkan observasi masa depan ke data latih sehingga informasi masa depan bocor ke evaluasi. Gunakan pemisahan kronologis dan rolling-origin backtest.',
 'MAPE membagi error dengan aktual sehingga tidak terdefinisi ketika aktual nol. Stockout juga menyensor permintaan; tandai kejadian dan gunakan metrik alternatif yang sesuai.',
 'Reorder point sederhana menggabungkan kebutuhan selama lead time dan safety stock. Angka 75 hanya berlaku jika laju permintaan dan lead time dianggap stabil; variasi perlu dianalisis terpisah.'
 ]),
 (12, array[
 'Selisih absolut adalah 3 poin persentase. Uplift relatif dihitung terhadap baseline A: (27%-24%)/24%=12,5%; keduanya menjawab pertanyaan berbeda.',
 'Randomisasi per transaksi dapat membuat pelanggan melihat dua kondisi display dan staf mencampur perlakuan. Randomisasi klaster toko atau periode dapat mengurangi kontaminasi, dengan memperhitungkan jumlah klaster.',
 'Konversi bukan satu-satunya outcome. Margin, nilai keranjang, retur, ketersediaan, dan biaya promosi menjadi guardrail agar kenaikan konversi tidak menyembunyikan kerugian bersih.'
 ]),
 (13, array[
 'Line chart menjaga urutan waktu dan memperlihatkan tren serta perubahan antarbulan. Pastikan interval konsisten, periode lengkap, dan anotasi promosi atau perubahan definisi KPI.',
 'Bar chart cocok membandingkan kategori diskret. Baseline nol dan urutan kategori yang bermakna membantu pembaca menilai selisih tanpa distorsi sumbu.',
 'Kenaikan penjualan bersamaan dengan penurunan margin berarti pertumbuhan volume belum tentu meningkatkan kontribusi. Periksa diskon, bauran SKU, retur, biaya variabel, dan perubahan harga sebelum menyimpulkan penyebab.'
 ])
), targets as (
 select ch.id, p.explanations
 from retail_course_chapters ch join patches p on p.chapter_number=ch.chapter_number
 where ch.document_id='2883543e-b1a5-4787-8487-cc1b83fe764b'
), rebuilt as (
 select t.id,
 jsonb_agg(
   jsonb_set(e.value, '{explanation}', to_jsonb(t.explanations[e.ordinality::int]), true)
   order by e.ordinality
 ) as exercises
 from targets t
 cross join lateral jsonb_array_elements((select c.exercises from retail_course_chapters c where c.id=t.id)) with ordinality e(value, ordinality)
 group by t.id
)
update retail_course_chapters ch
set exercises=rebuilt.exercises, updated_at=now()
from rebuilt where ch.id=rebuilt.id;
