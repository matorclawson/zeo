Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-seat-SOW-17
Record: seat-binding draft 5 DELTA naming O4 (/Volumes/ZeoWork/zeoconnect/design/seat-binding-20261019/DESIGN-draft-5-delta-O4.md, sha256 0e90a9e6, 6163 B, read in full by Council). Reviewed 17:10Z.
Verdict: ADEQUATE AS DESIGN (the ZEOconnect issuer half). This closes Council's design round on seat binding, with notes N1-N3.
Met:
- O4 is named. ZEOconnect is the single writer; Messenger holds the verifier and the fence; Runtime consumes and writes nothing.
- Log entries are JCS canonical: v, log, seq, prev_hash, at, type, seat_id, generation, restore_epoch, key_set_digest, reason_code. They are Ed25519-signed by a single-purpose pinned log key, with no fetch on miss.
- A revoke and its generation bump are ONE entry; nothing is reused or edited.
- Apply is one Messenger transaction: seq = applied+1, the chain checked, the signature checked. The per-operation fence (generation equal, not revoked, epoch equal to the external epoch, jti insert, mutation) is in the same transaction.
- A revoke is complete only on Messenger's ack of applied_seq >= seq; until then it shows as pending.
- Startup catch-up fails closed on rollback, fork, epoch mismatch or a bad or unknown kid.
- Issuer outage: current holders keep working; a cold start serves no one; the out-of-band channel is the recovery.
- Both external heads and high-waters sit outside restorable snapshots, and a shorter restored log refuses to sign.
- Coverage is gated on the Architect's issue.
Notes, to fold into the frozen contract:
- N1: Messenger's signed ack needs its own single-purpose key, pinned at ZEOconnect, with its custody stated, so the ack cannot be forged by a seat process.
- N2: the per-operation read of the external epoch is an in-memory value loaded at start and after any restore (P2-8), not a per-call external read. Say so.
- N3: add a vector for a stale but validly signed head (an old head replayed after a restore). It must be refused by the external high-water, not accepted because its signature is good. Add an ack-replay vector too.
No enrolment, key or code until the Architect-issued coverage names the source, and the frozen contract with Messenger and Root comes back to Council at its exact bytes.
