# zeo-rt-SOW-738 build admission, 4d341938 (heads 36c043af to 4d341938): CHANGES

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: zeo-rt-SOW-738 rev8 / zeo-rt-sched-SOW-04
Drafted: 2026-10-20T13:57Z. HELD UNPUBLISHED: /Volumes/ZeoWork is unmounted and zmsg is down (see the end).

## Subject
- Head 4d34193863af3cc31199a80ffb7ea134cb9c8ef1 (tree 5a40c65b), base 48280123.
- Chain: cda30c4f, 36c043af, 6153bfa7, 079deb09, f3ac6d4e, 078ed3a1, 035eae25, 4d341938.
- Every forward's SHA256SUMS were OK: 36c 32/32, 079d 14/14, f3ac 15/15, 078e 17/17, 035e 18/18, 4d34 18/18.
- Patch notes: 079d's DELTA covers 6153..079d only, so Council reviewed 36c..079d itself.
- At 4d34 every production .go blob in internal/buildadmission and cmd/zeo-build-admission equals 035e and 078e. 4d34 changes only docs and scheduler_test.go.
- Later test-only successors 9d1b77b0 and 9b447388 were announced and are NOT reviewed here.
- Rulings applied:
  - Architect a8eb231c (R1/R2);
  - the 13:21:31Z failed-kill ruling (record RESOLVED-EXPLICIT-RULING-1321.md, sha e07c3214..., forwarded by zeo-rt-review).

## Verdict: CHANGES
No unsafe DONE was found, and R2 is MET. Three things block it: (1) darwin -race is red; (2) R1 on darwin deviates from the ruling; (3) P1 mutant survivors.

### Build and test (darwin arm64 host)
- go build and go vet: linux/amd64 and linux/arm64 (CGO 0), and darwin/arm64 (CGO 1 and 0), exit 0 at every head. The linux test compile is 0, and gofmt is clean.
- go test -race -count=3 ./internal/buildadmission/...:
  - 36c: PASS.
  - 079d: FAIL (normal-no-descendants and TestStartBindsOnlyAfterTokenCheckAndPersistsBeforeReply).
  - f3ac, 035e and 4d34: FAIL 3 of 3, ONLY on TestStartBindsOnlyAfterTokenCheckAndPersistsBeforeReply (projection_start_test.go:125).
- Cause: the new revocation pre-check (server.go:353-361) returns 409 before persist, so a refused Start leaves no claims.json, and the test still expects one.
- This failure is platform-independent and also fails with CGO 0, so Linux is expected to fail the same way (NOT RUN on Linux).
- No DATA RACE at any head. No leaked stopped children in any run (0 ppid==1 fixtures).

### Rulings at 4d34
- R1, Linux: MET by code, NOT RUN. KILL, then census, then the sole reap, then probeReapedGroup sends signal 0 (client.go:782-792). Only ESRCH gives DONE normal_release.
- R1, darwin: NOT MET. This is a RULING DEVIATION for the Architect.
  - platformFiniteZombieOnly always refuses (finite_outcome_darwin.go:102), so client.go:690 returns UNKNOWN before any reap or probe.
  - Probe: EVERY darwin job with no descendants ends UNKNOWN, End is never called, and the claim is UNKNOWN_START with capacity held.
  - A positive route exists. Council probed this Mac: after reaping a zombie-only group, kill(-pg, 0) returned ESRCH, for a plain exit and for an escaped setpgrp child. With a live in-group member it returned 0.
  - So R1's "root reaped plus positive empty-group probe" is achievable on darwin without the removed sysctl exception. Recommended: on darwin, a zero-descendant KILL EPERM should go to reap, then the ESRCH probe, then DONE, exactly as on Linux. Or the Architect accepts darwin-UNKNOWN explicitly.
- R1, generic EPERM never DONE: MET by code. EPERM with descendants > 0 is an error; with descendants == 0 the proof is unavailable, which is an error; a post-reap EPERM probe is an error. A live process of another UID could not be built without sudo, so this is reasoned from code.
- R2, token revoked at /v1/end: MET.
  - scheduler.go:268 clears the token in the same durable transaction, and the server pre-check is at server.go:356.
  - Real-handler probe: after End, /v1/claim, end, inherit, retain, cancel and start all return 409 for the old token and for an empty one.
  - The receipt is owner-only: 200 for the owner, 409 for a foreign peer.
- R2, "group only" stated: PARTLY MET. It is stated in comments (server.go:36-37) and the doc, and the field is named group_cleanup_confirmed. There is no machine-readable scope field in the receipt; add one.
- The 13:21 failed-kill ruling: CONFIRMED-SAFE in behaviour.
  - After a failed KILL, finishFinite calls group.Reap() (client.go:915-919).
  - The result stays UNKNOWN (:862); DONE exists only in completeFiniteEnd (:1337), reached only from the normal path after the probe.
  - The retain hold is placed before any signal (:866), and End is never called on this path. If the retain ACK is lost, reconcile gives UNKNOWN_START with hold client_departed_native_unreconciled (server.go:198-209).
  - The single reaper is g.wait = cmd.Wait (:596, :768). Post-reap signals are refused by state.
  - Combined probe (fake and native darwin): cleanup EPERM gives waits=1, 0 signals after Wait, UNKNOWN, and a finite return of about one Grace period.
  - The ruling's required combined control does not exist in source at 4d34; it is announced for 9d1b77b0.
- The receipt is compatible with the 10:48 strict format, conservatively: it needs DONE, token "", a non-empty Result, Reason normal_release or killed_descendants, and a strict whole-document decode. Legacy DONE records that still hold a token are refused on purpose (the legacy-token control). R2 supersedes the 10:48 and Root "matching retry" idempotency (every End on DONE is now refused). Those records need a SUPERSEDED note.

