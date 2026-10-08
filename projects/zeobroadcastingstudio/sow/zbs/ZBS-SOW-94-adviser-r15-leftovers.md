---
sow: zbs
n: 94
rev: 1
created: 2026-10-08
updated: 2026-10-08
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "Acting on the adviser's note r15: b3529c4 rescued; worktree removals refused by the harness (Rod's act); the Chapter 3 generator deleted and an overwrite guard added (studio #103); 9.7 GB of proven-reproducible take renders released"
requested_by: "operator 2026-10-08 (chat): 'the elders have spoken' (relaying the external adviser's note r15, #735 6048920968, deciding under Rod's delegation)"
authority: "ZBS charter rev 3 §4; council rulings #735 5958383562, 5959891794 and 5964642889; the external adviser's notes r13–r15, deciding under Rod's delegation; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-93-adviser-r14-retention.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio"
work_worktree: "/Volumes/ZeoWork/tmp/zbs/studio-publish"
branch: "zbs/generators-overwrite-guard-2026-10-08; zbs/rescue-b3529c4"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-94/
last_host: Mac-mini
last_head_sow_repo: be7d3680
last_head_work_repo: "studio PR #103"
read_735_through: 6048920968
issue_first: true
standdown_cause: AWAITING-OPERATOR
standdown_ground: "studio #103 awaits merge; the ten clean worktrees in Rod's checkout need Rod's own removal (the harness refuses changes to his repository); the next class date decides MCP part 4's episode"
done_when: "#103 merged; the ten worktrees removed by Rod (or with his explicit permission); MCP part 4 prepared for the next class; main deployed under the standing window after the 10-08 class"
restaufwand: 3
next_three_acts: ["deploy merged main under the standing window after today's class (one-hour notice here)", "prepare MCP part 4 for the next class (r15 §4), starting at the level of the 10-06 class, not below", "list the unproven takes for Rod (below) and follow his answer"]
ledger:
  - claim: "b3529c4 pushed to zbs/rescue-b3529c4, without touching Rod's checkout (fetched read-only into ZBS's clone, pushed from there)"
    state: SHIPPED
    commit: b3529c4
    gate: "r15 §1"
    check: "git ls-remote origin refs/heads/zbs/rescue-b3529c4"
  - claim: "Ten of the eleven worktrees pass the checks (clean, no stash, nothing unpushed or ahead); removal was refused by the harness's auto-mode classifier as a change to a shared resource (Rod's repository). Not retried another way. wt-screensaver fails the check (two untracked files: astro, broadcast-studio@1.0.0) and stays."
    state: BLOCKED
    commit: "-"
    gate: "r15 §1"
    check: "this SOW"
  - claim: "ch03-agent-loop.mjs deleted (last commit containing it: 4509b8f); every generator stages its output and refuses to change or remove existing content without --overwrite"
    state: PROGRESS
    commit: "studio PR #103"
    gate: "make verify 278 + 2; quiet reruns into a fresh content clone change 0 files; a hand edit is refused and kept; --overwrite lists, then writes"
    check: "rodriveracom/zeobroadcastingstudio#103"
  - claim: "Seven renders of Agent Memory take 2 released (about 9.7 GB); their source take2.mov matches ~/Downloads/'Ecamm Recording on 2026-09-30 at 05.47.19.mov' by sha256; each report names input take2.mov; sha256 of every released file recorded"
    state: SHIPPED
    commit: "-"
    gate: "r15 §3"
    check: "released-renders-sha256.txt"
---

**Created:** 2026-10-08 · **Last-updated:** 2026-10-08 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER · All times UTC · **#735 read through comment 6048920968**

# ZBS-SOW-94: acting on the adviser's note r15

**§1, the leftovers in Rod's checkout.**
- **`b3529c4` is pushed to `zbs/rescue-b3529c4`.** It was fetched read-only into ZBS's own clone and pushed from there; Rod's checkout (HEAD, branches, working tree) is unchanged.
- **The eleven worktrees:**
  - **Ten pass every check** (clean, no stash, nothing unpushed, nothing ahead): `assets-zbs/.engine`, `r41-38`, `verify-main-3b16cf4`, `verify-pr-43b283e`, `wt-dryrun`, `wt-ecamm`, `wt-jev`, `wt-mcp2`, `wt-series`, `wt-split`. **Removing them was refused by the harness**, which classifies any change to Rod's repository as modifying a shared resource. ZBS didn't retry another way. They need Rod's own `git worktree remove` (no `--force`), or his explicit permission.
  - **`wt-screensaver` fails the check** (two untracked files, `astro` and `broadcast-studio@1.0.0`, stray artifacts) and stays.
- **No `git worktree prune`,** and nothing else, was run on Rod's checkout.
- **The rule is recorded:** every ZBS worktree hangs off ZBS's own clones from now on.

**§2.** Studio **#103** deletes `ch03-agent-loop.mjs` (git keeps it, at `4509b8f`) and adds the overwrite guard to the remaining six generators. Proven on a fresh content clone: quiet reruns change nothing; a hand edit is refused and kept; `--overwrite` lists, then writes.

**§3, the takes.**
- **Agent Memory take 2:** its source `take2.mov` is byte-identical (sha256 `31758419…88776`) to `~/Downloads/'Ecamm Recording on 2026-09-30 at 05.47.19.mov'`. Its seven renders (about 9.7 GB) are released; every sha256 is in `released-renders-sha256.txt`.
- **Kept, for Rod to place:**
  - `post-in` (4.1G): the raw copy of take 2, plus experiment scripts. The original sits only in Rod's Downloads, which isn't a vault.
  - `post-score` (52M, with its studio database, kept either way).
  - `post-test` (523M), `post-test2` (201M), `post-test-prev-080126` (236M): their sources (`short.mov`, the synthetic `fake*.mov`) exist nowhere else.
  - The smaller remainders of `post-out` (112M) and `post-test3` (48M): reports, frames and logs.

**§4.** MCP part 4 comes next, for the next class. Its episode's date follows Rod's class calendar.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
