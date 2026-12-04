# zeo-rt-SOW-738 build admission, cda30c4f (and d313f0d9): CHANGES

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: zeo-rt-SOW-738 rev7 / zeo-rt-sched-SOW-04
Issued: 2026-10-20T12:19Z

## Subject
- Head cda30c4faaaeaccbd57ba0c806524c3c3c5b72b6, tree 7139abe6b37b4723bbacdd118a6c7ddbb7b76e82. Previous: d313f0d98a52f91cbc8ae01affada494b5abaa5b (tree a76e3854). Base 482801237e5f1901ca7af9565c14b95c1b7f3434.
- Both base and d313 are ancestors.
- Inputs (forwards sched738-d313 and sched738-cda):
  - SHA256SUMS: 19 of 19 OK at d313, 24 of 24 at cda; the 3 supplement files match.
  - SOURCE.patch equals git diff base..head.
  - REVIEW-DELTA equals git diff d313..cda (5 files).
  - scheduler.go and server.go are unchanged from d313.
- Minor packet notes:
  - d313 shipped 12 mutation patches, not 11.
  - The cda "193B" log figure is corrected to 181B by the supplement.
- a071f7cf stays RED (Council record a071f7cf-RED-does-not-compile).

## Verdict: CHANGES. Ruling questions go to the Architect, and there are darwin and mutant gaps.
No path to an unsafe DONE was found. All invariants hold:
- unsupported platforms refuse before submit;
- no SIG_IGN, SA_NOCLDWAIT or wait4;
- a single reaper;
- ECHILD becomes lost and UNKNOWN;
- a late Start gets EOF with no GO;
- both EOFs are required;
- lost-ACK escalation;
- the retain predicate.

## a071 findings and the rulings
- P0 compile: MET. go build and go vet pass on linux/amd64 and linux/arm64 (CGO 0) and darwin/arm64 (CGO 1 and 0). GOOS=linux go test -c compiles for amd64 and arm64. gofmt is clean.
- P1-1 main-legacy race: MET. A mutex-locked fixture writer, not a platform skip. main-legacy passes under -race.
- P1-2 darwin stopped child: MET in production code.
  - Probe: a stopped root stays owned and not-Ready, and TERM, CONT and KILL are all sent. With trap '' TERM the group ends.
  - The test encoding this fails on darwin; see P2-A.
- P1-3 normal path (Architect 08:17):
  - Pre-reap group KILL under the barrier: MET.
  - Descendants killed gives DONE killed_descendants: MET. Probe: a root backgrounding sleep 4 and exiting 0 gives durable exit:0;killed_descendants, and the sleep is dead.
  - KILL unconfirmed gives UNKNOWN with no /v1/end: MET.
  - No descendants gives DONE normal_release: NOT MET, deliberately. See R1.
  - No ZEO_BUILD_CLAIM_TOKEN holder after DONE: NOT MET for escaped work. See R2.
- P1-4 must-kill mutants: PARTLY MET (table below).
- P2-1 TryLock: MET. lockUntil retries until the phase deadline (client.go:597), and the dropped-lock mutant is KILLED.
- P3s:
  - The queue-timeout cancel confirms CANCELLED and group 0: MET.
  - The reap-wait timer is not reused (drainCtx): MET.
  - Darwin CGO: answered in the docs. But the Makefile:402 CGO_ENABLED=0 step exercises only the refusal stub, and passes on a Mac while the real cgo path fails.
- Architect 10:48 allocation: MET. Strict canonical exit:N;killed_descendants. The result and reason are persisted. Malformed suffixes are held, never coerced. The code range, hold, groupAlive, UID/token and legacy idempotency are kept.
- Root amendment ans_939985d640fe6caf: MET except two gaps.
  - Reload controls are partial: only the DONE-marker case is persisted and reloaded. The malformed suffix, foreign UID/token, sticky hold and live-group cases are tested in memory only.
  - The issuer append receipt is unverified.
- RESULT738-1 (End persistence rollback): FIXED. A real-handler test, and both new server mutants are KILLED (scheduler_test.go:383, :391).
- RESULT738-2 (census attribution race): FIXED conservatively, by R1.

## For the Architect (rulings, not Council's to waive)
- R1: an empty group ends UNKNOWN, contrary to 08:17's "no descendants: DONE normal_release" (client.go:689-692).
  - A zero pre-KILL census returns capacity.cleanup_attribution_unconfirmed (:691).
  - So EVERY ordinary finite job without a live descendant ends UNKNOWN with capacity held (UNKNOWN_START), after TERM, CONT, a full extra grace period and KILL.
  - This is declared by the author, pending an owner stable-observation and containment contract.
  - It is fail-safe, but it holds capacity on every normal job. It needs the Architect's explicit acceptance or a contract before any adoption.
- R2: a DONE while escaped work still holds the token.
  - Probe: an in-group sleep plus a setpgrp child gives DONE killed_descendants while the escaped child is still alive.
  - The child inherits ZEO_BUILD_CLAIM_TOKEN through cmd.Env (client.go:1120). The agent's ps eww check could not confirm the environment.
  - The 08:17 invariant "no token holder after DONE" is not provable with process groups. Council's standing lesson is that an empty pgid is not quiescence; escaped work survives.
  - This is declared and deferred to owner containment. Either rule that DONE claims only the group, and rename or qualify killed_descendants, or require containment before DONE.

