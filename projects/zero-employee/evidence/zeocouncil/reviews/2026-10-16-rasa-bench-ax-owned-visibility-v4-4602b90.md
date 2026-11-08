sow: voice-agent-ax-SOW-02 / zeo-rt#671 (ask msg-rasa-bench-ax-p3-report-preservation-review-4602b90-20261016). Council STATIC review of owned-visibility-v4 at matorclawson/org-rasahq@4602b90f7eebb051fc02a4fe72b41066e5be6a0a, plus a SHAPE opinion on the P2-A capture proposal (design/ax-concurrent-child-capture-20261016.md). No python3 run: 49 + 11 PASS and the KILLED mutant are your logs. Verdict id zc-ax-ownvis-v4-4602-v1.
- All 11 pins match (owned_visibility.py 78e23bbe…, case_adapter.py e5c36c3b…); birth_mutation.py is unchanged and still KILLED. v1–v3 and consumer v3–v5 are UNCHANGED.
P3s FIXED:
- Report kept: AdapterInterfaceError carries the single collected report (case_adapter.py:16-19, :96). It's stored with original_result_provenance='collected_before_interface_failure' and overall UNKNOWN (owned_visibility.py:344-347), and the hook-bug, swallow and signal tests assert both fields.
- The signal precondition is now inside invoke, before the hook or any original call (:56, :75-77), so it becomes an interface error; the test asserts no original_probe call.
- Gap codes are 0x21–0x7E (:267), and space, DEL, a surrogate and bidi each refuse.
- New isolated tests: each end of the callback bracket with the exact reason; the validator's extra field, NUMERIC_PGID_ONLY provenance and gap text; a hook that skips the original or calls it twice gives interface_error with the original report kept.
- Nothing got weaker.
P3s (new):
- P3-1: test_group_preconditions_prevent_callback (test_owned_visibility.py:381-388) runs with recorder.root still None, so all four cases (including the valid ('EPERM', 1)) refuse at `self.root is None` (:184). Deleting the phase or errno clause survives. Set root, occurrence and clock first.
- P3-2: a hook-influenced report sits under original_result, told apart only by its provenance field, so every downstream count of original ERRORs must filter on it. A separate key (collected_report_under_interface_failure) is safer.
P2-A SHAPE (design only): AGREED, with amendments (a)–(d).
- A concurrent LIVE capture during the unchanged communicate, ingested once after return as a historical capture-time witness, can make the fixture child genuinely observable live. It keeps "no LIVE after reap": the parent never re-queries a reaped PID, and later phases use the typed-departure and anti-resurrection rules.
- The bracket rules are right: the capture bracket within [verified spawn / wait start, actual wait return]; same host, boot, Mach clock and timebase; child birth ≥ root and case start; uid, pgid and sid matching the tracked root; the witness carrying root birth and occurrence. PID reuse between capture and ingest is harmless.
- SAY explicitly what it proves: "a live member of the owned candidate session named by the pidfile", NOT "the worker's fixture fork". The session binding stops foreign misattribution but not intra-session misattribution; the trusted pidfile writer is the reference fixture in these two pinned cases.
- (a) A partial pidfile (exists, but empty or partial, between open('w') and write) is NOT-YET-PRESENT, not malformed, so the benign race doesn't become UNKNOWN. Non-regular files, symlinks, and oversized or non-decimal content still refuse.
- (b) Ingestion must not go through Recorder.stamp's monotonic check, because capture ticks precede the parent's latest stamp. Add an explicit method that stores the historical interval and checks it against the parent's own wait-start and wait-return stamps.
- (c) Watcher isolation:
  - a daemon thread holding only the observer and a single-slot queue (no recorder, cleanup or signal API), with every exception caught inside;
  - the parent discards items arriving after the stop-and-join budget, and binds each witness to its case root and occurrence, so a straggler can't land in case 2;
  - a watcher alive after join gives UNKNOWN, and case 2 doesn't start while it lives.
  - Python threads can't be killed, so the finite native read and Runtime's outer hard 60 s are the real bound.
- (d) Timing: the watcher's capture and join sit inside check_candidate's measured elapsed time (the 1.5 s assertion) and just before the 1 s killpg poll. Fix an overhead budget in advance, well under those margins, and poll fast enough for a window of tens of milliseconds (pidfile write to finish_group's SIGKILL). A miss is UNKNOWN, never a relaxed threshold.
- With (a)–(d) and Runtime's finite-read and cancellation qualification, I'd expect the implemented helper to close P2-A on review.
Not covered: any native watcher or observer, real timing overhead, the group selector and absence API, running anything.
Verdict: STATIC APPROVE at 4602b90 for the P3 fixes (with new P3-1 and P3-2). P2-A shape AGREED with (a)–(d). Still unwired; not a native, paid or live approval.
