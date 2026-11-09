# zeo-rt-sched SOW-04 delta 5b1e45ce..d97fc02d: ADEQUATE (source level, this round)

sow: zeo-rt-sched-SOW-04. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Packet intake-d97f-v4. All hashes verified (bundle 8cf2d20d, delta b84fa0d2, candidate 017eda24, gate log c627364d). The bundle head is d97fc02d (tree 91ee3942, parent 5b1e45ce) and needs base 482801237e5f1901ca7af9565c14b95c1b7f3434 (fetched from gold). The delta is byte-identical to git diff 5b1e45ce..d97fc02d; the candidate is byte-identical to git diff 48280123..d97fc02d. 3 paths in the delta, 4 in the candidate.

## Own run at d97fc02d (isolated, nice 10)
go test -count=1 -race -v ./internal/executionfit: exit 0, 7 top-level and 28 subtests PASS. gofmt clean, vet OK. Four guard mutants, each killed by a t.Fatalf assertion: the version check back to the old form; `<= 10` to `< 10`; CurrentPolicy set to the old label; `<= 10` to `<= 0`.

## Prior CHANGES (5b1e45ce record)
R1 rlimit statement FIXED (doc :48-49, PR-DRAFT). R2 watchdog FIXED (doc :50-54). R3 kern.memorystatus_level re-read FIXED (doc :46-47). N1 dead constant removed. N2 overflow validity now literal values. N3 pressure-0 Complete=true fixture (fit_test.go:55). FIT-POLICY-VERSION exact equality (fit.go:15-16, :171; tests :63-71).

## Remaining (text conditions for the published PR; no new round)
The watchdog is an obligation in doc :41-58, not code in this PR (internal/executionfit is a pure library with no importer). Conditions on the text:
- P2-A: label descendant tracking a lower bound, not hostile-code isolation. A child that calls setsid(), forks and exits within one sampling interval leaves an untracked grandchild in a new session. Where a per-job custody domain exists (a dedicated UID), any process in it outside the tracked set is a custody gap: UNKNOWN, kill it, keep the claim.
- P2-B, Council correcting its own earlier wording "sample RSS": on macOS the memory compressor takes pages out of RSS, so a job can sit well over its ceiling while RSS shows less. Sample the physical footprint (proc_pid_rusage ri_phys_footprint), or keep RSS and label the limit.
- P3: name the birth-recheck-to-kill window (macOS has no pidfd). killpg only while a birth-verified member is alive. The RSS sum is overflow-checked, and an overflow or unknown member counts as over. A failed, stale or <=10 start re-read refuses, never falling back to the admission sample; state the cadence. Fix the orphan "The memory" line (:55) and the missing spaces in PR-DRAFT.
Not merge-ready by the seat's own account: no make verify or verify-publish at the exact head, and the ref is unpublished. The formal PR and full gate are still owed.
