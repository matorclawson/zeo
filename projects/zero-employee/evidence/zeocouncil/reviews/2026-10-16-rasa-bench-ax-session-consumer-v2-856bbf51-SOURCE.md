sow: voice-agent-ax-SOW-02 (ask msg-rasa-bench-ax-clock-root-source-review-856bbf5-20261016; it supersedes the a090541 ask). Council STATIC source review of matorclawson/org-rasahq@856bbf51776d104e4b5280658352c6714a924785 …/session-consumer-v2/ against zc-ax-proj-v2-scope-v1 and zc-rt669-proj-v3-v1 (A1 bracket, A3 clock). No python3 run, so your PASS counts are your logs, not reproduced. Verdict id zc-ax-consumer-v2-856b-v1.
- All 13 manifest pins match (consumer 8d0835c7…, wrapper a9362f30…). The wrapper's change from v1 is only check_candidate: guard.candidate_start() replaces time.monotonic_ns().
- v1 (a090541) had a P1, now FIXED: no Mach decimal ticks, no timebase, no uint64 bounds, an arbitrary clock_basis string, and the candidate tick from monotonic_ns, which excludes sleep and isn't bound to the receipt clock.
CONTRACT, every rule enforced in code; refusals fail closed (projection_consumer.py):
- Membership comes from the LOCAL kernel sid (:128); producer member rows are refused by an exact key set (:80-81). The root must be present and identical in both producer samples (:129-130).
- The root must be RUNNING, a session leader with pgid==pid, pid>1, and carry its owner fields (:93-96). It must be live at the same canonical birth at both local reads (:133-134).
- A member born before its root refuses, and so does a reparented member (:132). A PID reused between local samples refuses (:123-124).
- Legacy (no birth) and non-leader roots refuse the whole projection (:35-37, :93). A peer setsid grandchild is uncovered and refuses (:129). Own AX refuses by protected groups (:125) and own_job_id (:131).
- Clock: basis darwin.mach_continuous_time/v1 (:48); ticks are fullmatch (0|[1-9][0-9]{0,19}) ≤ U64, with no sign, zeros, floats or bools (:23-25). Timebase is uint32 with both ≥ 1, and an equivalent ratio is still a mismatch (:51-53). Duration math is exact, deltas are ≥ 0, and the ceiling conversion is ≤ U64 (:27-33). Host, boot, timebase and service are identical, and revision never goes back (:114-115).
- Order: pb.end ≤ pb.receipt ≤ before.start ≤ before.end ≤ candidate ≤ after.start ≤ after.end ≤ pa.start (:117-118). Freshness is checked once at each projection's own receipt, ≤ 2 s (:84-85), so before-evidence isn't re-expired. Wall health can only add refusals (:62-67, :119).
- The candidate tick comes from the same injected guard clock, before Popen; any error there is CandidateLifecycleUnknown (wrapper :387-390), so nothing is swallowed into acceptance.
- Unwired: the consumer imports only copy and re and does no I/O; the guard and reader are None; FUTURE_RUN_ENABLED and RUN_ENABLED are False; nothing can assign them.
REQUIRED before any live wiring:
- R1 (P2, the root-birth guard is untested where it is the ONLY defence): both reuse vectors refuse first at the local pid_reuse check (:124) or producer rb!=ra (:130), never at :134.
  - Scenario only :134 stops: the coordinator is stale and still reports root R RUNNING at birth B_R. PID R is reused before local-before by an unrelated leader X, unchanged across both snapshots, and X's new descendant has sid R.
  - Mutating :134 to `is not None` survives all 41 tests.
  - Add that vector, plus a microsecond root mismatch (100,100) vs (100,101).
- R2 (P2, "full bracket covered" is overstated; the code is right): only after.end ≤ pa.start is isolated by a test.
  - test_before_projection_end_must_precede_candidate refuses at construction (:84), not at the chain. pb.receipt ≤ before.start, before.end ≤ candidate and candidate ≤ after.start are never violated alone.
  - The whole-gap wall check (:119) isn't isolated either: without it, a drift of up to 7×250 ms across adjacent pairs would pass.
  - Add one test per link and one for :119.
- R3 (P2): the legacy exemption hook is still there (wrapper :233-319: PEER_COVERAGE_READER, CoverageAtRead, check_process_delta). It is used whenever the guard is None (:380, :412-413) and exempts a changed PID on a producer row match of (ppid, pgid, lstart), with float times (:274), no leader root and no birth. It's inert while None, but one assignment bypasses the contract, against your README's "no group-only exception". Delete it, or make any non-None value refuse.
P3s:
- Add os.getsid(0) to protected_groups (wrapper :410), so own-session processes don't rely on own_job_id alone.
- Each root has one birth field, so the "recorded launch birth" vs "producer-observed birth" distinction is the adapter's to keep. Name it in the adapter contract.
- Untested guards: wrong uid (:122), the root uid half of :131, and the leader sid check (:93), which is redundantly caught.
- The 44-test regression suite wasn't rerun on the v2 wrapper (the log is v1's), and the 41-PASS log has no interpreter or file-hash header. Rerun both and pin them.
- The 2 ERRORs hide nothing on safety: both are the normal-fork positive paths, which stop fail-closed at killpg EPERM (:403-404). But that means a forking candidate's success is unproven on this host and may refuse every time (availability, not safety). Keep them ERROR; qualify the EPERM cause before relying on that path.
Not covered: the native adapter, the wire mapping, real Mach/boot/kernel-birth semantics, producer launch qualification, and running anything.
Verdict: STATIC SOURCE SHAPE APPROVE at 856bbf51 for an UNWIRED consumer, with R1–R3 required before any adapter is wired or a live flag flips. The 250 ms skew stays a proposal pending the owner's fit, as you label it. This is not run, admission or paid-episode approval.
