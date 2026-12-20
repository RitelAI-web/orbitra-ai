import { useEffect, useState } from "react";
import { Browser } from "@capacitor/browser";
import { Capacitor } from "@capacitor/core";
import { Chrome, ShieldCheck } from "lucide-react";
import type { SupabaseClient } from "@supabase/supabase-js";

type Props = { supabase: SupabaseClient | null; configured: boolean };

export default function AuthPanel({ supabase, configured }: Props) {
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState("");

  useEffect(() => {
    const handleOAuthFailure = (event: Event) => {
      const message = (event as CustomEvent<string>).detail;
      setError(message || "Login Google tidak berhasil. Silakan coba lagi.");
      setBusy(false);
    };
    window.addEventListener("orbitra:oauth-failed", handleOAuthFailure);
    return () => window.removeEventListener("orbitra:oauth-failed", handleOAuthFailure);
  }, []);

  async function continueWithGoogle() {
    setError("");
    if (!supabase || !configured) {
      setError("Koneksi login belum dikonfigurasi. Silakan coba lagi nanti.");
      return;
    }
    setBusy(true);
    const native = Capacitor.isNativePlatform();
    try {
      const { data, error: authError } = await supabase.auth.signInWithOAuth({
        provider: "google",
        options: {
          redirectTo: native ? "com.orbitra.ai://login-callback" : window.location.origin + "/",
          skipBrowserRedirect: native,
          queryParams: { prompt: "select_account" }
        }
      });
      if (authError) throw authError;
      if (native && !data.url) throw new Error("Google tidak mengembalikan alamat login. Coba lagi.");
      if (native && data.url) {
        await Browser.open({ url: data.url, presentationStyle: "fullscreen" });
      } else if (!native) {
        setBusy(false);
      }
    } catch (loginError) {
      setError(loginError instanceof Error ? loginError.message : "Tidak dapat memulai login Google. Periksa koneksi lalu coba lagi.");
      setBusy(false);
    }
  }

  return (
    <main className="flex min-h-screen items-center justify-center bg-[#f7f9fc] px-4 py-10 text-slate-800">
      <section className="w-full max-w-md">
        <div className="mb-7 text-center">
          <div className="mx-auto mb-4 h-16 w-16 overflow-hidden rounded-2xl shadow-lg shadow-blue-500/20"><img src="/icon.svg?v=2" alt="Logo ORBITRA" className="h-full w-full object-cover" /></div>
          <div className="brand-wordmark text-xl">ORBITRA <span className="ai-accent">AI</span></div>
          <p className="mt-2 text-sm text-slate-500">Retail intelligence. One connected workspace.</p>
        </div>
        <div className="rounded-3xl border border-slate-200 bg-white p-6 shadow-xl shadow-slate-200/60 sm:p-8">
          <p className="text-[10px] font-bold tracking-[.18em] text-blue-600">Unified Retail Intelligence</p>
          <h1 className="mt-2 font-display text-2xl font-bold">Masuk ke ORBITRA AI</h1>
          <p className="mt-2 text-sm leading-6 text-slate-500">Gunakan akun Google Anda untuk masuk dengan aman. Tidak perlu membuat kata sandi ORBITRA baru.</p>
          <button onClick={() => void continueWithGoogle()} disabled={busy} aria-disabled={busy} className="mt-7 flex w-full items-center justify-center gap-3 rounded-xl border border-slate-200 bg-white px-4 py-3.5 text-sm font-semibold text-slate-700 shadow-sm transition hover:bg-slate-50 disabled:cursor-not-allowed disabled:opacity-50">
            <Chrome size={19} className="text-blue-600"/>
            {busy ? (Capacitor.isNativePlatform() ? "Menunggu kembali ke aplikasi…" : "Menghubungkan ke Google…") : "Lanjutkan dengan Google"}
          </button>
          {!configured && <p role="alert" className="mt-4 rounded-xl border border-amber-100 bg-amber-50 p-3 text-xs leading-5 text-amber-800">Konfigurasi Supabase belum ikut terbawa ke build aplikasi ini. Build APK perlu diperbarui.</p>}
          {error && <p role="alert" className="mt-4 rounded-xl border border-red-100 bg-red-50 p-3 text-xs leading-5 text-red-700">{error}</p>}
          <div className="mt-6 flex items-start gap-2 rounded-xl bg-slate-50 p-3 text-[11px] leading-5 text-slate-500">
            <ShieldCheck size={16} className="mt-0.5 shrink-0 text-emerald-600"/>
            <span>ORBITRA hanya menerima identitas akun Google untuk proses masuk. Hak akses khusus seperti Dosen, Mahasiswa, Manager, dan Owner tetap ditentukan oleh administrator.</span>
          </div>
        </div>
      </section>
    </main>
  );
}
