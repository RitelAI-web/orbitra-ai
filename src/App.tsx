import { useEffect, useMemo, useState } from "react";
import type { User } from "@supabase/supabase-js";
import AuthPanel from "./components/AuthPanel";
import KnowledgeBase from "./components/KnowledgeBase";
import { isSupabaseConfigured, supabase } from "./lib/supabase";
import {
  Activity, ArrowUpRight, BookOpen, Boxes, BrainCircuit, Building2,
  ChevronRight, CircleHelp, GraduationCap, LayoutDashboard, Menu,
  Package, Search, Settings2, ShieldCheck, Sparkles, Store,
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

const curriculum: Record<string, string[]> = {
  "Semester I": ["Pendidikan Agama", "Bahasa Inggris", "Pancasila", "Pengantar Manajemen", "Bahasa Indonesia", "Masalah dan Inovasi Ritel", "Ilmu Kealaman Dasar", "Komunikasi Bisnis Ritel"],
  "Semester II": ["Kewarganegaraan", "Komputer Terapan", "Bahasa Inggris Bisnis", "Pengantar Akuntansi", "Manajemen Pemasaran", "Akhlak dan Etika", "Manajemen SDM", "Filsafat Ilmu"],
  "Semester III": ["Manajemen Keuangan", "Hukum Bisnis Ritel", "Manajemen Pemasaran Ritel", "Manajemen Operasi Ritel", "Perencanaan Merchandise", "Akuntansi Ritel", "Sistem Informasi Manajemen"],
  "Semester IV": ["Pengantar Ekonomi Mikro", "Manajemen Pelayanan Ritel", "Analisis Lokasi Ritel", "Metode Riset Bisnis Ritel", "Aplikasi Statistik Bisnis Ritel", "Penulisan Ilmiah", "Sejarah Pendidikan dan PGRI"],
  "Semester V": ["Pengantar Ekonomi Makro", "Manajemen Ekspor Impor", "Pengantar Logistik", "Periklanan dan Promosi Sosial", "Pembelian Ritel dan Merchandise", "Manajemen Hubungan Pelanggan", "Kewirausahaan"],
  "Semester VI": ["Retail Consumer Insight", "Visual Merchandising", "Manajemen Rantai Pasok", "Ritel SIG dan Geodemografi", "Aplikasi Kewirausahaan", "Studi Kelayakan Bisnis Ritel", "Matematika Bisnis Ritel"],
  "Semester VII": ["Strategi Ritel", "Strategi Karir Ritel", "Manajemen Penjualan Ritel", "Seminar Proposal", "Ritel Omnichannel", "Praktek Kerja Lapangan", "Manajemen Inovasi dan Teknologi", "Riset Ritel Terapan", "Periklanan Digital", "Visualisasi Data"]
};

function App() {
  const [authUser, setAuthUser] = useState<User | null>(null);
  const [authReady, setAuthReady] = useState(false);
  const [accountType, setAccountType] = useState("public");

  useEffect(() => {
    const client = supabase;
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
    };
  }, []);

  const [active, setActive] = useState("Beranda");
  const [mobileMenu, setMobileMenu] = useState(false);
  const [prompt, setPrompt] = useState("");
  const [semester, setSemester] = useState("Semester I");
  const [courseSearch, setCourseSearch] = useState("");
  const filteredCourses = useMemo(
    () => curriculum[semester].filter(course => course.toLowerCase().includes(courseSearch.toLowerCase())),
    [semester, courseSearch]
  );

  if (!authReady) {
    return <div className="flex min-h-screen items-center justify-center bg-[#f7f9fc] text-sm text-slate-500">Menyiapkan ORBITRA AI…</div>;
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
            <div className="flex h-9 w-9 items-center justify-center rounded-xl bg-gradient-to-br from-blue-400 to-violet-500 shadow-lg shadow-blue-500/20">
              <svg viewBox="0 0 40 40" className="h-7 w-7" fill="none"><circle cx="20" cy="20" r="5" fill="white"/><ellipse cx="20" cy="20" rx="16" ry="7" transform="rotate(-38 20 20)" stroke="white" strokeWidth="2.2"/><circle cx="32" cy="10" r="3" fill="#B9C7FF" stroke="white"/></svg>
            </div>
            <div>
              <div className="font-display text-[17px] font-bold tracking-[.12em]">ORBITRA <span className="text-blue-500">AI</span></div>
              <div className="hidden text-[9px] tracking-[.2em] text-slate-500 sm:block">UNIFIED RETAIL INTELLIGENCE</div>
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
            <div className="mb-1 flex items-center gap-2 text-[10px] font-bold uppercase tracking-[.16em] text-blue-600"><Building2 size={13}/> Platform</div>
            <div className="font-display text-sm font-semibold">ORBITRA AI</div>
            <div className="mt-1 text-[11px] text-slate-500">Satu platform untuk semua kebutuhan ritel</div>
          </div>
          <div className="mb-2 px-2 text-[9px] font-bold uppercase tracking-[.2em] text-slate-400">Workspace</div>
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
              <div className="mb-2 text-[10px] font-semibold uppercase tracking-[.2em] text-blue-500">ORBITRA intelligence / unified platform</div>
              <h1 className="font-display text-2xl font-bold tracking-tight sm:text-3xl">{active}</h1>
              <p className="mt-1 text-xs text-slate-500">Satu AI untuk seluruh ekosistem dan industri ritel.</p>
            </div>
            <div className="rounded-lg border border-amber-200 bg-amber-50 px-3 py-2 text-[10px] text-amber-800">Preview · Data dan AI belum terhubung</div>
          </div>

          {active === "Beranda" && (
            <section className="mb-5 rounded-2xl border border-blue-100 bg-blue-50/70 p-4">
              <div className="text-[10px] font-bold uppercase tracking-[.16em] text-blue-600">Workspace sesuai peran</div>
              <h2 className="mt-1 font-display text-base font-bold text-slate-800">{currentRoleGuidance.title}</h2>
              <p className="mt-1 text-xs leading-5 text-slate-600">{currentRoleGuidance.description}</p>
            </section>
          )}

          {active === "Basis Pengetahuan" ? (
            <KnowledgeBase client={supabase} />
          ) : active === "Kurikulum S1–S7" ? (
            <section className="space-y-5">
              <div className="panel soft-glow rounded-2xl p-5 sm:p-7">
                <div className="mb-2 inline-flex items-center gap-2 rounded-full border border-blue-100 bg-blue-50 px-3 py-1 text-[10px] font-semibold text-blue-700"><GraduationCap size={13}/> KNOWLEDGE COVERAGE</div>
                <h2 className="font-display text-2xl font-bold">Kurikulum Manajemen Bisnis Ritel</h2>
                <p className="mt-2 max-w-3xl text-xs leading-6 text-slate-500 sm:text-sm">Daftar mata kuliah Semester I–VII sudah dimasukkan sebagai kerangka cakupan ORBITRA AI. Materi per bab, RPS, referensi, rumus, dan evaluasi akan diisi dari sumber akademik yang disetujui.</p>
                <div className="mt-5 grid grid-cols-2 gap-3 sm:grid-cols-3">
                  <div className="glass rounded-xl p-4"><div className="text-[10px] text-slate-500">Semester</div><div className="mt-1 font-display text-2xl font-bold">7</div></div>
                  <div className="glass rounded-xl p-4"><div className="text-[10px] text-slate-500">Mata kuliah terdaftar</div><div className="mt-1 font-display text-2xl font-bold">54</div></div>
                  <div className="glass col-span-2 rounded-xl p-4 sm:col-span-1"><div className="text-[10px] text-slate-500">Status materi</div><div className="mt-1 text-sm font-semibold text-amber-600">Menunggu sumber RPS</div></div>
                </div>
              </div>
              <div className="flex flex-wrap gap-2">
                {Object.keys(curriculum).map((name) => <button key={name} onClick={() => setSemester(name)} className={`rounded-xl border px-3 py-2 text-xs font-semibold transition ${semester === name ? "border-blue-500 bg-blue-500 text-white" : "border-slate-200 bg-white text-slate-600 hover:border-blue-300"}`}>{name}</button>)}
              </div>
              <div className="glass rounded-2xl p-4 sm:p-6">
                <div className="mb-4 flex flex-wrap items-center justify-between gap-3">
                  <div><h3 className="font-display text-lg font-bold">{semester}</h3><p className="text-[11px] text-slate-500">{curriculum[semester].length} mata kuliah dalam daftar cakupan</p></div>
                  <div className="relative w-full sm:w-64"><Search size={15} className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400"/><input value={courseSearch} onChange={e => setCourseSearch(e.target.value)} placeholder="Cari mata kuliah..." className="w-full rounded-xl border border-slate-200 bg-white py-2 pl-9 pr-3 text-xs outline-none focus:border-blue-400"/></div>
                </div>
                <div className="grid gap-2 sm:grid-cols-2">
                  {filteredCourses.map((course, i) => <div key={course} className="flex items-center gap-3 rounded-xl border border-slate-100 bg-white p-3"><div className="flex h-8 w-8 shrink-0 items-center justify-center rounded-lg bg-blue-50 text-xs font-bold text-blue-700">{i + 1}</div><div className="min-w-0"><div className="text-xs font-semibold text-slate-800">{course}</div><div className="mt-1 text-[10px] text-amber-600">Kerangka terdaftar · Materi detail belum diverifikasi</div></div></div>)}
                  {filteredCourses.length === 0 && <p className="py-6 text-center text-xs text-slate-500 sm:col-span-2">Mata kuliah tidak ditemukan.</p>}
                </div>
              </div>
              <p className="text-[10px] leading-5 text-slate-500">Catatan: Semester VIII/Skripsi tidak termasuk cakupan inti ini. Metodologi riset dan penulisan ilmiah tetap tersedia sebagai kemampuan pendukung lintas semester.</p>
            </section>
          ) : active === "AI Assistant" ? (
            <section className="panel soft-glow mx-auto max-w-3xl rounded-2xl p-5 sm:p-8">
              <div className="mb-5 flex h-12 w-12 items-center justify-center rounded-2xl bg-gradient-to-br from-blue-100 to-violet-100 text-blue-700"><BrainCircuit size={25}/></div>
              <h2 className="font-display text-xl font-bold">ORBITRA AI Assistant</h2>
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
          <footer className="mt-10 border-t border-slate-200 py-5 text-center text-[10px] text-slate-500">ORBITRA AI · Unified Retail Intelligence Platform · Early foundation build</footer>
        </main>
      </div>
      {mobileMenu && <button aria-label="Tutup menu" onClick={() => setMobileMenu(false)} className="fixed inset-0 z-10 bg-black/30 md:hidden"/>}
    </div>
  );
}

export default App;
