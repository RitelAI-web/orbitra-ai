import { Fragment, useEffect, useMemo, useState } from "react";
import type { ReactNode } from "react";
import type { SupabaseClient } from "@supabase/supabase-js";
import { BookOpen, CheckCircle2, Gamepad2, GraduationCap, Search, Trophy } from "lucide-react";

type Course = { id: string; title: string; summary: string; content: string; publication_status: string };
type Mission = { id: string; document_id: string; semester: number; title: string; briefing: string; decision_prompt: string; choices: {id:string;label:string;feedback:string;score:number}[]; reward_xp: number; difficulty: string };
type AssessmentOption = {id:string;label:string;correct:boolean;explanation:string};
type AssessmentQuestion = {id:string;prompt:string;options:AssessmentOption[]};
type Assessment = {id:string;document_id:string;title:string;questions:AssessmentQuestion[];passing_score:number};
type Chapter = {id:string;document_id:string;chapter_number:number;title:string;learning_objectives:string[];content:string;key_terms:string[];case_study:Record<string,unknown>;exercises:unknown[];simulation:Record<string,unknown>;publication_status:string};
type ChapterSource = {id:string;chapter_id:string;source_type:string;title:string;authors:string|null;publication:string|null;publication_year:number|null;doi:string|null;url:string|null;citation:string;access_note:string|null};
const semesterNames = ["Semester I","Semester II","Semester III","Semester IV","Semester V","Semester VI","Semester VII"];

function RetailVisualLab({title}:{title:string}){
 const [demand,setDemand]=useState(12),[lead,setLead]=useState(4),[safety,setSafety]=useState(20);
 const [cost,setCost]=useState(60000),[price,setPrice]=useState(100000),[discount,setDiscount]=useState(10);
 const [visits,setVisits]=useState(1000),[conversion,setConversion]=useState(5),[basket,setBasket]=useState(75000);
 const topic=title.toLowerCase();
 const inventory=/stok|persediaan|supply|logistik|pengadaan|gudang|rantai pasok/.test(topic);
 const pricing=/harga|keuangan|akuntansi|biaya|ekonomi|merchandise|promosi|pemasaran/.test(topic);
  const reorder=demand*lead+safety,net=price*(1-discount/100),margin=net?((net-cost)/net)*100:0,revenue=visits*conversion/100*basket;
 return <div className="mt-5 rounded-2xl border border-cyan-100 bg-gradient-to-br from-cyan-50 via-white to-violet-50 p-4 sm:p-5"><div className="flex flex-wrap items-center justify-between gap-2"><div><div className="text-[10px] font-bold tracking-[.16em] text-cyan-700">VISUAL LEARNING LAB</div><h4 className="mt-1 text-sm font-bold text-slate-900">Diagram konsep & simulasi interaktif</h4></div><span className="rounded-full bg-white px-2.5 py-1 text-[10px] font-semibold text-cyan-800">Bisa dicoba</span></div>
 <div className="mt-4 overflow-hidden rounded-xl border border-slate-200 bg-white p-3">
 {inventory?<><svg viewBox="0 0 640 170" role="img" aria-label="Diagram alur persediaan ritel" className="w-full"><defs><marker id="arr-stock" markerWidth="8" markerHeight="8" refX="6" refY="3" orient="auto"><path d="M0 0 L6 3 L0 6" fill="#64748b"/></marker></defs>{["Pemasok","Gudang","Rak toko","Pelanggan"].map((v,i)=><g key={v}><rect x={8+i*160} y="45" width="130" height="68" rx="12" fill={i===2?"#cffafe":"#eef2ff"} stroke={i===2?"#0891b2":"#818cf8"}/><text x={73+i*160} y="84" fontSize="15" textAnchor="middle" fill="#1e293b" fontWeight="600">{v}</text>{i<3&&<path d={`M${140+i*160} 79 h18`} stroke="#64748b" strokeWidth="2" markerEnd="url(#arr-stock)"/>}</g>)}<text x="320" y="145" textAnchor="middle" fontSize="11" fill="#64748b">Pemantauan stok → pemesanan → penerimaan → pengisian rak</text></svg><div className="mt-3 grid grid-cols-3 gap-2"><label className="text-[10px] text-slate-600">Permintaan/hari<input type="number" min="0" value={demand} onChange={e=>setDemand(Math.max(0,Number(e.target.value)))} className="mt-1 w-full rounded-lg border p-2 text-xs"/></label><label className="text-[10px] text-slate-600">Lead time (hari)<input type="number" min="0" value={lead} onChange={e=>setLead(Math.max(0,Number(e.target.value)))} className="mt-1 w-full rounded-lg border p-2 text-xs"/></label><label className="text-[10px] text-slate-600">Safety stock<input type="number" min="0" value={safety} onChange={e=>setSafety(Math.max(0,Number(e.target.value)))} className="mt-1 w-full rounded-lg border p-2 text-xs"/></label></div><div className="mt-3 rounded-xl bg-cyan-50 p-3"><span className="text-[10px] text-cyan-800">Titik pemesanan kembali (ROP)</span><b className="ml-2 text-xl text-cyan-950">{reorder} unit</b><p className="mt-1 text-[10px] text-cyan-800">Rumus: permintaan harian × lead time + safety stock.</p></div></>
 :pricing?<><svg viewBox="0 0 640 150" role="img" aria-label="Diagram komponen harga dan margin" className="w-full"><rect x="10" y="25" width="185" height="90" rx="12" fill="#e0e7ff"/><rect x="227" y="25" width="185" height="90" rx="12" fill="#fef3c7"/><rect x="444" y="25" width="185" height="90" rx="12" fill="#dcfce7"/><g fill="#1e293b" textAnchor="middle"><text x="102" y="60" fontSize="14" fontWeight="600">HPP / modal</text><text x="102" y="84" fontSize="12">Biaya produk</text><text x="319" y="60" fontSize="14" fontWeight="600">Harga jual neto</text><text x="319" y="84" fontSize="12">Setelah diskon</text><text x="536" y="60" fontSize="14" fontWeight="600">Margin kotor</text><text x="536" y="84" fontSize="12">Sebelum biaya lain</text></g><path d="M195 70h25 M412 70h25" stroke="#64748b" strokeWidth="2" strokeDasharray="4 3"/></svg><div className="mt-3 grid grid-cols-3 gap-2"><label className="text-[10px] text-slate-600">HPP (Rp)<input type="number" value={cost} onChange={e=>setCost(Math.max(0,Number(e.target.value)))} className="mt-1 w-full rounded-lg border p-2 text-xs"/></label><label className="text-[10px] text-slate-600">Harga jual<input type="number" value={price} onChange={e=>setPrice(Math.max(0,Number(e.target.value)))} className="mt-1 w-full rounded-lg border p-2 text-xs"/></label><label className="text-[10px] text-slate-600">Diskon (%)<input type="number" min="0" max="100" value={discount} onChange={e=>setDiscount(Math.min(100,Math.max(0,Number(e.target.value))))} className="mt-1 w-full rounded-lg border p-2 text-xs"/></label></div><div className="mt-3 grid grid-cols-2 gap-2"><div className="rounded-xl bg-amber-50 p-3"><span className="text-[10px] text-amber-800">Harga setelah diskon</span><b className="block text-lg text-amber-950">{new Intl.NumberFormat("id-ID",{style:"currency",currency:"IDR",maximumFractionDigits:0}).format(net)}</b></div><div className="rounded-xl bg-emerald-50 p-3"><span className="text-[10px] text-emerald-800">Margin kotor</span><b className="block text-lg text-emerald-950">{margin.toFixed(1)}%</b></div></div></>
 :<><svg viewBox="0 0 640 160" role="img" aria-label="Diagram perjalanan pelanggan ritel" className="w-full"><defs><marker id="arr-cust" markerWidth="8" markerHeight="8" refX="6" refY="3" orient="auto"><path d="M0 0 L6 3 L0 6" fill="#64748b"/></marker></defs>{["Kenal","Kunjungan","Pembelian","Loyalitas"].map((v,i)=><g key={v}><circle cx={78+i*160} cy="65" r="39" fill={["#ede9fe","#dbeafe","#cffafe","#dcfce7"][i]}/><text x={78+i*160} y="70" textAnchor="middle" fontSize="13" fontWeight="600" fill="#1e293b">{v}</text>{i<3&&<path d={`M${119+i*160} 65h77`} stroke="#64748b" strokeWidth="2" markerEnd="url(#arr-cust)"/>}</g>)}<text x="320" y="135" textAnchor="middle" fontSize="11" fill="#64748b">Ukur konversi dan pengalaman di setiap tahap</text></svg><div className="mt-3 grid grid-cols-3 gap-2"><label className="text-[10px] text-slate-600">Pengunjung<input type="number" value={visits} onChange={e=>setVisits(Math.max(0,Number(e.target.value)))} className="mt-1 w-full rounded-lg border p-2 text-xs"/></label><label className="text-[10px] text-slate-600">Konversi (%)<input type="number" min="0" max="100" value={conversion} onChange={e=>setConversion(Math.min(100,Math.max(0,Number(e.target.value))))} className="mt-1 w-full rounded-lg border p-2 text-xs"/></label><label className="text-[10px] text-slate-600">Rata-rata belanja<input type="number" value={basket} onChange={e=>setBasket(Math.max(0,Number(e.target.value)))} className="mt-1 w-full rounded-lg border p-2 text-xs"/></label></div><div className="mt-3 rounded-xl bg-violet-50 p-3"><span className="text-[10px] text-violet-800">Perkiraan omzet skenario</span><b className="ml-2 text-xl text-violet-950">{new Intl.NumberFormat("id-ID",{style:"currency",currency:"IDR",maximumFractionDigits:0}).format(revenue)}</b><p className="mt-1 text-[10px] text-violet-800">Pengunjung × tingkat konversi × rata-rata nilai transaksi.</p></div></>}
 </div><p className="mt-2 text-[10px] leading-5 text-slate-500">Angka pada lab adalah contoh latihan yang dapat diubah, bukan data aktual toko. Diagram merupakan ilustrasi konsep, bukan foto produk atau bukti lapangan.</p></div>;
}

