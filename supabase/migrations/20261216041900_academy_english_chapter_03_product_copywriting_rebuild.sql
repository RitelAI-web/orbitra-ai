-- Rebuild Semester I English chapter 3 with topic-specific retail product copywriting.
-- Keep the semantic audit pending until an independent academic review and render check.
begin;

update public.retail_course_chapters
set
  content = $lesson$
# Bab 3 — Product descriptions and persuasive language

## Learning outcomes
After this lesson, learners can distinguish a product feature from a customer benefit, write concise English descriptions for shelf and digital channels, support claims with approved evidence, and adapt persuasive language without pressure or exaggeration.

## 1. The anatomy of a useful product description
A retail description helps a shopper decide whether an item fits a particular use. It is not a collection of attractive adjectives. Build it from five elements: **customer use → verified feature → practical benefit → evidence or specification → limitation or care note**. For example, “A 750 ml insulated bottle” is a feature; “keeps a drink available during a commute” is a possible benefit, but any temperature-retention duration must come from the manufacturer's tested specification.

Keep three kinds of statements separate:
- **Fact:** a measurable or approved attribute, such as net weight, material, capacity, ingredients, warranty period, or compatibility.
- **Benefit:** the relevance of that fact to a stated customer need.
- **Claim:** a promise or comparison that requires evidence and may be restricted by policy or regulation.

Words such as *best*, *guaranteed*, *healthiest*, *unbreakable*, and *works with every device* should not be used unless the exact claim is approved and substantiated. A persuasive sentence can be strong without being absolute: explain who may find the feature useful and what the feature actually does.

## 2. Select details for the channel
A shelf label has little space. Put the product identity, one differentiating verified feature, pack size, and price in a scannable order. An e-commerce page can add dimensions, compatibility, contents, care, warranty, delivery conditions, and a short FAQ. A social caption may invite discovery, but must not omit material promotion terms or invent scarcity.

Use consistent product names, units, decimal separators, currency, and capitalization across channels. In bilingual material, translate the meaning and conditions rather than word order. Keep technical model codes unchanged and ask a qualified reviewer when translation could alter a safety, warranty, or legal statement.

## 3. Persuasion as a customer-centred sequence
Use this sequence during assisted selling:
1. Ask what the customer intends to do with the product.
2. Select only features relevant to that use.
3. Explain the benefit in plain language.
4. Show the source or approved specification when the claim matters.
5. State limitations and invite a question.
6. Let the customer decide without pressure.

This sequence prevents a feature dump. It also makes the conversation auditable: a manager can check whether the recommendation answered the customer's need and whether every factual statement came from an approved record.

## 4. Practical editing method
Before publishing, mark every adjective and number in a draft. Ask: “Can the store prove this?” Check product master data, packaging, supplier documentation, approved warranty terms, and current price records. Remove unsupported superlatives. Replace vague phrases with a specific fact or a qualified benefit. If a specification is missing, write a neutral description and assign an owner to verify it rather than filling the gap from memory.

A useful quality review scores five dimensions from 0 to 2: factual accuracy, customer relevance, readability, channel fit, and policy compliance. A score of 8/10 is a draft-review threshold for this classroom exercise, not a legal certification or permission to publish.

## Worked retail example
Synthetic product record: reusable lunch container; 900 ml; polypropylene body; four locking clips; microwave use permitted only after removing the lid; dishwasher guidance must be checked on the actual packaging. Target use: carrying lunch to work.

Weak copy: “The world's best, completely leakproof lunch box. Safe for every appliance!”
Revised copy: “Pack a workday lunch in this 900 ml reusable container with four locking clips. Remove the lid before microwave use. Check the care instructions on the product packaging before cleaning.”
The revised copy uses recorded attributes, connects capacity to a use case, and preserves a material limitation. It does not promise leakproof performance or universal appliance safety.

## 5. Measurement and improvement
Track product-page comprehension questions, returns coded as “expectation mismatch,” description-related customer questions, and the share of sampled claims supported by an approved source. Compare like-for-like products and periods; do not attribute a change in conversion to copy alone if price, stock, placement, or campaign exposure also changed. Review a small sample weekly, record the exact phrase that caused confusion, and revise one element at a time.

