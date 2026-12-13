import { useMemo, useState } from "react";
import { Boxes, ChartNoAxesCombined, MapPinned, Package, Store, Users, Wallet, Sparkles } from "lucide-react";

type Props = { title: string; content?: string; keyTerms?: string[]; objectives?: string[] };

type VisualKind = "inventory" | "finance" | "customer" | "merchandise" | "people" | "location" | "operations";

function classify(title: string, content = ""): VisualKind {
  const t = (title + " " + content.slice(0, 5000)).toLowerCase();
  if (/stok|persediaan|supply|logistik|pengadaan|gudang|rantai pasok|forecast/.test(t)) return "inventory";
  if (/harga|keuangan|akuntansi|biaya|modal|laba|ekonomi|cash flow|arus kas|bep/.test(t)) return "finance";
  if (/pelanggan|customer|marketing|pemasaran|promosi|loyalitas|perilaku|crm/.test(t)) return "customer";
  if (/merchandise|assortment|planogram|kategori|display|produk|space management/.test(t)) return "merchandise";
  if (/sdm|pegawai|karyawan|kepemimpinan|organisasi|manajemen tim|layanan/.test(t)) return "people";
  if (/lokasi|layout|tata letak|trade area|site selection|omnichannel/.test(t)) return "location";
  return "operations";
}

const visualConfig: Record<VisualKind, { eyebrow: string; heading: string; description: string; stages: string[]; insight: string; Icon: typeof Store }> = {
  inventory: { eyebrow: "INVENTORY FLOW", heading: "Dari pemasok sampai rak", description: "Ikuti perpindahan barang dan titik kontrol stok dalam operasi toko.", stages: ["Pemasok", "Penerimaan", "Gudang", "Rak toko", "Pelanggan"], insight: "Stok yang akurat mengurangi stockout sekaligus mencegah modal tertahan.", Icon: Boxes },
  finance: { eyebrow: "RETAIL ECONOMICS", heading: "Bagaimana penjualan menjadi laba", description: "Pisahkan pendapatan, harga pokok, biaya operasi, dan hasil bersih.", stages: ["Omzet", "HPP", "Margin kotor", "Biaya toko", "Laba operasi"], insight: "Omzet tinggi belum tentu berarti bisnis sehat jika margin dan biaya tidak terkendali.", Icon: Wallet },
  customer: { eyebrow: "CUSTOMER JOURNEY", heading: "Perjalanan pelanggan", description: "Petakan bagaimana orang mengenal toko, berkunjung, membeli, lalu kembali.", stages: ["Awareness", "Kunjungan", "Konversi", "Pengalaman", "Loyalitas"], insight: "Perbaikan kecil pada konversi dan repeat purchase dapat berdampak besar pada pendapatan.", Icon: Users },
  merchandise: { eyebrow: "CATEGORY & SPACE", heading: "Produk yang tepat di ruang yang tepat", description: "Assortment, visibilitas, ketersediaan, dan produktivitas ruang saling terkait.", stages: ["Pilih kategori", "Susun SKU", "Planogram", "Display", "Evaluasi"], insight: "Ruang rak adalah aset terbatas: ukur penjualan dan margin per ruang, bukan hanya jumlah SKU.", Icon: Package },
  people: { eyebrow: "PEOPLE OPERATIONS", heading: "Tim yang membuat toko berjalan", description: "Hubungkan kebutuhan tenaga kerja, jadwal, kompetensi, dan kualitas layanan.", stages: ["Rekrut", "Onboarding", "Jadwal", "Layanan", "Evaluasi"], insight: "Penjadwalan harus mengikuti pola kunjungan agar layanan terjaga tanpa membebani biaya tenaga kerja.", Icon: Users },
  location: { eyebrow: "STORE & TRADE AREA", heading: "Lokasi dan alur ruang toko", description: "Nilai area tangkapan, akses, visibilitas, kompetisi, serta alur pengunjung.", stages: ["Trade area", "Akses", "Zonasi", "Layout", "Konversi"], insight: "Lokasi bagus harus cocok dengan target pelanggan, daya beli, akses, dan biaya sewa.", Icon: MapPinned },
  operations: { eyebrow: "RETAIL OPERATING MODEL", heading: "Siklus keputusan operasional", description: "Gunakan data untuk merencanakan, menjalankan, mengukur, dan memperbaiki proses.", stages: ["Amati", "Analisis", "Rencanakan", "Jalankan", "Evaluasi"], insight: "Standarkan proses dan indikator agar keputusan dapat diulang serta dibandingkan.", Icon: ChartNoAxesCombined }
};

const money = (value: number) => new Intl.NumberFormat("id-ID", { style: "currency", currency: "IDR", maximumFractionDigits: 0 }).format(value);

