import { Fragment, useEffect, useMemo, useState } from "react";
import type { ReactNode } from "react";
import type { SupabaseClient } from "@supabase/supabase-js";
import { BookOpen, GraduationCap, Search } from "lucide-react";

type Course = { id: string; title: string; summary: string; content: string; publication_status: string };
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
 const pricing=/harga|keuangan|akuntansi|biaya|ekonomi|matematika bisnis|kelayakan|arus kas|laporan keuangan/.test(topic);
 const marketing=/pelanggan|marketing|pemasaran|promosi|loyalitas|perilaku|customer|shopper|kampanye/.test(topic);
  if(!inventory&&!pricing&&!marketing)return null;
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


function ChapterMedia({courseTitle,title}:{courseTitle:string;title:string}) {
 const topic=(courseTitle+" "+title).toLowerCase();
 const config = /stok|persediaan|gudang|supply|logistik|rantai pasok|pengadaan/.test(topic)
  ? {name:"Alur persediaan ritel",steps:["Pemasok","Penerimaan","Gudang","Rak toko"],note:"Barang bergerak melalui pemeriksaan, pencatatan, penyimpanan, dan pengisian rak."}
  : /kasir|penjualan|pos|transaksi|pembayaran/.test(topic)
  ? {name:"Siklus transaksi pelanggan",steps:["Pilih produk","Pemindaian","Pembayaran","Struk & data"],note:"Setiap transaksi memperbarui penjualan, kas, dan catatan persediaan."}
  : /harga|keuangan|akuntansi|biaya|modal|laba|ekonomi/.test(topic)
  ? {name:"Pembentuk kinerja keuangan",steps:["Pendapatan","HPP","Biaya operasi","Laba bersih"],note:"Keputusan harga dan biaya memengaruhi margin serta arus kas bisnis."}
  : /pelanggan|marketing|pemasaran|promosi|loyalitas|perilaku/.test(topic)
  ? {name:"Perjalanan pelanggan",steps:["Awareness","Kunjungan","Pembelian","Loyalitas"],note:"Ukur konversi dan pengalaman pelanggan di setiap tahap."}
  : /sdm|pegawai|karyawan|kepemimpinan|organisasi|manajemen tim/.test(topic)
  ? {name:"Siklus pengelolaan SDM",steps:["Rekrutmen","Pelatihan","Penjadwalan","Evaluasi"],note:"Tim yang tepat dan terlatih menjaga mutu layanan serta produktivitas."}
  : /lokasi|layout|tata letak|merchandise|display|visual/.test(topic)
  ? {name:"Desain pengalaman toko",steps:["Zona masuk","Area display","Jalur belanja","Kasir"],note:"Tata letak mengarahkan alur pengunjung dan visibilitas produk."}
  : {name:"Kerangka keputusan ritel",steps:["Analisis","Perencanaan","Eksekusi","Evaluasi"],note:"Gunakan data, tetapkan keputusan, jalankan tindakan, lalu ukur hasilnya."};
 const diagramSteps=config.steps;
 const photo = /visual merchandising|display|planogram/.test(topic)
  ? "https://images.unsplash.com/photo-1604719312566-8912e9c8a213?auto=format&fit=crop&w=1200&q=85"
  : /lokasi ritel|geodemografi|geografi|gis|trade area/.test(topic)
  ? "https://images.unsplash.com/photo-1449824913935-59a10b8d2000?auto=format&fit=crop&w=1200&q=85"
  : /statistik|matematika|data|riset|penelitian|metode ilmiah/.test(topic)
  ? "https://images.unsplash.com/photo-1551288049-bebda4e38f71?auto=format&fit=crop&w=1200&q=85"
  : /hukum|legal|kontrak|perizinan|kewarganegaraan|pancasila|etika/.test(topic)
  ? "https://images.unsplash.com/photo-1450101499163-c8848c66ca85?auto=format&fit=crop&w=1200&q=85"
  : /bahasa inggris|bahasa indonesia|komunikasi bisnis|penulisan ilmiah/.test(topic)
  ? "https://images.unsplash.com/photo-1455390582262-044c99d1c8f5?auto=format&fit=crop&w=1200&q=85"
  : /stok|persediaan|gudang|supply|logistik|rantai pasok|pengadaan/.test(topic)
  ? "https://images.unsplash.com/photo-1586528116311-ad8dd3c8310d?auto=format&fit=crop&w=1200&q=85"
  : /kasir|penjualan|pos|transaksi|pembayaran/.test(topic)
  ? "https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?auto=format&fit=crop&w=1200&q=85"
  : /pelanggan|marketing|pemasaran|promosi|loyalitas|perilaku/.test(topic)
  ? "https://images.unsplash.com/photo-1542838132-92c53300491e?auto=format&fit=crop&w=1200&q=85"
  : /harga|keuangan|akuntansi|biaya|modal|laba|ekonomi/.test(topic)
  ? "https://images.unsplash.com/photo-1554224155-6726b3ff858f?auto=format&fit=crop&w=1200&q=85"
  : /sdm|pegawai|karyawan|kepemimpinan|organisasi/.test(topic)
  ? "https://images.unsplash.com/photo-1521737711867-e3b97375f902?auto=format&fit=crop&w=1200&q=85"
  : "https://images.unsplash.com/photo-1604719312566-8912e9c8a213?auto=format&fit=crop&w=1200&q=85";
 const videoQuery=encodeURIComponent("retail management "+title+" tutorial case study");
 return <section className="mt-4 rounded-xl border border-indigo-100 bg-white p-3">
  <div className="flex flex-wrap items-center justify-between gap-2"><div><p className="text-[10px] font-bold tracking-wider text-indigo-700">VISUAL BAB · ILUSTRASI KONSEP</p><p className="mt-1 text-xs font-semibold text-slate-800">{config.name}</p></div><a href={"https://www.youtube.com/results?search_query="+videoQuery} target="_blank" rel="noreferrer" className="rounded-lg bg-indigo-600 px-3 py-2 text-[10px] font-semibold text-white">Cari video pembelajaran ↗</a></div>
  <figure className="mt-3 overflow-hidden rounded-xl border border-slate-100 bg-slate-950"><img src={photo} alt={"Foto ilustrasi "+config.name} loading="lazy" className="h-44 w-full object-cover sm:h-56"/><figcaption className="bg-slate-900 px-3 py-2 text-[10px] text-slate-300">Visual referensi: konsep operasional ritel untuk bab terkait.</figcaption><div className="bg-gradient-to-br from-slate-950 via-blue-950 to-indigo-950 p-3 sm:p-4">
   <svg viewBox="0 0 720 210" role="img" aria-label={config.name+" untuk bab "+title} className="w-full">
    <defs><linearGradient id="chapter-flow" x1="0" x2="1"><stop offset="0%" stopColor="#22d3ee"/><stop offset="100%" stopColor="#a78bfa"/></linearGradient><marker id="chapter-arrow" markerWidth="8" markerHeight="8" refX="6" refY="3" orient="auto"><path d="M0 0 L6 3 L0 6" fill="#67e8f9"/></marker></defs>
    <text x="18" y="24" fill="#a5f3fc" fontSize="12" fontWeight="700" letterSpacing="2">{config.name.toUpperCase()}</text>
    {diagramSteps.map((step,i)=><g key={step}><rect x={12+i*178} y="58" width="150" height="76" rx="13" fill="#ffffff" fillOpacity=".10" stroke={i===0?"#22d3ee":"#818cf8"} strokeWidth="1.5"/><circle cx={34+i*178} cy="80" r="11" fill="url(#chapter-flow)"/><text x={34+i*178} y="84" textAnchor="middle" fill="#0f172a" fontSize="10" fontWeight="800">{i+1}</text><text x={87+i*178} y="104" textAnchor="middle" fill="#ffffff" fontSize="13" fontWeight="600">{step}</text>{i<3&&<path d={`M${164+i*178} 96 h20`} stroke="#67e8f9" strokeWidth="2" markerEnd="url(#chapter-arrow)"/>}</g>)}
    <path d="M25 158 H695" stroke="url(#chapter-flow)" strokeWidth="2" strokeDasharray="5 6"/><text x="18" y="184" fill="#cbd5e1" fontSize="11">{config.note}</text>
   </svg>
  </div></figure>
  <p className="mt-2 text-[10px] leading-5 text-slate-500">Foto adalah visual referensi; diagram menjelaskan alur konsep, bukan data aktual.</p>
 </section>;
}


