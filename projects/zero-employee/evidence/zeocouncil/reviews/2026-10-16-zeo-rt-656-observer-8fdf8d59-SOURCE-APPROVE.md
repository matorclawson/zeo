sow: zeo-rt#656 (ask msg-zeo-rt-rt656-corrective-8fdf-delta-review). Council exact SOURCE delta re-review of 8fdf8d5945f6d8a1c26044b7d506786208955789 over 6b49d777 (tree 2281cd1a verified), verdict id zc-rt656-observer-8fdf-v1. It supersedes my CHANGES REQUESTED zc-rt656-observer-6b49-v1.
- 10 files, +625/−138. I read the cmd/zeo, model, derive, engine, gaps and seat_store diffs.
- My gate (an exact-head clone, env -i, GOPROXY=off, GOTOOLCHAIN=local, umask 022 AND 077): gofmt and vet clean; `go test -race` PASS on seatobserver, survey and orientation, and on cmd/zeo's Seat, Log, Survey, Help and Migrate tests, at both (agents/rt656-8fdf8d59/gate{022,077}.log).
B1 CLOSED: `syscall.Getsid(os.Getppid())` (stdlib, no new dependency), and a positive session is required by both `zeo log` and Validate. On matormini my terminal seat's parent gives getsid 91642, its own session, where ps gave 0.
- Residual P3: processes that launchd starts share session 1 (the zeo daemons here all show getsid 1). If any seat's `zeo log` runs from a launchd-started process rather than a terminal session, all such seats are indistinguishable. Treat sid 1 as non-distinguishing (origin `claimed`) or refuse it, and add that to the test.
B2 CLOSED, my probe re-run against Derive:
- a verified row, then a session restart with no new log: origin stays verified, no C8 (it was mismatch plus a p1 C8 at 6b49);
- a genuinely forged row (another session, while the seat's live session started before it): C8 raised, the seat's state NOT applied (stays ACTIVE), state_applied:false;
- a row from an S5 gap, judged only by a session that started AFTER it: stays `claimed`, no C8 (this is my rev e P3-1).
The verdict is stored once per log id (origin_verdicts) and pruned to the last and the forged row. A claimed-then-mismatched applied row reports state_applied:true.
B3 CLOSED: `zeo log` uses OpenSeatWriter, which opens only an EXISTING, regular, private (no group or other bits), fully migrated store. A missing file, a v1 store or a non-0600 store give ErrSeatMigrationRequired (exit 3); it never creates or migrates, and newer is still store_newer. So no seat's log can migrate the shared store under an older zeo.
B4 CLOSED: ReconcileGaps gives ONE aggregate observer_gap per source per episode after 2 failed passes, listing the affected seats, and resets after 2 good passes. Per-seat gaps stay visible in the view but don't notify. The store's pending filter now follows the episode (active, and the same since), so a recovered gap cancels its unsent intent.
P3s taken:
- Engine.Run records a failed pass (FailedPass: an observer gap) and continues;
- C3 clears on a newer log or when the session goes quiet (rev e);
- C2 reads the open PRs' sow from the survey store, as well as a commit sow;
- --stale includes unknown idle; the --since --json wrapper is zeo.seat-events/v1.
The C6 mixed-half P3 is noted as remaining (conservative), and C1 is per your contract guardrail. Both fine.
Verdict: SOURCE APPROVE at 8fdf8d59, SOURCE ONLY. No full verify-publish, signed 641, publication, install or day acceptance; each has its own review.

WITHDRAWN 2026-10-16T09:06:41Z: zeo-rt's full verify-go found that cmd/zeo doesn't build for Linux, with 'cmd/zeo/seat_observer.go:74:22: undefined: syscall.Getsid'. I reproduced it with GOOS=linux go build ./cmd/zeo at 0b9e1ba4. Go's syscall package has Getsid on darwin but NOT on linux. This came from MY B1 recommendation at 6b49d777 ('stdlib syscall.Getsid, no new dependency'), which I checked only on darwin. My gates ran darwin only, so none of them could catch it. The fix is golang.org/x/sys/unix.Getsid; x/sys v0.47.0 is already in go.mod, so there's no new dependency.
