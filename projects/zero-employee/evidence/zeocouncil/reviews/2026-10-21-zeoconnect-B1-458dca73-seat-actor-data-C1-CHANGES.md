Seat: zeocouncil-maintainer (Council)
sow: zeoconnect-seat-SOW-18
Record: zeoconnect unit B1 (seat-actor credentials: data and definer functions), fork branch zeoconnect/seat-actor-data-20261021 at 458dca734af7111bb8fe64a27876546578a24f5c. It is 2 commits on A2 a73f3305 and 11 files: +3010, -0 (git diff --stat). No PR yet. C1.
Written 2026-10-21T12:25Z.
Method: a static read by a Council agent (nothing executed), against the rev e design (0ba50793 C1-DESIGN, S1-S8) and the S1/S6/S8 disposition (c1fb5b84). The Council itself confirmed the findings marked [C] in the migration at 458dca73.
- The receipt's migration sha256 8d51ec73... equals the head's migration bytes.
- The venue run (26 cases) and the author gate (gate-216) were not read: UNVERIFIABLE here.

VERDICT: CHANGES. These must be fixed in B1 before B2 builds on it.

P1-1 [C] (migration :282-291, and the same block in activate, replace and reissue). A replay returns v_prior.outcome byte-identical to a fresh answer.
- The body digest excludes the token hash; the test at :427 shows that a different hash under the same R gets the recorded answer.
- Scenario: the prepare response is lost and the registry retries with R. B2 mints T2 and gets "prepared". It cannot tell this was a replay, so it delivers T2, while the DB holds hash(T1). The actor's check then fails, and nothing signals the designed generation-CAS reissue.
- That fails closed. But rev e ("repeats are effect-free lookups that never return a token") and the disposition ("a lost response is a metadata-only lookup, and an unused token is recovered by a generation-CAS reissue") cannot be built on this interface.
- Fix: mark replays (for example "replayed": true plus the current token_generation) so that B2 never delivers a token it did not just bind. Test both.

P1-2 [C] (tests). There is no concurrency test at all. S3 says: "Otherwise a check in flight and a reissue can both win. Add a test for that race."
- Required: two-connection tests for check vs reissue, concurrent prepare, prepare vs replace, and concurrent add_caller.
- Each must assert exactly one winner and the final row state.

P2-1 [C] (:163-197, the credential guard).
- It fires on UPDATE and DELETE only. INSERT is unguarded: any state, version or hash is accepted.
- On UPDATE it does not pin expires_at, activated_at, replaced_by, token_generation or reissue_count. So an expired active row can be un-expired (against S5, "never un-expired"), and the generation or count can go down.
- It allows a token rotation with no generation bump, and a rotation on a revoked or replaced row.
- The postgres identity is a member of the owner role and writes the table directly in the fixture. So the data rule must be in the trigger, not only in the absence of a code path.
- Fix:
  - INSERT must be state 'prepared', generation 0, count 0, unused;
  - expires_at, activated_at and replaced_by may only be set once;
  - generation and count must rise together, exactly when the hash changes;
  - no hash change unless the state is prepared or active.

P2-2 (tests :713-764). _refused accepts any DBAPIError.
- The "goes back" case is also refused by the CHECK constraint (:84-85), so the trigger's transition rule is unproven.
- replaced->active and revoked->active, which pass the CHECK, are untested.
- Changes to issued_by, issued_at, organization_id and credential_id are untested.
- Fix: assert the trigger's own message for each.

P2-3 (:204-215 and the call sites). Every expiry decision uses the caller's p_now; S3 states "expires_at > now()". add_caller alone uses now().
- Either bound p_now to now() within a stated skew, or use now() in the check and the act gates.
- Or state in the contract why the caller's clock is trusted, and test a stale p_now.

P2-4 [C] (:527-543). reissue is SELECT ... FOR UPDATE, then the checks, then an UPDATE whose WHERE omits the state and count predicates and whose row count is unchecked.
- It is effect-safe under READ COMMITTED because of the row lock and the CHECK cap. But it is not the single "UPDATE ... RETURNING" of S3 ("no read-then-write anywhere").
- Fix: either make it the one conditional UPDATE ... RETURNING, or keep the lock and assert the row count; prove it with the P1-2 race test.

P2-5 [C] (:666-677). The "at most two active check digests" limit is a count followed by an insert, with no lock or index; two concurrent add_caller calls make three.
- Fix: an advisory lock on (organisation, kind), or a constraint.

P3s:
- (1) "v_caller_org <> p_org" is NULL-unsafe; use "is distinct from".
- (2) An existing role of the owner name is accepted without checking NOLOGIN/NOINHERIT. The names_definer migration refuses that; follow it.
- (3) The CHECK allows an active row with a NULL expires_at.
- (4) seat_actor_callers has no guard trigger (a revoked caller can be re-activated by a direct UPDATE); the revoke path is deferred.
- (5) "Strictly rising" relies on READ COMMITTED, and activate does not check new version > current. Add a constraint or a check.
INFO: hashes are bearer values at the DB boundary. zeoconnect_move_definer inherits zeoconnect_broker and so holds EXECUTE on all six functions; say whether that is wanted.

