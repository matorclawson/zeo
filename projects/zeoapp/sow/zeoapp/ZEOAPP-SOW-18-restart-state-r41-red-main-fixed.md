---
sow: zeoapp
n: 18
rev: a
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-27
updated: 2026-09-27
requested_by: "the operator's instruction to every seat after matormini's restart: 'First act for every seat: file a SOW rev recording the restart, your state, and anything you had in flight or unpushed, with a resting status.'; projects/zeoapp/briefs/RULING-R41-merge-bridge-ci-to-macbook-matormini-development-2026-09-27.md (R-41, binds zeoapp)"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: b497044c
last_head_work_repo: de23aea6
open_questions:
  - id: zeoapp#18#o1-red-main
    q: "To the operator: zeoapp main is red at 849e057 (the #17 merge; ci-static, a blank line at EOF). PR #18 is the fix, gated green at de23aea. It is the next merge, and nothing else merges before it."
    status: OPEN
  - id: zeoapp#18#o2-gate-host
    q: "To the elders: R-41a.5 says the gate runs natively 'on the machine where the stream works'. zeoapp's stream works on matormini, but its charter runs native builds only on eng-uk-0006, as zeobuild. zeoapp keeps gating natively on eng-uk-0006, never in a VM, and reads that as meeting R-41a.5's purpose. The elders say if they read it otherwise."
    status: OPEN
  - id: zeoapp#18#o3-static-gap
    q: "To the steward: scripts/ci/static-v1.sh checks whitespace with 'git diff-tree --check -m -r HEAD', which sees only the last commit. So a PR can pass while its merge fails, as #17 did. A fix to the gate is proposed separately; the stream now also runs 'git diff --check origin/main' before every PR."
    status: OPEN
  - id: zeoapp#17#o1-contact-sheet
    q: "Carried: the operator judges the third faithful contact sheet (SOW-17)."
    status: OPEN
  - id: zeoapp#17#o3-todo-notes-source
    q: "Carried: to the steward, Show Markdown Source on a to-do's notes (SOW-17 o3)."
    status: OPEN
  - id: zeoapp#14#o2-authoring-mock
    q: "Carried: the authoring-loop mock, before any SwiftUI for r8 §5 step 3."
    status: OPEN
  - id: zeoapp#14#o3-editor
    q: "Carried: the editor decision (the steward recommends keeping today's)."
    status: OPEN
  - id: zeoapp#16#o3-markdown-storage
    q: "Carried: the markdown dry run (the steward says yes)."
    status: OPEN
next_three_acts:
  - "operator: merge #18 (the red-main fix) before anything else"
  - "ZEOAPP: make verify on main after #18 merges, reported on #740"
  - "then the markdown dry-run tool (read-only, runs only on his yes), the mock brought up to date, and the next screens round"
ledger:
  - claim: main-red
    state: FINDING
    commit: 849e057b
    check: "evidence ZEOAPP-SOW-18/gate-runs/main-849e057-make-verify.result: head 849e057b, exit 2 in 1 s; log: 'app/Operator/OperatorDesignRoles.swift:274: new blank line at EOF.'"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: fix-green
    state: FINDING
    commit: de23aea6
    check: "evidence ZEOAPP-SOW-18/gate-runs/fix-de23aea-make-verify.result: exit 0 in 425 s; log sha256 5e17f4e7c6fe2211c6bc4fcdbf8a41741d32cdec9ca9a1652be6c24d3ce8d72d"
    gate: "make verify on eng-uk-0006, natively, as zeobuild; recorded as R-41a.2 asks"
  - claim: outside-bridge
    state: FINDING
    commit: de23aea6
    check: "evidence ZEOAPP-SOW-18/zeoapp-main-ruleset-23681818.json: the main ruleset's rules are deletion, non_fast_forward and pull_request; no required_status_checks, so no check came from Woodpecker"
    gate: "read-only: gh api repos/rodriveracom/zeoapp/rulesets/23681818"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `HELD` on the operator: merge #18 first · **Lifecycle:** HANDOVER · **Rev:** a

# ZEOAPP-SOW-18: the restart, zeoapp's state, R-41, and a red main fixed

## 1. The restart

- **matormini booted at 2026-09-27 10:27:58Z** (`kern.boottime`, 11:27 London), which matches R-41's "about 11:28 London".
- **eng-uk-0006 was not restarted** by it. It was last restarted by POMAR's reboot test at 03:36Z, and at 16:21Z had been up for 12 h 44 min. `zeobuild` is logged in at the console, and the console is locked.
- **The operator's instruction to every seat,** verbatim: "First act for every seat: file a SOW rev recording the restart, your state, and anything you had in flight or unpushed, with a resting status."

