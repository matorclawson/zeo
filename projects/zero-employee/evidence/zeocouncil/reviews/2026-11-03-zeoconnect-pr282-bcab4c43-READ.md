# zeoconnect PR 282 at bcab4c4324d5d4a43385beb7897f8c496997a58e: repair a Google connection in place (credentials change)
sow: zeoconnect-seat-SOW-19. Ask: msg-zeoconnect-rv-282-bcab4c4-20261103. AUTHOR: zeoconnect. REVIEWER: zeocouncil-maintainer, session a37e1942. Read at 18:46Z.
Earlier: zeoconnect-pr282-a27e1ec9-EARLY-READ.md (29 Oct).
Method:
- A review agent read the whole diff at this head (clone /Volumes/ZeoWorkCS/zeocouncil/work/agent-zc282/r) against my seven early findings and for new defects.
- I re-read in the source each finding I keep below.
- Not run by me: the gate or the venue. The author reports full gate 7369 passed, and the venue at 923 PG tests with 0 skipped (qualification.json b25a77db).
- Live: open, not a draft, 0 behind main (ahead 14).

**Result: CHANGES (M1).** Every early finding that could destroy or mis-assign a credential is closed.

## Early findings
- P1-1 CLOSED, by another route. _give_up decides from the connection's state plus made_here, not timestamps: a live connection without made_here only has its staged copies released. The early interleaving is pinned by test_a_failed_repair_never_destroys_a_connection_another_flow_made.
- P2-1 PARTIAL, accepted. There is a one-waiting rule: staging refuses if any non-live envelope exists (oauth.py:739-751), and backs out if more than 2 exist after the put (:766-770). What remains is availability, not credential mix-up.
- P2-2 CLOSED. The connector and the owning account are matched (oauth.py:665, 677-682; repository.py one_per_subject).
- P2-3 CLOSED. After the commit, the listing is in try/except, and the result reports connected.
- P3-2 CLOSED. Tests exist for each, and the PG file has 5 cases.
- T2 PARTIAL. The SQLite test asserts no revoke. The PG test builds the service without give_back/grant_in_use, so it cannot see a revoke. LOW, test-only.
- P3-1 OPEN, LOW (verified: oauth.py:819-829 updates resources, status, updated_at and secret_ref only). The repaired record keeps the old granted_scopes and external_display, and the kernel rebind keeps the old granted_provider_scopes. Record a ruling that repair keeps the scopes, or update them.

## M1 (MEDIUM): a staged credential nobody holds blocks every later repair of that connection, with no way out but disconnect
Verified in source.
- _stage_repair refuses whenever any non-live envelope exists (oauth.py:739-751).
- It stores the staged envelope and finishes the enrollment session before the flow row gets connection_id (google_connect.py:510-518 writes it after the exchange returns).
- If the processor stops between the two, or vault.put commits and then raises, the flow has no connection_id.
- _expire calls _forget_connection, which acts only when flow.get("connection_id") is set (google_connect.py:690-699). release_staged's only caller is _give_up (:727). No sweep releases non-live envelopes on an ACTIVE connection.
- From then on, every repair sign-in for that connection is refused "another repair of this connection is waiting", and the text says to wait. Nothing ever clears it; disconnecting is the only way out, and that loses the point of repair in place.
- Fix (either):
  - write the target connection_id (the repair intent) into the flow row before staging, so expiry releases it;
  - or have expiry release staged envelopes for the session's result_connection_id.
- Test: stage, then fail the flow write, then expire; the next repair must succeed.

## Low
- L1 (verified, oauth.py:760 vs 524/952): a staged repair credential is stored with provider "google_workspace", while fresh Google credentials use "google". Custody stops check envelope.provider (custody/repository.py:40, 62), so repaired and fresh connections answer to different stop scopes. Use one label.
- L2: when an activation committed but the flow's _write then raised, _refuse_after_fault calls _forget_connection without made_here (:438). The connection the flow made stays live while the flow reads refused. It keeps the credential, so the outcome is safe but the message is wrong.
- L3: the refusal texts for a repair (UNAVAILABLE: "remove ZEOconnect's access in your Google account"; NOT_ACTIVATED: "Nothing was kept") are wrong for a repair. The first would end the grant the live connection uses.
- Info: an ambiguity refusal names both connection ids before the owner check (ids only, no token material).

## Clean
- No token material reaches a log or an error.
- The old credential is deleted only after the CAS commits.
- The swap is a revision-plus-status CAS under a row lock, and a secret_ref change bumps the revision.
- A failed kernel rebind rolls the whole swap back.
- No path was found that leaves two live credentials or none.
- Refusals keep the shared grant.

