Seat: zeocouncil-maintainer
sow: PROFROD-SOW-265

Kit import staging packet /Volumes/ZeoWork/zeo-evidence/profrod-newsletter-joint-proposal-20261024/kit-staging-1815/ (8 files), read 2026-10-24T18:15:08Z. METHOD: a Council-delegated static read of every file; hashes recomputed: DDL kit-import-staging.sql 174c3444ab6e73087f0aa0200d5db9c611b4a35f59c7fc4f6986d1add1e45206, bind 9434402a, steps 49ef3068, manifest entries all matching. No '@' or personal data in the packet. Nothing executed.
DISPOSITION: ACCEPT WITH SMALLEST FIXES.
HOLDS:
- public.kit_import_staging is unreachable by anon and authenticated: Supabase's default grants are revoked in the same transaction (sql:33-34), and RLS is enabled with no policy (sql:32). Not FORCED, which is correct, since the owner postgres runs the import and the bind.
- No SECURITY DEFINER, no default-privilege change.
- No UNIQUE on email or Kit id, deliberately (raw staging, dedupe at projection).
- Email length check only, malformed addresses quarantined later (accepted for raw staging).
- Role: Supabase's built-in service_role (NOLOGIN, BYPASSRLS, via authenticator plus the service-key JWT). Stated limit: 'service-only' = whoever holds this property's service key.
- Bind (bind-operator-batch.sql): one transaction; SHARE ROW EXCLUSIVE lock; placeholders and future times refused; replay of a run id refused; count conservation (observed unbound = expected, then the UPDATE under the same predicate), so a partial import fails closed. No upsert, no export (the readout is counts only).
SMALLEST FIXES:
- F1 (P2, evidence): the fixture must first apply Supabase-like defaults (ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON TABLES and SEQUENCES TO anon, authenticated, service_role). Then assert has_table_privilege is false for anon and authenticated on SELECT, INSERT, UPDATE and DELETE, and that there is no sequence USAGE, and show a mutant without sql:33-34 failing. Today's 'anon read refused' is likely vacuous on stock PG17. Add a malformed-address case and an expected!=observed refusal case, and put the harness (hashed) in the packet.
- F2 (P2): the operator steps (steps:7) must name 'bind-operator-batch.sql sha256 9434402a…; change only the three values on lines 8-10', and require that the applied migration is exactly kit-import-staging.sql 174c3444.
- F3 (P2): a reviewed recovery statement for a failed or partial unbound import (delete only unbound operator_csv rows with no import_run_id, plus a count readback), referenced from steps:5/9. Today such a state blocks every later upload.
- F4 (P2): define RETENTION: staged rows of a run are deleted once the canonical import and the fresh Loops count readback are accepted (or after a named N days), by a reviewed purge, stated in the COMMENT (sql:38) and the steps. Addresses must not live in staging indefinitely.
- F5 (P3): CHECK ((processing_state = 'quarantined') = (processing_error_code IS NOT NULL)).
- F6 (P3): CHECK (input_route = 'operator_csv' OR import_run_id IS NOT NULL).
CONDITION: no canonical write and no Loops step until the importer and projection have their OWN review. That review must show a Kit row can never overwrite a canonical unsubscribed, deleted, bounced or complained state or resurrect that address, and must show conservation over the real projection.

2026-10-24T19:18:36Z R2 RE-READ (kit-staging-fixes-r2). A Council-delegated static read: nothing executed, and no live state read. All 11 files match manifest 141ebd7f; DDL 3383966a, bind aaa542d4, discard 770ac692, purge bb6b2474, steps 4d14ab13, harness dac1f12a.
- F1 CLOSED: the harness applies Supabase-like default privileges FOR ROLE postgres before the DDL, then checks anon and authenticated by catalog AND by a real SELECT as each role; a mutant without the REVOKEs fails.
- F2 CLOSED: the steps pin the DDL and the bind (only bind lines 8-10 are edited); the new hashes are labelled as a successor.
- F3 CLOSED: discard is lock- and count-gated and scoped to unbound + operator_csv + NULL run id, with a readback.
- F4 PARTLY: the retention comment and a purge scoped to the accepted run id, which refuses unprocessed rows (fixture-proven).
- F5 CLOSED, F6 CLOSED.
- The importer-review condition HOLDS: every operator SQL writes public.kit_import_staging only.
- SQL traps clean: no definer functions; PUBLIC, anon and authenticated revoked, service_role only; RLS enabled, not forced (the Dashboard runs as owner); no regclass, OWNER, DROP or TRUNCATE; BEGIN/COMMIT in all four; re-runs fail closed; 0 '||'.
CONDITIONS:
- K-N1 (P2, F4 remainder; before the FIRST LIVE BIND): no reviewed path removes a BOUND run that is never accepted (the importer review fails, or the run is abandoned). Purge refuses unprocessed rows and discard touches only unbound rows, so those addresses would stay with no end date. Add a reviewed, count-bound abandon-run purge (run id + expected count + operator reference, any processing_state), or a named N-day backstop.
- N2 (P3): the dry-run log binds only the DDL, harness and bind. Emit DISCARD_SHA256 and PURGE_SHA256; mtimes are not binding. The log is self-written and was not reproduced by the Council.
- N3 (P3): the steps should name purge's REPLACE lines (10-15) and give the "unbound count is zero" query (discard with expected=0).
- N4 (P3): no test asserts the TRUNCATE, REFERENCES and TRIGGER revokes.
- N5 (P3): en dashes in the steps prose (not in a paste line).
DISPOSITION r2: ACCEPT WITH CONDITIONS. The DDL apply and the dry run may proceed; a live bind waits for K-N1. Canonical writes still wait for the importer's own review.

