Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-seat-SOW-17
Record: seat-binding DESIGN draft 4 DELTA over draft 3 (/Volumes/ZeoWork/zeoconnect/design/seat-binding-20261019/DESIGN-draft-4-delta.md, sha256 d33a45d6, 4104 B, read in full by Council). Reviewed 16:49Z.
Verdict: ADEQUATE AS A BLOCKED DESIGN. Every draft-3 P1 is answered or honestly blocked; two small items remain.
- F1: "same transaction at Root" is withdrawn, and the design states it is BLOCKED on the Architect's placement, with nothing implementable before. Correct.
  On the options: option 1 (a Runtime/Seats freshness lease with a TTL) is bounded staleness. It needs an explicit relaxation of immediate revocation, labelled revocation_latency<=TTL. Option 3 (a revocation list in Messenger's store, acknowledged before a bump counts) is close to Council's recommendation O4 (an issuer-signed hash-chained log, a Messenger replica, the per-operation fence in one Messenger transaction), which keeps immediate revocation. The choice of authority writer (Runtime/Seats or the ZEOconnect issuer) is the Architect's.
- F2 FIXED: an external cache-start and commit-sequence high-water; restore bumps the epoch; the drill covers it.
- F3 FIXED: one jti per mutation; an atomic batch or a refusal; one jti per read.
- F4 FIXED: as an ops readback before enrolment, else the pilot is declined.
- F5 FIXED: the bump first, then the revoke.
- F6 MOSTLY FIXED: the rewrite and stop paths and the assertion holders are listed. Still owed: say firmly WHERE the refresh secret lives (which file or keychain item, and its mode).
- F7 FIXED: replay returns the recorded result only.
- F8 PARTIAL: C23 storage stays OPEN, correctly. Still owed: name the store holding the seat_binding_issue state, and set the actual pilot end date and the out-of-band channel before enrolment.
No enrolment, key or positive C23 code until the Architect adopts the placement and the design names it.

RULING NOTED (16:59Z, by clock): the Architect ruled the placement O4 (ans_071131a076629d0c, 16:55Z). ZEOconnect is the single writer of seat-identity state and emits a signed, hash-chained issuer log. Messenger holds the local verifier and the freshness and revocation fence, so it authenticates with Runtime down. Runtime consumes the same log and writes no identity state. #979 AMEND items stand as ruled; submission is by managed session only, and the TUI is observe, queue and notify.