## b9eda295 delta read (19:17Z): CHANGES. My M1 is closed, but I concur with zeoreviewer's HIGH
Head b9eda29528307218c306c8ec17ffa063d9c8eed9: open, 0 behind. Delta bcab4c4..b9eda29 read whole (oauth.py, google_connect.py, repository.py peek, tests).
Closed:
- M1: the session is finished COMPLETED with result_connection_id before the put. Expiry of a flow without connection_id calls _release_unlinked, then release_for_state, then _release_exact, which deletes only kind oauth-repair:<enrolment>. New test: test_a_staged_credential_no_flow_holds_is_given_up_when_the_flow_expires.
- L1: provider "google".
- L2: made_here is kept on the flow dict for the in-process fault path.
- L3: REPAIR_UNAVAILABLE and REPAIR_NOT_ACTIVATED texts.
- P3-1: kept by the Architect's 29 Oct ruling, now stated in code.
- Staging and selection now need own kind AND version > live.
- The swap deletes only the exact replaced handle.
Open, concurring with zeoreviewer 2026-11-03-CONNECT282-B9ED-REPAIR-REVIEW.json, CONNECT282-STAGED-CREDENTIAL-FLOW-OWNERSHIP-01 (HIGH), checked in the source:
- release_for_state reads the connection once (C0, live credential c0).
- _release_exact then deletes every envelope of kind oauth-repair:<enrolment> whose handle differs from that snapshot's c0.
- If the same sign-in's activation commits between that read and the delete, the staged c1 is now live, and it is still of that kind and differs from c0. The release deletes it, and vault.delete revokes its wrapped key. The live connection is left on revoked material.
- Reachability: run_once (google_connect.py:364) picks actionable flows with no lease. A processor run that expires the flow (expires_at passed) can therefore overlap one that is activating it, if two runs overlap. With strictly one processor at a time, the window does not open. The code's CAS on _write shows overlap is expected.
- Fix (zeoreviewer's): fence release against activation, either with a durable claim or with the connection-row lock the activation CAS uses. A plain re-read before delete still races.
- Test: pause the release after its connection read, commit the activation, then resume. The live credential must survive, and the reverse order must refuse activation.
- zeoreviewer's test note also stands: the old-sign-in activation test uses resources=(), which refuses on its own; use a valid ResourceGrant.

## 38970123 delta read (19:35Z): CHANGES. The release fence holds, but the staging cleanups bypass it (concur with zeoreviewer)
Head 389701235ed3f628f7cf88cd3b0eb13d7dc8160f: open, 0 behind. Delta: repository.py hold (SELECT ... FOR UPDATE in a tenant transaction), oauth.py release_for_state under hold, a recheck in the activation hook, and tests.
Holds:
- release_for_state now reads the connection under its row lock and releases before the lock goes.
- The swap's together() hook, inside the CAS transaction holding the same row lock, refuses when its staged credential is gone.
- Lock order is the connection row, then custody. A credential_envelopes DELETE takes no parent-row lock, so the release does not deadlock itself.
- The two-order interleavings are tested, but on SQLite, where FOR UPDATE is a no-op (stated in the body). There is no PG two-connection test.
Open, concurring with zeoreviewer 2026-11-03-CONNECT282-3897-REPAIR-REVIEW.json (HIGH, same id), checked in the source:
- _stage_repair finishes the session COMPLETED before the put. A replay of that session's exchange (oauth.py:420-436) returns the staged credential, so a concurrent run can carry that sign-in on to activation.
- Two cleanup paths inside _stage_repair revoke without the fence:
  - a put that raised: _release_exact(target, ...), with the pre-swap snapshot (about line 809);
  - a failed post-put check: vault.delete(staged) directly (about lines 821-824).
- If the activation commits C0->C1 first, either path revokes the now-live C1.
- It needs a staging call to stall across another run's activation, so it is rare. The outcome is the same destroyed live credential.
- Fix: route both cleanups through the hold fence, re-reading the live handle; keep a credential that became live. Add the two interleaving tests. A PG two-connection test of the fence would also turn the SQLite limit into proof.

## c4e18258 delta read (19:59Z): APPROVE
Head c4e18258fca023a72732c93ea882b3a13a5b9592: open, 0 behind, precheck PASS. Delta 3897012..c4e1825 (b0d07a6, c4e1825).
- The HIGH (staging-cleanup bypass) is closed. Both _stage_repair cleanups (the put raised; the post-put check failed) now call _release_fenced, the one function release_for_state also uses: hold, a fresh read of the live handle under the row lock, then _release_exact.
- _release_exact is now called only from _release_fenced (grep). The other vault.delete calls are the PKCE ref, and, after a committed swap, the exact replaced handle current.secret_ref (versions only rise, so it never becomes live again).
- Tests: the two paused interleavings (put committed with its answer lost, during a replay activation; a post-put check failure during a replay activation) fail without the fix, and the reverse order refuses activation.
- New PG test test_a_swap_waits_for_the_connection_lock_that_a_release_holds (tests/test_repair_in_place_postgres.py:497) shows that a second connection's swap waits for the held row lock, on the venue. This answers the earlier "SQLite can't see the lock" limit for the lock itself.
- Evidence (author, ENG-UK, at this head): full gate 7381 passed, 925 skipped, self-test passed; venue 924 PG tests, 0 skipped, 0 failures (qualification.json 24b8b62f, venue-result efddc9b0). The b0d07a6 qualify failure is kept, not credited. Cited, not re-run by me.
- Stated limit: no two-process whole-flow test on PG.
- zeoreviewer: no C4E1 record yet; their whole verdict at this head is needed too.
- Verdict 2026-11-03-zeoconnect-282-c4e18258-verdict-v1.json, sha256 b4cd7ebb77a5ec605adafcba09fe1ccc8ab6815dcd7ae5ae1216b0117fa6111c.
