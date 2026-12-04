sow: zeoconnect-ops-SOW-14 (msg-zeoconnect-ops-migrations-cd-joint-v1). Council DESIGN review of JOINT-migrations-in-cd-v1.md at matorclawson/org-zeroemployeeorg@3718e9ff5b797930ebe751e1c85c88b0c34a8a98 (11273 B, sha256 b4bbf5dc5ad876a876481f4208f313c4eb1603825b00a2951a6397119ebe6e3e). Read against decision v3 section 2, the SOW-14 record, #168's rollout conditions, Council's cb_batch v9/v12 reviews, and zeoconnect at 5038c8a9. zeoconnect's G1-G4 and (a)-(d) texts were NOT read (not in Council's dir). Agent-assisted. Verdict id zc-ops-migcd-b4bb-v1.
VERDICT: AMEND. The M0-M6 shape is right (gate, recovery point, apply, readback, clear; rollout untouched until M6; Broker down or control off means HOLD; the consumer holds no credential). Conditions 1-8 are needed in the design before build; 9-10 can land with the build.
1 ATOMICITY. M4 applies 'each in its own transaction', so a mid-apply failure leaves a PREFIX serving under the old app (the batch v9 23/32 mode); #168 requires ONE transaction. Require: BEGIN; SET LOCAL lock_timeout and statement_timeout; pg_advisory_xact_lock; each file plus its schema_migrations row; COMMIT. Any error means ROLLBACK and a report naming the file and statement. The Broker's splitter, transaction boundaries and schema_migrations row format must equal the venue's. A lost connection at COMMIT gives UNKNOWN, never retried; resolved by the next state read.
2 RECOVERY POINT.
(a) 'Verified' = the file re-hashes to the manifest, each table count equals the snapshot count, and the bypass proof is in the SAME statement as the export (otherwise FORCE-RLS tables export ZERO rows and 'succeed'). .apply refuses without a VERIFIED export.
(b) The '<24 h nightly backup' interval has no source in v3 or SOW-14, and loses up to 24 h of writes: keep the per-release export of touched tables, or name the source.
(c) Write the restore procedure (the schema at the last applied version, then the loader), print it in every report, never auto-run, rehearse once on the venue.
(d) Scope: FK-referencing tables; private and vault tables touched; an unexported touched table means FAIL.
(e) The export puts production PII on the internet-facing Broker host: name the directory (outside served paths), the size bound, retention (7 days or until a verified backup) and the deleter.
3 READBACK SPEC (M5). For EVERY object created or altered:
- tables: relowner, relrowsecurity, relforcerowsecurity, relacl;
- pg_policy: cmd, roles, qual, with_check;
- functions: proowner, prosecdef, proconfig, proacl (PUBLIC revoked);
- schemas: nspacl (no CREATE left for definer owners);
- views (security_invoker), sequences, triggers, default privileges.
Preferred: a canonical catalog fingerprint from the venue (OIDs excluded) that production must equal. Keep #168's named checks. Counts under forced RLS carry the bypass proof. WHO runs M5 and the drift check: a Broker operation returning a digest (the consumer has no DB credential); name it.
4 CREDENTIAL.
(a) Decrypt the postgres password only inside the three operations; build the connection from separate params (not a URL); no pool; close in finally; never in the Broker's general engine.
(b) sslmode=verify-full with Supabase's CA pinned ('require' doesn't verify).
(c) The state and export sessions READ ONLY.
(d) tests/test_runtime_identity.py:167 matches only engine.begin()/connect(); widen it to every connect path (psycopg.connect, create_engine) and name the migration module as an ALLOWED entry with its reason.
(e) The postgres connection is reachable ONLY from the three operations; test it.
(f) Bootstrap vs the one-time reset order: say whether the hand-applied bootstrap runs before the reset; who confirms the old password is dead in his env and any .env; the Architect's 'nothing else uses it' must list what was enumerated.
(g) A PostgreSQL DETAIL can carry row values (a unique-violation Key (email)=...): the full block stays in the 0600 custody file; messages carry only SQLSTATE, file, line, position and digests.
5 ENDPOINT. VERIFIED: config.py:284/:298 require :6543 (transaction pooler) for web and broker; broker-egress.nft allows 5432 and 6543 by port only. The three operations must use the SESSION pooler (:5432, user postgres.<ref>) or the direct host (IPv6-only unless the IPv4 add-on). Pin it and refuse :6543 in code with a test; the reachability test says IPv4 or IPv6. Reclassify 0b(c) as VERIFIED for the 6543 requirement (reachability open).
6 HOLD CLASSES. Carry G4's class list verbatim (or pin the message ids plus sha). At least HOLD for:
- DROP; RENAME; ALTER COLUMN TYPE; SET NOT NULL or new constraints on existing data;
- DELETE, UPDATE, TRUNCATE;
- OWNER TO and SET SCHEMA; GRANT and REVOKE; any POLICY change;
- DISABLE or NO FORCE RLS; SECURITY DEFINER create or alter;
- ALTER DEFAULT PRIVILEGES; CREATE or ALTER ROLE;
- anything on the auth, storage, vault or private schemas or on extensions;
- non-transactional statements; and UNRECOGNISED statements (fail closed).
The routine class must be EXPAND-ONLY (backward-compatible with the running release; the deploy rollback never rolls the schema back). supabase/migration_gate_reviewed.json is a Council-routed path, each entry bound to a file sha256, refused if added in the same release as the migration it allows unless Council's verdict covers that head.
7 RE-RUN CONTRADICTION. M1's 'applied but absent from the predecessor's map means STOP' blocks the re-run after a partial or post-apply crash, contradicting section 5. Accept versions in the CURRENT release's map whose applied bytes match (sha over schema_migrations.statements), then apply only the tail or go to M5. Single-flight: a consumer lock, plus the in-transaction advisory lock shared with the hand path; refuse while in flight.
8 BINDING. M6 clears with the BUILT release's migrations_sha256 (#168 condition 3); M4, M5 and M6 name the same release id and digest; a newer feed entry starts its own M0. The Broker takes the files from the pinned release (gold commit, later the signed feed) and verifies venue_result_sha256 and venue_source_commit itself; the consumer's digest is not authority.
9 VENUE ROLE EQUIVALENCE (with the build): production's rolsuper, rolbypassrls, rolcreaterole, memberships and schema ACLs fingerprinted; the venue matches or STOP.
10 OPEN ITEMS to name: restore; readback spec; the M1 re-run rule; who runs drift; UNKNOWN at COMMIT; the concurrency lock; the 24 h source; the bootstrap-vs-reset order.
NOT VERIFIED: zeoconnect's half texts and migration_gate.py; Broker reachability; production BYPASSRLS; the Supabase CA; custody shape-B (not written).
