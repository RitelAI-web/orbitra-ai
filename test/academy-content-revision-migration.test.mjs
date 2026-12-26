import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("cross-course Academy revisions are reproducible and do not self-approve review status", async () => {
  const migration = await readFile(new URL("../supabase/migrations/20261226210624_revise_academy_cold_chain_and_shift_briefing.sql", import.meta.url), "utf8");

  assert.match(migration, /c298bfc7-bf29-4934-9cac-64d3cc9d2874/);
  assert.match(migration, /47b8b12f-e376-45b4-ae16-5b97bdbf8243/);
  assert.match(migration, /Komunikasi Lisan dan Briefing Tim/);
  assert.match(migration, /Keamanan pangan dan rantai dingin/);
  assert.match(migration, /read-back dan closed-loop communication/i);
  assert.match(migration, /status HOLD/);
  assert.match(migration, /data logger/i);
  assert.match(migration, /exercises =/);
  assert.match(migration, /simulation =/);
  assert.match(migration, /updated_at = now\(\)/);
  assert.doesNotMatch(migration, /semantic_status\s*=|publication_status\s*=/i);

  const auditMigration = await readFile(new URL("../supabase/migrations/20261226210758_annotate_academy_content_revision_pending_review.sql", import.meta.url), "utf8");
  assert.match(auditMigration, /semantic_status='needs_revision'/);
  assert.match(auditMigration, /This is not a PASS decision/);
  assert.doesNotMatch(auditMigration, /SET semantic_status\s*=/i);
  assert.doesNotMatch(auditMigration, /audited_at\s*=/i);
});
