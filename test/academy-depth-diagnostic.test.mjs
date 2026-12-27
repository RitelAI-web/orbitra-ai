import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("Academy depth diagnostic is read-only and checks instructional components", async () => {
  const sql = await readFile(
    new URL("../supabase/diagnostics/20261227_run14_academy_depth.sql", import.meta.url),
    "utf8"
  );
  for (const token of [
    "retail_course_chapters", "retail_course_chapter_quality_audit",
    "learning_objectives", "case_study", "exercises", "simulation",
    "visualization", "semantic_status", "audited_at", "reviewer_notes"
  ]) assert.ok(sql.includes(token), `missing Academy diagnostic coverage: ${token}`);
  assert.match(sql, /short_content_under_2500/);
  assert.match(sql, /timestamped_reviews/);
  assert.doesNotMatch(sql, /\\b(insert\\s+into|update\\s+\\w|delete\\s+from|truncate|drop\\s+table|alter\\s+table)\\b/i);
});