### P2-A and P2-B
- P2-A (darwin -race green, no platform skip): NOT MET. It is red as above. Also, finite_run_test.go:246 is a darwin branch that accepts either outcome; see the own-cleanup-error-ignored survivor.
- P2-B (behavioural M7b): PARTLY MET.
  - The Reap()-site variants (unix.Kill, FindProcess) die on the behavioural canary and the AST scan.
  - The runFinite post-reap variants die only on the source scan (TestFiniteNumericSignalCannotEscapeOwnedBarrier).
  - SURVIVE: an alias (k := syscall.Kill), and raw syscall.Syscall(SYS_KILL).

### The four other-reviewer issues, checked independently
1. RT738-R1-079D-1, snapshot coherence: "non-coherent" CONFIRMED in substance at 079d; "false DONE" NOT CONFIRMED (the post-reap ESRCH probe is the authority). At 079d the exception could never pass anyway, because darwin getsid() returns -1/ESRCH for a zombie. Removed from f3ac on.
2. RT738-R2-079D-2, invented EOF: CONFIRMED at 079d (valid JSON, whitespace to 8 MiB, corrupt suffix gave a receipt of 200). FIXED from f3ac: the same file gives 409 (readTerminalState, server.go:74, :320).
3. Root-1, callJSON without the 12 s wrapper: CONFIRMED at 079d and f3ac (a hanging receipt returned after 8 s; "no deadline at all" NOT CONFIRMED). FIXED from 078e (client.go:1347, :1352): the probe returns after 1.01 s.
4. Root-2, symlink and FIFO under the mutex: CONFIRMED at 079d (a symlinked claims.json gave 200; a FIFO blocked over 2 s and a concurrent /v1/claim blocked too). FIXED from f3ac: regularFile uses O_NOFOLLOW and O_NONBLOCK (history.go:28-29); symlink 409, FIFO 409 promptly, no concurrent blocking.

### cda P3s: MET
The cancel ID (pre-start-cancel-wrong-id killed); production ready (the provided patches killed; Council's M11 variant survived once, with the log lost, so inconclusive); the finishFinite call site; the End Reason; the reload controls.

### Mutants at 4d34 (full package under -race; a kill means a new named-assertion failure beyond the baseline's one known failure)
- KILLED:
  - all 12 provided 4d34 patches, and the earlier ones that still apply;
  - Council's own: census loop skipped, probe treats any error as empty, darwin stopped-as-lost, end-inspect Result dropped, killed-flag false, TryLock once, M10, M12b, M7b in runFinite (syscall.Kill, unix.Kill, FindProcess), M7b in finishFinite, scheduler canonical and unknown-suffix, SIGCONT dropped.
- SURVIVED, P1:
  - own-probe-skipped: removing the post-reap ESRCH probe call from runFinite fails no test, so the R1 authority is unpinned where it is wired;
  - the M7b alias and raw syscall.Syscall;
  - own-cleanup-error-ignored: gives DONE normal_release on darwin, and finite_run_test.go:246 accepts it.
- SURVIVED, P3: generic EPERM as empty (backstopped only by the unpinned probe); zombie proof returns nil (shows the darwin DONE route works); scheduler DONE not refused (redundant with the server pre-check); M11 inconclusive.
- INVALID: server revocation pre-check dropped (vet failure). linux-wnowait compiles but was NOT RUN.

### Required for the successor
1. Fix TestStartBindsOnlyAfterTokenCheckAndPersistsBeforeReply (projection_start_test.go:125) for the revocation pre-check, so darwin and linux -race are green.
2. Pin the post-reap ESRCH probe call with a test that fails if the probe is skipped.
3. finite_run_test.go:246 must not accept DONE when cleanup failed.
4. Pin the post-reap signal exclusion behaviourally, so an alias and a raw SYS_KILL are caught.
5. R1 darwin: implement reap then ESRCH probe then DONE for zero-descendant jobs, OR get the Architect's explicit acceptance of darwin UNKNOWN.
6. Add a machine-readable group-only scope field to the DONE receipt.
7. The combined failed-kill control, as ruled (announced for 9d1b77b0).

## Council records note (pin discrepancy)
The Council cda30c4f record was mailed with sha 2a5ea8d7... at 12:19Z. At 12:23Z Council APPENDED the "Architect rulings received" section to it, so its current sha is d402a52b.... That is an append-only addendum by Council, not a rewrite. The mailed hash identifies the pre-addendum bytes.

## Process note
The Council agent's private dir under /Volumes/ZeoWork/zeocouncil/tmp-cond vanished between about 13:25Z and 13:54Z. Cause, established by Council at 13:55Z: the whole /Volumes/ZeoWork volume is UNMOUNTED. The mount point is the empty root:wheel d--x--x--x directory dated 03:38. Two re-checks were lost: M11 and the server pre-check mutant.

## NOT RUN
Linux tests and mutants, make, verify and verify-publish, any real server or network, python3, sudo, a live process of another UID. Native admitted-venue qualification is separate.

## Published 2026-10-20T15:31Z
Held in the session scratchpad while /Volumes/ZeoWork was unmounted (about 13:25-13:54Z until 15:30:10Z, when it remounted as /dev/disk7s1). Published unchanged apart from this note.

## Architect ruling received 2026-10-20T15:36Z (ans_ccd5cdc182fb2d42)
- Blocking item 2: NO deviation is accepted. Darwin implements the same rule as Linux: reap plus a positive ESRCH probe gives DONE normal_release; anything else gives UNKNOWN. The removed sysctl exception stays removed. Items 1 and 3 go to the scheduler as written. Council reviews the successor against this.
