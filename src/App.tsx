import { useEffect, useState } from "react";
import { App as CapacitorApp } from "@capacitor/app";
import { Browser } from "@capacitor/browser";
import type { User } from "@supabase/supabase-js";
import AuthPanel from "./components/AuthPanel";
import KnowledgeBase from "./components/KnowledgeBase";
import LearningCenter from "./components/LearningCenter";
import BusinessSimulator from "./components/BusinessSimulator";
import RetailOperations from "./components/RetailOperations";
import { isSupabaseConfigured, supabase } from "./lib/supabase";
import {
  Activity, ArrowUpRight, BookOpen, Boxes, BrainCircuit, Building2,
  ChevronRight, CircleHelp, LayoutDashboard, Menu,
  Package, Settings2, ShieldCheck, Sparkles, Store,
  Users, Wallet, X
} from "lucide-react";

type ModuleItem = { label: string; icon: typeof LayoutDashboard };
const modules: ModuleItem[] = [
  { label: "Beranda", icon: LayoutDashboard },
  { label: "AI Assistant", icon: BrainCircuit },
  { label: "Basis Pengetahuan", icon: BookOpen },
  { label: "Kurikulum S1–S7", icon: BookOpen },
  { label: "Simulator Bisnis", icon: Store },
  { label: "Analitik Ritel", icon: Activity },
  { label: "Keuangan", icon: Wallet },
  { label: "Persediaan", icon: Boxes },
  { label: "Produk & Merchandise", icon: Package },
  { label: "Pelanggan & Marketing", icon: Users },
  { label: "Pengaturan", icon: Settings2 }
];

