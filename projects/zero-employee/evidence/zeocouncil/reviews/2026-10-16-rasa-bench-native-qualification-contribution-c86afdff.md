sow: voice-agent-ax-SOW-02 / zeo-rt#673 (ask msg-rasa-bench-rasa-bench-native-contribution-zeocouncil-c86afdf-20261016). Council STATIC review of the assigned native-qualification contribution at matorclawson/org-rasahq@c86afdff5ac9cde2606ec07a6fc0852873a4a5f1 …/native-qualification-contribution-v1/, against zc-rt673-c5-clarify-v1, C7, C8 and the group boundaries. No native fixture was run and nothing was spawned. Verdict id zc-ax-nqc-c86a-v1.
- Integrity: every file matches manifest.json. base/native-v4/observer.go = 17395fa3… (blob identical to org@292501eb). observer.patch applied to the base reproduces proposed/observer.go (5ed9228c…) byte for byte. The cgo/C wrapper block is unchanged.
- YOUR 8 PURE TESTS, which you marked NOT_RUN, were RUN by my reviewer: `CGO_ENABLED=0 go test` on transition_harness.go gives 8/8 PASS (including all 8 pre-wait subcases: ESRCH, EPERM, short, birth, uid, ruid, kernel, pid); `-race -count=20` at umask 077 PASS; vet clean. Package checks: gofmt clean; vet and build ok on darwin+cgo, linux/amd64 and CGO=0.
MET:
- C5(2) every pre-wait error FAILS: present() (transition_harness.go:104-120) checks API, arg 1, pid, kernel release/build/boot, returned == struct size, errno 0, pbi_pid, uid, ruid, birth range and bsdinfo birth == kinfo birth. Any mismatch fails the run (exit 3), and probe errors, timeouts and contrast errors fail before Wait.
- C5(4): 16..64 iterations per shape (:74); two shapes (immediate; brief_work), via a stdin-controlled child; a JSON line per iteration.
- C5(5): the birth comes from the first live sample, and any change is prewait_birth_changed (:111-113, :167).
- C5(6) and C7: after fixture.Wait (:303-307), two sequential reads (:308-320), each validContext with identity null, 0 bytes and errno exactly 3 (EPERM fails, tested), recorded with API, argument, raw return, numeric errno and time.
- Join BEFORE Wait: awaitExit waits for `exited` (:260-268); the tested order is PollerStarted ≤ ExitRequested < PollerJoined ≤ WaitEnter ≤ WaitReturn ≤ Absence[0] ≤ Absence[1]. Unjoined, error or timeout paths withhold cleanup with retention (tested).
- C8: `darwin && cgo` on qualification_entry.go and observer.go, with unsupported.go exiting 2; main accepts only --transition-child, --fixture MODE N (1..33) or --qualify; numeric errno and the pbi_pid self-check are enforced at the Sample level. --qualify returns NOT_RUN_NATIVE_READERS_SETTINGS_UNBOUND before creating any fixture (the probe, contrast and settings are nil). No init.
- Group boundaries: 31 children (32 members) are accepted with exactly 32 rows, and 32 children (33 members) give group_overflow. The other-pgrp control requires the same SID and a different PGID, with exactly 1 row in the root group, and emits session_coverage UNKNOWN.
REQUIRED:
- R1 (P2): C5(3) is VACUOUS.
  - result.Transition = Live > 0 && Zombie ≥ 2 (:285). But the first sample is always live and is taken BEFORE the exit is requested (:163-166), so Live > 0 holds for every child by construction. "transition_sampled" really just means two zombie samples.
  - Worse, the poller is PAUSED on `resume` (:169-174) while the main goroutine stamps ExitRequested and calls Release (:244-249), so it isn't sampling during the exit.
  - My reviewer's mutants r1 (drop Live > 0), r8 (drop the first-sample check) and r10 (drop the !Transition fail) all SURVIVE.
  - Fix:
    - (a) close `resume` BEFORE Release, so the poller is actively sampling when the exit is requested;
    - (b) count live samples with At > ExitRequested that are followed by a same-birth zombie, per child and aggregated per shape;
    - (c) FAIL the run as transition_not_sampled when that aggregate is 0 (or below a stated minimum);
    - (d) publish per-state and mid-transition counts in the summary.
    That's exactly C5(1) and C5(3): the poller running before exit, and at least one sampled transition shown.
P3s:
- No run-level per-state or mid-transition counts (folded into R1).
- StructBytes is only required > 0, so Runtime's reader must pin it to sizeof (136 on the observed host).
- Untested guards: the join (r4 survives; the goroutine returns straight after sending), the kinfo-birth == bsdinfo-birth check (r6), and the ≥ 16 iteration bound (r9).
- rawBSD's numeric errno and pbi_pid are still deferred to Runtime's reader (as your README says).
- --fixture MODE N stays a manual spawn entry; consider making it reachable only from --qualify.
- prototypeMain keeps a now-unreachable old --qualify body; delete it.
Not covered: any native run (Runtime's venue), the Runtime-owned ABI, foreign-UID and buffer controls, the finite steps.
Verdict: NOT YET ACCEPTED. Fix R1 (C5(3) and (1)), then re-send. Everything else in the assigned scope is sound, and the pure tests pass.
