import { useEffect, useState } from "react";
import type { SupabaseClient } from "@supabase/supabase-js";
import { MessageCircle, Megaphone, Plus, Users, Wallet } from "lucide-react";

type Org = { id: string; name: string };
type Customer = { id: string; full_name: string; email: string|null; phone: string|null; segment: string; lifecycle_stage: string; marketing_consent: boolean };
type Campaign = { id: string; name: string; channel: string; status: string; budget: number; spent: number; objective: string };

const money = (n:number) => new Intl.NumberFormat("id-ID",{style:"currency",currency:"IDR",maximumFractionDigits:0}).format(Number(n)||0);

export default function CustomerMarketing({client,userId}:{client:SupabaseClient|null;userId:string}) {
  const [orgs,setOrgs]=useState<Org[]>([]),[orgId,setOrgId]=useState("");
  const [customers,setCustomers]=useState<Customer[]>([]),[campaigns,setCampaigns]=useState<Campaign[]>([]);
  const [name,setName]=useState(""),[email,setEmail]=useState(""),[phone,setPhone]=useState(""),[segment,setSegment]=useState("general"),[consent,setConsent]=useState(false);
  const [campaignName,setCampaignName]=useState(""),[channel,setChannel]=useState("social"),[objective,setObjective]=useState(""),[budget,setBudget]=useState("0");
  const [customerId,setCustomerId]=useState(""),[interaction,setInteraction]=useState("");
  const [busy,setBusy]=useState(false),[notice,setNotice]=useState(""),[loading,setLoading]=useState(true);

  async function loadOrgs(){
    if(!client)return;
    const {data,error}=await client.from("memberships").select("organization_id,organizations(id,name)").eq("user_id",userId);
    if(error){setNotice("Tidak dapat memuat organisasi. Periksa keanggotaan dan RLS.");return;}
    const rows=(data??[]).map((r:any)=>r.organizations).filter(Boolean) as Org[];
    setOrgs(rows); if(!orgId&&rows[0])setOrgId(rows[0].id);
  }
  async function loadData(id:string){
    if(!client||!id)return;
    const [{data:c,error:ce},{data:m,error:me}]=await Promise.all([
      client.from("retail_customers").select("id,full_name,email,phone,segment,lifecycle_stage,marketing_consent").eq("organization_id",id).order("created_at",{ascending:false}),
      client.from("retail_marketing_campaigns").select("id,name,channel,status,budget,spent,objective").eq("organization_id",id).order("created_at",{ascending:false})
    ]);
    if(ce||me){setNotice("Data CRM/marketing gagal dimuat. Periksa migrasi dan izin RLS.");return;}
    setCustomers((c??[]) as Customer[]);setCampaigns((m??[]) as Campaign[]);
  }
  useEffect(()=>{let live=true;(async()=>{if(!client){setNotice("Database belum dikonfigurasi.");setLoading(false);return;}await loadOrgs();if(live)setLoading(false);})();return()=>{live=false}},[client,userId]);
  useEffect(()=>{if(orgId)void loadData(orgId);else{setCustomers([]);setCampaigns([])}},[orgId]);

  async function addCustomer(){
    if(!client||!orgId||!name.trim())return;setBusy(true);setNotice("");
    const {error}=await client.from("retail_customers").insert({organization_id:orgId,full_name:name.trim(),email:email.trim()||null,phone:phone.trim()||null,segment,lifecycle_stage:"lead",marketing_consent:consent,created_by:userId});
    setBusy(false);if(error)setNotice(error.message);else{setName("");setEmail("");setPhone("");setConsent(false);setNotice("Pelanggan berhasil disimpan.");await loadData(orgId);}
  }
  async function addCampaign(){
    if(!client||!orgId||!campaignName.trim()||Number(budget)<0)return;setBusy(true);setNotice("");
    const {error}=await client.from("retail_marketing_campaigns").insert({organization_id:orgId,name:campaignName.trim(),channel,objective:objective.trim(),budget:Number(budget),spent:0,status:"draft",created_by:userId});
    setBusy(false);if(error)setNotice(error.message);else{setCampaignName("");setObjective("");setBudget("0");setNotice("Kampanye tersimpan sebagai draft.");await loadData(orgId);}
  }
  async function addInteraction(){
    if(!client||!orgId||!customerId||!interaction.trim())return;setBusy(true);
    const {error}=await client.from("retail_customer_interactions").insert({organization_id:orgId,customer_id:customerId,summary:interaction.trim(),channel:"in_store",interaction_type:"note",created_by:userId});
    setBusy(false);if(error)setNotice(error.message);else{setInteraction("");setNotice("Catatan interaksi pelanggan tersimpan.");}
  }
  if(loading)return <p className="text-sm text-slate-500">Memuat CRM & marketing…</p>;
  return <section className="space-y-5">
    <header className="panel soft-glow rounded-2xl p-5 sm:p-7"><div className="mb-2 inline-flex items-center gap-2 rounded-full bg-violet-50 px-3 py-1 text-[10px] font-semibold text-violet-700"><Users size={13}/> CUSTOMER & GROWTH</div><h2 className="font-display text-2xl font-bold">Pelanggan & Marketing</h2><p className="mt-2 text-xs leading-6 text-slate-500">Kelola data pelanggan, segmentasi dasar, persetujuan pemasaran, catatan layanan, dan kampanye. Data dibatasi per organisasi melalui RLS.</p></header>
    {notice&&<p className="rounded-xl border border-blue-100 bg-blue-50 p-3 text-xs text-blue-800">{notice}</p>}
    {orgs.length===0?<div className="glass rounded-xl p-5 text-sm text-slate-600">Belum ada organisasi. Buat organisasi melalui menu Persediaan atau Produk & Merchandise terlebih dahulu.</div>:<>
      <div className="glass rounded-xl p-4"><label className="mb-2 block text-xs font-semibold">Organisasi aktif</label><select className="w-full rounded-lg border bg-white p-3 text-sm" value={orgId} onChange={e=>setOrgId(e.target.value)}>{orgs.map(o=><option key={o.id} value={o.id}>{o.name}</option>)}</select></div>
      <div className="grid grid-cols-2 gap-3 lg:grid-cols-4">
        <div className="glass rounded-xl p-4"><Users size={17}/><p className="mt-2 text-[10px] text-slate-500">Pelanggan</p><b className="text-2xl">{customers.length}</b></div>
        <div className="glass rounded-xl p-4"><MessageCircle size={17}/><p className="mt-2 text-[10px] text-slate-500">Setuju pemasaran</p><b className="text-2xl">{customers.filter(c=>c.marketing_consent).length}</b></div>
        <div className="glass rounded-xl p-4"><Megaphone size={17}/><p className="mt-2 text-[10px] text-slate-500">Kampanye</p><b className="text-2xl">{campaigns.length}</b></div>
        <div className="glass rounded-xl p-4"><Wallet size={17}/><p className="mt-2 text-[10px] text-slate-500">Anggaran kampanye</p><b className="text-lg">{money(campaigns.reduce((n,c)=>n+Number(c.budget),0))}</b></div>
      </div>
      <div className="grid gap-4 xl:grid-cols-2">
        <div className="glass rounded-2xl p-5 space-y-3"><h3 className="font-display font-bold">Tambah pelanggan</h3><input className="w-full rounded-lg border p-3 text-sm" placeholder="Nama lengkap" value={name} onChange={e=>setName(e.target.value)}/><div className="grid grid-cols-2 gap-2"><input className="min-w-0 rounded-lg border p-3 text-sm" placeholder="Email" value={email} onChange={e=>setEmail(e.target.value)}/><input className="min-w-0 rounded-lg border p-3 text-sm" placeholder="Telepon" value={phone} onChange={e=>setPhone(e.target.value)}/></div><select className="w-full rounded-lg border bg-white p-3 text-sm" value={segment} onChange={e=>setSegment(e.target.value)}><option value="general">Umum</option><option value="loyal">Loyal</option><option value="new">Baru</option><option value="wholesale">Grosir</option><option value="vip">VIP</option></select><label className="flex items-center gap-2 text-xs"><input type="checkbox" checked={consent} onChange={e=>setConsent(e.target.checked)}/> Pelanggan menyetujui komunikasi pemasaran</label><button disabled={busy||!name.trim()} onClick={()=>void addCustomer()} className="rounded-lg bg-blue-600 px-4 py-2.5 text-xs font-semibold text-white disabled:opacity-40">Simpan pelanggan</button></div>
        <div className="glass rounded-2xl p-5 space-y-3"><h3 className="font-display font-bold">Buat kampanye</h3><input className="w-full rounded-lg border p-3 text-sm" placeholder="Nama kampanye" value={campaignName} onChange={e=>setCampaignName(e.target.value)}/><select className="w-full rounded-lg border bg-white p-3 text-sm" value={channel} onChange={e=>setChannel(e.target.value)}><option value="social">Media sosial</option><option value="email">Email</option><option value="messaging">Pesan langsung</option><option value="in_store">Dalam toko</option><option value="marketplace">Marketplace</option><option value="other">Lainnya</option></select><textarea className="w-full rounded-lg border p-3 text-sm" placeholder="Tujuan kampanye" value={objective} onChange={e=>setObjective(e.target.value)}/><input type="number" min="0" className="w-full rounded-lg border p-3 text-sm" value={budget} onChange={e=>setBudget(e.target.value)} placeholder="Anggaran Rp"/><button disabled={busy||!campaignName.trim()||Number(budget)<0} onClick={()=>void addCampaign()} className="rounded-lg bg-violet-600 px-4 py-2.5 text-xs font-semibold text-white disabled:opacity-40">Simpan draft kampanye</button></div>
      </div>
      <div className="glass rounded-2xl p-5 space-y-3"><h3 className="font-display font-bold">Catatan hubungan pelanggan</h3><select className="w-full rounded-lg border bg-white p-3 text-sm" value={customerId} onChange={e=>setCustomerId(e.target.value)}><option value="">Pilih pelanggan</option>{customers.map(c=><option key={c.id} value={c.id}>{c.full_name}</option>)}</select><textarea className="w-full rounded-lg border p-3 text-sm" placeholder="Ringkasan interaksi, keluhan, kebutuhan, atau tindak lanjut" value={interaction} onChange={e=>setInteraction(e.target.value)}/><button disabled={busy||!customerId||!interaction.trim()} onClick={()=>void addInteraction()} className="rounded-lg bg-slate-900 px-4 py-2.5 text-xs font-semibold text-white disabled:opacity-40">Simpan interaksi</button></div>
      <div className="grid gap-4 xl:grid-cols-2"><div className="glass rounded-xl p-4"><h3 className="mb-3 text-sm font-bold">Daftar pelanggan</h3>{customers.map(c=><div key={c.id} className="border-b py-2 text-xs"><b>{c.full_name}</b><p className="text-slate-500">{c.email||c.phone||"Tanpa kontak"} · {c.segment} · {c.lifecycle_stage}</p></div>)}{customers.length===0&&<p className="text-xs text-slate-500">Belum ada pelanggan.</p>}</div><div className="glass rounded-xl p-4"><h3 className="mb-3 text-sm font-bold">Kampanye pemasaran</h3>{campaigns.map(c=><div key={c.id} className="border-b py-2 text-xs"><b>{c.name}</b><p className="text-slate-500">{c.channel} · {c.status} · Anggaran {money(Number(c.budget))}</p><p className="mt-1">{c.objective}</p></div>)}{campaigns.length===0&&<p className="text-xs text-slate-500">Belum ada kampanye.</p>}</div></div>
    </>}
  </section>;
}