function App() {
  const [authUser, setAuthUser] = useState<User | null>(null);
  const [authReady, setAuthReady] = useState(false);
  const [accountType, setAccountType] = useState("public");

  useEffect(() => {
    const client = supabase;
    let deepLinkListener: { remove: () => Promise<void> } | undefined;
    const handleOAuthCallback = async (url: string) => {
      try {
        const callback = new URL(url);
        if (callback.protocol !== "com.orbitra.ai:" || callback.hostname !== "login-callback") return;
        const code = callback.searchParams.get("code");
        if (code && client) {
          const { error } = await client.auth.exchangeCodeForSession(code);
          if (error) {
            console.error("ORBITRA OAuth callback failed:", error.message);
          } else {
            await Browser.close();
          }
        }
      } catch (error) {
        console.error("Invalid ORBITRA deep link:", error);
      }
    };
    void CapacitorApp.addListener("appUrlOpen", ({ url }) => {
      void handleOAuthCallback(url);
    }).then(listener => { deepLinkListener = listener; });
    void CapacitorApp.getLaunchUrl().then(launch => {
      if (launch?.url) void handleOAuthCallback(launch.url);
    });
    if (!client) {
      setAuthReady(true);
      return;
    }
    let mounted = true;
    const syncProfile = async (user: User | null) => {
      if (!user) {
        if (mounted) {
          setAuthUser(null);
          setAccountType("public");
          setAuthReady(true);
        }
        return;
      }
      if (mounted) setAuthUser(user);
      const { data } = await client.from("profiles").select("account_type").eq("id", user.id).maybeSingle();
      if (!data) {
        const { data: created } = await client.from("profiles").insert({
          id: user.id,
          display_name: user.user_metadata?.display_name ?? user.user_metadata?.full_name ?? user.user_metadata?.name ?? user.email?.split("@")[0] ?? "Pengguna",
          account_type: "public"
        }).select("account_type").maybeSingle();
        if (mounted) setAccountType(created?.account_type ?? "public");
      } else if (mounted) {
        setAccountType(data.account_type ?? "public");
      }
      if (mounted) setAuthReady(true);
    };
    client.auth.getSession().then(({ data }) => syncProfile(data.session?.user ?? null));
    const { data: listener } = client.auth.onAuthStateChange((_event, session) => {
      void syncProfile(session?.user ?? null);
    });
    return () => {
      mounted = false;
      listener.subscription.unsubscribe();
      void deepLinkListener?.remove();
    };
  }, []);

  const [active, setActive] = useState("Beranda");
  const [mobileMenu, setMobileMenu] = useState(false);
  const [prompt, setPrompt] = useState("");
  const [chatMessages, setChatMessages] = useState<{role:"user"|"assistant";content:string}[]>([]);
  const [chatBusy, setChatBusy] = useState(false);
  const [chatError, setChatError] = useState("");

  if (!authReady) {
    return <div className="flex min-h-screen items-center justify-center bg-[#f7f9fc] text-sm text-slate-500">Menyiapkan ORBITRA…</div>;
  }
  if (!authUser) {
    return <AuthPanel supabase={supabase} configured={isSupabaseConfigured} />;
  }
  const roleLabel: Record<string, string> = {
    student: "Mahasiswa", lecturer: "Dosen", educator: "Dosen", public: "Pengguna Umum",
    staff: "Staf", manager: "Manajer", owner: "Pemilik Bisnis", consultant: "Konsultan"
  };

  const roleGuidance: Record<string, { title: string; description: string }> = {
    public: { title: "Jelajahi pengetahuan ritel", description: "Pelajari konsep, model bisnis, tren, dan praktik ritel dari sumber yang dapat ditelusuri. Data perusahaan privat tidak ditampilkan." },
    student: { title: "Ruang belajar ritel", description: "Pelajari materi Semester I–VII, konsep, rumus, studi kasus, dan simulasi bisnis secara mandiri." },
    lecturer: { title: "Ruang pengajaran dan riset", description: "Siapkan materi ajar, contoh, studi kasus, referensi, analisis data, dan dukungan penelitian. Tidak mencakup penilaian atau pengelolaan nilai mahasiswa." },
    educator: { title: "Ruang pengajaran dan riset", description: "Siapkan materi ajar, contoh, studi kasus, referensi, analisis data, dan dukungan penelitian. Tidak mencakup penilaian atau pengelolaan nilai mahasiswa." },
    staff: { title: "Operasional sesuai penugasan", description: "Akses pekerjaan operasional hanya pada organisasi, lokasi, dan izin yang diberikan." },
    manager: { title: "Pengelolaan operasional", description: "Pantau kinerja, persediaan, penjualan, dan alur kerja sesuai hak akses organisasi." },
    owner: { title: "Kendali bisnis ritel", description: "Kelola organisasi, cabang, tim, operasional, keuangan, dan keputusan bisnis dengan persetujuan untuk tindakan berdampak." },
    consultant: { title: "Workspace konsultasi", description: "Bekerja hanya pada klien dan data yang secara eksplisit dibagikan kepada Anda." }
  };
  const currentRoleGuidance = roleGuidance[accountType] ?? roleGuidance.public;

  return (
    <div className="min-h-screen bg-[#f7f9fc] text-slate-800">
      <header className="sticky top-0 z-30 border-b border-slate-200 bg-white/95 backdrop-blur-xl">
        <div className="mx-auto flex h-[68px] max-w-[1500px] items-center justify-between px-4 sm:px-6">
          <div className="flex items-center gap-3">
            <button className="rounded-xl border border-slate-200 p-2 md:hidden" onClick={() => setMobileMenu(!mobileMenu)} aria-label="Buka menu">
              {mobileMenu ? <X size={19}/> : <Menu size={19}/>}
            </button>
            <div className="h-10 w-10 overflow-hidden rounded-xl shadow-lg shadow-blue-900/20"><img src="/icon.svg" alt="ORBITRA" className="h-full w-full object-cover"/></div>
            <div>
              <div className="font-display text-[22px] font-semibold tracking-[-.075em] text-slate-900">orbitra<span className="ml-0.5 inline-block h-1.5 w-1.5 rounded-full bg-gradient-to-r from-cyan-400 to-violet-500 align-middle shadow-[0_0_9px_#60a5fa]"></span></div>
            </div>
          </div>
          <div className="hidden items-center gap-2 sm:flex">
            <span className="rounded-full border border-blue-100 bg-blue-50 px-3 py-1.5 text-[10px] font-semibold text-blue-700">One AI · All Retail</span>
            <span className="flex items-center gap-1.5 text-[11px] text-slate-500"><span className="h-1.5 w-1.5 rounded-full bg-amber-400"/> Preview</span>
          </div>
          <div className="flex items-center gap-3">
            <button className="rounded-xl border border-slate-200 p-2 text-slate-500 hover:text-slate-900" aria-label="Bantuan"><CircleHelp size={18}/></button>
            <div className="hidden text-right sm:block"><div className="max-w-[150px] truncate text-[10px] font-semibold text-slate-700">{authUser.email}</div><div className="text-[9px] text-slate-500">{roleLabel[accountType] ?? "Pengguna"}</div></div><button onClick={() => void supabase?.auth.signOut()} className="rounded-lg border border-slate-200 px-2.5 py-2 text-[10px] font-semibold text-slate-600 hover:bg-slate-50">Keluar</button>
          </div>
        </div>
      </header>

      <div className="mx-auto flex max-w-[1500px]">
        <aside className={`fixed inset-y-[68px] left-0 z-20 w-[260px] border-r border-slate-200 bg-white p-4 transition-transform md:sticky md:top-[68px] md:block md:h-[calc(100vh-68px)] md:translate-x-0 ${mobileMenu ? "translate-x-0" : "-translate-x-full"}`}>
          <div className="mb-5 rounded-2xl border border-blue-100 bg-blue-50 p-3">
            <div className="mb-1 flex items-center gap-2 text-[10px] font-bold tracking-[.16em] text-blue-600"><Building2 size={13}/> Platform</div>
            <div className="font-display text-sm font-semibold">ORBITRA</div>
            <div className="mt-1 text-[11px] text-slate-500">Satu platform untuk semua kebutuhan ritel</div>
          </div>
          <div className="mb-2 px-2 text-[9px] font-bold tracking-[.2em] text-slate-400">Workspace</div>
          <nav className="space-y-1">
            {modules.map(({label, icon: Icon}) => (
              <button key={label} onClick={() => {setActive(label); setMobileMenu(false);}} className={`flex w-full items-center gap-3 rounded-xl px-3 py-2.5 text-left text-[13px] transition ${active === label ? "bg-blue-50 font-semibold text-blue-700 ring-1 ring-blue-100" : "text-slate-500 hover:bg-slate-100 hover:text-slate-900"}`}>
                <Icon size={17}/>{label}{active === label && <ChevronRight size={14} className="ml-auto"/>}
              </button>
            ))}
          </nav>
          <div className="absolute bottom-4 left-4 right-4 rounded-xl border border-slate-100 bg-slate-50 p-3">
            <div className="flex items-center gap-2 text-[11px] font-semibold text-slate-700"><ShieldCheck size={14} className="text-emerald-500"/> Akses terkontrol</div>
            <p className="mt-1 text-[10px] leading-relaxed text-slate-500">Data pembelajaran, simulasi, dan bisnis nyata tetap dipisahkan sesuai izin.</p>
          </div>
        </aside>

        <main className="min-w-0 flex-1 px-4 py-6 sm:px-7 lg:px-9">
          <div className="mb-7 flex flex-wrap items-end justify-between gap-3">
            <div>
              <div className="mb-2 text-[10px] font-semibold tracking-[.2em] text-blue-500">ORBITRA intelligence / unified platform</div>
              <h1 className="font-display text-2xl font-bold tracking-tight sm:text-3xl">{active}</h1>
              <p className="mt-1 text-xs text-slate-500">Satu AI untuk seluruh ekosistem dan industri ritel.</p>
            </div>
            <div className="rounded-lg border border-amber-200 bg-amber-50 px-3 py-2 text-[10px] text-amber-800">Preview · Data dan AI belum terhubung</div>
          </div>

          {active === "Beranda" && (
            <section className="mb-5 rounded-2xl border border-blue-100 bg-blue-50/70 p-4">
              <div className="text-[10px] font-bold tracking-[.16em] text-blue-600">Workspace sesuai peran</div>
              <h2 className="mt-1 font-display text-base font-bold text-slate-800">{currentRoleGuidance.title}</h2>
              <p className="mt-1 text-xs leading-5 text-slate-600">{currentRoleGuidance.description}</p>
            </section>
          )}

          {active === "Basis Pengetahuan" ? (
            <KnowledgeBase client={supabase} />
          ) : active === "Simulator Bisnis" ? (
            <BusinessSimulator client={supabase} userId={authUser.id} />
          ) : active === "Kurikulum S1–S7" ? (
            <LearningCenter client={supabase} userId={authUser.id} />
          ) : active === "Persediaan" ? (
            <RetailOperations client={supabase} userId={authUser.id} mode="inventory" />
          ) : active === "Produk & Merchandise" ? (
            <RetailOperations client={supabase} userId={authUser.id} mode="products" />
          ) : active === "Keuangan" ? (
            <RetailOperations client={supabase} userId={authUser.id} mode="finance" />
          ) : active === "Analitik Ritel" ? (
            <RetailOperations client={supabase} userId={authUser.id} mode="analytics" />
          ) : active === "AI Assistant" ? (
            <section className="panel soft-glow mx-auto max-w-3xl rounded-2xl p-5 sm:p-8">
              <div className="mb-5 flex h-12 w-12 items-center justify-center rounded-2xl bg-gradient-to-br from-blue-100 to-violet-100 text-blue-700"><BrainCircuit size={25}/></div>
              <h2 className="font-display text-xl font-bold">ORBITRA Assistant</h2>
              <p className="mt-2 text-sm text-slate-500">Tanyakan kebutuhan ritel: materi dan konsep Semester I–VII, riset, strategi, operasional, keuangan, stok, pelanggan, pemasaran, atau pengembangan bisnis.</p>
              <div className="mt-6 flex gap-2 rounded-xl border border-slate-200 bg-slate-50 p-2">
                <input value={prompt} onChange={e => setPrompt(e.target.value)} placeholder="Contoh: Jelaskan metode menghitung reorder point..." className="min-w-0 flex-1 bg-transparent px-2 text-sm outline-none placeholder:text-slate-400"/>
                <button onClick={() => setPrompt("")} className="rounded-lg bg-blue-500 px-4 py-2 text-xs font-semibold text-white hover:bg-blue-600">Kirim</button>
              </div>
              <p className="mt-3 text-[10px] text-slate-500">AI belum dihubungkan. Pesan belum dikirim atau diproses karena koneksi AI belum tersedia.</p>
            </section>
          ) : (
            <>
              <section className="panel soft-glow relative overflow-hidden rounded-2xl p-5 sm:p-7">
                <div className="pointer-events-none absolute -right-10 -top-20 h-64 w-64 rounded-full bg-blue-500/10 blur-3xl"/>
                <div className="relative max-w-2xl">
                  <div className="mb-3 inline-flex items-center gap-2 rounded-full border border-blue-100 bg-blue-50 px-3 py-1 text-[10px] font-semibold text-blue-700"><Sparkles size={12}/> INTELLIGENT. CONNECTED. LIMITLESS.</div>
                  <h2 className="font-display text-2xl font-bold leading-tight sm:text-3xl">The intelligence behind<br className="hidden sm:block"/> every retail decision.</h2>
                  <p className="mt-3 max-w-xl text-xs leading-6 text-slate-500 sm:text-sm">Satu platform intelijen untuk seluruh sektor ritel, pendidikan, riset, operasional, dan pengembangan bisnis.</p>
                  <button onClick={() => setActive("AI Assistant")} className="mt-5 inline-flex items-center gap-2 rounded-xl bg-blue-500 px-4 py-2.5 text-xs font-semibold text-white shadow-lg shadow-blue-500/20 hover:bg-blue-600">Buka AI Assistant <ArrowUpRight size={15}/></button>
                </div>
              </section>
              <div className="mb-3 mt-7 flex items-center justify-between"><h2 className="font-display text-sm font-semibold">Intelligence snapshot</h2><span className="text-[10px] text-slate-500">Sample layout · No live metrics</span></div>
              <section className="grid grid-cols-2 gap-3 xl:grid-cols-4">
                {[
                  {label:"Penjualan",value:"—",note:"Menunggu koneksi data",icon:Wallet},
                  {label:"Persediaan",value:"—",note:"Menunggu koneksi data",icon:Boxes},
                  {label:"Kurikulum S1–S7",value:"54",note:"Mata kuliah terdaftar",icon:BookOpen},
                  {label:"Simulasi toko",value:"—",note:"Belum ada simulasi",icon:Store}
                ].map(({label,value,note,icon:Icon}) => <div key={label} className="glass rounded-xl p-4"><div className="mb-4 flex items-center justify-between"><span className="text-[11px] text-slate-500">{label}</span><Icon size={16} className="text-blue-500"/></div><div className="font-display text-2xl font-bold">{value}</div><div className="mt-1 text-[10px] text-slate-500">{note}</div></div>)}
              </section>
              <section className="mt-5 grid gap-3 lg:grid-cols-2">
                <div className="glass rounded-xl p-5"><div className="mb-3 flex items-center gap-2"><Activity size={16} className="text-cyan-600"/><h3 className="text-sm font-semibold">Satu AI, banyak keahlian</h3></div><p className="text-xs leading-6 text-slate-500">Strategi, keuangan, supply chain, merchandise, pemasaran, pelanggan, SDM, lokasi, omnichannel, riset, dan pembelajaran terintegrasi.</p><button onClick={() => setActive("AI Assistant")} className="mt-4 inline-flex items-center gap-2 text-xs font-semibold text-blue-600">Jelajahi AI <ChevronRight size={14}/></button></div>
                <div className="glass rounded-xl p-5"><div className="mb-3 flex items-center gap-2"><ShieldCheck size={16} className="text-emerald-500"/><h3 className="text-sm font-semibold">Human-approved actions</h3></div><p className="text-xs leading-6 text-slate-500">Tindakan yang memengaruhi transaksi, pembayaran, pembelian, atau stok nyata memerlukan persetujuan manusia.</p><div className="mt-4 inline-flex items-center gap-2 text-[10px] text-emerald-600"><ShieldCheck size={13}/> Safety by design</div></div>
              </section>
            </>
          )}
          <footer className="mt-10 border-t border-slate-200 py-5 text-center text-[10px] text-slate-500">ORBITRA · Unified Retail Intelligence Platform · Early foundation build</footer>
        </main>
      </div>
      {mobileMenu && <button aria-label="Tutup menu" onClick={() => setMobileMenu(false)} className="fixed inset-0 z-10 bg-black/30 md:hidden"/>}
    </div>
  );
}

