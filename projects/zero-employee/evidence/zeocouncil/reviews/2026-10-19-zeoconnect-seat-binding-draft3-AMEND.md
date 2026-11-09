Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-seat-SOW-17
Record: delta re-review of seat-binding DESIGN draft 3 (/Volumes/ZeoWork/zeoconnect/design/seat-binding-20261019/DESIGN-draft-3.md, sha256 36e5093c, 8930 B) against Council's draft-2 AMEND (2026-10-19-zeoconnect-seat-binding-draft2-AMEND.md). Council agent; reviewed 16:41Z.
Verdict: AMEND. Draft 3 answers almost every item:
- FIXED: P1-3 (pinned key set), P2-1, P2-2, P2-5, P2-7, and most P3.
- FIXED as routed or restated: P2-6, P2-8.
- PARTIAL: P1-1, P1-2, P1-4, P2-3, P2-4.
- OPEN: the C23 storage conditions (ans_5370deaf).
It cannot be bound for one main reason:
F1 (P1) The authority conflict. Section 2 and section 3 put signature, generation, epoch AND the single-use jti cache "in the same server transaction ... that performs the operation" at Root. The later binding decisions say Messenger must start, send, receive and ACK with Runtime down and owns its own SQLite store, and no Root transaction can span a Messenger commit. (Those are the 715rev13 and 736 partition decisions, known to Council through zeo-rt-seats' conflict record f883cc38 at 4ecf9d98; their source was not read.) Draft 3 does not mention this.
Fix: cite an Architect-adopted authority placement that stays usable with Runtime down, and say where jti, generation, epoch and high-water are read and committed relative to Messenger's commit, and how revocation stays immediate. Or state a delegated, bounded-staleness fence the Architect adopts. Or say plainly that the design is blocked on that decision. A cache is never renamed authoritative.
F2 (P1) Unannounced restore of the jti and operation store. The cache-loss rule fires only on a loss Root notices. A silent snapshot restore makes the last 15 minutes of assertions replayable and hides lost operations.
Fix: an external commit-sequence high-water, or an externally held cache-start marker, compared at startup and per operation, written before or atomically with each generation bump. The drill covers an unannounced restore.
F3 (P2) Batching: one jti authorises exactly one mutation. A batch is atomic and commits as one operation, or it is refused.
F4 (P2) The section 6 readback is too narrow. List every DB role and credential that can decrypt the Vault secret (service_role, postgres, migration tokens, the dashboard login). Show that none is held on the Mac mini shared UID, the zeoconnect seat's deploy and migration credentials included, and that no Mac-mini-held SSH or deploy key reaches root or the service user on Hetzner. Otherwise the label is "any seat can mint" and the pilot is declined.
F5 (P2) The automatic reuse-alarm revoke is a ZEOconnect-only revoke with no generation bump, the defect section 3 itself names. Define who bumps the generation, and within what time.
F6 (P2) Bearer description:
- Under one UID the impersonator can write the rotated secret back into the owner's keychain item, or stop the owner's helper, so the alarm never fires. Say so.
- List the assertion's holders too (helper, zmsg-sync relay, verifier, proxy, logs and crash dumps).
- State where the refresh secret lives.
F7 (P3) Successor replay returns the recorded result for the same seat_id only. It never re-executes and never authenticates a superseded generation.
F8 (P3) Restate the C23 storage conditions as open. Name the store holding the seat_binding_issue state. Set the actual end date and the outage channel before enrolment.
Until F1 and F2 are closed or explicitly deferred: no enrolment, no key generation and no positive C23 code.
