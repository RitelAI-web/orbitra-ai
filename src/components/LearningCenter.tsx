import { Fragment, useEffect, useMemo, useRef, useState } from "react";
import type { ReactNode } from "react";
import type { SupabaseClient } from "@supabase/supabase-js";
import { BookOpen, GraduationCap, Search } from "lucide-react";

type Course = { id: string; title: string; summary: string; content: string; publication_status: string };
type AssessmentOption = {id:string;label:string;correct:boolean;explanation:string};
type AssessmentQuestion = {id:string;prompt:string;options:AssessmentOption[]};
type Assessment = {id:string;document_id:string;title:string;questions:AssessmentQuestion[];passing_score:number};
type Chapter = {id:string;document_id:string;chapter_number:number;title:string;learning_objectives:string[];content:string;key_terms:string[];case_study:Record<string,unknown>;exercises:unknown[];simulation:Record<string,unknown>;visualization:Record<string,unknown>|null;publication_status:string};
type ChapterSource = {id:string;chapter_id:string;source_type:string;title:string;authors:string|null;publication:string|null;publication_year:number|null;doi:string|null;url:string|null;citation:string;access_note:string|null};
const semesterNames = ["Semester I","Semester II","Semester III","Semester IV","Semester V","Semester VI","Semester VII"];

