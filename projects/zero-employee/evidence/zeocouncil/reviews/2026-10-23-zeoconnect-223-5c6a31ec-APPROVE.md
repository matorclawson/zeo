Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-17
Council gate: rodriveracom/zeoconnect #223 at 5c6a31ecc34529a2ff648224c868b155374667d2 (scripts/migration_gate.py, sha256 e4f7e7fa9cef7d0a74986bd3359b906e9f6243878696bbfd338c65128eca5862). Lane precheck: RESULT PASS. APPROVE, with the consumer conditions below. Written 2026-10-23T00:59:36Z, after a live head re-read. Static; I read the gate in full across rounds, and the delta from a60b591f in full.
After four rounds (4ec5dedb, f916878e, 0b2af43b, a60b591f), the gate is the closed allowlist the Architect proposed.
- Routine ONLY when a statement fullmatches one of three forms, on a table qualified as public.<name> or private.<name>, with no custody token:
  - ALTER TABLE … ADD COLUMN <name> <closed type> [NULL | NOT NULL | DEFAULT <literal, now(), current_timestamp or gen_random_uuid()>], one subcommand;
  - CREATE [UNIQUE] INDEX on plain columns (no expression, no WHERE);
  - COMMENT ON a table, column or index with a string literal or NULL.
- Everything else is attended, with a reason quoting the statement. That covers CREATE TABLE (no routine RLS), functions, grants, policies, views, triggers, roles, settings, DO and SELECT, DML, CASCADE, unqualified names, and auth, storage, realtime, extensions and the system schemas.
- Exit 1 for any unparseable file, or a changed, removed or reordered applied migration, or malformed input. Any crash is also treated as 1 by the consumer contract.
- The reviewed file is host-side only. Entries need a sha256, a reason and a record, and a copy inside the release has no effect.
- 151 tests with regressions for every Council example across the rounds. Rule mutants are killed (zeoconnect's run; I ran no python).
CONSUMER CONDITIONS (for ops' consumer half; restate them in its review):
- K1: run exactly this gate, at this or a later approved head, over the release's supabase/migrations, with the applied set from the host's own record. Exit 0 alone permits an unattended apply. 10, 1, any other exit or a crash means HOLD.
- K2: the host-side reviewed file is writable only by ops or the operator, never by the CD runner acting for a releasing seat. Each entry names a Council record whose subject is that exact sha256. Never read a reviewed file from the release.
- K3: this gate decides only. The apply path (Broker op supabase.migrations.apply, custody design draft 7) is a separate reviewed unit, and so is the live-database event-trigger detector.
P3 (ops note): an unattended CREATE INDEX (not CONCURRENTLY) locks writes on that table while it builds.
verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-23-zeoconnect-223-5c6a31ec-verdict-v1.json (sha256 e0d55bba8f43df705e64ebbc107be577dfcaca7e88f4fb06c7f30eed8235dfef)
