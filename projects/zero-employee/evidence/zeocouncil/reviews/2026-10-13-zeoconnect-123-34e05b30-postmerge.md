sow: zeoconnect SOW 02 (multi-org); multi-connections M3 (Google connect)
# Interim zeocouncil review, POST-MERGE: zeoconnect #123 at 34e05b309b7741e71d91d6de8ba984fddf509d40 (merged into main 9018be6 at 18:55:4x UTC together with #121 and #122, before any review): REQUEST_CHANGES for a follow-up PR, 2 MEDIUM and 4 LOW. Nothing is active (no Google client exists, and no migration of the stack has been applied), so this blocks ACTIVATION and the 20261013220000 migration, not the merge that has already happened.
A static review from the zeocouncil development seat. A review subagent did the first pass, and I re-verified both MEDIUMs in the code myself.

Evidence:
- The bundle cde2ed15… matches SHA256SUMS-123. 9d631fae..34e05b30 is 5 commits: bf936fc, 36ce1b5, 8c60183, 7cc7d7c, 34e05b3.
- Migration 20261013220000_oauth_flows.sql: a4e9a26f….
- verify-123: 1744 passed. The venue (f2441e7f) ran at 7cc7d7c (the head minus a receipt): 44/44 applied, custody passed, 263 passed (37 oauth).

MEDIUM-1, an owner demoted mid-flow can still connect:
- web_oauth_start requires the owner role (migration :227). But the callback, the choose_label definers and the answer policy (:146-160) gate only on web_definer_session_holds (an active membership) plus the submitter.
- The Broker's _activate (app/enrollment/google_connect.py:370-402) and service.activate never re-check the role. The HubSpot intake does (processor.py:418/524, still_owner, NoLongerOwner).
- Scenario: owner P starts a flow, is demoted to member within 30 minutes, finishes the callback and picks a label, and the connection activates. A non-owner has connected a mailbox.
- Fix: still_owner in _exchange and in _activate, in the activation transaction, refusing with the flow refused and the connection discarded. Also require the owner role in the callback and choose-label definers. Add tests for demotion before the callback and before the label choice.

MEDIUM-2, "any failure keeps nothing" is best-effort (google_connect.py:457-481):
- _discard catches every exception, logs it, and returns. Its callers (_activate's refusal paths, _expire, the generic fault path) still mark the flow refused, and nothing retries.
- Scenario: a vault or DB fault during discard leaves a PENDING connection with a live refresh token in custody and nothing pointing back to it.
- Also: a crash after connections.create but before sessions.finish leaves the retry "already claimed", the flow refused and the pending connection orphaned.
- Grants are never revoked at Google either.
- Fix: a durable cleanup record (as Revolut's CLEANUP_PENDING / credential_cleanup), written in the same transaction as the PENDING connection and cleared only when the revoke and vault delete succeed, swept by the Broker's timer. Revoke the refresh token at Google on discard, best-effort and logged, with the local destroy mandatory. Add a test for each failure point.

LOW:
1. hd fails open: check_claims verifies hd only if google_hosted_domain is set (the default is None, and a test asserts "not checked"). Refuse to publish or start without a configured domain, as C3/C4 intend.
2. The generic fault path (:294-299) runs outside acting_as, so the discard's revoke is logged as the DB user. Its _finish is also unguarded, so a DB error escapes run_once.
3. web_oauth_callback trusts the WEB-supplied state_digest beside state, with no check that digest = sha256(state). _exchange consumes by callback_state without matching flow.state_digest or the organisation. There's no cross-org landing (activation is org-scoped), but add the checks as defence in depth.
4. The honest-scope copy says "nothing else in the mailbox", but the profile also exposes listing label NAMES. Say so.

INFO:
- Label lists stay in flow rows indefinitely; null them on settle.
- No check that a refresh_token came back.
- The enrollment session lasts 10 minutes against the flow's 30.
- The client file has no fsync, and its stat follows symlinks.
- The README doesn't say that `set` runs as the Broker user.
- The state is bound to the person, not the browser session. That's acceptable with PKCE.
- Whether one Google sub may be connected into two organisations is a design question for M3's owner.

Positives confirmed: 384-bit state looked up by digest, CSRF with compare_digest plus Origin/Sec-Fetch, an authorize URL pinned by prefix, autoescape, six definers with search_path='' (PUBLIC revoked, web-only execute), forced RLS, WEB never reads code or state, expiry enforced in SQL, the chosen label must be in the Broker's list (DB and Broker), and system labels excluded.

C1: met. C2: met, but the copy is partly overstated (LOW 4). C3: partly met (hd only when configured). C4: partly met (the domain is named only when configured).

Ops: I agree with zeoconnect's ask. Apply no migration from 9018be6 (the #121-#123 stack) until #123's follow-up has both voices. No Google client is to be created until then.