function renderInline(text:string){
 const cleaned=text
  .replace(/\\([*_#])/g,"$1")
  .replace(/\s+#+\s*$/g,"")
  .replace(/(^|\s)\*{1,3}(?=\S)/g,"$1")
  .replace(/(?<=\S)\*{1,3}(?=\s|$)/g,"")
  .replace(/(^|\s)_{1,2}(?=\S)/g,"$1")
  .replace(/(?<=\S)_{1,2}(?=\s|$)/g,"");
 const tokenPattern=/(\*\*[^*]+\*\*|__[^_]+__|\*[^*]+\*|_[^_]+_)/g;
 return cleaned.split(tokenPattern).map((part,i)=>{
  if((part.startsWith("**")&&part.endsWith("**"))||(part.startsWith("__")&&part.endsWith("__"))) return <strong key={i} className="font-semibold text-slate-900">{part.slice(2,-2)}</strong>;
  if((part.startsWith("*")&&part.endsWith("*"))||(part.startsWith("_")&&part.endsWith("_"))) return <em key={i} className="italic text-slate-700">{part.slice(1,-1)}</em>;
  return part;
 });
}
function chapterTextMatchesTitle(chapter:Chapter){
 const firstHeading=(chapter.content.match(/^#{1,3}\s+(.+)$/m)?.[1]??"").replace(/^Bab\s+\d+\s*[—:-]?\s*/i,"");
 const normalize=(value:string)=>value.toLocaleLowerCase("id").normalize("NFD").replace(/[\u0300-\u036f]/g,"").replace(/[^a-z0-9 ]/g," ").replace(/\s+/g," ").trim();
 const expected=normalize(chapter.title.replace(/^Bab\s+\d+\s*[—:-]?\s*/i,""));
 const actual=normalize(firstHeading);
 if(!actual||!expected)return false;
 if(actual===expected||actual.includes(expected)||expected.includes(actual))return true;
 const a=new Set(actual.split(" ").filter(x=>x.length>3));
 const b=expected.split(" ").filter(x=>x.length>3);
 const overlap=b.filter(x=>a.has(x)).length/Math.max(1,b.length);
 return overlap>=0.6;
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
  if(line.startsWith("```")){flush();const codeLines:string[]=[];i++;while(i<lines.length&&!lines[i].trim().startsWith("```")){codeLines.push(lines[i]);i++;}blocks.push(<pre key={blocks.length} className="my-4 overflow-x-auto rounded-xl border border-slate-800 bg-slate-950 p-4 text-xs leading-6 text-slate-100"><code>{codeLines.join("\n")}</code></pre>);continue;}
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
 const submitLock=useRef(false);
 const [notice,setNotice]=useState("");
 const correctCount=assessment.questions.filter(q=>q.options.some(o=>o.id===answers[q.id]&&o.correct)).length;
 async function submit(){
  if(submitLock.current||!client||assessment.questions.some(q=>!answers[q.id])){if(!client||assessment.questions.some(q=>!answers[q.id]))setNotice("Jawab seluruh pertanyaan sebelum mengirim.");return;}
  submitLock.current=true;
  const score=Math.round(correctCount/assessment.questions.length*100),passed=score>=assessment.passing_score;
  setBusy(true);setNotice("");
  try{
   const {error}=await client.from("retail_learning_assessment_attempts").insert({assessment_id:assessment.id,user_id:userId,answers,score,passed});
   if(error){setNotice("Jawaban belum tersimpan: "+error.message);return;}
   setResult({score,passed,answers:{...answers}});
  }catch(error){
   setNotice("Koneksi terputus. Jawaban belum dapat dipastikan tersimpan; periksa riwayat sebelum mengirim ulang.");
  }finally{
   submitLock.current=false;
   setBusy(false);
  }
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
 const saveLock=useRef(false);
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
  if(saveLock.current||!client)return;
  if(submit&&completed!==7){setNotice("Lengkapi seluruh 7 tahap (minimal 80 karakter per tahap) sebelum mengirim proyek akhir.");return;}
  saveLock.current=true;setSaving(true);setNotice("");
  try{
   const payload={user_id:userId,title:projectTitle.trim()||"Rencana Bisnis Ritel Saya",current_stage:stage+1,stage_work:stageWork,status:submit?"submitted":"in_progress",updated_at:new Date().toISOString()};
   const result=projectId
    ? await client.from("retail_learning_capstone_projects").update(payload).eq("id",projectId).eq("user_id",userId).select("id").single()
    : await client.from("retail_learning_capstone_projects").insert(payload).select("id").single();
   if(result.error){setNotice("Gagal menyimpan proyek: "+result.error.message);return;}
   if(!projectId)setProjectId(result.data.id);
   setNotice(submit?"Proyek akhir berhasil dikirim dan tersimpan.":"Tahap proyek berhasil disimpan ke akun.");
  }catch{
   setNotice("Koneksi bermasalah. Status penyimpanan belum dapat dipastikan; periksa proyek sebelum mencoba kembali.");
  }finally{
   saveLock.current=false;setSaving(false);
  }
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


function ChapterVisualization({data}:{data:Record<string,unknown>|null}) {
 const [checkedSteps,setCheckedSteps]=useState<Record<number,boolean>>({});
 const [activeFlowStep,setActiveFlowStep]=useState<number>(0);
 const [activeFlowNode,setActiveFlowNode]=useState<string>("");
 if(!data) return <div className="mt-4 rounded-xl border border-amber-200 bg-amber-50 p-3 text-xs leading-5 text-amber-900"><b>Visualisasi khusus bab belum tersedia atau belum tervalidasi.</b><p className="mt-1">Diagram tidak diganti ilustrasi generik.</p></div>;
 const visualType = String(data.kind ?? data.type ?? "");
 if(visualType==="customer_journey" && Array.isArray(data.stages)) {
  const stages=data.stages as Array<{name:string;action:string;touchpoints:string[];emotion:string;pain_point:string;opportunity:string;owner:string;metric:string}>;
  if(stages.length<5 || stages.some(stage=>!stage || typeof stage!=="object" || typeof stage.name!=="string" || !stage.name.trim() || typeof stage.action!=="string" || !stage.action.trim() || !Array.isArray(stage.touchpoints) || stage.touchpoints.some(point=>typeof point!=="string" || !point.trim()) || typeof stage.pain_point!=="string" || !stage.pain_point.trim() || typeof stage.opportunity!=="string" || !stage.opportunity.trim())) {
   return <div className="mt-4 rounded-xl border border-amber-200 bg-amber-50 p-3 text-xs text-amber-900"><b>Journey map belum lengkap.</b><p className="mt-1">Setiap tahap perlu aktivitas, touchpoint, pain point, dan peluang perbaikan.</p></div>;
  }
  return <figure className="mt-4 rounded-2xl border border-fuchsia-200 bg-gradient-to-br from-fuchsia-50 via-white to-cyan-50 p-3 sm:p-4">
   <figcaption className="text-sm font-bold text-slate-950">{String(data.title??"Customer journey map")}</figcaption>
   <p className="mt-1 text-[10px] leading-5 text-slate-600">{String(data.caption??"")}</p>
   <div className="mt-3 grid gap-3 sm:grid-cols-2 xl:grid-cols-5">
    {stages.map((stage,i)=><section key={stage.name} className="min-w-0 overflow-hidden rounded-xl border border-white bg-white/95 shadow-sm">
     <div className="flex items-center gap-2 bg-gradient-to-r from-fuchsia-100 to-cyan-100 px-3 py-2">
      <span className="flex h-7 w-7 shrink-0 items-center justify-center rounded-full bg-slate-900 text-[11px] font-bold text-white">{i+1}</span>
      <h4 className="text-xs font-bold text-slate-900">{stage.name}</h4>
     </div>
     <div className="space-y-2 p-3">
      <div><div className="text-[9px] font-black tracking-wider text-slate-400">AKTIVITAS PELANGGAN</div><p className="mt-1 text-[11px] leading-5 text-slate-700">{stage.action}</p></div>
      <div><div className="text-[9px] font-black tracking-wider text-slate-400">TOUCHPOINT</div><div className="mt-1 flex flex-wrap gap-1">{stage.touchpoints.map(point=><span key={point} className="rounded-full bg-cyan-50 px-2 py-1 text-[9px] font-medium text-cyan-900">{point}</span>)}</div></div>
      <div className="rounded-lg bg-amber-50 px-2.5 py-2"><div className="text-[9px] font-black tracking-wider text-amber-700">EMOSI</div><p className="mt-1 text-[10px] font-semibold text-amber-950">{stage.emotion}</p></div>
      <div className="rounded-lg border border-rose-100 bg-rose-50/70 px-2.5 py-2"><div className="text-[9px] font-black tracking-wider text-rose-700">PAIN POINT</div><p className="mt-1 text-[10px] leading-5 text-rose-950">{stage.pain_point}</p></div>
      <div className="rounded-lg border border-emerald-100 bg-emerald-50/70 px-2.5 py-2"><div className="text-[9px] font-black tracking-wider text-emerald-700">PELUANG PERBAIKAN</div><p className="mt-1 text-[10px] leading-5 text-emerald-950">{stage.opportunity}</p></div>
      <div className="border-t border-slate-100 pt-2"><p className="text-[9px] leading-4 text-slate-500">PIC: <b className="text-slate-700">{stage.owner}</b></p><p className="mt-1 text-[9px] leading-4 text-slate-500">Metrik: <b className="text-slate-700">{stage.metric}</b></p></div>
     </div>
    </section>)}
   </div>
  </figure>;
 }
 if(visualType==="process_flow" && Array.isArray(data.nodes) && Array.isArray(data.edges)) {
  // Accept both explicit graph data and the linear steps format used by Academy chapter migrations.
  // Steps are normalized into a connected graph so saved learning visuals render instead of failing validation.
  const stepItems=Array.isArray(data.steps) ? data.steps : [];
  const normalizedSteps=stepItems.map((step,i)=>{
   if(typeof step==="string") return {id:`step-${i+1}`,label:step.trim(),detail:""};
   if(step&&typeof step==="object") {
    const item=step as {title?:unknown;label?:unknown;description?:unknown;detail?:unknown;outcome?:unknown};
    return {id:`step-${i+1}`,label:String(item.title??item.label??"").trim(),detail:String(item.description??item.detail??item.outcome??"").trim()};
   }
   return {id:`step-${i+1}`,label:"",detail:""};
  });
  const suppliedNodes=Array.isArray(data.nodes) ? data.nodes : [];
  const suppliedEdges=Array.isArray(data.edges) ? data.edges : [];
  const nodes=(suppliedNodes.length ? suppliedNodes : normalizedSteps.map(({id,label,detail})=>({id,label,description:detail}))) as Array<{id:string;label:string;description?:string;detail?:string;outcome?:string}>;
  const edges=(suppliedEdges.length ? suppliedEdges : nodes.slice(1).map((node,i)=>({from:nodes[i].id,to:node.id}))) as Array<{from:string;to:string}>;
  const labels=new Map(nodes.filter(node=>node&&typeof node==="object"&&typeof node.id==="string"&&node.id.trim()&&typeof node.label==="string"&&node.label.trim()).map(node=>[node.id,node.label]));
  const validEdges=edges.filter(edge=>!!edge&&typeof edge.from==="string"&&typeof edge.to==="string"&&edge.from!==edge.to&&labels.has(edge.from)&&labels.has(edge.to));
  const nodeDetails=new Map(nodes.filter(node=>node&&labels.has(node.id)).map((node,index)=>{
   const step=normalizedSteps[index];
   const direct=String(node.description??node.detail??node.outcome??"").trim();
   return [node.id,direct||(step?.label===node.label?step.detail:"")];
  }));
  const selectedFlowNode=labels.has(activeFlowNode)?activeFlowNode:(nodes.find(node=>node&&typeof node.id==="string"&&labels.has(node.id))?.id??"");
  const duplicateIds=nodes.length-labels.size;
  if(labels.size<3||validEdges.length<2||duplicateIds>0||validEdges.length!==edges.length) {
   return <div className="mt-4 rounded-xl border border-amber-200 bg-amber-50 p-3 text-xs leading-5 text-amber-900"><b>Diagram proses belum layak ditampilkan.</b><p className="mt-1">Diperlukan minimal tiga node ber-ID unik dan berlabel, serta dua relasi valid. Relasi harus menghubungkan dua node berbeda yang tersedia.</p></div>;
  }
  const connected=new Set(validEdges.flatMap(edge=>[edge.from,edge.to]));
  const isolated=nodes.filter(node=>labels.has(node.id)&&!connected.has(node.id));
  return <figure className="mt-4 rounded-2xl border border-cyan-200 bg-white p-3 sm:p-4">
   <figcaption className="text-xs font-bold text-slate-900">{String(data.title??"Alur proses bab")}</figcaption>
   <div className="mt-3 grid gap-2 sm:grid-cols-2 lg:grid-cols-3">
    {nodes.filter(node=>labels.has(node.id)).map(node=><button key={node.id} type="button" aria-pressed={selectedFlowNode===node.id} onClick={()=>setActiveFlowNode(node.id)} className={"rounded-xl border p-3 text-left transition-colors "+(selectedFlowNode===node.id?"border-cyan-400 bg-cyan-100/80 ring-2 ring-cyan-100":"border-cyan-100 bg-cyan-50/60 hover:border-cyan-300")}>
     <span className="block text-xs font-semibold leading-5 text-slate-800">{node.label}</span>
     <span className="mt-1 block text-[9px] font-semibold text-cyan-800">{selectedFlowNode===node.id?"Tahap dipilih":"Pilih tahap"}</span>
    </button>)}
   </div>
   {selectedFlowNode&&<div role="status" aria-live="polite" className="mt-3 rounded-xl border border-cyan-200 bg-cyan-50/70 p-3">
    <p className="text-[10px] font-bold tracking-wider text-cyan-900">DETAIL TAHAP TERPILIH</p>
    <p className="mt-1 text-sm font-bold text-slate-900">{labels.get(selectedFlowNode)}</p>
    <p className="mt-1 text-xs leading-5 text-slate-700">{nodeDetails.get(selectedFlowNode)||"Detail tahap belum dicantumkan pada data visualisasi ini."}</p>
   </div>}
   <div className="mt-3 rounded-xl border border-slate-100 bg-slate-50 p-3">
    <p className="mb-2 text-[10px] font-bold tracking-wider text-slate-500">HUBUNGAN PROSES</p>
    <div className="space-y-2">{validEdges.map((edge,i)=><div key={edge.from+"-"+edge.to+"-"+i} className="flex flex-wrap items-center gap-2 text-[11px]">
     <span className="rounded-lg bg-white px-2.5 py-1.5 font-semibold text-slate-700">{labels.get(edge.from)}</span><span aria-hidden="true" className="font-bold text-cyan-700">→</span><span className="rounded-lg bg-white px-2.5 py-1.5 font-semibold text-slate-700">{labels.get(edge.to)}</span>
    </div>)}</div>
   </div>
   {isolated.length>0&&<div className="mt-3 border-t border-slate-100 pt-3"><p className="mb-2 text-[10px] font-semibold text-slate-500">Node tanpa relasi yang dinyatakan</p><div className="flex flex-wrap gap-2">{isolated.map(node=><span key={node.id} className="rounded-lg border border-slate-200 bg-slate-50 px-3 py-2 text-[11px] text-slate-700">{node.label}</span>)}</div></div>}
   <p className="mt-2 text-[10px] leading-5 text-slate-600">{String(data.caption??"")}</p>
  </figure>;
 }
 if(visualType==="process_flow" && Array.isArray(data.steps)) {
  const steps=data.steps as Array<string|{title?:string;label?:string;description?:string;detail?:string;outcome?:string}>;
  const validSteps=steps.filter(step=>typeof step==="string"?step.trim().length>=3:!!(step.title?.trim()||step.label?.trim())&&!!(step.description?.trim()||step.detail?.trim()||step.outcome?.trim()));
  if(validSteps.length<3 || validSteps.length!==steps.length) return <div className="mt-4 rounded-xl border border-amber-200 bg-amber-50 p-3 text-xs text-amber-900"><b>Alur proses belum lengkap.</b><p className="mt-1">Minimal tiga langkah harus memiliki label dan penjelasan atau hasil yang dapat dibaca.</p></div>;
  const activeIndex=Math.min(activeFlowStep,steps.length-1);
  const selectedStep=steps[activeIndex];
  const selectedTitle=typeof selectedStep==="string"?selectedStep:String(selectedStep.title??selectedStep.label??"Langkah "+(activeIndex+1));
  const selectedDetail=typeof selectedStep==="string"?"":String(selectedStep.description??selectedStep.detail??"");
  const selectedOutcome=typeof selectedStep==="string"?"":String(selectedStep.outcome??"");
  return <figure className="mt-4 rounded-2xl border border-cyan-200 bg-white p-3 sm:p-4">
   <figcaption className="text-xs font-bold text-slate-900">{String(data.title??"Alur proses bab")}</figcaption>
   <ol className="mt-3 grid gap-2 sm:grid-cols-2">
    {steps.map((step,i)=>{
     const structured=typeof step==="string"?null:step;
     const heading=typeof step==="string"?step:String(structured?.title??structured?.label??"Langkah "+(i+1));
     const detail=String(structured?.description??structured?.detail??"");
     const outcome=String(structured?.outcome??"");
     return <li key={i}>
      <button type="button" aria-pressed={activeIndex===i} onClick={()=>setActiveFlowStep(i)} className={"flex w-full items-start gap-3 rounded-xl border p-3 text-left transition-colors "+(activeIndex===i?"border-cyan-400 bg-cyan-100/80 ring-2 ring-cyan-100":"border-cyan-100 bg-cyan-50/60 hover:border-cyan-300")}>
       <span className="flex h-7 w-7 shrink-0 items-center justify-center rounded-full bg-cyan-700 text-[11px] font-bold text-white">{i+1}</span>
       <div className="min-w-0 pt-0.5"><div className="text-xs font-semibold leading-5 text-slate-800">{heading}</div>
        {detail&&<p className="mt-1 text-[11px] leading-5 text-slate-600">{detail}</p>}
        {outcome&&<p className="mt-1 rounded-lg bg-white/80 px-2 py-1.5 text-[10px] leading-4 text-cyan-900"><b>Hasil:</b> {outcome}</p>}
       </div>
      </button>
     </li>;
    })}
   </ol>
   <div role="status" aria-live="polite" className="mt-3 rounded-xl border border-cyan-200 bg-cyan-50/70 p-3">
    <p className="text-[10px] font-bold tracking-wider text-cyan-900">LANGKAH TERPILIH · {activeIndex+1}/{steps.length}</p>
    <p className="mt-1 text-sm font-bold text-slate-900">{selectedTitle}</p>
    {selectedDetail&&<p className="mt-1 text-xs leading-5 text-slate-700">{selectedDetail}</p>}
    {selectedOutcome&&<p className="mt-2 rounded-lg bg-white px-2.5 py-2 text-[11px] leading-5 text-cyan-900"><b>Hasil yang diharapkan:</b> {selectedOutcome}</p>}
   </div>
   <p className="mt-2 text-[10px] leading-5 text-slate-600">{String(data.caption??"")}</p>
  </figure>;
 }
 if(visualType==="dashboard" && Array.isArray(data.sections)) {
  const sections=data.sections as Array<{label:string;items:string[]}>;
  if(sections.length===0||sections.some(section=>!section||typeof section.label!=="string"||!section.label.trim()||!Array.isArray(section.items)||section.items.some(item=>typeof item!=="string"||!item.trim()))) return <div className="mt-4 rounded-xl border border-amber-200 bg-amber-50 p-3 text-xs text-amber-900"><b>Dashboard bab belum valid.</b><p className="mt-1">Setiap bagian wajib memiliki label dan daftar indikator berupa teks.</p></div>;
  return <figure className="mt-4 rounded-2xl border border-violet-200 bg-white p-3 sm:p-4">
   <figcaption className="text-xs font-bold text-slate-900">{String(data.title??"Peta indikator bab")}</figcaption>
   <div className="mt-3 grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
    {sections.map((section,i)=><section key={section.label} className="rounded-xl border border-violet-100 bg-violet-50/60 p-3">
     <div className="flex items-center gap-2"><span className="flex h-7 w-7 items-center justify-center rounded-lg bg-violet-700 text-[11px] font-bold text-white">{i+1}</span><b className="text-xs text-violet-950">{section.label}</b></div>
     <ul className="mt-2 space-y-1.5">{section.items.map(item=><li key={item} className="flex gap-2 text-[11px] leading-5 text-slate-700"><span className="mt-1.5 h-1.5 w-1.5 shrink-0 rounded-full bg-violet-500"/>{item}</li>)}</ul>
    </section>)}
   </div><p className="mt-3 text-[10px] leading-5 text-slate-600">{String(data.caption??"")}</p>
  </figure>;
 }
 if(visualType==="audience_matrix" && Array.isArray(data.columns) && Array.isArray(data.rows)) {
  const columns=data.columns as string[], rows=data.rows as string[][];
  if(columns.length<2||columns.some(col=>typeof col!=="string"||!col.trim())||rows.length===0||rows.some(row=>!Array.isArray(row)||row.length!==columns.length||row.some(cell=>typeof cell!=="string"))) return <div className="mt-4 rounded-xl border border-amber-200 bg-amber-50 p-3 text-xs text-amber-900"><b>Matriks bab belum valid.</b><p className="mt-1">Matriks memerlukan minimal dua kolom dan baris dengan jumlah sel yang konsisten.</p></div>;
  return <figure className="mt-4 overflow-hidden rounded-2xl border border-sky-200 bg-white">
   <figcaption className="bg-sky-50 px-4 py-3 text-xs font-bold text-sky-950">{String(data.title??"Matriks analisis")}</figcaption>
   <div className="overflow-x-auto"><table className="min-w-full text-left text-[11px]"><thead><tr>{columns.map(col=><th key={col} className="border-y border-sky-100 bg-sky-50/60 px-3 py-2 font-bold text-sky-950">{col}</th>)}</tr></thead><tbody>{rows.map((row,i)=><tr key={i} className="odd:bg-white even:bg-slate-50">{columns.map((_,j)=><td key={j} className="border-b border-slate-100 px-3 py-2.5 leading-5 text-slate-700">{row[j]??"—"}</td>)}</tr>)}</tbody></table></div>
   <p className="px-4 py-3 text-[10px] leading-5 text-slate-600">{String(data.caption??"")}</p>
  </figure>;
 }
 if(visualType==="editing_checklist" && Array.isArray(data.steps)) {
  const steps=data.steps as string[];
  const completed=steps.filter((_,i)=>!!checkedSteps[i]).length;
  return <figure className="mt-4 rounded-2xl border border-emerald-200 bg-white p-3 sm:p-4">
   <div className="flex flex-wrap items-center justify-between gap-2"><figcaption className="text-xs font-bold text-slate-900">{String(data.title??"Checklist pemeriksaan")}</figcaption><span className="rounded-full bg-emerald-50 px-2.5 py-1 text-[10px] font-bold text-emerald-800">{completed}/{steps.length} selesai</span></div>
   <div className="mt-2 h-1.5 overflow-hidden rounded-full bg-emerald-100"><div className="h-full rounded-full bg-emerald-600 transition-all" style={{width:`${steps.length?completed/steps.length*100:0}%`}}/></div>
   <ol className="mt-3 space-y-2">{steps.map((step,i)=><li key={i}><label className={`flex cursor-pointer items-start gap-3 rounded-xl border p-3 transition-colors ${checkedSteps[i]?"border-emerald-300 bg-emerald-50":"border-slate-200 bg-white hover:border-emerald-200"}`}><input type="checkbox" checked={!!checkedSteps[i]} onChange={e=>setCheckedSteps(prev=>({...prev,[i]:e.target.checked}))} className="mt-0.5 h-4 w-4 accent-emerald-700"/><span className={`text-xs leading-5 ${checkedSteps[i]?"text-emerald-900":"text-slate-700"}`}>{step}</span></label></li>)}</ol>
   <div className="mt-3 flex items-center justify-between gap-2"><p className="text-[10px] leading-5 text-slate-600">{String(data.caption??"")}</p><button type="button" onClick={()=>setCheckedSteps({})} className="shrink-0 rounded-lg border border-slate-200 px-2.5 py-1.5 text-[10px] font-semibold text-slate-600">Reset</button></div>
  </figure>;
 }
 if(visualType==="argument_map" && Array.isArray(data.nodes) && Array.isArray(data.edges)) {
  const nodes=data.nodes as Array<{id:string;label:string}>, edges=data.edges as Array<{from:string;to:string}>;
  const nodeIds=new Set(nodes.filter(node=>node&&typeof node.id==="string"&&node.id.trim()&&typeof node.label==="string"&&node.label.trim()).map(node=>node.id));
  if(nodes.length<2||nodeIds.size!==nodes.length||edges.length===0||edges.some(edge=>!edge||!nodeIds.has(edge.from)||!nodeIds.has(edge.to)||edge.from===edge.to)) return <div className="mt-4 rounded-xl border border-amber-200 bg-amber-50 p-3 text-xs text-amber-900"><b>Peta argumentasi belum valid.</b><p className="mt-1">Node harus memiliki ID unik dan label; setiap relasi harus menghubungkan dua node berbeda yang tersedia.</p></div>;
  const byId=new Map(nodes.map(node=>[node.id,node.label]));
  return <figure className="mt-4 rounded-2xl border border-amber-200 bg-white p-3 sm:p-4">
   <figcaption className="text-xs font-bold text-slate-900">{String(data.title??"Peta alur argumentasi")}</figcaption>
   <div className="mt-3 space-y-2">{edges.map(edge=><div key={edge.from+"-"+edge.to} className="grid grid-cols-[1fr_auto_1fr] items-center gap-2">
    <div className="rounded-xl border border-amber-100 bg-amber-50 p-2.5 text-center text-[11px] font-semibold leading-5 text-amber-950">{byId.get(edge.from)??edge.from}</div>
    <span className="text-amber-600">→</span>
    <div className="rounded-xl border border-orange-100 bg-orange-50 p-2.5 text-center text-[11px] font-semibold leading-5 text-orange-950">{byId.get(edge.to)??edge.to}</div>
   </div>)}</div>
   <p className="mt-3 text-[10px] leading-5 text-slate-600">{String(data.caption??"")}</p>
  </figure>;
 }
 if(visualType!=="fishbone" || !Array.isArray(data.branches)) return <div className="mt-4 rounded-xl border border-amber-200 bg-amber-50 p-3 text-xs leading-5 text-amber-900"><b>Jenis visualisasi bab belum didukung atau belum tervalidasi.</b><p className="mt-1">Konten visual tidak diganti diagram generik.</p></div>;
 const branches=data.branches as Array<{label:string;causes:string[]}>;
 const problem=typeof data.problem==="string"?data.problem.trim():"";
 const branchesAreValid=branches.length>=3&&branches.every(branch=>
  !!branch&&typeof branch.label==="string"&&branch.label.trim().length>=2
  &&Array.isArray(branch.causes)&&branch.causes.length>=2
  &&branch.causes.every(cause=>typeof cause==="string"&&cause.trim().length>=3)
 );
 if(!problem||!branchesAreValid) return <div className="mt-4 rounded-xl border border-amber-200 bg-amber-50 p-3 text-xs leading-5 text-amber-900"><b>Diagram fishbone belum lengkap.</b><p className="mt-1">Diperlukan masalah utama dan minimal tiga cabang; setiap cabang harus memiliki label serta sedikitnya dua penyebab yang dapat dibaca.</p></div>;
 return <figure className="mt-4 rounded-2xl border border-cyan-200 bg-white p-3 sm:p-4">
  <figcaption className="text-xs font-bold text-slate-900">{String(data.title??"Diagram konsep bab")}</figcaption>
  <div className="mt-3 grid gap-2 sm:grid-cols-2">
   {branches.map((branch,i)=><div key={branch.label} className="rounded-xl border border-cyan-100 bg-cyan-50/60 p-3">
    <div className="flex items-center gap-2"><span className="flex h-6 w-6 items-center justify-center rounded-full bg-cyan-700 text-[10px] font-bold text-white">{i+1}</span><b className="text-xs text-cyan-950">{branch.label}</b></div>
    <ul className="mt-2 list-disc space-y-1 pl-5 text-[11px] leading-5 text-slate-700">{branch.causes.map(cause=><li key={cause}>{cause}</li>)}</ul>
   </div>)}
  </div>
  <div className="mt-3 rounded-xl border-2 border-rose-200 bg-rose-50 p-3"><div className="text-[9px] font-bold tracking-wider text-rose-700">EFEK / MASALAH YANG DIANALISIS</div><p className="mt-1 text-sm font-bold text-rose-950">{String(data.problem??"")}</p></div>
  <p className="mt-2 text-[10px] leading-5 text-slate-600">{String(data.caption??"")}</p>
 </figure>;
}

function ChapterPractice({chapter,userId}:{chapter:Chapter;userId:string}){
 const [drafts,setDrafts]=useState<Record<number,string>>({});
 const [saved,setSaved]=useState<number[]>([]);
 const [revealed,setRevealed]=useState<number[]>([]);
 const [storageNotice,setStorageNotice]=useState("");
 const storageKey="orbitra-practice-"+userId+"-"+chapter.id;
 useEffect(()=>{try{const raw=localStorage.getItem(storageKey);if(raw){const data=JSON.parse(raw);setDrafts(data.drafts??{});setSaved(data.saved??[]);}}catch{ /* Ignore malformed local practice cache. */}},[storageKey]);
 const tasks=(chapter.exercises??[]) as Array<Record<string,unknown>>;
 function save(index:number){const next=[...new Set([...saved,index])];try{localStorage.setItem(storageKey,JSON.stringify({drafts,saved:next}));setSaved(next);setStorageNotice("");}catch{setStorageNotice("Penyimpanan perangkat tidak tersedia. Jawaban tetap tampil di sesi ini, tetapi belum tersimpan untuk dibuka kembali.");}}
 return <section className="mt-5 rounded-2xl border border-indigo-100 bg-white p-4 sm:p-5">
  <div className="flex flex-wrap items-center justify-between gap-2"><div><p className="text-[10px] font-black tracking-[.16em] text-indigo-700">WORKSHOP & TUGAS TERAPAN</p><h4 className="mt-1 text-base font-bold text-slate-900">Buktikan kamu bisa menerapkan materi</h4><p className="mt-1 text-xs leading-5 text-slate-500">Kerjakan dengan analisismu sendiri. Simpan jawaban sebagai catatan latihan, lalu bandingkan dengan kunci dan pembahasan.</p></div><span className="rounded-full bg-indigo-50 px-3 py-1.5 text-xs font-bold text-indigo-800">{saved.length}/{tasks.length} tersimpan</span></div>
  <div className="mt-4 space-y-3">{tasks.map((task,i)=>{const answer=task.answer??task.answer_key??task.expected_answer??task.model_answer;const explanation=task.explanation??task.rationale??task.discussion;return <article key={i} className="overflow-hidden rounded-xl border border-slate-200">
   <div className="flex items-center justify-between gap-2 bg-slate-50 px-3 py-2"><span className="text-[10px] font-bold tracking-wider text-indigo-700">{task.type==="management_decision_lab"?"MANAGEMENT DECISION LAB":`TUGAS ${String(i+1).padStart(2,"0")} · ${String(task.type??"APLIKASI KONSEP").toUpperCase()}`}</span><span className="text-[10px] font-semibold text-slate-500">{saved.includes(i)?"Tersimpan":"Belum dikerjakan"}</span></div>
   <div className="p-3 sm:p-4"><p className="text-sm font-semibold leading-6 text-slate-800">{String(task.prompt??"Instruksi tugas belum tersedia.")}</p>
    <label className="mt-3 block text-[11px] font-semibold text-slate-600">Jawaban / analisis kamu<textarea value={drafts[i]??""} onChange={e=>setDrafts(prev=>({...prev,[i]:e.target.value}))} rows={4} placeholder="Tuliskan langkah, alasan, perhitungan atau keputusanmu..." className="mt-1.5 w-full rounded-xl border border-slate-200 bg-white p-3 text-xs leading-6 outline-none focus:border-indigo-400"/></label>
    <div className="mt-3 flex flex-wrap gap-2"><button onClick={()=>save(i)} disabled={(drafts[i]??"").trim().length<10} className="rounded-lg bg-indigo-700 px-3 py-2 text-[11px] font-bold text-white disabled:opacity-40">Simpan jawaban</button>{(Boolean(answer)||Boolean(explanation))&&<button onClick={()=>setRevealed(prev=>prev.includes(i)?prev.filter(x=>x!==i):[...prev,i])} className="rounded-lg border border-emerald-200 bg-emerald-50 px-3 py-2 text-[11px] font-semibold text-emerald-800">{revealed.includes(i)?"Sembunyikan pembahasan":"Bandingkan dengan pembahasan"}</button>}</div>
    {storageNotice&&<p role="status" aria-live="polite" className="mt-2 text-[11px] text-amber-800">{storageNotice}</p>}
    {revealed.includes(i)&&<div className="mt-3 rounded-xl border border-emerald-100 bg-emerald-50/70 p-3 text-xs leading-6 text-slate-700">{Boolean(answer)&&<p><b>Contoh jawaban:</b> {String(answer)}</p>}{Boolean(explanation)&&<p className="mt-2"><b>Alasan dan pembahasan:</b> {String(explanation)}</p>}</div>}
    {!Boolean(answer)&&!Boolean(explanation)&&<p className="mt-2 text-[10px] leading-5 text-amber-700">Kunci dan rubrik tugas ini belum tersedia. Jangan anggap tugas ini sudah dinilai otomatis.</p>}
   </div></article>})}</div>
 </section>;
}


function ChapterSimulation({simulation,chapterId}:{simulation:Record<string,unknown>;chapterId:string}){
 const inputs=(Array.isArray(simulation.inputs)?simulation.inputs:[]) as string[];
 const outputs=(Array.isArray(simulation.outputs)?simulation.outputs:[]) as string[];
 const criteria=(Array.isArray(simulation.success_criteria)?simulation.success_criteria:[]) as string[];
 const decisions=(Array.isArray(simulation.decisions)?simulation.decisions:[]) as string[];
 const scenario=String(simulation.scenario??"");
 const fieldStudioTitle=String(simulation.field_studio_title??"");
 const fieldStudioBrief=String(simulation.field_studio_brief??"");
 const fieldStudioArtifact=String(simulation.field_studio_artifact??"");
 const reviewRubric=(Array.isArray(simulation.review_rubric)?simulation.review_rubric:[]) as string[];
 const decisionCards=(Array.isArray(simulation.decision_cards)?simulation.decision_cards:[]) as Array<{question:string;options:Array<{label:string;feedback:string;correct:boolean}>}>;
 const [decisionAnswers,setDecisionAnswers]=useState<Record<number,number>>({});
 const storageKey="orbitra-simulation-"+chapterId;
 const [answers,setAnswers]=useState<Record<number,string>>({});
 const [verified,setVerified]=useState<string[]>([]);
 const [completedDecisions,setCompletedDecisions]=useState<string[]>([]);
 const [saved,setSaved]=useState(false);
 const [storageNotice,setStorageNotice]=useState("");
 useEffect(()=>{try{const raw=localStorage.getItem(storageKey);if(raw){const parsed=JSON.parse(raw);setAnswers(parsed.answers??{});setVerified(parsed.verified??[]);setCompletedDecisions(parsed.completedDecisions??[]);setDecisionAnswers(parsed.decisionAnswers??{});}}catch{setStorageNotice("Draf lokal tidak dapat dibaca. Sesi latihan tetap dapat digunakan.");}},[storageKey]);
 const answered=inputs.filter((_,i)=>(answers[i]??"").trim().length>=30).length;
 const decisionCompleted=decisionCards.filter((_,i)=>decisionAnswers[i]!==undefined).length;
 const progress=inputs.length+criteria.length+decisions.length+decisionCards.length?Math.round((answered+verified.length+completedDecisions.length+decisionCompleted)/Math.max(1,inputs.length+criteria.length+decisions.length+decisionCards.length)*100):0;
 function persist(){try{localStorage.setItem(storageKey,JSON.stringify({answers,verified,completedDecisions,decisionAnswers,updatedAt:new Date().toISOString()}));setSaved(true);setStorageNotice("");}catch{setSaved(false);setStorageNotice("Penyimpanan perangkat gagal. Hasil tetap tersedia selama halaman ini terbuka, tetapi belum tersimpan untuk sesi berikutnya.");}}
 return <section className="mt-4 overflow-hidden rounded-2xl border border-cyan-200 bg-gradient-to-br from-cyan-50 via-white to-blue-50">
  <div className="border-b border-cyan-100 p-4"><div className="flex flex-wrap items-center justify-between gap-2"><div><p className="text-[10px] font-black tracking-[.16em] text-cyan-800">SIMULATOR / FIELD LAB</p><h4 className="mt-1 text-sm font-bold text-slate-950">{String(simulation.title??"Praktik penerapan konsep")}</h4></div><span className="rounded-full bg-white px-3 py-1 text-[10px] font-bold text-cyan-900">{progress}% progres</span></div><p className="mt-2 text-xs leading-6 text-slate-700">{String(simulation.description??"")}</p>{fieldStudioTitle&&<section className="mt-3 rounded-xl border border-indigo-200 bg-indigo-50/70 p-3"><div className="text-[10px] font-black tracking-wider text-indigo-800">STUDIO TERAPAN · {fieldStudioTitle}</div><p className="mt-2 text-xs leading-6 text-indigo-950">{fieldStudioBrief}</p><div className="mt-2 rounded-lg bg-white/80 p-2.5"><div className="text-[10px] font-bold text-indigo-800">ARTEFAK YANG DIKUMPULKAN</div><p className="mt-1 text-xs leading-5 text-slate-800">{fieldStudioArtifact}</p></div>{reviewRubric.length>0&&<div className="mt-2"><div className="text-[10px] font-bold text-indigo-800">RUBRIK REVIEW</div><ul className="mt-1 list-disc space-y-1 pl-4 text-[10px] leading-5 text-slate-700">{reviewRubric.map(item=><li key={item}>{item}</li>)}</ul></div>}</section>}{scenario&&<div className="mt-3 rounded-xl border border-amber-200 bg-amber-50 p-3"><div className="text-[10px] font-bold tracking-wider text-amber-800">SKENARIO PRAKTIK</div><p className="mt-1 text-xs leading-6 text-amber-950">{scenario}</p></div>}<div className="mt-3 h-2 overflow-hidden rounded-full bg-cyan-100"><div className="h-full rounded-full bg-cyan-700 transition-all" style={{width:progress+"%"}}/></div>{decisionCards.length>0&&<div className="mt-4 space-y-3">{decisionCards.map((card,i)=><article key={i} className="rounded-xl border border-violet-200 bg-white p-3"><div className="text-[9px] font-black tracking-wider text-violet-700">DECISION CHALLENGE {i+1}</div><p className="mt-1 text-xs font-bold leading-5 text-slate-900">{card.question}</p><div className="mt-2 grid gap-2 sm:grid-cols-2">{card.options.map((option,j)=><button key={j} onClick={()=>setDecisionAnswers(prev=>({...prev,[i]:j}))} className={"rounded-lg border p-2.5 text-left text-[11px] leading-5 "+(decisionAnswers[i]===j?"border-violet-500 bg-violet-50":"border-slate-200 bg-slate-50")}>{option.label}</button>)}</div>{decisionAnswers[i]!==undefined&&<div className={"mt-2 rounded-lg p-2.5 text-[11px] leading-5 "+(card.options[decisionAnswers[i]]?.correct?"bg-emerald-50 text-emerald-900":"bg-amber-50 text-amber-950")}><b>{card.options[decisionAnswers[i]]?.correct?"Pilihan tepat":"Coba evaluasi lagi"}</b><p className="mt-1">{card.options[decisionAnswers[i]]?.feedback}</p></div>}</article>)}</div>}</div>
  {storageNotice&&<p role="status" aria-live="polite" className="mx-4 text-[11px] text-amber-800">{storageNotice}</p>}
  <div className="grid gap-4 p-4 lg:grid-cols-2">
   <div><h5 className="text-[11px] font-bold tracking-wide text-slate-800">1 · ISI BUKTI DAN KEPUTUSAN</h5><p className="mt-1 text-[10px] leading-5 text-slate-500">Isi setiap kolom dengan data, asumsi yang diberi label, alasan, atau keputusan yang dapat diperiksa. Minimal 30 karakter per kolom.</p>
    <div className="mt-3 space-y-3">{inputs.map((input,i)=><label key={input} className="block rounded-xl border border-cyan-100 bg-white p-3"><span className="text-[11px] font-semibold text-slate-800">{i+1}. {input}</span><textarea rows={3} value={answers[i]??""} onChange={e=>{setAnswers(prev=>({...prev,[i]:e.target.value}));setSaved(false)}} placeholder="Catat bukti, nilai, alasan, dan sumbernya…" className="mt-2 w-full rounded-lg border border-slate-200 bg-slate-50 p-2.5 text-xs leading-5 outline-none focus:border-cyan-500"/><span className="mt-1 block text-right text-[9px] text-slate-400">{(answers[i]??"").trim().length}/30 karakter</span></label>)}</div>
   </div>
   <div className="space-y-4">{decisions.length>0&&<div><h5 className="text-[11px] font-bold tracking-wide text-slate-800">2 · TENTUKAN LANGKAH KEPUTUSAN</h5><div className="mt-3 space-y-2">{decisions.map(decision=><label key={decision} className="flex cursor-pointer gap-2 rounded-xl border border-violet-100 bg-white p-3 text-[11px] leading-5 text-slate-700"><input type="checkbox" checked={completedDecisions.includes(decision)} onChange={e=>{setCompletedDecisions(prev=>e.target.checked?[...prev,decision]:prev.filter(x=>x!==decision));setSaved(false)}} className="mt-0.5 accent-violet-700"/><span>{decision}</span></label>)}</div></div>}<div><h5 className="text-[11px] font-bold tracking-wide text-slate-800">3 · PERIKSA KRITERIA KEBERHASILAN</h5><div className="mt-3 space-y-2">{criteria.map((criterion)=><label key={criterion} className="flex cursor-pointer gap-2 rounded-xl border border-emerald-100 bg-white p-3 text-[11px] leading-5 text-slate-700"><input type="checkbox" checked={verified.includes(criterion)} onChange={e=>{setVerified(prev=>e.target.checked?[...prev,criterion]:prev.filter(x=>x!==criterion));setSaved(false)}} className="mt-0.5 accent-emerald-700"/><span>{criterion}</span></label>)}</div></div>
    <div><h5 className="text-[11px] font-bold tracking-wide text-slate-800">4 · OUTPUT YANG HARUS DIHASILKAN</h5><ul className="mt-3 space-y-2">{outputs.map((output,i)=><li key={output} className="flex gap-2 rounded-xl border border-blue-100 bg-white p-3 text-[11px] leading-5 text-slate-700"><span className="flex h-5 w-5 shrink-0 items-center justify-center rounded-md bg-blue-100 text-[10px] font-bold text-blue-800">{i+1}</span>{output}</li>)}</ul></div>
    {Array.isArray(simulation.evidence_required)&&simulation.evidence_required.length>0&&<div className="rounded-xl border border-amber-200 bg-amber-50 p-3"><h5 className="text-[11px] font-bold text-amber-900">5 · BUKTI YANG WAJIB DILAMPIRKAN</h5><ul className="mt-2 list-disc space-y-1 pl-4 text-[11px] leading-5 text-amber-950">{(simulation.evidence_required as string[]).map(item=><li key={item}>{item}</li>)}</ul></div>}
    {typeof simulation.decision_checkpoint==="string"&&simulation.decision_checkpoint.trim().length>0&&<div className="rounded-xl border border-violet-200 bg-violet-50 p-3"><h5 className="text-[11px] font-bold text-violet-900">GERBANG KEPUTUSAN</h5><p className="mt-1 text-[11px] leading-5 text-violet-950">{simulation.decision_checkpoint}</p></div>}
    <div className="rounded-xl border border-slate-200 bg-white p-3"><div className="flex flex-wrap items-center justify-between gap-2"><span className="text-[10px] text-slate-600">{answered}/{inputs.length} input · {completedDecisions.length}/{decisions.length} keputusan · {verified.length}/{criteria.length} kriteria</span><button onClick={persist} disabled={!inputs.length||answered!==inputs.length||verified.length!==criteria.length||completedDecisions.length!==decisions.length} className="rounded-lg bg-cyan-800 px-3 py-2 text-[10px] font-bold text-white disabled:opacity-40">Simpan hasil lab</button></div>{saved&&<p className="mt-2 text-[10px] text-emerald-700">Draft simulasi tersimpan pada perangkat ini. Ini bukan penilaian dosen atau audit akademik.</p>}</div>
   </div>
  </div>
 </section>;
}

export default function LearningCenter({client, userId}:{client:SupabaseClient|null;userId:string}) {
 const [semester,setSemester]=useState(1);
 const [audience,setAudience]=useState("owner");
 const [courses,setCourses]=useState<Course[]>([]);
 const [assessments,setAssessments]=useState<Assessment[]>([]);
 const [selected,setSelected]=useState<Course|null>(null);
 const [chapters,setChapters]=useState<Chapter[]>([]);
 const [chaptersLoading,setChaptersLoading]=useState(false);
 const [activeChapter,setActiveChapter]=useState<Chapter|null>(null);
 const [chapterSources,setChapterSources]=useState<ChapterSource[]>([]);
 const [chapterProgress,setChapterProgress]=useState<string[]>([]);
 const [chapterAuditStatuses,setChapterAuditStatuses]=useState<Record<string,string>>({});
 const [chapterSaving,setChapterSaving]=useState(false);
 const chapterCompletionLock=useRef(false);
 const [chapterNotice,setChapterNotice]=useState("");
 const [query,setQuery]=useState("");
 const [loading,setLoading]=useState(true);
 const [error,setError]=useState("");
 useEffect(()=>{let alive=true; async function load(){
  setSelected(null);
  setCourses([]);
  setAssessments([]);
  if(!client){setError("Database belum dikonfigurasi.");setLoading(false);return;}
  setLoading(true);
  setError("");
  try{
   const [{data:docs,error:de},{data:asData,error:ae}] = await Promise.all([
    client.from("retail_knowledge_documents").select("id,title,summary,content,publication_status").eq("content_kind","course_material").like("title",`Semester ${semester} —%`).order("title"),
    client.from("retail_learning_assessments").select("id,document_id,title,questions,passing_score")
   ]);
   if(!alive)return;
   if(de||ae)setError("Materi atau evaluasi belum dapat dimuat. Periksa izin tabel dan koneksi.");
   else {setCourses((docs??[]) as Course[]);setAssessments((asData??[]) as Assessment[]);}
  }catch{
   if(alive)setError("Koneksi materi atau evaluasi gagal. Coba muat ulang semester ini.");
  }finally{
   if(alive)setLoading(false);
  }
 } void load();return()=>{alive=false}},[client,semester,userId]);
 useEffect(()=>{let alive=true;async function loadChapters(){
  setChapters([]);
  setActiveChapter(null);
  setChapterSources([]);
  setChapterProgress([]);
  setChapterAuditStatuses({});
  if(!client||!selected){setChaptersLoading(false);return;}
  setChaptersLoading(true);
  setError("");
  try{
   const {data,error:chapterError}=await client.from("retail_course_chapters").select("id,document_id,chapter_number,title,learning_objectives,content,key_terms,case_study,exercises,simulation,visualization,publication_status").eq("document_id",selected.id).eq("publication_status","published").order("chapter_number");
   if(!alive)return;
   if(chapterError){setError("Struktur 16 bab belum dapat dimuat: "+chapterError.message);return;}
   const rows=(data??[]) as Chapter[];
   setChapters(rows);
   setActiveChapter(rows[0]??null);
   const chapterIds=rows.map(row=>row.id);
   if(chapterIds.length===0)return;
   const [refsResult,progressResult,auditResult]=await Promise.all([
    client.from("retail_course_sources").select("id,chapter_id,source_type,title,authors,publication,publication_year,doi,url,citation,access_note").in("chapter_id",chapterIds),
    client.from("retail_learning_chapter_progress").select("chapter_id,status").eq("user_id",userId).in("chapter_id",chapterIds),
    client.from("retail_course_chapter_quality_status").select("chapter_id,semantic_status").in("chapter_id",chapterIds)
   ]);
   if(!alive)return;
   if(refsResult.error||progressResult.error||auditResult.error)setError("Sebagian referensi, progres, atau status audit bab belum dapat dimuat.");
   setChapterSources((refsResult.data??[]) as ChapterSource[]);
   setChapterProgress((progressResult.data??[]).filter((row:any)=>row.status==="completed").map((row:any)=>row.chapter_id));
   setChapterAuditStatuses(Object.fromEntries((auditResult.data??[]).map((row:any)=>[row.chapter_id,row.semantic_status])));
  }catch{
   if(alive)setError("Koneksi struktur bab gagal. Pilih ulang mata kuliah untuk mencoba kembali.");
  }finally{
   if(alive)setChaptersLoading(false);
  }
 }void loadChapters();return()=>{alive=false}},[client,selected?.id,userId]);
 const filtered=useMemo(()=>courses.filter(c=>!query||c.title.toLowerCase().includes(query.toLowerCase())),[courses,query]);
 const assessmentByDoc=new Map(assessments.map(a=>[a.document_id,a]));
 function chapterMeetsCompletionGate(chapter:Chapter){
  const caseStudy=chapter.case_study??{};
  const simulation=chapter.simulation??{};
  const visual=chapter.visualization??{};
  const exercises=(chapter.exercises??[]) as Array<Record<string,unknown>>;
  const visualKind=String(visual.kind??visual.type??"");
  const visualHasPayload=
   visualKind==="customer_journey"&&Array.isArray(visual.stages)&&visual.stages.length>=5&&visual.stages.every((stage:any)=>Boolean(stage.name&&stage.action&&stage.emotion&&stage.pain_point&&stage.opportunity&&stage.owner&&stage.metric)&&Array.isArray(stage.touchpoints)&&stage.touchpoints.length>=1)
   || visualKind==="process_flow"&&(
    Array.isArray(visual.steps)&&visual.steps.length>=3
    || Array.isArray(visual.nodes)&&visual.nodes.length>=3&&Array.isArray(visual.edges)&&visual.edges.length>=2
   )
   || visualKind==="editing_checklist"&&Array.isArray(visual.steps)&&visual.steps.length>=3
   || visualKind==="dashboard"&&Array.isArray(visual.sections)&&visual.sections.length>=2&&visual.sections.every((section:any)=>Boolean(section.label)&&Array.isArray(section.items)&&section.items.length>=2&&section.items.every((item:any)=>typeof item==="string"&&item.trim().length>=3))
   || visualKind==="audience_matrix"&&Array.isArray(visual.columns)&&visual.columns.length>=2&&Array.isArray(visual.rows)&&visual.rows.length>=2
   || visualKind==="argument_map"&&Array.isArray(visual.nodes)&&visual.nodes.length>=3&&Array.isArray(visual.edges)&&visual.edges.length>=2
   || visualKind==="fishbone"&&Array.isArray(visual.branches)&&visual.branches.length>=3&&visual.branches.every((branch:any)=>Boolean(branch.label)&&Array.isArray(branch.causes)&&branch.causes.length>=2&&branch.causes.every((cause:any)=>typeof cause==="string"&&cause.trim().length>=3))&&String(visual.problem??"").trim().length>=8;
  const caseHasEvidence=Boolean(caseStudy.title)&&String(caseStudy.brief??"").trim().length>=80
   &&Array.isArray(caseStudy.discussion_questions)&&caseStudy.discussion_questions.length>=2;
  const practiceIsReviewable=exercises.length>=3&&exercises.every(task=>
   String(task.prompt??"").trim().length>=20
   &&Boolean(task.answer??task.answer_key??task.expected_answer??task.model_answer)
   &&Boolean(task.explanation??task.rationale??task.discussion));
  const hasLearningSections=(chapter.content.match(/^#{2,3}\s+/gm)??[]).length>=4;
  return chapterAuditStatuses[chapter.id] === "audited_pass"
   && chapterTextMatchesTitle(chapter)
   && chapter.content.trim().length >= 900
   && hasLearningSections
   && chapter.learning_objectives.length >= 2
   && chapter.learning_objectives.length <= 6
   && caseHasEvidence
   && practiceIsReviewable
   && Boolean(simulation.title)
   && String(simulation.description??"").trim().length>=60
   && visualHasPayload
   && chapterSources.some(source=>source.chapter_id===chapter.id&&Boolean(source.citation?.trim())&&(Boolean(source.url)||Boolean(source.doi)));
 }
 async function completeChapter(chapter:Chapter){
  if(!client||chapterCompletionLock.current)return;
  if(!chapterMeetsCompletionGate(chapter)){
   setChapterNotice("Bab belum memenuhi syarat penyelesaian: cek kecocokan judul, minimal empat bagian materi, 2–6 tujuan, studi kasus dengan pertanyaan analisis, 3 latihan berpembahasan, simulasi, visual terstruktur, dan minimal satu referensi bertaut/DOI. Progres tidak diubah.");
   return;
  }
  chapterCompletionLock.current=true;setChapterSaving(true);setChapterNotice("");
  try{
   const {error}=await client.from("retail_learning_chapter_progress").upsert({user_id:userId,chapter_id:chapter.id,status:"completed",completion_percent:100,updated_at:new Date().toISOString()},{onConflict:"user_id,chapter_id"});
   if(error)throw error;
   setChapterProgress(prev=>prev.includes(chapter.id)?prev:[...prev,chapter.id]);
   setChapterNotice("Bab ditandai selesai dan progres tersimpan di akun.");
  }catch(error){
   setChapterNotice("Progres bab belum tersimpan: "+(error instanceof Error?error.message:"periksa koneksi dan akses akun"));
  }finally{
   chapterCompletionLock.current=false;setChapterSaving(false);
  }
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
      <div className="flex flex-wrap items-center justify-between gap-2"><div><div className="text-[10px] font-bold tracking-[.15em] text-blue-700">STRUKTUR KURIKULUM</div><h4 className="mt-1 text-sm font-bold text-slate-900">16 Bab Pembelajaran</h4><p className="mt-1 text-[10px] text-slate-500">Jumlah ini hanya menunjukkan naskah tersimpan, bukan kelulusan audit mutu, kesesuaian topik, visualisasi, atau kelengkapan evaluasi.</p></div><span className="rounded-full bg-blue-50 px-3 py-1 text-[10px] font-semibold text-blue-800">{chapters.filter(ch=>ch.content.trim().length>0).length}/16 bab memiliki naskah</span></div>
      {chaptersLoading&&<div role="status" aria-live="polite" className="mt-4 rounded-xl border border-blue-100 bg-blue-50 px-3 py-3 text-xs text-blue-800">Memuat 16 bab dan status audit…</div>}
      {!chaptersLoading&&chapters.length===0&&!error&&<div role="status" className="mt-4 rounded-xl border border-slate-200 bg-slate-50 px-3 py-3 text-xs text-slate-600">Belum ada bab berstatus published pada mata kuliah ini.</div>}
      <div className="mt-4 grid gap-2 sm:grid-cols-2">{chapters.map(ch=><button key={ch.id} onClick={()=>setActiveChapter(ch)} className={"rounded-xl border p-3 text-left "+(activeChapter?.id===ch.id?"border-blue-400 bg-blue-50":"border-slate-200 bg-white hover:bg-slate-50")}><div className="flex items-center gap-2"><span className="flex h-7 w-7 shrink-0 items-center justify-center rounded-lg bg-slate-100 text-[10px] font-bold text-slate-600">{String(ch.chapter_number).padStart(2,"0")}</span><span className="min-w-0 flex-1 text-xs font-semibold text-slate-800">{ch.title.replace(/^Bab [0-9]+ — /,"")}</span><span className="text-[9px] text-amber-700">{chapterProgress.includes(ch.id)?"Selesai":chapterAuditStatuses[ch.id]==="audited_pass"?"Audit pass":chapterAuditStatuses[ch.id]==="needs_revision"?"Perlu revisi": "Audit pending"}</span></div></button>)}</div>
      {activeChapter&&<div className="mt-4 rounded-xl border border-slate-200 bg-slate-50 p-4"><div className="text-[10px] font-bold tracking-wider text-blue-700">BAB {activeChapter.chapter_number} · {activeChapter.publication_status.toUpperCase()}</div><h5 className="mt-1 text-sm font-bold text-slate-900">{activeChapter.title}</h5><div className="mt-3"><p className="text-[10px] font-bold text-slate-600">Capaian pembelajaran</p><ul className="mt-2 list-disc space-y-1 pl-4 text-xs leading-5 text-slate-600">{activeChapter.learning_objectives.map((o,i)=><li key={i}>{o}</li>)}</ul></div><div className="mt-4 rounded-xl border border-cyan-100 bg-cyan-50/40 p-3"><p className="text-[10px] font-bold tracking-wider text-cyan-800">BELAJAR DENGAN VISUAL & PRAKTIK</p><p className="mt-1 text-xs leading-5 text-slate-600">Pahami alur konsep, coba lab interaktif, lalu uji pemahaman dengan studi kasus dan quick check.</p></div>{activeChapter.content.trim()&&chapterTextMatchesTitle(activeChapter)?<><ChapterVisualization data={activeChapter.visualization}/><div className="mt-4 rounded-lg bg-white p-3"><FormattedLesson content={activeChapter.content}/></div></>:<><div className="mt-4 rounded-lg border border-amber-200 bg-amber-50 p-3 text-xs leading-5 text-amber-900"><b>Judul awal naskah belum cocok dengan judul bab.</b><p className="mt-1">Naskah tetap ditampilkan agar tidak hilang dari proses belajar. Visual dan kartu istilah ditahan sampai kecocokan materi diverifikasi.</p></div><div className="mt-4 rounded-lg bg-white p-3"><FormattedLesson content={activeChapter.content}/></div></>}

       {Object.keys(activeChapter.case_study??{}).length>0?<div className="mt-4 rounded-xl border border-amber-200 bg-amber-50/70 p-3"><p className="text-[10px] font-bold tracking-wider text-amber-800">STUDI KASUS BAB INI</p><p className="mt-1 text-xs font-semibold text-slate-800">{String(activeChapter.case_study.title??"Kasus terapan")}</p><p className="mt-2 text-xs leading-6 text-slate-700">{String(activeChapter.case_study.brief??"")}</p>{Array.isArray(activeChapter.case_study.discussion_questions)&&<ol className="mt-2 list-decimal space-y-1 pl-4 text-xs leading-5 text-slate-700">{(activeChapter.case_study.discussion_questions as string[]).map((q,i)=><li key={i}>{q}</li>)}</ol>}</div>:<div className="mt-4 rounded-xl border border-rose-200 bg-rose-50 p-3"><p className="text-[10px] font-bold tracking-wider text-rose-800">STUDI KASUS BELUM TERSEDIA</p><p className="mt-1 text-xs leading-5 text-rose-800">Bab ini belum memiliki studi kasus khusus yang tersimpan. Bab tidak akan ditampilkan seolah-olah sudah lengkap.</p></div>}
       {activeChapter.exercises?.length>0&&<ChapterPractice chapter={activeChapter} userId={userId}/>}
       {Object.keys(activeChapter.simulation??{}).length>0&&<ChapterSimulation simulation={activeChapter.simulation} chapterId={activeChapter.id}/ >}
       <div className="mt-4"><p className="text-[10px] font-bold text-slate-600">Sumber ilmiah dan referensi bab</p>{chapterSources.filter(s=>s.chapter_id===activeChapter.id).length?chapterSources.filter(s=>s.chapter_id===activeChapter.id).map(s=><div key={s.id} className="mt-2 rounded-lg bg-white p-3 text-[11px] leading-5"><p className="font-semibold text-slate-800">{s.citation}</p>{s.doi&&<a className="text-blue-700 underline" href={"https://doi.org/"+s.doi} target="_blank" rel="noreferrer">DOI: {s.doi}</a>}{s.url&&<a className="ml-2 text-blue-700 underline" href={s.url} target="_blank" rel="noreferrer">Buka sumber</a>}</div>):<p className="mt-2 text-xs text-slate-500">Referensi terverifikasi untuk bab ini belum dimasukkan.</p>}</div>
       <div className="mt-4 flex flex-wrap items-center justify-between gap-2 border-t border-slate-200 pt-3"><span className="text-[10px] text-slate-500">{chapterProgress.includes(activeChapter.id)?"Progres bab tersimpan":chapterAuditStatuses[activeChapter.id]!=="audited_pass"?"Audit akademik belum pass; progres selesai ditahan.":"Selesaikan materi dan latihan untuk mencatat progres."}</span><button onClick={()=>void completeChapter(activeChapter)} disabled={chapterSaving||chapterProgress.includes(activeChapter.id)||!chapterMeetsCompletionGate(activeChapter)} className="rounded-lg bg-emerald-700 px-3 py-2 text-[11px] font-semibold text-white disabled:opacity-40">{chapterSaving?"Menyimpan…":chapterProgress.includes(activeChapter.id)?"Bab selesai ✓":"Tandai bab selesai"}</button></div>{chapterNotice&&<p className="mt-2 text-[11px] text-slate-600">{chapterNotice}</p>}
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
