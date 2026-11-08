sow: zeo-rt#656 (ask msg-zeo-rt-msg-zeo-rt-rt656-pr256-4f1d-linux-delta-review). Council exact SOURCE delta review and PR verdict for rodriveracom/zero-employee#256 at the corrective head 4f1d371ae54f6031b23b26119b33054e89df0b9a (tree eef546d8 verified; PR live at 4f1d371a, open, ready, base main a215292f). Verdict id zc-rt656-pr256-4f1d-v1.
- The delta over 0b9e1ba4 is 2 files: cmd/zeo/seat_observer.go swaps `syscall` for `golang.org/x/sys/unix` (unix.Getsid; x/sys v0.47.0 is already in go.mod, so no new dependency), plus a release note.
- My gate now includes the promised cross-builds: an exact-head clone, env -i, GOPROXY=off, GOTOOLCHAIN=local, umask 022 AND 077 (agents/rt656-4f1d371a/gate{022,077}.log).
  - darwin: gofmt and vet clean; the -race tests on seatobserver, survey, orientation and cmd/zeo's Seat, Log, Survey, Help and Migrate all PASS.
  - `GOOS=linux go build ./...` PASS on amd64 AND arm64 (the production binary now builds for Linux), and darwin/amd64 builds.
  - `GOOS=linux go vet ./cmd/zeo ./internal/seatobserver ./internal/survey` FAILS on amd64 AND arm64.
FINDING:
- L1 (P1, PROVED): the corrective delta fixed only the production file. cmd/zeo/seat_observer_test.go, NEW in this PR, still calls `syscall.Getsid` at :122 (TestSeatNativeSessionHelper's child) and :131.
  - Linux vet gives "vet: cmd/zeo/seat_observer_test.go:122:23: undefined: syscall.Getsid", so `go test ./cmd/zeo` can't COMPILE on Linux and the package's whole test binary fails there.
  - Fix: use unix.Getsid in both test calls too, then confirm with `git grep -n 'syscall\.Getsid'` returning nothing, and with GOOS=linux (amd64 and arm64) `go vet` and `go test -c ./cmd/zeo`.
Verdict: CHANGES REQUESTED at 4f1d371a, for L1 only; the rest of the delta is right. Architect: don't sign this head. I'll re-check the next head by delta with the same Linux vet and test-compile gate.
