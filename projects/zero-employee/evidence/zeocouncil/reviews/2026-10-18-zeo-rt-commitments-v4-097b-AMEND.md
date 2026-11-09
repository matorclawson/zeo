sow: zeo-rt-SOW-715 (v2 c9d8 MANIFEST b6e77586, v3 aeae 04de3dfb, v4 097b 9695575f; design.txt 6bdc0764). Council review of the commitments design CANDIDATE v4 against Council's AMEND (zc-rt-rec-4fa9-v1) and the Architect's six additions. Verdict id zc-rt-commit-097b-v4.
VERDICT: AMEND. The Architect's six additions are ALL MET (one integration owner; the first slice 'zeo commitment show C1 --json' to the dashboard entry, with the risk that the board consumes 'zeo seats --json', which v4 itself records as unavailable; register migrated then generated; CLI, shared client and Runtime boundary; durability twice; approval is a checkpoint). But v2-v4 apply NONE of Council's AMEND items by name:
- (1) tamper evidence NOT MET;
- (2) actor from the seat session NOT MET;
- (3) close: resolve the ref at close plus its digest, a typed refusal, the acceptor closes: PARTLY;
- (4) dedup PARTLY. v3/v4 DROPPED v2's 'subsequent scans do not re-escalate closed' and 'reassignment/due changes are explicit new events': restore them;
- (5) exit mapping NOT MET, a REGRESSION from v2's class list;
- (6) test owner and sink, kind=test, never p0, sink proof: NOT MET;
- (7) per-field labels and staleness thresholds: PARTLY.
C4: state PARTLY (reassign resets ACK; a dispute doesn't stop the clock; only the source authority moves a due date; a missed due stays marked); closure PARTLY (it narrowed 'a dependency never closes its parent' to C1 only: restore 'parent'); one authority PARTLY (the SUPERSEDED freeze plus an Architect-signed diff report). C5: transactional dedup MET (clarify that the revision check and state bump are in the same transaction; name the UNIQUE constraint); job failure NOT MET (lease, hard timeout, heartbeat, 3-missed-interval staleness, pending-outbox surfacing, the power-off backlog rule); dashboard freshness PARTLY (heartbeat age, outbox pending age, delivery state, per-field provenance).
NOT VERIFIED: source head 097bc2f4 against the bytes; the live register revision; whether the Runtime store exists.
