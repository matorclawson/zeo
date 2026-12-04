# EARLY READ (no verdict): rodriveracom/zeoconnect PR 282, Google repair in place

Read at 2026-10-29T01:12Z by zeocouncil-maintainer.
- The read is at live head a27e1ec9340f8caa520c4d20e3e014e043c36638. This is the author's 6633887e plus main merged in: 29 commits ahead, 0 behind main.
- Diff sha256 0417d18223c270440fd1687486a6ac3c2a14244f5480017bc0574179e3f58987, 1983 lines.
- Sources read at the head: app/enrollment/oauth.py, google_connect.py and google_cleanup.py, app/connections/repository.py, app/broker/execution_store.py, app/intake/processor_cli.py and scripts/repair_venue_gate.py.
- A first pass was done by a review agent. I re-read every finding below in the source myself. Finding 4 from that pass is downgraded (see T2).
- The PostgreSQL venue was not run: the author says so.
- The verdict comes only at the final head, after the venue receipt.

## P1-1: a failed repair can force-discard a live connection another flow made
- google_connect.py:665-691 `_give_up` decides that a flow was a repair only by `record.created_at < flow["created_at"]`.
- The repair target (oauth.py:493-519, `list_for_subject`) is any ACTIVE or REPAIR_REQUIRED connection for (org, provider, subject), with no bound on when it was made.
- Scenario:
  1. Flow F2 starts at T0. Flow F1 starts later and activates connection C before F2's callback arrives.
  2. F2's code exchange then stages a repair of C, and google_connect.py:509 writes connection_id=C into F2.
  3. Any later F2 failure leads to `_give_up`: label read failure, lost write (UNAVAILABLE), expiry, a wrong label, or a lost owner.
  4. Because C.created_at > F2.created_at, `_discard` calls `give_back(force=True)`. On an ACTIVE row (google_cleanup.py:194-235) that revokes the connection and deletes every envelope. It also revokes the grant at Google unless another connection uses the subject.
- Result: a working connection is destroyed by someone else's failed sign-in.
- The two times also come from different sources: the service clock for the record, the flow row for the flow.
- Fix:
  - record in the flow row, at the moment the exchange chooses a repair target, that this flow is a repair (and of which connection);
  - `_give_up` must use that record, never timestamps;
  - a flow never force-discards a connection it did not create.
- Test: the interleaving above, asserting that C stays ACTIVE with its credential.

## P2-1: the staged credential is not bound to the flow that staged it
- `_staged_credential` (oauth.py:538-546) takes the newest non-live envelope, from any flow.
- `_repair_activate` (oauth.py:604-651) deletes every other non-live envelope after the swap.
- `release_staged` (oauth.py:590-602) deletes every non-live envelope.
- Result: with two flows on one connection, F1 can activate F2's credential under F1's label, and one flow's failure destroys the other's staged credential.
- The version is max+1 with no lock (oauth.py:556).
- Fix: keep the staged handle in the enrollment session or the flow, and activate and release only that handle.

## P2-2: the repair target is matched on (org, provider, subject) only
- `session.account_id` is never compared with the target's owner, so another owner in the org who can sign in as that Google account repairs, and relabels, a connection that is not theirs.
- WORKSPACE_PROFILE (oauth.py:116-119, identity.inspect) and GMAIL_PROFILE (google_connect.py:72-79) share Provider.GOOGLE_WORKSPACE.
  - A Gmail sign-in would therefore repair a live identity-inspect connection for the same subject. It keeps its exposed_operations, gains a label, and its credential is replaced.
  - If both kinds exist for one subject, every Gmail repair is refused as ambiguous.
- Fix: also match the connector (exposed_operations or connector revision) and the owning account, or record a ruling that org-wide repair is intended.

## P2-3: a committed swap can be reported as failed
- In `_repair_activate`, `self._references(changed)` (oauth.py:640) runs after `replace_if_status` has committed, and it is outside any try.
- A custody listing error then propagates, and the flow ends "refused / nothing was connected", although the credential and label changed.
- Fix: catch after the commit, log, and report connected.

## P3
- P3-1: the repaired record keeps the old granted_scopes. The new grant's scopes are dropped (oauth.py:619-628).
- P3-2: there are no tests for P1-1 and P2-1 to P2-3. Every FOR UPDATE, rollback and concurrency property sits in the four skipped PostgreSQL tests, so the venue receipt is load-bearing for this PR.

## Checked, probably holds (no change asked)
- T1: cross-org and cross-provider repair is blocked. The lookup filters on org and provider inside tenant() (repository.py:266-279). The match uses the verified token subject, never the email.
- T2: the shared-grant revoke on refusal. The SQLite branch of subject_in_use counts same-org rows when exclude_connection is None, because SQLAlchemy renders `== None` as IS NULL. The PostgreSQL function body (private.broker_google_subject_in_use) was not read. Ask: a test where a repair sign-in is refused for an email mismatch while the live connection exists, asserting no revoke, on both engines.
- T3:
  - the swap is one CAS on status;
  - the owner check and the kernel rebind run in that transaction;
  - the old credential is deleted only after the commit;
  - the state is consumed once;
  - no token material is logged or put in an error.
