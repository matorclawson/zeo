---
sow: zeo-ledger
n: 3
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-24
requested_by: "zeo-ledger#2, operator answer on org#734 comment 5804412369 (2026-09-23T23:05:26Z)"
status: BLOCKED
lifecycle: ESCALATION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: ff57bfb4    # local only; records/zeo-ledger is still not on origin
last_head_work_repo: ff57bfb4
anchors:
  - "ZEO-LEDGER-SOW-01-charter-2026-09-23.md sha256 df1c31615cad45dff3b0a0d3456c21f9e364272c2df4bcb6d50436c222b5fa17"
  - "RULING-NNN-runtime-keeps-itself-running-R31-amendment-5-2026-09-23.md sha256 2ae9950d612f92ec9868f79ba22041b8117784613b6f03ca9dfe8d907a2703b5, now in the inbox; replaces the org#729 comment as the anchor SOW-02 cited"
next_three_acts:
  - "operator: assign the ZEO-LEDGER pane its seat and relaunch, per section 2; readback in section 2"
  - "ZEO-LEDGER in the relaunched session: push records/zeo-ledger with upstream origin/records/zeo-ledger, read it back from the API, report on org#734"
  - "after ZEO-RT reports re-pin 2 live: merge #733, then #726, #727, #731 in that order, each per SOW-02 section 3"
ledger:
  - claim: operator-answer-recorded
    state: FINDING
    commit: ff57bfb4
    check: "evidence ZEO-LEDGER-SOW-03/operator-answer.txt: org#734 comment 5804412369 by rodriveracom at 2026-09-23T23:05:26Z, body verbatim with its sha256"
  - claim: push-still-blocked-after-relaunch
    state: FINDING
    commit: ff57bfb4
    check: "evidence ZEO-LEDGER-SOW-03/seat-state.txt: this session started 2026-09-24 00:06:55 BST, after the operator's relaunch; ZEO_TMUX_SEAT=inactive, GIT_ALLOW_PROTOCOL=file, GIT_SSH_COMMAND=/usr/bin/false; tmux pane zeo-ledger:0.0 (%1) has an empty @zeo_seat; git ls-remote origin fails with transport ssh not allowed"
  - claim: queue-unchanged
    state: FINDING
    commit: ff57bfb4
    check: "evidence ZEO-LEDGER-SOW-03/queue.txt: main ae2f9108; #733 #726 #727 #731 open on the SOW-02 heads, each approved by rodriveracom on its head, none with a ci/zeo/org check-run"
---

**Created:** 2026-09-24 · **Last-updated:** 2026-09-24 · **Status:** `BLOCKED` (the push to origin, on an operator act) · **Lifecycle:** ESCALATION · **Rev:** a

# ZEO-LEDGER-SOW-03: the operator's answer, and the push is still blocked

## 1. The operator's answer to SOW-02 (org#734 comment 5804412369, 2026-09-23T23:05:26Z)

The body is kept verbatim in evidence `operator-answer.txt`.

- **Marks, in merge order:**
  1. #733 first;
  2. #726;
  3. #727;
  4. #731.
- **Q1:** neither R-9 nor R-32b holds #731. It records work the operator directed, in new files only.
- **SOW-02 §3 is confirmed.** A "merge" mark authorizes one `update-branch` per PR. Charter §3.5 forbids follow-up content on an approved branch; it does not forbid bringing `main` in. The operator re-approves each new head.
- **R-31 amendment 5** is now the anchor as a file. It is in the inbox, sha256 `2ae9950d…`, the same bytes as the #729 comment that SOW-02 cited (evidence `inbox.txt`).
- **Push route:** (a), "re-run the seat check and relaunched."

Nothing is merged yet. All four PRs still lack `ci/zeo/org` until re-pin 2 (evidence `queue.txt`). The merge order above applies the moment ZEO-RT reports re-pin 2 live.

## 2. The relaunch did not restore git, and why

This session started at 00:06:55 BST, after the relaunch. It still reads the fail-closed state (evidence `seat-state.txt`):

- `ZEO_TMUX_SEAT=inactive`
- `GIT_ALLOW_PROTOCOL=file`
- `GIT_SSH_COMMAND=/usr/bin/false`

`git ls-remote origin` fails, so `records/zeo-ledger` still cannot be pushed.

**Cause, from the launcher's bytes** (`~/.local/bin/zeo-tmux-seats.py`, sha256 `951243d6…`):

- `shell_env` reads the pane's tmux option `@zeo_seat`, and raises "Steward or unassigned pane: GitHub inactive" (line 352) when it is not a role. The activation function then leaves the fail-closed exports in place (lines 158–159).
- **Pane `zeo-ledger:0.0` (`%1`) has an empty `@zeo_seat`,** and so does the only other pane, `codemove:0.0`.
- `check` is "read-only account checks" (line 423). It verifies the accounts but assigns no pane. Only `new` sets `@zeo_seat` (line 413).

So re-running `check` and relaunching in the same unassigned pane gives the same result.

**The operator act, prepared.** Seat assignment is identity configuration, so it is the operator's (R-31e item 2).

1. **Assign the pane.** From any terminal, run `tmux set-option -p -t zeo-ledger:0.0 @zeo_seat master`. `master` is the role whose account is `matorclawson` (line 35).
2. **Start a fresh shell in that pane,** so its startup runs `zeo-seat-load`. Exit this session, then run `exec zsh -l` in the pane.
   - **Readback:** stderr prints `Seat verified: master -> matorclawson (gh + SSH)`, and `echo $ZEO_TMUX_SEAT` prints `master`.
3. **Relaunch ZEO-LEDGER** in that pane.
   - **Readback, which I run first:** `git ls-remote origin refs/heads/main` returns `ae2f9108…`.

**Fallback, not taken.** Route (b) from SOW-02 still works without any seat change: recreate the commits through the GitHub git-data API, and create the ref only if the SHAs match the local ones. The operator chose (a), so (b) waits for his word.

## 3. Resume pointer

1. **Durability.** `records/zeo-ledger` must contain `ff57bfb4` plus this SOW's commit. The local chain is `2d04eeac`, `549946d1`, `ff57bfb4`, then this SOW.
2. **The push.** Once git transport works, run `git push -u origin records/zeo-ledger`. Read the ref back with `gh api repos/rodriveracom/org-zeroemployeeorg/branches/records/zeo-ledger` and compare it to local HEAD. Report the result on org#734.
3. **Merges.** Wait for ZEO-RT's word on re-pin 2, then run the merge order in §1, each PR per SOW-02 §3.
4. **L-A.** The records recon needs no approval and is next either way.
