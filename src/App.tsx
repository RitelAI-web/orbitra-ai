import { lazy, Suspense, useEffect, useState } from "react";
import { App as CapacitorApp } from "@capacitor/app";
import { Browser } from "@capacitor/browser";
import type { User } from "@supabase/supabase-js";
import AuthPanel from "./components/AuthPanel";
const LearningCenter = lazy(() => import("./components/LearningCenter"));
const BusinessSimulator = lazy(() => import("./components/BusinessSimulator"));
const RetailTycoonGame = lazy(() => import("./components/RetailTycoonGame"));
const RetailOperations = lazy(() => import("./components/RetailOperations"));
const CustomerMarketing = lazy(() => import("./components/CustomerMarketing"));
const AccountSettings = lazy(() => import("./components/AccountSettings"));
const RetailPOS = lazy(() => import("./components/RetailPOS"));
const FinanceAnalytics = lazy(() => import("./components/FinanceAnalytics"));
const Procurement = lazy(() => import("./components/Procurement"));
const StaffOperations = lazy(() => import("./components/StaffOperations"));
const RetailDashboard = lazy(() => import("./components/RetailDashboard"));
const WorkspaceHub = lazy(() => import("./components/WorkspaceHub"));
import { isSupabaseConfigured, supabase } from "./lib/supabase";
import {
  Activity, ArrowUpRight, BookOpen, Boxes, BrainCircuit, Building2, Receipt,
  ChevronRight, CircleHelp, LayoutDashboard, Menu,
  Package, Settings2, ShieldCheck, Sparkles, Store,
  Users, Wallet, X, Truck, ClipboardList, Lock
} from "lucide-react";

type ModuleItem = { label: string; icon: typeof LayoutDashboard };
type OrgEntitlement = { plan_code:string; plan_name:string; status:string; features:Record<string,boolean> };
const moduleFeature:Record<string,string> = {
  "AI Workspace":"ai_workspace","AI Assistant":"ai_workspace",
  "Simulator Bisnis":"simulator_basic","Manajemen Bisnis":"simulator_basic","Simulator 3D":"simulator_3d",
  "Kurikulum S1–S7":"academy","Analitik Ritel":"advanced_analytics","Keuangan":"finance_basic",
  "Persediaan":"inventory","Produk & Merchandise":"inventory","Kasir & Penjualan":"basic_pos",
  "Pemasok & Pembelian":"procurement","Tim & Tugas":"team_advanced","Pelanggan & Marketing":"customer_marketing"
};
const featureLabels:Record<string,string> = {
  ai_workspace:"AI Workspace",simulator_3d:"Simulator 3D",advanced_analytics:"Analitik Ritel",
  team_advanced:"Manajemen tim lanjutan",customer_marketing:"Customer & Marketing",
  simulator_basic:"Simulator Bisnis",academy:"Akademi",finance_basic:"Keuangan",
  inventory:"Persediaan",basic_pos:"Kasir & Penjualan",procurement:"Pemasok & Pembelian"
};
const navigationGroups: { title: string; items: ModuleItem[] }[] = [
  { title: "UTAMA", items: [
    { label: "Beranda", icon: LayoutDashboard },
    { label: "AI Workspace", icon: BrainCircuit }
  ]},
  { title: "BELAJAR", items: [
    { label: "Kurikulum S1–S7", icon: BookOpen }
  ]},
  { title: "PRAKTIK BISNIS", items: [
    { label: "Simulator Bisnis", icon: Store },
    { label: "Simulator 3D", icon: Store },
    { label: "Manajemen Bisnis", icon: Building2 }
  ]},
  { title: "OPERASIONAL", items: [
    { label: "Analitik Ritel", icon: Activity },
    { label: "Keuangan", icon: Wallet },
    { label: "Persediaan", icon: Boxes },
    { label: "Produk & Merchandise", icon: Package },
    { label: "Kasir & Penjualan", icon: Receipt },
    { label: "Pemasok & Pembelian", icon: Truck },
    { label: "Tim & Tugas", icon: ClipboardList },
    { label: "Pelanggan & Marketing", icon: Users }
  ]},
  { title: "AKUN", items: [
    { label: "Pengaturan", icon: Settings2 }
  ]}
];

