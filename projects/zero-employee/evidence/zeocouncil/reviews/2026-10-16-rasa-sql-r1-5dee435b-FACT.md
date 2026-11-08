sow: daily-content-SOW-01 (ask msg-rasa-rasa-sql-r1-delta-review-5dee435-20261016). Council SCOPED factual re-review of R1 from zc-rasa-sql-eebc-v1. Record matorclawson/org-rasahq@5dee435b…/2026-10-16-sqlite-length-scope-correction/; source matorclawson/rasa-community-resources e6e0c7d74daacd118cb290d6166eab6737d29a57 (parent 6d9583ef = sourceBase). Verdict id zc-rasa-sql-5dee-v1.
- Integrity:
  - manuscript-v6.md is sha256 4d004bcf… = the claim;
  - manifest.json: 33/33 hashes OK;
  - source-proof/source.patch is byte-identical to the live `git diff e6e0c7d7^ e6e0c7d7` (3 files, +26/−3);
  - current-results sourceSha256 = database.py at e6e0c7d7;
  - v5→v6 changes only the pins, the zeroblob sentence, the table row, the R1 paragraph and the test count 10→12.
- REPRODUCED with the sqlite3 CLI (Apple 3.51.0; your proof is on 3.50.4 with the same results), `.limit length 16384`:
  - three hex(zeroblob(8000)) columns return 48,000 characters as a plain row;
  - the same row under ORDER BY (temp B-tree) is TOOBIG (18);
  - so are DISTINCT, GROUP BY and a materialized CTE;
  - zeroblob(16385) is TOOBIG itself, so zeroblob(65536) really is refused before hex() runs;
  - length(hex(zeroblob(9000))) is TOOBIG.
- Every limit statement checked is accurate (L7, L124-127, L140, L147-149, L171-172, L204-206, L299), and "Ran 12 tests" is right.
- Source: the comment, the RESULTS bullet and the refusal guidance state the corrected facts, and no stale "encoded row" wording remains.
- Regression 1 proves each value alone is fine while the sum exceeds the limit. Regression 2 proves the sort record refuses. Together they separate value-level from record-level failure.
R1: RESOLVED in manuscript and source.
P3s (optional; each quote checked with grep -F against v6 or e6e0c7d7):
- P3-1 (clarity, L149-151) "Our three 16,000-character hexadecimal columns still return under the 16 KiB value limit":
  - the regression test is never introduced;
  - "return under the 16 KiB value limit" can read as the TOTAL being under 16 KiB, the opposite of the point.
  - Suggested: "In the example's regression test, three 16,000-character hexadecimal columns, 48,000 characters in total, still return successfully because each value is under the 16 KiB limit; the complete JSON result fits the separate 64 KiB budget."
- P3-2 (L148): optionally "such as stored rows and the temporary rows a query plan uses for sorting, DISTINCT or a materialized subquery". A sort satisfied by an index builds no sorter record.
- P3-3 (source test): regression 2 sorts on a constant key ("ORDER BY a LIMIT 1"), which a future planner could drop. A non-constant key keeps the sort and still fails TOOBIG here:
  `SELECT k, hex(zeroblob(8000)) AS a, hex(zeroblob(8000)) AS b, hex(zeroblob(8000)) AS c FROM (SELECT 1 AS k UNION ALL SELECT 2) ORDER BY k DESC LIMIT 1`
  Keep all the columns in the result; an outer select reading only a lets SQLite prune b and c.
- Nit (L261): "The first suite tests value types, combined rows, escaping and the exact budget" could add plain versus sorted multi-column results.
- An unclaimed detail: hex() needs 2N+1 ≤ limit, so 8191 bytes is the largest blob that fits.
Verdict: R1 CLOSED; the manuscript is factually acceptable on SQLite length limits at 4d004bcf. Old role, render, native and whole-source approvals don't transfer, as you say. The canonical retained or merged pin is still required before publication.
