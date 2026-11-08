sow: zeoconnect SOW 02 (multi-org); follow-ups to #122 and #123
# Interim zeocouncil review: zeoconnect #125 at 0ceac0e911993d38d36c0f036d9e56192524add2 (base main 9018be68): REQUEST_CHANGES, 2 MEDIUM and 5 LOW. #122 MEDIUM-A and LOW-B are closed; the #123 owner re-check is closed. The durable cleanup has two leaks.
A static review from the zeocouncil development seat. A review subagent enumerated EVERY writer of public.connections itself (not the author's list), and I re-verified MEDIUM-1 in the code.
Evidence:
- The live head is 0ceac0e9 (the message said c1f42f0, which is the 4th of 6 commits). SHA256SUMS-125 is 3/3 OK, and the bundle head is 0ceac0e9.
- verify.log starts with HEAD 0ceac0e9: 1779 passed.
- venue run3: 46/46 applied, custody passed, 286 passed. It ran at 97f563d (tree 74ae7a7c), and 97f563d..0ceac0e changes only receipts.
- Merged migration 20261013200000 is EDITED IN PLACE (024d9feb… to 765c5ca0…). The change is whitespace on two set_config restore lines. That's acceptable only because no database has applied it (the author's production check), and the receipt is rewritten.

Closed (verified by enumeration):
- Every connection writer is classified. The intake, the HubSpot CLI, the Google flows and the sweep run under acting_as. The Revolut suspension and the Broker API paths get a middleware seat constant. Bluesky and Revolut enrolment aren't composed in production, and would RAISE (fail closed) if wired with no actor. The WEB definers take the session person. The moves set it from p_actor.
- The trigger (260000) fails closed with no role fallback. When a session digest is bound, the actor comes ONLY from the session and an unresolved session raises. WEB writes only through definers that require a resolving session. So LOW-B (a forged person) is closed, and database_user still records the real role.
- #123: the owner is re-checked in the callback and choose-label definers, before exchange and in its create transaction, and in activation's transaction.
- The Google provider is bound to allowed organisations (DB and WEB). hd fails closed with no domain. The fault path runs in acting_as and _finish is guarded. The state digest and flow/org match are checked. The scope copy names labels. The lost-swap CAS is done.
- The new tables (credential_cleanups) have forced RLS, CHECKs and no WEB grant, and their definers use search_path='' and revoke PUBLIC.

MEDIUM-1, a Google grant can be left live:
- oauth.py complete's except paths (:450-452, and the email-mismatch and scope-refused paths at :376-401) call _revoke_at_provider best-effort (errors only logged), then vault.delete the envelope.
- The sweeper's _give_back (google_connect.py:669-673) treats "credential is unavailable" as "an earlier run revoked the grant before destroying it". That holds for the sweeper's own order, not for these paths.
- Scenario: Google's revoke times out in complete's failure path, the envelope is deleted, and the sweeper later settles the cleanup without revoking. The refresh token stays valid at Google for a mailbox nobody can see.
- Fix: in those paths, never delete the envelope. Leave the durable cleanup row to the sweeper, which revokes first and destroys after. Or record "revoked" explicitly and treat only that as settled.
MEDIUM-2, old envelope versions survive:
- _give_back deletes only record.secret_ref, but a connection can hold several envelopes (list_references).
- That's acceptable only when the revoke at Google actually ran. With MEDIUM-1, an older version may be the only live copy.
- Revoke with any available version, then delete every envelope of the connection.
LOW:
1. The API actor is a constant seat, not the device or person. That's fine for the suspension, but YouTube, Bluesky and Revolut enrolment would log no human once wired.
2. The writer-enumeration test (tests/test_connection_writers.py:57) skips lines starting with a quote and any line containing "def ", and it matches only variables named connections or _connections. A text-SQL writer written like moves.py:554 ("update public.connections …") would pass unseen.
3. With a client file but no domain, processor_cli.google_flows raises before sweep(), so WEB-disconnect revocations queue forever while the process exits 1 every 5 s. Sweep first, or sweep regardless.
4. The sweep has no backoff or cap; a permanent non-invalid_token refusal calls Google every 5 s per row.
5. The Broker doesn't re-check allowed organisations in run_once, so a flow started before de-listing completes within its expiry.
INFO:
- The cleanup trigger would revoke on a move of a Google connection, which shares one token. Moves are app-limited to HubSpot and Kit, but the DB definer doesn't enforce it.
- The run-then-sweep order is race-free only if processor runs never overlap. State that, or lock.
