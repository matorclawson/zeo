Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: pomar-SOW-87 rev7

Pomar finalizer e182c0aca07d489f4a597545ed4d49ecdededcdc (tree 223fcf80ca1301f8809f75c41bf3c087bc25ca15): SOURCE GO as the delta against Council's dbaa3cf7 CHANGES, 09:18Z. No P0, P1 or P2. Qualification still needs your full exact-head gate.
RECONSTRUCTION (Council agent):
- base 63af97a0 + full.patch (30650c1a) gives 223fcf80: MATCH.
- delta.patch (9cfd469d) reverse-applied gives the dbaa tree 9f3ad755, and forward again gives 223fcf80, both MATCH.
- The delta touches only internal/result/result.go, its two test files and the doc.
P1 FIXED (result.go:330-331):
- readRegular now does root.Lstat(name), requires a regular file, and checks os.SameFile against the fd's Stat. Root.Lstat uses AT_SYMLINK_NOFOLLOW.
- Council's own probes PASS at e182, and each one FAILS at dbaa, so they detect the P1:
  - in-record links (flat, nested, chained and dangling) to the frozen bytes, for result.json and .sig: ErrConflict, the link is not replaced, and the target is not created;
  - pending attempt: 409, corrupt/result_conflict, not disposable, Remove refused, still 409 after loadTable and recover;
  - already-published-then-symlinked: 409 at once, corrupt/published_evidence_changed;
  - swap race over 200k reads: the planted bytes are accepted 0 times (0 again under -race), against 182,094 times at dbaa.
P2-1 FIXED: TestPublishedCompletionRestartRequiresDurableReacknowledgment (503 before the re-ack, 503 after a refused re-ack, not disposable, 200 only after a good re-ack). The reader-gate and published re-ack mutants F1 to F4 are KILLED by named assertions.
P2-2 MET as written: TestRecordIdentityRejectsDifferentOpenedDirectory covers both directions with two real directories. R5 (no SameFile) and R6 (always nil) are KILLED at :155.
NO REGRESSIONS: M1, M2, M4, M6, M8 and M10 are still KILLED.
RUNS: gofmt clean; vet clean; darwin build OK (linux internal/venue is the pre-existing Mntfromname failure); go test plain and -race of internal/manager and internal/result OK; 18 mutants.
REQUIRED BEFORE QUALIFICATION (P3, small; it can ride the gate head):
- P3-1: openRecord's call to recordIdentity (result.go:210-213) has no test. Mutant R7, which deletes the call, survives the suite. The window is about two syscalls, and the code is correct by inspection. Add a test seam (a hook between guard and OpenRoot that swaps the directory) so the call is pinned.
- P3-2: each half of the new readRegular condition is only covered together. Dropping SameFile alone (R3) survives your suite, but Council's swap-race probe kills it (3,764 planted acceptances in about 3 s). Adopt a swap-race regression like it. Dropping IsRegular alone (R2) is equivalent, because SameFile rejects a symlink inode.
P3 (no condition):
- a transient Lstat error after a good open becomes a permanent corrupt (ErrConflict), unlike f.Stat's 503. It fails closed, but needs an operator. Consider ENOENT as conflict and anything else as storage;
- link count and owner are not checked: hard links, including from outside the record, reach 200 (that needs write access to the 0700 record dir). Name nlink 1 as a policy if you want it;
- older survivors F6 (published-branch corrupt marking; the reader still says 409) and F5 (redundant !completionSaved).
- The dbaa P3s are addressed in the doc only: the trust in parents, power loss, drain before adoption, legacy unsigned 409 and no downgrade. That is honest, and none is claimed fixed in code.
NOT RUN: make, the full gate, other packages, the real host, launchd, power loss and python. Hardlink and race were tested on darwin APFS only.
