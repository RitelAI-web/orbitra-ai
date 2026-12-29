import { useEffect, useMemo, useRef, useState } from "react";
import type { SupabaseClient } from "@supabase/supabase-js";
import { Boxes, Building2, MapPin, PackagePlus, Plus, RefreshCw } from "lucide-react";
import SubscriptionStatus from "./SubscriptionStatus";

type Org = { id: string; name: string; retail_type: string };
type Location = { id: string; name: string; address: string | null };
type Product = { id: string; name: string; sku: string | null; category: string | null; unit: string; cost_price: number; selling_price: number };
type Movement = { product_id: string; location_id: string; quantity_change: number };

const money = (v: number) => new Intl.NumberFormat("id-ID", { style: "currency", currency: "IDR", maximumFractionDigits: 0 }).format(v || 0);

export default function RetailOperations({ client, userId, mode }: { client: SupabaseClient | null; userId: string; mode: "inventory" | "products" | "finance" | "analytics" }) {
  const [orgs, setOrgs] = useState<Org[]>([]);
  const [orgId, setOrgId] = useState("");
  const [locations, setLocations] = useState<Location[]>([]);
  const [locationId, setLocationId] = useState("");
  const [products, setProducts] = useState<Product[]>([]);
  const [movements, setMovements] = useState<Movement[]>([]);
  const [orgName, setOrgName] = useState("");
  const [retailType, setRetailType] = useState("general");
  const [locationName, setLocationName] = useState("Toko Utama");
  const [address, setAddress] = useState("");
  const [productName, setProductName] = useState("");
  const [sku, setSku] = useState("");
  const [category, setCategory] = useState("");
  const [cost, setCost] = useState("0");
  const [price, setPrice] = useState("0");
  const [stockProduct, setStockProduct] = useState("");
  const [quantity, setQuantity] = useState("1");
  const [reason, setReason] = useState("Penerimaan stok awal");
  const [busy, setBusy] = useState(false);
  const [loading, setLoading] = useState(true);
  const [notice, setNotice] = useState("");
  // Ignore late responses from a previously selected organization.
  const workspaceRequest = useRef(0);
  const membershipRequest = useRef(0);

  async function loadOrganizations() {
    if (!client) return;
    const requestId = ++membershipRequest.current;
    const { data, error } = await client.from("memberships").select("organization_id,organizations(id,name,retail_type)").eq("user_id", userId);
    if (requestId !== membershipRequest.current) return;
    if (error) {
      workspaceRequest.current += 1;
      setOrgs([]); setOrgId(""); setLocations([]); setProducts([]); setMovements([]); setLocationId("");
      setNotice("Gagal memuat organisasi. Konteks tenant dikosongkan demi keamanan: " + error.message);
      return;
    }
    const rows = (data ?? []).map((r: any) => r.organizations).filter(Boolean) as Org[];
    setOrgs(rows);
    // Keep an existing selection only while it remains in this user's memberships.
    // A changed user or revoked membership must never inherit the previous tenant.
    setOrgId(current => rows.length === 1
      ? rows[0].id
      : rows.some(org => org.id === current) ? current : "");
  }
  async function loadWorkspace(id: string) {
    if (!client || !id) return;
    const requestId = ++workspaceRequest.current;
    try {
      const [{ data: loc, error: le }, { data: prod, error: pe }, { data: moves, error: me }] = await Promise.all([
        client.from("locations").select("id,name,address").eq("organization_id", id).order("created_at"),
        client.from("products").select("id,name,sku,category,unit,cost_price,selling_price").eq("organization_id", id).order("created_at", { ascending: false }),
        client.from("inventory_movements").select("product_id,location_id,quantity_change").eq("organization_id", id)
      ]);
      if (requestId !== workspaceRequest.current) return;
      if (le || pe || me) {
        setLocations([]); setProducts([]); setMovements([]); setLocationId("");
        setNotice("Sebagian data operasional gagal dimuat. Data workspace dikosongkan demi mencegah tampilan data lama.");
        return;
      }
      setLocations((loc ?? []) as Location[]);
      setProducts((prod ?? []) as Product[]);
      setMovements((moves ?? []) as Movement[]);
      if (loc?.[0] && !loc.some(item => item.id === locationId)) setLocationId(loc[0].id); else if (!loc?.length) setLocationId("");
    } catch (error) {
      if (requestId !== workspaceRequest.current) return;
      setLocations([]); setProducts([]); setMovements([]); setLocationId("");
      setNotice(error instanceof Error
        ? "Koneksi workspace gagal. Data tenant dikosongkan demi keamanan: " + error.message
        : "Koneksi workspace gagal. Data tenant dikosongkan demi keamanan.");
    }
  }
  useEffect(() => {
    let live = true;
    // Clear the previous user's organization context immediately, before the new
    // membership request resolves. This prevents a stale tenant view during auth changes.
    membershipRequest.current += 1;
    workspaceRequest.current += 1;
    setOrgs([]);
    setOrgId("");
    setLocations([]);
    setProducts([]);
    setMovements([]);
    setLocationId("");
    setLoading(true);
    setNotice("");
    (async () => {
      if (!client) {
        setNotice("Database belum dikonfigurasi.");
        setLoading(false);
        return;
      }
      try {
        await loadOrganizations();
      } catch (error) {
        if (live) {
          workspaceRequest.current += 1;
          setOrgs([]); setOrgId(""); setLocations([]); setProducts([]); setMovements([]); setLocationId("");
          setNotice(error instanceof Error
            ? "Koneksi organisasi gagal. Konteks tenant dikosongkan demi keamanan: " + error.message
            : "Koneksi organisasi gagal. Konteks tenant dikosongkan demi keamanan.");
        }
      } finally {
        if (live) setLoading(false);
      }
    })();
    return () => { live = false; membershipRequest.current += 1; workspaceRequest.current += 1; };
  }, [client, userId]);
  useEffect(() => {
    // Invalidate any in-flight request before switching or clearing tenant context.
    workspaceRequest.current += 1;
    setLocations([]); setProducts([]); setMovements([]); setLocationId("");
    if (orgId) void loadWorkspace(orgId);
    return () => { workspaceRequest.current += 1; };
  }, [orgId]);

  const stockByProduct = useMemo(() => {
    const totals = new Map<string, number>();
    if (!locationId) return totals;
    movements.filter(m => m.location_id === locationId).forEach(m => {
      totals.set(m.product_id, (totals.get(m.product_id) ?? 0) + Number(m.quantity_change));
    });
    return totals;
  }, [movements, locationId]);

  async function createOrganization() {
    if (!client || !orgName.trim()) return;
    setBusy(true); setNotice("");
    try {
      const { data, error } = await client.from("organizations").insert({ name: orgName.trim(), retail_type: retailType, created_by: userId }).select("id,name,retail_type").single();
      if (error) setNotice(error.message);
      else { setOrgs(v => [data as Org, ...v]); setOrgId(data.id); setOrgName(""); setNotice("Organisasi dibuat dan akun pembuat otomatis menjadi owner."); }
    } catch (error) {
      setNotice(error instanceof Error ? error.message : "Gagal membuat organisasi. Periksa koneksi lalu coba lagi.");
    } finally {
      setBusy(false);
    }
  }
  async function createLocation() {
    if (!client || !orgId || !locationName.trim()) return;
    setBusy(true);
    try {
      const { data, error } = await client.from("locations").insert({ organization_id: orgId, name: locationName.trim(), address: address.trim() || null }).select("id,name,address").single();
      if (error) setNotice(error.message); else { setLocations(v => [...v, data as Location]); setLocationId(data.id); setLocationName(""); setAddress(""); setNotice("Cabang/lokasi berhasil ditambahkan."); }
    } catch (error) {
      setNotice(error instanceof Error ? error.message : "Gagal menambahkan lokasi. Periksa koneksi lalu coba lagi.");
    } finally {
      setBusy(false);
    }
  }
  async function createProduct() {
    if (!client || !orgId || !productName.trim()) return;
    if (!Number.isFinite(Number(cost)) || Number(cost) < 0 || !Number.isFinite(Number(price)) || Number(price) <= 0) {
      setNotice("Harga pokok harus valid dan tidak negatif; harga jual harus lebih besar dari nol.");
      return;
    }
    setBusy(true);
    try {
      const { data, error } = await client.from("products").insert({ organization_id: orgId, name: productName.trim(), sku: sku.trim() || null, category: category.trim() || null, unit: "pcs", cost_price: Number(cost), selling_price: Number(price) }).select("id,name,sku,category,unit,cost_price,selling_price").single();
      if (error) setNotice(error.message); else { setProducts(v => [data as Product, ...v]); setProductName(""); setSku(""); setCategory(""); setNotice("Produk berhasil disimpan."); }
    } catch (error) {
      setNotice(error instanceof Error ? error.message : "Gagal menyimpan produk.");
    } finally {
      setBusy(false);
    }
  }
  async function recordStock() {
    if (!client || !orgId || !locationId || !stockProduct) return;
    if (!Number.isFinite(Number(quantity)) || !Number.isInteger(Number(quantity)) || Number(quantity) <= 0) {
      setNotice("Jumlah stok untuk unit pcs harus berupa bilangan bulat positif.");
      return;
    }
    setBusy(true);
    try {
      const { error } = await client.from("inventory_movements").insert({ organization_id: orgId, location_id: locationId, product_id: stockProduct, quantity_change: Number(quantity), reason });
      if (error) setNotice(error.message); else { setNotice("Mutasi stok masuk tercatat."); await loadWorkspace(orgId); }
    } catch (error) {
      setNotice(error instanceof Error ? error.message : "Gagal mencatat mutasi stok.");
    } finally {
      setBusy(false);
    }
  }

  const title = mode === "products" ? "Produk & Merchandise" : mode === "inventory" ? "Persediaan & Stok" : mode === "finance" ? "Keuangan" : "Analitik Ritel";
  if (loading) return <p className="text-sm text-slate-500">Memuat workspace operasional…</p>;
  return <section className="space-y-5">
    <header className="panel soft-glow rounded-2xl p-5 sm:p-7">
      <div className="mb-2 inline-flex items-center gap-2 rounded-full bg-blue-50 px-3 py-1 text-[10px] font-semibold text-blue-700"><Building2 size={13}/> RETAIL OPERATIONS</div>
      <h2 className="font-display text-2xl font-bold">{title}</h2>
      <p className="mt-2 text-xs leading-6 text-slate-500">Workspace organisasi dengan akses berdasarkan keanggotaan. Data ini terpisah dari simulator dan dibaca melalui kebijakan RLS database.</p>
    </header>
    <SubscriptionStatus client={client} orgId={orgId} locationCount={locations.length} />
    {notice && <p className="rounded-xl border border-blue-100 bg-blue-50 p-3 text-xs text-blue-800">{notice}</p>}
    <div className="glass rounded-2xl p-4 sm:p-5 space-y-3">
      <label className="block text-xs font-semibold">Organisasi aktif</label>
      {orgs.length > 0 && <select aria-label="Organisasi aktif" className="w-full rounded-xl border border-slate-200 bg-white p-3 text-sm" value={orgId} onChange={e => setOrgId(e.target.value)}><option value="">Pilih organisasi aktif…</option>{orgs.map(o => <option key={o.id} value={o.id}>{o.name}</option>)}</select>}
      <div className="grid gap-2 sm:grid-cols-[1fr_180px_auto]">
        <input className="rounded-xl border border-slate-200 p-3 text-sm" placeholder="Nama organisasi / usaha baru" value={orgName} onChange={e => setOrgName(e.target.value)}/>
        <select className="rounded-xl border border-slate-200 bg-white p-3 text-sm" value={retailType} onChange={e => setRetailType(e.target.value)}><option value="general">Ritel umum</option><option value="grocery">Grocery / minimarket</option><option value="fashion">Fashion</option><option value="electronics">Elektronik</option><option value="fnb">Makanan & minuman</option><option value="online">E-commerce</option></select>
        <button disabled={busy || !orgName.trim()} onClick={() => void createOrganization()} className="rounded-xl bg-blue-600 px-4 py-3 text-xs font-semibold text-white disabled:opacity-40"><Plus size={14} className="inline"/> Buat</button>
      </div>
      {orgs.length === 0 && <p className="text-[11px] text-slate-500">Belum ada organisasi. Buat organisasi terlebih dahulu untuk mulai mencatat data bisnis nyata.</p>}
    </div>
    {orgId && <>
      <div className="grid gap-4 lg:grid-cols-2">
        <div className="glass rounded-2xl p-4 space-y-3">
          <h3 className="flex items-center gap-2 text-sm font-semibold"><MapPin size={16}/> Cabang & lokasi</h3>
          <div className="flex flex-wrap gap-2">{locations.map(l => <button key={l.id} onClick={() => setLocationId(l.id)} className={`rounded-lg border px-3 py-2 text-xs ${locationId === l.id ? "border-blue-500 bg-blue-50" : "border-slate-200 bg-white"}`}>{l.name}</button>)}</div>
          <input className="w-full rounded-xl border border-slate-200 p-3 text-sm" value={locationName} onChange={e => setLocationName(e.target.value)} placeholder="Nama cabang"/>
          <input className="w-full rounded-xl border border-slate-200 p-3 text-sm" value={address} onChange={e => setAddress(e.target.value)} placeholder="Alamat (opsional)"/>
          <button disabled={busy || !locationName.trim()} onClick={() => void createLocation()} className="rounded-xl bg-slate-900 px-4 py-2.5 text-xs font-semibold text-white disabled:opacity-40">Tambah lokasi</button>
        </div>
        <div className="glass rounded-2xl p-4 space-y-3">
          <h3 className="flex items-center gap-2 text-sm font-semibold"><PackagePlus size={16}/> Daftarkan produk</h3>
          <input className="w-full rounded-xl border border-slate-200 p-3 text-sm" value={productName} onChange={e => setProductName(e.target.value)} placeholder="Nama produk"/>
          <div className="grid grid-cols-2 gap-2"><input className="rounded-xl border border-slate-200 p-3 text-sm" value={sku} onChange={e => setSku(e.target.value)} placeholder="SKU"/><input className="rounded-xl border border-slate-200 p-3 text-sm" value={category} onChange={e => setCategory(e.target.value)} placeholder="Kategori"/></div>
          <div className="grid grid-cols-2 gap-2"><input type="number" min="0" className="rounded-xl border border-slate-200 p-3 text-sm" value={cost} onChange={e => setCost(e.target.value)} placeholder="Harga pokok"/><input type="number" min="0" className="rounded-xl border border-slate-200 p-3 text-sm" value={price} onChange={e => setPrice(e.target.value)} placeholder="Harga jual"/></div>
          <button disabled={busy || !productName.trim() || !Number.isFinite(Number(cost)) || Number(cost)<0 || !Number.isFinite(Number(price)) || Number(price)<=0} onClick={() => void createProduct()} className="rounded-xl bg-blue-600 px-4 py-2.5 text-xs font-semibold text-white disabled:opacity-40">Simpan produk</button>
        </div>
      </div>
      <div className="glass rounded-2xl p-4 sm:p-5 space-y-3">
        <h3 className="flex items-center gap-2 text-sm font-semibold"><Boxes size={16}/> Penerimaan stok</h3>
        {locations.length > 0 && <select className="w-full rounded-xl border border-slate-200 bg-white p-3 text-sm" value={locationId} onChange={e => setLocationId(e.target.value)}>{locations.map(l => <option key={l.id} value={l.id}>{l.name}</option>)}</select>}
        <div className="grid gap-2 sm:grid-cols-[1fr_140px_1fr_auto]">
          <select className="rounded-xl border border-slate-200 bg-white p-3 text-sm" value={stockProduct} onChange={e => setStockProduct(e.target.value)}><option value="">Pilih produk</option>{products.map(p => <option key={p.id} value={p.id}>{p.name}</option>)}</select>
          <input type="number" min="1" step="1" inputMode="numeric" className="rounded-xl border border-slate-200 p-3 text-sm" value={quantity} onChange={e => setQuantity(e.target.value)}/>
          <input className="rounded-xl border border-slate-200 p-3 text-sm" value={reason} onChange={e => setReason(e.target.value)} placeholder="Alasan mutasi"/>
          <button disabled={busy || !locationId || !stockProduct || !Number.isFinite(Number(quantity)) || !Number.isInteger(Number(quantity)) || Number(quantity)<=0} onClick={() => void recordStock()} className="rounded-xl bg-slate-900 px-4 py-3 text-xs font-semibold text-white disabled:opacity-40"><RefreshCw size={14} className="inline"/> Catat</button>
        </div>
      </div>
      <div className="glass overflow-hidden rounded-2xl">
        <div className="border-b border-slate-200 p-4"><h3 className="text-sm font-semibold">Katalog & posisi stok</h3></div>
        <div className="overflow-x-auto"><table className="w-full text-left text-xs"><thead className="bg-slate-50 text-slate-500"><tr><th className="p-3">Produk</th><th className="p-3">SKU</th><th className="p-3 text-right">Stok</th><th className="p-3 text-right">Harga pokok</th><th className="p-3 text-right">Harga jual</th></tr></thead><tbody>{products.map(p=><tr key={p.id} className="border-t border-slate-100"><td className="p-3 font-semibold">{p.name}<div className="text-[10px] font-normal text-slate-500">{p.category||"Tanpa kategori"}</div></td><td className="p-3">{p.sku||"—"}</td><td className="p-3 text-right tabular-nums">{stockByProduct.get(p.id)??0} {p.unit}</td><td className="p-3 text-right">{money(Number(p.cost_price))}</td><td className="p-3 text-right">{money(Number(p.selling_price))}</td></tr>)}</tbody></table></div>
        {products.length===0&&<p className="p-6 text-center text-xs text-slate-500">Belum ada produk. Tambahkan produk untuk memulai inventaris.</p>}
      </div>
    </>}
    {orgs.length>0&&<p className="text-[10px] leading-5 text-slate-500">Catatan: modul ini mengelola organisasi, lokasi, katalog produk, dan mutasi stok. POS, pembelian pemasok, CRM, tugas, serta ringkasan keuangan tersedia pada menu terpisah. Payroll dan integrasi akuntansi penuh belum termasuk pada tahap ini.</p>}
  </section>;
}
