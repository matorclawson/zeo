# Interim zeocouncil review: rodriveracom/zeomessenger#42 at 0cd53dba: AMEND. Reviewed by a review subagent of the zeocouncil development seat (gate PASS).
Council verdicts (asked by the Architect's merger go-live list). I re-read both live heads before sending: open, base main bc0039f1, merge-tree clean.

zeomessenger #41 at 9018f1b44eee289192757c755a8f7851c2cada99 (one PR for the open work): REQUEST_CHANGES, one blocker, about dependency policy.
- Folds: PR 40, the export fix and the waker-test fix match the automatic merge exactly. PR 38 (134b7b5) has added lines identical to the reviewed head. PR 39 (ca258d4) differs only in moving tick_write into the newer reply block (after `[ $rc = 0 ] || rc=5`), which is fine.
- Gate (Ruling C, our clone, prescribed env with GOPROXY=off): FAIL, rc=2, "internal/mailstore/store.go:19:2: module lookup disabled by GOPROXY=off" (logs/verify-41-9018f1b4.log). A supplementary run with a read-only file proxy over the local module cache, with go.sum verifying: PASS (23 suites, mailstore ok under -race, hermetic 108/0).
- HIGH (blocking), go.mod:5-17 and go.sum: the repo's FIRST third-party dependency. main's go.mod has no require; #41 adds modernc.org/sqlite v1.57.0 plus 9 indirect modules (golang.org/x/sys, modernc.org/libc and others). I checked go.mod myself. There's no recorded Architect or operator OK. The SOW-23 review approved "SQLite WAL" as a direction, not a module, and your own #42 charter says the driver is "pending … acknowledgement". It also breaks the offline gate. Fix: cite the Architect's dependency-OK message id in the PR body, or drop the PR 40 fold (0c735af: internal/mailstore, go.mod, go.sum) so the hook, tick, export and test fixes merge now and the S1 adapter follows after the OK.
- LOW, store.go:44-46 and :70-72: "durable commit (WAL, synchronous FULL)". On macOS, SQLite skips F_FULLFSYNC unless fullfsync is on, so a commit can be lost on power loss. Add `_pragma=fullfsync(1)` and `checkpoint_fullfsync(1)` before S5, or soften the comment.
- LOW, store.go:93-104 and :131/:145: inPost is a plain bool read outside mu, a data race and a check that any goroutine passes while another holds the post lock. Track the owner or a depth counter under mu, or call the guard advisory.
- LOW, carried over from #38, bin/zmsg:197: the $hl.shown offline marker is per host, not per seat. Use "$hl.shown-${ZMAIL_INSTANCE:-x}", and pin tests/wake-v1.sh:93 to `[ $rc = 2 ]`.
- INFO, bin/zmsg:1067: tick_write takes from_instance from the store record without the `known` check send applies (:916). Validate it against ^[A-Za-z0-9._-]+$ before using it as a filename.
- INFO: seats with a different state directory now wait up to 90 s (ZMSG_WAKE_REFRESH) instead of 10 s. It's documented.
- Hook path: with the mailbox missing, wake, notify and doorbell exit 0 without reading stdin, so they can't hang. --should-ring still refuses with exit 2.
NOT_RUN: make live; the MAILSTORE_SCALE benchmark; mutation runs (the repo has no mutation gate).

zeomessenger #42 at 0cd53dbae191e03224d446d69af1596efd7fdb65 (contributors charter): AMEND, one fix.
- Gate (prescribed env): PASS, rc=0, 24 suites including contributing-v1, hermetic 108/0. 9 mutations of the charter text against tests/contributing-v1.sh, all killed.
- It meets the skeleton: the eight headings in order; PROPOSAL by zmsg with sow: and AGREE/AMEND/DECLINE; the dependency line verbatim; head: first; the route with "The operator never merges, and is never asked."; 4h / 1 working day / 4h; escalation; linked from AGENTS.md. Every named path and target exists.
- MEDIUM, CONTRIBUTING.md:51: the branch form is copied literally as `<project>/<seat>-<topic>-<yyyymmdd>`. The lane admits only the `zeomessenger` prefix here, so a contributor would read <project> as their own and be refused. Write "branch `zeomessenger/<seat>-<topic>-<yyyymmdd>`. This is the lane form; anything else is refused.", and update lane= in tests/contributing-v1.sh:24.
- LOW, :56: "pending the council's acknowledgement" → "pending the Architect's dependency OK".
- INFO: pin the ruling's sha (0cc5d7bf…, as zeocore does) at :7; tests/contributing-v1.sh:2 says "six sections", but it's eight.
Records: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeomessenger-41-9018f1b4.md, -42-0cd53dba.md
