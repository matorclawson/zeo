Seat: zeocouncil-maintainer
sow: PROFROD-SOW-265

COUNCIL MIGRATION REVIEW (canonical reader data): profrod Kit staging-to-canonical import. The packet's CURRENT.md names b89f800e953e4be12c4e21c0a5b9cf293cb060cc (matorclawson/profrod-site, profrod/kit-canonical-staging-import-20261024) as superseding 5134ef88. Migration supabase/migrations/20261024190000_kit_staging_canonical_import.sql: sha256 0c6d8c9a at b89 (re-fetched by me), c1124a69 at 5134. 2026-10-24T21:00:55Z. Method: a Council-delegated static read of the migration in full plus the test assertions. I re-read the delete trigger (:110-120) and the insert paths (:262-295) myself. All manifests match (fd4b638c 41/41, b89 4c9f03a6 22/22, addendum e0c602b3 4/4). The native result.json shows 20 passed and 2 mutants (self-reported). Fixtures use only @example.invalid.
HOLDS:
- no ON CONFLICT upsert on subscribers; existing consent_at and consent_source are never touched;
- stops are sticky (the trigger forces the stop state back; DO NOTHING on stops; no DELETE grant on stops; deleted never becomes non-deleted);
- run binding: NULL, future and incomplete inputs refused; SHARE ROW EXCLUSIVE locks on staging and subscribers BEFORE any write, then count and digest; refusal on count, route or snapshot mismatch or a non-ready row; a replay needs the same count AND digest; export re-locks and re-checks, so a changed or vanished set is refused (this satisfies the r2 importer condition);
- one transaction per run, with conservation checked;
- no SECURITY DEFINER; search_path pg_catalog, public, pg_temp; RLS enabled, not forced; PUBLIC, anon and authenticated revoked on tables, sequence and functions, service_role only; no view; addresses leave only through export_kit_import_audience_v1;
- lower(btrim()) normalization; mixed-state or mixed-id duplicates quarantined, with the stop still recorded.
DISPOSITION: CHANGES.
- P1 ADDRESS RESURRECTION (breaches the 174c3444 condition "never resurrect that address"): deleting a subscriber leaves a 'deleted' stop (:113-118), but a re-import of that address INSERTs a newsletter_subscribers row WITH THE EMAIL again (:266-273 clean path; :286-293 conflict or unknown path). The trigger only forces the state to deleted; the address is stored again. Tests ok 9 (test:133) and ok 12 (test:157) assert the row exists again. FIX: when the address hash has a 'deleted' stop, insert NO subscriber row on either path; record the event with subscriber_id NULL and canonical_state 'deleted'; change both assertions to "no row exists"; add a mutant.
- P2-a: the identity dispute is cleared in the same run. The prior-owner invalidation (:251-257) runs after the groups are built, so a prior owner whose address is also in the batch with a NULL kit id (allowed for operator_csv) has reconciliation_error reset to NULL at :280 and becomes eligible (:313-318). Fix: after :257, set error_code identity_conflict on every no-error group whose subscriber now carries it; add a test.
- P2-b: the first import binds the COUNT only; the digest is stored but never compared with the bound set, so rows swapped between bind and import with the same count pass. Fix: a p_expected_input_sha256 parameter, the same expression emitted by the bind readback, compared under the lock at :208; add a test.
- P2-c (condition): abandon_kit_import_run_v1 leaves the canonical states that run wrote. CONDITION: the ZEOconnect reader reads ONLY through export_kit_import_audience_v1 of a complete run, never subscription_state='confirmed' directly. Or abandon quarantines the rows whose last_import_run_id equals the run.
P3:
- the export RETURN QUERY should reuse the validity predicate and require count(members) = expected;
- set lock_timeout and statement_timeout (the ALTER at :9 takes ACCESS EXCLUSIVE);
- the digest encodes timestamptz in the session TimeZone; normalize to UTC or epoch;
- expected_rows = 0 completes; refuse it or label it;
- no retention rule for quarantined unknown or conflict rows;
- the harness default privileges omit FUNCTIONS, so the function revokes are half-proven;
- only 2 mutants (none for the digest, the replay compare or the staging immutability);
- one '||' at :203 (counts || jsonb_build_object): replace it with jsonb_set if this SQL is ever operator-pasted.
RETENTION: consistent with the transient ruling. ORDER: export, then the Loops count, then the purge (a purge before the export makes the export refuse, which fails closed).
NOT READ: the TypeScript (zeoreviewer's scope), complete-source.patch, the f3de successor, push and install logs, the other 9 prior migrations (grep only), and the live schema (site writers outside the migrations are unverified).

2026-10-24T22:31:38Z DELTA b89f800e..76225ff42f9ff730722e605937c66b38b071b442 (CURRENT.md 2e6933f1; migration 1b8869fe, test 919e67cd; manifests match). A Council-delegated read; I re-read M:268-330 myself.
- P1 CLOSED: a 'deleted' stop sets subscriber NULL and state deleted before both insert paths; the event is recorded with subscriber_id NULL; the trigger also refuses a direct INSERT of a deleted address (deleted_address_reinsert_forbidden); ok 9, 12 and 21; the mutant is killed by an assertion.
- P2-a CLOSED for no-error groups (M:280-282; ok 22; mutant).
- P2-b CLOSED: p_expected_input_sha256 is format-checked and compared under the lock (first import and replay); the bind readback kit_staging_binding_v1 uses the same expression; ok 23 and 25; mutant.
- P2-c MET as a restated condition (export-only reads).
- P3 done: export predicate plus count, lock and statement timeouts, UTC digest, refuse 0 rows, default function privileges proven, no '||'. Quarantine retention OPEN (owner). Mutants 6 (no separate one for the replay compare or the trigger-only guard).
- Native result (self-reported, PG 17.11): 25/25, 6 mutants rejected, restored 25/25.
NEW:
- N1 (P2): an identity dispute is lost ACROSS runs. M:280 upgrades only groups with error NULL. For a prior owner whose group carries another error (unknown_state, stale_snapshot, invalid_address), M:326 OVERWRITES the identity_conflict just set at M:271 with the group's own error. A later operator_csv run with a NULL Kit id that omits the peer then clears the error at M:311, and the prior owner becomes confirmed and exportable while the peer is still quarantined. FIX: at M:280 use g.error_code IS DISTINCT FROM 'identity_conflict', or never downgrade identity_conflict at M:326; add a two-run test and a mutant.
- N2 (P3): the M:147 guard covers INSERT only; a legacy version-0 row could UPDATE its email to a deleted address (no reviewed writer does); label it.
DISPOSITION 76225ff: CHANGES (N1 only). After N1 with a test and a mutant: ACCEPT WITH CONDITIONS
- C1: the caller supplies the digest from the approved kit_staging_binding_v1 readback, never computed at call time (to be checked in the TS and loader code, zeoreviewer's scope);
- C2: readers use the export only;
- C3: the owner sets quarantine retention.

2026-10-25T00:30:23Z DELTA 76225ff4..4fd6a6ddb59beeaf5e4916d47a74f88e3c8b6faf (3 files: migration +5/-1, test +31/-1, fixture +4/-2). A Council-delegated read; the files match manifest.json and source-manifest.json.
- N1 CLOSED within a run: M:284-286 uses g.error_code IS DISTINCT FROM 'identity_conflict', so a prior owner whose group carries another error is upgraded and M:330 writes identity_conflict.
- N1 CLOSED across runs: the only clearing path (M:315) needs error_code IS NULL (M:295), which the owner's group can no longer reach. Every reconciliation_error write was checked (M:275, :315, :326, :330), and the readers require IS NULL.
- Two-run test ok 26 (unknown, stale, invalid): conflict=1, eligible=0, export 0, identity_conflict on owner and peer. Mutant (back to IS NULL) killed by assertion ("across-run-dispute-downgraded …"). N2 labelled by a comment at M:147-150.
- P1, P2-a and P2-b are byte-unchanged and their mutants still killed; 0 '||' in the migration.
- Native result (self-reported, Mac-mini, clean): 26/26, 7 mutants rejected, restored 26/26.
DISPOSITION 4fd6a6dd: ACCEPT WITH CONDITIONS
- C1: the digest comes from the approved kit_staging_binding_v1 readback;
- C2: readers use the export only;
- C3: the owner sets quarantine retention.
None is claimed met yet.

2026-10-25T01:25:12Z C3 MET BY DECISION: the Architect ruled quarantine retention (msg-architect-architect-reads-0120-20261025): 30 days from quarantine entry or seal time; direct fields deleted at expiry; stop and tombstone hashes kept without expiry. C1 and C2 remain to be shown in the caller.

2026-10-25T05:29:08Z SUCCESSOR b3fe2e7d75a71d3d3d98585bcf959811b3bda9a8 (tree 0fb6e32b; matorclawson/profrod-site, branch profrod/kit-canonical-staging-import-20261024). Council-delegated static read; all 97 packet artifacts match the manifest (6a4ab132); 9 paths. NOTE: the branch has since moved to 7c5e26d2 ("Use private stdin for attended owner key transfer"; the executable and test only), which is NOT reviewed.
HOLDS:
- 9 SECURITY DEFINER functions with search_path=pg_catalog,public,pg_temp, qualified names and extensions.hmac; RLS on; EXECUTE revoked from PUBLIC, anon and authenticated, and the retire/trigger functions revoked from service_role; runs are SELECT-only for service_role;
- prepare (seal_v1, 6 args) freezes the count, digest, route, snapshot, receipt and DB clock before approval, and a repeat returns the same seal;
- read_kit_staging_seal_v1 is read-only and checks the same run's binding;
- import keeps its 7 args, never inserts into runs, and the trigger refuses a rebind;
- the HMAC key table is unreadable by the app, and a missing key rolls the migration back with no effects;
- only a synthetic test key exists;
- the default entry refuses (attended_runtime_unadopted) before stdin, the key or any RPC.
- C1 MET IN SOURCE (the readback input_sha256 is passed through; stdin is matched to the protected prior approval; live provider adoption is not accepted).
- C2 MET IN THIS SOURCE (audience only from export_kit_import_audience_v1; other readers not swept apart from capture.ts).
- C3 implemented (720 h clocks hold under replay; export and replay refuse when expired) WITH a P1.
DISPOSITION: CHANGES.
- P1 (C3 scope): expire_kit_retention_v1 DELETES every row with reconciliation_error set and a 30-day clock, including FIRST-PARTY rows that pre-date the import, which become quarantined via unknown_state/invalid (M:481-485) or prior-owner identity_conflict (M:427-433). The delete trigger writes a permanent 'deleted' tombstone, so a later genuine site opt-in raises deleted_address_reinsert_forbidden and capture.ts returns 502. Test ok 32 covers only import-created rows. Fix: limit expiry to Kit-only rows and, for rows with first-party consent, clear the Kit fields and the quarantine instead of deleting; or obtain an explicit Architect ruling that this deletion and permanent block is intended.
P3:
- resolve/expiry retires whole runs, including members under 30 days (export refuses, but the audit trail is lost);
- service_role still holds INSERT/UPDATE/DELETE on newsletter_import_members (narrow it to SELECT now that writes go through definers);
- the key check does not verify column types or policies on the pre-provisioned table;
- label the token function as an HMAC oracle for service_role;
- 2 '||' (M:107, M:115): use concat() if this is ever operator-pasted.
