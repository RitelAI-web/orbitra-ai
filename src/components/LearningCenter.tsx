import { useEffect, useMemo, useState } from "react";
import type { SupabaseClient } from "@supabase/supabase-js";
import { BookOpen, CheckCircle2, Gamepad2, GraduationCap, Search, Trophy } from "lucide-react";

type Course = { id: string; title: string; summary: string; content: string; publication_status: string };
type Mission = { id: string; document_id: string; semester: number; title: string; briefing: string; decision_prompt: string; choices: {id:string;label:string;feedback:string;score:number}[]; reward_xp: number; difficulty: string };
const semesterNames = ["Semester I","Semester II","Semester III","Semester IV","Semester V","Semester VI","Semester VII"];

export default function LearningCenter({client, userId}:{client:SupabaseClient|null;userId:string}) {
 const [semester,setSemester]=useState(1);
 const [courses,setCourses]=useState<Course[]>([]);
 const [missions,setMissions]=useState<Mission[]>([]);
 const [selected,setSelected]=useState<Course|null>(null);
 const [answer,setAnswer]=useState("");
 const [feedback,setFeedback]=useState("");
 const [score,setScore]=useState<number|null>(null);
 const [done,setDone]=useState<string[]>([]);
 const [query,setQuery]=useState("");
 const [loading,setLoading]=useState(true);
 const [error,setError]=useState("");
 useEffect(()=>{let alive=true; async function load(){
  if(!client){setError("Database belum dikonfigurasi.");setLoading(false);return;}
  setLoading(true);
  const [{data:docs,error:de},{data:ms,error:me},{data:pr}] = await Promise.all([
   client.from("retail_knowledge_documents").select("id,title,summary,content,publication_status").eq("content_kind","course_material").like("title",`Semester ${semester} —%`).order("title"),
   client.from("retail_learning_missions").select("id,document_id,semester,title,briefing,decision_prompt,choices,reward_xp,difficulty").eq("semester",semester).order("title"),
   client.from("retail_learning_progress").select("mission_id").eq("user_id",userId).eq("status","completed")
  ]);
  if(!alive)return;
  if(de||me)setError("Materi atau misi belum dapat dimuat. Periksa izin tabel dan koneksi.");
  else {setCourses((docs??[]) as Course[]);setMissions((ms??[]) as Mission[]);setDone((pr??[]).map((x:any)=>x.mission_id));setSelected(null);setError("");}
  setLoading(false);
 } void load();return()=>{alive=false}},[client,semester,userId]);
 const filtered=useMemo(()=>courses.filter(c=>!query||c.title.toLowerCase().includes(query.toLowerCase())),[courses,query]);
 const missionByDoc=new Map(missions.map(m=>[m.document_id,m]));
 async function submit(m:Mission){
  const choice=m.choices.find(c=>c.id===answer);if(!choice||!client)return;
  setScore(choice.score);setFeedback(choice.feedback);
  const {error:saveError}=await client.from("retail_learning_progress").upsert({user_id:userId,mission_id:m.id,status:"completed",score:choice.score,xp_earned:Math.round(m.reward_xp*choice.score/100),answers:{choice:choice.id,reflection:choice.feedback},completed_at:new Date().toISOString()},{onConflict:"user_id,mission_id"});
  if(!saveError)setDone(prev=>prev.includes(m.id)?prev:[...prev,m.id]);else setFeedback(choice.feedback+" Progres belum tersimpan ke akun; coba lagi.");
 }
 const xp=missions.filter(m=>done.includes(m.id)).reduce((n,m)=>n+m.reward_xp,0);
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
  <div className="flex flex-wrap gap-2">{semesterNames.map((n,i)=><button key={n} onClick={()=>setSemester(i+1)} className={`rounded-xl border px-3 py-2 text-xs font-semibold ${semester===i+1?"border-blue-500 bg-blue-500 text-white":"border-slate-200 bg-white text-slate-600"}`}>{n}</button>)}</div>
  <div className="relative"><Search size={15} className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400"/><input value={query} onChange={e=>setQuery(e.target.value)} placeholder="Cari mata kuliah..." className="w-full rounded-xl border border-slate-200 bg-white py-3 pl-9 pr-4 text-sm outline-none"/></div>
  {loading&&<p className="text-sm text-slate-500">Memuat materi dan misi…</p>}{error&&<p className="rounded-xl bg-amber-50 p-3 text-xs text-amber-800">{error}</p>}
  {!loading&&!error&&<div className="grid gap-3 lg:grid-cols-[minmax(0,1fr)_minmax(0,1.25fr)]">
   <div className="space-y-2">{filtered.map(c=>{const m=missionByDoc.get(c.id);return <button key={c.id} onClick={()=>{setSelected(c);setAnswer("");setFeedback("");setScore(null)}} className={`w-full rounded-xl border p-3 text-left ${selected?.id===c.id?"border-blue-400 bg-blue-50":"border-slate-200 bg-white"}`}><div className="flex items-start gap-2"><BookOpen size={16} className="mt-0.5 shrink-0 text-blue-600"/><span className="min-w-0 flex-1"><span className="block text-xs font-semibold">{c.title.replace(/^Semester [1-7] — /,"")}</span><span className="mt-1 block text-[10px] text-slate-500">{m?(done.includes(m.id)?"Misi selesai":"Materi + misi praktik"):"Materi tersedia"}</span></span>{m&&done.includes(m.id)&&<CheckCircle2 size={16} className="text-emerald-600"/>}</div></button>})}</div>
   <div className="glass min-w-0 rounded-2xl p-4 sm:p-5">
    {!selected?<div className="py-10 text-center text-sm text-slate-500"><BookOpen size={28} className="mx-auto mb-3 text-blue-500"/>Pilih mata kuliah untuk membuka materi dan tantangan.</div>:<>
     <h3 className="font-display text-lg font-bold">{selected.title}</h3><p className="mt-2 text-xs leading-5 text-slate-500">{selected.summary}</p>
     <div className="my-4 whitespace-pre-wrap rounded-xl border border-slate-200 bg-white p-4 text-xs leading-6 text-slate-700">{selected.content}</div>
     {missionByDoc.has(selected.id)&&(()=>{const m=missionByDoc.get(selected.id)!;return <div className="rounded-xl border border-violet-100 bg-violet-50/60 p-4"><div className="mb-2 flex items-center gap-2 text-xs font-bold text-violet-800"><Gamepad2 size={16}/> Misi Simulator · +{m.reward_xp} XP</div><p className="text-xs leading-5">{m.briefing}</p><p className="mt-3 text-xs font-semibold">{m.decision_prompt}</p><div className="mt-3 space-y-2">{m.choices.map(c=><label key={c.id} className="flex cursor-pointer gap-2 rounded-lg border border-violet-100 bg-white p-3 text-xs"><input type="radio" name={m.id} checked={answer===c.id} onChange={()=>{setAnswer(c.id);setFeedback("");setScore(null)}}/>{c.label}</label>)}</div><button disabled={!answer} onClick={()=>void submit(m)} className="mt-3 rounded-lg bg-violet-600 px-4 py-2 text-xs font-semibold text-white disabled:opacity-40">Kirim keputusan</button>{score!==null&&<div className="mt-3 rounded-lg bg-white p-3 text-xs"><b>Skor: {score}/100</b><p className="mt-1">{feedback}</p></div>}</div>})()}
     <p className="mt-3 text-[10px] text-amber-700">Status editorial: draft pembelajaran. Materi perlu dilengkapi dan ditinjau dengan referensi akademik sebelum dinyatakan sebagai modul final.</p>
    </>}
   </div>
  </div>}
 </section>;
}
