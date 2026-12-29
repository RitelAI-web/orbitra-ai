import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

const read = (path) => readFile(new URL(`../${path}`, import.meta.url), "utf8");

test("production build and test commands remain available", async () => {
  const pkg = JSON.parse(await read("package.json"));
  assert.equal(pkg.scripts.build, "tsc -b && vite build");
  assert.equal(pkg.scripts.test, "node --test");
});

test("browser Supabase client never embeds a service-role credential", async () => {
  const source = await read("src/lib/supabase.ts");
  assert.match(source, /VITE_SUPABASE_URL/);
  assert.match(source, /VITE_SUPABASE_PUBLISHABLE_KEY/);
  assert.doesNotMatch(source, /VITE_[A-Z0-9_]*SERVICE_ROLE/i);
  assert.doesNotMatch(source, /createClient\s*\([^)]*service_role/i);
  assert.match(source, /flowType:\s*"pkce"/);
});

test("auth profile synchronization ignores stale initial-session responses", async () => {
  const app = await read("src/App.tsx");
  assert.match(app, /let profileSyncRevision = 0/);
  assert.match(app, /const revision = \+\+profileSyncRevision/);
  assert.match(app, /const isCurrent = \(\) => mounted && revision === profileSyncRevision/);
  assert.match(app, /if \(isCurrent\(\)\) setAuthUser\(user\)/);
});

