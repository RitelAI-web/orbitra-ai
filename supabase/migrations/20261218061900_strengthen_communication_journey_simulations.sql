update public.retail_course_chapters c
set simulation = coalesce(c.simulation,'{}'::jsonb) || jsonb_build_object(
 'inputs', jsonb_build_array(
   coalesce(c.exercises->5->>'prompt', c.case_study->>'brief'),
   'Bukti operasional yang relevan untuk Bab '||c.chapter_number||': kanal, waktu, pemilik proses, dan dampak pelanggan.',
   'Batas kewenangan, SLA, privasi, dan jalur eskalasi yang berlaku.'
 ),
 'outputs', jsonb_build_array(
   coalesce(c.exercises->5->>'answer','Artefak keputusan dengan bukti dan alasan.'),
   coalesce(c.exercises->6->>'prompt','Rencana komunikasi yang dapat diuji.'),
   'Baseline, definisi denominator KPI, PIC, tenggat, guardrail, dan keputusan tindak lanjut.'
 ),
 'scoring', jsonb_build_array(
   'Ketepatan diagnosis untuk '||c.title,
   'Kesesuaian artefak dengan audiens dan kanal',
   'Keterlacakan bukti, owner, SLA, dan eskalasi',
   'Dampak pada customer journey, privasi, dan aksesibilitas'
 )
),
content = c.content || E'\n\n## Communication Lab — validasi keputusan lintas touchpoint\n\nGunakan skenario bab ini sebagai satu rangkaian layanan, bukan sekadar latihan menulis pesan. Catat apa yang pelanggan lihat sebelum transaksi, apa yang terjadi di toko atau kanal digital saat transaksi, dan bagaimana masalah ditutup setelah transaksi. Cocokkan pesan dengan bukti operasional (misalnya status POS, stok, tiket, atau konfirmasi layanan); jangan menganggap pesan terkirim berarti proses selesai.\n\nSebelum menyimpulkan, periksa konsistensi informasi antarkanal, pemilik koreksi dan kewenangan persetujuan, hambatan akses yang dialami kelompok pelanggan, kebutuhan minimum pencatatan data, serta metrik yang membuktikan perbaikan. Gunakan baseline dan periode pembanding yang setara. Rekomendasi harus menyebut PIC, tenggat, risiko, guardrail, serta kondisi untuk menghentikan atau mengubah pilot.',
updated_at=now()
from public.retail_knowledge_documents d
where c.document_id=d.id and d.title='Semester 1 — Komunikasi Bisnis Ritel';