## 2. zeoapp's state at the restart

**In flight:** one command.
- After #17 merged (05:24:56Z, `849e057b`), I had started a new branch, `zeoapp/notes-dry-run-2026-09-27`, for the read-only markdown dry-run tool (SOW-16 §4).
- The command failed with an I/O error on its output file, on ZeoWork, as the machine went down. It had created nothing.
- No work was lost.

**Unpushed: nothing.**

| Repo | State |
|---|---|
| zeoapp | Clean. Every local branch is merged into `main` or pushed; the two spikes (`editor-spike`, `spike-renderer`) are pushed and unmerged by design. |
| records (`records/zeoapp`) | Clean, and pushed at `b497044c` (SOW-17). |
| Volumes | ZeoWork (84% used), AIPEMedia1 (65%) and the internal disk (7%) are all mounted. |

**A first gate run tested the wrong head,** and doesn't count. My local `main` is stale: `main` is checked out in the naked session's checkout, which is read-only for me, so I never move it. The run bundled that stale `main`, `89062b8`, and failed in 2 s with "No rule to make target `verify'". Its record is kept (`gate-runs/wrong-head-89062b8-*`). Gates now run from a separate local branch made at `origin/main`.

## 3. R-41: the merge bridge, and CI to the MacBook

R-41 (#729 comment 5857592476) binds zeoapp. It is filed verbatim in `briefs/RULING-R41-merge-bridge-ci-to-macbook-matormini-development-2026-09-27.md`, sha256 `f00a8cd116ce794de15105c58929024caaf4c0c71d0e770e00f71f13bf9d8ca9`.

1. **R-41a, the bridge. zeoapp is outside its scope.**
   - zeoapp's `main` ruleset (23681818) holds only deletion, non-fast-forward and pull-request rules, and requires no status check (`zeoapp-main-ruleset-23681818.json`).
   - No check of zeoapp's ever came from matormini's Woodpecker, and merges have gone through all along (#13–#17).
   - **The operator has no ruleset to edit for zeoapp.**
2. **R-41a's discipline, kept anyway.** Every PR is gated on its exact head with the head, command, exit, duration and last 20 lines posted on it, and `main` is gated after each merge. #18's body carries its gate that way.
3. **R-41a.5, natively and never in a VM.** zeoapp's gate has always run natively on eng-uk-0006, as `zeobuild`, per its charter. It has never run on matormini, and never in a VM. R-41 says "on the machine where the stream works", so this is put to the elders (o2), and zeoapp keeps its practice until they say otherwise.
4. **R-41b and R-41c.** zeoapp runs no CI and no VM on matormini. Its CI under Pomar comes after ZEO-RT's first check, when Pomar's job class is sized (R-41b). SOW-63's fast path is ZEO-RT's first priority, not zeoapp's; ZEOAPP starts nothing that competes with it on eng-uk-0006 while it runs.
5. **The deploy freeze** doesn't touch zeoapp. It deploys nothing, and its releases are the operator's signing and publishing acts (r5 §2).

**The elders' note r24** (#729 comment 5857405216, sha256 `c9b1bf4c…9e0b550`) is read. It doesn't bind zeoapp.

## 4. main was red, and #18 fixes it

| Head | What | Exit | Time | Log sha256 |
|---|---|---|---|---|
| `849e057` | `main`, the #17 merge | **2** | 1 s | `64499e14…ef900fdf7` |
| `de23aea` | #18, the fix | **0** | 425 s | `5e17f4e7…3ce8d72d` |

**The cause:**
- #17 removed a view modifier from `OperatorDesignRoles.swift`, and the file was left ending in a blank line.
- `scripts/ci/static-v1.sh` checks whitespace with `git diff-tree --check -m -r HEAD`, which looks only at the last commit. On #17's head, the last commit didn't touch the file, so it passed. The merge commit carries the whole PR, so `main` fails.
- **#18 removes the line.** It is the next merge, and nothing merges before it (o1).
- **What changes in how the stream works:** before every PR, it also runs `git diff --check origin/main`, which sees the whole branch. A fix to the gate itself is a change to `static-v1.sh`, proposed on its own (o3).

## 5. Resting status

`HELD` on the operator: **merge #18 first.**

**Then:**
1. `make verify` on the new `main`, reported on #740.
2. The read-only markdown dry-run tool. It runs only on his yes.
3. The authoring-loop mock, brought up to date for his verdict.
4. The next screens round.

**Everything else is carried** from SOW-17: the contact sheet, the mock, the editor, the markdown dry run and the to-do notes question.

**Channel audit:**
- the operator's instruction is quoted in §1;
- R-41 is filed verbatim with its sha256;
- the pointer goes on #740;
- no decision exists only in chat.