function ChapterFlashcards({chapter}:{chapter:Chapter}){
 const plain=chapter.content.replace(/#{1,6}\s*/g,"").replace(/\*\*/g,"").replace(/\s+/g," ").trim();
 const cards=(chapter.key_terms??[]).slice(0,12).map(term=>{
  const sentence=plain.split(/(?<=[.!?])\s+/).find(part=>part.toLowerCase().includes(term.toLowerCase()));
  const concise=(sentence??("Konsep yang digunakan dalam pembahasan "+chapter.title+".")).split(/;|\s+(?=Namun|Karena|Selain|Sedangkan|Oleh)/)[0].trim();
  const definition=concise.length>190?concise.slice(0,187).trimEnd()+"…":concise;
  return {term,definition};
 });
 const [index,setIndex]=useState(0),[revealed,setRevealed]=useState(false);
 if(!cards.length)return null;
 const card=cards[index];
 return <section className="mt-5 rounded-2xl border border-violet-200 bg-[#f8f7ff] p-4 sm:p-5">
  <div className="flex items-center justify-between gap-3"><div><p className="text-[10px] font-black tracking-[.16em] text-violet-700">KARTU BELAJAR</p><h4 className="mt-1 text-sm font-bold text-slate-900">Uji ingatan istilah bab</h4></div><span className="rounded-full bg-white px-3 py-1.5 text-xs font-bold tabular-nums text-violet-800">{index+1} dari {cards.length}</span></div>
  <button type="button" aria-label="Balik kartu istilah" onClick={()=>setRevealed(v=>!v)} className="mt-3 flex min-h-48 w-full flex-col justify-center rounded-xl border border-violet-200 bg-white p-5 text-left shadow-sm transition hover:border-violet-400 focus:outline-none focus:ring-2 focus:ring-violet-300">
   <span className="text-[10px] font-bold tracking-wider text-violet-600">{revealed?"MAKNA DALAM BAB":"ISTILAH KUNCI · KETUK UNTUK MELIHAT MAKNA"}</span>
   <span className="mt-3 block text-xl font-bold leading-snug text-slate-900">{card.term}</span>
   {revealed?<span className="mt-3 block text-sm leading-7 text-slate-700">{card.definition}</span>:<span className="mt-3 block text-xs leading-5 text-slate-500">Coba jelaskan artinya dengan kata-katamu sendiri.</span>}
  </button>
  <div className="mt-3 flex items-center justify-between gap-2"><button type="button" onClick={()=>{setIndex(v=>(v-1+cards.length)%cards.length);setRevealed(false)}} className="rounded-lg border border-violet-200 bg-white px-3 py-2.5 text-xs font-semibold text-violet-800">← Kembali</button><button type="button" onClick={()=>setRevealed(v=>!v)} className="rounded-lg bg-violet-700 px-4 py-2.5 text-xs font-bold text-white">{revealed?"Tutup makna":"Lihat makna"}</button><button type="button" onClick={()=>{setIndex(v=>(v+1)%cards.length);setRevealed(false)}} className="rounded-lg border border-violet-200 bg-white px-3 py-2.5 text-xs font-semibold text-violet-800">Lanjut →</button></div>
 </section>;
}

function ChapterDeepDive({chapter}:{chapter:Chapter}){
 const topic=chapter.title.toLowerCase();
 const objectives=chapter.learning_objectives??[];
 const inventory=/stok|persediaan|supply|logistik|pengadaan|gudang|rantai pasok|merchandise/.test(topic);
 const finance=/harga|keuangan|akuntansi|biaya|modal|laba|ekonomi|kelayakan/.test(topic);
 const people=/sdm|pegawai|karyawan|kepemimpinan|organisasi|layanan|pelayanan/.test(topic);
 const data=/data|statistik|riset|analitik|sistem informasi|teknologi/.test(topic);
 const marketing=/pelanggan|marketing|pemasaran|promosi|loyalitas|perilaku|crm/.test(topic);
 const framework=inventory?[
  ["01 · Baca kebutuhan","Mulai dari pola permintaan, variasi musiman, ukuran kemasan, dan tingkat layanan yang dijanjikan. Pisahkan penjualan aktual dari permintaan yang hilang akibat stockout."],
  ["02 · Tentukan kebijakan","Kelompokkan SKU berdasarkan kontribusi dan ketidakpastian. Tetapkan kapan memesan, berapa jumlahnya, siapa yang menyetujui, dan batas stok maksimum."],
  ["03 · Jalankan kontrol","Cocokkan pesanan, barang diterima, dan faktur. Catat selisih, barang rusak, tanggal kedaluwarsa, serta lokasi penyimpanan."],
  ["04 · Evaluasi trade-off","Stok terlalu rendah memicu kehilangan penjualan; stok terlalu tinggi mengikat modal dan meningkatkan risiko usang. Pilih tingkat layanan berdasarkan nilai dan risiko produk."]
 ]:finance?[
  ["01 · Susun asumsi","Pisahkan volume, harga, diskon, HPP, biaya variabel, biaya tetap, pajak, dan waktu pembayaran. Tuliskan sumber atau alasan setiap asumsi."],
  ["02 · Hitung unit economics","Hitung pendapatan per unit, biaya variabel per unit, margin kontribusi, dan kebutuhan volume untuk menutup biaya tetap."],
  ["03 · Uji skenario","Bandingkan skenario dasar, optimistis, dan tekanan. Ubah satu asumsi pada satu waktu agar penyebab perubahan hasil bisa ditelusuri."],
  ["04 · Ambil keputusan","Jangan menilai usaha hanya dari omzet. Periksa margin, arus kas, modal kerja, titik impas, dan kemampuan membayar kewajiban."]
 ]:people?[
  ["01 · Definisikan standar","Uraikan hasil layanan atau proses yang harus dicapai, standar perilaku, batas kewenangan, dan kondisi yang wajib dieskalasi."],
  ["02 · Siapkan orang dan kapasitas","Petakan beban kerja, kompetensi, jadwal, kebutuhan pelatihan, serta pengganti saat terjadi lonjakan atau ketidakhadiran."],
  ["03 · Jalankan coaching","Berikan instruksi yang spesifik, observasi perilaku, umpan balik berbasis fakta, dan kesempatan memperbaiki kinerja."],
  ["04 · Ukur dampak","Hubungkan produktivitas dengan kualitas, keselamatan, kepuasan pelanggan, absensi, dan beban kerja agar target tidak mendorong perilaku yang keliru."]
 ]:data?[
  ["01 · Rumuskan pertanyaan","Mulai dari keputusan yang ingin didukung. Tentukan unit analisis, populasi, periode, definisi metrik, dan siapa pengguna hasil."],
  ["02 · Periksa kualitas data","Cek kelengkapan, duplikasi, konsistensi definisi, rentang nilai, bias sampel, hak akses, dan jejak perubahan."],
  ["03 · Analisis secara transparan","Pisahkan deskripsi, diagnosis, prediksi, dan klaim sebab-akibat. Catat metode, asumsi, pembanding, serta ketidakpastian."],
  ["04 · Ubah insight menjadi aksi","Tetapkan pemilik keputusan, ambang tindakan, eksperimen atau pilot, indikator keberhasilan, dan jadwal evaluasi."]
 ]:marketing?[
  ["01 · Pahami kebutuhan","Identifikasi segmen, pekerjaan pelanggan, hambatan, konteks belanja, dan bukti yang mendukung insight. Hindari menyamakan asumsi tim dengan suara pelanggan."],
  ["02 · Rancang pengalaman","Pastikan pesan, kanal, penawaran, ketersediaan produk, dan pengalaman toko konsisten sepanjang perjalanan pelanggan."],
  ["03 · Uji respons","Gunakan baseline dan kelompok pembanding bila memungkinkan. Ukur jangkauan, kunjungan, konversi, nilai keranjang, retensi, serta margin tambahan."],
  ["04 · Jaga kepercayaan","Gunakan data secara proporsional, transparan, aman, dan sesuai izin. Hentikan taktik yang menaikkan penjualan sesaat tetapi merusak kepercayaan."]
 ]:[
  ["01 · Definisikan masalah","Jelaskan siapa yang terdampak, kondisi saat ini, kondisi yang diharapkan, bukti, batasan, dan keputusan yang perlu dibuat."],
  ["02 · Analisis pilihan","Bandingkan alternatif dengan kriteria yang eksplisit: manfaat, biaya, waktu, risiko, kepatuhan, dan dampak pelanggan."],
  ["03 · Rencanakan eksekusi","Ubah keputusan menjadi tugas, penanggung jawab, tenggat, sumber daya, standar mutu, dan mekanisme eskalasi."],
  ["04 · Ukur dan perbaiki","Tetapkan baseline, KPI, frekuensi pengukuran, ambang keberhasilan, serta tindakan korektif bila hasil menyimpang."]
 ];
 const example=inventory?"Contoh: toko menjual rata-rata 18 unit per hari, lead time pemasok 3 hari, dan safety stock 24 unit. Titik pemesanan kembali = 18 × 3 + 24 = 78 unit. Angka ini hanya ilustrasi; permintaan dan lead time nyata harus dihitung dari data toko.":finance?"Contoh: harga jual Rp50.000, HPP Rp30.000, dan biaya variabel lain Rp5.000 per unit. Margin kontribusi = Rp50.000 − Rp30.000 − Rp5.000 = Rp15.000 per unit. Jika biaya tetap Rp15 juta, titik impas operasional = 1.000 unit, dengan asumsi harga dan biaya stabil.":data?"Contoh: conversion rate dihitung dari transaksi pembeli dibagi jumlah pengunjung yang memenuhi definisi, dikali 100%. Jika 120 dari 2.000 pengunjung bertransaksi, conversion rate = 6%. Pastikan periode dan cara menghitung pengunjung konsisten.":marketing?"Contoh: kampanye membawa 500 kunjungan tambahan dan 40 transaksi tambahan. Konversi tambahan = 8%. Keputusan lanjut harus memeriksa margin tambahan dan biaya kampanye, bukan jumlah klik saja.":people?"Contoh: waktu antre meningkat pada jam sibuk. Ukur kedatangan pelanggan per interval, waktu layanan, jumlah kasir aktif, dan keluhan sebelum mengubah roster. Uji jadwal baru selama periode terbatas.":"Contoh: sebelum mengubah SOP, catat baseline proses, waktu penyelesaian, tingkat kesalahan, dan keluhan. Uji perubahan dalam skala kecil, bandingkan hasil, lalu dokumentasikan keputusan.";
 const metrics=inventory?["Stockout rate","Inventory turnover","Days of inventory","Shrinkage / waste"]:finance?["Gross margin","Contribution margin","Break-even volume","Cash conversion cycle"]:data?["Data completeness","Error rate","Conversion / forecast error","Decision adoption"]:marketing?["Conversion rate","Average basket value","Repeat purchase rate","Incremental contribution"]:people?["Service level","Sales per labor hour","Training completion","Customer complaint rate"]:["Cycle time","First-time-right rate","Cost per outcome","Customer impact"];
 const mistakes=inventory?["Memesan hanya berdasarkan intuisi tanpa melihat lead time.","Menyamakan semua SKU meski pola permintaan dan risikonya berbeda.","Mengabaikan barang rusak, kedaluwarsa, atau stok yang tidak tercatat."]:finance?["Menganggap omzet sama dengan laba atau kas.","Menghitung margin dari harga sebelum diskon padahal diskon benar-benar diberikan.","Mengabaikan modal kerja dan waktu penerimaan pembayaran."]:data?["Membuat grafik tanpa pertanyaan keputusan.","Mencampur definisi metrik atau periode pembanding.","Menyimpulkan sebab-akibat hanya dari korelasi."]:marketing?["Mengejar reach dan likes tanpa mengukur hasil bisnis.","Menggunakan diskon tanpa menghitung margin tambahan.","Mengirim pesan tanpa mempertimbangkan izin dan preferensi pelanggan."]:people?["Menilai orang dari satu kejadian tanpa konteks dan bukti.","Mengejar kecepatan layanan dengan mengorbankan mutu atau keselamatan.","Memberi target tanpa kapasitas, pelatihan, dan wewenang yang jelas."]:["Langsung memilih solusi sebelum memverifikasi akar masalah.","Tidak menetapkan penanggung jawab dan tenggat.","Tidak mengukur kondisi sebelum dan sesudah perubahan."];
 const [answer,setAnswer]=useState("");
 const [showHint,setShowHint]=useState(false);
 return <section className="mt-5 space-y-3">
  <div className="overflow-hidden rounded-2xl bg-gradient-to-br from-[#101936] via-[#25205a] to-[#4c1d95] p-4 text-white sm:p-5"><div className="flex items-center justify-between gap-2"><div><p className="text-[10px] font-black tracking-[.18em] text-cyan-300">ORBITRA DEEP DIVE · LEVEL UP</p><h4 className="mt-1 text-lg font-black">Bukan cuma baca. Pahami, coba, kuasai.</h4></div><span className="rounded-full bg-white/15 px-3 py-1 text-[10px] font-bold">4 langkah</span></div><div className="mt-4 grid gap-2 sm:grid-cols-2">{framework.map(([heading,body],i)=><div key={heading} className="rounded-xl border border-white/15 bg-white/10 p-3"><div className="flex items-center gap-2"><span className="flex h-7 w-7 items-center justify-center rounded-lg bg-cyan-300 text-xs font-black text-slate-950">{i+1}</span><b className="text-xs">{heading}</b></div><p className="mt-2 text-[11px] leading-5 text-slate-200">{body}</p></div>)}</div></div>
  <div className="grid gap-3 sm:grid-cols-2"><div className="rounded-xl border border-cyan-100 bg-cyan-50 p-4"><p className="text-[10px] font-black tracking-wider text-cyan-800">WORKED EXAMPLE</p><p className="mt-2 text-xs leading-6 text-slate-700">{example}</p></div><div className="rounded-xl border border-violet-100 bg-violet-50 p-4"><p className="text-[10px] font-black tracking-wider text-violet-800">KPI YANG WAJIB DIPANTAU</p><div className="mt-2 flex flex-wrap gap-2">{metrics.map(m=><span key={m} className="rounded-full border border-violet-100 bg-white px-2.5 py-1 text-[10px] font-semibold text-violet-900">{m}</span>)}</div><p className="mt-2 text-[10px] leading-5 text-violet-900">Tetapkan definisi, sumber data, pemilik, dan frekuensi pengukuran untuk setiap KPI.</p></div></div>
  <div className="rounded-xl border border-rose-100 bg-rose-50/70 p-4"><p className="text-[10px] font-black tracking-wider text-rose-800">TRAP ALERT · KESALAHAN YANG SERING TERJADI</p><ul className="mt-2 list-disc space-y-1 pl-5 text-[11px] leading-5 text-slate-700">{mistakes.map(x=><li key={x}>{x}</li>)}</ul></div>
  <div className="rounded-xl border border-slate-200 bg-white p-4"><p className="text-[10px] font-black tracking-wider text-slate-500">QUICK CHECK · UJI PEMAHAMAN</p><p className="mt-2 text-xs font-semibold leading-6 text-slate-900">Sebelum menerapkan materi “{chapter.title}”, bukti apa yang paling penting dikumpulkan terlebih dahulu?</p><textarea value={answer} onChange={e=>setAnswer(e.target.value)} rows={3} placeholder="Tulis jawabanmu: data yang dibutuhkan, alasan, dan keputusan yang akan didukung..." className="mt-2 w-full rounded-lg border border-slate-200 bg-slate-50 p-3 text-xs leading-5 outline-none focus:border-violet-400"/><button onClick={()=>setShowHint(v=>!v)} className="mt-2 rounded-lg bg-slate-900 px-3 py-2 text-[10px] font-bold text-white">{showHint?"Tutup panduan":"Lihat panduan jawaban"}</button>{showHint&&<p className="mt-2 rounded-lg bg-emerald-50 p-3 text-[11px] leading-5 text-emerald-900">Jawaban kuat menyebutkan: (1) baseline atau kondisi awal, (2) data primer dan sumbernya, (3) definisi indikator yang konsisten, (4) pihak yang bertanggung jawab, dan (5) cara menguji apakah keputusan menghasilkan perbaikan. Sesuaikan bukti dengan capaian bab: {objectives[0]??chapter.title}</p>}</div>

 </section>;
}



export default function LearningCenter({client, userId}:{client:SupabaseClient|null;userId:string}) {
 const [semester,setSemester]=useState(1);
 const [audience,setAudience]=useState("owner");
 const [courses,setCourses]=useState<Course[]>([]);
 const [assessments,setAssessments]=useState<Assessment[]>([]);
 const [selected,setSelected]=useState<Course|null>(null);
 const [chapters,setChapters]=useState<Chapter[]>([]);
 const [activeChapter,setActiveChapter]=useState<Chapter|null>(null);
 const [chapterSources,setChapterSources]=useState<ChapterSource[]>([]);
 const [chapterProgress,setChapterProgress]=useState<string[]>([]);
 const [chapterSaving,setChapterSaving]=useState(false);
 const [chapterNotice,setChapterNotice]=useState("");
 const [query,setQuery]=useState("");
 const [loading,setLoading]=useState(true);
 const [error,setError]=useState("");
 useEffect(()=>{let alive=true; async function load(){
  if(!client){setError("Database belum dikonfigurasi.");setLoading(false);return;}
  setLoading(true);
  const [{data:docs,error:de},{data:asData,error:ae}] = await Promise.all([
   client.from("retail_knowledge_documents").select("id,title,summary,content,publication_status").eq("content_kind","course_material").like("title",`Semester ${semester} —%`).order("title"),
   client.from("retail_learning_assessments").select("id,document_id,title,questions,passing_score")
  ]);
  if(!alive)return;
  if(de||ae)setError("Materi atau evaluasi belum dapat dimuat. Periksa izin tabel dan koneksi.");
  else {setCourses((docs??[]) as Course[]);setAssessments((asData??[]) as Assessment[]);setSelected(null);setError("");}
  setLoading(false);
 } void load();return()=>{alive=false}},[client,semester,userId]);
 useEffect(()=>{let alive=true;async function loadChapters(){
  if(!client||!selected){setChapters([]);setActiveChapter(null);setChapterSources([]);return;}
  const {data,error}=await client.from("retail_course_chapters").select("id,document_id,chapter_number,title,learning_objectives,content,key_terms,case_study,exercises,simulation,publication_status").eq("document_id",selected.id).eq("publication_status","published").order("chapter_number");
  if(!alive)return;
  if(error){setError("Struktur 16 bab belum dapat dimuat: "+error.message);return;}
  const rows=(data??[]) as Chapter[];setChapters(rows);
  const current=rows.find(x=>x.id===activeChapter?.id)??rows[0]??null;setActiveChapter(current);
  if(rows.length){const {data:refs}=await client.from("retail_course_sources").select("id,chapter_id,source_type,title,authors,publication,publication_year,doi,url,citation,access_note").in("chapter_id",rows.map(x=>x.id));if(alive)setChapterSources((refs??[]) as ChapterSource[]);}
  const {data:progress}=await client.from("retail_learning_chapter_progress").select("chapter_id,status").eq("user_id",userId).in("chapter_id",rows.map(x=>x.id));
  if(alive)setChapterProgress((progress??[]).filter((x:any)=>x.status==="completed").map((x:any)=>x.chapter_id));
 }void loadChapters();return()=>{alive=false}},[client,selected?.id,userId]);
 const filtered=useMemo(()=>courses.filter(c=>!query||c.title.toLowerCase().includes(query.toLowerCase())),[courses,query]);
 const assessmentByDoc=new Map(assessments.map(a=>[a.document_id,a]));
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
   <p className="mt-2 text-xs leading-6 text-slate-500">Materi kurikulum Semester I–VII, studi kasus, latihan, dan evaluasi per mata kuliah. Pilih mata kuliah untuk belajar dan kerjakan soal evaluasi yang tersedia.</p>
   <div className="mt-5 grid grid-cols-1 gap-3 sm:grid-cols-2">
    <div className="glass rounded-xl p-4"><div className="text-[10px] text-slate-500">Mata kuliah semester ini</div><div className="mt-1 font-display text-2xl font-bold">{courses.length}</div></div>
    <div className="glass rounded-xl p-4"><div className="text-[10px] text-slate-500">Evaluasi tersedia</div><div className="mt-1 font-display text-2xl font-bold">{assessments.length}</div></div>
   </div>  </div>
  <div className="rounded-2xl border border-blue-100 bg-white p-4"><p className="text-[10px] font-bold tracking-wider text-blue-700">PILIH JALUR BELAJAR</p><h3 className="mt-1 text-sm font-bold text-slate-900">ORBITRA untuk setiap peran</h3><div className="mt-3 grid grid-cols-2 gap-2 sm:grid-cols-4">{[{id:"student",label:"Mahasiswa",desc:"Belajar konsep, tugas, dan praktik."},{id:"lecturer",label:"Dosen / Pengajar",desc:"Mengajar, memberi studi kasus, dan evaluasi."},{id:"entrepreneur",label:"Pengusaha",desc:"Menguji ide, pasar, dan model bisnis."},{id:"owner",label:"Owner / Manajer",desc:"Mengelola cabang, tim, KPI, dan profit."}].map(p=><button key={p.id} onClick={()=>setAudience(p.id)} className={"rounded-xl border p-3 text-left "+(audience===p.id?"border-blue-500 bg-blue-50":"border-slate-200 bg-white")}><span className="block text-xs font-bold text-slate-800">{p.label}</span><span className="mt-1 block text-[10px] leading-4 text-slate-500">{p.desc}</span></button>)}</div><p className="mt-3 text-[11px] leading-5 text-slate-600">{audience==="student"?"Fokus: literasi dasar, materi kuliah, latihan, kuis, proyek, dan portofolio.":audience==="lecturer"?"Fokus: bahan ajar, diskusi kelas, studi kasus, rubrik, dan evaluasi pembelajaran.":audience==="entrepreneur"?"Fokus: validasi ide, riset pasar, unit economics, model bisnis, dan eksperimen.":"Fokus: dashboard operasional, arus kas, stok, SDM, pelanggan, KPI, dan ekspansi."}</p></div>
  <div className="flex flex-wrap gap-2">{semesterNames.map((n,i)=><button key={n} onClick={()=>setSemester(i+1)} className={`rounded-xl border px-3 py-2 text-xs font-semibold ${semester===i+1?"border-blue-500 bg-blue-500 text-white":"border-slate-200 bg-white text-slate-600"}`}>{n}</button>)}</div>
  <div className="relative"><Search size={15} className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400"/><input value={query} onChange={e=>setQuery(e.target.value)} placeholder="Cari mata kuliah..." className="w-full rounded-xl border border-slate-200 bg-white py-3 pl-9 pr-4 text-sm outline-none"/></div>
  {loading&&<p className="text-sm text-slate-500">Memuat materi Akademi…</p>}{error&&<p className="rounded-xl bg-amber-50 p-3 text-xs text-amber-800">{error}</p>}
  {!loading&&!error&&<div className="grid gap-3 lg:grid-cols-[minmax(0,1fr)_minmax(0,1.25fr)]">
   <div className="space-y-2">{filtered.map(c=><button key={c.id} onClick={()=>{setSelected(c)}} className={`w-full rounded-xl border p-3 text-left ${selected?.id===c.id?"border-blue-400 bg-blue-50":"border-slate-200 bg-white"}`}><div className="flex items-start gap-2"><BookOpen size={16} className="mt-0.5 shrink-0 text-blue-600"/><span className="min-w-0 flex-1"><span className="block text-xs font-semibold">{c.title.replace(/^Semester [1-7] — /,"")}</span><span className="mt-1 block text-[10px] text-slate-500">{assessmentByDoc.has(c.id)?"Materi + evaluasi tersedia":"Materi tersedia"}</span></span></div></button>)}</div>
   <div className="glass min-w-0 rounded-2xl p-4 sm:p-5">
    {!selected?<div className="py-10 text-center text-sm text-slate-500"><BookOpen size={28} className="mx-auto mb-3 text-blue-500"/>Pilih mata kuliah untuk membuka materi dan evaluasi.</div>:<>
     <h3 className="font-display text-lg font-bold">{selected.title}</h3><p className="mt-2 text-xs leading-5 text-slate-500">{selected.summary}</p>
     <div className="my-4 rounded-xl border border-slate-200 bg-white p-4 sm:p-6"><FormattedLesson content={selected.content}/></div>
     <section className="my-5 rounded-2xl border border-blue-100 bg-white p-4">
      <div className="flex flex-wrap items-center justify-between gap-2"><div><div className="text-[10px] font-bold tracking-[.15em] text-blue-700">STRUKTUR KURIKULUM</div><h4 className="mt-1 text-sm font-bold text-slate-900">16 Bab Pembelajaran</h4><p className="mt-1 text-[10px] text-slate-500">Setiap bab memuat uraian, visual konsep, contoh terapan, KPI, latihan pemahaman, dan referensi yang tersedia.</p></div><span className="rounded-full bg-blue-50 px-3 py-1 text-[10px] font-semibold text-blue-800">{chapters.filter(ch=>ch.content.trim().length>500).length}/16 bab bermateri</span></div>
      <div className="mt-4 grid gap-2 sm:grid-cols-2">{chapters.map(ch=><button key={ch.id} onClick={()=>setActiveChapter(ch)} className={"rounded-xl border p-3 text-left "+(activeChapter?.id===ch.id?"border-blue-400 bg-blue-50":"border-slate-200 bg-white hover:bg-slate-50")}><div className="flex items-center gap-2"><span className="flex h-7 w-7 shrink-0 items-center justify-center rounded-lg bg-slate-100 text-[10px] font-bold text-slate-600">{String(ch.chapter_number).padStart(2,"0")}</span><span className="min-w-0 flex-1 text-xs font-semibold text-slate-800">{ch.title.replace(/^Bab [0-9]+ — /,"")}</span><span className="text-[9px] text-amber-700">{chapterProgress.includes(ch.id)?"Selesai":ch.publication_status==="published"?"Terbit":ch.publication_status==="review"?"Review":"Outline"}</span></div></button>)}</div>
      {activeChapter&&<div className="mt-4 rounded-xl border border-slate-200 bg-slate-50 p-4"><div className="text-[10px] font-bold tracking-wider text-blue-700">BAB {activeChapter.chapter_number} · {activeChapter.publication_status.toUpperCase()}</div><h5 className="mt-1 text-sm font-bold text-slate-900">{activeChapter.title}</h5><div className="mt-3"><p className="text-[10px] font-bold text-slate-600">Capaian pembelajaran</p><ul className="mt-2 list-disc space-y-1 pl-4 text-xs leading-5 text-slate-600">{activeChapter.learning_objectives.map((o,i)=><li key={i}>{o}</li>)}</ul></div><div className="mt-4 rounded-xl border border-cyan-100 bg-cyan-50/40 p-3"><p className="text-[10px] font-bold tracking-wider text-cyan-800">BELAJAR DENGAN VISUAL & PRAKTIK</p><p className="mt-1 text-xs leading-5 text-slate-600">Pahami alur konsep, coba lab interaktif, lalu uji pemahaman dengan studi kasus dan quick check.</p></div><ChapterMedia courseTitle={selected.title} title={activeChapter.title}/><RetailVisualLab title={selected.title+" "+activeChapter.title}/><ChapterFlashcards chapter={activeChapter}/>{activeChapter.content.trim()?<div className="mt-4 rounded-lg bg-white p-3"><FormattedLesson content={activeChapter.content}/></div>:<div className="mt-4 rounded-lg border border-amber-200 bg-amber-50 p-3 text-xs leading-5 text-amber-800">Bab ini sudah memiliki struktur dan capaian belajar, tetapi naskah ajar lengkap, contoh terapan, ilustrasi, latihan, simulasi, dan sumber ilmiahnya belum diisi. Statusnya tetap outline—tidak ditampilkan seolah-olah sudah menjadi materi lengkap.</div>}

       {Object.keys(activeChapter.case_study??{}).length>0?<div className="mt-4 rounded-xl border border-amber-200 bg-amber-50/70 p-3"><p className="text-[10px] font-bold tracking-wider text-amber-800">STUDI KASUS BAB INI</p><p className="mt-1 text-xs font-semibold text-slate-800">{String(activeChapter.case_study.title??"Kasus terapan")}</p><p className="mt-2 text-xs leading-6 text-slate-700">{String(activeChapter.case_study.brief??"")}</p>{Array.isArray(activeChapter.case_study.discussion_questions)&&<ol className="mt-2 list-decimal space-y-1 pl-4 text-xs leading-5 text-slate-700">{(activeChapter.case_study.discussion_questions as string[]).map((q,i)=><li key={i}>{q}</li>)}</ol>}</div>:<div className="mt-4 rounded-xl border border-rose-200 bg-rose-50 p-3"><p className="text-[10px] font-bold tracking-wider text-rose-800">STUDI KASUS BELUM TERSEDIA</p><p className="mt-1 text-xs leading-5 text-rose-800">Bab ini belum memiliki studi kasus khusus yang tersimpan. Bab tidak akan ditampilkan seolah-olah sudah lengkap.</p></div>}
       {activeChapter.exercises?.length>0&&<div className="mt-4 rounded-xl border border-blue-100 bg-blue-50/60 p-3"><p className="text-[10px] font-bold tracking-wider text-blue-800">LATIHAN DAN TUGAS</p>{activeChapter.exercises.map((ex:any,i)=><div key={i} className="mt-2 rounded-lg bg-white p-3"><p className="text-[10px] font-semibold uppercase text-blue-700">{ex.type??"Latihan"}</p><p className="mt-1 text-xs leading-6 text-slate-700">{ex.prompt??String(ex)}</p></div>)}</div>}
       {Object.keys(activeChapter.simulation??{}).length>0&&<div className="mt-4 rounded-xl border border-cyan-100 bg-cyan-50/60 p-3"><p className="text-[10px] font-bold tracking-wider text-cyan-800">PRAKTIKUM / SIMULASI</p><p className="mt-1 text-xs font-semibold text-slate-800">{String(activeChapter.simulation.title??"Praktikum")}</p><p className="mt-1 text-xs leading-6 text-slate-700">{String(activeChapter.simulation.description??"")}</p></div>}
       <div className="mt-4"><p className="text-[10px] font-bold text-slate-600">Sumber ilmiah dan referensi bab</p>{chapterSources.filter(s=>s.chapter_id===activeChapter.id).length?chapterSources.filter(s=>s.chapter_id===activeChapter.id).map(s=><div key={s.id} className="mt-2 rounded-lg bg-white p-3 text-[11px] leading-5"><p className="font-semibold text-slate-800">{s.citation}</p>{s.doi&&<a className="text-blue-700 underline" href={"https://doi.org/"+s.doi} target="_blank" rel="noreferrer">DOI: {s.doi}</a>}{s.url&&<a className="ml-2 text-blue-700 underline" href={s.url} target="_blank" rel="noreferrer">Buka sumber</a>}</div>):<p className="mt-2 text-xs text-slate-500">Referensi terverifikasi untuk bab ini belum dimasukkan.</p>}</div>
       <div className="mt-4 flex flex-wrap items-center justify-between gap-2 border-t border-slate-200 pt-3"><span className="text-[10px] text-slate-500">{chapterProgress.includes(activeChapter.id)?"Progres bab tersimpan":"Selesaikan materi dan latihan untuk mencatat progres."}</span><button onClick={()=>void completeChapter(activeChapter)} disabled={chapterSaving||chapterProgress.includes(activeChapter.id)||!activeChapter.content.trim()} className="rounded-lg bg-emerald-700 px-3 py-2 text-[11px] font-semibold text-white disabled:opacity-40">{chapterSaving?"Menyimpan…":chapterProgress.includes(activeChapter.id)?"Bab selesai ✓":"Tandai bab selesai"}</button></div>{chapterNotice&&<p className="mt-2 text-[11px] text-slate-600">{chapterNotice}</p>}
      </div>}
     </section>
     {assessmentByDoc.has(selected.id)&&<CourseAssessment client={client} userId={userId} assessment={assessmentByDoc.get(selected.id)!}/>}
     <p className="mt-3 rounded-lg bg-amber-50 p-3 text-[10px] leading-5 text-amber-800">Catatan akademik: materi ini merupakan bahan pembelajaran yang masih perlu proses peninjauan dan pencantuman referensi sebelum dipublikasikan sebagai kurikulum final.</p>
    </>}
   </div>
  </div>}
  <RetailCapstone client={client} userId={userId}/>
 </section>;
}
