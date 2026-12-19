-- Strengthen CRM chapter-specific assessment, outcomes, and case prompts.
update public.retail_course_chapters c
set
 exercises = case when c.chapter_number=2 then c.exercises else jsonb_build_array(
   c.exercises->(jsonb_array_length(c.exercises)-1),
   jsonb_build_object(
    'type','diagnosis_and_tradeoff',
    'prompt','Untuk topik '||c.title||', identifikasi dua penyebab yang mungkin pada kasus bab ini. Bukti apa yang membedakan keduanya, dan keputusan apa yang sebaiknya ditunda sampai bukti tersedia?',
    'answer','Jawaban dinilai kuat bila membedakan gejala dan akar masalah, menyebut data pembeda yang dapat dikumpulkan, menghindari klaim kausal tanpa pembanding, serta menetapkan keputusan sementara yang aman bagi pelanggan.',
    'explanation','Pembahasan: buat pohon hipotesis, tentukan sumber data dan unit analisis, periksa bias/missing data, lalu pilih tindakan yang reversibel sampai penyebab tervalidasi.'
   ),
   jsonb_build_object(
    'type','measurement_and_control',
    'prompt','Rancang evaluasi 30 hari untuk perbaikan '||c.title||'. Definisikan satu metrik hasil, satu indikator penjaga, baseline, sumber data, PIC, dan aturan lanjut atau hentikan.',
    'answer','Contoh rubrik: metrik hasil harus langsung terkait tujuan topik; indikator penjaga melindungi margin, privasi, keselamatan, atau keluhan; baseline dan periode konsisten; PIC serta ambang keputusan ditetapkan sebelum pilot.',
    'explanation','Pembahasan: metrik tanpa denominator dan periode tidak dapat dibandingkan. Laporkan jumlah observasi, segmentasi, perubahan lain, serta keterbatasan atribusi sebelum menyimpulkan dampak.'
   )
 ) end,
 case_study = jsonb_set(
   jsonb_set(coalesce(c.case_study,'{}'::jsonb),'{discussion_questions}',
     case when c.chapter_number=2 then c.case_study->'discussion_questions' else jsonb_build_array(
       'Bukti apa yang paling relevan untuk menganalisis kasus '||c.title||' dan apa keterbatasannya?',
       'Pilihan tindakan apa yang paling layak bagi pelanggan dan operasi? Jelaskan trade-off serta risiko.',
       'Bagaimana keberhasilan solusi diukur dan siapa pemilik tindak lanjutnya?'
     ) end,true),
   '{brief}',to_jsonb(case when c.chapter_number=2 then c.case_study->>'brief' else coalesce(c.case_study->>'brief','') end),true
 ),
 learning_objectives = case when c.chapter_number=2 then c.learning_objectives else jsonb_build_array(
   'Menjelaskan prinsip, istilah, dan tujuan utama '||c.title||' dalam pengelolaan hubungan pelanggan ritel.',
   'Menganalisis kasus '||c.title||' dengan membedakan bukti, asumsi, dampak pelanggan, dan risiko operasional.',
   'Merancang tindakan terkait '||c.title||' beserta metrik, pemilik proses, dan kontrol etika yang dapat dievaluasi.'
 ) end,
 simulation = jsonb_set(coalesce(c.simulation,'{}'::jsonb),'{description}',
   to_jsonb(coalesce(c.simulation->>'description','')||' Mahasiswa mengisi keputusan, menguji asumsi terhadap bukti, menetapkan indikator hasil dan penjaga, lalu menjelaskan alasan serta keterbatasan rekomendasi kepada reviewer.'),true),
 updated_at=now()
where c.document_id='6041c4de-f23f-4614-8f77-2a6bb9bccdb2'::uuid and c.chapter_number between 1 and 16;