export default App;          {active === "AI Assistant" ? (
            <section className="panel soft-glow mx-auto max-w-3xl rounded-2xl p-5 sm:p-8">
              <div className="mb-5 flex h-12 w-12 items-center justify-center rounded-2xl bg-gradient-to-br from-blue-100 to-violet-100 text-blue-700"><BrainCircuit size={25}/></div>
              <h2 className="font-display text-xl font-bold">ORBITRA Assistant</h2>
              <p className="mt-2 text-sm text-slate-500">Asisten AI untuk materi Semester I–VII, riset, strategi, operasional, keuangan, stok, pelanggan, pemasaran, dan pengembangan bisnis. Jawaban AI perlu diverifikasi sebelum menjadi keputusan bisnis.</p>
              <div className="mt-6 max-h-[52vh] space-y-3 overflow-y-auto rounded-xl border border-slate-200 bg-white p-3">
                {chatMessages.length===0 && <p className="py-8 text-center text-xs text-slate-400">Mulai percakapan. Contoh: Buatkan analisis titik impas minimarket dengan modal Rp100 juta.</p>}
                {chatMessages.map((m,i)=><div key={i} className={m.role==="user"?"ml-8 rounded-xl bg-blue-600 p-3 text-xs leading-6 text-white":"mr-4 whitespace-pre-wrap rounded-xl bg-slate-100 p-3 text-xs leading-6 text-slate-700"}>{m.content}</div>)}
                {chatBusy&&<p className="text-xs text-slate-500">ORBITRA sedang menyusun jawaban…</p>}
                <div />
              </div>
              {chatError&&<p className="mt-3 rounded-lg bg-amber-50 p-3 text-xs text-amber-800">{chatError}</p>}
              <form className="mt-4 flex gap-2 rounded-xl border border-slate-200 bg-slate-50 p-2" onSubmit={async e=>{
                e.preventDefault();
                const text=prompt.trim();
                if(!text||chatBusy||!supabase)return;
                const next=[...chatMessages,{role:"user" as const,content:text}];
                setChatMessages(next);setPrompt("");setChatError("");setChatBusy(true);
                try{
                  const {data,error}=await supabase.functions.invoke("orbitra-assistant",{body:{messages:next.slice(-12)}});
                  if(error)throw error;
                  if(!data?.reply)throw new Error(data?.error||"AI belum mengembalikan jawaban.");
                  setChatMessages(v=>[...v,{role:"assistant",content:data.reply}]);
                }catch(err){
                  const message=err instanceof Error?err.message:"Gagal menghubungi AI.";
                  setChatError(message.includes("OPENAI_API_KEY")?"Backend AI sudah dipanggil, tetapi OPENAI_API_KEY belum dipasang di Supabase Edge Function Secrets.":message);
                }finally{setChatBusy(false);}
              }}>
                <input value={prompt} onChange={e=>setPrompt(e.target.value)} placeholder="Tanyakan kebutuhan bisnis ritel…" className="min-w-0 flex-1 bg-transparent px-2 text-sm outline-none placeholder:text-slate-400"/>
                <button disabled={chatBusy||!prompt.trim()} type="submit" className="rounded-lg bg-blue-600 px-4 py-2 text-xs font-semibold text-white disabled:opacity-40">{chatBusy?"Mengirim…":"Kirim"}</button>
              </form>
              <p className="mt-3 text-[10px] text-slate-500">Percakapan diproses melalui backend ORBITRA. Jangan kirim kata sandi, data kartu, atau informasi rahasia perusahaan.</p>
            </section>
          ) : (
            <>
              <section className="panel soft-glow relative overflow-hidden rounded-2xl p-5 sm:p-7">
                <div className="pointer-events-none absolute -right-10 -top-20 h-64 w-64 rounded-full bg-blue-500/10 blur-3xl"/>
                <div className="relative max-w-2xl">
                  <div className="mb-3 inline-flex items-center gap-2 rounded-full border border-blue-100 bg-blue-50 px-3 py-1 text-[10px] font-semibold text-blue-700"><Sparkles size={12}/> INTELLIGENT. CONNECTED. LIMITLESS.</div>
                  <h2 className="font-display text-2xl font-bold leading-tight sm:text-3xl">The intelligence behind<br className="hidden sm:block"/> every retail decision.</h2>
                  <p className="mt-3 max-w-xl text-xs leading-6 text-slate-500 sm:text-sm">Satu platform intelijen untuk seluruh sektor ritel, pendidikan, riset, operasional, dan pengembangan bisnis.</p>
                  <button onClick={() => setActive("AI Assistant")} className="mt-5 inline-flex items-center gap-2 rounded-xl bg-blue-500 px-4 py-2.5 text-xs font-semibold text-white shadow-lg shadow-blue-500/20 hover:bg-blue-600">Buka AI Assistant <ArrowUpRight size={15}/></button>
                </div>
              </section>
              <div className="mb-3 mt-7 flex items-center justify-between"><h2 className="font-display text-sm font-semibold">Intelligence snapshot</h2><span className="text-[10px] text-slate-500">Sample layout · No live metrics</span></div>
              <section className="grid grid-cols-2 gap-3 xl:grid-cols-4">
                {[
                  {label:"Penjualan",value:"—",note:"Menunggu koneksi data",icon:Wallet},
                  {label:"Persediaan",value:"—",note:"Menunggu koneksi data",icon:Boxes},
                  {label:"Kurikulum S1–S7",value:"54",note:"Mata kuliah terdaftar",icon:BookOpen},
                  {label:"Simulasi toko",value:"—",note:"Belum ada simulasi",icon:Store}
                ].map(({label,value,note,icon:Icon}) => <div key={label} className="glass rounded-xl p-4"><div className="mb-4 flex items-center justify-between"><span className="text-[11px] text-slate-500">{label}</span><Icon size={16} className="text-blue-500"/></div><div className="font-display text-2xl font-bold">{value}</div><div className="mt-1 text-[10px] text-slate-500">{note}</div></div>)}
              </section>
              <section className="mt-5 grid gap-3 lg:grid-cols-2">
                <div className="glass rounded-xl p-5"><div className="mb-3 flex items-center gap-2"><Activity size={16} className="text-cyan-600"/><h3 className="text-sm font-semibold">Satu AI, banyak keahlian</h3></div><p className="text-xs leading-6 text-slate-500">Strategi, keuangan, supply chain, merchandise, pemasaran, pelanggan, SDM, lokasi, omnichannel, riset, dan pembelajaran terintegrasi.</p><button onClick={() => setActive("AI Assistant")} className="mt-4 inline-flex items-center gap-2 text-xs font-semibold text-blue-600">Jelajahi AI <ChevronRight size={14}/></button></div>
                <div className="glass rounded-xl p-5"><div className="mb-3 flex items-center gap-2"><ShieldCheck size={16} className="text-emerald-500"/><h3 className="text-sm font-semibold">Human-approved actions</h3></div><p className="text-xs leading-6 text-slate-500">Tindakan yang memengaruhi transaksi, pembayaran, pembelian, atau stok nyata memerlukan persetujuan manusia.</p><div className="mt-4 inline-flex items-center gap-2 text-[10px] text-emerald-600"><ShieldCheck size={13}/> Safety by design</div></div>
              </section>
            </>
          )}
          <footer className="mt-10 border-t border-slate-200 py-5 text-center text-[10px] text-slate-500">ORBITRA · Unified Retail Intelligence Platform · Early foundation build</footer>
        </main>
      </div>
      {mobileMenu && <button aria-label="Tutup menu" onClick={() => setMobileMenu(false)} className="fixed inset-0 z-10 bg-black/30 md:hidden"/>}
    </div>
  );
}

export default App;
