import { useState } from "react";
import {
  Activity, ArrowUpRight, BookOpen, Boxes, BrainCircuit, Building2,
  ChevronRight, CircleHelp, GraduationCap, LayoutDashboard,
  Menu, Package, Settings2, ShieldCheck,
  Sparkles, Store, TrendingUp, Users, Wallet, X
} from "lucide-react";

type Workspace = "business" | "academy";
type ModuleItem = { label: string; icon: typeof LayoutDashboard };

const businessModules: ModuleItem[] = [
  { label: "Ringkasan", icon: LayoutDashboard },
  { label: "Penjualan", icon: TrendingUp },
  { label: "Persediaan", icon: Boxes },
  { label: "Produk & Merchandise", icon: Package },
  { label: "Pelanggan", icon: Users },
  { label: "Keuangan", icon: Wallet }
];
const academyModules: ModuleItem[] = [
  { label: "Beranda Akademi", icon: GraduationCap },
  { label: "Kurikulum Ritel", icon: BookOpen },
  { label: "Simulator Bisnis", icon: Store },
  { label: "Studi Kasus", icon: Activity }
];

function App() {
  const [workspace, setWorkspace] = useState<Workspace>("business");
  const [active, setActive] = useState("Ringkasan");
  const [mobileMenu, setMobileMenu] = useState(false);
  const [prompt, setPrompt] = useState("");
  const modules = workspace === "business" ? businessModules : academyModules;

  function changeWorkspace(next: Workspace) {
    setWorkspace(next);
    setActive(next === "business" ? "Ringkasan" : "Beranda Akademi");
    setMobileMenu(false);
  }

  return (
    <div className="min-h-screen bg-[#f7f9fc] text-slate-800">
      <header className="sticky top-0 z-30 border-b border-slate-200 bg-white/95 backdrop-blur-xl">
        <div className="mx-auto flex h-[68px] max-w-[1500px] items-center justify-between px-4 sm:px-6">
          <div className="flex items-center gap-3">
            <button className="rounded-xl border border-slate-200 p-2 md:hidden" onClick={() => setMobileMenu(!mobileMenu)} aria-label="Buka menu">
              {mobileMenu ? <X size={19}/> : <Menu size={19}/>}
            </button>
            <div className="flex h-9 w-9 items-center justify-center rounded-xl bg-gradient-to-br from-blue-400 to-violet-500 shadow-lg shadow-blue-500/20">
              <svg viewBox="0 0 40 40" className="h-7 w-7" fill="none"><circle cx="20" cy="20" r="5" fill="white"/><ellipse cx="20" cy="20" rx="16" ry="7" transform="rotate(-38 20 20)" stroke="white" strokeWidth="2.2"/><circle cx="32" cy="10" r="3" fill="#B9C7FF" stroke="white"/></svg>
            </div>
            <div>
              <div className="font-display text-[17px] font-bold tracking-[.12em]">ORBITRA <span className="text-blue-400">AI</span></div>
              <div className="hidden text-[9px] tracking-[.2em] text-slate-500 sm:block">RETAIL INTELLIGENCE PLATFORM</div>
            </div>
          </div>
          <div className="hidden items-center gap-1 rounded-xl border border-slate-200 bg-slate-100 p-1 sm:flex">
            <button onClick={() => changeWorkspace("business")} className={`rounded-lg px-4 py-2 text-xs font-semibold transition ${workspace === "business" ? "bg-white text-blue-700 shadow-sm" : "text-slate-500 hover:text-slate-900"}`}>Business</button>
            <button onClick={() => changeWorkspace("academy")} className={`rounded-lg px-4 py-2 text-xs font-semibold transition ${workspace === "academy" ? "bg-white text-violet-700 shadow-sm shadow-lg shadow-violet-500/20" : "text-slate-500 hover:text-white"}`}>Academy</button>
          </div>
          <div className="flex items-center gap-3">
            <span className="hidden items-center gap-1.5 text-[11px] text-slate-500 sm:flex"><span className="h-1.5 w-1.5 rounded-full bg-amber-400"/> Preview environment</span>
            <button className="rounded-xl border border-slate-200 p-2 text-slate-500 hover:text-slate-900" aria-label="Bantuan"><CircleHelp size={18}/></button>
            <div className="flex h-8 w-8 items-center justify-center rounded-full border border-blue-300/30 bg-blue-500/15 text-xs font-bold text-blue-700">U</div>
          </div>
        </div>
      </header>

      <div className="mx-auto flex max-w-[1500px]">
        <aside className={`fixed inset-y-[68px] left-0 z-20 w-[260px] border-r border-slate-200 bg-white p-4 transition-transform md:sticky md:top-[68px] md:block md:h-[calc(100vh-68px)] md:translate-x-0 ${mobileMenu ? "translate-x-0" : "-translate-x-full"}`}>
          <div className="mb-5 rounded-2xl border border-blue-100 bg-blue-50 p-3">
            <div className="mb-1 flex items-center gap-2 text-[10px] font-bold uppercase tracking-[.16em] text-blue-600"><Building2 size={13}/> Workspace</div>
            <div className="font-display text-sm font-semibold">{workspace === "business" ? "ORBITRA Business" : "ORBITRA Academy"}</div>
            <div className="mt-1 text-[11px] text-slate-500">{workspace === "business" ? "Business intelligence" : "Retail learning environment"}</div>
          </div>
          <div className="mb-2 px-2 text-[9px] font-bold uppercase tracking-[.2em] text-slate-400">Main navigation</div>
          <nav className="space-y-1">
            {modules.map(({label, icon: Icon}) => (
              <button key={label} onClick={() => {setActive(label); setMobileMenu(false);}} className={`flex w-full items-center gap-3 rounded-xl px-3 py-2.5 text-left text-[13px] transition ${active === label ? "bg-blue-500/15 font-semibold text-blue-200 ring-1 ring-blue-400/20" : "text-slate-400 hover:bg-slate-100 hover:text-slate-900"}`}>
                <Icon size={17}/>{label}{active === label && <ChevronRight size={14} className="ml-auto"/>}
              </button>
            ))}
          </nav>
          <div className="my-5 border-t border-slate-100"/>
          <div className="mb-2 px-2 text-[9px] font-bold uppercase tracking-[.2em] text-slate-400">Intelligence</div>
          <button onClick={() => setActive("AI Assistant")} className={`flex w-full items-center gap-3 rounded-xl px-3 py-2.5 text-left text-[13px] ${active === "AI Assistant" ? "bg-violet-500/15 text-violet-700" : "text-slate-400 hover:bg-slate-100"}`}><BrainCircuit size={17}/>AI Assistant<Sparkles size={13} className="ml-auto text-violet-300"/></button>
          <button onClick={() => setActive("Pengaturan")} className="mt-1 flex w-full items-center gap-3 rounded-xl px-3 py-2.5 text-left text-[13px] text-slate-400 hover:bg-slate-50"><Settings2 size={17}/>Pengaturan</button>
          <div className="absolute bottom-4 left-4 right-4 rounded-xl border border-slate-100 bg-slate-50 p-3">
            <div className="flex items-center gap-2 text-[11px] font-semibold text-slate-700"><ShieldCheck size={14} className="text-emerald-400"/> Data protection</div>
            <p className="mt-1 text-[10px] leading-relaxed text-slate-500">Business dan simulasi akademi dirancang terpisah.</p>
          </div>
        </aside>

        <main className="min-w-0 flex-1 px-4 py-6 sm:px-7 lg:px-9">
          <div className="mb-7 flex flex-wrap items-end justify-between gap-3">
            <div>
              <div className="mb-2 text-[10px] font-semibold uppercase tracking-[.2em] text-blue-300">Intelligence overview / {workspace}</div>
              <h1 className="font-display text-2xl font-bold tracking-tight sm:text-3xl">{active}</h1>
              <p className="mt-1 text-xs text-slate-500">{workspace === "business" ? "Pusat kendali dan wawasan bisnis ritel Anda." : "Ruang belajar dan simulasi manajemen bisnis ritel."}</p>
            </div>
            <div className="rounded-lg border border-amber-400/20 bg-amber-400/[.07] px-3 py-2 text-[10px] text-amber-200">Preview · Data belum terhubung</div>
          </div>

          {active === "AI Assistant" ? (
            <section className="panel soft-glow mx-auto max-w-3xl rounded-2xl p-5 sm:p-8">
              <div className="mb-5 flex h-12 w-12 items-center justify-center rounded-2xl bg-gradient-to-br from-blue-100 to-violet-100 text-blue-700"><BrainCircuit size={25}/></div>
              <h2 className="font-display text-xl font-bold">Retail Intelligence Assistant</h2>
              <p className="mt-2 text-sm text-slate-400">Tanyakan strategi, operasional, keuangan, stok, pelanggan, atau konsep manajemen ritel.</p>
              <div className="mt-6 flex gap-2 rounded-xl border border-slate-200 bg-slate-50 p-2">
                <input value={prompt} onChange={e => setPrompt(e.target.value)} onKeyDown={e => {if(e.key === "Enter" && prompt.trim()) setPrompt("");}} placeholder="Contoh: Bagaimana menghitung reorder point?" className="min-w-0 flex-1 bg-transparent px-2 text-sm outline-none placeholder:text-slate-400"/>
                <button onClick={() => setPrompt("")} className="rounded-lg bg-blue-500 px-4 py-2 text-xs font-semibold text-white hover:bg-blue-400">Kirim</button>
              </div>
              <p className="mt-3 text-[10px] text-slate-600">AI belum dihubungkan. Pesan tidak dikirim atau diproses pada tahap preview ini.</p>
            </section>
          ) : (
            <>
              <section className="panel soft-glow relative overflow-hidden rounded-2xl p-5 sm:p-7">
                <div className="pointer-events-none absolute -right-10 -top-20 h-64 w-64 rounded-full bg-blue-500/10 blur-3xl"/>
                <div className="relative max-w-2xl">
                  <div className="mb-3 inline-flex items-center gap-2 rounded-full border border-blue-200 bg-blue-50 px-3 py-1 text-[10px] font-semibold text-blue-700"><Sparkles size={12}/> INTELLIGENT. CONNECTED. LIMITLESS.</div>
                  <h2 className="font-display text-2xl font-bold leading-tight sm:text-3xl">The intelligence behind<br className="hidden sm:block"/> every retail decision.</h2>
                  <p className="mt-3 max-w-xl text-xs leading-6 text-slate-400 sm:text-sm">Satu ekosistem untuk memahami performa, mengoptimalkan operasional, dan mengembangkan kapabilitas bisnis ritel.</p>
                  <button onClick={() => setActive("AI Assistant")} className="mt-5 inline-flex items-center gap-2 rounded-xl bg-blue-500 px-4 py-2.5 text-xs font-semibold text-white shadow-lg shadow-blue-500/20 hover:bg-blue-400">Explore AI Assistant <ArrowUpRight size={15}/></button>
                </div>
              </section>

              <div className="mb-3 mt-7 flex items-center justify-between">
                <h2 className="font-display text-sm font-semibold">Intelligence snapshot</h2>
                <span className="text-[10px] text-slate-600">Sample layout · No live metrics</span>
              </div>
              <section className="grid grid-cols-2 gap-3 xl:grid-cols-4">
                {(workspace === "business" ? [
                  {label:"Total penjualan",value:"—",note:"Menunggu koneksi data",icon:Wallet},
                  {label:"Nilai persediaan",value:"—",note:"Menunggu koneksi data",icon:Boxes},
                  {label:"Produk aktif",value:"—",note:"Menunggu koneksi data",icon:Package},
                  {label:"Pelanggan",value:"—",note:"Menunggu koneksi data",icon:Users}
                ] : [
                  {label:"Modul pembelajaran",value:"—",note:"Kurikulum akan dimuat",icon:BookOpen},
                  {label:"Simulasi toko",value:"—",note:"Belum ada simulasi",icon:Store},
                  {label:"Studi kasus",value:"—",note:"Materi akan dimuat",icon:Activity},
                  {label:"Progres belajar",value:"—",note:"Belum ada aktivitas",icon:GraduationCap}
                ]).map(({label,value,note,icon:Icon}) => (
                  <div key={label} className="glass rounded-xl p-4">
                    <div className="mb-4 flex items-center justify-between"><span className="text-[11px] text-slate-400">{label}</span><Icon size={16} className="text-blue-300"/></div>
                    <div className="font-display text-2xl font-bold">{value}</div>
                    <div className="mt-1 text-[10px] text-slate-600">{note}</div>
                  </div>
                ))}
              </section>

              <section className="mt-5 grid gap-3 lg:grid-cols-2">
                <div className="glass rounded-xl p-5">
                  <div className="mb-3 flex items-center gap-2"><Activity size={16} className="text-cyan-300"/><h3 className="text-sm font-semibold">Retail intelligence</h3></div>
                  <p className="text-xs leading-6 text-slate-400">Analisis strategis, keuangan, supply chain, merchandise, pemasaran, pelanggan, SDM, lokasi, omnichannel, dan riset ritel dirancang dalam satu platform.</p>
                  <button onClick={() => setActive("AI Assistant")} className="mt-4 inline-flex items-center gap-2 text-xs font-semibold text-blue-300">Explore capabilities <ChevronRight size={14}/></button>
                </div>
                <div className="glass rounded-xl p-5">
                  <div className="mb-3 flex items-center gap-2"><ShieldCheck size={16} className="text-emerald-300"/><h3 className="text-sm font-semibold">Human-approved actions</h3></div>
                  <p className="text-xs leading-6 text-slate-400">Rekomendasi AI tidak otomatis mengeksekusi transaksi, pembayaran, pembelian, atau perubahan stok nyata. Tindakan penting memerlukan persetujuan pengguna.</p>
                  <div className="mt-4 inline-flex items-center gap-2 text-[10px] text-emerald-300"><ShieldCheck size={13}/> Safety by design</div>
                </div>
              </section>
            </>
          )}
          <footer className="mt-10 border-t border-white/[.07] py-5 text-center text-[10px] text-slate-600">ORBITRA AI · Retail Intelligence Platform · Early foundation build</footer>
        </main>
      </div>
      {mobileMenu && <button aria-label="Tutup menu" onClick={() => setMobileMenu(false)} className="fixed inset-0 z-10 bg-black/50 md:hidden"/>}
    </div>
  );
}

export default App;
