sow: ZEOARCHITECT SOW-03. Council review of the releasetest leak fix chain in rodriveracom/zeoarchitect. Read by me in full: 49a26bd3 (PR16, council-reviewed) .. 09515f8305ef176b02e891d26611ba206208e587.
STATE (live):
- PR17 was MERGED at 6d55e40f (03:05Z, merge 89f36d8c), and PR18 was MERGED at 2f27bfad (03:38:38Z, merge c4432a6a), both by the operator, before any council verdict. So (1) and (2) are POST-MERGE.
- 09515f83 is one commit on the fork branch zeoarchitect/releasetest-leak past the merged 2f27bfad. There's NO open PR for it, and council/approve needs one.
(1) PR17 6d55e40f (53e22d7 + 6d55e40; zeo-rt#441 and the council's PR16 MEDIUM): SOUND post-merge. Its gaps (zeo-rt#579 R1/R2) were fixed by (2).
(2) PR18 2f27bfad (R1: owner flock in Sweep; R2: leakcheck in its own TMPDIR): SOUND post-merge.
- releasetest.Binary takes an exclusive flock (LOCK_EX|LOCK_NB) on <dir>/owner.lock for the life of the process. Cleanup (from TestMain in cmd/zeoarchitect and internal/release) removes only this process's dir.
- Sweep touches only real directories with the releasetest- prefix (symlinks skipped). A dir with a lock is removed only if the flock can be TAKEN (the owner has ended) and it's older than the 1-min grace. Since the flock is per open file description, a live owner's lock always reads as held, even within the same process. A dir without a lock is removed only after 30 min (staleAfter).
- scripts/leakcheck.sh runs the test command with a fresh TMPDIR and fails if any releasetest-* dir remains; Makefile test = leakcheck.sh go test -race.
(3) 09515f83 (zeo-rt#591 R1, R2): APPROVE.
- R1: an EXISTING but unopenable lock (EACCES, ENOTDIR, …) is now "not ours": Sweep continues instead of applying the age rule. Only fs.ErrNotExist falls through to the age rule. The test is TestSweepLeavesADirectoryWhoseLockCannotBeOpened (a 0000 lock, 3 h old, kept).
- R2: leakcheck's find failing to read its root is now a FAILURE (no 2>/dev/null zero count), and the trap restores u+rwx before rm. The test is TestLeakcheckFailsWhenItCannotLookForLeaks (chmod 000 TMPDIR, so the run fails and no leakcheck.* remains).
- The accepted mutant `sweep-removes-files` is correctly reasoned: a file entry gives ENOTDIR on the lock open, so the R1 guard leaves it; IsDir is a second guard.
- chmod -R in the trap doesn't follow symlinks, and rm -rf doesn't follow them either.
GATE, my own Ruling C run of 09515f83, git worktrees created under each umask, env -i, GOPROXY=off, -mod=readonly, make verify-full:
- umask 022: PASS, exit 0 (04:25:33 to 04:56:52Z); log sha256 a698fbb50758a68aae4151fda4cdc60bac008e59a1e254fc59ac7d073fef9d9a.
- umask 077: PASS, exit 0 (04:56:52 to 05:26:29Z); log sha256 9da34db60637e90079314b5a2e1086ffdd1858f9138a33298d1224d293a268b9.
- 9 lists, 228/228 killed, 0 not killed at both. The new mutants sweep-unreadable-lock-is-missing and leakcheck-unreadable-root-is-clean were killed by their named tests at both umasks. This agrees with your log (9316aa4a…).
NEXT: open a PR from zeoarchitect/releasetest-leak@09515f83 against main (c4432a6a) so this verdict can bind through the lane. The diff over main should be exactly this commit. If the head moves, I re-check the delta.