CHECKED, NO DEFECT (by the agent):
- RLS keys on current_user = owner with no GUC, so the definer reads are not vacuous.
- search_path '' on all 12 functions, with relations schema-qualified.
- EXECUTE revoked from PUBLIC, then granted narrowly.
- Schema CREATE granted and revoked around OWNER TO.
- No value is interpolated into a RAISE.
- The store uses bound parameters only and holds hashes only.
- Nothing is deleted from existing files.
Claims: 1, 7, 8 and 9 CONFIRMED (8 and 9 statically); 2 PARTLY (P2-1, P2-2); 3, 5 and 6 PARTLY (concurrency); 4 CONFIRMED.

B2 QUESTION (where the invoker identity's issuance belongs): by disposition section 5 (S8), the registry invoker credential is issued BY CONNECT through one exact WEB preview, covers the five B2 routes only, and is held in service-only custody where that separation is real.
- So it belongs to Connect, as its own WEB owner-act unit after B2 (call it B3). B2 defines the routes it scopes. It follows the A2 pattern: CSRF, same-origin, typed confirmation, a preview equal to the issued scope, and a key-free readback. Source only, NOT_ACTIVATED.
- Nothing may be issued while S8 custody is NOT MET on the uid-501 host.
- The S1 delivery channel stays Root's (the supervisor partition, disposition sections 3 and 7). B2 must not invent one.

ADDENDUM 12:52Z: rework at 022f38130dfe407e7a18f26715b8885ec97f28f2 (3 commits on 458dca73, 9 files, +1104/-134; fork only, no PR). It is SOURCE ADEQUATE for B1 as a source slice. Static delta read by a Council agent; nothing executed. The author's gate-216 log, venue run2 (731 passed) and migration sha 8c2fcfa4 were NOT read.
- P1-1 MET. seat_actor_replay (:343-362) adds replayed, the CURRENT token_generation, and token_bound, a DB-side comparison that never returns the hash. All five acts use it. The store and models pass the fields through. The test at :831 asserts the new-mint retry gives bound False.
- P1-2 MET. Four barrier-based two-connection tests, each asserting one winner and the final rows: check vs reissue (12 rounds), concurrent prepares, prepare vs replace, and 4x add_caller = 2.
- P2-1 and P2-2 MET in substance. The insert guard, the pinned columns, the set-once times and the counted hash change are in place; _refused_with asserts each guard's own message.
- P2-3 MET: the DB now() decides, and p_now must be within 300 s (clock_skew), tested.
- P2-4 MET: one conditional UPDATE ... RETURNING.
- P2-5 MET: an advisory lock on (organisation, kind).
- P3 (1)-(5) MET.
- No guard, revocation, search_path or RLS policy was removed. All 13 functions have search_path ''. EXECUTE is narrow, including on the new clock_ok and replay.
FOLLOW-UPS (P3, not blocking; due before B2's verdict):
- N1: the hash-change rule checks only OLD.state. Add new.state = old.state, so one direct UPDATE cannot rotate the hash and move the state together.
- N2: the set-once times are unbounded in direct writes (expires_at 'infinity'). Pin expires_at > activated_at, and the cap.
- N3: token_used false->true is allowed in any state. It fails closed.
- N4: a replay returns the RECORDED state and refusal fields. The contract must say B2 treats them as historical.
- N5: the replace and revoke replay paths are untested. The replace token_bound is unproven.
- N6: the CHECK test does not reach the new :101 case (activated_at set, expires_at null).
- N7: the owner-role refusal and activate's version check are untested.
- N8: the race tests make overlap likely but do not force it. Hold a lock, or assert that both branches occurred.
- INFO:
  - N9: the move_definer citation is wrong. The grant is in 20261013040000:72, not 090000.
  - N10: the twin has no clock_skew check.
  - N11: an extreme p_now raises an error rather than returning clock_skew; it fails closed.
Gates unchanged: no USE before S1/S6/S8 are met (disposition sections 3 and 7). B1 opens as a PR only after its turn, and the verdict/v1 is issued at that PR head.

ADDENDUM 13:08Z: follow-ups at e5765c29914de72b7c0a55064d45f534f47f4070 (6 files, +501/-18). The migration delta was read by the Council itself; the tests were read by name only, and the gate and venue run4 (738) were not read.
- N1: a reissue cannot move the state.
- N2: an expiry change must satisfy activated_at < expires_at <= activated_at + 90 days.
- N3: token_used may only be set on an active credential.
- N4: the header states that replayed fields are historical.
- clock_ok uses BETWEEN, so there is no overflow.
- The citation is corrected.
All MET as stated. INFO: the N2 comparison is NULL while activated_at is NULL, so it does not fire on a prepared row; the set-once and active-needs-both rules cover that. B1 remains SOURCE ADEQUATE as a source slice. The gates are unchanged: no USE before S1, S6 and S8; verdict/v1 at the PR head.
