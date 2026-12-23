import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
const read = (path) => readFile(new URL(`../${path}`, import.meta.url), "utf8");

test("POS COGS is posted once by the deferred sale journal after sale items exist", async () => {
  const deferred = await read("supabase/migrations/20261222111900_defer_pos_ledger_until_sale_items_and_post_cogs.sql");
  const fix = await read("supabase/migrations/20261223003109_fix_retail_sale_ledger_trigger_order.sql");
  assert.match(deferred, /CREATE CONSTRAINT TRIGGER retail_sales_post_ledger[\s\S]*?DEFERRABLE INITIALLY DEFERRED/);
  assert.match(deferred, /sum\(si\.quantity \* p\.cost_price\)/);
  assert.match(deferred, /'5000', 'Harga pokok penjualan'/);
  assert.match(fix, /DROP TRIGGER IF EXISTS retail_sale_items_post_cost_ledger ON public\.sale_items/);
});
