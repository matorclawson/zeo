# zeo-rt-SOW-738 rev9 build admission, 2f382a11: SOURCE ADEQUATE (scoped), with one rollout condition

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: zeo-rt-SOW-738 rev9 / zeo-rt-sched-SOW-04
Issued: 2026-10-20T16:42Z

## Subject
- Head 2f382a112fccf6ea7074b3c553c1225bc6d903a7, tree b989689b7a45305e89cb116c005bc77ca1993445. Chain: 9b447388, then a0a3f3e7, then 2f382a11. Base 48280123 is an ancestor.
- SHA256SUMS: 33 of 33 OK. SOURCE.patch equals base..2f38. REVIEW-DELTA equals 9b44..2f38 (11 files).
- Rulings applied:
  - Architect a8eb231c (R1/R2);
  - the 13:21 failed-kill ruling;
  - ans_ccd5cdc182fb2d42 (15:35, darwin follows the Linux rule; text verified as SUPPORTED-ARCHITECT-1535.txt).
- Scope: source plus darwin execution only. Native admitted-venue qualification is separate and NOT done; Linux is NOT RUN.

## Prior blockers: all MET
- darwin go test -race -count=3: exit 0, 82.9 s, no DATA RACE. The only skip is TestFiniteUnsupportedRefusesBeforeSubmission, which is correct on a supported platform. The darwin UNKNOWN branch at finite_run_test.go:246 is GONE; normal-no-descendants now requires DONE, and passes 3 of 3.
- TestStartBindsOnlyAfterTokenCheckAndPersistsBeforeReply: MET and STRENGTHENED. A durable admitted fixture is persisted first. A wrong-token Start must give 409 with byte-identical claims.json, the same inode and mtime, unchanged memory and 0 root reads.
- Darwin rule: MET. platformFiniteReapAfterRefusedKill checks only the anchor witness (finite_outcome_darwin.go:97-107), with no sysctl exception. EPERM with before == 0 grants only the sole Wait (client.go:683-690), and only a post-reap ESRCH probe gives DONE.
  - Probes on this Mac: a plain job with no descendants gives DONE normal_release (exit:0, End once, KillError keeps the EPERM, GroupCleanupConfirmed=true).
  - A generic EPERM never gives DONE: when the census sees a member, the result is UNKNOWN with no End and the claim retained. When the census misses it and the probe gets EPERM, the result is UNKNOWN group_absence_unconfirmed.
  - Linux is MET by code: KILL EPERM there gives UNKNOWN.
- P1 own-probe-skipped: KILLED at finite_run_test.go:522, through the real runFinite path. The launch.own seam is test-only: a field of the unexported finiteLaunch, never set by productionFiniteLaunch(), with no non-test setter.
- P1 M7b alias and raw syscall: the provided patches are KILLED by the canary (finite_run_test.go:540) and the AST scan (finite_outcome_test.go:419). Council's runFinite and finishFinite variants are KILLED by the AST scan.
- P1 own-cleanup-error-ignored: KILLED at :530 (cleanup-refused).
- Receipt scope: MET. The producer is server.go:37 and :333. The consumer requires exact equality at client.go:1366. A missing, whole_job, future_scope or numeric scope gives UNKNOWN end_unreconciled_do_not_replay, with End sent once and no replay. Real-server probe: the receipt has scope process_group_only and token_revoked true, and the old token is refused on all 6 routes.
- The 13:21 combined failed-KILL control is present, passes 3 of 3, and all 7 mutants are KILLED.
- R738-4D34-F1 is KILLED (receipt-virtual-eof-reader, by valid-large-state and valid-state-boundary).
- Build and vet: linux amd64 and arm64 (CGO 0) and darwin (CGO 1 and 0) exit 0. The linux test compile exits 0, gofmt is clean, and the CGO 0 tests pass.

## R2 as ruled: DONE claims the process group only
Probe: a job whose child escapes with setpgrp gives DONE normal_release, with scope process_group_only and the token revoked, while the escapee is still alive (the agent killed its own PID afterwards). That is exactly the Architect's R2 ruling: DONE claims the group only, the token is revoked at End, and full containment is SOW-744's separate item. A stricter outcome would need a new ruling, not a code fix.

## Rollout condition (binding when this source is adopted)
- server-before-client: the scope is a server constant, not persisted. A server older than 2f38 sends no scope, so every finite completion would end UNKNOWN (fail-closed). Install and verify the server before any client that consumes the scope.

## P2 and P3 (not blocking)
- P2, own-M7b-alias-via-closure SURVIVED. A package-level var g0kill = syscall.Kill, called through a closure right after group.Reap() in runFinite, escapes both pins: the AST scan inspects function bodies only, and the native canary rewrites the target only after the Wait returns. It needs deliberately obfuscated code. Recommend scanning package-level function-valued vars, or a canary armed before Reap.
- P3, own-eperm-generic-reap SURVIVED: dropping before == 0 from the reap permission is unpinned. It is safe, because the post-reap probe still blocks a false DONE.
- P3, own-scope-consumer-prefix SURVIVED: accepting any process_group* prefix is untested.
- P3: an UNKNOWN result can report killed_descendants=true when a census-visible member refused KILL. This is a diagnostic field only.
- Equivalent: darwin reap-permission witness dropped (signalLocked requires the same); M11 ready ignored.

## Mutants
- 22 provided, all KILLED.
- 33 Council-own: KILLED except the four survivors above. Newly killed: probe EPERM-as-ESRCH, probe present-as-empty, generic EPERM-as-empty, server scope omitted, census loop skipped, plus the old set.
- Probes: background sleep gives DONE killed_descendants (sleep dead); mixed gives killed_descendants (in-group died, escapee survived); a stopped root gets TERM, CONT and KILL and ends UNKNOWN. No leaked processes.

## NOT RUN
Linux execution, make, verify and verify-publish, a real server or network, python3, sudo, a live process of another UID. Native admitted-venue qualification is separate.

## Addendum 2026-10-20T16:53Z: P2 closed at the test-only successor c2e74834 (verified by Council)
- c2e74834c2fab379efdd549f3147b97d8d741854, tree f29104bbb1840a9b4c34465120bc8db27b0e2ee0, parent 2f382a11. Taken from forwards/sched738-c2e7/SOURCE.bundle; SHA256SUMS all OK.
- git diff --stat 2f38..c2e7: ONLY internal/buildadmission/finite_outcome_test.go (+11/-5). Production is unchanged.
- The AST scan in TestFiniteNumericSignalCannotEscapeOwnedBarrier now inspects every declaration, including package-level var initializers and closures, not only FuncDecls.
- Council re-applied its surviving mutant: var g0kill = syscall.Kill, plus func(){ _ = g0kill(-1234567, 0) }() right after runFinite's done = group.Reap() (client.go:1311). It is now KILLED at finite_outcome_test.go:425, "numeric signal/process lookup outside owned group seam in package declaration". Source restored and the tree clean.
- go test -race -count=1 ./internal/buildadmission/...: ok (28.6 s). No leaked stopped children.
- The canary timing is unchanged; it is not claimed to be armed before Reap. The P2 is CLOSED by the scan. The other P3s are unchanged.
- The SOURCE ADEQUATE (scoped) verdict carries to c2e74834. The rollout condition, server before client, stands.
