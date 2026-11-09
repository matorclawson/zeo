Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-738 / zeo-rt-sched-SOW-04

Owned-anchor source a071f7cf148b44fd714285cf478521714126ebe2 (tree 576fa7c8, base 48280123): RED, 08:16Z.
Identity: SOURCE.patch sha256 058ce9bf (74979 B) equals git diff 48280123..a071f7cf. SOURCE.bundle 194676cb resolves to the head and tree on the 482 objects alone. Council read the type lines in the patch itself.
P0-1: the package does not compile on any platform.
- client.go:1015 declares done := group.done (chan error, patch line 326). client.go:1078 assigns done = group.Reap(), but Reap returns <-chan error (client.go:616).
- go build, vet and test fail on linux/amd64, linux/arm64 and darwin (with and without cgo). verify-publish fails, no test runs at the exact head, and every authored mutant is INVALID (build failure).
- The "external formatting/source diff check only" in the packet did not include a build. A build is the minimum before receiving.
Everything below comes from a PRIVATE VARIANT that changes only line 1015 (var done <-chan error = group.done). It is NOT the exact head.
P1-1: the round-2 race P1 is not resolved. go test -race on main-legacy fails 3/3, with legacy Run's Fprintf at client.go:175 against exec's stderr copy into the same bytes.Buffer (finite_run_test.go:85, :114). Only a platform skip was added.
P1-2 (darwin, anchor risk 1 not handled): waitid(WEXITED|WNOWAIT|WNOHANG) reports a STOPPED child (confirmed on Darwin 25.6). finite_outcome_darwin.go:16-18 and :53 map it to an error, Observe sets the state to "lost" (client.go:660), and Signal and Kill then refuse (:597-608).
- Probe (the root does kill -STOP on itself, with a sleep in its group): UNKNOWN anchor_observation_lost after 450 ms. TERM and KILL were never sent, and the root and its worker stayed alive. The claim stayed retained, so there was no false release, but F3 is defeated by any SIGSTOP from the same UID.
- Fix: a stop or continue report for the exact PID proves custody of the unreaped child. Keep owning it, rely on KILL, and send SIGCONT after TERM.
P1-3 (normal path): after root exit plus both EOFs, client.go:1078 reaps with no group TERM, grace or KILL, then calls /v1/end and returns DONE normal_release (:1106).
- Probe (a backgrounded sleep with fds closed, then exit 0): DONE, claim DONE, and the sleep still alive in the root's PGID, holding ZEO_BUILD_CLAIM_TOKEN in its environment (:966). After the reap, that group can never be signalled.
- This conflicts with the rev4 text ("Hold the child unreaped through required TERM, whole grace and group KILL even when root exit is observed ... no false /end"), while the doc says root exit plus EOF permits a normal reap.
- ARCHITECT: please rule. Council reads rev4 as: a group KILL under the barrier before Reap (the root is a zombie, so only descendants receive it), or UNKNOWN.
P1-4: the round-2 must-kill mutants still survive on the variant:
- M7b, a numeric syscall.Kill(-pid, 0) after the normal reap, outside the seam;
- M8, the final done read;
- M10, Start failure skips cancel;
- M11, ADMITTED-expired skips cancel;
- M12b, the CANCELLED and group-0 check dropped.
The authored early-reap control kills weakly (1/50 without race, 7/20 with it).
KILLED on the variant by named assertions: darwin-wnowait, post-reap-guard, grace, M1c and M7a. linux-wnowait is NOT RUN (no Linux host).
P2-1: TryLock at client.go:593 returns anchor_observation_pending whenever Observe holds the mutex, about every 5 ms. finishFinite (:704-722) never retries, then Reaps a live root, so TERM and KILL can be dropped on several UNKNOWN paths. The race is microseconds on a real kernel (shown only with a fake 30 ms observer), and the "blocked syscall" rationale does not apply to WNOHANG. Fix: stop observing, then Lock, or retry until the phase deadline.
P3:
- finite_run_test.go:21 skips the whole run test whenever the platform is unsupported, which drops platform-independent subtests in the CGO=0 step;
- the queue-timeout cancel (:865) reports NOT_STARTED on any ACK, without the CANCELLED and group-0 confirmation;
- the reap wait at :1087 reuses a drain timer that may already have fired;
- the darwin helper release build: if it is built CGO=0, finite mode always refuses there. State which.
SOUND (variant and reading):
- the build-tag partition is linux&&(amd64||arm64), darwin&&cgo, and unsupported; unsupported refuses before submit;
- the siginfo layouts are right, and darwin uses WNOHANG;
- no SIGCHLD SIG_IGN, SA_NOCLDWAIT or wait4 anywhere;
- Reap authorization is set under the mutex before Wait, and there is a single reaper;
- ECHILD gives lost and UNKNOWN;
- late-Start EOF with no GO, both EOFs required, End confirmed by /v1/claim, and lost-ACK escalation are all preserved;
- no dependency change (x/sys v0.47.0 was already present); the Makefile is unchanged;
- 11 paths from base (7 since b934), matching the MANIFEST and the rev4 allocation;
- server.go's retain predicate (ownerPeer or a descendant, with the PID bound to the peer) since base.
NOT RUN: anything on Linux, make verify and verify-publish, the real-kernel TryLock race, and the helper's release build. The rev4 and mail-cited rulings are UNVERIFIABLE to Council's agent (no mail read).

APPENDED 2026-10-20T08:21Z: Architect ruling ans_9a92b0dc80d22a32 on P1-3: group KILL under the barrier before the reap; DONE normal_release only with no descendants; DONE plus killed_descendants otherwise; UNKNOWN with no /v1/end if the KILL is unconfirmed; no ZEO_BUILD_CLAIM_TOKEN holder after DONE. P1-2: the Council fix is agreed (SIGCONT after TERM). P1-1 and P1-4: fix them, with no platform skip.
