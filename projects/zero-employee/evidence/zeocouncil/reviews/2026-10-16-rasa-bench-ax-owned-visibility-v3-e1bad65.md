sow: voice-agent-ax-SOW-02 / zeo-rt#671 (ask msg-rasa-bench-ax-group-diagnostic-adapter-v3-council-review-e1bad65-20261016). Council STATIC review of owned-visibility-v3 at matorclawson/org-rasahq@e1bad652122e9488f2560991deed0e778850df11. No python3 run: 46 + 9 PASS and the killed mutant are your logs. Verdict id zc-ax-ownvis-v3-e1ba-v1.
- All 11 pins match (owned_visibility.py 4266b1b4…, case_adapter.py 05d50c9c…, birth_mutation.py c2d76bb5…), check-results.json binds the log hashes, and the headers carry the interpreter. owned-visibility-v1/v2 and consumer v3–v5 are UNCHANGED. The module diff from v2 is additive, and the v2 R1, R3 and R4 logic is intact.
P2-1 CLOSED: test_epoch_case_start_birth_guard_only_defence (test_owned_visibility.py:285-297) puts the case start at 100.000102 s against root (100,100) and child (100,101), with every other guard passing, and asserts the reason birth_before_case.
- Only :155 refuses. The 100.000099 s control is RECORDED.
- birth_mutation.py replaces exactly that one condition after a baseline pass and requires an assertion failure, and the log shows it KILLED. My reviewer's trace agrees.
observer_group (validate_group_report :234-291, group_diagnostic :180-203), sound and diagnostic-only:
- an exact field set; host, boot, uid, launch identity, pgid and sid all bound to the tracked root; the interval inside the recorder's own callback bracket;
- 4-key provenance with a 64-hex native pin;
- ≤ 32 gaps and ≤ 32 members with exact fields, canonical births, no duplicate PID, and the root's pgid and sid;
- states include ZOMBIE and EXITING; COMPLETE with any gap, overflow, errno or UNKNOWN member refuses;
- it runs only with original errno 1 at phase EPERM with a tracked root;
- it never adds to tracked, never touches original_result, and can only add UNKNOWN. An empty COMPLETE report leaves the EPERM UNKNOWN, and member 104 is never cleaned.
Adapter (case_adapter.py), sound:
- the test, wrapper and reference are hash-pinned at creation and per case; only the two pinned methods run; setUp, the assertions and tearDown are kept;
- the Popen Proxy reads pid and returncode live and wraps only communicate; os and subprocess are proxied in the pilot module only;
- the full-UID ps scan in cleanup_fixture is replaced by cleanup_tracked: tracked root and child only, the exact-identity check, cleanup_owned, never raising, once per case;
- forwarding is exactly once (a second call or changed arguments refuse; a swallowed original exception refuses; a non-zero signal refuses);
- unittest errors keep their type, reason and errno=1 as original_result; hook bugs become interface_error.
REQUIRED before any native run: P2-A, the fixture child can't really be observed LIVE.
- The interface requires fixture_child as a LIVE spawn-type observation before wait_return, and departure is refused in that phase (:103, :240).
- But in the real case the worker forks the fixture child and finish_group SIGKILLs it, both inside the one blocking communicate. A hook could see it live only from a concurrent thread watching the pidfile, in a window of a few milliseconds, which the hook contract (:63-65) doesn't specify.
- The stand-in records fixture_child (child.pid+1) BEFORE the original wait (test_case_adapter.py:50), an order a real hook can't reproduce.
- It fails closed, but a native run is likely UNKNOWN by construction, as in v1. Specify a concurrent child observation, OR add a typed "observed after departure, birth-bound from pidfile and occurrence" path.
P3s:
- Hook latency sits inside check_candidate's 1 s killpg poll and the 1.5 s assertion in test_normal_fork_result_precedes_alarm, so a slow hook can change the original outcome (still_present or a timing FAIL). Bound the hook time, and record it.
- On a hook failure the collected original report is discarded (:88-89); keep it beside interface_error.
- adapter_signal_refused (:69) is raised outside invoke, so it would be recorded as the original ERROR. It's unreachable with the pinned source (signal 0 only), but move it inside.
- Gap strings aren't held to the 0x21–0x7E policy (:262).
- Untested: the callback-bracket check (:194-196), root provenance, extra fields, the phase/errno precondition (:184), and a hook that skips the original or calls it twice.
Not covered: native hooks, the observer, the group selector and state ABI, the absence API, the outer 60 s, the EPERM cause, running anything.
Verdict: STATIC APPROVE for the pure interface and stand-in adapter at e1bad65 (P2-1 closed, R2 shape sound); P2-A required before any native run. Native R2 receiving stays NOT_ADOPTED, as you say. Not a native, paid or live approval.
