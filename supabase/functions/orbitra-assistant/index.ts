import "jsr:@supabase/functions-js/edge-runtime.d.ts";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type, x-supabase-api-version",
  "Access-Control-Max-Age": "86400",
  "Vary": "Origin",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};
const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), { status, headers: { ...corsHeaders, "Content-Type": "application/json" } });

const SYSTEM_INSTRUCTION = `Kamu adalah ORBITRA Assistant, asisten pengetahuan dan bisnis ritel berbahasa Indonesia. Berikan jawaban praktis, terstruktur, hitungan transparan, dan bedakan fakta, asumsi, serta rekomendasi. Jangan mengarang sumber, data pasar, peraturan, atau isi kurikulum. Jika informasi tidak tersedia, katakan demikian. Jangan melakukan transaksi nyata atau mengklaim telah mengubah data. Untuk keputusan keuangan/bisnis, jelaskan risiko dan minta verifikasi manusia.`;

Deno.serve(async (req: Request) => {
  if (req.method === "OPTIONS") return new Response(null, { status: 204, headers: corsHeaders });
  if (req.method !== "POST") return json({ error: "Method not allowed" }, 405);

  const auth = req.headers.get("Authorization") ?? "";
  const token = auth.replace(/^Bearer\s+/i, "");
  if (!token || token === auth) return json({ error: "Sesi login diperlukan." }, 401);

  const publishableKeys = Deno.env.get("SUPABASE_PUBLISHABLE_KEYS");
  const legacyAnon = Deno.env.get("SUPABASE_ANON_KEY");
  let publishableKey = legacyAnon ?? "";
  if (publishableKeys) {
    try { publishableKey = JSON.parse(publishableKeys).default ?? publishableKey; } catch { /* use legacy key */ }
  }
  const supabaseUrl = Deno.env.get("SUPABASE_URL");
  if (!publishableKey || !supabaseUrl) return json({ error: "Konfigurasi autentikasi Supabase belum tersedia." }, 503);

  const { createClient } = await import("npm:@supabase/supabase-js@2");
  const authClient = createClient(supabaseUrl, publishableKey, {
    global: { headers: { Authorization: `Bearer ${token}` } },
    auth: { persistSession: false, autoRefreshToken: false },
  });
  const { data: userData, error: userError } = await authClient.auth.getUser(token);
  if (userError || !userData.user) return json({ error: "Sesi login tidak valid atau sudah kedaluwarsa." }, 401);

  const apiKey = Deno.env.get("GEMINI_API_KEY");
  if (!apiKey) return json({ error: "GEMINI_API_KEY belum dipasang di Supabase Edge Function Secrets." }, 503);

  let body: { messages?: { role: string; content: string }[] };
  try { body = await req.json(); } catch { return json({ error: "Format permintaan tidak valid." }, 400); }
  const messages = Array.isArray(body.messages) ? body.messages.slice(-12) : [];
  const validMessages = messages.filter((m) =>
    (m.role === "user" || m.role === "assistant") &&
    typeof m.content === "string" && m.content.trim().length > 0 && m.content.length <= 6000
  );
  if (!validMessages.length || validMessages[validMessages.length - 1].role !== "user") {
    return json({ error: "Pesan pengguna kosong atau tidak valid." }, 400);
  }

  const model = Deno.env.get("GEMINI_MODEL") ?? "gemini-3.8-flash";
  let response: Response;
  try {
    response = await fetch(`https://generativelanguage.googleapis.com/v1beta/models/${encodeURIComponent(model)}:generateContent`, {
      method: "POST",
      headers: { "x-goog-api-key": apiKey, "Content-Type": "application/json" },
      body: JSON.stringify({
        systemInstruction: { parts: [{ text: SYSTEM_INSTRUCTION }] },
        contents: validMessages.map((m) => ({
          role: m.role === "assistant" ? "model" : "user",
          parts: [{ text: m.content }],
        })),
        generationConfig: { maxOutputTokens: 1400, temperature: 0.5 },
      }),
      signal: AbortSignal.timeout(55000),
    });
  } catch (error) {
    return json({ error: error instanceof Error && error.name === "TimeoutError" ? "Gemini melewati batas waktu. Coba lagi." : "Tidak dapat menghubungi layanan Gemini." }, 502);
  }

  const payload = await response.json().catch(() => ({}));
  if (!response.ok) {
    const message = typeof payload?.error?.message === "string" ? payload.error.message : "Gemini gagal memproses permintaan.";
    return json({ error: message, provider: "Gemini" }, response.status === 429 ? 429 : 502);
  }
  const reply = (payload?.candidates?.[0]?.content?.parts ?? [])
    .filter((part: { text?: unknown }) => typeof part.text === "string")
    .map((part: { text: string }) => part.text)
    .join("\n").trim();
  if (!reply) {
    const reason = payload?.promptFeedback?.blockReason;
    return json({ error: reason ? `Permintaan tidak dapat diproses oleh filter keamanan Gemini (${reason}).` : "Gemini tidak menghasilkan teks jawaban." }, 502);
  }
  return json({ reply, model, provider: "Gemini" });
});
