import { useState, type FormEvent } from "react";
import { ArrowRight, Eye, EyeOff, LockKeyhole, Mail, Orbit } from "lucide-react";
import type { SupabaseClient } from "@supabase/supabase-js";

type Props = {
  supabase: SupabaseClient | null;
  configured: boolean;
};

export default function AuthPanel({ supabase, configured }: Props) {
  const [mode, setMode] = useState<"login" | "signup">("login");
  const [name, setName] = useState("");
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [showPassword, setShowPassword] = useState(false);
  const [busy, setBusy] = useState(false);
  const [message, setMessage] = useState("");
  const [error, setError] = useState("");

  async function submit(event: FormEvent<HTMLFormElement>) {
    event.preventDefault();
    setMessage("");
    setError("");
    if (!supabase || !configured) {
      setError("Koneksi autentikasi belum dikonfigurasi. Silakan coba lagi nanti.");
      return;
    }
    setBusy(true);
    try {
      if (mode === "signup") {
        const { data, error: authError } = await supabase.auth.signUp({
          email: email.trim(),
          password,
          options: { data: { display_name: name.trim() } }
        });
        if (authError) throw authError;
        if (data.session) {
          setMessage("Akun berhasil dibuat. Menyiapkan workspace Anda…");
        } else {
          setMessage("Pendaftaran berhasil dimulai. Periksa email untuk verifikasi sebelum masuk.");
          setMode("login");
        }
      } else {
        const { error: authError } = await supabase.auth.signInWithPassword({
          email: email.trim(),
          password
        });
        if (authError) throw authError;
        setMessage("Berhasil masuk. Menyiapkan workspace…");
      }
    } catch (cause) {
      setError(cause instanceof Error ? cause.message : "Terjadi kesalahan. Silakan coba lagi.");
    } finally {
      setBusy(false);
    }
  }

  return (
    <main className="flex min-h-screen items-center justify-center bg-[#f7f9fc] px-4 py-10 text-slate-800">
      <section className="w-full max-w-md">
        <div className="mb-7 text-center">
          <div className="mx-auto mb-4 flex h-14 w-14 items-center justify-center rounded-2xl bg-gradient-to-br from-blue-400 to-violet-500 text-white shadow-lg shadow-blue-500/20"><Orbit size={30}/></div>
          <div className="font-display text-xl font-bold tracking-[.12em]">ORBITRA <span className="text-blue-500">AI</span></div>
          <p className="mt-2 text-sm text-slate-500">The Intelligence Behind Every Retail Business.</p>
        </div>
        <div className="rounded-3xl border border-slate-200 bg-white p-6 shadow-xl shadow-slate-200/60 sm:p-8">
          <div className="mb-6">
            <p className="text-[10px] font-bold uppercase tracking-[.18em] text-blue-600">Unified Retail Intelligence</p>
            <h1 className="mt-2 font-display text-2xl font-bold">{mode === "login" ? "Selamat datang kembali" : "Buat akun ORBITRA"}</h1>
            <p className="mt-2 text-sm leading-6 text-slate-500">{mode === "login" ? "Masuk untuk melanjutkan ke workspace ORBITRA AI." : "Daftar untuk memulai dengan workspace publik ORBITRA AI."}</p>
          </div>
          <form onSubmit={submit} className="space-y-4">
            {mode === "signup" && <label className="block text-xs font-semibold text-slate-600">Nama lengkap<input required value={name} onChange={e => setName(e.target.value)} autoComplete="name" className="mt-2 w-full rounded-xl border border-slate-200 px-3 py-3 text-sm outline-none transition focus:border-blue-400 focus:ring-2 focus:ring-blue-100" placeholder="Nama Anda"/></label>}
            <label className="block text-xs font-semibold text-slate-600">Email<div className="relative mt-2"><Mail size={16} className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400"/><input required type="email" value={email} onChange={e => setEmail(e.target.value)} autoComplete="email" className="w-full rounded-xl border border-slate-200 py-3 pl-10 pr-3 text-sm outline-none transition focus:border-blue-400 focus:ring-2 focus:ring-blue-100" placeholder="nama@email.com"/></div></label>
            <label className="block text-xs font-semibold text-slate-600">Kata sandi<div className="relative mt-2"><LockKeyhole size={16} className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400"/><input required minLength={8} type={showPassword ? "text" : "password"} value={password} onChange={e => setPassword(e.target.value)} autoComplete={mode === "login" ? "current-password" : "new-password"} className="w-full rounded-xl border border-slate-200 py-3 pl-10 pr-11 text-sm outline-none transition focus:border-blue-400 focus:ring-2 focus:ring-blue-100" placeholder="Minimal 8 karakter"/><button type="button" onClick={() => setShowPassword(!showPassword)} className="absolute right-3 top-1/2 -translate-y-1/2 text-slate-400" aria-label={showPassword ? "Sembunyikan kata sandi" : "Tampilkan kata sandi"}>{showPassword ? <EyeOff size={17}/> : <Eye size={17}/>}</button></div></label>
            {error && <p role="alert" className="rounded-xl border border-red-100 bg-red-50 p-3 text-xs leading-5 text-red-700">{error}</p>}
            {message && <p role="status" className="rounded-xl border border-emerald-100 bg-emerald-50 p-3 text-xs leading-5 text-emerald-700">{message}</p>}
            <button disabled={busy || !configured} className="flex w-full items-center justify-center gap-2 rounded-xl bg-blue-600 px-4 py-3 text-sm font-semibold text-white shadow-lg shadow-blue-600/20 transition hover:bg-blue-700 disabled:cursor-not-allowed disabled:opacity-50">{busy ? "Memproses…" : mode === "login" ? "Masuk ke ORBITRA" : "Buat akun"}{!busy && <ArrowRight size={16}/>}</button>
          </form>
          <div className="mt-6 border-t border-slate-100 pt-5 text-center text-xs text-slate-500">{mode === "login" ? "Belum memiliki akun?" : "Sudah memiliki akun?"} <button onClick={() => {setMode(mode === "login" ? "signup" : "login");setError("");setMessage("");}} className="font-semibold text-blue-600 hover:text-blue-700">{mode === "login" ? "Daftar sekarang" : "Masuk"}</button></div>
          <p className="mt-5 text-center text-[10px] leading-5 text-slate-400">Akun baru dimulai dengan akses publik. Hak akses khusus diberikan melalui proses administrasi yang terverifikasi.</p>
        </div>
      </section>
    </main>
  );
}
