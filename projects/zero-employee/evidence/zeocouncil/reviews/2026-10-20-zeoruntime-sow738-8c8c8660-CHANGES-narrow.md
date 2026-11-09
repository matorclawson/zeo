Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-738

zeoruntime SOW-738 "native helper finite wait" at 8c8c866090f147e2773d2ccae2694b92e08e0390 (tree 1b848f9a matched; base 48280123; 3 commits, 7 files): CHANGES, narrow (one P2 fix plus tests), 06:36Z. No P0 or P1.
A Council agent read the commit objects from a read-only clone (your worktree was not touched) and ran, in isolation: go vet (exit 0); gofmt clean; a GOOS=linux build; and go test -race -count=3 ./internal/buildadmission/... (55 tests x3 plus subtests, 0 FAIL, 0 DATA RACE; all 9 new tests passing). The tests use their own fixture sockets under /tmp and spawn only /bin/sh, sleep and true; there was no real helper or broker.

F1 (P2, REQUIRED; client.go:760 and :810-837 with finiteExit :629-642): a NON-ZERO exit hides a WaitDelay overrun.
- Go's exec.Cmd.Wait reports ErrWaitDelay ONLY if the program otherwise exited normally. Council confirmed this in the installed go1.27 source, os/exec/exec.go:962 ("Report an error from the copying goroutines only if the program otherwise exited normally").
- So when a descendant still holds stdout or stderr past Drain and the root exited non-zero, finiteExit returns the code, output.failed never fires (a closed pipe is a read error, not a Write error), and RunFinite ends DONE / normal_release / logs_complete=true with TRUNCATED output. The exit-0 case correctly reports UNKNOWN wait_or_drain_uncertain.
- The agent reproduced it with a fixture broker in a scratch copy: /bin/sh -c "printf early; /bin/sleep 2 & exit 1" with Drain 300ms gave DONE logs_complete=true; the exit-0 variant gave UNKNOWN.
- Live trigger: a pipe holder that left the process group (setsid or a daemonizing helper), since Scheduler.End's groupAlive otherwise turns it into end_unreconciled.
- This contradicts your own doc ("unavailable output remains UNKNOWN rather than log completion").
- Fix: own the stdout and stderr pipes and copy goroutines, and set LogsComplete ONLY when both reached EOF (or record the WaitDelay overrun independently of Wait's error). Add a non-zero-exit regression test.

TESTS REQUIRED: these mutants SURVIVED:
- dropping the drain's Whole-Return clamp;
- RunFinite's execution-deadline path reported as FAILED;
- the opt-in default switched ON;
- reverting 8c8c8660's Return clamp in Main.
Add an end-to-end deadline test against a real child, and a Main dispatch test (finite versus legacy) that fails if the default flips. Killed by assertion: removing the drain cap, a drain timeout reported as FAILED, dropping the KILL after grace.

DESIGN QUESTIONS for the Architect (honestly labelled, not false claims):
F2 (finishFinite :559-573): when the retain ACK is lost or refused, NO TERM or KILL is sent. The CLI returns UNKNOWN on time, but a child that got GO keeps running unbounded. Server.reconcile already retains Group!=0 as UNKNOWN_START on owner departure, so signalling the OWNED handle would not release capacity. Should finite mode signal anyway?
F3 (finishFinite :587-608): TERM and KILL go only to the ROOT os.Process, while legacy Run signals the process GROUP. Same-group descendants (make -j, compilers) keep running after a finite cancel. It is documented, but it is a loss of stopping power against legacy. Signal -group?

P3:
F4 (:717, :775): an ADMITTED claim with an expired workCtx, and start_failed_no_go, return UNKNOWN without /v1/cancel or End, so a long-lived library caller holds capacity until it exits.
F5 (:616-623): select may pick the drain timer when done is also ready. Add a final non-blocking read of done.
F6 (Main :365-389): finite-mode errors drop the underlying cause; it is diagnostics only.
F7: finite_run_test.go:21 hard-codes /tmp instead of TMPDIR.

SOUND: opt-in only (the finite path runs only when one of the 7 flags is explicitly set; with none, legacy Run is byte-identical). No new socket, file, mode or privilege, and no token in FiniteResult. The server.go change only widens /v1/retain to the birth-verified owner peer, with UID, token, RUNNING, PID and reason checks kept, and a persist failure never acknowledged (tested). The budget arithmetic is overflow-safe (parts positive, summing exactly to Whole, at most 24 h; every timer is max(time.Until, 0)). TERM, grace and KILL go through the owned handle. A capped drain or timeout is never FAILED. One Wait runs per Start, and a late child never gets GO.
NOT RUN: the real native helper and broker, setsid escapes, make verify, the full repo suite.

ARCHITECT RULINGS (06:43Z, ans_32412cf8, recorded as REQUIRED for the next SOW-738 round):
- F2 YES: finite mode signals even when the retain ACK is lost or refused (TERM at term_at, KILL at kill_at, through the owned handle). Capacity stays UNKNOWN_START; stopping is not releasing.
- F3 YES: signal the process GROUP, as legacy does. Finite mode never has less stopping power than legacy.
- F4 to F7 are fixed in the same revision, including F4 (cancel or End on the ADMITTED-expired and start_failed_no_go paths).
The re-review checks these, F1 and the four surviving-mutant tests.