export default function ChapterVisualExperience({ title, content = "", keyTerms = [], objectives = [] }: Props) {
  const kind = classify(title, content);
  const config = visualConfig[kind];
  const [dailyDemand, setDailyDemand] = useState(18);
  const [leadTime, setLeadTime] = useState(4);
  const [safetyStock, setSafetyStock] = useState(24);
  const [visitors, setVisitors] = useState(800);
  const [conversion, setConversion] = useState(6);
  const [basket, setBasket] = useState(65000);
  const [cost, setCost] = useState(42000);
  const [price, setPrice] = useState(65000);
  const [discount, setDiscount] = useState(5);
  const reorderPoint = dailyDemand * leadTime + safetyStock;
  const netPrice = price * (1 - discount / 100);
  const grossMargin = netPrice > 0 ? ((netPrice - cost) / netPrice) * 100 : 0;
  const projectedSales = visitors * conversion / 100 * basket;
  const terms = useMemo(() => keyTerms.filter(Boolean).slice(0, 4), [keyTerms]);
  const contentStages = useMemo(() => {
    const headings = content.split(/\r?\n/)
      .map(line => line.trim())
      .filter(line => /^#{1,3}\s+/.test(line))
      .map(line => line.replace(/^#{1,3}\s+/, "").replace(/[*_`]/g, "").trim())
      .filter(line => line.length >= 4 && line.length <= 42)
      .slice(0, 5);
    return headings.length >= 3 ? headings : [];
  }, [content]);
  const diagramStages = contentStages.length >= 3 ? contentStages : config.stages;

  return (
    <section className="my-5 overflow-hidden rounded-3xl border border-slate-200 bg-white shadow-sm">
      <div className="bg-gradient-to-br from-slate-950 via-indigo-950 to-slate-900 p-4 text-white sm:p-6">
        <div className="flex items-center justify-between gap-3">
          <div className="inline-flex items-center gap-2 rounded-full border border-cyan-300/25 bg-cyan-300/10 px-3 py-1 text-[10px] font-bold tracking-[.16em] text-cyan-200"><Sparkles size={12}/> VISUAL LEARNING STUDIO</div>
          <config.Icon className="text-cyan-200" size={22}/>
        </div>
        <h3 className="mt-3 text-lg font-bold tracking-tight sm:text-xl">{config.heading}</h3>
        <p className="mt-1 max-w-2xl text-xs leading-6 text-slate-300">{config.description}</p>
        <div className="mt-5 rounded-2xl border border-white/10 bg-white/5 p-3 sm:p-4">
          <div className="mb-3 flex items-center justify-between gap-2"><span className="text-[9px] font-bold tracking-[.18em] text-cyan-200">{config.eyebrow}</span><span className="text-[9px] text-slate-400">Ilustrasi konsep untuk bab ini</span></div>
          <svg viewBox="0 0 760 230" role="img" aria-label={config.heading + " untuk " + title} className="w-full">
            <defs>
              <linearGradient id="orbitra-visual-line" x1="0" x2="1"><stop stopColor="#22d3ee"/><stop offset="1" stopColor="#a78bfa"/></linearGradient>
              <filter id="orbitra-visual-glow"><feGaussianBlur stdDeviation="5" result="blur"/><feMerge><feMergeNode in="blur"/><feMergeNode in="SourceGraphic"/></feMerge></filter>
            </defs>
            <path d="M42 105 H718" stroke="#64748b" strokeOpacity=".55" strokeWidth="3" strokeDasharray="5 8"/>
            <path d="M42 105 H718" stroke="url(#orbitra-visual-line)" strokeWidth="3" filter="url(#orbitra-visual-glow)"/>
            {diagramStages.map((stage, index) => {
              const x = 48 + index * 166;
              return <g key={stage}>
                <circle cx={x + 43} cy="105" r="31" fill={index === diagramStages.length - 1 ? "#164e63" : "#1e293b"} stroke={index === diagramStages.length - 1 ? "#67e8f9" : "#818cf8"} strokeWidth="2"/>
                <text x={x + 43} y="111" textAnchor="middle" fontSize="17" fontWeight="700" fill="#e0f2fe">{index + 1}</text>
                <text x={x + 43} y="160" textAnchor="middle" fontSize="12" fontWeight="600" fill="#f8fafc">{stage}</text>
                <text x={x + 43} y="180" textAnchor="middle" fontSize="9" fill="#a5b4fc">{index === 0 ? "INPUT" : index === diagramStages.length - 1 ? "OUTCOME" : "PROCESS"}</text>
              </g>;
            })}
            <text x="42" y="27" fill="#a5f3fc" fontSize="10" letterSpacing="2">ORBITRA · {title.toUpperCase().slice(0, 56)}</text>
            <text x="42" y="215" fill="#cbd5e1" fontSize="10">{config.insight}</text>
          </svg>
        </div>
        <div className="mt-3 flex flex-wrap gap-2">
          {terms.map((term) => <span key={term} className="rounded-full border border-white/10 bg-white/10 px-2.5 py-1 text-[10px] text-slate-200">{term}</span>)}
        </div>
      </div>

      <div className="grid gap-4 p-4 sm:grid-cols-2 sm:p-5">
        <div className="rounded-2xl border border-slate-200 bg-slate-50 p-4">
          <div className="text-[9px] font-bold tracking-[.16em] text-indigo-600">COBA SENDIRI</div>
          <h4 className="mt-1 text-sm font-bold text-slate-900">Mini lab: {kind === "inventory" ? "Reorder point" : kind === "finance" ? "Margin setelah diskon" : kind === "customer" ? "Potensi omzet" : "Variabel keputusan"}</h4>
          {kind === "inventory" ? <>
            <Range label="Permintaan per hari" value={dailyDemand} min={0} max={100} onChange={setDailyDemand}/>
            <Range label="Lead time (hari)" value={leadTime} min={0} max={30} onChange={setLeadTime}/>
            <Range label="Safety stock (unit)" value={safetyStock} min={0} max={300} onChange={setSafetyStock}/>
            <Result label="Titik pemesanan kembali" value={reorderPoint + " unit"} note="Permintaan harian × lead time + safety stock."/>
          </> : kind === "finance" || kind === "merchandise" ? <>
            <NumberField label="HPP / biaya unit" value={cost} onChange={setCost}/>
            <NumberField label="Harga jual" value={price} onChange={setPrice}/>
            <Range label="Diskon" value={discount} min={0} max={70} onChange={setDiscount} suffix="%"/>
            <Result label="Harga neto" value={money(netPrice)} note={"Margin kotor indikatif: " + grossMargin.toFixed(1) + "% (sebelum biaya operasi)."}/>
          </> : <>
            <Range label="Pengunjung" value={visitors} min={0} max={5000} onChange={setVisitors}/>
            <Range label="Konversi" value={conversion} min={0} max={100} onChange={setConversion} suffix="%"/>
            <NumberField label="Rata-rata nilai keranjang" value={basket} onChange={setBasket}/>
            <Result label="Omzet skenario" value={money(projectedSales)} note="Pengunjung × konversi × rata-rata nilai keranjang."/>
          </>}
        </div>
        <div className="flex flex-col justify-between rounded-2xl border border-cyan-100 bg-cyan-50/70 p-4">
          <div><div className="text-[9px] font-bold tracking-[.16em] text-cyan-800">PENERAPAN BAB</div><h4 className="mt-1 text-sm font-bold text-slate-900">Hubungkan teori ke keputusan toko</h4>
            <p className="mt-2 text-xs leading-6 text-slate-700">{config.insight}</p>
            {objectives.length > 0 && <div className="mt-3"><p className="text-[10px] font-bold text-slate-700">Setelah mempelajari bab ini</p><ul className="mt-2 space-y-2">{objectives.slice(0, 3).map((objective, i) => <li key={i} className="flex gap-2 text-[11px] leading-5 text-slate-600"><span className="mt-1 h-1.5 w-1.5 shrink-0 rounded-full bg-cyan-600"/>{objective}</li>)}</ul></div>}
          </div>
          <div className="mt-4 rounded-xl border border-cyan-200 bg-white/80 p-3 text-[10px] leading-5 text-slate-500">Angka mini lab adalah asumsi latihan yang dapat diubah. Hasilnya bukan data aktual, rekomendasi bisnis, atau pengganti validasi lapangan.</div>
        </div>
      </div>
    </section>
  );
}

function Range({ label, value, min, max, onChange, suffix = "" }: { label: string; value: number; min: number; max: number; onChange: (value: number) => void; suffix?: string }) {
  return <label className="mt-3 block text-[10px] font-medium text-slate-600">{label}<div className="mt-1 flex items-center gap-3"><input type="range" min={min} max={max} value={value} onChange={(event) => onChange(Number(event.target.value))} className="min-w-0 flex-1 accent-cyan-700"/><span className="w-16 text-right text-xs font-bold tabular-nums text-slate-900">{value.toLocaleString("id-ID")}{suffix}</span></div></label>;
}

function NumberField({ label, value, onChange }: { label: string; value: number; onChange: (value: number) => void }) {
  return <label className="mt-3 block text-[10px] font-medium text-slate-600">{label}<input type="number" min="0" value={value} onChange={(event) => onChange(Math.max(0, Number(event.target.value) || 0))} className="mt-1 w-full rounded-xl border border-slate-200 bg-white px-3 py-2 text-xs text-slate-900 outline-none focus:border-cyan-500"/></label>;
}

function Result({ label, value, note }: { label: string; value: string; note: string }) {
  return <div className="mt-4 rounded-xl bg-slate-950 p-3 text-white"><div className="text-[9px] font-bold tracking-[.15em] text-cyan-300">{label}</div><div className="mt-1 text-xl font-bold tabular-nums">{value}</div><p className="mt-1 text-[10px] leading-5 text-slate-300">{note}</p></div>;
}
