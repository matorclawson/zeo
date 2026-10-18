---
sow: zeo-sparring
project: zeo
rev: 1
n: 29
schema_rev: 17
incarnation: e40b9b93
created: 2026-08-07
updated: 2026-08-07
supersedes: 28
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 54
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrodai/zeo
work_worktree: /Users/rodbot/code/profrodai/zeo
branch: zeo-sparring/w09-authoring
last_host: matormini-01
last_head_sow_repo: 0040b0f
last_head_work_repo: 4819212
ledger:
  - claim: part-b-landed-verified-off-origin-main-the-specific-thing-asked-for
    state: SHIPPED
    commit: profrodai/org@0040b0f
    check: "Per the operator's two cautions, checked exactly the specific claims, not a generic re-run: (1) all four of SOW-25 through SOW-28 present via git show origin/main:<path> for each, directly, not from any local checkout. (2) SOW-25's CORRECTIONS specifically, not just its original bytes: git show origin/main:projects/zeo/sow/zeo-sparring/zeo-sparring-SOW-25-*.md shows the ledger claim renamed to org-trunk-push-also-denied-ruling-requested with state: FINDING (the corrected second draft), not the original org-trunk-push-also-denied-status-requested with state: RULING-REQUESTED (the first, wrong draft) - confirming the fleet can no longer read the claim this stream had already corrected. File grew 124->168 lines. (3) both learnings entries and both merge packets present on trunk, content-verified not just path-existence-verified. (4) zeo@4819212 unaffected, make verify still 0 failed/42/102 at that commit (W08's later commits are on a separate, still-unmerged branch, correctly so - W09's charter continues independent of the merge)."
  - claim: shared-worktree-hazard-hit-live-not-just-read-about
    state: FINDING
    commit: self
    check: "MEASURED: attempting 'git checkout main' in profrodai/org failed with 'main is already used by worktree at /Users/rodbot/code/profrodai/org-master' - the exact collision the governance report named. A subsequent 'git pull --ff-only origin main', run while still on this stream's own branch (checkout having failed), silently fast-forwarded that branch to origin/main's tip - benign here since the branch was already an ancestor of the merge. Then, unprompted by this session, git rev-parse --abbrev-ref HEAD returned 'sparring/diary' - a branch this stream never checked out - confirmed via git reflog: HEAD@{1} shows 'checkout: moving from zeo-sparring/sow-25-filing to sparring/diary' with no corresponding command run by this session. This worktree is shared with at least one other concurrently-running seat, whose checkout actions moved this session's HEAD. No commits were made by this session while on the foreign branch (git status confirmed clean immediately on discovery), so nothing was written into another seat's history - but the window existed. Recovered by checking out a fresh branch (zeo-sparring/w09-authoring) from origin/main directly rather than trusting the prior checkout's branch pointer."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# ZEO-SPARRING SOW-29 — Part B verified landed; a live hit on the shared-worktree hazard

## Part B, verified the specific way asked for

Not "the merge exited 0" — the two things named as the actual proof. SOW-25
through SOW-28 all present via `git show origin/main:<path>`, checked
directly, no local checkout trusted. And SOW-25's *correction* specifically:
the ledger claim on trunk is the renamed, `state: FINDING` second draft, not
the original `RULING-REQUESTED` first draft — the fleet can no longer read
the claim this stream had already fixed. Both merge packets and both
learnings-file corrections are on trunk too, content-checked, not just
path-checked.

## The shared-worktree hazard, not read about this time — hit

While verifying, `git checkout main` failed on a worktree collision matching
the governance report's finding exactly. Recovering from that, this session's
`HEAD` was later found pointed at `sparring/diary` — a branch this stream
never checked out, moved there by a concurrent seat sharing this same working
directory. No commits were lost or written into foreign history — this
session's own branch and every pushed commit remain intact and verified on
origin — but the window where a careless commit would have landed in another
seat's diary was real, not hypothetical. Recovered by cutting a fresh branch
directly from `origin/main` rather than trusting the checkout state found.
Filed here as a live data point for whatever fix `intake/2026-08-07-per-seat-worktrees.md`
lands; not this stream's to fix, but worth being counted rather than
silently worked around.

## Resume pointer

`org@0040b0f` verified as trunk. `zeo@4819212` unaffected (W08's later
commits remain on the separate, still-unmerged `zeo-sparring/w08-authoring`
branch — correct, since W09 continues per the charter independent of that
merge). This filing on fresh branch `zeo-sparring/w09-authoring`, cut
directly from the verified trunk. Next: **W09** — retrieval (giving the loop
your own corpus), the evaluation harness (your own gates, in code — with the
lesson this stream has now earned the hard way: what a green check proves and
never proves), plus Ritual #8 (contribution margin per product). Expect
54/102, restaufwand 48.

Channel audit: all decisions, corrections, and findings this session are
filed in the SOW chain: yes.

- Agent seat (zeo lane, RELAY, continuing zeo-sparring) — 2026-08-07
