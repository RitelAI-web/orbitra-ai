import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

const read = (path) => readFile(new URL(`../${path}`, import.meta.url), "utf8");

test("live POS transaction remains atomic across sale, stock movements, and deferred double-entry ledger", async () => {
  const ledger = await read("supabase/migrations/20261221070000_add_double_entry_retail_ledger.sql");
  const posValidation = await read("supabase/migrations/20261221054500_reject_null_pos_cart_and_zero_value_sales.sql");
  const generatedLineTotal = await read("supabase/migrations/20261221073000_fix_generated_sale_item_line_total.sql");
  const hardening = await read("supabase/migrations/20261222182500_harden_live_retail_and_simulation_rpc_signatures.sql");

  assert.match(posValidation, /p_items IS NULL OR jsonb_typeof\(p_items\) IS DISTINCT FROM 'array'/);
  assert.match(posValidation, /GROUP BY \(e\.value->>'product_id'\)::uuid/);
  assert.match(posValidation, /FOR UPDATE/);
  assert.match(posValidation, /v_stock < v_item\.quantity/);
  assert.match(generatedLineTotal, /INSERT INTO public\.sale_items\(sale_id,product_id,quantity,unit_price\)/);
  assert.doesNotMatch(generatedLineTotal, /INSERT INTO public\.sale_items\([^)]*line_total/);

  assert.match(ledger, /CREATE CONSTRAINT TRIGGER retail_ledger_entries_balance_check[\s\S]*?DEFERRABLE INITIALLY DEFERRED/);
  assert.match(ledger, /CREATE TRIGGER retail_sales_post_ledger\s+AFTER INSERT ON public\.sales\s+FOR EACH ROW EXECUTE FUNCTION private\.post_retail_sale_journal\(\)/);
  assert.match(ledger, /UNIQUE \(organization_id, source_type, source_id\)/);
  assert.match(ledger, /v_debit <> v_credit/);
  assert.match(ledger, /private\.has_org_role\(NEW\.organization_id/);
  assert.match(ledger, /JOIN public\.products p ON p\.id = si\.product_id AND p\.organization_id = s\.organization_id/);

  assert.match(hardening, /REVOKE ALL ON FUNCTION public\.complete_retail_sale\(uuid, uuid, jsonb, text, text\) FROM PUBLIC, anon/);
  assert.match(hardening, /GRANT EXECUTE ON FUNCTION public\.complete_retail_sale\(uuid, uuid, jsonb, text, text\) TO authenticated/);
});

test("cash and bank POS payments post to distinct ledger asset accounts without duplicate inventory journals", async () => {
  const settlement = await read("supabase/migrations/20261221100000_support_cash_and_bank_pos_payments.sql");
  const inventory = await read("supabase/migrations/20261221110000_post_manual_inventory_adjustments_to_ledger.sql");

  assert.match(settlement, /NEW\.payment_method\s*=\s*'bank'/);
  assert.match(settlement, /v_cash_code\s*:=\s*'1100'/);
  assert.match(settlement, /v_cash_code\s*:=\s*'1000'/);
  assert.match(inventory, /NEW\.reference IS NOT NULL/);
  assert.match(inventory, /Penyesuaian persediaan/);
});

test("simulation transaction locks the owner workspace and product before changing balances or stock", async () => {
  const simulator = await read("supabase/migrations/20261221120000_add_simulation_bank_balance_and_double_entry_ledger.sql");
  const zeroCost = await read("supabase/migrations/20261225132000_skip_zero_cost_simulation_cogs_lines.sql");

  assert.match(simulator, /auth\.uid\(\) IS NULL/);
  assert.match(simulator, /v_owner IS DISTINCT FROM auth\.uid\(\)/);
  assert.match(simulator, /FROM public\.simulations s WHERE s\.id=p_simulation_id FOR UPDATE/);
  assert.match(simulator, /WHERE p\.id=p_product_id AND p\.simulation_id=p_simulation_id FOR UPDATE/);
  assert.match(simulator, /Insufficient stock/);
  assert.match(simulator, /UPDATE public\.simulations/);
  assert.match(simulator, /INSERT INTO public\.simulation_transactions/);
  assert.match(zeroCost, /IF NEW\.cost_amount > 0 THEN/);
});
