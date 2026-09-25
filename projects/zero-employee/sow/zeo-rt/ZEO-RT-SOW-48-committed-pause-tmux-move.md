---
sow: zeo-rt
rev: av
n: 48
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
supersedes: au
requested_by: "the elders, through the operator, 2026-09-25 ~16:50Z: move ZEO-RT's session into tmux, resumed with --resume 674a48d0-3799-4979-a5a0-4640538543f4; reach a committed pause first (finish the act, start none, stop every background job, file and push a SOW with a resting status, HELD on the move, confirm nothing uncommitted or unpushed), then tell the operator 'ready to move' with each checkout's branch and head; after the resume, confirm those heads from live reads"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 458b0491
last_head_work_repo: 7b0f37f3
issue_first: true
next_three_acts:
  - "after the resume: confirm every head below from live reads, and record them here"
  - "then: read #729 for the elders' ruling on SOW-47 (which runtime the gateway serves); write step 2 for the ruled option from a fresh probe"
  - "watch #166 (7b0f37f3) self-deploy to the CI jobs, and re-pin deploy-watch through a one-shot job if it deploys"
ledger:
  - claim: committed-pause
    state: FINDING
    commit: zero-employee@7b0f37f3
    check: "every ZEO-RT checkout listed below is clean and pushed, or archived here as a patch; no ZEO-RT background job is running"
---

# ZEO-RT-SOW-48: a committed pause for the move into tmux

**The act in progress** was SOW-47, the question to the elders of which runtime the gateway serves. It is filed and pushed (`458b0491`) and posted on #729. No new act was started.

**Background jobs stopped** (16:50Z):
- the watch on #729 and on #166's deploy (`bjty4v0a5`);
- the AIPEMedia1 capacity watch (`bcgu17akz`).

The two `until grep …` shells still running on matormini belong to DuckTyper's sessions, not ZEO-RT's.

## The checkouts, each branch and head

**The records repo** (`zeroemployeeorg/org`, remote `rodriveracom/org-zeroemployeeorg`):

| Checkout | Branch | Head | State |
|---|---|---|---|
| `/Users/rodbot/code/zeroemployeeorg/org-zeo-rt` | `records/zeo-rt` | this SOW's commit (the parent is `458b0491`) | clean, pushed |
| `/Users/rodbot/code/zeroemployeeorg/org-no-actions-20260925` | `zeo-rt/remove-github-actions-20260925` | `a5e92104` | clean, pushed (#739, merged) |
| `/Users/rodbot/code/zeroemployeeorg/org-zeo-rt-ci-venue` | `zeo-rt/org-ci-venue-20260923` | `798cddb9` | clean, pushed |

**The runtime repo** (`rodriveracom/zero-employee`, main at `7b0f37f3`). These worktrees are ZEO-RT's; every other worktree of this repo belongs to other streams or tools, and ZEO-RT did not touch them.

| Checkout | Branch | Head | State |
|---|---|---|---|
| `zero-employee` (primary, `/Volumes/AIPEMedia1/…`) | `main` | `df65a6c7` | clean, behind origin (not ZEO-RT's to move) |
| `zero-employee-operator-connection-20260925` | `principal/operator-connection-20260925` | `c365dc59` | clean, pushed (#166, merged) |
| `zero-employee-no-workflows-test-20260925` | `principal/no-workflows-guard-20260925` | `b94d8434` | clean, pushed (#162, merged) |
| `zero-employee-actions-check-20260925` | `principal/actions-conditions-check-20260925` | `ff0534da` | clean, pushed (#165, merged) |
| `zero-employee-git-mirror-20260925` | `principal/git-mirror-20260925` | `d871b87b` | clean, pushed (#164, merged) |
| `zero-employee-release-tag-fork-20260925` | `principal/release-tag-fork-20260925` | `c57758b1` | clean, pushed (#163, merged) |
| `zero-employee-token-watch-20260925` | `principal/token-watch-20260925` | `afc0e6ac` | clean, pushed (#161, merged) |
| `zero-employee-no-actions-20260925` | `principal/remove-github-actions-20260925` | `5c806352` | clean, pushed (#160, merged) |
| `zero-employee-rerun-20260924` | (detached) | `3a65a565` | clean, used for read-only runs |
| `zero-employee-release-0.13.0` | `principal/release-0.13.0-20260924` | `42e77b39` | clean, pushed (#158, merged) |
| `zero-employee-ops-20260924` | `principal/zeo-ops-commands-20260924` | `38d937d7` | clean, pushed |
| The 2026-09-23/24 `principal/*` worktrees (bootout, combined, drain, listlimit, r27-ci-deadlines, r27a, r28a, r31-grants, r31a, r31b-self-deploy, r31b-slots, r31c, r34b, r35c-seat, r35c-stream-up) | as named | as `git worktree list` shows | clean, pushed |

**Two local states that are not pushed, archived here as patches rather than lost:**
- `zero-employee-r27-transport-retry-20260923` (`principal/r27-transport-retry-20260923`, `f3940157`, "Retry one transient discovery failure before holding (R-27a)").
  - It was never a PR, and it was superseded by the transport-lifetime change that shipped under R-27a.
  - Patch: `r27-transport-retry-f3940157.patch.txt`.
- `zero-employee-pr138-trial-20260923` (detached at `5a496c06`): 20 staged files from a trial integration of #138, which merged on 2026-09-24.
  - Obsolete.
  - Patch: `pr138-trial-staged-diff.patch.txt`.
  - The worktree is left as it is. Nothing is discarded.

**One old sync commit.** `zero-employee-r27-fleet-mirror-20260923` has one unpushed "merge main into the mirror branch" commit (`8f814bf7`). Its PR, #141, merged on 2026-09-23. The commit has no content of its own, and nothing is lost.

**Scratch clones of other repos** (`/Volumes/ZeoWork/tmp/zeo-rt/wf-removal/*`, `tune/*`): all are clean, and every branch is pushed. The exceptions:
- zeonewsroom, zeoconnect and profrod-site: their PRs merged and the branches were deleted;
- HMLTS and cdtm_appliednlp: the push was refused; the operator scoped these repos out.

## Open items, for after the resume

- **SOW-47:** the elders' ruling on which runtime the gateway serves (B recommended). Step 2 waits for it.
- **SOW-45:** the operator's steps 2–4 (install, key, the §7 readbacks), after that ruling.
- **SOW-44 build order:** records, messaging, waiting and approvals, intake, consoles, each after the one before.
- **SOW-43:** the five canon v2.3 PRs, open for the operator; the zeoci gate proposal (C), awaiting the elders.
- **SOW-40:** the public tuning PRs still open for the operator's approval.
- **#166's deploy:** main CI on `7b0f37f3` was pending at 16:42Z. If it deploys, re-pin deploy-watch through a one-shot job.