## Key takeaways
A good product description is accurate before it is persuasive. Features need customer context; benefits need evidence; limitations must remain visible. The same product facts should stay consistent across shelf, website, marketplace, and staff dialogue.
$lesson$,
  learning_objectives = '[
    "Membedakan fakta produk, fitur, manfaat pelanggan, dan klaim promosi yang memerlukan bukti.",
    "Menulis deskripsi produk bahasa Inggris yang ringkas untuk label rak dan kanal digital dengan detail terverifikasi.",
    "Merevisi kalimat persuasif agar relevan dengan kebutuhan pelanggan tanpa superlatif atau janji yang tidak didukung.",
    "Mengaudit konsistensi spesifikasi, batas penggunaan, dan ketentuan produk pada materi bilingual."
  ]'::jsonb,
  key_terms = '[
    "product feature","customer benefit","substantiated claim","proof point","channel fit","plain language","material limitation","expectation mismatch"
  ]'::jsonb,
  case_study = '{
    "title":"Rewriting a misleading lunch-container listing",
    "brief":"Sebuah listing marketplace menyebut wadah makan 900 ml sebagai “100% leakproof, microwave-safe in every condition, and the best choice for everyone”. Catatan produk yang tersedia hanya mengonfirmasi kapasitas 900 ml, bahan polypropylene, empat klip pengunci, dan instruksi melepas tutup sebelum penggunaan microwave. Tidak ada hasil uji kebocoran atau bukti klaim superlatif. Tim harus memperbaiki listing tanpa menambahkan spesifikasi.",
    "discussion_questions":[
      "Tandai setiap klaim yang belum didukung dan sebutkan dokumen yang perlu diperiksa.",
      "Tulis ulang judul dan deskripsi 40–55 kata dalam bahasa Inggris dengan satu manfaat yang relevan.",
      "Bagaimana batas penggunaan microwave harus ditampilkan agar tidak hilang saat deskripsi dipersingkat?",
      "Pilih dua metrik untuk memeriksa apakah revisi mengurangi kesenjangan ekspektasi."
    ]
  }'::jsonb,
  exercises = '[
    {
      "type":"claim_audit",
      "prompt":"Audit kalimat: “The safest, leakproof lunch box for every family.” Pisahkan unsur fakta, opini, dan klaim yang memerlukan pembuktian. Usulkan versi yang dapat dipertanggungjawabkan berdasarkan record kasus.",
      "answer":"Kalimat tersebut memuat superlatif “safest”, klaim performa “leakproof”, dan generalisasi “for every family”; semuanya tidak didukung record. Versi aman: “A 900 ml reusable lunch container with four locking clips. Remove the lid before microwave use and follow the care instructions on the packaging.”",
      "explanation":"Kapasitas, penggunaan ulang, jumlah klip, dan instruksi tutup tersedia pada record. Tidak ada uji kebocoran atau pembanding keselamatan, sehingga klaim tersebut harus dihapus sampai bukti yang sah diperoleh."
    },
    {
      "type":"channel_adaptation",
      "prompt":"Buat label rak bahasa Inggris maksimal 18 kata dan deskripsi marketplace 45–60 kata untuk wadah makan pada studi kasus. Pertahankan instruksi melepas tutup sebelum microwave.",
      "answer":"Shelf: “Reusable 900 ml lunch container with four locking clips. Remove lid before microwave use.” Marketplace: “Pack a workday lunch in this reusable 900 ml container with four locking clips. The polypropylene body provides a practical option for everyday meal storage. Remove the lid before microwave use and check the product packaging for full care instructions.”",
      "explanation":"Label rak memprioritaskan identitas, kapasitas, fitur, dan batas penting. Deskripsi marketplace memberi konteks penggunaan tanpa menambah klaim kebocoran, keamanan universal, atau performa yang belum diuji."
    },
    {
      "type":"benefit_translation",
      "prompt":"Pelanggan berkata, “I need something easy to carry on the train.” Pilih satu fitur dari record kasus, jelaskan manfaat yang masuk akal, lalu tulis satu kalimat rekomendasi bahasa Inggris yang tidak menjanjikan hal yang belum diuji.",
      "answer":"Fitur yang tersedia adalah kapasitas 900 ml dan empat klip pengunci. Contoh: “This 900 ml container has four locking clips and may suit a packed lunch for your commute; please review the care instructions before use.”",
      "explanation":"Manfaat harus ditautkan ke kebutuhan yang dinyatakan. Jangan menyebutnya anti-bocor atau menjamin tidak akan tumpah karena tidak ada hasil uji yang mendukung."
    },
    {
      "type":"editorial_quality_score",
      "prompt":"Nilai draf deskripsi dari 0–2 pada akurasi, relevansi pelanggan, keterbacaan, kecocokan kanal, dan kepatuhan. Draf: “Perfect for everyone. Completely safe. Buy now!” Jelaskan dua revisi prioritas.",
      "answer":"Contoh skor: akurasi 0, relevansi 0, keterbacaan 1, kecocokan kanal 0, kepatuhan 0; total 1/10. Prioritas: ganti klaim absolut dengan fitur yang tercatat dan jelaskan batas penggunaan; tambahkan manfaat yang terkait dengan kebutuhan tertentu.",
      "explanation":"Skor adalah alat latihan untuk memprioritaskan revisi, bukan sertifikasi. Setiap angka atau klaim harus dapat ditelusuri ke data produk yang disetujui."
    }
  ]'::jsonb,
  simulation = '{
    "title":"Product Copy Studio — Evidence-to-Shelf Challenge",
    "description":"Peserta menerima kartu spesifikasi produk sintetis, kebutuhan pelanggan, dan tiga draf promosi. Pilih fakta yang boleh dipakai, tandai klaim tanpa bukti, lalu susun label rak dan deskripsi digital. Sistem penilaian kelas menggunakan lima dimensi: akurasi, relevansi, keterbacaan, kecocokan kanal, dan kepatuhan.",
    "inputs":["synthetic product master card","customer use-case card","shelf-label word limit","marketplace description brief","claim evidence checklist"],
    "outputs":["annotated claim audit","18-word shelf label","45–60-word marketplace copy","five-dimension editorial score","revision rationale"]
  }'::jsonb,
  visualization = '{
    "type":"dashboard",
    "title":"Product description quality cockpit",
    "caption":"Gunakan empat panel ini sebagai urutan kerja editor: mulai dari bukti, hubungkan fitur dengan kebutuhan, sesuaikan kanal, lalu ukur kualitas dan dampak.",
    "sections":[
      {"label":"Evidence register","items":["Spesifikasi ditautkan ke product master atau kemasan","Harga dan promo cocok dengan sistem yang berlaku","Garansi, kompatibilitas, dan batas penggunaan diverifikasi"]},
      {"label":"Customer relevance","items":["Use case pelanggan disebutkan secara spesifik","Fitur dijelaskan sebagai manfaat yang masuk akal","Keterbatasan disampaikan sebelum keputusan pembelian"]},
      {"label":"Channel adaptation","items":["Label rak memuat identitas dan fakta pembeda","Halaman digital menambah detail dan instruksi","Versi bilingual menjaga angka serta ketentuan tetap konsisten"]},
      {"label":"Quality and outcomes","items":["Skor akurasi dan kepatuhan minimal 2 dari 2","Sampel klaim memiliki bukti yang dapat ditelusuri","Pantau pertanyaan pelanggan dan retur akibat ekspektasi mismatch"]}
    ]
  }'::jsonb,
  updated_at = now()
where id = '0cb2b3ca-ca81-4f3f-bb18-1eeaf34666d3';

update public.retail_course_chapter_quality_audit
set semantic_status = 'pending',
    reviewer_notes = 'Konten Bab 3 direkonstruksi dengan tujuan, kasus, latihan, simulasi, dan dashboard khusus product copywriting. Menunggu review akademik independen dan bukti render; tidak dinyatakan lulus.',
    updated_at = now()
where chapter_id = '0cb2b3ca-ca81-4f3f-bb18-1eeaf34666d3';

commit;