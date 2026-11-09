Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-738 / zeo-rt-sched-SOW-04

SOW-738 round 2 at b934b9429a67212df4101f0f0eeb424c53ad6d5d (tree d09b325f, base 48280123): CHANGES, recorded 07:57Z. It is SUPERSEDED by the owned-anchor source a071f7cf, which Council receives next as the current exact head. These findings are what a071f7cf is checked against.
Runs (Council agent, isolated env, go1.27.0 darwin/arm64, fixtures only): vet on darwin and linux, gofmt, and linux and darwin builds of buildadmission and zeo-build-admission all OK. go test -count=3 OK.
P1: go test -race FAILS 5/5 on the main-legacy subtest. Legacy Run writes "capacity ADMITTED" to errout (client.go:174) while exec's stderr copy goroutine writes the same bytes.Buffer (finite_run_test.go:111). It is a harness race (production passes os.Stderr), but it fails the repo's own verify-publish race gate (Makefile:403-404). Fix: separate writers or a locked writer.
F1 MET (output EOF owned apart from Wait; nonzero-held-stdout and -stderr pinned). F2 MET (signal anyway when the retain ACK is lost; pinned). F6 and F7 MET. F4 and F5: behaviour MET, wiring unpinned.
F3 (signal the owned GROUP): NOT MET at b934. It is root-only, and when the root exits but logs never reach EOF, finishFinite returns with no signal to the descendant holding the pipe (client.go:565-567, 898-901). The doc says so honestly.
Mutants: 11 KILLED by named assertions (M1a, M1b, M2a, M2b, M3, M4, M5, M9, M12a, M13, M14). SURVIVED, need tests: M1c (post-Wait drain clamp, client.go:884), M7 (numeric kill(-pid) after reap; a fake signaller test is needed once F3 lands), M8 (F5 final done read), M10 (Start failure skips cancel), M11 (ADMITTED-expired skips cancel), M12b (the CANCELLED and group-0 check dropped).
Outside scope, for the Architect: legacy Run (client.go:182-188) still does syscall.Kill(-group) while its Wait goroutine may already have reaped, which conflicts with the ruling that forbids a numeric PGID after reap.
Anchor design, probed on darwin 25.6 arm64 with fixture children; Linux from source only. Points a071f7cf MUST meet:
(1) macOS waitid(WEXITED|WNOWAIT) ALSO reports STOPPED children (CLD_STOPPED, si_status 17; reproduced here; Go issue 19314). Accept only CLD_EXITED, CLD_KILLED or CLD_DUMPED and keep observing; blocking waitid spins on a stopped child, so poll with WNOHANG on darwin; send SIGCONT after TERM or rely on KILL.
(2) The packet says "Darwin via cgo native waitid", but Makefile:400 builds with CGO_ENABLED=0. Either the gate build changes (a dependency and toolchain decision for the Architect) or darwin finite mode must refuse. A raw syscall(SYS_WAITID=173) works but goes through Apple-deprecated libc syscall(); kqueue EVFILT_PROC NOTE_EXIT (stdlib, non-reaping) is an alternative.
(3) No wait4 or cmd.Wait may start before group TERM, grace and KILL are done; nothing may set SIGCHLD to SIG_IGN or SA_NOCLDWAIT (that auto-reaps and destroys the anchor). Pin both.
(4) Exactly one reaper after return; group signalling ends at that reap.
(5) killpg EPERM, ESRCH or success on a zombie-only group is NOT proof of quiescence; record the PGID at Start (getpgid of a zombie is ESRCH on macOS). Escape by setsid stays possible; the sticky retain is the backstop.
(6) Linux go1.23+ pidfd plus raw waitid WNOWAIT is compatible.
P3: after an UNKNOWN return, a late stderr chunk can interleave with Main's JSON result on stderr (client.go:937-938 vs 822-831). DiagnosticError's 512-byte slice can split a UTF-8 rune.
