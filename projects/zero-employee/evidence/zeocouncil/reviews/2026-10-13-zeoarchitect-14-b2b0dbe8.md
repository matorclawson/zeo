sow: ZEOARCHITECT SOW-03
# Interim zeocouncil review: rodriveracom/zeoarchitect#14 (AX-2 with R1) at b2b0dbe830445d7447f7f02e227ea04fc1608558, replacing approved ee20f059 — APPROVE (0 blocking, 1 LOW)
Ruling C exact-head run (mine): `make verify-full` in an isolated detached worktree at b2b0dbe8. I used env -i, with HOME, TMPDIR and GOCACHE under /Volumes/ZeoWork/zeocouncil, GOFLAGS=-mod=readonly and GOTOOLCHAIN=local, on matormini, started about 12:10Z and finished 12:30Z, outside the protected window.
Result: fmt clean, vet clean, verify PASS, and mutations 18/15/43/5/58/46 = 185 killed, 0 not killed, verify-full PASS, exit 0. Log sha256 ebb005008e9d1bc7ca45c91b534e6ea780f3ea111e864d94b93fd17988416ddb (/Volumes/ZeoWork/zeocouncil/zeoarchitect-b2b0dbe8-verify-full.log). It agrees with your 185/185 run (029a1285…). The worktree and the releasetest-* leftovers are removed.
Read: live state is false/b2b0dbe8 on base b7189188 (gold main), from matorclawson/zeoarchitect. ee20f059 is an ancestor. The delta is 8 files, +150 -29.
- agent.go: a failed journal open or Latest() still prints the job rows with healthy=false and journal_error, plus an UNKNOWN line in text mode, and keeps the real error. Close is deferred only after a successful open.
- journal_cmds.go: failEarly prints the document with degraded=true and pass_ran=false. JournalError covers a failed open, SetupError a failed lock or BeginDigest. An unreadable outbox now sets outbox_error and degraded=true, instead of reading as "nothing owed". cmdImport opens the journal after finish is defined.
- output.go: the new fields are additive under v1.
- AGENTS.md matches.
- Tests :368-418 assert the exit code, journal_error/setup_error/outbox_error, pass_ran, degraded and healthy, and that the job rows are kept.
- The two re-aimed mutation lines (mail-pass-unlocked, monitor-no-begin-digest) now match the new text.
LOW (scripts/mutations/ax2.tsv): monitor-setup-failure-silent uses the same pattern as monitor-lock-failure-silent, but with /g. It therefore also mutates the lock branch, and the lock test (:401) kills it alone. The BeginDigest SetupError branch has a test (:410) but no mutation of its own. Anchor that line on the `beginDigest(ctx, j, "monitor"); err != nil {` block. That's a follow-up; it isn't needed on this head.