function App() {
  const [authUser, setAuthUser] = useState<User | null>(null);
  const [authReady, setAuthReady] = useState(false);
  const [accountType, setAccountType] = useState("public");

  useEffect(() => {
    const client = supabase;
    let deepLinkListener: { remove: () => Promise<void> } | undefined;
    const notifyOAuthFailure = (message: string) => window.dispatchEvent(new CustomEvent("orbitra:oauth-failed", { detail: message }));
    // Android may deliver the same OAuth deep link through both appUrlOpen and getLaunchUrl.
    // Guard by the exact callback URL so the one-time authorization code is exchanged only once.
    const handledOAuthCallbacks = new Set<string>();
    const handleOAuthCallback = async (url: string) => {
      if (handledOAuthCallbacks.has(url)) return;
      handledOAuthCallbacks.add(url);
      try {
        const callback = new URL(url);
        if (callback.protocol !== "com.orbitra.ai:" || callback.hostname !== "login-callback") return;
        // The native app has received the callback; close the external auth tab immediately,
        // before token exchange, so a failed/slow exchange cannot strand the user in Chrome.
        await Browser.close().catch(() => undefined);
        const oauthError = callback.searchParams.get("error_description") ?? callback.searchParams.get("error");
        if (oauthError) {
          console.error("ORBITRA Google login was rejected:", oauthError);
          notifyOAuthFailure(oauthError);
          await Browser.close().catch(() => undefined);
          return;
        }
        const code = callback.searchParams.get("code");
        const accessToken = callback.hash.match(/(?:^|&)access_token=([^&]+)/)?.[1];
        const refreshToken = callback.hash.match(/(?:^|&)refresh_token=([^&]+)/)?.[1];
        if (!client) return;
        if (!code && accessToken && refreshToken) {
          const { error } = await client.auth.setSession({
            access_token: decodeURIComponent(accessToken),
            refresh_token: decodeURIComponent(refreshToken)
          });
          if (error) {
            console.error("ORBITRA OAuth token callback failed:", error.message);
            notifyOAuthFailure(error.message);
            return;
          }
          await Browser.close().catch(() => undefined);
          console.info("ORBITRA login completed inside the Android app.");
          return;
        }
        if (!code) {
          console.error("ORBITRA OAuth callback did not contain an authorization code.");
          notifyOAuthFailure("Callback Google tidak membawa kode otorisasi. Coba masuk kembali.");
          await Browser.close().catch(() => undefined);
          return;
        }
        const { data, error } = await client.auth.exchangeCodeForSession(code);
        if (error) {
          console.error("ORBITRA OAuth callback failed:", error.message);
          notifyOAuthFailure(error.message);
          return;
        }
        if (data.session) {
          await Browser.close().catch(() => undefined);
          // Supabase's auth listener below switches the native app to the signed-in workspace.
          console.info("ORBITRA login completed inside the Android app.");
        }
      } catch (error) {
        const message = error instanceof Error ? error.message : "Callback login tidak valid.";
        console.error("Invalid ORBITRA deep link:", error);
        notifyOAuthFailure(message);
      }
    };
    let disposed = false;
    void CapacitorApp.addListener("appUrlOpen", ({ url }) => {
      if (!disposed) void handleOAuthCallback(url);
    }).then(listener => {
      // Listener registration is asynchronous; remove it if React already unmounted.
      if (disposed) void listener.remove();
      else deepLinkListener = listener;
    }).catch(error => {
      console.error("ORBITRA deep-link listener registration failed:", error);
    });
    void CapacitorApp.getLaunchUrl().then(launch => {
      if (!disposed && launch?.url) void handleOAuthCallback(launch.url);
    }).catch(error => {
      console.error("ORBITRA launch URL lookup failed:", error);
    });
    if (!client) {
      setAuthReady(true);
      return;
    }
    let mounted = true;
    let profileSyncRevision = 0;
    const syncProfile = async (user: User | null) => {
      // Initial getSession and onAuthStateChange can resolve out of order.
      // Only the most recent auth event may update the visible profile.
      const revision = ++profileSyncRevision;
      const isCurrent = () => mounted && revision === profileSyncRevision;
      if (!user) {
        if (isCurrent()) {
          setAuthUser(null);
          setAccountType("public");
          setAuthReady(true);
        }
        return;
      }

      if (isCurrent()) setAuthUser(user);
      try {
        const { data, error } = await client
          .from("profiles")
          .select("account_type")
          .eq("id", user.id)
          .maybeSingle();
        if (error) throw error;

        if (!data) {
          const { data: created, error: createError } = await client
            .from("profiles")
            .insert({
              id: user.id,
              display_name: user.user_metadata?.display_name
                ?? user.user_metadata?.full_name
                ?? user.user_metadata?.name
                ?? user.email?.split("@")[0]
                ?? "Pengguna",
              account_type: "public"
            })
            .select("account_type")
            .maybeSingle();
          if (createError) throw createError;
          if (isCurrent()) setAccountType(created?.account_type ?? "public");
        } else if (isCurrent()) {
          setAccountType(data.account_type ?? "public");
        }
      } catch (error) {
        // A profile read failure must not be mistaken for a missing profile:
        // inserting in that case can mask RLS/network faults and leave auth booting.
        console.error("ORBITRA profile sync failed:", error);
        if (isCurrent()) setAccountType("public");
      } finally {
        // Keep the app shell usable even when profile metadata is temporarily unavailable.
        if (isCurrent()) setAuthReady(true);
      }
    };
    const bootstrapRevision = profileSyncRevision;
    client.auth.getSession()
      .then(({ data }) => syncProfile(data.session?.user ?? null))
      .catch((error: unknown) => {
        // A rejected bootstrap may arrive after a newer auth event. Never let
        // that stale failure sign the user out or overwrite the newer profile.
        console.error("ORBITRA session bootstrap failed:", error);
        if (mounted && profileSyncRevision === bootstrapRevision) {
          setAuthUser(null);
          setAccountType("public");
          setAuthReady(true);
        }
      });
    const { data: listener } = client.auth.onAuthStateChange((_event, session) => {
      // Supabase auth callbacks must stay synchronous. Defer profile queries until
      // the auth notification has returned to avoid re-entrant auth lock waits.
      const nextUser = session?.user ?? null;
      window.setTimeout(() => {
        if (mounted) void syncProfile(nextUser);
      }, 0);
    });
    return () => {
      mounted = false;
      disposed = true;
      listener.subscription.unsubscribe();
      void deepLinkListener?.remove();
    };
  }, []);

  const [active, setActive] = useState("Beranda");
  const [mobileMenu, setMobileMenu] = useState(false);

  // Keep the mobile drawer dismissible and prevent the page behind it from
  // scrolling while it is open. Restore the exact prior body style on close.
  useEffect(() => {
    if (!mobileMenu) return;
    const previousOverflow = document.body.style.overflow;
    document.body.style.overflow = "hidden";
    const handleKeyDown = (event: KeyboardEvent) => {
      if (event.key === "Escape") setMobileMenu(false);
    };
    window.addEventListener("keydown", handleKeyDown);
    return () => {
      document.body.style.overflow = previousOverflow;
      window.removeEventListener("keydown", handleKeyDown);
    };
  }, [mobileMenu]);
  const [entitlement, setEntitlement] = useState<OrgEntitlement | null>(null);
  const [entitlementLoading, setEntitlementLoading] = useState(false);
  const [entitlementError, setEntitlementError] = useState("");
  const [isPlatformOwner, setIsPlatformOwner] = useState(false);

  useEffect(() => {
    let active = true;
    setEntitlement(null);
    setEntitlementError("");
    setIsPlatformOwner(false);
    if (!authUser || !supabase) {
      setEntitlementLoading(false);
      return () => { active = false; };
    }
    setEntitlementLoading(true);
    void (async () => {
      try {
        // Platform-owner privileges are resolved by a server-side allowlist,
        // never from editable profile metadata or client-provided user claims.
        const { data: platformOwner, error: platformOwnerError } = await supabase.rpc("current_user_is_platform_owner");
        if (active && !platformOwnerError) setIsPlatformOwner(platformOwner === true);
        const { data: memberships, error: membershipError } = await supabase
          .from("memberships").select("organization_id").eq("user_id", authUser.id)
          .limit(2);
        if (!active) return;
        if (membershipError) throw membershipError;
        // Never silently bind a multi-organization user to an arbitrary first tenant.
        // Until an explicit organization switcher is available, fail closed for paid/operational modules.
        if ((memberships?.length ?? 0) > 1) {
          setEntitlementError("Akun ini terhubung ke beberapa organisasi. Pemilihan organisasi aktif diperlukan sebelum fitur operasional dibuka.");
          setEntitlement({ plan_code:"unverified", plan_name:"Pilih organisasi aktif", status:"inactive", features:{} });
          return;
        }
        const orgId = memberships?.[0]?.organization_id as string | undefined;
        if (!orgId) {
          setEntitlement({ plan_code:"free", plan_name:"Free", status:"active", features:{ academy:true, simulator_basic:true } });
          return;
        }
        const { data, error } = await supabase
          .from("retail_organization_entitlements")
          .select("plan_code,plan_name,status,features")
          .eq("organization_id", orgId).maybeSingle();
        if (!active) return;
        if (error || !data) throw error ?? new Error("Paket organisasi tidak ditemukan.");
        setEntitlement(data as OrgEntitlement);
      } catch {
        if (active) {
          setEntitlementError("Paket organisasi belum dapat diverifikasi. Fitur berbayar dikunci sementara.");
          setEntitlement({ plan_code:"unverified", plan_name:"Belum terverifikasi", status:"inactive", features:{} });
        }
      } finally {
        if (active) setEntitlementLoading(false);
      }
    })();
    return () => { active = false; };
  }, [authUser?.id]);
  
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
  const effectiveAccountType = isPlatformOwner ? "owner" : accountType;
  const currentRoleGuidance = roleGuidance[effectiveAccountType] ?? roleGuidance.public;

  return (
    <div className="min-h-screen bg-[#f7f9fc] text-slate-800">
      <header className="sticky top-0 z-30 border-b border-slate-200 bg-white/95 backdrop-blur-xl">
        <div className="mx-auto flex h-[68px] max-w-[1500px] items-center justify-between px-4 sm:px-6">
          <div className="flex items-center gap-3">
            <button className="rounded-xl border border-slate-200 p-2 md:hidden" onClick={() => setMobileMenu(!mobileMenu)} aria-label={mobileMenu ? "Tutup menu" : "Buka menu"} aria-expanded={mobileMenu} aria-controls="orbitra-mobile-navigation">
              {mobileMenu ? <X size={19}/> : <Menu size={19}/>}
            </button>
            <div className="h-10 w-10 overflow-hidden rounded-xl shadow-lg shadow-blue-900/20"><img src="/icon.svg?v=2" alt="ORBITRA" className="h-full w-full object-cover"/></div>
            <div>
              <div className="leading-none"><div className="brand-wordmark font-display text-[21px] font-bold tracking-[-.045em]">ORBITRA<span className="ml-1 inline-block h-1.5 w-1.5 rounded-full bg-gradient-to-r from-cyan-400 to-violet-500 align-middle shadow-[0_0_9px_#60a5fa]"></span></div><div className="mt-1 text-[8px] font-semibold uppercase tracking-[.16em] text-slate-400">Retail Intelligence Platform</div></div>
            </div>
          </div>
          <div className="hidden items-center gap-2 sm:flex">
            <span className="rounded-full border border-blue-100 bg-blue-50 px-3 py-1.5 text-[10px] font-semibold text-blue-700">One AI · All Retail</span>
            <span className="flex items-center gap-1.5 text-[11px] text-slate-500"><span className="h-1.5 w-1.5 rounded-full bg-amber-400"/> Workspace Terpadu</span>
          </div>
          <div className="flex items-center gap-3">
            <button className="rounded-xl border border-slate-200 p-2 text-slate-500 hover:text-slate-900" aria-label="Bantuan"><CircleHelp size={18}/></button>
            <div className="hidden text-right sm:block"><div className="max-w-[150px] truncate text-[10px] font-semibold text-slate-700">{authUser.email}</div><div className="text-[9px] text-slate-500">{roleLabel[effectiveAccountType] ?? "Pengguna"}</div></div><button onClick={() => void supabase?.auth.signOut()} className="rounded-lg border border-slate-200 px-2.5 py-2 text-[10px] font-semibold text-slate-600 hover:bg-slate-50">Keluar</button>
          </div>
        </div>
      </header>

      <div className="mx-auto flex max-w-[1500px]">
        <aside id="orbitra-mobile-navigation" className={`fixed inset-y-[68px] left-0 z-20 w-[260px] border-r border-slate-200 bg-white p-4 transition-transform md:sticky md:top-[68px] md:block md:h-[calc(100vh-68px)] md:translate-x-0 ${mobileMenu ? "translate-x-0" : "-translate-x-full"}`}>
          <div className="mb-5 rounded-2xl border border-blue-100 bg-blue-50 p-3">
            <div className="mb-1 flex items-center gap-2 text-[10px] font-bold tracking-[.16em] text-blue-600"><Building2 size={13}/> Platform</div>
            <div className="brand-wordmark font-display text-base font-bold tracking-[-.035em]">ORBITRA</div>
            <div className="mt-1 text-[9px] font-semibold uppercase tracking-[.12em] text-blue-500">Retail Intelligence Platform</div>
            <div className="mt-2 text-[11px] text-slate-500">Satu platform untuk semua kebutuhan ritel</div>
          </div>
          <nav aria-label="Navigasi utama" className="space-y-5 pb-24">
            {navigationGroups.map(group => (
              <section key={group.title}>
                <div className="mb-2 px-3 text-[9px] font-bold tracking-[.18em] text-slate-400">{group.title}</div>
                <div className="space-y-1">
                  {group.items.map(({label, icon: Icon}) => {
                    const requiredFeature = moduleFeature[label];
                    const locked = !isPlatformOwner && Boolean(requiredFeature && !entitlementLoading && (entitlement?.status !== "active" || entitlement.features?.[requiredFeature] !== true));
                    return (
                    <button key={label} aria-current={active === label ? "page" : undefined} onClick={() => {setActive(label); setMobileMenu(false);}} className={`flex min-h-11 w-full items-center gap-3 rounded-xl px-3 py-2.5 text-left text-[13px] transition-colors ${active === label ? "bg-blue-600 font-semibold text-white shadow-sm shadow-blue-200" : "text-slate-600 hover:bg-slate-100 hover:text-slate-950"}`}>
                      <Icon size={17} strokeWidth={active === label ? 2.4 : 1.8}/><span className="min-w-0 flex-1">{label}</span>{locked ? <Lock size={12} className="shrink-0 text-amber-500"/> : active === label && <ChevronRight size={14}/>}
                    </button>
                    );
                  })}
                </div>
              </section>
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
            <div className="rounded-lg border border-slate-200 bg-white px-3 py-2 text-[10px] text-slate-600">Modul dan status koneksi ditampilkan sesuai halaman</div>
          </div>

          <Suspense fallback={<div className="panel rounded-2xl p-6 text-sm text-slate-500">Memuat modul ORBITRA…</div>}>
          {active === "Beranda" && (
            <section className="mb-5 rounded-2xl border border-blue-100 bg-blue-50/70 p-4">
              <div className="text-[10px] font-bold tracking-[.16em] text-blue-600">Workspace sesuai peran</div>
              <h2 className="mt-1 font-display text-base font-bold text-slate-800">{currentRoleGuidance.title}</h2>
              <p className="mt-1 text-xs leading-5 text-slate-600">{currentRoleGuidance.description}</p>
            </section>
          )}

          {active !== "Beranda" && moduleFeature[active] && entitlementLoading ? (
            <section role="status" className="rounded-2xl border border-slate-200 bg-white p-6 text-sm text-slate-500">Memeriksa hak paket organisasi…</section>
          ) : active !== "Beranda" && moduleFeature[active] && !isPlatformOwner && (entitlement?.status !== "active" || entitlement.features?.[moduleFeature[active]] !== true) ? (
            <section className="rounded-2xl border border-amber-200 bg-white p-6 sm:p-8">
              <div className="mb-3 inline-flex items-center gap-2 rounded-full bg-amber-50 px-3 py-1 text-[10px] font-semibold text-amber-800"><Lock size={12}/> Fitur paket terkunci</div>
              <h2 className="font-display text-xl font-bold text-slate-900">{featureLabels[moduleFeature[active]] ?? active}</h2>
              <p className="mt-2 max-w-xl text-sm leading-6 text-slate-600">{entitlementError || `Fitur ini belum termasuk paket ${entitlement?.plan_name ?? "organisasi"} yang aktif. Akses data tetap dibatasi oleh kebijakan organisasi.`}</p>
              <div className="mt-4 flex flex-wrap items-center gap-2">
                <span className="rounded-lg border border-slate-200 bg-slate-50 px-3 py-2 text-xs text-slate-600">Paket: {entitlement?.plan_name ?? "Belum terverifikasi"}</span>
                <button onClick={() => setActive("Pengaturan")} className="rounded-lg bg-slate-900 px-3 py-2 text-xs font-semibold text-white">Lihat pengaturan organisasi</button>
              </div>
            </section>
          ) : active === "Beranda" ? (
            <RetailDashboard client={supabase} userId={authUser.id} roleTitle={currentRoleGuidance.title} roleDescription={currentRoleGuidance.description} />
           ) : active === "Simulator Bisnis" ? (
            <BusinessSimulator client={supabase} userId={authUser.id} />
          ) : active === "Simulator 3D" ? (
            <RetailTycoonGame client={supabase} userId={authUser.id} />
          ) : active === "Manajemen Bisnis" ? (
            <BusinessSimulator client={supabase} userId={authUser.id} />
          ) : active === "Kurikulum S1–S7" ? (
            <LearningCenter client={supabase} userId={authUser.id} />
          ) : active === "Persediaan" ? (
            <RetailOperations client={supabase} userId={authUser.id} mode="inventory" />
          ) : active === "Produk & Merchandise" ? (
            <RetailOperations client={supabase} userId={authUser.id} mode="products" />
          ) : active === "Pemasok & Pembelian" ? (
            <Procurement client={supabase} userId={authUser.id} />
          ) : active === "Kasir & Penjualan" ? (
            <RetailPOS client={supabase} userId={authUser.id} />
          ) : active === "Keuangan" || active === "Analitik Ritel" ? (
            <FinanceAnalytics client={supabase} userId={authUser.id} />
           ) : active === "Tim & Tugas" ? (
            <StaffOperations client={supabase} userId={authUser.id} />
          ) : active === "Pengaturan" ? (
            <AccountSettings client={supabase} user={authUser} />
          ) : active === "Pelanggan & Marketing" ? (
            <CustomerMarketing client={supabase} userId={authUser.id} />
          ) : active === "AI Workspace" ? (
            <WorkspaceHub client={supabase} userId={authUser.id} />
          ) : active === "AI Assistant" ? (
            <WorkspaceHub client={supabase} userId={authUser.id} />
          ) : (
            <>
              <section className="panel soft-glow relative overflow-hidden rounded-2xl p-5 sm:p-7">
                <div className="pointer-events-none absolute -right-10 -top-20 h-64 w-64 rounded-full bg-blue-500/10 blur-3xl"/>
                <div className="relative max-w-2xl">
                  <div className="mb-3 inline-flex items-center gap-2 rounded-full border border-blue-100 bg-blue-50 px-3 py-1 text-[10px] font-semibold text-blue-700"><Sparkles size={12}/> INTELLIGENT. CONNECTED. LIMITLESS.</div>
                  <h2 className="font-display text-2xl font-bold leading-tight sm:text-3xl">The intelligence behind<br className="hidden sm:block"/> every retail decision.</h2>
                  <p className="mt-3 max-w-xl text-xs leading-6 text-slate-500 sm:text-sm">Satu platform intelijen untuk seluruh sektor ritel, pendidikan, riset, operasional, dan pengembangan bisnis.</p>
                  <button onClick={() => setActive("AI Workspace")} className="mt-5 inline-flex items-center gap-2 rounded-xl bg-blue-500 px-4 py-2.5 text-xs font-semibold text-white shadow-lg shadow-blue-500/20 hover:bg-blue-600">Buka AI Workspace <ArrowUpRight size={15}/></button>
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
          </Suspense>
          <footer className="mt-10 border-t border-slate-200 py-5 text-center text-[10px] text-slate-500">ORBITRA · Unified Retail Intelligence Platform · Operational beta build</footer>
        </main>
      </div>
      {mobileMenu && <button aria-label="Tutup menu" onClick={() => setMobileMenu(false)} className="fixed inset-0 z-10 bg-black/30 md:hidden"/>}
    </div>
  );
}

export default App;
