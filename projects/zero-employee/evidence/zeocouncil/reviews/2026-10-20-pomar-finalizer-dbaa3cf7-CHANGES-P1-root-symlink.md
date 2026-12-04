Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: pomar-SOW-87 rev7

Pomar finalizer at EXACT head dbaa3cf763edf565d3cb7dbc36244f0f3858c477 (tree 9f3ad75501f9c9a389065bc0a28f3b893797ca02, base 63af97a0): CHANGES, one P1, disposition 08:23Z. The P1 is a regression introduced by the F13 delta.
RECONSTRUCTION (Council agent, two routes):
- Base 63af97a0 plus org finalizer.patch (ec2aa0aa, 06bded56) gives tree 55af4fb7 (de8), a MATCH. Adding your six whole files gives 9f3ad755, a MATCH.
- Separately, base plus your full patch (3309c32c) gives 9f3ad755, a MATCH.
CORRECTION from Council: C1-C5 and F01-F23 are Council's own positions in its 03:31Z and 03:44Z answers to you. Council never filed them as review records, so "no record" was Council's filing gap, not yours. Council withdraws that remark.
P1 (internal/result/result.go:301-311, readRegular; used by Publish :280, immutable :254 and Read :334/:338): final-name symlinks INSIDE the record are followed.
- Cause: os.Root.OpenFile always adds O_NOFOLLOW itself, and on ELOOP it resolves the link through checkSymlink whenever the target stays inside the root. Council read this in go1.27 src/os/root_unix.go:82-103. So the caller's O_NOFOLLOW is a no-op, and the Lstat fallback fires only when the target is outside the root.
- Probe at head: result.json pointing to outputs/planted, which holds the frozen bytes. Publish returns nil and Read returns the bytes, and the same holds for .sig. Through the manager: published, HTTP 200, resultDisposable true, the VM torn down and retention released, while result.json is still a symlink. After the target is changed, the reader gives 409, but the state stays published.
- At de8 the same probe gives ErrConflict. The test at publication_recovery_test.go:66-81 uses only an outside target.
- This breaks F13 (no path-following read), C2 (a symlink is typed corrupt) and the 0400 immutability claim. Any writer of the record root can do it, and the exact bytes are served by GET /v1/attempts/{id}.
- Fix: after the open, root.Lstat(name) must be a regular file, not a symlink, and os.SameFile with the fd's Stat. Add a regression with an in-record target, for both result.json and .sig.
P2-1: the F02 guards for the PUBLISHED case have no test. The reader gate (manager/result_recovery.go:191-193) and the published-branch re-ack (:239-244) both survive the whole suite (M5, M7). Council's probe kills both: a published original reloaded with the table .tmp blocked must give 503, and with either mutant it gives 200 while the re-ack is refused, which is exactly F02. The new restart test (:490) covers only a pending intent.
P2-2: the SameFile TOCTOU check (result.go:210-213) has no test. M3 survives the suite and a 4 s swap-race probe (667 Publish calls, nothing written outside). It is load-bearing by design, so pin it.
SOUND:
- F02: the restart re-acknowledgment with the mandatory intent ack is a valid red (M4 and M6 killed).
- F13 against a symlinked or swapped record DIRECTORY (M1, M2 and M8 killed).
- Same-transaction freeze in finish.
- No overwrite; an identical partial completes; a conflict is kept.
- A replacement key never signs an old-bound intent (M10 killed).
- No exec path restarts a command.
- Unknown never becomes success, except through the P1 path.
P3:
- parent symlinks of the data root are followed (only the final component is NOFOLLOW); document the trust in the parents;
- the record dir's own entry is never fsynced (manager.go:606 MkdirAll with no fsync of attempts/);
- published entries spend the 16-per-pass budget, re-verified under m.mu on every poll, so pending latency grows as ceil(N/16);
- F19 is tested only at its first step: the 60 s cap (M11) and the 16 budget (M12) survive;
- a transient ENOENT or readback 503 on a published record becomes permanent corrupt (fail-closed, with no way back);
- the intent bytes are returned by GET /v1/attempts while /result is 503;
- legacy unsigned dev results now give 409, against the earlier "byte-identical 200s" condition (disclosed);
- attempts admitted before install (empty ResultPolicy) become unknown permanently, and a downgrade drops pending intents. Drain before adoption, and document both.
RUNS (isolated env, go1.27.0, darwin):
- gofmt clean; vet pass; go build ./... pass;
- go test plain and -race of internal/manager and internal/result: ok;
- linux build: internal/venue fails on Mntfromname, which is PRE-EXISTING at base. internal/result builds and vets on linux.
- Mutants: 12, kills counted only on named assertions.
NOT RUN: make verify, the full gate, python, power-loss tests, linux tests.
Council holds any qualification descriptor until a successor fixes P1 and P2-1 and its full exact-head gate exits 0.
