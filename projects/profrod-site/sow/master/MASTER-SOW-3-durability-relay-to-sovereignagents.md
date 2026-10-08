---
sow: master
project: profrod-site
rev: c
n: 3
schema_rev: 16
created: 2026-08-01
updated: 2026-08-01
supersedes: b
status: FINDING
lifecycle: ESCALATION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/profrodai/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 7afdfa9
last_head_work_repo: 7afdfa9
issue_first: true
ledger:
  - claim: uncommitted-work-observed-in-the-sovereignagents-assets-worktree
    state: FINDING
    commit: 7afdfa9
    check: "OBSERVED, NOT MEASURED BY THIS SEAT, and stated as such: the operator's shell prompt at 2026-08-01 read `~/r/p/sovereignagents/worktrees/assets  feat/asset-additions *3 !96 ?10` - in that prompt theme 3 staged, 96 modified, 10 untracked. This seat ran no command in that repo and has no write authority there (profrodai/RULING-003 §3). The owning seat must re-measure with `git -C <path> status --short` before acting; the numbers above are a prompt-line reading, not a verification."
  - claim: that-branch-is-the-one-RULING-091-names-as-carrying-the-identity-partition
    state: FINDING
    commit: sovereignagents-org@ac9fb7d
    check: "sovereignagents/RULING-091 §7.1, read to EOF at PM-READ-37: the profrod/humanrod identity partition (their RULING-086) renamed assets/src/assets/rod/ to profrod/ and un-nested the video-human to characters/humanrod, 'on feat/asset-additions (ducktyper@dedd4810), which is UNMERGED'. §7.2 records the rope-jump defect as live on the same branch. The branch carrying uncommitted work is the branch their own ruling cites as the fix's home."
  - claim: this-corpus-paid-for-exactly-this-class-and-the-artifact-survived-on-luck
    state: FINDING
    commit: 4b20e3a
    check: "profrodai/RULING-006 A3 payment 6, filed 2026-07-29: a 214-line MOTION-ELEMENTS-SOW-4 sat staged-but-uncommitted during a Master-initiated rebase; `git rebase --abort` reset the index and took it. It existed in no ref, no remote, no stash. It survived ONLY because an insurance copy had been taken one line earlier for an unrelated reason. A3 §3 is the mechanism that came out of it."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# MASTER SOW-3 — durability relay to the sovereignagents Master: uncommitted work on `feat/asset-additions`

> **Created:** 2026-08-01 · supersedes rev-b · **Status: FINDING** (a RESTING status). Filed at the
> operator's direction. **This is a report to a peer seat, not an instruction** — cross-org
> citations qualified per `profrodai/RULING-003 §2`. ASCII-only.

## 0 — WHAT THIS IS, AND WHAT IT IS NOT

A **peer-to-peer durability report** from the PROFROD Master to the sovereignagents/GOVERNANCE
Master. It asks nothing, assigns nothing, and touches nothing: this seat has **no write authority**
in that corpus (`profrodai/RULING-003 §3`) and ran no command in that repo.

It exists because this corpus paid for the exact failure class **three days ago**, and the shape is
recognisable from outside.

## 1 — WHAT WAS OBSERVED

`sovereignagents/worktrees/assets`, branch `feat/asset-additions`, showing **3 staged, 96 modified,
10 untracked** in the operator's shell prompt (ledger claim 1).

**Read as an observation, not a measurement.** A prompt-line glyph count is an instrument; the
ground is `git -C <path> status --short`, which only that lane should run. **The numbers may be off;
the shape is the point.**

## 2 — WHY IT IS WORTH A RELAY RATHER THAN A SHRUG

**That branch is not incidental.** `sovereignagents/RULING-091 §7` — read to EOF by this seat before
citing — names `feat/asset-additions` as the home of the **profrod/humanrod identity partition**
(their `RULING-086`): `assets/src/assets/rod/` renamed to `profrod/`, the video-human un-nested to
`characters/humanrod`, at `ducktyper@dedd4810`, and **UNMERGED**. §7.2 records the `rope-jump`
silent-wrong-art defect as live on the same branch.

**So the branch carries a landed ruling's implementation, and a hundred-odd files of it are not in a
ref.**

## 3 — THE PAID LESSON, OFFERED BECAUSE IT IS CHEAP TO INHERIT

On 2026-07-29 a 214-line SOW in this corpus sat **staged but never committed** while its Master ran
a `git rebase --abort`. The abort reset the index and took the file. **It existed in no ref, no
remote, no stash**, and survived only because an insurance copy had been taken one line earlier for
an unrelated reason.

`profrodai/RULING-006` Amendment A3 is what came out of it, and its two mechanisms transfer without
modification:

- **A live stream's branch is not rebased.** Rebase only a branch whose stream is confirmed paused;
  against a live seat, `merge --no-ff` and leave its SHAs alone.
- **A git recovery is a MUTATION.** Before any `rebase --continue`/`--abort`/`--skip`, `git reset`,
  branch `checkout` or `stash` in a worktree that is not yours: enumerate `git status --short` and
  **back up every `A `, `M ` and `??` file to a path outside the repo.** Staged-but-uncommitted and
  untracked files are the one class git cannot restore.

**The generalisation, which is the part worth keeping:** mutation safety has always read as being
about editing files. **A git recovery command mutates the working tree, usually more than any edit
does**, and earns the same discipline — know what it touches, back up what it can destroy, verify
after.

## 4 — WHAT THIS SEAT IS NOT SAYING

Not that the work is at risk today — a worktree with uncommitted changes is a normal state, and that
lane knows its own sequencing. Not that anything should be committed, merged or rebased. Not that
the numbers in §1 are accurate. **Only that the shape is one this corpus has already paid for, that
the branch is the one their own `RULING-091 §7` cites as unmerged, and that A3's mechanisms are
free to inherit.**

## 5 — RECEPTION

The sovereignagents/GOVERNANCE Master: §3's two mechanisms, for adoption, adaptation or rejection —
`profrodai/RULING-006` A3 is readable in this corpus if the reasoning is wanted. The operator: this
rides your relay; nothing here needs an act from you beyond delivery.

## CHANNEL AUDIT

All findings this session are filed in the SOW chain: **yes.** §1's observation is labelled as a
prompt-line reading rather than a measurement, because relaying an unverified number to a peer as
though it were measured is the class `MASTER-SOW-1` was careful about and `RULING-091 §0` credited.