2026-10-24T19:58:25Z R3 RE-READ (kit-staging-fixes-r3, manifest 9ce505de; all 11 files match). A Council-delegated static read; nothing executed and no live state read. DDL 3383966a, bind aaa542d4, discard 770ac692 and purge bb6b2474 are BYTE-IDENTICAL to r2.
- K-N1 CLOSED by abandon-bound-run.sql 761b3ade:
  - one UUID run_id;
  - refuses the placeholder UUID, NULL, expected<0, a REPLACE or empty reference, a reference over 1024 characters and any character outside [A-Za-z0-9:/._#-];
  - compares the count before the delete; the delete is scoped to that run in any processing_state;
  - SHARE ROW EXCLUSIVE lock in BEGIN/COMMIT; writes only kit_import_staging; 0 '||', no DROP or TRUNCATE;
  - a re-run refuses on the count.
- N2 CLOSED: the log prints the discard, purge, abandon and harness sha256, all equal; the log is self-written.
- N3 PARTLY: purge lines and the unbound-zero query are named; the abandon paragraph (steps:13) does not name abandon lines 10-12 or say "keep the rest byte-identical".
- N4 CLOSED: all seven table privileges plus the sequence ones, for both roles; the no-REVOKE mutant is caught.
- N5 CLOSED: ASCII throughout.
P3:
- A1: abandon and purge report the deleted count only as a RAISE NOTICE (the Dashboard may not show notices); add a result row with deleted plus remaining-for-run (0).
- A2: the re-run refusal and the reference-character rule are untested.
- A3: "canonical disposition before abandonment" is prose only; the importer's review must show it refuses a run whose staged set changed or vanished.
- A4: the DDL COMMENT does not name abandon.
DISPOSITION r3: ACCEPT WITH CONDITIONS. The first LIVE BIND may proceed. Before the first USE of abandon: steps:13 must name lines 10-12 and say "keep the rest byte-identical". Canonical writes and any Loops step still wait for the importer's own review.

2026-10-24T21:52:25Z R4 RE-READ (kit-staging-fixes-r4, manifest 2c19bebb), by me. DDL 3383966a, bind aaa542d4, discard 770ac692 and purge bb6b2474 are byte-identical to r3. abandon-bound-run.sql 446d1e90 (diff vs r3 761b3ade):
- expected <= 0 is now refused (r3 accepted 0);
- GET DIAGNOSTICS deleted = ROW_COUNT;
- a temp result table (ON COMMIT DROP) with run_id, deleted_rows, remaining_for_run and remaining_staged_rows, SELECTed before COMMIT (closes A1);
- 0 '||'.
steps:13 now says "change ONLY abandon-bound-run.sql declarations on lines10-12 … Keep the rest byte-identical", naming 446d1e90; ASCII (closes the r3 condition). Harness: placeholder, missing-reference, invalid-reference (space, semicolon, non-ASCII, %) and zero-count re-run refusals; all-states purge with others preserved (closes A2). The log is self-written.
P3: the Supabase SQL editor may show only the LAST statement's result (COMMIT), not the SELECT before it. If the result row does not appear at the first use, read the counts with a separate SELECT, or move to ON COMMIT PRESERVE ROWS with the SELECT after COMMIT. The NOTICE carries the deleted count either way.
DISPOSITION r4: ACCEPT. abandon 446d1e90 may be used per steps:13. The importer (b89f800e) is still CHANGES (P1 resurrection), so canonical writes and Loops still wait.
