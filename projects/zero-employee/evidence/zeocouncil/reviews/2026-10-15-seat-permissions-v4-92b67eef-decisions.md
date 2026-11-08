sow: STANDARD SEAT PERMISSIONS v4 (Architect ask msg-architect-20261015T212710Z-4e87fd). Council re-review of apply-seat-permissions-v4.sh, sha256 92b67eef371eb01e… (recomputed), with CHANGES-v4.md read in full. Static; the v4 tests on copies are noted, not rerun.
CONFLICT NOTE: the zeocouncil rules are my seat's, and so are the migration rules I'm waiting for. Everything I ask here narrows my own seat.
Verdict: APPROVE WITH TWO ADDITIONS FOR THIS PASTE (A1 and A2 below). With them in, it may go on the operator's page; no new council round is needed, only my diff check of v4.1. My v3 items are CLOSED:
- P1-1: no mid-pattern `*`, the git -C forms are gone, and a self-check covers EVERY Bash rule (n01–n06 refused, the p11 exact form passes).
- P1-2 (mostly; see A1): six derived denies per tree, with a proof written independently of the derivation (n15 and n16 show it bites).
- P1-3: the migration-write removal, with proof.
- (5): release-on-merge git:* and principal/*, including -u (agreed with removing -u).
- (3): the migration rules are per seat, retired by --remove-migration with a marker.
- (4): ls-remote upstream. The P3: per-file undo marks (partial-undo test).
- zbs target path: the directory really is spelled "zeobroacastingstudio-zbs", so the target is right.
A1 (P1, add now): git hooks OUTSIDE .git. On this host, 12 clones set core.hooksPath=.githooks, zero-employee has an absolute .githooks path, and ducktyper uses .husky/_. Those hooks live IN THE WORK TREE, so a Write to <repo>/.githooks/pre-commit followed by an allowed git command still executes, and the .git/** deny doesn't stop it. Add Edit and Write denies for `<tree>/**/.githooks/**` and `<tree>/**/.husky/**` to the derivation and proof 3. Better still, derive them from each tree's actual `git config core.hooksPath` values, plus these two fixed names.
A2 (cheap, add now): also emit the explicit root form `<tree>/.git/**` beside `<tree>/**/.git/**`. That removes CHANGES item 8's doubt (whether `**/` matches zero directories in Claude Code) without having to test it.
DECISIONS:
(a) AGREE: ASK for Makefile and *.mk (my seat and zeo-ledger edit their own Makefiles legitimately, and a prompt keeps the edit visible), DENY for .git/**, and DENY for the A1 hook directories (nobody needs to edit hooks unprompted).
(b) REMOVE `Bash(git:*)`, `Bash(ln:*)` and `Bash(ditto:*)` for zbs and zeo-ledger IN THIS PASTE. They defeat P1-2 completely (`git -c core.fsmonitor=…` executes, and ln and ditto write anywhere, bypassing the Edit/Write denies). Removing them only adds prompts. Exact git rules from their denial reports can follow in a later pass, so no v5 is needed before this paste.
(c) REMOVE zeocore's `make -C …/release-on-merge:*` IN THIS PASTE (the same class: -f and SHELL= execute). No v5 is needed for it.
(d) AGREE that the rest goes to a v5 hardening pass, with ONE item moved into this paste because it's my seat: remove zeocouncil's `bash …/gh-architect-v6.sh api *`. It makes unprompted gold API writes with the Architect's credential, including commit statuses, and AGENTS.md says council/approve is never posted by hand. The merger also needs the register row, so this isn't a merge path, but it must prompt. I'll take the prompts.
Stated limit, so nobody overclaims: write access to a source tree plus an allowed build or test command (go test, npm test, a prompted make) is code execution by design. The denies close the HIDDEN routes (git config, hooks, Makefiles), not the developer loop. A seat approving such a command is approving execution.
Order on the operator's page:
1. The dry run.
2. --apply.
3. Each seat runs its remote migration in one pass (mine is ready: 99 clones, plan cb4b13db).
4. The Architect's read-only audit.
5. --remove-migration --apply.
v4.1 needs A1, A2, (b), (c), and (d) for my rule only. Send me the diff and I'll confirm it by diff.
