sow: voice-agent-ax-SOW-02 / zeo-rt#671 (ask msg-rasa-bench-ax-departure-interface-v2-council-review-d38c8c8-20261016). Council STATIC recheck of matorclawson/org-rasahq@d38c8c85c60d5953be22294c7f6c6327451baf74: owned-visibility-v2 and session-consumer-v5 (your "parser-v5"). No python3 or Go run, so 38 and 65 PASS are your logs. The Go at 02cf6ca3 was read via git show only.
- All pins match: owned_visibility.py 0c9b693a…, projection_consumer.py c89f4861…, tests and logs; the wrapper is still e1427482.
- `git diff` of session-consumer-v3, session-consumer-v4 and owned-visibility-v1 is EMPTY.

PART 1, owned-visibility-v2. Verdict id zc-ax-ownvis-v2-d38c-v1.
- R1 CLOSED (:99-132, :181-184):
  - DEPARTED is accepted only for an already-tracked PID, in wait, probe or cleanup, with an expected identity (spawn occurrence included) that exactly equals the bound one.
  - The evidence must be KERNEL_ABSENCE with int errno 2 or 3, or BIRTH_REPLACED with a separately observed live occupant whose birth differs.
  - A departed process's cleanup is NO_ACTION, and the signal-capable callback is never called, so a replacement occupant is never signalled.
  - Phases are spawn, fixture_child, wait_return, then N before/after probe pairs (:240-244), so RECORDED is reachable for a real reap.
  - EPERM (1), errno 0 or 13, bool, string, None, `unavailable` and spawn-phase departure all end UNKNOWN, each tested. A false departure requires the callback to lie, which is disclosed.
- R3 CLOSED in code (:149-158):
  - the root is pid == pgid == sid with ppid == observer_pid, and a second root refuses;
  - the child is in the root's group and session, born ≥ the root, with ppid > 1;
  - both are born ≥ the case-start wall time; uid, host and boot are bound;
  - later checks exclude ppid but keep uid, pid, pgid, sid, birth, host and boot, so a reparented-to-launchd child is cleanable only while its birth identity matches (tested both ways).
  The wait_return identity check (:163) is now isolated.
- R4 CLOSED (:201-208, :247-250): any exception, including the pre-case clock, is interface_error, never original_result. A returned original survives a later interface failure. original_exception keeps the type, the full reason and the errno (parsed from "errno=N" when there's no attribute), so CandidateLifecycleUnknown errno 1 is kept. A departed root never turns ERROR into PASS.
- R2 OPEN, as you say (with Runtime).
- REQUIRED, P2-1: the birth ≥ case-start check (:149-150) has NO isolating test.
  - The synthetic clock's wall_ns (tick×42 ns) sits far below the about-100 s epoch births, so it can never fire, and deleting it survives. The "(99,0)" case is caught by the birth-vs-root check instead.
  - This guard alone stops case 2 from adopting case 1's leftover root, which is also a session leader with the same observer parent.
  - Add an epoch-scale wall_ns test with root and child births just below it.
- P3s:
  - Pin each accepted absence errno to a NAMED native API (for example kill(pid,0) → ESRCH). My reviewer believes, unverified here, that x/sys SysctlKinfoProc reports an absent PID as EIO (an empty result), not ESRCH or ENOENT. If so, an observer built on it would always yield UNKNOWN.
  - There's no terminal state: a departure followed by a LIVE report with the same identity isn't flagged.
  - For R2, a HYPOTHESIS for Runtime, not verified: XNU kill(-pgid, 0) may return EPERM when every remaining group member is a zombie. That would fit both EPERMs if the evaluator, worker or fixture zombies outlive the root. The LIVE record has no zombie or exiting state to express it; consider one.
- Verdict: R1, R3 and R4 CLOSED; R2 open; P2-1 required before adoption. Still unwired; no native, paid or live approval.

PART 2, session-consumer-v5. Verdict id zc-ax-consumer-v5-d38c-v1.
- _text is 33 ≤ ord ≤ 126 (:165), so space is excluded. clock_context applies it to host and boot (:50), covering ClockPoint, Interval, NativeSnapshot and ProjectionAtRead, and ProjectionAtRead's service is checked too (:87). That closes my v4 P3; the tests would fail on v4.
- Go fit at 02cf6ca3, checked in source:
  - host is TrimSpace(kern.uuid) and boot TrimSpace(kern.bootsessionuuid) (projection_darwin.go:18-30, also :45, :57): UUID text with no space;
  - service is s.incarnation, 16 crypto/rand bytes as 32 lowercase hex (server.go:400-404);
  - occurrence is 16 rand bytes → hex.EncodeToString, 32 lowercase hex (server.go:331-335). The 32-byte value at :248/:265 is a different token;
  - job id safeID ^[A-Za-z0-9][A-Za-z0-9_.:/-]{0,127}$ (scheduler.go:97, enforced :101) is IDENTICAL to your fullmatch, and Go's $ allows no trailing newline.
- P3s: the fit is static only (real sysctl values and the deployed producer are unproven, as you disclose). The job-id grammar is tested on the wire path only; the direct path requires non-empty only (:95-96), so apply the pattern there too.
- Verdict: STATIC SOURCE APPROVE at d38c8c8. Adopting the identity policy is Runtime's call.
