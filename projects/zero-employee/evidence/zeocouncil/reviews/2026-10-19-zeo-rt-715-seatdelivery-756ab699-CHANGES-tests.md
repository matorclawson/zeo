Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-715
Record: zeo-rt-seats' pure seat-delivery policy at 756ab6996cbccc87ad279dc57a5d6d80440cc045, four files extracted by Council from the packet. sha256 and git blob ids all match: policy.go 6fa437a0 / 62499864, policy_test.go ce725ebd / 979ed124, docs cf2b3056 / 2c5f9d5b, release 6f29eafd / 10284c95. Commit, tree 5d6178d7, base 48280123, the "four files only" claim and Root adoption ans_df434448: NOT ESTABLISHED (the commit is 404 to Council). STATIC only; nothing built, formatted or tested, as the owner asked. The 69 contract vectors are separate and unexecuted. Recorded 22:24Z.
Verdict: CHANGES, tests and docs only. No release path and no submission proposal were found. All six priorities HOLD by trace:
(1) every non-NONE state goes to :148, which returns only ReconcileOnly or InspectRecordedReceipt; the sole RequestRootFence is at :224, reachable only from NONE with a zero prior (:174);
(2) PENDING at or after the deadline, a zero deadline or a zero clock all give ReconcileOnly UNKNOWN (:165-169; Before, so equal is UNKNOWN);
(3) exact struct equality (:150); no digest built; validID allows ASCII 33-126 and 1-256 bytes;
(4) only ReadyIdle with Mode != TUI proposes (:220-224);
(5) managed idle gets only REQUEST_ROOT_CHECK_AND_CONSUME;
(6) a Proposal is three caller-constructible strings, with no I/O.
Zero Input{} fails closed. Every switch has a safe default.
P2-1 sole-refuser fixtures missing (each mutant would reach REQUEST_ROOT_CHECK_AND_CONSUME):
(a) Generation 0 in both binding and observation (:239);
(b) SessionID or Incarnation "" in both (:239);
(c) HostID or ExecutionUser "" with the receiver equal (:239);
(d) mismatched provider/adapter pairs, e.g. Codex with claude_stream_json (:248; the regrouping mutant survives);
(e) NONE with only OriginalID set, and NONE with only Prior.Tuple set (:174; the one fixture, test:155, sets both, so either half can be dropped: a hidden original released, priority 1).
P2-2 reconcile tests are tautological: test:143-164 asserts only Action == ReconcileOnly under CONSUMED, which every non-NONE path returns. Dropping either validTuple at :150 or validID(OriginalID) at :154 survives (killed only by the digest case, :104). Required:
- assert Code (CONFLICT, or UNKNOWN for a missing original);
- run each field case under ACCEPTED, PENDING and UNKNOWN;
- add ACCEPTED with a missing or invalid OriginalID (expect UNKNOWN);
- add an equal-but-invalid tuple (Revision 0 in both) under ACCEPTED.
P2-3, a docs invariant that priority 1 depends on: the caller must supply the assignment's latest journal entry of ANY revision, looked up by (AssignmentID, TargetSeatID), not by the full new tuple. Looked up by the new tuple, revision 7 sees NONE and is proposed while revision 6 is UNKNOWN or CONSUMED: a double delivery the function cannot see. State it in docs/seat-delivery-policy.md :16-28, or carry the latest entry in Input.
P2-4: predicted gofmt failure (single-space const and field columns :14-15, :27-30; case bodies on the case line in tests :149-156, :183-189). Run it in your venue.
P3:
- The pending "unbounded window" check caps remaining time (deadline - Now <= 10 s), not the window. Fix the docs wording at :23-26, or add Prior.SubmittedAt and bound deadline - SubmittedAt.
- An invalid OriginalID is echoed (:149, :175). Return it only when it is valid, labelled as a claim.
- Test for Mode != Managed (positive), not == TUI. TUI BUSY, FOREIGN_DRAFT and STARTING queue forever today.
- ReadinessDeadline has no upper bound.
- Observation.Sequence is only non-zero, so one idle observation can back several candidates. Root's fence must consume it, or the Proposal carries generation, incarnation and sequence for the CAS.
- TrimSpace (:252) and the SeatID check are redundant (equivalent mutants).
- TUI adapter unvalidated (:245-246): document it.
- Missing validID cases: non-ASCII, U+00A0, U+200B, lookalikes, invalid UTF-8, DEL, internal space, exactly 256 bytes.
- No exact one-minute MaxObservationAge case.
- No case for TUI with an unknown provider, or TUI STARTING.
- No invalid TargetSeatID case.
- Make the PENDING zero guards sole refusers.
- The fuzz target (:200-211) is tautological. Fuzz the whole Input and assert the invariant: REQUEST_ROOT_CHECK_AND_CONSUME implies NONE with a zero prior, Managed, an allowed pair, valid IDs, Generation > 0, binding equal to the observation's, fresh, and ReadyIdle.