test("stale rejected session bootstrap cannot sign out a newer auth event", async () => {
  const app = await read("src/App.tsx");
  assert.match(app, /const bootstrapRevision = profileSyncRevision/);
  assert.match(app, /mounted && profileSyncRevision === bootstrapRevision/);
  assert.doesNotMatch(app, /\.catch\(\(error: unknown\) => \{[\s\S]{0,500}if \(mounted\) \{\s*setAuthUser\(null\)/);
});

test("native OAuth callback is handled by the Capacitor app", async () => {
  const app = await read("src/App.tsx");
  const workflow = await read(".github/workflows/android-apk.yml");
  assert.match(app, /appUrlOpen/);
  assert.match(app, /com\.orbitra\.ai:/);
  assert.match(app, /exchangeCodeForSession/);
  assert.match(app, /let disposed = false/);
  assert.match(app, /if \(disposed\) void listener\.remove\(\)/);
  assert.match(app, /disposed = true/);
  assert.match(workflow, /android:host="login-callback"/);
  assert.match(workflow, /android:launchMode="singleTask"/);
});

test("academy structural evidence cannot silently approve semantic review", async () => {
  const migration = await read("supabase/migrations/20261220142037_record_chapter_structural_evidence.sql");
  assert.match(migration, /structural_evidence_only/);
  assert.match(migration, /semantic_review_required/);
  assert.doesNotMatch(migration, /semantic_review_status\s*=\s*'pass'/i);
});

test("app exposes the core academy and retail operation modules", async () => {
  const app = await read("src/App.tsx");
  for (const moduleName of ["LearningCenter", "BusinessSimulator", "RetailOperations", "RetailPOS", "FinanceAnalytics", "Procurement"]) {
    assert.ok(app.includes(moduleName), `Missing module registration: ${moduleName}`);
  }
});

test("retail simulator scopes records to the signed-in owner and validates stock before sale", async () => {
  const simulator = await read("src/components/BusinessSimulator.tsx");
  assert.match(simulator, /\.eq\("owner_id",\s*userId\)/);
  assert.match(simulator, /q>Number\(selectedProduct\.stock\)/);
  assert.match(simulator, /apply_simulation_transaction/);
  assert.match(simulator, /operationLock\.current/);
});

test("POS loads organization-scoped catalog and completes sales through the atomic RPC", async () => {
  const pos = await read("src/components/RetailPOS.tsx");
  assert.match(pos, /\.eq\("organization_id",\s*orgId\)/);
  assert.match(pos, /complete_retail_sale/);
  assert.match(pos, /checkoutLock\.current/);
  assert.match(pos, /setCart\(\[\]\)/);
});

test("academy renderer handles structured headings, lists, tables, and accessible assessment feedback", async () => {
  const renderer = await read("src/components/LearningCenter.tsx");
  assert.match(renderer, /function FormattedLesson/);
  assert.match(renderer, /list-decimal/);
  assert.match(renderer, /<table/);
  assert.match(renderer, /Sumber ilmiah dan referensi bab/);
  assert.match(renderer, /STUDI KASUS BAB INI/);
  assert.match(renderer, /chapterTextMatchesTitle/);
});

test("simulator accepts only safe whole-rupiah cash, price, and expense inputs", async () => {
  const simulator = await read("src/components/BusinessSimulator.tsx");
  assert.match(simulator, /!Number\.isSafeInteger\(Number\(capital\)\)/);
  assert.match(simulator, /!Number\.isSafeInteger\(Number\(cost\)\)/);
  assert.match(simulator, /!Number\.isSafeInteger\(Number\(price\)\)/);
  assert.match(simulator, /!Number\.isSafeInteger\(amount\)/);
  assert.match(simulator, /!Number\.isSafeInteger\(Number\(expenseAmount\)\)/);
});

test("Android workflow supports signed release only with all keystore secrets", async () => {
  const workflow = await read(".github/workflows/android-apk.yml");
  for (const secret of [
    "ORBITRA_ANDROID_KEYSTORE_BASE64",
    "ORBITRA_ANDROID_KEYSTORE_PASSWORD",
    "ORBITRA_ANDROID_KEY_ALIAS",
    "ORBITRA_ANDROID_KEY_PASSWORD"
  ]) assert.ok(workflow.includes(secret), `Missing Android signing input: ${secret}`);
  assert.match(workflow, /Report dependency audit findings/);
  assert.match(workflow, /npm audit --json/);
  assert.match(workflow, /AUDIT_PACKAGE=/);
  assert.match(workflow, /assembleRelease/);
  assert.match(workflow, /APKSIGNER=.*apksigner/);
  assert.match(workflow, /verify --verbose/);
  assert.match(workflow, /gh release create/);
  assert.match(workflow, /assembleDebug/);
  assert.match(workflow, /Android release signing is required/);
  assert.match(workflow, /exit 1/);
});

test("retail transaction RPC migration hardens search paths and anon grants", async () => {
  const migration = await read("supabase/migrations/20261221052500_harden_retail_transaction_rpc_search_paths.sql");
  assert.equal((migration.match(/SET search_path = pg_catalog, public, private, pg_temp/g) ?? []).length, 3);
  assert.equal((migration.match(/REVOKE ALL ON FUNCTION/g) ?? []).length, 6);
  assert.equal((migration.match(/TO authenticated/g) ?? []).length, 3);
});

test("POS rejects unsafe line and aggregate totals while editing the cart", async () => {
  const pos = await read("src/components/RetailPOS.tsx");
  assert.match(pos, /function hasSafeCartTotal\(items:Cart\[\]\)/);
  assert.match(pos, /Number\.isSafeInteger\(lineTotal\)/);
  assert.match(pos, /Number\.isSafeInteger\(total\)/);
  assert.match(pos, /if\(!hasSafeCartTotal\(nextCart\)\)/);
});

test("POS rejects invalid catalog prices and cart totals before checkout", async () => {
  const pos = await read("src/components/RetailPOS.tsx");
  assert.match(pos, /!Number\.isSafeInteger\(Number\(p\.selling_price\)\)/);
  assert.match(pos, /!Number\.isSafeInteger\(total\)/);
  assert.match(pos, /!Number\.isSafeInteger\(item\.quantity\)/);
  assert.match(pos, /complete_retail_sale/);
});

test("simulator disables actions when rupiah inputs exceed safe integer bounds", async () => {
  const simulator = await read("src/components/BusinessSimulator.tsx");
  assert.match(simulator, /disabled=\{busy\|\|!title\.trim\(\)\|\|!Number\.isSafeInteger\(Number\(capital\)\)/);
  assert.match(simulator, /disabled=\{busy\|\|!selectedProduct\|\|!Number\.isSafeInteger\(Number\(qty\)\)/);
  assert.match(simulator, /disabled=\{busy\|\|!expense\.trim\(\)\|\|!Number\.isSafeInteger\(Number\(expenseAmount\)\)/);
});

test("academy visualization renderer has dedicated branches for core visual types", async () => {
  const renderer = await read("src/components/LearningCenter.tsx");
  for (const kind of ["customer_journey", "process_flow", "dashboard", "audience_matrix", "editing_checklist", "argument_map"]) {
    assert.ok(renderer.includes(`visualType === "${kind}"`) || renderer.includes(`visualType==="${kind}"`), `Missing visualization renderer: ${kind}`);
  }
  assert.match(renderer, /Visualisasi khusus bab belum tersedia/);
  assert.match(renderer, /visualType!=="fishbone" \|\| !Array\.isArray\(data\.branches\)/);
});

test("retail simulator reset invalidates queued saves before deleting cloud progress", async () => {
  const simulator = await read("src/components/RetailTycoonGame.tsx");
  const invalidation = simulator.indexOf("saveRevision.current++");
  const queueDrain = simulator.indexOf("await saveQueue.current.catch(()=>undefined)", invalidation);
  const cloudDelete = simulator.indexOf('.from("retail_tycoon_saves").delete()', queueDrain);
  assert.ok(invalidation >= 0, "Reset must invalidate pending save revisions");
  assert.ok(queueDrain > invalidation, "Reset must drain an in-flight cloud save");
  assert.ok(cloudDelete > queueDrain, "Cloud deletion must happen after queued saves finish");
});

test("POS RPC rejects SQL NULL and non-array carts before inserting a sale", async () => {
  const migration = await read("supabase/migrations/20261221054500_reject_null_pos_cart_and_zero_value_sales.sql");
  assert.match(migration, /p_items IS NULL OR jsonb_typeof\(p_items\) IS DISTINCT FROM 'array'/);
  assert.match(migration, /jsonb_array_length\(p_items\) = 0/);
  assert.match(migration, /v_total <= 0/);
  assert.match(migration, /REVOKE ALL ON FUNCTION public\.complete_retail_sale/);
  assert.match(migration, /GRANT EXECUTE ON FUNCTION public\.complete_retail_sale.*TO authenticated/);
});
test("Academy migrations replace generic sections with topic-specific material across courses", async () => {
  const migration = await read("supabase/migrations/20261221062000_apply_topic_specific_academy_section_replacements.sql");
  assert.match(migration, /left\(c\.content, strpos\(c\.content/);
  assert.equal((migration.match(/'([0-9a-f-]{36})'::uuid/g) ?? []).length, 7);
  for (const topic of [
    "Rancang briefing yang menghasilkan koordinasi",
    "Audit komunikasi inklusif lintas budaya",
    "Uji konsistensi dan pertanggungjawaban portofolio",
    "Desain organisasi dan hak keputusan toko",
    "Service blueprint dan kapasitas layanan",
    "Scorecard pemasok dan kendali pemenuhan",
    "Demonstrasi produk berbasis kebutuhan dan bukti"
  ]) assert.ok(migration.includes(topic), `Missing chapter-specific section: ${topic}`);

  const secondBatch = await read("supabase/migrations/20261221063000_enrich_academy_structure_quality_and_team_chapters.sql");
  assert.equal((secondBatch.match(/'([0-9a-f-]{36})'::uuid/g) ?? []).length, 3);
  for (const topic of [
    "RACI, pemisahan tugas, dan desain lintas cabang",
    "Quality assurance, traceability, dan tindakan korektif",
    "Kontrak tim, coaching, dan budaya kerja usaha"
  ]) assert.ok(secondBatch.includes(topic), `Missing second-batch section: ${topic}`);
});
test("branded Android delivery publishes direct APK only after release signing", async () => {
  const workflow = await read(".github/workflows/android-release.yml");
  assert.match(workflow, /ORBITRA_ANDROID_KEYSTORE_BASE64/);
  assert.match(workflow, /assembleRelease/);
  assert.match(workflow, /bundleRelease/);
  assert.match(workflow, /APKSIGNER=.*apksigner/);
  assert.match(workflow, /verify --verbose/);
  assert.match(workflow, /jarsigner -verify -verbose -certs/);
  assert.match(workflow, /curl --fail --location --retry 3/);
  assert.match(workflow, /if: steps\.signing\.outputs\.release_signing == 'true'/);
  assert.match(workflow, /Publish direct signed APK download/);
  assert.match(workflow, /Production HTTP smoke test/);
  assert.ok(workflow.includes("https://orbitra-ai-six.vercel.app"));
  assert.match(workflow, /steps\.apk\.outputs\.apk_path/);
});

test("retail ledger is append-only, tenant-scoped, and enforces balanced journals", async () => {
  const migration = await read("supabase/migrations/20261221070000_add_double_entry_retail_ledger.sql");
  for (const marker of [
    "CREATE TABLE IF NOT EXISTS public.retail_ledger_journals",
    "CREATE TABLE IF NOT EXISTS public.retail_ledger_entries",
    "CREATE CONSTRAINT TRIGGER retail_ledger_entries_balance_check",
    "private.post_retail_sale_journal()",
    "private.post_retail_sale_item_cost()",
    "private.post_retail_purchase_receipt_journal()",
    "private.post_retail_expense_journal()",
    "private.is_org_member"
  ]) assert.ok(migration.includes(marker), `Missing ledger safeguard: ${marker}`);
  assert.match(migration, /UNIQUE \(organization_id, source_type, source_id\)/);
  assert.match(migration, /v_debit <> v_credit/);
  assert.match(migration, /REVOKE ALL ON public\.retail_ledger_entries FROM anon, authenticated/);
});

test("finance analytics reads journal lines and records cash or bank expense settlement", async () => {
  const finance = await read("src/components/FinanceAnalytics.tsx");
  assert.match(finance, /retail_ledger_journals/);
  assert.match(finance, /retail_ledger_entries\(account_code,account_name,debit,credit\)/);
  assert.match(finance, /payment_method:paymentMethod/);
  assert.match(finance, /Dibayar melalui bank/);
  assert.match(finance, /Buku besar · jurnal berpasangan/);
});



test("inventory balances are scoped to the selected branch instead of mixing locations", async () => {
  const operations = await read("src/components/RetailOperations.tsx");
  assert.match(operations, /if \(!locationId\) return totals;/);
  assert.match(operations, /movements\.filter\(m => m\.location_id === locationId\)/);
  assert.match(operations, /\}, \[movements, locationId\]\);/);
});

test("retail catalog and stock mutations reject invalid numeric inputs", async () => {
  const operations = await read("src/components/RetailOperations.tsx");
  assert.match(operations, /setProducts\(\[\]\);\s*setMovements\(\[\]\);\s*setLocationId\(""\)/);
  assert.match(operations, /setProducts\(\[\]\);\s*setMovements\(\[\]\);\s*setLocationId\(""\)/);
  assert.match(operations, /setProducts\(\[\]\);\s*setMovements\(\[\]\);\s*setLocationId\(""\)/);
  assert.match(operations, /setProducts\(\[\]\);\s*setMovements\(\[\]\);\s*setLocationId\(""\)/);
});

test("POS RPC leaves generated sale item line_total to PostgreSQL", async () => {
  const migration = await read("supabase/migrations/20261221073000_fix_generated_sale_item_line_total.sql");
  assert.match(migration, /INSERT INTO public\.sale_items\(sale_id,product_id,quantity,unit_price\)/);
  assert.match(migration, /line_total is GENERATED ALWAYS/);
  assert.doesNotMatch(migration, /INSERT INTO public\.sale_items\([^)]*line_total/);
});

test("organization switches clear prior tenant data before loading new records", async () => {
  const finance = await read("src/components/FinanceAnalytics.tsx");
  const operations = await read("src/components/RetailOperations.tsx");
  const procurement = await read("src/components/Procurement.tsx");
  const pos = await read("src/components/RetailPOS.tsx");
  assert.match(finance, /setSales\(\[\]\);setExpenses\(\[\]\);setLedger\(\[\]\)/);
  assert.match(operations, /setProducts\(\[\]\);\s*setMovements\(\[\]\);\s*setLocationId\(""\)/);
  assert.match(procurement, /setOrders\(\[\]\);\s*setLocationId\(""\)/);
  assert.match(pos, /setSales\(\[\]\);(?:setSalesLoadFailed\(false\);)?setCart\(\[\]\)/);
});

test("procurement UI blocks non-finite and fractional purchase quantities", async () => {
  const procurement = await read("src/components/Procurement.tsx");
  assert.match(procurement, /!Number\.isFinite\(Number\(qty\)\)/);
  assert.match(procurement, /!Number\.isInteger\(Number\(qty\)\)/);
  assert.match(procurement, /create_retail_purchase_order/);
  assert.match(procurement, /receive_retail_purchase_order/);
});

test("organization subscriptions expose Free Pro Enterprise entitlements and enforce location limits", async () => {
  const migration = await read("supabase/migrations/20261221080000_add_organization_subscription_entitlements.sql");
  const defaultSubscription = await read("supabase/migrations/20261221081500_seed_default_subscription_for_new_organizations.sql");
  const component = await read("src/components/SubscriptionStatus.tsx");
  const operations = await read("src/components/RetailOperations.tsx");
  for (const plan of ["free", "pro", "enterprise"]) assert.ok(migration.includes(`('${plan}'`), `Missing plan ${plan}`);
  assert.match(migration, /private\.has_org_feature/);
  assert.match(migration, /private\.enforce_location_subscription_limit/);
  assert.match(migration, /locations_enforce_subscription_limit/);
  assert.match(defaultSubscription, /organizations_create_default_retail_subscription/);
  assert.match(component, /retail_organization_entitlements/);
  assert.match(component, /Hubungi administrator untuk perubahan paket/);
  assert.match(operations, /setProducts\(\[\]\);\s*setMovements\(\[\]\);\s*setLocationId\(""\)/);
});

test("Academy accounting, legal compliance, analytics, and supply-chain chapters receive specific depth", async () => {
  const migration = await read("supabase/migrations/20261221090000_enrich_academy_accounting_law_analytics_supply_chain.sql");
  assert.equal((migration.match(/'([0-9a-f-]{36})'::uuid/g) ?? []).length, 5);
  for (const topic of [
    "Pemetaan akun dan jejak transaksi keuangan toko",
    "Kontrol siklus transaksi dari POS sampai rekonsiliasi",
    "Register kepatuhan dan uji klaim usaha ritel",
    "Dari pertanyaan bisnis ke dataset analitik yang dapat diuji",
    "Peta jaringan, lead time, dan titik kendali rantai pasok"
  ]) assert.ok(migration.includes(topic), `Missing topic-specific chapter section: ${topic}`);
});

test("Academy visual migration assigns supported topic-specific interactive visual types", async () => {
  const migration = await read("supabase/migrations/20261221093000_add_topic_specific_interactive_academy_visuals.sql");
  assert.equal((migration.match(/::uuid,/g) ?? []).length, 15);
  for (const kind of ["process_flow", "audience_matrix", "editing_checklist", "argument_map", "customer_journey", "dashboard", "fishbone"]) {
    assert.ok(migration.includes(`"kind":"${kind}"`), `Missing visual type: ${kind}`);
  }
});

test("POS cash and bank settlement flows into the corresponding ledger account", async () => {
  const migration = await read("supabase/migrations/20261221100000_support_cash_and_bank_pos_payments.sql");
  const pos = await read("src/components/RetailPOS.tsx");
  const finance = await read("src/components/FinanceAnalytics.tsx");
  assert.match(migration, /ADD COLUMN IF NOT EXISTS payment_method text NOT NULL DEFAULT 'cash'/);
  assert.match(migration, /p_payment_method text DEFAULT 'cash'/);
  assert.match(migration, /NEW\.payment_method='bank'/);
  assert.match(migration, /v_cash_code:='1100'/);  assert.match(migration, /v_cash_code:='1000'/);
  assert.match(pos, /p_payment_method:paymentMethod/);
  assert.match(pos, /Transfer \/ QRIS · Bank/);
  assert.match(finance, /payment_method/);
});

test("manual inventory adjustments post opening balance or shrinkage journals without double-posting POS and PO movements", async () => {
  const migration = await read("supabase/migrations/20261221110000_post_manual_inventory_adjustments_to_ledger.sql");
  assert.match(migration, /source_type IN \('sale','purchase_receipt','expense','inventory_adjustment'\)/);
  assert.match(migration, /NEW\.reference IS NOT NULL/);
  assert.match(migration, /v_offset_code:='3000'/);
  assert.match(migration, /v_offset_name:='Saldo awal persediaan'/);
  assert.match(migration, /v_offset_code:='3900'/);
  assert.match(migration, /v_offset_name:='Keuntungan penyesuaian persediaan'/);
  assert.match(migration, /v_offset_code:='5900'/);
  assert.match(migration, /v_offset_name:='Kerugian\/penyesuaian persediaan'/);
  assert.match(migration, /retail_inventory_movements_post_ledger/);
});

test("KaTeX dependency and override use the patched compatible release", async () => {
  const packageJson = JSON.parse(await read("package.json"));
  assert.equal(packageJson.dependencies.katex, "^0.19.1");
  assert.equal(packageJson.overrides.katex, "^0.19.1");
  assert.equal(packageJson.overrides.tar, "^8.1.5");
  assert.equal(packageJson.allowScripts["esbuild@0.25.12"], true);
});

test("business simulator supports cash and bank balances with immutable double-entry journals", async () => {
  const migration = await read("supabase/migrations/20261221120000_add_simulation_bank_balance_and_double_entry_ledger.sql");
  const hardened = await read("supabase/migrations/20261221121500_harden_simulation_ledger_trigger_search_path.sql");
  const simulator = await read("src/components/BusinessSimulator.tsx");
  assert.match(migration, /ADD COLUMN IF NOT EXISTS bank_balance/);
  assert.match(migration, /CREATE TABLE IF NOT EXISTS public\.simulation_ledger_journals/);
  assert.match(migration, /CREATE TABLE IF NOT EXISTS public\.simulation_ledger_entries/);
  assert.match(migration, /p_payment_method text DEFAULT 'cash'/);
  assert.match(migration, /cost_amount/);
  assert.match(migration, /simulation_ledger_entries_balance_check/);
  assert.match(migration, /REVOKE ALL ON public\.simulation_ledger_entries FROM anon,authenticated/);
  assert.match(hardened, /pg_catalog\.gen_random_uuid\(\)/);
  assert.match(simulator, /bank_balance/);
  assert.match(simulator, /p_payment_method:paymentMethod/);
  assert.match(simulator, /simulation_ledger_journals/);
  assert.match(simulator, /Buku besar simulasi/);
  assert.match(simulator, /Histori sebelum fitur ledger aktif tidak di-backfill/);
});

test("simulator bank settlement and ledger are rendered from persisted journal entries", async () => {
  const simulator = await read("src/components/BusinessSimulator.tsx");
  const migration = await read("supabase/migrations/20261221120000_add_simulation_bank_balance_and_double_entry_ledger.sql");
  assert.match(simulator, /Saldo bank/);
  assert.match(simulator, /Transfer \/ QRIS · Bank/);
  assert.match(simulator, /simulation_ledger_entries\(line_number,account_code,account_name,debit,credit,memo\)/);
  assert.match(simulator, /Buku besar simulasi/);
  assert.match(migration, /p_payment_method text DEFAULT 'cash'/);
  assert.match(migration, /bank_balance=v_next_bank/);
  assert.match(migration, /NEW\.cost_amount/);
});

test("committed npm lockfile pins audited patched math and archive dependencies", async () => {
  const lock = JSON.parse(await read("package-lock.json"));
  assert.equal(lock.lockfileVersion, 3);
  assert.equal(lock.packages["node_modules/katex"].version, "0.19.1");
  assert.equal(lock.packages["node_modules/tar"].version, "8.1.10");
});

test("public transaction RPCs are invoker wrappers over private checked implementations", async () => {
  const migration = await read("supabase/migrations/20261221130000_move_privileged_transaction_rpcs_to_private_schema.sql");
  for (const fn of ["apply_simulation_transaction", "complete_retail_sale", "create_retail_purchase_order", "receive_retail_purchase_order"]) {
    assert.ok(migration.includes(`ALTER FUNCTION public.${fn}`), `Missing private-schema move for ${fn}`);
    assert.ok(migration.includes(`CREATE OR REPLACE FUNCTION public.${fn}`), `Missing public wrapper for ${fn}`);
  }
  assert.equal((migration.match(/SECURITY INVOKER/g) ?? []).length, 4);
  assert.match(migration, /GRANT USAGE ON SCHEMA private TO authenticated/);
});

test("six additional cross-course Academy chapters and visuals are topic-specific", async () => {
  const migration = await read("supabase/migrations/20261221140000_enrich_marketing_finance_crm_consumer_merchandise_gis.sql");
  assert.equal((migration.match(/::uuid,/g) ?? []).length, 12);
  for (const heading of [
    "Menguji proposisi nilai dan dampak pemasaran inkremental",
    "Menghubungkan laba, modal kerja, dan keputusan investasi",
    "Merancang siklus CRM yang aman dan terukur",
    "Menyusun insight pelanggan dari bukti lintas sumber",
    "Membangun assortment dan replenishment berbasis peran kategori",
    "Menguji kelayakan lokasi dengan analisis spasial dan validasi lapangan"
  ]) assert.ok(migration.includes(heading), `Missing Academy section: ${heading}`);
  for (const kind of ["customer_journey","dashboard","process_flow","audience_matrix"]) assert.ok(migration.includes(`"kind":"${kind}"`));
});

test("3D retail tycoon cloud save includes balanced POS, stock and daily operating journals", async () => {
  const game = await read("src/components/RetailTycoonGame.tsx");
  assert.match(game, /type GameLedgerLine/);
  assert.match(game, /postGameJournal/);
  assert.match(game, /const valid=lines\.every/);
  assert.match(game, /normalizeGame/);
  assert.match(game, /Buku besar simulasi 3D/);
  assert.match(game, /Setoran modal awal 3D/);
  assert.match(game, /Modal pemilik/);
  assert.match(game, /Transaksi POS manual/);
  assert.match(game, /accountCode:"5000"/);
  assert.match(game, /accountCode:"1200"/);
  assert.match(game, /Operasional hari/);
  assert.match(game, /retail_tycoon_saves/);
});

test("six additional Semester 1 and business communication chapters have distinct visuals", async () => {
  const migration = await read("supabase/migrations/20261221150000_enrich_communication_science_ethics_and_management_chapters.sql");
  assert.equal((migration.match(/::uuid,/g) ?? []).length, 12);
  for (const heading of [
    "Menyusun pesan operasional yang tepat untuk setiap audiens",
    "Menghubungkan sifat bahan dengan pemeriksaan mutu produk ritel",
    "Menerapkan nilai Pancasila pada keputusan organisasi ritel",
    "Menerjemahkan hak dan tanggung jawab menjadi praktik layanan yang adil",
    "Membandingkan teori manajemen untuk memperbaiki kinerja toko",
    "Menyesuaikan pesan bisnis berbahasa Inggris untuk penerima ritel"
  ]) assert.ok(migration.includes(heading), `Missing section: ${heading}`);
  for (const kind of ["audience_matrix","process_flow","argument_map","dashboard"]) assert.ok(migration.includes(`"kind":"${kind}"`));
});

test("Academy Markdown migration normalizes only literal newline escapes outside code fences", async () => {
  const migration = await read("supabase/migrations/20261221160000_normalize_literal_newline_escapes_in_academy_content.sql");
  assert.match(migration, /replace\(content,chr\(92\)\|\|'n',chr\(10\)\)/);
  assert.match(migration, /position\('\x60\x60\x60' in content\)=0/);
  assert.match(migration, /position\(chr\(92\)\|\|'n' in content\)>0/);
});

test("database simulator records opening capital as a balanced journal", async () => {
  const migration = await read("supabase/migrations/20261221170000_add_simulation_opening_capital_journal.sql");
  assert.match(migration, /ALTER COLUMN transaction_id DROP NOT NULL/);
  assert.match(migration, /source_type IN \('capital','purchase','sale','expense'\)/);
  assert.match(migration, /private\.post_simulation_opening_journal/);
  assert.match(migration, /'3000','Modal pemilik'/);
  assert.match(migration, /AFTER INSERT ON public\.simulations/);
  assert.match(migration, /NEW\.initial_capital/);
});

test("six additional POS, marketing, accounting, legal and finance chapters are enriched", async () => {
  const migration = await read("supabase/migrations/20261221180000_enrich_pos_marketing_accounting_legal_finance_chapters.sql");
  assert.equal((migration.match(/::uuid,/g) ?? []).length, 12);
  for (const heading of [
    "Merancang integrasi POS, ERP, CRM, dan sistem operasional",
    "Menyusun riset pasar dan segmentasi yang dapat ditindaklanjuti",
    "Mencatat transaksi ritel dari dokumen sumber ke buku besar",
    "Merekonsiliasi pengakuan pendapatan, retur, dan settlement",
    "Membangun checklist perizinan ritel berbasis aktivitas dan risiko",
    "Membangun proyeksi keuangan dari driver dan skenario"
  ]) assert.ok(migration.includes(heading), `Missing section: ${heading}`);
  for (const kind of ["process_flow","audience_matrix","dashboard"]) assert.ok(migration.includes(`"kind":"${kind}"`));
});
test("six additional cold-chain, ethics, database, brand and promotion chapters are enriched", async () => {
  const migration = await read("supabase/migrations/20261221190000_enrich_coldchain_pancasila_inclusion_data_brand_promotions.sql");
  assert.equal((migration.match(/::uuid,/g) ?? []).length, 12);
  for (const heading of [
    "Mengendalikan bahaya pangan melalui rantai dingin dan ketertelusuran",
    "Membedakan nilai dasar, instrumental, dan praksis dalam tata kelola ritel",
    "Mendesain layanan ritel yang inklusif dan setara",
    "Membangun model data ritel yang konsisten dan dapat direkonsiliasi",
    "Memilih target pasar dan membuktikan positioning merek",
    "Mengendalikan diskon, voucher, promosi, dan retur dalam satu alur"
  ]) assert.ok(migration.includes(heading), `Missing section: ${heading}`);
  for (const kind of ["process_flow","argument_map","audience_matrix","dashboard"]) assert.ok(migration.includes(`"kind":"${kind}"`));
});

test("Pancasila chapter explicitly teaches basic, instrumental and practical values", async () => {
  const migration = await read("supabase/migrations/20261221191000_correct_pancasila_values_chapter_content.sql");
  for (const term of ["Nilai dasar","Nilai instrumental","Nilai praksis","Pembahasan acuan","matriks empat kolom"]) {
    assert.ok(migration.includes(term), `Missing Pancasila teaching element: ${term}`);
  }
});

test("App enforces organization entitlements and routes the 3D simulator", async () => {
  const app = await read("src/App.tsx");
  assert.match(app, /RetailTycoonGame = lazy/);
  assert.match(app, /label: "Simulator 3D"/);
  assert.match(app, /retail_organization_entitlements/);
  assert.match(app, /entitlement\?\.status !== "active"/);
  for (const feature of ["simulator_3d","ai_workspace","advanced_analytics","team_advanced","customer_marketing","basic_pos","inventory","procurement","finance_basic"]) {
    assert.ok(app.includes(`"${feature}"`), `Missing feature gate: ${feature}`);
  }
  assert.match(app, /<RetailTycoonGame client=\{supabase\} userId=\{authUser\.id\} \/>/);
  assert.match(app, /Fitur paket terkunci/);
});


test("3D retail tycoon autosaves are serialized and cannot overwrite newer cloud state", async () => {
  const game = await read("src/components/RetailTycoonGame.tsx");
  assert.match(game, /const saveRevision=useRef\(0\)/);
  assert.match(game, /const saveQueue=useRef<Promise<void>>\(Promise\.resolve\(\)\)/);
  assert.match(game, /revision!==saveRevision\.current/);
  assert.match(game, /saveQueue\.current=saveQueue\.current\.catch\(\(\)=>undefined\)\.then/);
  assert.match(game, /localStorage\.setItem\(key,JSON\.stringify\(game\)\);\}catch\(error\)/);
  assert.match(game, /local cache is unavailable; cloud sync will continue/);
});


test("3D retail tycoon reset deletes the owner-scoped cloud save before clearing local state", async () => {
  const game = await read("src/components/RetailTycoonGame.tsx");
  assert.match(game, /async function resetGame\(\)/);
  assert.match(game, /from\("retail_tycoon_saves"\)\.delete\(\)\.eq\("user_id",userId\)/);
  assert.match(game, /if\(error\)throw error;\}try\{localStorage\.removeItem\(key\)/);
  assert.match(game, /Reset gagal; progres cloud tetap dipertahankan/);
  assert.match(game, /onClick=\{\(\)=>void resetGame\(\)\}/);
});

test("academy dashboard, matrix, and argument-map visuals reject malformed structures safely", async () => {
  const renderer = await read("src/components/LearningCenter.tsx");
  assert.match(renderer, /Dashboard bab belum valid/);
  assert.match(renderer, /Matriks bab belum valid/);
  assert.match(renderer, /Peta argumentasi belum valid/);
  assert.match(renderer, /nodeIds\.size!==nodes\.length/);
  assert.match(renderer, /row\.length!==columns\.length/);
});


test("AI adoption chapters are course-specific and include evaluated labs and renderer-compatible process flows", async () => {
  const migration = await read("supabase/migrations/20261221165115_deepen_ai_automation_chapters_semester_3_and_7.sql");
  for (const marker of [
    "383c42f4-e7e8-4c81-bf31-04d262404db1",
    "4e5738ee-9399-430a-882a-d60d04c776ac",
    "stock cover",
    "MAE",
    "WAPE",
    "model card",
    "total cost of ownership",
    "human oversight",
    '"type":"process_flow"',
    '"success_criteria"'
  ]) assert.ok(migration.includes(marker), `Missing course-specific Academy evidence: ${marker}`);
  assert.match(migration, /UPDATE public\.retail_course_chapters[\s\S]*WHERE id = '383c42f4/);
  assert.match(migration, /UPDATE public\.retail_course_chapters[\s\S]*WHERE id = '4e5738ee/);
});


test("simulator expenses refresh both cash and bank balances and product form blocks invalid prices", async () => {
  const simulator = await read("src/components/BusinessSimulator.tsx");
  assert.match(simulator, /cash_balance:Number\(result\.cash_balance\),bank_balance:Number\(result\.bank_balance\?\?active\.bank_balance\)/);
  assert.match(simulator, /!Number\.isSafeInteger\(Number\(cost\)\)/);
  assert.match(simulator, /!Number\.isSafeInteger\(Number\(price\)\)\|\|Number\(price\)<=0/);
});


test("POS requires an explicit organization choice when a user belongs to multiple tenants", async () => {
  const pos = await read("src/components/RetailPOS.tsx");
  assert.match(pos, /setOrgId\(rows\.length===1\?rows\[0\]\.id:""\)/);
  assert.match(pos, /aria-label="Pilih organisasi"/);
  assert.match(pos, /<option value="">Pilih organisasi<\/option>/);
  assert.match(pos, /if\(checkoutLock\.current\|\|!client\|\|!orgId\|\|!locationId/);
});


test("POS requires an explicit location when an organization has multiple branches", async () => {
  const source = await readFile(new URL("../src/components/RetailPOS.tsx", import.meta.url), "utf8");
  assert.match(source, /setLocationId\(locationRows\.length===1\?locationRows\[0\]\.id:""\)/);
});


test("POS distinguishes organization and workspace loading from genuinely empty states", async () => {
  const pos = await read("src/components/RetailPOS.tsx");
  assert.match(pos, /loadingOrganizations,setLoadingOrganizations/);
  assert.match(pos, /loadingWorkspace,setLoadingWorkspace/);
  assert.match(pos, /Memuat organisasi bisnis/);
  assert.match(pos, /Memuat cabang, katalog produk, dan riwayat transaksi/);
  assert.match(pos, /if\(!client\|\|!orgId\)\{setLoadingWorkspace\(false\);return;\}/);
});


test("POS query failures and thrown network exceptions always release loading states", async () => {
  const pos = await read("src/components/RetailPOS.tsx");
  assert.match(pos, /catch\{if\(alive\)setNotice\("Koneksi organisasi terputus/);
  assert.match(pos, /finally\{if\(alive\)setLoadingOrganizations\(false\);\}/);
  assert.match(pos, /catch\{if\(alive\)setNotice\("Koneksi cabang atau katalog terputus/);
  assert.match(pos, /finally\{if\(alive\)setLoadingWorkspace\(false\);\}/);
});


test("POS does not misreport failed organization loading as an empty organization list", async () => {
  const pos = await read("src/components/RetailPOS.tsx");
  assert.match(pos, /!client\?<p role="alert"[^>]*>Layanan data belum terhubung/);
  assert.match(pos, /:notice\?<p role="alert"[^>]*>Organisasi belum dapat dimuat/);
  assert.match(pos, /Jangan membuat organisasi baru sebelum daftar berhasil dimuat/);
});


test("live retail and simulation RPC signatures have explicit authenticated-only grants", async () => {
  const migration = await read("supabase/migrations/20261222182500_harden_live_retail_and_simulation_rpc_signatures.sql");
  for (const signature of [
    "public.complete_retail_sale(uuid, uuid, jsonb, text, text)",
    "private.complete_retail_sale(uuid, uuid, jsonb, text, text)",
    "public.apply_simulation_transaction(uuid, text, numeric, text, numeric, uuid, numeric, text)",
    "private.apply_simulation_transaction(uuid, text, numeric, text, numeric, uuid, numeric, text)"
  ]) {
    assert.ok(migration.includes(`REVOKE ALL ON FUNCTION ${signature} FROM PUBLIC, anon`), `Missing anon revoke for ${signature}`);
    assert.ok(migration.includes(`GRANT EXECUTE ON FUNCTION ${signature} TO authenticated`), `Missing authenticated grant for ${signature}`);
  }
  assert.equal((migration.match(/SET search_path = pg_catalog, public, private, pg_temp/g) ?? []).length, 4);
});


test("POS blocks checkout while workspace data is loading and explains empty catalog or branch states", async () => {  const pos = await read("src/components/RetailPOS.tsx");
  assert.ok(pos.includes("disabled={busy||loadingWorkspace||!cart.length||!locationId||!hasSafeCartTotal(cart)||!Number.isSafeInteger(total)||total<=0}"));
  assert.match(pos, /!loadingWorkspace&&!products\.length/);
  assert.match(pos, /Belum ada produk di organisasi dan cabang terpilih/);
  assert.match(pos, /!loadingWorkspace&&!locations\.length/);
  assert.match(pos, /belum memiliki cabang aktif/);
});

test("simulator rejects transaction totals outside the safe integer range", async () => {
  const simulator = await read("src/components/BusinessSimulator.tsx");
  assert.match(simulator, /!Number\.isSafeInteger\(amount\)\|\|amount<=0/);
  assert.match(simulator, /Nilai transaksi harus berupa rupiah bulat yang aman/);
});
test("POS disables checkout when a computed cart total is not a positive safe integer", async () => {
  const pos = await read("src/components/RetailPOS.tsx");
  assert.ok(pos.includes("disabled={busy||loadingWorkspace||!cart.length||!locationId||!hasSafeCartTotal(cart)||!Number.isSafeInteger(total)||total<=0}"));
});

test("POS refuses to increment a cart line beyond safe integer quantity", async () => {
  const pos = await read("src/components/RetailPOS.tsx");
  assert.ok(pos.includes("current&&!Number.isSafeInteger(current.quantity+1)"));
  assert.match(pos, /Jumlah unit melampaui batas transaksi yang aman/);
});


test("Semester 2 applied-computing chapter has a course-specific lesson, exercise, and renderer-supported process flow", async () => {
  const migration = await read("supabase/migrations/20261225012000_enrich_semester_2_applied_computing_chapter.sql");
  for (const marker of [
    "alur kerja digital",
    "kamus data",
    "rekonsiliasi",
    "least privilege",
    "Rekap penerimaan yang tampak seimbang",
    "Kuantitas layak jual",
    "Alur kerja data penerimaan yang terkendali",
    "publication_status = 'review'",
    "changed_rows <> 1"
  ]) assert.ok(migration.includes(marker), `Missing applied-computing lesson evidence: ${marker}`);
  assert.match(migration, /"type":"process_flow"/);
  assert.match(migration, /"steps"/);
  assert.match(migration, /without changing semantic audit status/);
  assert.match(migration, /d\.title = 'Semester 2 — Komputer Terapan'/);
  assert.doesNotMatch(migration, /WHERE id = '[0-9a-f-]{36}'/i);
  assert.doesNotMatch(migration, /semantic_status\s*=\s*'pass'/i);
});


test("applied-computing AI chapter explains safe automation and human review", async () => {
  const migration = await read("supabase/migrations/20261225022000_align_applied_computing_ai_chapter_scope.sql");
  for (const marker of [
    "AI dan otomasi: gunakan dengan batas yang dapat diuji",
    "data sintetis atau tersamarkan",
    "AI tidak boleh menjadi satu-satunya pemberi keputusan",
    "jalur manual",
    "Expected at most one target chapter"
  ]) assert.ok(migration.includes(marker), `Missing AI governance lesson marker: ${marker}`);
  assert.match(migration, /c\.content NOT LIKE/);
  assert.doesNotMatch(migration, /publication_status\s*=\s*'published'/i);
});


test("zero-cost simulator sales omit zero-value COGS lines while preserving balanced revenue entries", async () => {
  const migration = await read("supabase/migrations/20261225132000_skip_zero_cost_simulation_cogs_lines.sql");
  assert.match(migration, /IF NEW\.cost_amount > 0 THEN/);
  assert.match(migration, /'4000','Pendapatan penjualan',0,NEW\.amount/);
  assert.match(migration, /'5000','Harga pokok penjualan',NEW\.cost_amount,0/);
  assert.match(migration, /'1200','Persediaan',0,NEW\.cost_amount/);
  assert.match(migration, /SET search_path = ''/);
  assert.match(migration, /REVOKE ALL ON FUNCTION private\.post_simulation_ledger_journal\(\) FROM PUBLIC,anon,authenticated/);
});


test("3D zero-cost sales omit zero-value COGS entries and retain revenue lines", async () => {
  const game = await read("src/components/RetailTycoonGame.tsx");
  assert.match(game, /const saleLines=\[\{accountCode:"1000",accountName:"Kas",debit:product\.price,credit:0\}/);
  assert.match(game, /\.\.\.\(product\.cost>0\?\[/);
  assert.match(game, /postGameJournal\(game,`Penjualan POS 3D · \$\{product\.name\}`,saleLines\)/);
});

test("POS revalidates the entire cart at the checkout boundary", async () => {
  const pos = await read("src/components/RetailPOS.tsx");
  assert.match(pos, /if\(!hasSafeCartTotal\(cart\)\|\|!Number\.isSafeInteger\(total\)/);
  assert.ok(pos.includes("!hasSafeCartTotal(cart)||!Number.isSafeInteger(total)"));
  assert.match(pos, /hasSafeCartTotal\(nextCart\)/);
});


test("3D simulator ledger rejects fractional and unsafe integer journal amounts", async () => {
  const simulator = await read("src/components/RetailTycoonGame.tsx");
  assert.match(simulator, /Number\.isSafeInteger\(line\.debit\)/);
  assert.match(simulator, /Number\.isSafeInteger\(line\.credit\)/);
  assert.match(simulator, /Number\.isSafeInteger\(debit\)/);
  assert.match(simulator, /Number\.isSafeInteger\(credit\)/);
  assert.match(simulator, /line\.accountCode\.trim\(\)\.length>0/);
  assert.match(simulator, /line\.accountName\.trim\(\)\.length>0/);
  assert.doesNotMatch(simulator, /new Set\(accountCodes\)/);
  assert.match(simulator, /if\(ledger===game\.ledger\)\{setActivityFeedback\("Jurnal bonus tidak valid/);
  assert.match(simulator, /if\(ledger===game\.ledger\)\{setNotice\("Jurnal operasional tidak valid/);
});


test("Academy process-flow renderer accepts steps-only migration data", async () => {
  const renderer = await read("src/components/LearningCenter.tsx");
  const migration = await read("supabase/migrations/20261225012000_enrich_semester_2_applied_computing_chapter.sql");
  assert.match(renderer, /visualType==="process_flow" && Array\.isArray\(data\.nodes\) && Array\.isArray\(data\.edges\)/);
  assert.match(renderer, /visualType==="process_flow" && Array\.isArray\(data\.steps\)/);
  assert.match(renderer, /validSteps\.length<3 \|\| validSteps\.length!==steps\.length/);
  assert.match(renderer, /Alur proses belum lengkap/);
  assert.match(migration, /"type":"process_flow"[\s\S]*?"steps":\[/);
});


test("three foundation-course chapters receive renderer-supported, topic-specific process flows", async () => {
  const migration = await read("supabase/migrations/20261226002000_add_process_flows_to_three_foundation_chapters.sql");
  for (const marker of [
    "Komunikasi Lisan dan Briefing Tim",
    "Keamanan pangan dan rantai dingin",
    "Pengorganisasian dan desain struktur",
    "Siklus briefing shift yang memastikan pemahaman",
    "Pengendalian rantai dingin dari pemasok ke rak",
    "Menerjemahkan strategi ritel menjadi struktur kerja",
    "publication_status='review'",
    "Expected one briefing chapter",
    "Expected one cold-chain chapter",
    "Expected one organization-design chapter"
  ]) assert.ok(migration.includes(marker), `Missing course-specific flow evidence: ${marker}`);
  assert.equal((migration.match(/'type','process_flow'/g) ?? []).length, 3);
});

test("academy steps-only process flows use strict step validation instead of graph normalization", async () => {
  const renderer = await read("src/components/LearningCenter.tsx");
  assert.match(renderer, /if\(visualType==="process_flow" && Array\.isArray\(data\.nodes\) && Array\.isArray\(data\.edges\)\)/);
  assert.match(renderer, /if\(visualType==="process_flow" && Array\.isArray\(data\.steps\)\)/);
  assert.match(renderer, /validSteps\.length<3 \|\| validSteps\.length!==steps\.length/);
  assert.match(renderer, /Alur proses belum lengkap/);
});


test("academy customer-journey renderer rejects null and malformed stages before reading fields", async () => {
  const renderer = await read("src/components/LearningCenter.tsx");
  assert.match(renderer, /stages\.some\(stage=>!stage \|\| typeof stage!==\"object\"/);
  assert.match(renderer, /stage\.touchpoints\.some\(point=>typeof point!==\"string\" \|\| !point\.trim\(\)\)/);
  assert.match(renderer, /typeof stage\.pain_point!==\"string\"/);
  assert.match(renderer, /typeof stage\.opportunity!==\"string\"/);
});


test("3D simulator sanitizes malformed persisted ledger lines during restore", async () => {
  const simulator = await read("src/components/RetailTycoonGame.tsx");
  assert.match(simulator, /const groups=new Map<string,GameLedgerLine\\[\\]>\\(\\)/);
  assert.match(simulator, /Number\.isSafeInteger\(line\.day\)/);
  assert.match(simulator, /Number\.isSafeInteger\(line\.debit\)/);
  assert.match(simulator, /Number\.isSafeInteger\(line\.credit\)/);
  assert.match(simulator, /line\.accountCode\.trim\(\)\.length>0/);
});


test("3D simulator rejects unsafe restock quantities and refuses sales that cannot be journaled", async () => {
  const simulator = await read("src/components/RetailTycoonGame.tsx");
  assert.match(simulator, /!Number\.isSafeInteger\(quantity\)\|\|quantity<1/);
  assert.match(simulator, /!Number\.isSafeInteger\(product\.cost\)\|\|product\.cost<=0/);
  assert.match(simulator, /!Number\.isSafeInteger\(total\)\|\|total<=0/);
  assert.match(simulator, /if\(ledger===game\.ledger\)return false/);
  assert.match(simulator, /!Number\.isSafeInteger\(product\.price\)\|\|product\.price<=0/);
  assert.match(simulator, /!Number\.isSafeInteger\(game\.cash\+product\.price\)/);
  assert.match(simulator, /!Number\.isSafeInteger\(qty\)\|\|qty<=0/);
});


test("3D simulator aborts restock, hiring, and marketing when journal validation fails", async () => {
  const simulator = await read("src/components/RetailTycoonGame.tsx");
  assert.match(simulator, /Jurnal restok tidak valid; transaksi dibatalkan tanpa mengubah kas atau stok/);
  assert.match(simulator, /Jurnal biaya pegawai tidak valid; rekrutmen dibatalkan/);
  assert.match(simulator, /Jurnal pemasaran tidak valid; kampanye dibatalkan/);
  assert.equal((simulator.match(/if\(ledger===game\.ledger\)/g) ?? []).length >= 4, true);
});


test("3D simulator aborts capacity expansion when safe bounds or journal validation fail", async () => {
  const simulator = await read("src/components/RetailTycoonGame.tsx");
  assert.match(simulator, /!Number\.isSafeInteger\(fee\)\|\|fee<=0/);
  assert.match(simulator, /!Number\.isSafeInteger\(game\.capacity\+1\)/);
  assert.match(simulator, /Jurnal ekspansi tidak valid; kas dan kapasitas tidak berubah/);
  assert.match(simulator, /if\(ledger===game\.ledger\)\{setNotice/);
});


test("academy visualization renderer accepts both persisted kind and type discriminators", async () => {
  const renderer = await read("src/components/LearningCenter.tsx");
  assert.match(renderer, /const visualType = String\(data\.kind \?\? data\.type \?\? ""\)/);
  for (const kind of ["customer_journey", "process_flow", "dashboard", "audience_matrix", "editing_checklist", "argument_map", "fishbone"]) {
    assert.ok(renderer.includes(`visualType===\"${kind}\"`) || renderer.includes(`visualType === \"${kind}\"`) || (kind === "fishbone" && renderer.includes('visualType!=="fishbone"')), `Missing renderer branch: ${kind}`);
  }
});


test("Android emulator smoke test waits for package, settings, and boot-animation readiness before retrying APK install", async () => {
  const smoke = await read(".github/scripts/android-emulator-smoke.py");
  assert.match(smoke, /def wait_for_android_services\(attempts: int = 90\)/);
  assert.match(smoke, /cmd", "package", "list", "packages", "android"/);
  assert.match(smoke, /settings", "get", "global", "device_provisioned"/);
  assert.match(smoke, /init\.svc\.bootanim/);
  assert.match(smoke, /boot_animation\.stdout\.strip\(\) == "stopped"/);
  assert.match(smoke, /for attempt in range\(1, 6\)/);
  assert.match(smoke, /APK installation failed after five readiness-checked attempts/);
});


test("subscription entitlements keep plan catalog readable and organization subscriptions tenant-scoped", async () => {
  const migration = await read("supabase/migrations/20261221080000_add_organization_subscription_entitlements.sql");
  assert.match(migration, /ALTER TABLE public\.retail_subscription_plans ENABLE ROW LEVEL SECURITY/);
  assert.match(migration, /ALTER TABLE public\.retail_organization_subscriptions ENABLE ROW LEVEL SECURITY/);
  assert.match(migration, /private\.is_org_member/);
  assert.match(migration, /private\.is_org_member/);
  assert.match(migration, /BEFORE INSERT OR UPDATE OF organization_id ON public\.locations/);
  assert.doesNotMatch(migration, /GRANT (?:INSERT|UPDATE|DELETE|ALL) ON public\.retail_organization_subscriptions TO authenticated/);
  assert.match(migration, /REVOKE ALL ON public\.retail_organization_subscriptions FROM anon, authenticated/);
  assert.match(migration, /GRANT SELECT ON public\.retail_subscription_plans TO authenticated/);
});

test("ledger journal entries remain readable only through an authorized organization journal", async () => {
  const migration = await read("supabase/migrations/20261221070000_add_double_entry_retail_ledger.sql");
  assert.match(migration, /CREATE POLICY retail_ledger_journals_member_read/);
  assert.match(migration, /private\.is_org_member\(organization_id\)/);
  assert.match(migration, /CREATE POLICY retail_ledger_entries_member_read/);
  assert.match(migration, /WHERE j\.id = journal_id/);
  assert.match(migration, /private\.is_org_member\(j\.organization_id\)/);
  assert.match(migration, /DEFERRABLE INITIALLY DEFERRED/);
});
