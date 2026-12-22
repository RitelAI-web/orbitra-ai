import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("POS ledger posting waits until sale items exist and records cost of goods", async () => {
  const migration = await readFile(
    new URL("../supabase/migrations/20261222111900_defer_pos_ledger_until_sale_items_and_post_cogs.sql", import.meta.url),
    "utf8"
  );
  assert.match(migration, /CREATE CONSTRAINT TRIGGER retail_sales_post_ledger/);
  assert.match(migration, /DEFERRABLE INITIALLY DEFERRED/);
  assert.match(migration, /sum\(si\.quantity \* p\.cost_price\)/);
  assert.match(migration, /'5000', 'Harga pokok penjualan', v_cogs, 0/);
  assert.match(migration, /'1200', 'Persediaan', 0, v_cogs/);
  assert.match(migration, /ON CONFLICT \(organization_id, source_type, source_id\) DO NOTHING/);
});
