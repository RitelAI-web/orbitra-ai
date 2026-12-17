update retail_course_chapters c
set content = c.content || E'\n\n## Retail Marketing Studio\n\n' ||
'**Kasus terapan:** ' || (c.case_study->>'brief') ||
E'\n\n**Eksperimen/lab:** ' || (c.simulation->>'description') ||
E'\n\n**Artefak yang harus diserahkan:** (1) peta masalah dan bukti, (2) dua alternatif beserta trade-off, (3) keputusan dengan pemilik dan tenggat, (4) KPI utama dan guardrail, serta (5) refleksi atas keterbatasan data.\n\n' ||
'**Pertanyaan studio:** ' || array_to_string(ARRAY(SELECT jsonb_array_elements_text(c.case_study->'discussion_questions')), ' | ') ||
E'\n\n**Review keputusan:** tulis asumsi yang digunakan, data yang belum tersedia, risiko bagi pelanggan dan operasi, serta kondisi yang mengharuskan rekomendasi direvisi. Jangan menyimpulkan kausalitas tanpa pembanding yang memadai.\n',
updated_at=now()
from retail_knowledge_documents d
where d.id=c.document_id and d.content_kind='course_material'
and d.title='Semester 5 — Pemasaran Sosial'
and c.chapter_number between 1 and 16
and position('## Retail Marketing Studio' in c.content)=0;