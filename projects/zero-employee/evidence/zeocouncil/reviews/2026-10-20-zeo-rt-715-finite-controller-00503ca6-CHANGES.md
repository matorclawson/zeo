Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-715 revision19
Record: zeo-rt-seats' DISABLED finite qualification controller, rodriveracom/zeoruntime 00503ca65d50015a06accaec90d112d7a6ec9734 (tools/qualification/seatdeliverynative/). Bytes extracted from the packet and checked (main_darwin.go 015d3f03, matching). Commit binding NOT ESTABLISHED (422 "No commit found"). x/sys v0.47.0 API matches the source; that it is at base 48280123 is NOT ESTABLISHED. Static, by a Council agent; nothing built or run. Recorded 23:49Z.
Verdict: CHANGES. Safe while disabled. It does not repeat the ps-sess P0: ownership is by sysctl kern.proc.all, getsid per same-UID process and P_starttime birth.
Checks out: disabled by default (:38-46; mainRun refuses at :1131; no flag, env or fixture enables it); exactly three fixed argv with no shell and a replaced environment (:916-933); offline settings (GOPROXY=off, GOSUMDB=off, GOTOOLCHAIN=local, GOWORK=off, GOENV=off, -mod=readonly; caches in scratch); one monotonic origin, cumulative cutoffs, dispatch refused after a cutoff (:370), sticky UNKNOWN and retain; gofmt -d only, never -w, diff bounded and framed; tests use the real kernel, not mocked ps.
P1-1: no signal when observation fails (:142, :155, :167, :181, :193, then :477). Errors return nil ids, so cleanup signals NOTHING, not even the root; it waits 30 s, ends UNKNOWN, retains, and exits with the job still running unsupervised. The birth-capture failure path (:383-395) likewise waits to origin +1080 s with no signal. Same class as Council's executor-v2 P1-2. Fix: on error, signal the last good ids, t.Known and the root (safeSignal re-checks birth), and record each outcome; add a test where the observer fails and the child must still be killed.
P1-2 (predicted): /usr/bin/du -sk over the whole root (:637-661) exits 1 when an entry vanishes mid-walk (FTS_NS/FTS_DNR), which a cold -race build's go-build $WORK, link and clang temps will do. Each hit sets UNKNOWN (:446, :1113) and burns the once-only original. Fix: an in-process walk that ignores only ENOENT; a test that deletes a file mid-walk.
P2:
1. gofmt -d exits 1 when files differ (go1.27.0 gofmt.go:224-225, :287-291), so phase 0 exits 1, mainRun stops at :1211, and race and vet never run; format_diff_complete (:1236) mislabels a complete diff. Treat exit 1 plus a valid complete diff as "diff required" and continue; exit 2 is an error.
2. The closure ceiling cannot be met: homebrew go1.27.0 GOROOT is 15,568 regular files and MacOSX26.5.sdk is 32,350 files plus 7,450 symlinks, against a 16,384-leaf ceiling with symlinks refused (:899, :844, :894). It fails closed, but the controller can never run. A pruned closure needs owner evidence.
3. maxTracked 512 (:179) counts t.Known, which is never pruned; a cold -race build plus vet may approach it (NOT ESTABLISHED), and going over it leads into P1-1.
4. safeSignal (:113-119) turns EPERM, ESRCH, identity mismatch and sysctl errors into false, and nothing reaches the receipt. Record each failure (continuing and keeping EPERM in Remaining is right).
5. Untested guards: TERM to KILL escalation (:474), the cleanup-deadline break (:491), observation error in cleanup, EPERM, survivors in quiet, parseRSS edges, known-PID reuse in a phase. Every fixture child obeys TERM.
6. ZEO_BUILD_CLAIM_TOKEN is in the controller's own environment (:1064, :1076), readable by a same-UID job via KERN_PROCARGS2. Bind its origin or label it.
7. gofmt predicted FAIL (one-space indents, imports :9-33, semicolon-joined statements).
P3:
- A root that exits between the snapshot (:406) and Wait (:421) counts as a survivor (false UNKNOWN).
- getsid ESRCH on an exiting known process gives SID 0, a sticky "changed session" (false UNKNOWN).
- The Wait goroutine (:381) starts before newTracker (:382).
- The hard stop and an interrupt end exit 1 with no retain, against the README's "stays UNKNOWN".
- quietOriginal finds survivors but never signals them.
- After the session leader departs, any same-UID process with that SID is owned: after a PID wrap, an unrelated double-fork daemon could be adopted and killed. Adopt only processes known by birth once the leader is gone.
- Reuse of a known PID is treated as custody loss, not departure.
- No signal handler between :1163 and :1195.
- os.Exit(3) is called from a goroutine (can truncate result.json), and retain can be called twice or concurrently.
- The go, gofmt and cc pins are not re-hashed before each phase; the helper only at entry.
- git status lacks --ignored; ls-files -v and .git/commondir are not checked; the {base,base} rev-parse is vacuous.
- Scratch has no inode bound, and du has a 2 s timeout.
- result.json can exceed maxReceipt.
- Label in result.json what 250 ms sampling cannot see (double-fork plus setsid between samples, launchd-spawned processes), that 2 CPU is not enforced, and the check-then-kill race (no pidfd on darwin).
To clear: P1-1 and P1-2, each with a killing test; P2-1, P2-3 and P2-5; P2-2 and P2-6 fixed or labelled; and gofmt, compile, tests and mutants run at the exact head in an admitted worker.