function renderInline(text:string){
 const tokenPattern=/(\*\*[^*]+\*\*|__[^_]+__|\*[^*]+\*|_[^_]+_)/g;
 return text.split(tokenPattern).map((part,i)=>{
  if((part.startsWith("**")&&part.endsWith("**"))||(part.startsWith("__")&&part.endsWith("__"))) return <strong key={i} className="font-semibold text-slate-900">{part.slice(2,-2)}</strong>;
  if((part.startsWith("*")&&part.endsWith("*"))||(part.startsWith("_")&&part.endsWith("_"))) return <em key={i} className="italic text-slate-700">{part.slice(1,-1)}</em>;
  return part;
 });
}
function FormattedLesson({content}:{content:string}){
 const lines=content.replace(/\r/g,"").split("\n");
 const blocks:ReactNode[]=[];let list:string[]=[];let listType:"ul"|"ol"="ul";let paragraph:string[]=[];
 const flushList=()=>{if(!list.length)return;const Tag=listType;blocks.push(<Tag key={blocks.length} className={Tag==="ul"?"my-3 list-disc space-y-1.5 pl-6 marker:text-cyan-600":"my-3 list-decimal space-y-1.5 pl-6 marker:font-semibold marker:text-cyan-700"}>{list.map((item,i)=><li key={i} className="pl-1 text-[13px] leading-7 text-slate-700">{renderInline(item)}</li>)}</Tag>);list=[];};
 const flushParagraph=()=>{if(!paragraph.length)return;blocks.push(<p key={blocks.length} className="my-3 text-[13px] leading-7 text-slate-700">{paragraph.map((line,i)=><Fragment key={i}>{i>0&&" "}{renderInline(line)}</Fragment>)}</p>);paragraph=[];};
 const flush=()=>{flushParagraph();flushList();};
 for(let i=0;i<lines.length;i++){
  const line=lines[i].trim();
  if(!line){flush();continue;}
  if(/^[-*_]{3,}$/.test(line)){flush();blocks.push(<hr key={i} className="my-5 border-slate-200"/>);continue;}
  const heading=line.match(/^(#{1,4})\s+(.+)$/);
  if(heading){flush();const level=heading[1].length;const cls=level===1?"mb-3 mt-6 text-xl font-bold tracking-tight text-slate-950":level===2?"mb-2 mt-5 text-base font-bold text-slate-900":level===3?"mb-2 mt-4 text-sm font-bold text-slate-800":"mb-2 mt-3 text-[13px] font-bold text-slate-800";blocks.push(level===1?<h2 key={i} className={cls}>{renderInline(heading[2])}</h2>:level===2?<h3 key={i} className={cls}>{renderInline(heading[2])}</h3>:level===3?<h4 key={i} className={cls}>{renderInline(heading[2])}</h4>:<h5 key={i} className={cls}>{renderInline(heading[2])}</h5>);continue;}
  const bullet=line.match(/^\s*[-*+]\s+(.+)$/),numbered=line.match(/^\s*\d+[.)]\s+(.+)$/);
  if(bullet||numbered){flushParagraph();const type=numbered?"ol":"ul";if(list.length&&listType!==type)flushList();listType=type;list.push((bullet??numbered)![1]);continue;}
  if(line.startsWith(">")){flush();blocks.push(<blockquote key={i} className="my-3 border-l-4 border-cyan-300 bg-cyan-50/70 px-4 py-3 text-[13px] italic leading-7 text-slate-700">{renderInline(line.replace(/^>\s?/,""))}</blockquote>);continue;}
  if(line.includes("|")&&i+1<lines.length&&/^\s*\|?\s*:?-{3,}/.test(lines[i+1])){flush();const cells=(v:string)=>v.trim().replace(/^\|/,"").replace(/\|$/,"").split("|").map(x=>x.trim());const headers=cells(line);i+=2;const rows:string[][]=[];while(i<lines.length&&lines[i].includes("|")&&lines[i].trim()){rows.push(cells(lines[i]));i++;}i--;blocks.push(<div key={blocks.length} className="my-4 overflow-x-auto rounded-xl border border-slate-200"><table className="min-w-full border-collapse text-left text-xs"><thead className="bg-slate-50"><tr>{headers.map((h,j)=><th key={j} className="border-b border-slate-200 px-3 py-2 font-bold text-slate-800">{renderInline(h)}</th>)}</tr></thead><tbody>{rows.map((row,j)=><tr key={j} className="even:bg-slate-50/70">{headers.map((_,k)=><td key={k} className="border-b border-slate-100 px-3 py-2 leading-6 text-slate-700">{renderInline(row[k]??"")}</td>)}</tr>)}</tbody></table></div>);continue;}
  paragraph.push(line);
 }
 flush();return <article className="lesson-content max-w-none">{blocks}</article>;
}
function CourseAssessment({client,userId,assessment}:{client:SupabaseClient|null;userId:string;assessment:Assessment}){
 const [answers,setAnswers]=useState<Record<string,string>>({});
 const [result,setResult]=useState<{score:number;passed:boolean;answers:Record<string,string>}|null>(null);
 const [busy,setBusy]=useState(false);
 const [notice,setNotice]=useState("");
 const correctCount=assessment.questions.filter(q=>q.options.some(o=>o.id===answers[q.id]&&o.correct)).length;
 async function submit(){
  if(!client||assessment.questions.some(q=>!answers[q.id])){setNotice("Jawab seluruh pertanyaan sebelum mengirim.");return;}
  const score=Math.round(correctCount/assessment.questions.length*100),passed=score>=assessment.passing_score;
  setBusy(true);setNotice("");
  const {error}=await client.from("retail_learning_assessment_attempts").insert({assessment_id:assessment.id,user_id:userId,answers,score,passed});
  setBusy(false);
  if(error){setNotice("Jawaban belum tersimpan: "+error.message);return;}
  setResult({score,passed,answers:{...answers}});
 }
 return <section className="mt-5 rounded-2xl border border-emerald-100 bg-emerald-50/40 p-4">
  <div className="flex flex-wrap items-center justify-between gap-2"><div><div className="text-[10px] font-bold tracking-[.15em] text-emerald-700">COURSE CHECKPOINT</div><h4 className="mt-1 text-sm font-bold text-slate-900">{assessment.title}</h4></div><span className="rounded-full bg-white px-3 py-1 text-[10px] font-semibold text-emerald-800">{assessment.questions.length} soal · lulus {assessment.passing_score}</span></div>
  <div className="mt-3 space-y-3">{assessment.questions.map((q,i)=><div key={q.id} className="rounded-xl border border-emerald-100 bg-white p-3"><p className="text-xs font-semibold leading-5 text-slate-800">{i+1}. {q.prompt}</p><div className="mt-2 space-y-2">{q.options.map(o=><label key={o.id} className={"flex cursor-pointer gap-2 rounded-lg border p-2.5 text-xs "+(result?.answers[q.id]===o.id?"border-emerald-300 bg-emerald-50":"border-slate-100") }><input type="radio" name={assessment.id+"-"+q.id} disabled={!!result} checked={answers[q.id]===o.id} onChange={()=>setAnswers(prev=>({...prev,[q.id]:o.id}))}/><span>{o.label}</span></label>)}</div>
  {result&&<div className="mt-2 rounded-lg bg-slate-50 p-2.5 text-[11px] leading-5"><b>Jawaban benar:</b> {q.options.find(o=>o.correct)?.label}<p className="mt-1 text-slate-600">{q.options.find(o=>o.correct)?.explanation}</p></div>}</div>)}</div>
  {result?<div className="mt-3 flex flex-wrap items-center justify-between gap-2 rounded-xl bg-white p-3"><div><b className="text-sm">Nilai {result.score}/100</b><p className="text-[11px] text-slate-600">{result.passed?"Lulus checkpoint. Hasil tersimpan ke akun.":"Belum lulus. Pelajari pembahasan lalu ulangi evaluasi."}</p></div><button onClick={()=>{setAnswers({});setResult(null);setNotice("")}} className="rounded-lg border border-slate-200 px-3 py-2 text-[11px] font-semibold">Ulangi evaluasi</button></div>:<button onClick={()=>void submit()} disabled={busy||assessment.questions.some(q=>!answers[q.id])} className="mt-3 rounded-lg bg-emerald-700 px-4 py-2.5 text-xs font-semibold text-white disabled:opacity-40">{busy?"Menyimpan…":"Kirim evaluasi"}</button>}
  {notice&&<p className="mt-2 text-[11px] text-rose-700">{notice}</p>}
 </section>;
}

const capstoneStages=[
 {title:"Konsep & model bisnis",prompt:"Tentukan format ritel, proposisi nilai, masalah pelanggan yang diselesaikan, produk utama, keunggulan, dan model pendapatan. Jelaskan asumsi awal."},
 {title:"Riset pasar & pelanggan",prompt:"Tentukan target segmen, kebutuhan, ukuran pasar yang dapat dijangkau, kompetitor, metode riset, dan bukti yang perlu dikumpulkan."},
 {title:"Lokasi & pengalaman toko",prompt:"Pilih lokasi/kanal, jelaskan trade area, akses, layout, alur pelanggan, kapasitas, dan alasan pemilihan berdasarkan kriteria."},
 {title:"Produk, pemasok & stok",prompt:"Susun kategori dan assortment awal, kriteria pemasok, kebijakan pembelian, lead time, safety stock, dan proses penerimaan."},
 {title:"Operasi, SDM & layanan",prompt:"Buat alur buka-tutup toko, SOP kasir dan layanan, struktur tim, roster, pelatihan, kontrol mutu, dan penanganan keluhan."},
 {title:"Harga, modal & keuangan",prompt:"Buat asumsi modal awal, HPP, harga, margin kontribusi, biaya tetap/variabel, proyeksi arus kas, BEP, dan skenario risiko."},
 {title:"Rencana peluncuran & KPI",prompt:"Susun timeline 90 hari, anggaran peluncuran, dashboard KPI, risiko utama, pemilik tindakan, kriteria go/no-go, dan rencana evaluasi."}
];
function RetailCapstone({client,userId}:{client:SupabaseClient|null;userId:string}){
 const [projectId,setProjectId]=useState("");
 const [projectTitle,setProjectTitle]=useState("Rencana Bisnis Ritel Saya");
 const [stageWork,setStageWork]=useState<Record<string,string>>({});
 const [stage,setStage]=useState(0);
 const [loading,setLoading]=useState(true);
 const [saving,setSaving]=useState(false);
 const [notice,setNotice]=useState("");
 useEffect(()=>{let alive=true;(async()=>{
  if(!client){setLoading(false);return;}
  const {data,error}=await client.from("retail_learning_capstone_projects").select("id,title,current_stage,stage_work,status").eq("user_id",userId).order("updated_at",{ascending:false}).limit(1).maybeSingle();
  if(!alive)return;
  if(error)setNotice("Proyek akhir belum dapat dimuat.");
  else if(data){setProjectId(data.id);setProjectTitle(data.title);setStageWork((data.stage_work??{}) as Record<string,string>);setStage(Math.max(0,Math.min(6,(data.current_stage??1)-1)));if(data.status==="submitted")setNotice("Proyek akhir sudah dikirim. Anda tetap dapat memperbarui rancangan.");}
  setLoading(false);
 })();return()=>{alive=false}},[client,userId]);
 const completed=capstoneStages.filter((_,i)=>(stageWork[String(i)]??"").trim().length>=80).length;
 async function save(submit=false){
  if(!client)return;
  if(submit&&completed!==7){setNotice("Lengkapi seluruh 7 tahap (minimal 80 karakter per tahap) sebelum mengirim proyek akhir.");return;}
  setSaving(true);setNotice("");
  const payload={user_id:userId,title:projectTitle.trim()||"Rencana Bisnis Ritel Saya",current_stage:stage+1,stage_work:stageWork,status:submit?"submitted":"in_progress",updated_at:new Date().toISOString()};
  const result=projectId
   ? await client.from("retail_learning_capstone_projects").update(payload).eq("id",projectId).eq("user_id",userId).select("id").single()
   : await client.from("retail_learning_capstone_projects").insert(payload).select("id").single();
  setSaving(false);
  if(result.error){setNotice("Gagal menyimpan proyek: "+result.error.message);return;}
  if(!projectId)setProjectId(result.data.id);
  setNotice(submit?"Proyek akhir berhasil dikirim dan tersimpan.":"Tahap proyek berhasil disimpan ke akun.");
 }
 const current=capstoneStages[stage];
 return <section className="panel soft-glow rounded-2xl p-5 sm:p-7">
  <div className="flex flex-wrap items-start justify-between gap-3">
   <div><div className="text-[10px] font-bold tracking-[.18em] text-violet-700">FINAL CAPSTONE · RETAIL BUSINESS BUILDER</div><h2 className="mt-1 font-display text-xl font-bold">Bangun bisnis ritel dari nol</h2><p className="mt-2 max-w-2xl text-xs leading-6 text-slate-500">Proyek akhir lintas Semester I–VII. Rancang bisnis, uji asumsi, susun operasi, hitung kelayakan, lalu siapkan rencana peluncuran. Pekerjaan tersimpan ke akun.</p></div>
   <div className="rounded-xl bg-violet-50 px-3 py-2 text-right"><div className="text-[10px] text-violet-700">Tahap lengkap</div><div className="font-display text-xl font-bold text-violet-900">{completed}/7</div></div>
  </div>
  <label className="mt-5 block text-[11px] font-semibold text-slate-600">Nama proyek<input value={projectTitle} onChange={e=>setProjectTitle(e.target.value)} className="mt-1 w-full rounded-xl border border-slate-200 bg-white px-3 py-2.5 text-sm font-normal outline-none focus:border-violet-400"/></label>
  <div className="mt-4 grid grid-cols-7 gap-1.5">{capstoneStages.map((s,i)=><button key={s.title} onClick={()=>setStage(i)} title={s.title} className={"h-2.5 rounded-full "+((stageWork[String(i)]??"").trim().length>=80?"bg-emerald-500":stage===i?"bg-violet-500":"bg-slate-200")}/>)}</div>
  <div className="mt-4 flex flex-wrap gap-2">{capstoneStages.map((s,i)=><button key={s.title} onClick={()=>setStage(i)} className={"rounded-lg border px-2.5 py-2 text-[10px] font-semibold "+(stage===i?"border-violet-500 bg-violet-50 text-violet-800":"border-slate-200 bg-white text-slate-500")}>{i+1}. {s.title}</button>)}</div>
  <div className="mt-4 rounded-xl border border-slate-200 bg-white p-4">
   <div className="text-[10px] font-bold tracking-wider text-violet-700">TAHAP {stage+1} DARI 7</div>
   <h3 className="mt-1 text-base font-bold text-slate-900">{current.title}</h3>
   <p className="mt-2 text-xs leading-6 text-slate-600">{current.prompt}</p>
   <textarea rows={7} value={stageWork[String(stage)]??""} onChange={e=>setStageWork(prev=>({...prev,[String(stage)]:e.target.value}))} placeholder="Tulis analisis, data/asumsi, keputusan, alasan, risiko, dan langkah tindak lanjut..." className="mt-3 w-full resize-y rounded-xl border border-slate-200 bg-slate-50 p-3 text-xs leading-6 outline-none focus:border-violet-400"/>
   <div className="mt-2 flex flex-wrap items-center justify-between gap-2"><span className="text-[10px] text-slate-500">{(stageWork[String(stage)]??"").trim().length} karakter · target minimal 80 karakter</span><div className="flex gap-2"><button onClick={()=>setStage(Math.max(0,stage-1))} disabled={stage===0} className="rounded-lg border border-slate-200 px-3 py-2 text-[11px] font-semibold disabled:opacity-40">Sebelumnya</button><button onClick={()=>setStage(Math.min(6,stage+1))} disabled={stage===6} className="rounded-lg bg-slate-800 px-3 py-2 text-[11px] font-semibold text-white disabled:opacity-40">Tahap berikutnya</button></div></div>
  </div>
  <div className="mt-4 flex flex-wrap gap-2"><button onClick={()=>void save(false)} disabled={saving||loading} className="rounded-xl bg-violet-600 px-4 py-2.5 text-xs font-semibold text-white disabled:opacity-50">{saving?"Menyimpan…":"Simpan progres proyek"}</button><button onClick={()=>void save(true)} disabled={saving||loading||completed!==7} className="rounded-xl border border-emerald-300 bg-emerald-50 px-4 py-2.5 text-xs font-semibold text-emerald-800 disabled:opacity-40">Kirim proyek akhir</button></div>
  {notice&&<p className="mt-3 rounded-lg bg-slate-50 p-3 text-xs text-slate-600">{notice}</p>}
  <p className="mt-3 text-[10px] leading-5 text-slate-500">Rubrik evaluasi: kelayakan pasar 20%, konsistensi operasi 20%, kelayakan keuangan 25%, pengalaman pelanggan 15%, mitigasi risiko 10%, dan kualitas rencana eksekusi 10%. Pengiriman tersimpan sebagai status submitted; penilaian akademik final tetap memerlukan reviewer.</p>
 </section>;
}


function ChapterMedia({title}:{title:string}) {
 const topic=title.toLowerCase();
 const visuals = /stok|persediaan|gudang|supply|logistik|rantai pasok/.test(topic)
  ? [{label:"Operasi gudang & stok",src:"https://images.unsplash.com/photo-1586528116311-ad8dd3c8310d?auto=format&fit=crop&w=900&q=80"},{label:"Pengelolaan produk",src:"https://images.unsplash.com/photo-1607082349566-187342175e2f?auto=format&fit=crop&w=900&q=80"}]
  : /kasir|penjualan|pos|transaksi|pembayaran/.test(topic)
  ? [{label:"Transaksi ritel",src:"https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?auto=format&fit=crop&w=900&q=80"},{label:"Pengalaman pelanggan",src:"https://images.unsplash.com/photo-1441986300917-64674bd600d8?auto=format&fit=crop&w=900&q=80"}]
  : /merchandise|display|layout|tata letak|visual/.test(topic)
  ? [{label:"Display dan merchandising",src:"https://images.unsplash.com/photo-1441986300917-64674bd600d8?auto=format&fit=crop&w=900&q=80"},{label:"Pengalaman toko",src:"https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?auto=format&fit=crop&w=900&q=80"}]
  : [{label:"Lingkungan bisnis ritel",src:"https://images.unsplash.com/photo-1604719312566-8912e9c8a213?auto=format&fit=crop&w=900&q=80"},{label:"Operasi toko modern",src:"https://images.unsplash.com/photo-1441986300917-64674bd600d8?auto=format&fit=crop&w=900&q=80"}];
 const videoQuery=encodeURIComponent("retail management "+title+" tutorial case study");
 return <section className="mt-4 rounded-xl border border-indigo-100 bg-white p-3">
  <div className="flex flex-wrap items-center justify-between gap-2"><div><p className="text-[10px] font-bold tracking-wider text-indigo-700">MEDIA PEMBELAJARAN</p><p className="mt-1 text-xs text-slate-600">Visual konteks untuk menghubungkan teori dengan praktik toko.</p></div><a href={"https://www.youtube.com/results?search_query="+videoQuery} target="_blank" rel="noreferrer" className="rounded-lg bg-indigo-600 px-3 py-2 text-[10px] font-semibold text-white">Cari video pembelajaran ↗</a></div>
  <div className="mt-3 grid grid-cols-2 gap-2">{visuals.map(item=><figure key={item.label} className="overflow-hidden rounded-lg border border-slate-100 bg-slate-50"><img src={item.src} alt={item.label} loading="lazy" onError={event=>{const img=event.currentTarget;if(!img.dataset.fallback){img.dataset.fallback="1";img.src="https://images.unsplash.com/photo-1441986300917-64674bd600d8?auto=format&fit=crop&w=900&q=80";}else{img.style.display="none";}}} className="h-28 w-full object-cover"/><figcaption className="p-2 text-[10px] font-medium text-slate-600">{item.label}</figcaption></figure>)}</div>
  <p className="mt-2 text-[9px] leading-4 text-slate-400">Video dibuka melalui hasil pencarian YouTube berdasarkan judul bab; belum merupakan video yang dikurasi atau diverifikasi ORBITRA.</p>
 </section>;
}



function buildRetailRounds(courseTitle:string,chapterTitle:string){
 const t=(courseTitle+" "+chapterTitle).toLowerCase();
 if(/stok|persediaan|inventory|gudang|logistik|rantai pasok|pengadaan/.test(t)) return [
 {title:"Stok menumpuk",brief:"SKU utama memiliki stok 45 hari, sedangkan kecepatan penjualan turun. Pemasok menawarkan diskon pembelian besar.",question:"Apa keputusan terbaik?",options:[{label:"Tambah stok karena ada diskon",score:0,feedback:"Diskon pembelian dapat mengikat modal dan menambah risiko stok mati."},{label:"Analisis sell-through, usia stok, dan kebutuhan pemesanan ulang sebelum bertindak",score:100,feedback:"Tepat. Keputusan pembelian harus memakai data permintaan, lead time, safety stock, dan usia persediaan."},{label:"Hentikan seluruh pembelian tanpa melihat SKU",score:35,feedback:"Terlalu umum. SKU cepat laku tetap perlu dijaga ketersediaannya."}]},
 {title:"Risiko kehabisan stok",brief:"Produk terlaris tinggal 2 hari stok, sedangkan lead time pemasok 5 hari.",question:"Apa tindakan paling tepat?",options:[{label:"Tunggu sampai stok habis",score:0,feedback:"Risiko lost sales dan pelanggan beralih ke pesaing meningkat."},{label:"Cari pasokan alternatif yang lolos standar mutu dan hitung biaya percepatan",score:100,feedback:"Benar. Lindungi ketersediaan sambil membandingkan biaya, mutu, dan keandalan pemasok."},{label:"Pesan jumlah maksimum tanpa menghitung permintaan",score:30,feedback:"Pemesanan darurat tetap harus dibatasi oleh proyeksi permintaan dan kapasitas."}]},
 {title:"Akurasi persediaan",brief:"Sistem mencatat 120 unit, tetapi hitung fisik hanya menemukan 96 unit.",question:"Langkah pertama?",options:[{label:"Ubah angka sistem tanpa investigasi",score:20,feedback:"Koreksi harus memiliki jejak audit dan penyebab selisih."},{label:"Hitung ulang, telusuri transaksi, penerimaan, retur, dan potensi shrinkage",score:100,feedback:"Tepat. Rekonsiliasi fisik dan sistem harus disertai analisis akar masalah."},{label:"Abaikan selisih kecil",score:0,feedback:"Selisih berulang dapat menjadi kerugian material dan indikator kontrol lemah."}]}
 ];
 if(/harga|keuangan|akuntansi|biaya|modal|anggaran|ekonomi|margin|pajak/.test(t)) return [
 {title:"Margin tertekan",brief:"HPP produk Rp60.000 dan harga jual Rp100.000. Tim mengusulkan diskon 30%.",question:"Bagaimana menilai promo?",options:[{label:"Setujui karena omzet akan naik",score:0,feedback:"Omzet bukan laba. Diskon memangkas margin kontribusi."},{label:"Hitung margin neto, titik impas volume tambahan, dan uji promo terbatas",score:100,feedback:"Benar. Evaluasi margin setelah diskon serta tambahan volume yang dibutuhkan untuk menutup penurunan margin."},{label:"Tolak semua diskon tanpa analisis",score:35,feedback:"Promo bisa bermanfaat jika dampak volume, stok, dan retensi menutup biaya diskon."}]},
 {title:"Arus kas",brief:"Penjualan meningkat, tetapi kas menipis karena banyak piutang dan stok lambat bergerak.",question:"Apa prioritas manajer?",options:[{label:"Fokus hanya pada laporan omzet",score:0,feedback:"Omzet tidak sama dengan kas yang tersedia."},{label:"Percepat penagihan, kendalikan pembelian, dan susun proyeksi kas mingguan",score:100,feedback:"Tepat. Modal kerja dan arus kas harus dikelola terpisah dari laba akuntansi."},{label:"Ambil utang baru tanpa proyeksi",score:20,feedback:"Pendanaan baru tanpa proyeksi dapat memperbesar beban dan risiko."}]},
 {title:"Titik impas",brief:"Biaya tetap naik 15% setelah toko memperpanjang jam operasional.",question:"Apa analisis sebelum memutuskan?",options:[{label:"Hitung ulang BEP dan kontribusi per transaksi untuk beberapa skenario",score:100,feedback:"Tepat. Keputusan jam operasional perlu diuji terhadap tambahan penjualan dan biaya."},{label:"Pertahankan jam panjang karena terlihat ramai",score:20,feedback:"Keramaian tidak otomatis menutup biaya tambahan."},{label:"Naikkan semua harga tanpa analisis elastisitas",score:0,feedback:"Kenaikan harga perlu mempertimbangkan pelanggan, pesaing, dan sensitivitas permintaan."}]}
 ];
 if(/pemasaran|marketing|promosi|pelanggan|customer|brand|digital|e-commerce/.test(t)) return [
 {title:"Konversi turun",brief:"Traffic toko online naik 35%, tetapi rasio checkout turun dari 4% menjadi 2,5%.",question:"Apa langkah awal?",options:[{label:"Tambah anggaran iklan tanpa memeriksa funnel",score:0,feedback:"Traffic tambahan tidak menyelesaikan hambatan checkout."},{label:"Analisis funnel, biaya pengiriman, halaman produk, dan kegagalan pembayaran",score:100,feedback:"Tepat. Temukan titik drop-off sebelum mengubah anggaran akuisisi."},{label:"Diskon semua produk secara permanen",score:25,feedback:"Diskon menyeluruh mengorbankan margin dan belum tentu mengatasi hambatan."}]},
 {title:"Retensi pelanggan",brief:"Pelanggan baru meningkat, tetapi pembelian ulang turun selama dua bulan.",question:"Strategi yang lebih tepat?",options:[{label:"Segmentasi cohort, telusuri keluhan, lalu uji program retensi",score:100,feedback:"Benar. Retensi perlu ditangani berdasarkan perilaku dan penyebab churn."},{label:"Hanya mengejar pelanggan baru",score:20,feedback:"Akuisisi saja dapat membuat biaya pemasaran terus meningkat."},{label:"Kirim pesan promosi yang sama setiap hari",score:0,feedback:"Komunikasi berlebihan berisiko menurunkan kepercayaan dan engagement."}]},
 {title:"Evaluasi kampanye",brief:"Kampanye menghasilkan banyak klik, tetapi penjualan tambahan belum jelas.",question:"Metrik apa yang perlu diprioritaskan?",options:[{label:"Impresi saja",score:0,feedback:"Impresi tidak menunjukkan dampak bisnis."},{label:"Incremental conversion, CAC, ROAS, margin, dan kelompok pembanding",score:100,feedback:"Tepat. Ukur hasil tambahan dan profitabilitas, bukan hanya vanity metrics."},{label:"Jumlah pengikut media sosial",score:15,feedback:"Pengikut tidak selalu berkorelasi dengan penjualan."}]}
 ];
 if(/sdm|sumber daya manusia|karyawan|kepemimpinan|organisasi|layanan|service|operasi|sop/.test(t)) return [
 {title:"Kapasitas tim",brief:"Antrean meningkat pada jam puncak, sementara tugas pengisian rak juga tertunda.",question:"Apa tindakan operasional?",options:[{label:"Atur tenaga lintas tugas berdasarkan SOP dan data jam sibuk",score:100,feedback:"Tepat. Penjadwalan berbasis beban kerja menjaga layanan tanpa mengabaikan tugas penting."},{label:"Biarkan antrean sampai reda sendiri",score:0,feedback:"Waktu tunggu dapat menurunkan kepuasan dan meningkatkan transaksi batal."},{label:"Tambah lembur tanpa menghitung kebutuhan",score:25,feedback:"Lembur perlu dikendalikan dan bukan pengganti perencanaan kapasitas."}]},
 {title:"Keluhan pelanggan",brief:"Pelanggan mengeluh karena harga rak berbeda dengan harga di kasir.",question:"Bagaimana menangani?",options:[{label:"Dengarkan, verifikasi label dan sistem, selesaikan sesuai kebijakan, lalu cegah pengulangan",score:100,feedback:"Benar. Pemulihan layanan perlu menyelesaikan kasus dan memperbaiki proses."},{label:"Salahkan pelanggan",score:0,feedback:"Sikap defensif memperburuk pengalaman dan reputasi."},{label:"Hapus keluhan tanpa tindak lanjut",score:0,feedback:"Keluhan adalah sinyal untuk perbaikan proses."}]},
 {title:"Kinerja karyawan",brief:"Produktivitas satu shift turun, tetapi target dan beban kerja antarshift tidak seimbang.",question:"Apa keputusan yang adil?",options:[{label:"Bandingkan KPI dengan konteks beban, jadwal, pelatihan, dan sumber daya",score:100,feedback:"Tepat. Evaluasi kinerja harus menggunakan indikator terukur dan konteks operasional."},{label:"Berikan sanksi berdasarkan satu hari",score:0,feedback:"Satu observasi tidak cukup untuk menyimpulkan kinerja."},{label:"Turunkan target semua shift tanpa analisis",score:25,feedback:"Target perlu realistis tetapi tetap terkait standar layanan dan produktivitas."}]}
 ];
 return [
 {title:"Analisis masalah",brief:"Cabang mengalami penurunan kinerja. Data penjualan, pelanggan, proses, dan biaya tersedia tetapi belum dianalisis.",question:"Apa langkah pertama?",options:[{label:"Pilih solusi berdasarkan intuisi saja",score:0,feedback:"Keputusan perlu didasarkan pada bukti dan definisi masalah yang jelas."},{label:"Tetapkan indikator, validasi data, dan cari akar penyebab sebelum memilih solusi",score:100,feedback:"Tepat. Diagnosis berbasis data mencegah solusi yang salah sasaran."},{label:"Terapkan semua perubahan sekaligus",score:20,feedback:"Perubahan serentak menyulitkan evaluasi dampak dan atribusi hasil."}]},
 {title:"Uji solusi",brief:"Tim memiliki dua alternatif perbaikan dengan biaya dan risiko berbeda.",question:"Bagaimana memilih?",options:[{label:"Bandingkan manfaat, biaya, risiko, dan dampak pelanggan melalui uji terukur",score:100,feedback:"Benar. Gunakan kriteria keputusan dan pilot sebelum skala penuh."},{label:"Pilih opsi yang paling cepat tanpa pengukuran",score:25,feedback:"Kecepatan penting tetapi harus diseimbangkan dengan hasil dan risiko."},{label:"Tunda tanpa batas",score:0,feedback:"Penundaan tanpa rencana mempertahankan masalah."}]},
 {title:"Evaluasi hasil",brief:"Perbaikan sudah berjalan satu bulan. Sebagian KPI membaik, sebagian lainnya turun.",question:"Apa tindak lanjut?",options:[{label:"Tinjau KPI, efek samping, dan umpan balik; iterasi atau hentikan berdasarkan bukti",score:100,feedback:"Tepat. Evaluasi berkala memastikan perbaikan berkelanjutan dan mencegah dampak samping."},{label:"Nyatakan sukses hanya dari satu KPI",score:15,feedback:"Kinerja perlu dinilai secara seimbang."},{label:"Hentikan semua program tanpa diagnosis",score:0,feedback:"Perlu identifikasi komponen yang berhasil dan gagal."}]}
 ];
}

function RetailDecisionGame({courseTitle,chapterTitle}:{courseTitle:string;chapterTitle:string}){
 const retailGameRounds=useMemo(()=>buildRetailRounds(courseTitle,chapterTitle),[courseTitle,chapterTitle]);
 const [round,setRound]=useState(0),[score,setScore]=useState(0),[choice,setChoice]=useState<number|null>(null),[finished,setFinished]=useState(false);
 const current=retailGameRounds[round];
 function next(){if(choice===null)return;setScore(v=>v+current.options[choice].score);if(round===retailGameRounds.length-1)setFinished(true);else{setRound(v=>v+1);setChoice(null);}}
 function reset(){setRound(0);setScore(0);setChoice(null);setFinished(false);}
 return <section className="mt-5 rounded-2xl border border-violet-200 bg-gradient-to-br from-violet-50 via-white to-cyan-50 p-4 sm:p-5">
  <div className="flex items-center justify-between gap-2"><div><p className="text-[10px] font-bold tracking-[.16em] text-violet-700">ORBITRA RETAIL QUEST</p><h4 className="mt-1 text-base font-bold text-slate-900">Game keputusan manajer toko</h4></div><span className="rounded-full bg-white px-3 py-1 text-[10px] font-bold text-violet-700">3 ronde · skor 0–300</span></div>
  {!finished?<><div className="mt-3 flex gap-1.5">{retailGameRounds.map((r,i)=><div key={r.title} className={"h-1.5 flex-1 rounded-full "+(i<=round?"bg-violet-500":"bg-slate-200")}/>)}</div>
   <div className="mt-4 rounded-xl border border-violet-100 bg-white p-3"><div className="flex items-center justify-between"><span className="text-[10px] font-bold text-violet-700">RONDE {round+1}/3</span><span className="text-[10px] text-slate-500">Skor sementara {score}</span></div><h5 className="mt-2 text-sm font-bold text-slate-900">{current.title}</h5><p className="mt-2 text-xs leading-6 text-slate-700">{current.brief}</p><p className="mt-3 text-xs font-bold text-slate-800">{current.question}</p>
    <div className="mt-2 space-y-2">{current.options.map((o,i)=><button key={o.label} disabled={choice!==null} onClick={()=>setChoice(i)} className={"w-full rounded-lg border p-3 text-left text-xs leading-5 "+(choice===i?"border-violet-400 bg-violet-50 font-semibold":"border-slate-200 bg-white hover:border-violet-200")}>{o.label}</button>)}</div>
    {choice!==null&&<div className={"mt-3 rounded-lg p-3 text-xs leading-5 "+(current.options[choice].score===100?"bg-emerald-50 text-emerald-900":"bg-amber-50 text-amber-900")}><b>{current.options[choice].score===100?"Keputusan tepat":"Perlu diperbaiki"} · +{current.options[choice].score} poin</b><p className="mt-1">{current.options[choice].feedback}</p></div>}
    <button disabled={choice===null} onClick={next} className="mt-3 w-full rounded-lg bg-violet-700 px-4 py-3 text-xs font-bold text-white disabled:opacity-40">{round===2?"Lihat hasil akhir":"Lanjut ronde berikutnya"}</button>
   </div></>:<div className="mt-4 rounded-xl border border-violet-100 bg-white p-4 text-center"><p className="text-[10px] font-bold tracking-wider text-violet-700">HASIL MISI</p><p className="mt-2 text-3xl font-bold text-slate-900">{score+ (choice===null?0:current.options[choice].score)} / 300</p><p className="mt-2 text-xs text-slate-600">{score+(choice===null?0:current.options[choice].score)>=240?"Manajer andal! Keputusan Anda menjaga stok, margin, dan layanan.":score+(choice===null?0:current.options[choice].score)>=150?"Cukup baik. Tinjau lagi dampak keputusan terhadap modal dan pelanggan.":"Perlu latihan lagi. Pelajari arus stok, margin, dan kapasitas layanan."}</p><button onClick={reset} className="mt-4 rounded-lg bg-violet-700 px-4 py-2.5 text-xs font-bold text-white">Main lagi</button></div>}
 </section>;
}


const enterpriseGameDomains=[
 {name:"Operasional & Persediaan",key:"inventory"},
 {name:"Keuangan & Akuntansi",key:"finance"},
 {name:"Pemasaran & Pelanggan",key:"marketing"},
 {name:"SDM & Kepemimpinan",key:"people"},
 {name:"Strategi & Analisis",key:"strategy"},
 {name:"Digital & E-commerce",key:"digital"},
 {name:"Pengalaman Pelanggan",key:"service"}
];
function AllRetailGame(){
 const rounds=useMemo(()=>enterpriseGameDomains.map(d=>({domain:d.name,scenario:buildRetailRounds(d.key,d.key)[0]})),[]);
 const [round,setRound]=useState(0),[answers,setAnswers]=useState<Record<number,number>>({}),[submitted,setSubmitted]=useState(false);
 const current=rounds[round],selected=answers[round];
 const score=rounds.reduce((sum,r,i)=>sum+(answers[i]===undefined?0:r.scenario.options[answers[i]].score),0);
 function reset(){setRound(0);setAnswers({});setSubmitted(false);}
 return <section className="rounded-2xl border border-violet-200 bg-gradient-to-br from-violet-50 via-white to-cyan-50 p-4 sm:p-5">
  <div className="flex flex-wrap items-center justify-between gap-2"><div><p className="text-[10px] font-bold tracking-[.16em] text-violet-700">ORBITRA GRAND SIMULATION</p><h3 className="mt-1 text-base font-bold text-slate-900">Bangun & kelola bisnis ritel</h3><p className="mt-1 text-xs text-slate-600">Satu perjalanan lintas 7 disiplin ilmu bisnis.</p></div><span className="rounded-full bg-white px-3 py-1 text-[10px] font-bold text-violet-700">7 tantangan</span></div>
  {!submitted?<><div className="mt-4 flex gap-1">{rounds.map((r,i)=><div key={r.domain} className={"h-1.5 flex-1 rounded-full "+(answers[i]!==undefined?"bg-emerald-500":i===round?"bg-violet-500":"bg-slate-200")}/>)}</div>
   <div className="mt-3 rounded-xl border border-violet-100 bg-white p-3"><div className="flex items-center justify-between gap-2"><span className="text-[10px] font-bold text-violet-700">TANTANGAN {round+1}/7</span><span className="text-[10px] text-slate-500">Skor {score}/700</span></div><p className="mt-2 text-[10px] font-bold uppercase tracking-wide text-slate-500">{current.domain}</p><h4 className="mt-1 text-sm font-bold text-slate-900">{current.scenario.title}</h4><p className="mt-2 text-xs leading-6 text-slate-700">{current.scenario.brief}</p><p className="mt-3 text-xs font-bold text-slate-800">{current.scenario.question}</p><div className="mt-2 space-y-2">{current.scenario.options.map((o,i)=><button key={o.label} onClick={()=>setAnswers(v=>({...v,[round]:i}))} className={"w-full rounded-lg border p-3 text-left text-xs leading-5 "+(selected===i?"border-violet-400 bg-violet-50 font-semibold":"border-slate-200 bg-white")}>{o.label}</button>)}</div>{selected!==undefined&&<div className={"mt-3 rounded-lg p-3 text-xs leading-5 "+(current.scenario.options[selected].score===100?"bg-emerald-50 text-emerald-900":"bg-amber-50 text-amber-900")}><b>{current.scenario.options[selected].score===100?"Analisis tepat":"Pelajari dampaknya"}</b><p className="mt-1">{current.scenario.options[selected].feedback}</p></div>}<div className="mt-3 flex gap-2"><button disabled={round===0} onClick={()=>setRound(v=>v-1)} className="rounded-lg border border-slate-200 px-3 py-2 text-xs disabled:opacity-40">Sebelumnya</button><button disabled={selected===undefined} onClick={()=>round===6?setSubmitted(true):setRound(v=>v+1)} className="flex-1 rounded-lg bg-violet-700 px-3 py-2 text-xs font-bold text-white disabled:opacity-40">{round===6?"Lihat rapor akhir":"Tantangan berikutnya"}</button></div></div>
  </>:<div className="mt-4 rounded-xl border border-violet-100 bg-white p-4 text-center"><p className="text-[10px] font-bold tracking-wider text-violet-700">RAPOR SIMULASI BISNIS RITEL</p><p className="mt-2 text-4xl font-bold text-slate-900">{score}<span className="text-base text-slate-400">/700</span></p><p className="mt-2 text-xs text-slate-600">{score>=600?"Siap memimpin simulasi bisnis lintas fungsi.":score>=400?"Fondasi cukup baik. Perkuat area dengan keputusan yang belum tepat.":"Lanjutkan belajar tiap disiplin dan ulangi simulasi untuk meningkatkan kemampuan."}</p><div className="mt-3 space-y-1 text-left">{rounds.map((r,i)=><div key={r.domain} className="flex justify-between gap-2 border-b border-slate-100 py-2 text-[11px]"><span>{r.domain}</span><b>{r.scenario.options[answers[i]].score}/100</b></div>)}</div><button onClick={reset} className="mt-4 rounded-lg bg-violet-700 px-4 py-2.5 text-xs font-bold text-white">Ulangi simulasi</button></div>}
 </section>;
}

export default function LearningCenter({client, userId}:{client:SupabaseClient|null;userId:string}) {
 const [semester,setSemester]=useState(1);
 const [audience,setAudience]=useState("owner");
 const [courses,setCourses]=useState<Course[]>([]);
 const [missions,setMissions]=useState<Mission[]>([]);
 const [assessments,setAssessments]=useState<Assessment[]>([]);
 const [selected,setSelected]=useState<Course|null>(null);
 const [chapters,setChapters]=useState<Chapter[]>([]);
 const [activeChapter,setActiveChapter]=useState<Chapter|null>(null);
 const [chapterSources,setChapterSources]=useState<ChapterSource[]>([]);
 const [chapterProgress,setChapterProgress]=useState<string[]>([]);
 const [chapterSaving,setChapterSaving]=useState(false);
 const [chapterNotice,setChapterNotice]=useState("");
 const [answer,setAnswer]=useState("");
 const [feedback,setFeedback]=useState("");
 const [score,setScore]=useState<number|null>(null);
 const [done,setDone]=useState<string[]>([]);
 const [earnedByMission,setEarnedByMission]=useState<Record<string,number>>({});
 const [query,setQuery]=useState("");
 const [loading,setLoading]=useState(true);
 const [error,setError]=useState("");
 useEffect(()=>{let alive=true; async function load(){
  if(!client){setError("Database belum dikonfigurasi.");setLoading(false);return;}
  setLoading(true);
  const [{data:docs,error:de},{data:ms,error:me},{data:pr},{data:asData,error:ae}] = await Promise.all([
   client.from("retail_knowledge_documents").select("id,title,summary,content,publication_status").eq("content_kind","course_material").like("title",`Semester ${semester} —%`).order("title"),
   client.from("retail_learning_missions").select("id,document_id,semester,title,briefing,decision_prompt,choices,reward_xp,difficulty").eq("semester",semester).order("title"),
   client.from("retail_learning_progress").select("mission_id,status,xp_earned").eq("user_id",userId),
   client.from("retail_learning_assessments").select("id,document_id,title,questions,passing_score")
  ]);
  if(!alive)return;
  if(de||me||ae)setError("Materi, misi, atau evaluasi belum dapat dimuat. Periksa izin tabel dan koneksi.");
  else {setCourses((docs??[]) as Course[]);setMissions((ms??[]) as Mission[]);setAssessments((asData??[]) as Assessment[]);setDone((pr??[]).filter((x:any)=>x.status==="completed").map((x:any)=>x.mission_id));setEarnedByMission(Object.fromEntries((pr??[]).map((x:any)=>[x.mission_id,x.xp_earned??0])));setSelected(null);setError("");}
  setLoading(false);
 } void load();return()=>{alive=false}},[client,semester,userId]);
 useEffect(()=>{let alive=true;async function loadChapters(){
  if(!client||!selected){setChapters([]);setActiveChapter(null);setChapterSources([]);return;}
  const {data,error}=await client.from("retail_course_chapters").select("id,document_id,chapter_number,title,learning_objectives,content,key_terms,case_study,exercises,simulation,publication_status").eq("document_id",selected.id).order("chapter_number");
  if(!alive)return;
  if(error){setError("Struktur 16 bab belum dapat dimuat: "+error.message);return;}
  const rows=(data??[]) as Chapter[];setChapters(rows);
  const current=rows.find(x=>x.id===activeChapter?.id)??rows[0]??null;setActiveChapter(current);
  if(rows.length){const {data:refs}=await client.from("retail_course_sources").select("id,chapter_id,source_type,title,authors,publication,publication_year,doi,url,citation,access_note").in("chapter_id",rows.map(x=>x.id));if(alive)setChapterSources((refs??[]) as ChapterSource[]);}
  const {data:progress}=await client.from("retail_learning_chapter_progress").select("chapter_id,status").eq("user_id",userId).in("chapter_id",rows.map(x=>x.id));
  if(alive)setChapterProgress((progress??[]).filter((x:any)=>x.status==="completed").map((x:any)=>x.chapter_id));
 }void loadChapters();return()=>{alive=false}},[client,selected?.id,userId]);
 const filtered=useMemo(()=>courses.filter(c=>!query||c.title.toLowerCase().includes(query.toLowerCase())),[courses,query]);
 const missionByDoc=new Map(missions.map(m=>[m.document_id,m]));
 const assessmentByDoc=new Map(assessments.map(a=>[a.document_id,a]));
 async function submit(m:Mission){
  const choice=m.choices.find(c=>c.id===answer);if(!choice||!client)return;
  const passed=choice.score>=70;
  const earned=passed?Math.round(m.reward_xp*choice.score/100):0;
  setScore(choice.score);setFeedback(choice.feedback+(passed?" Lulus. XP berhasil diperoleh.":" Belum lulus: nilai minimum 70. Tinjau pembahasan, lalu coba keputusan lagi."));
  const {error:saveError}=await client.from("retail_learning_progress").upsert({user_id:userId,mission_id:m.id,status:passed?"completed":"in_progress",score:choice.score,xp_earned:earned,answers:{choice:choice.id,reflection:choice.feedback},completed_at:new Date().toISOString()},{onConflict:"user_id,mission_id"});
  if(!saveError){setDone(prev=>passed?(prev.includes(m.id)?prev:[...prev,m.id]):prev.filter(id=>id!==m.id));setEarnedByMission(prev=>({...prev,[m.id]:earned}));}else setFeedback(choice.feedback+" Progres belum tersimpan ke akun; coba lagi.");
 }
 const xp=Object.values(earnedByMission).reduce((n,value)=>n+value,0);
 async function completeChapter(chapter:Chapter){
  if(!client)return;
  setChapterSaving(true);setChapterNotice("");
  const {error}=await client.from("retail_learning_chapter_progress").upsert({user_id:userId,chapter_id:chapter.id,status:"completed",completion_percent:100,updated_at:new Date().toISOString()},{onConflict:"user_id,chapter_id"});
  setChapterSaving(false);
  if(error){setChapterNotice("Progres bab belum tersimpan: "+error.message);return;}
  setChapterProgress(prev=>prev.includes(chapter.id)?prev:[...prev,chapter.id]);
  setChapterNotice("Bab ditandai selesai dan progres tersimpan di akun.");
 }
 return <section className="space-y-5">
  <div className="panel soft-glow rounded-2xl p-5 sm:p-7">
   <div className="mb-2 inline-flex items-center gap-2 rounded-full border border-blue-100 bg-blue-50 px-3 py-1 text-[10px] font-semibold text-blue-700"><GraduationCap size={13}/> ORBITRA LEARNING QUEST</div>
   <h2 className="font-display text-2xl font-bold">Akademi Manajemen Bisnis Ritel</h2>
   <p className="mt-2 text-xs leading-6 text-slate-500">Materi kurikulum Semester I–VII dan misi praktik terhubung. Pilih mata kuliah untuk membaca materi, lalu selesaikan tantangan untuk mengumpulkan XP.</p>
   <div className="mt-5 grid grid-cols-2 gap-3 sm:grid-cols-3">
    <div className="glass rounded-xl p-4"><div className="text-[10px] text-slate-500">Mata kuliah semester ini</div><div className="mt-1 font-display text-2xl font-bold">{courses.length}</div></div>
    <div className="glass rounded-xl p-4"><div className="text-[10px] text-slate-500">Misi selesai</div><div className="mt-1 font-display text-2xl font-bold">{missions.filter(m=>done.includes(m.id)).length}/{missions.length}</div></div>
    <div className="glass col-span-2 rounded-xl p-4 sm:col-span-1"><div className="text-[10px] text-slate-500">XP terkumpul</div><div className="mt-1 flex items-center gap-2 font-display text-2xl font-bold"><Trophy size={18} className="text-amber-500"/>{xp}</div></div>
   </div>
  </div>
  <div className="rounded-2xl border border-blue-100 bg-white p-4"><p className="text-[10px] font-bold tracking-wider text-blue-700">PILIH JALUR BELAJAR</p><h3 className="mt-1 text-sm font-bold text-slate-900">ORBITRA untuk setiap peran</h3><div className="mt-3 grid grid-cols-2 gap-2 sm:grid-cols-4">{[{id:"student",label:"Mahasiswa",desc:"Belajar konsep, tugas, dan praktik."},{id:"lecturer",label:"Dosen / Pengajar",desc:"Mengajar, memberi studi kasus, dan evaluasi."},{id:"entrepreneur",label:"Pengusaha",desc:"Menguji ide, pasar, dan model bisnis."},{id:"owner",label:"Owner / Manajer",desc:"Mengelola cabang, tim, KPI, dan profit."}].map(p=><button key={p.id} onClick={()=>setAudience(p.id)} className={"rounded-xl border p-3 text-left "+(audience===p.id?"border-blue-500 bg-blue-50":"border-slate-200 bg-white")}><span className="block text-xs font-bold text-slate-800">{p.label}</span><span className="mt-1 block text-[10px] leading-4 text-slate-500">{p.desc}</span></button>)}</div><p className="mt-3 text-[11px] leading-5 text-slate-600">{audience==="student"?"Fokus: literasi dasar, materi kuliah, latihan, kuis, proyek, dan portofolio.":audience==="lecturer"?"Fokus: bahan ajar, diskusi kelas, studi kasus, rubrik, dan evaluasi pembelajaran.":audience==="entrepreneur"?"Fokus: validasi ide, riset pasar, unit economics, model bisnis, dan eksperimen.":"Fokus: dashboard operasional, arus kas, stok, SDM, pelanggan, KPI, dan ekspansi."}</p></div>
  <AllRetailGame/>
  <div className="flex flex-wrap gap-2">{semesterNames.map((n,i)=><button key={n} onClick={()=>setSemester(i+1)} className={`rounded-xl border px-3 py-2 text-xs font-semibold ${semester===i+1?"border-blue-500 bg-blue-500 text-white":"border-slate-200 bg-white text-slate-600"}`}>{n}</button>)}</div>
  <div className="relative"><Search size={15} className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400"/><input value={query} onChange={e=>setQuery(e.target.value)} placeholder="Cari mata kuliah..." className="w-full rounded-xl border border-slate-200 bg-white py-3 pl-9 pr-4 text-sm outline-none"/></div>
  {loading&&<p className="text-sm text-slate-500">Memuat materi dan misi…</p>}{error&&<p className="rounded-xl bg-amber-50 p-3 text-xs text-amber-800">{error}</p>}
  {!loading&&!error&&<div className="grid gap-3 lg:grid-cols-[minmax(0,1fr)_minmax(0,1.25fr)]">
   <div className="space-y-2">{filtered.map(c=>{const m=missionByDoc.get(c.id);return <button key={c.id} onClick={()=>{setSelected(c);setAnswer("");setFeedback("");setScore(null)}} className={`w-full rounded-xl border p-3 text-left ${selected?.id===c.id?"border-blue-400 bg-blue-50":"border-slate-200 bg-white"}`}><div className="flex items-start gap-2"><BookOpen size={16} className="mt-0.5 shrink-0 text-blue-600"/><span className="min-w-0 flex-1"><span className="block text-xs font-semibold">{c.title.replace(/^Semester [1-7] — /,"")}</span><span className="mt-1 block text-[10px] text-slate-500">{m?(done.includes(m.id)?"Misi selesai":"Materi + misi praktik"):"Materi tersedia"}</span></span>{m&&done.includes(m.id)&&<CheckCircle2 size={16} className="text-emerald-600"/>}</div></button>})}</div>
   <div className="glass min-w-0 rounded-2xl p-4 sm:p-5">
    {!selected?<div className="py-10 text-center text-sm text-slate-500"><BookOpen size={28} className="mx-auto mb-3 text-blue-500"/>Pilih mata kuliah untuk membuka materi dan tantangan.</div>:<>
     <h3 className="font-display text-lg font-bold">{selected.title}</h3><p className="mt-2 text-xs leading-5 text-slate-500">{selected.summary}</p>
     <div className="my-4 rounded-xl border border-slate-200 bg-white p-4 sm:p-6"><FormattedLesson content={selected.content}/></div>
     <section className="my-5 rounded-2xl border border-blue-100 bg-white p-4">
      <div className="flex flex-wrap items-center justify-between gap-2"><div><div className="text-[10px] font-bold tracking-[.15em] text-blue-700">STRUKTUR KURIKULUM</div><h4 className="mt-1 text-sm font-bold text-slate-900">16 Bab Pembelajaran</h4><p className="mt-1 text-[10px] text-slate-500">Bab yang sudah diisi menampilkan materi, kasus, latihan, simulasi, dan referensi; bab lainnya tetap ditandai sebagai outline.</p></div><span className="rounded-full bg-blue-50 px-3 py-1 text-[10px] font-semibold text-blue-800">{chapters.filter(ch=>ch.content.trim().length>500).length}/16 bab bermateri</span></div>
      <div className="mt-4 grid gap-2 sm:grid-cols-2">{chapters.map(ch=><button key={ch.id} onClick={()=>setActiveChapter(ch)} className={"rounded-xl border p-3 text-left "+(activeChapter?.id===ch.id?"border-blue-400 bg-blue-50":"border-slate-200 bg-white hover:bg-slate-50")}><div className="flex items-center gap-2"><span className="flex h-7 w-7 shrink-0 items-center justify-center rounded-lg bg-slate-100 text-[10px] font-bold text-slate-600">{String(ch.chapter_number).padStart(2,"0")}</span><span className="min-w-0 flex-1 text-xs font-semibold text-slate-800">{ch.title.replace(/^Bab [0-9]+ — /,"")}</span><span className="text-[9px] text-amber-700">{chapterProgress.includes(ch.id)?"Selesai":ch.publication_status==="published"?"Terbit":ch.publication_status==="review"?"Review":"Outline"}</span></div></button>)}</div>
      {activeChapter&&<div className="mt-4 rounded-xl border border-slate-200 bg-slate-50 p-4"><div className="text-[10px] font-bold tracking-wider text-blue-700">BAB {activeChapter.chapter_number} · {activeChapter.publication_status.toUpperCase()}</div><h5 className="mt-1 text-sm font-bold text-slate-900">{activeChapter.title}</h5><div className="mt-3"><p className="text-[10px] font-bold text-slate-600">Capaian pembelajaran</p><ul className="mt-2 list-disc space-y-1 pl-4 text-xs leading-5 text-slate-600">{activeChapter.learning_objectives.map((o,i)=><li key={i}>{o}</li>)}</ul></div><div className="mt-4 rounded-xl border border-cyan-100 bg-cyan-50/40 p-3"><p className="text-[10px] font-bold tracking-wider text-cyan-800">BELAJAR DENGAN VISUAL & PRAKTIK</p><p className="mt-1 text-xs leading-5 text-slate-600">Diagram, konteks visual, dan praktik interaktif ditampilkan sebelum uraian materi.</p></div><ChapterMedia title={activeChapter.title}/><RetailVisualLab title={activeChapter.title}/><RetailDecisionGame courseTitle={selected.title} chapterTitle={activeChapter.title}/>{activeChapter.content.trim()?<div className="mt-4 rounded-lg bg-white p-3"><FormattedLesson content={activeChapter.content}/></div>:<div className="mt-4 rounded-lg border border-amber-200 bg-amber-50 p-3 text-xs leading-5 text-amber-800">Bab ini sudah memiliki struktur dan capaian belajar, tetapi naskah ajar lengkap, contoh terapan, ilustrasi, latihan, simulasi, dan sumber ilmiahnya belum diisi. Statusnya tetap outline—tidak ditampilkan seolah-olah sudah menjadi materi lengkap.</div>}
       {activeChapter.key_terms?.length>0&&<div className="mt-4"><p className="text-[10px] font-bold text-slate-600">Istilah kunci</p><div className="mt-2 flex flex-wrap gap-2">{activeChapter.key_terms.map((term,i)=><span key={i} className="rounded-full border border-violet-100 bg-violet-50 px-2.5 py-1 text-[10px] font-medium text-violet-800">{term}</span>)}</div></div>}
       {Object.keys(activeChapter.case_study??{}).length>0&&<div className="mt-4 rounded-xl border border-amber-200 bg-amber-50/70 p-3"><p className="text-[10px] font-bold tracking-wider text-amber-800">STUDI KASUS</p><p className="mt-1 text-xs font-semibold text-slate-800">{String(activeChapter.case_study.title??"Kasus terapan")}</p><p className="mt-2 text-xs leading-6 text-slate-700">{String(activeChapter.case_study.brief??"")}</p>{Array.isArray(activeChapter.case_study.discussion_questions)&&<ol className="mt-2 list-decimal space-y-1 pl-4 text-xs leading-5 text-slate-700">{(activeChapter.case_study.discussion_questions as string[]).map((q,i)=><li key={i}>{q}</li>)}</ol>}</div>}
       {activeChapter.exercises?.length>0&&<div className="mt-4 rounded-xl border border-blue-100 bg-blue-50/60 p-3"><p className="text-[10px] font-bold tracking-wider text-blue-800">LATIHAN DAN TUGAS</p>{activeChapter.exercises.map((ex:any,i)=><div key={i} className="mt-2 rounded-lg bg-white p-3"><p className="text-[10px] font-semibold uppercase text-blue-700">{ex.type??"Latihan"}</p><p className="mt-1 text-xs leading-6 text-slate-700">{ex.prompt??String(ex)}</p></div>)}</div>}
       {Object.keys(activeChapter.simulation??{}).length>0&&<div className="mt-4 rounded-xl border border-cyan-100 bg-cyan-50/60 p-3"><p className="text-[10px] font-bold tracking-wider text-cyan-800">PRAKTIKUM / SIMULASI</p><p className="mt-1 text-xs font-semibold text-slate-800">{String(activeChapter.simulation.title??"Praktikum")}</p><p className="mt-1 text-xs leading-6 text-slate-700">{String(activeChapter.simulation.description??"")}</p></div>}
       <div className="mt-4"><p className="text-[10px] font-bold text-slate-600">Sumber ilmiah dan referensi bab</p>{chapterSources.filter(s=>s.chapter_id===activeChapter.id).length?chapterSources.filter(s=>s.chapter_id===activeChapter.id).map(s=><div key={s.id} className="mt-2 rounded-lg bg-white p-3 text-[11px] leading-5"><p className="font-semibold text-slate-800">{s.citation}</p>{s.doi&&<a className="text-blue-700 underline" href={"https://doi.org/"+s.doi} target="_blank" rel="noreferrer">DOI: {s.doi}</a>}{s.url&&<a className="ml-2 text-blue-700 underline" href={s.url} target="_blank" rel="noreferrer">Buka sumber</a>}</div>):<p className="mt-2 text-xs text-slate-500">Referensi terverifikasi untuk bab ini belum dimasukkan.</p>}</div>
       <div className="mt-4 flex flex-wrap items-center justify-between gap-2 border-t border-slate-200 pt-3"><span className="text-[10px] text-slate-500">{chapterProgress.includes(activeChapter.id)?"Progres bab tersimpan":"Selesaikan materi dan latihan untuk mencatat progres."}</span><button onClick={()=>void completeChapter(activeChapter)} disabled={chapterSaving||chapterProgress.includes(activeChapter.id)||!activeChapter.content.trim()} className="rounded-lg bg-emerald-700 px-3 py-2 text-[11px] font-semibold text-white disabled:opacity-40">{chapterSaving?"Menyimpan…":chapterProgress.includes(activeChapter.id)?"Bab selesai ✓":"Tandai bab selesai"}</button></div>{chapterNotice&&<p className="mt-2 text-[11px] text-slate-600">{chapterNotice}</p>}
      </div>}
     </section>
     {missionByDoc.has(selected.id)&&(()=>{const m=missionByDoc.get(selected.id)!;return <div className="rounded-xl border border-violet-100 bg-violet-50/60 p-4"><div className="mb-2 flex items-center gap-2 text-xs font-bold text-violet-800"><Gamepad2 size={16}/> Misi Simulator · +{m.reward_xp} XP</div><p className="text-xs leading-5">{m.briefing}</p><p className="mt-3 text-xs font-semibold">{m.decision_prompt}</p><div className="mt-3 space-y-2">{m.choices.map(c=><label key={c.id} className="flex cursor-pointer gap-2 rounded-lg border border-violet-100 bg-white p-3 text-xs"><input type="radio" name={m.id} checked={answer===c.id} onChange={()=>{setAnswer(c.id);setFeedback("");setScore(null)}}/>{c.label}</label>)}</div><button disabled={!answer} onClick={()=>void submit(m)} className="mt-3 rounded-lg bg-violet-600 px-4 py-2 text-xs font-semibold text-white disabled:opacity-40">Kirim keputusan</button>{score!==null&&<div className="mt-3 rounded-lg bg-white p-3 text-xs"><b>Skor: {score}/100</b><p className="mt-1">{feedback}</p></div>}</div>})()}
     {assessmentByDoc.has(selected.id)&&<CourseAssessment client={client} userId={userId} assessment={assessmentByDoc.get(selected.id)!}/>}
     <p className="mt-3 rounded-lg bg-amber-50 p-3 text-[10px] leading-5 text-amber-800">Catatan akademik: materi ini merupakan bahan pembelajaran yang masih perlu proses peninjauan dan pencantuman referensi sebelum dipublikasikan sebagai kurikulum final.</p>
    </>}
   </div>
  </div>}
  <RetailCapstone client={client} userId={userId}/>
 </section>;
}
