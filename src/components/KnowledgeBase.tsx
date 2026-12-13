import { useEffect, useState } from "react";
import type { SupabaseClient } from "@supabase/supabase-js";
import { BookOpen, Search } from "lucide-react";

type Topic = { id: string; name: string; description: string };
type Domain = { id: string; slug: string; name: string; description: string; sort_order: number; retail_knowledge_topics: Topic[] };

export default function KnowledgeBase({ client }: { client: SupabaseClient | null }) {
  const [domains, setDomains] = useState<Domain[]>([]);
  const [query, setQuery] = useState("");
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");

  useEffect(() => {
    let active = true;
    async function load() {
      if (!client) { setError("Koneksi database belum dikonfigurasi."); setLoading(false); return; }
      const { data, error: requestError } = await client
        .from("retail_knowledge_domains")
        .select("id,slug,name,description,sort_order,retail_knowledge_topics(id,name,description)")
        .order("sort_order");
      if (!active) return;
      if (requestError) setError("Belum dapat memuat katalog pengetahuan. Periksa koneksi database.");
      else setDomains((data ?? []) as Domain[]);
      setLoading(false);
    }
    void load();
    return () => { active = false; };
  }, [client]);

  const normalized = query.trim().toLowerCase();
  const filtered = domains.map(domain => ({
    ...domain,
    retail_knowledge_topics: (domain.retail_knowledge_topics ?? []).filter(topic =>
      !normalized || domain.name.toLowerCase().includes(normalized) || topic.name.toLowerCase().includes(normalized) || topic.description.toLowerCase().includes(normalized)
    )
  })).filter(domain => !normalized || domain.name.toLowerCase().includes(normalized) || domain.retail_knowledge_topics.length > 0);

  const topicCount = domains.reduce((sum, domain) => sum + (domain.retail_knowledge_topics?.length ?? 0), 0);

  return <section className="space-y-5">
    <div className="panel soft-glow rounded-2xl p-5 sm:p-7">
      <div className="mb-2 inline-flex items-center gap-2 rounded-full border border-blue-100 bg-blue-50 px-3 py-1 text-[10px] font-semibold text-blue-700"><BookOpen size={13}/> RETAIL KNOWLEDGE INTELLIGENCE</div>
      <h2 className="font-display text-2xl font-bold">Pusat Pengetahuan Ritel</h2>
      <p className="mt-2 max-w-3xl text-xs leading-6 text-slate-500 sm:text-sm">Katalog lintas industri untuk seluruh jenis dan skala bisnis ritel. Katalog topik adalah peta cakupan, bukan klaim bahwa seluruh materi sudah tersedia atau terverifikasi.</p>
      <div className="mt-5 grid grid-cols-2 gap-3 sm:grid-cols-3">
        <div className="glass rounded-xl p-4"><div className="text-[10px] text-slate-500">Domain pengetahuan</div><div className="mt-1 font-display text-2xl font-bold">{domains.length || "—"}</div></div>
        <div className="glass rounded-xl p-4"><div className="text-[10px] text-slate-500">Topik terpetakan</div><div className="mt-1 font-display text-2xl font-bold">{topicCount || "—"}</div></div>
        <div className="glass col-span-2 rounded-xl p-4 sm:col-span-1"><div className="text-[10px] text-slate-500">Dokumen terverifikasi</div><div className="mt-1 font-display text-2xl font-bold">0</div></div>
      </div>
    </div>
    <div className="relative"><Search size={16} className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400"/><input value={query} onChange={event => setQuery(event.target.value)} placeholder="Cari domain atau topik ritel..." className="w-full rounded-xl border border-slate-200 bg-white py-3 pl-10 pr-4 text-sm outline-none focus:border-blue-400"/></div>
    {loading && <p className="text-sm text-slate-500">Memuat katalog pengetahuan…</p>}
    {error && <p className="rounded-xl border border-amber-200 bg-amber-50 p-3 text-xs text-amber-800">{error}</p>}
    {!loading && !error && <div className="grid gap-3 lg:grid-cols-2">
      {filtered.map(domain => <article key={domain.id} className="glass rounded-xl p-4">
        <h3 className="font-display text-sm font-bold">{domain.name}</h3>
        <p className="mt-1 text-xs leading-5 text-slate-500">{domain.description}</p>
        <div className="mt-3 flex flex-wrap gap-2">{domain.retail_knowledge_topics.map(topic => <span key={topic.id} title={topic.description} className="rounded-lg border border-slate-200 bg-white px-2.5 py-1.5 text-[10px] text-slate-600">{topic.name}</span>)}</div>
      </article>)}
      {filtered.length === 0 && <p className="py-8 text-center text-sm text-slate-500 lg:col-span-2">Topik tidak ditemukan.</p>}
    </div>}
    <p className="text-[10px] leading-5 text-slate-500">Status saat ini: 17 domain dan 102 topik sudah tersimpan di database. Konten, sumber, tanggal publikasi, lisensi, dan verifikasi harus diisi sebelum pengetahuan dipublikasikan.</p>
  </section>;
}
