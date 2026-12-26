import { useEffect, useState } from "react";
import type { SupabaseClient } from "@supabase/supabase-js";

type Entitlement = {
  plan_code: string;
  plan_name: string;
  status: string;
  current_period_end: string | null;
  max_locations: number | null;
  features: Record<string, boolean>;
};

const premiumLabels: Record<string, string> = {
  advanced_analytics: "Analitik lanjutan",
  ai_workspace: "AI Workspace",
  simulator_3d: "Simulator 3D",
  multi_location: "Multi-cabang",
  customer_marketing: "Customer & marketing",
  team_advanced: "Manajemen tim lanjutan"
};

export default function SubscriptionStatus({
  client,
  orgId,
  locationCount
}: {
  client: SupabaseClient | null;
  orgId: string;
  locationCount: number;
}) {
  const [entitlement, setEntitlement] = useState<Entitlement | null>(null);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState("");

  useEffect(() => {
    let active = true;
    setEntitlement(null);
    setError("");
    if (!client || !orgId) {
      setLoading(false);
      return () => { active = false; };
    }
    setLoading(true);
    void (async () => {
      try {
        const { data, error: queryError } = await client
          .from("retail_organization_entitlements")
          .select("plan_code,plan_name,status,current_period_end,max_locations,features")
          .eq("organization_id", orgId)
          .maybeSingle();
        if (!active) return;
        if (queryError) setError("Status paket belum dapat dimuat.");
        else setEntitlement(data as Entitlement | null);
      } catch {
        if (active) setError("Koneksi status paket gagal.");
      } finally {
        if (active) setLoading(false);
      }
    })();
    return () => { active = false; };
  }, [client, orgId]);

  if (!orgId) return null;
  if (loading) return <div className="rounded-xl border border-slate-200 bg-white px-3 py-2 text-[10px] text-slate-500">Memuat paket organisasi…</div>;
  if (error || !entitlement) return <div role="status" className="rounded-xl border border-amber-100 bg-amber-50 px-3 py-2 text-[10px] text-amber-800">{error || "Paket Free belum tersedia untuk organisasi ini."}</div>;

  const periodEnd = entitlement.current_period_end ? Date.parse(entitlement.current_period_end) : null;
  const isEntitlementActive =
    ["active", "trialing"].includes(entitlement.status.toLowerCase()) &&
    (periodEnd === null || (Number.isFinite(periodEnd) && periodEnd > Date.now()));
  const locationLimit = entitlement.max_locations == null
    ? "tanpa batas"
    : `${locationCount}/${entitlement.max_locations} cabang`;
  const locked = Object.entries(premiumLabels)
    .filter(([feature]) => !isEntitlementActive || entitlement.features?.[feature] !== true)
    .map(([, label]) => label);
  const statusTone = isEntitlementActive
    ? "bg-emerald-50 text-emerald-700"
    : "bg-amber-50 text-amber-800";

  return (
    <section className="rounded-xl border border-slate-200 bg-white px-3 py-3" aria-label="Status langganan organisasi">
      <div className="flex flex-wrap items-center justify-between gap-2">
        <div>
          <p className="text-[9px] font-bold uppercase tracking-[.14em] text-slate-400">Paket organisasi</p>
          <p className="mt-0.5 text-xs font-semibold text-slate-800">{entitlement.plan_name}</p>
        </div>
        <span className={`rounded-full px-2 py-1 text-[9px] font-semibold ${statusTone}`} aria-label={isEntitlementActive ? "Langganan aktif" : "Langganan tidak aktif"}>{entitlement.status}</span>
        <span className="text-[10px] text-slate-600">{locationLimit}</span>
      </div>
      {!isEntitlementActive && <p role="status" className="mt-2 text-[10px] leading-5 text-amber-800">Langganan tidak aktif atau telah berakhir; fitur paket lanjutan ditandai terkunci.</p>}
      {locked.length > 0 && <p className="mt-2 text-[10px] leading-5 text-slate-500">Fitur paket lanjutan: {locked.join(" · ")}. Hubungi administrator untuk perubahan paket.</p>}
      {entitlement.current_period_end && <p className="mt-1 text-[9px] text-slate-400">Periode berakhir {new Date(entitlement.current_period_end).toLocaleDateString("id-ID")}</p>}
    </section>
  );
}
