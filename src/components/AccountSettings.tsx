import { useEffect, useState } from "react";
import type { SupabaseClient, User } from "@supabase/supabase-js";
import { Building2, Save, ShieldCheck, UserRound } from "lucide-react";

type Membership = { organization_id:string; role:string; organizations:{name:string}|null };

export default function AccountSettings({client,user}:{client:SupabaseClient|null;user:User}) {
  const [displayName,setDisplayName]=useState("");
  const [accountType,setAccountType]=useState("public");
  const [memberships,setMemberships]=useState<Membership[]>([]);
  const [busy,setBusy]=useState(false);
  const [notice,setNotice]=useState("");
  useEffect(()=>{let alive=true;(async()=>{
    if(!client){setNotice("Database belum dikonfigurasi.");return;}
    const [{data:profile,error:pe},{data:membership,error:me}]=await Promise.all([
      client.from("profiles").select("display_name,account_type").eq("id",user.id).maybeSingle(),
      client.from("memberships").select("organization_id,role,organizations(name)").eq("user_id",user.id)
    ]);
    if(!alive)return;
    if(pe||me){setNotice("Sebagian pengaturan akun tidak dapat dimuat. Periksa koneksi dan RLS.");return;}
    setDisplayName(profile?.display_name??user.email?.split("@")[0]??"Pengguna");
    setAccountType(profile?.account_type??"public");
    setMemberships((membership??[]) as unknown as Membership[]);
  })();return()=>{alive=false}},[client,user.id,user.email]);
  async function save(){
    if(!client||!displayName.trim())return;
    setBusy(true);setNotice("");
    const {error}=await client.from("profiles").update({display_name:displayName.trim()}).eq("id",user.id);
    setBusy(false);setNotice(error?"Gagal menyimpan: "+error.message:"Nama tampilan berhasil diperbarui.");
  }
  return <section className="space-y-5">
    <header className="panel soft-glow rounded-2xl p-5 sm:p-7"><div className="mb-2 inline-flex items-center gap-2 rounded-full bg-slate-100 px-3 py-1 text-[10px] font-semibold text-slate-700"><ShieldCheck size={13}/> ACCOUNT & ACCESS</div><h2 className="font-display text-2xl font-bold">Pengaturan</h2><p className="mt-2 text-xs leading-6 text-slate-500">Kelola profil dan lihat organisasi yang dapat diakses akun ini. Peran organisasi dikelola oleh pemilik/admin, bukan melalui pengaturan profil pribadi.</p></header>
    {notice&&<p className="rounded-xl border border-blue-100 bg-blue-50 p-3 text-xs text-blue-800">{notice}</p>}
    <div className="glass rounded-2xl p-5 space-y-3"><h3 className="flex items-center gap-2 font-display font-bold"><UserRound size={17}/> Profil akun</h3><label className="block text-xs font-semibold">Email</label><input readOnly value={user.email??""} className="w-full rounded-lg border bg-slate-50 p-3 text-sm text-slate-500"/><label className="block text-xs font-semibold">Nama tampilan</label><input value={displayName} onChange={e=>setDisplayName(e.target.value)} className="w-full rounded-lg border bg-white p-3 text-sm"/><label className="block text-xs font-semibold">Kategori akun</label><input readOnly value={accountType} className="w-full rounded-lg border bg-slate-50 p-3 text-sm text-slate-500"/><button disabled={busy||!displayName.trim()} onClick={()=>void save()} className="inline-flex items-center gap-2 rounded-lg bg-slate-900 px-4 py-2.5 text-xs font-semibold text-white disabled:opacity-40"><Save size={14}/>{busy?"Menyimpan…":"Simpan profil"}</button></div>
    <div className="glass rounded-2xl p-5 space-y-3"><h3 className="flex items-center gap-2 font-display font-bold"><Building2 size={17}/> Akses organisasi</h3>{memberships.length?memberships.map(m=><div key={m.organization_id} className="flex items-center justify-between gap-3 rounded-lg border bg-white p-3 text-xs"><b>{m.organizations?.name??"Organisasi"}</b><span className="rounded-full bg-blue-50 px-2 py-1 font-semibold text-blue-700">{m.role}</span></div>):<p className="text-xs text-slate-500">Belum menjadi anggota organisasi bisnis.</p>}</div>
  </section>;
}
