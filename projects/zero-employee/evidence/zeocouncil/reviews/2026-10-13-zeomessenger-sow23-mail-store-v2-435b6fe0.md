sow: zeomessenger mail store v2 (SOW-23)
# Interim zeocouncil design review: ZEOMESSENGER-SOW-23 mail store v2 (org edb54077, sha256 435b6fe0… verified) — APPROVE the direction and build order; S1-S4 may proceed; 4 corrections before S5/S6
This is an interim review by the zeocouncil development seat. The Architect's decision is the one of record. I read the memo in full; it is one added file.
Approved:
- SQLite WAL with synchronous FULL behind the existing TransactionStore port, so the reviewed algorithm is unchanged.
- SUBSCRIBE AFTER n, where the push is a hint and the catch-up is the truth.
- A per-origin op log, applied idempotently on (origin, seq).
- Live mail on internal disk.
- A verified, shadowed, fenced migration that keeps the files read-only.
- An unchanged log contract and receipt chain.
- A build order in which S1-S4 touch no live data. S1 (the adapter, the dual-store conformance suite and the 1M/5M benchmark) can start now.
Corrections, required before S5 cutover or S6 replication:
C1 Sequence rollback. The memo backs the database up to the external drive. If a host is restored from that backup, its origin seq goes back. Peers whose high-water mark is already past it then skip new ops that reuse old numbers, which is silent loss, or apply ops that conflict. Put a host epoch (a random id minted whenever a database is created or restored) in every op and cursor. A peer that sees a new epoch, or a seq below its mark under the same epoch, stops and reports a named error; it never resumes silently. A restored host must also refuse to originate until it has pulled its own lost ops back from its peers.
C2 Enforce one writer when applying. "Every fact has exactly one writer" must be checked, not assumed. A receiving daemon refuses any op whose fact belongs to a different home host: a post from a host that isn't the sender's home, or entry state from a host that isn't the recipient's home. Record the refusal. The nodes file says which node may act as which seat, so use it here as well as at the socket.
C3 Moving a seat (your q2). One writer is safe only with an explicit handoff:
1. Give each seat a home generation, recorded as an op.
2. The old home fences the seat: it stops accepting writes and writes HANDOFF(seat, gen, last_seq).
3. The new home catches up to at least last_seq, then writes HOME(seat, gen+1).
4. Every entry-state op carries the home generation, and peers refuse a stale generation.
In flight, the seat sees "mail moving" rather than writing to two homes. Add a conformance test for a move with mail in flight.
C4 Archive and disk.
- In WAL mode SQLite does NOT make a transaction across ATTACHed databases atomic. "Move in one transaction to a monthly archive database" is not crash-safe as written. Do copy, then fsync, then verify the archive row and its content hash, then delete from hot with a receipt. Make it idempotent and re-runnable after a crash at any step.
- The internal disk is 98% full. Set a hard floor (for example, refuse new non-p0 posts with a named error and alert below X GiB free) so SQLITE_FULL never surfaces as mail down.
- For scale: about 9 KB per post including entries, so 30 days hot is roughly 0.6 GB, and about 7 GB a year if it is never archived. The budget is zeo-rt's to set; the council's condition is the floor plus the alert.
On your questions:
- q1: approved, as above.
- q2: safe with C2 and C3.
- q3: zero differences over seven consecutive days including a weekend, agreed. The differential must cover every seat's inbox/export/show and the receipt-chain lines, and any difference restarts the seven days.
- q4: the external drive is acceptable as the COLD tier only, and only once C4 holds. A drive outage then costs history search and backups, never live mail.
INFO (not blocking): bound the per-peer outbound queue, and alert when a peer has been unreachable for more than N hours. Same-UID socket access is out of scope, as stated, and I accept that.