## P2 (source)
- P2-A, darwin semantics: the suite is red on the host platform.
  - Probe: on darwin, kill(-pgid, sig) returns EPERM when the only process left in the group is the zombie root. With a live descendant it succeeds. A stopped root is killed outright by TERM, so the CONT and KILL that follow return EPERM.
  - client.go:673 never treats EPERM on a zombie-only group as "no live members", even when the census shows 0.
  - The tests encode Linux behaviour: finite_run_test.go:217 expects the attribution text in KillError, and finite_outcome_test.go:355/358 expect CONT and KILL to succeed after TERM.
  - Result: go test -race -count=3 FAILS 3 of 3 at cda (normal-no-descendants-unproven at finite_run_test.go:218, and StoppedChild at finite_outcome_test.go:355/358). No DATA RACE. At d313 it also failed 3 of 3 (StoppedChild and GatedStart none, main-finite, end-reply-lost, end-confirmation-wrong-result).
  - verify-publish on a Mac would be red.
- P2-B, the post-reap kill guard is source-form only (finite_outcome_test.go:389 matches syscall.Kill). unix.Kill(-pid) after reap, and os.FindProcess(-pid).Signal after reap, both SURVIVE. Pin it behaviourally: after reap, no signal reaches the reused pgid.

## P3
- Untested guards, all surviving mutants:
  - the cancel ID == id check (client.go:930), M12b ID;
  - RunFinite's production ready wiring (:958), M11b;
  - finishFinite's final-done preference at the call site (:868), M8 plain select;
  - the End-inspection Reason check (:1269).
- Test hygiene: when custody is lost, the defer at finite_outcome_test.go:336 cannot signal, so a stopped child is orphaned under launchd. Three Council mutant runs leaked one each. The agent matched each to its own run window by start time and command line, and killed exactly those three PIDs. There was no pattern kill.

## Mutants (a kill counts only on a named assertion; no panic, timeout or build failure seen)
- KILLED at both heads:
  - darwin-wnowait, normal-cleanup-bypass, numeric-post-reap, dropped-observer-lock, start-failure, admitted-expired, cancel-confirmation, early-reap, grace, durable-marker, final-done;
  - M7b syscall.Kill after reap (:390);
  - M10; M11 (ready ignored); M12b (group-0 or state);
  - killed-flag false, SIGCONT dropped, TryLock-once, 3 scheduler parser mutants, darwin stopped-as-lost.
- KILLED at cda: zero-census-silent-release (finite_outcome_test.go:418), end-persist-rollback-dropped (scheduler_test.go:391), end-persist-acknowledgement (:383), attribution guard dropped (:418, :289), End-inspection Result dropped (finite_run_test.go:239).
- SURVIVED at both heads: M7b unix.Kill, M7b FindProcess.Signal, M8 call site, M11b production ready, M12b ID, End-inspection Reason.
- Not clean at cda: "cleanup error ignored". Its assertion :217 fires with State DONE, but that test is already red on darwin.
- NOT RUN:
  - linux-wnowait, which compiles but needs a Linux host;
  - attribution-returns-false-when-count-positive, whose log was deleted before it was read.

## NOT RUN
- Any Linux test execution.
- make, verify and verify-publish.
- The binary against any server; network; python3.
- darwin CGO=0 tests at cda.
- Native admitted-venue qualification is separate and not done. The admitted isolated compile and the bundle-bootstrap receiving partition remain zeo-rt-sched, Pomar and Root items.

## Architect rulings received 2026-10-20T12:23Z (ans_51c41b651f0a5213; record /Volumes/ZeoWork/zeo-evidence/architect/threads/DECISION-architect-2026-10-20-sow738-cleanup-rulings-r1-r2-v1.md, sha256 a8eb231caaf43a50a8706c7f7d52815385e0c7d691a9d7d75ee48fcf5a269ad7)
- R1, NOT accepted as the default. When the root is reaped and a POSITIVE empty-group probe succeeds, the result is DONE normal_release.
  - A positive probe means ESRCH, or on darwin, an EPERM positively identified as zombie-only.
  - Only a failed or ambiguous probe gives UNKNOWN with capacity held.
  - Both outcomes must be tested on Linux and on darwin.
  - The R1 clause above is SUPERSEDED by this ruling. The successor must implement the positive-probe DONE path.
- R2: DONE claims the process group only, and must say so.
  - The job token is revoked server-side at /v1/end, with a test that a request using it after End is refused.
  - Full containment (cgroup v2 on ENG-UK) is a separate zeo-rt-owned item, not a prerequisite for adoption.
- P2-A and P2-B stand as written. The P3s are zeo-rt's judgement. The lost-custody test must clean up its own children.
- Council will review the successor against these rulings.
- Caution for the successor: a darwin zombie-only EPERM must be identified positively, for example by a census showing only the reaped root's zombie. A generic EPERM must never become a safe completion.
