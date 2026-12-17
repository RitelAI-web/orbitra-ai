-- Strengthen the existing Communication Business Retail studio with chapter-specific simulation contracts.
with target as (
 select c.id, c.chapter_number, c.title, c.case_study,
        c.exercises->5 as studio, c.exercises->6 as advanced,
        c.simulation, c.visualization
 from public.retail_course_chapters c
 join public.retail_knowledge_documents d on d.id=c.document_id
 where d.title='Semester 1 — Komunikasi Bisnis Ritel'
), prepared as (
 select id, chapter_number, title,
   jsonb_set(
     jsonb_set(
       jsonb_set(simulation,'{inputs}',
         jsonb_build_array(
           coalesce(studio->>'prompt',case_study->>'brief'),
           'Bukti yang tersedia: kronologi, kanal, pemilik proses, dan dampak pada pelanggan untuk bab '||chapter_number||' — '||title,
           'Batas kewenangan, SLA, privasi, serta kanal eskalasi yang relevan'
         ),true),
       '{outputs}',
         jsonb_build_array(
           coalesce(studio->>'answer','Artefak keputusan dengan bukti dan alasan.'),
           coalesce(advanced->>'prompt','Rencana komunikasi yang dapat diuji.'),
           'Baseline, denominator KPI, PIC, tenggat, guardrail, dan keputusan tindak lanjut'
         ),true),
       '{scoring}',
         jsonb_build_array(
           'Ketepatan diagnosis khusus bab '||chapter_number,
           'Kesesuaian artefak dengan kebutuhan audiens dan kanal',
           'Keterlacakan bukti, owner, SLA, dan eskalasi',
           'Dampak terhadap customer journey, privasi, dan aksesibilitas'
         ),true
   ) as simulation,
   visualization
 from target
), visual_fixed as (
 select id, simulation,
   jsonb_set(visualization,'{steps}',
     (select jsonb_agg(
       jsonb_set(step,'{outcome}',
         to_jsonb(case ord
           when 1 then 'Tujuan dan audiens terdefinisi'
           when 2 then 'Pesan serta kanal sesuai kebutuhan'
           when 3 then 'Tindakan memiliki owner dan SLA'
           when 4 then 'Pelanggan menerima konfirmasi yang jelas'
           else 'Dampak dan tindak lanjut terukur'
         ),true)
       order by ord)
      from jsonb_array_elements(visualization->'steps') with ordinality as s(step,ord)
     ),true) as visualization
 from prepared
)
update public.retail_course_chapters c
set simulation=v.simulation,
    visualization=v.visualization,
    content=c.content || E'\n\n## Communication Lab — validasi keputusan lintas touchpoint\n\nGunakan skenario bab ini sebagai satu rangkaian layanan, bukan sekadar latihan menulis pesan. Catat apa yang pelanggan lihat sebelum transaksi, apa yang terjadi di toko atau kanal digital saat transaksi, dan bagaimana masalah ditutup setelah transaksi. Cocokkan pesan dengan bukti operasional (misalnya status POS, stok, tiket, atau konfirmasi layanan); jangan menganggap pesan terkirim berarti proses selesai.\n\nSebelum menyimpulkan, lakukan pemeriksaan: (1) apakah pelanggan menerima informasi yang sama di setiap kanal; (2) siapa pemilik koreksi dan siapa yang berwenang menyetujui; (3) apakah ada kelompok pelanggan yang mengalami hambatan akses; (4) apakah data pribadi yang dicatat benar-benar diperlukan; dan (5) metrik apa yang membuktikan perbaikan. Gunakan baseline dan periode pembanding yang setara. Rekomendasi harus menyebut PIC, tenggat, risiko, guardrail, serta kondisi untuk menghentikan atau mengubah pilot.',
    updated_at=now()
from visual_fixed v where c.id=v.id;

-- Keep the academic audit pending: content changes alone are not reviewer approval or rendered evidence.
update public.retail_course_chapter_quality_audit a
set semantic_status='needs_revision',
    reviewer_notes=concat_ws(E'\n',nullif(a.reviewer_notes,''),'Simulation and journey integration expanded; substantive academic review and authenticated render evidence still required.'),
    updated_at=now()
from public.retail_course_chapters c
join public.retail_knowledge_documents d on d.id=c.document_id
where c.id=a.chapter_id
  and d.title='Semester 1 — Komunikasi Bisnis Ritel';