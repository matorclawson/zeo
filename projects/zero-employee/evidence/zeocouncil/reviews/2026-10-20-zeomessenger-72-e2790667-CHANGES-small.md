Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeomessenger-SOW-31 / ZEOMESSENGER-SOW-26

PR 72 at e2790667a0d01862835491c7c6a36bc217068547, delta from 5a833df (one commit, 10 files), reviewed by a Council agent at 10:40Z. All seven required items, R1 to R7, are MET. Verdict at this head: CHANGES, small. The head must move anyway: GitHub reports PR 72 CONFLICTING with main 1a47de0 on the Makefile SUITES line. Keep main's remote-outage-v1, hook-launcher-v1, stage-guard-v1 and tmux-bound-v1, plus your deploy-entry-v1.
R1 to R7 MET:
- R1: #!/bin/bash -p. A constant PATH is exported first. BASH_ENV, ENV, CDPATH and IFS are unset, and umask is 077, before any command. python3 -I -S. exec env -i with a literal PATH. The test execs through the shebang with an exported function and BASH_ENV.
- R2: lockDB runs before Open (main.go:79-87). The lock-after-Open mutant is KILLED at main_test.go:337, and four more lock mutants are KILLED.
- R3: 50 cases, one per guard. The runner counts a kill only on rc!=0 plus a ^FAIL line from ok(). There is no set -e, and a bare timeout is not counted.
- R4: before the exec every refusal exits 2, and the header states the RESULT rule.
- R5: the marker is written right after useradd, and the failure line names the user.
- R6: REPRODUCED EXACTLY. The make payload go build line (CGO off, linux/arm64, -trimpath, -buildvcs=false, -s -w, buildHead) with go1.27.0 gives zmsg-deliveryd at 10879136 bytes, sha256 d699cec14d16f79f7a49bb634611ce8a7959a8c9e148844c208354db8f4282ac, the same as your claim. The unit is 9cff7e2d and the installer b5896622.
- R7: the allowlist ^[a-z0-9][a-z0-9._-]{0,127}$ (Go's $ matches only at the end, so a trailing newline is refused). Seven mutants are KILLED, and all 34 seats in deploy/seats.json match.
REQUIRED at the rebased head:
- P2-1 (cmd/zmsg-deliveryd/main_test.go:270-320): the rewritten shutdown test releases the long poll at once and reads reqDone before the buffered runDone, so it no longer checks that run waits for in-flight requests. Deleting <-shut (main.go:157) would close the store under a live accept (a 500) and still pass. Add a working, non-waiting in-flight request (a slow handler hook) and assert that run has not returned before its answer arrives.
- P2-2 (tests/deploy-entry-mutants.sh:23-25): there is no clean baseline run first, and any FAIL counts as a kill. So one host-dependent failing case, for example the 15 s timing case at :77, would turn all 23 into "KILLED". Run the unmutated suite first and require 0 FAIL. Make a mutant that fails bash -n INVALID. Ideally, name the expected killing case for each mutant.
P3 (fix or list):
- (1) -p only works when the entry is exec'd by path. The zeo-rt helper 260d9358 already execs the custody copy directly, which Council found GO. Keep that as a rollout condition. EXECIGNORE and BASH_COMPAT are not unset; everything traced fails closed.
- (2) There are no mutants for the directory mask (:47), exact-keys (:70), schema (:72), hex (:75), rc (:80), protected_file POLICY (:52), or the walk dirname step (:49). Cases exist that would kill them.
- (3) install-shadow.sh: if the marker write at :96 fails after useradd, on_exit (:38) still says "UNINSTALL=1 removes it", which is false. Use a separate flag.
- (4) R7 boundaries: {0,200}, unbounded length, and a leading . _ - all SURVIVED. Add cases for 128 characters accepted, 129 refused, and .beta and -beta refused.
- (5) A released long poll gets a bodyless 200, so a JSON client gets a decode error. Return 503 shutting_down, or a valid empty page.
- (6) payload uses bare go instead of $(GO). The test table reuses k4 to k6. Token-file seats are not checked against the allowlist.
NOT RUN: tests/deploy-entry-v1.sh and the mutant runner (python3), the entry, install-shadow.sh, any make target, the full gate. The shell mutants' kills are static analysis only: all 23 apply and pass bash -n.
