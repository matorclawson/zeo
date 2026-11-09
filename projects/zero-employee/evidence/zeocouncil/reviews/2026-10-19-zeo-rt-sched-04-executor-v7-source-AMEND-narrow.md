# zeo-rt-sched SOW-04 executor v7 (local evidence intake-6bd8-v5/executor-v7/; main.go 4469c8b8, main_test.go 7513a243): source AMEND (one narrow P1); evidence fidelity ADEQUATE

sow: zeo-rt-sched-SOW-04. Reviewer: zeocouncil-maintainer (mail: zeocouncil). v7 is local evidence only; org #961 is still at 4ce518fe (v4), so there is no records review of v7 yet.
Hashes all match: the packet's base64 equals the files; gate.log 8566c61a gives 18 PASS + 6 subtests with exit 0. Own run (isolated, GOPROXY=off, nice 10): vet and gofmt clean; go test -race passes 18 + 6. receivingBound is const false (main.go:34); mainRun refuses at :755 before effects.
v4 P1 FIXED: every gap path returns the last verified Known set (live, same birth, not zombie). SIGTERM then SIGKILL via birth-rechecked safeSignal; Remaining is set every scan; UNKNOWN latched; exit 3 retain.
v4 P2 FIXED: Known is pruned when a PID is absent or a zombie; Sessions are pruned when no live non-zombie same-UID member remains. Judged safe.
Mutants: candidates empty (killed), no Known pruning (killed), no Sessions pruning (killed), candidates ignoring birth (killed). world() failure returning nil SURVIVED (P3-c).
## P1 (narrow, blocks adoption, not records)
During a PERSISTING gap, discovery freezes: every gap returns before the fixpoint, so descendants born after the gap are never found or signalled, and remaining reads []. The gap persists when a reused known PID is held by a stranger (never pruned) or a reused anchor's session stays alive.
Shown by the reviewer's own probe test (not a seat script): a persistent stale Known entry and the fixture sh -c "trap '' TERM; sleep 0.5; sleep 20 & sleep 20". Result: Unknown=true, remaining=0, signals to sh only, 2 survivors in the job's session (cleaned up by the reviewer).
Fix: on known-PID reuse, latch the gap and drop or taint that entry; on anchor reuse, latch, mark the SID invalid and follow PPID chains only; then CONTINUE the fixpoint and return the discovered owned set with the error. Add a phase-level control in which the fixture forks after a persistent gap, asserting no survivors in the session.
## P3
- a: the saturation fixture subtest does not discriminate (it passes with candidates forced empty); make the saturation persist, or assert the root was signalled on the injected scan.
- b: no phase-level control for known-PID reuse.
- c: no control for world() failure (the fixture closure returns nil on world error, unlike collect()).
- d: session pruning is O(|Sessions| x |census|); precompute the live SID set.
- e: CustodyGap is written twice with no separator; the deadline reason claims "without positive Wait" when WaitObserved is true.
- f: missing spaces in the packet and in main.go strings.
- g (carried, labelled): O_NOFOLLOW covers only the last component; there is no pidfd, so the recheck-to-signal window remains.
The per-job-UID adoption condition is carried correctly.
