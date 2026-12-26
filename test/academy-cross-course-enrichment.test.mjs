import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("cross-course enrichment adds evidence-based supplier operations and FX decision labs without approving semantic review", async () => {
  const migration = await readFile(new URL("../supabase/migrations/20261226202000_enrich_supplier_operations_and_balance_of_payments_chapters.sql", import.meta.url), "utf8");
  for (const id of [
    "50c1b104-3770-4716-8d01-a176bcc86c4c",
    "a09c85a0-0583-4747-bbfc-7a9e9a46de05"
  ]) assert.ok(migration.includes(id), `Missing targeted chapter ${id}`);
  for (const topic of [
    "OTIF = 31/40",
    "Total landed cost",
    "pemasok cadangan",
    "Neraca pembayaran",
    "USD 20.000",
    "eksposur bersih",
    "trigger risiko"
  ]) assert.ok(migration.includes(topic), `Missing topic-specific content: ${topic}`);
  assert.match(migration, /jsonb_build_object\(\s*'kind'\s*,\s*'process_flow'/);
  assert.match(migration, /jsonb_build_object\(\s*'kind'\s*,\s*'argument_map'/);
  assert.match(migration, /publication_status = 'review'/);
  assert.match(migration, /semantic_status\s*=\s*'needs_revision'/);
  assert.doesNotMatch(migration, /semantic_status\s*=\s*'pass'/i);
});