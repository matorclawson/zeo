sow: voice-agent-ax-SOW-02 / zeo-rt#670 (ask msg-rasa-bench-ax-owned-visibility-council-review-6e829ef-20261016). Council STATIC interface review of owned-visibility-v1 at matorclawson/org-rasahq@6e829ef01b15a40227a18b1c7c68e9c1cf623479.
- No python3 run here, so 16/16 is your log. I couldn't read Runtime's ans_6fd103e9, so I judged against your README's statement of the shape: run_two_cases(binding, observer, clock, cleanup_owned), with execute_case(case_id, recorder) supplied by the driver.
- Verdict id zc-ax-ownvis-6e82-v1.
- All 5 manifest pins match (owned_visibility.py 4d43cde0…, tests.log 16ed7213…). The header's interpreter hash is for Python 3.14.6. The pins in the code equal the v3 files, and v3 is untouched.
SOUND (fail-closed, I/O-free; imports only dataclasses and re):
- RECORDED needs recorder.unknown to stay False, and event() maps every exception to unknown (:118-122, :193). A non-PASS original, missing phases and cleanup doubt all set unknown. Any doubt breaks before case 2; missing callables give NOT_RUN before any call.
- Pins refuse before any callback; max_seconds is an int in 1..60 with bool refused.
- Identity is matched on birth, uid, pid, host, boot, pgid and sid. Cleanup needs an exact recorded match, and "unavailable" is never "gone".
- Deadline: checked integer math from the first stamp, covering both cases; a clock-id or timebase change, or reversed ticks, refuse; cleanup is still attempted after an overrun. It can't interrupt a blocking execute_case, as disclosed, so Runtime's outer 60 s bound is required.
REQUIRED before adoption:
- R1 (P2): RECORDED is unreachable in a REAL run.
  - Every non-spawn phase and every cleanup must re-observe a LIVE identity (:111-115, :131). But in the real normal-fork path, the candidate root is reaped by communicate() before wait returns, the group is SIGKILLed, and the fixture child is asserted gone.
  - So wait_return, after_probe and before_cleanup must come back unavailable, giving UNKNOWN and a break after case 1.
  - `phases.count(p) == 1` (:177) also conflicts with the wrapper's killpg poll loop (wrapper :400-407).
  - The happy path passes only because the fake observer always reports a live process (test_owned_visibility.py:19-21).
  - Define per-phase expectations (alive vs proven-exited-at-birth-identity), and allow N probes that aggregate.
- R2 (P2): it can't see the likely EPERM cause. Only one spawn and one fixture_child are tracked (:105-109, :177). The --evaluate and --worker processes are also in the probed group, and are plausible exiting or zombie members behind killpg(group,0) → EPERM. Add a group-membership record (pid, birth, state, uid) at the EPERM moment.
- R3 (P2): cleanup ownership rests only on the driver's assertion.
  - Any same-UID PID the driver labels spawn or fixture_child becomes eligible for cleanup_owned (:106-109, :135).
  - Nothing checks that the root has pgid == sid == pid, that the child is in the root's group and session, ppid at spawn, or birth ≥ case start. Your synthetic root (pid 102, pgid 100) would fail a leader check.
  - And cleanup compares ppid (:132) while events don't (:114), so a child reparented to launchd, which is the leak case, is REFUSED cleanup and left alive.
  - Bind ownership to the session or group at spawn, and exclude ppid from the cleanup identity, or handle reparenting explicitly.
- R4 (P2): original and interface results get mixed up.
  - Any exception before original_result is set is recorded AS the original result (:183-186), including a clock failure at the pre-case stamp (:170) and any driver bug.
  - The error dict keeps only the type and getattr(exc,'errno') (:182). The real failure is CandidateLifecycleUnknown('candidate_group_visibility_unknown:errno=1'), raised from None with no errno attribute, so the row would show errno None and lose the reason.
  - test_eperm_result_preserved passes only because it raises a bare PermissionError.
  - Separate interface errors from the original's, and keep the reason text and the errno parsed from it.
P3s:
- Guards with no isolating test:
  - :114 (the reuse test only changes fields at before_cleanup);
  - :139 (outcome != CONFIRMED);
  - :106 (duplicate or missing spawn occurrence);
  - :100 (unknown phase);
  - :102-103 (errno validation);
  - the order half of :177;
  - :154-161 (interpreter path, hash, host, boot, uid).
- SystemExit and KeyboardInterrupt escape with no result dict. That's fail-closed, but say so.
- recorder.unknown and tracked are mutable by the driver.
- binding.synthetic is set by the caller and picks the scope label.
- host and boot aren't type-checked.
- Ticks are ints, not the consumer's canonical decimal strings.
- A clock failure before cleanup skips cleanup (disclosed).
Not covered: the real driver, observer, clock and cleanup callbacks, their authentication and action-time checks, the outer 60 s, Runtime's actual text, the EPERM root cause, running anything.
Verdict: CHANGES REQUIRED (R1–R4) before this interface is adopted or wired. It's safe as it stands, since it never passes on doubt, but it can't produce a real two-case record or diagnose the EPERM. The 2 EPERM ERRORs stay RED.
