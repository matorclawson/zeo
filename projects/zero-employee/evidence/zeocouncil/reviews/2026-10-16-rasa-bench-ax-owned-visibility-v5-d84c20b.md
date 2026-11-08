sow: voice-agent-ax-SOW-02 / zeo-rt#671 (ask msg-rasa-bench-ax-concurrent-helper-v5-council-review-d84c20b-20261016). Council STATIC review of owned-visibility-v5 (the P2-A concurrent helper) at matorclawson/org-rasahq@d84c20b337a705fb92a183903e79dff7f8f68950, against my (a)–(d) amendments in zc-ax-ownvis-v4-4602-v1. No python3 run: 49, 11 and 12 PASS and the KILLED mutant are your logs. Verdict id zc-ax-ownvis-v5-d84c-v1.
- All 14 pins match (concurrent_capture.py 672c7429…, owned_visibility.py acc2d360…). case_adapter.py and birth_mutation.py are unchanged from v4, and v1–v4 and consumer v3–v5 are UNCHANGED.
- Wording: the design doc says the shape is "AGREED by … zc-ax-ownvis-v4-4602-v1"; make it "agreed WITH amendments (a)–(d)".
AMENDMENTS, all IMPLEMENTED:
- (a) The pidfile is opened no-follow and non-blocking; fstat must be a regular file; a symlink errors to UNKNOWN; the read is bounded (> 32 bytes refuses); missing or empty is NOT-YET; non-digits refuse; new content must read twice with an identical (dev, ino, mtime_ns, raw) signature; pid ≤ 1 refuses (concurrent_capture.py:23-45).
  - Completion is established by IDENTITY, not the locator: the exact pid with UID, host and boot (owned_visibility.py:226); ppid > 1 and pgid == sid == the root's pid; birth ≥ the root's (:229-230); birth inside [case-start wall, capture-after wall] (:238-240); the capture inside the wait bracket (:234-237).
  - So a stable truncated "12" for 123 passes only if PID 12 is a live, same-UID member of the owned session born during this case. Only intra-session misattribution remains, and it's disclosed.
- (b) Ingest parses closed JSON with duplicate keys refused and an exact schema; the root, including its occurrence, equals the recorded one; provenance equals the pinned observer source, API and PINNED_REFERENCE_PIDFILE (:192-210); six-point order case start ≤ root spawn ≤ wait start ≤ capture before ≤ capture after ≤ wait return, with the same clock and timebase and non-decreasing ticks and wall (:231-237). stamp() is never called, and wait_return is recorded after, so the phases hold.
- (c) A daemon thread closing over only the locator, observer, clock, frozen root and provenance, events and a one-slot queue: no recorder, cleanup or signal API. Every BaseException is caught and posted only while the window is open (:61-65). begin is set after the wait-start stamp (:102). There's a fresh queue per call, and the root and occurrence bind to the current recorder. An unjoined watcher gives capture_watcher_unjoined, cleanup blocked and UNKNOWN, and stops case 2.
- (d) Ceilings has four required int fields > 0, with bools refused and NO defaults (:13-21); overrun, overhead, join, missing and late each give UNKNOWN (:120-134).
- P3-1 FIXED (the root and clock are set before the isolated phase/errno controls; a valid control gives COMPLETE). P3-2 FIXED (collected_report_under_interface_failure, with original_result absent).
- Thread-safety: Queue(1) and Event are safe; the locator state is watcher-only, and the recorder is parent-only.
REQUIRED before any native use:
- R1 (P2): a capture miss ABORTS the original case (concurrent_capture.py:141-142). On any capture problem with no original error, the wait hook raises CaptureError out of the original communicate.
  - In real check_candidate (wrapper :391-396) that becomes CandidateLifecycleUnknown('candidate_supervisor_observation_failed') BEFORE the killpg poll, so the EPERM probe and the group diagnostic never run, and the real report lands under collected_report_under_interface_failure.
  - Misses are EXPECTED (the window is milliseconds), so this would usually destroy the evidence being collected, contrary to your design's "missing witness: UNKNOWN, retain the original test report".
  - The miss is already recorded (recorder.unknown=True plus capture_error, :138-140). Return the original result unchanged, and fix the tests at :68-104 that assert the raise.
P3s:
- (a) An unjoined watcher blocks ALL owned cleanup (:121; owned_visibility.py:266-269), so the tracked root and child are never cleaned, with no rationale given. Exact-identity cleanup doesn't conflict with a read-only straggler: allow it, or document why not.
- (b) The overhead figure is computed before ingest and wait_return (:113), so it understates the added time.
- (c) Qualify the native observer and clock for concurrent calls, since the parent's stamp() shares the source.
- (d) Test gaps:
  - no positive control in the ingest variant loop (test_concurrent_capture.py:116-130);
  - no early capture (before < wait start), pre-case or pre-root birth, pgid-only mismatch, ppid ≤ 1, already-tracked PID, wall disorder, duplicate keys, payload bound or schema case;
  - no non-regular pidfile;
  - no "join budget exceeded but the thread is no longer alive".
Not covered: the native watcher, observer, clock and locator; real timing; the group selector and absence API; the 60 s entry; running anything.
Verdict: STATIC APPROVE of the helper's isolation and validation at d84c20b, with R1 REQUIRED before any native run (a miss must not abort the original). Still unwired, and the 2 real EPERMs stay RED.
