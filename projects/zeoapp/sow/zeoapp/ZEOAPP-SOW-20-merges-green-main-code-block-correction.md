---
sow: zeoapp
n: 20
rev: b
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-27
updated: 2026-09-27
requested_by: "operator 2026-09-27 'operator here, pr 20 is pending, all others are merged, check'"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: 2d795dde
last_head_work_repo: b8c0ec41
open_questions:
  - id: zeoapp#20#o1-merge-20-then-21
    q: "Resolved: #20 merged at 17:26:34Z (9fe27779), #21 at 17:48:37Z (867998e5)."
    status: RESOLVED
  - id: zeoapp#20#o2-correction
    q: "To the steward: SOW-17 §2 said code blocks sit on a quiet background (r11 §3.4), and r11's acceptance rested on it. It was not true as shipped; #21 makes it true. §3 has the cause and the evidence."
    status: OPEN
  - id: zeoapp#18#o1-red-main
    q: "Resolved: #18 merged at 16:51:50Z (dec026e9); main is green at a9b1644 (exit 0 in 437 s)."
    status: RESOLVED
  - id: zeoapp#19#o1-mock-v2
    q: "Carried: the operator's verdict on the authoring-loop mock v2 (SOW-19)."
    status: OPEN
  - id: zeoapp#18#o2-gate-host
    q: "Carried: to the elders, where zeoapp's native gate runs under R-41a.5."
    status: OPEN
next_three_acts:
  - "operator: merge #20, then #21; the mock v2 verdict"
  - "ZEOAPP: make verify on main after each merge, reported on #740"
  - "ZEOAPP: the next faithful contact sheet once the console is unlocked"
ledger:
  - claim: main-green
    state: FINDING
    commit: a9b1644f
    check: "evidence ZEOAPP-SOW-20/gate-runs/main-a9b1644-make-verify.result: exit 0 in 437 s; log sha256 14d615d76a4b8da49efdbfcc43be7b7279d39457f99d5cf720e457e338e42638"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: pr20-green
    state: FINDING
    commit: 9227500b
    check: "evidence ZEOAPP-SOW-20/gate-runs/pr20-9227500-make-verify.result: exit 0 in 445 s; log sha256 ce2df55989be41b0586dba76dfbe2b2e6e56f775bfac69c7b1e1d87cf1f18ddb"
    gate: "make verify on eng-uk-0006, natively; posted on #20 as R-41a asks"
  - claim: pr21-green
    state: FINDING
    commit: b8c0ec41
    check: "evidence ZEOAPP-SOW-20/gate-runs/pr21-b8c0ec4-make-verify.result: exit 0 in 420 s; log sha256 473d85a8a5d1f96b0aebda188dbe1119bc40b2c9437b4fff7cdaad1ea63c3015"
    gate: "make verify on eng-uk-0006, natively; posted in #21's body"
  - claim: code-block-cause
    state: FINDING
    commit: 4c64e7b
    check: "evidence ZEOAPP-SOW-20/code-block/probe-output.txt (as the probe printed it) and probe.swift: a drawn text view shows no red block background without an explicit width (0 samples) and one with a 100% width (140 samples), on TextKit 1 and 2"
    gate: "probe compiled and run on eng-uk-0006"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `HELD` on the operator: merge #20, then #21 · **Lifecycle:** HANDOVER · **Rev:** b

# ZEOAPP-SOW-20: #18 and #19 merged, main green, #20 ready, and a correction to SOW-17

## 1. What arrived

**The operator, in chat, verbatim:** "operator here, pr 20 is pending, all others are merged, check".

| PR | Merged | Commit |
|---|---|---|
| #18, the red-`main` fix | 16:51:50Z | `dec026e9` |
| #19, the markdown dry run | 16:53:35Z | `a9b1644f` |

- #19 merged before its own full gate, which ZEOAPP was holding for its turn in the merge order.
- So `main` after both merges is the first full gate of #19's code. That gate is below.

## 2. The checks

| Head | What | Exit | Time | Log sha256 |
|---|---|---|---|---|
| `a9b1644` | `main`, after #18 and #19 | **0** | 437 s | `14d615d7…e42638` |
| `9227500` | #20, brought up to date with `main` | **0** | 445 s | `ce2df559…1f18ddb` |
| `b8c0ec4` | #21, up to date with `main` | **0** | 420 s | `473d85a8…c3015` |

- **`main` is green,** and #19's code passes its gate, the dry-run test included.
- **#20 has taken `main`,** by a merge (not a rebase). Its diff is now only its own four files. The gate is posted on it ([comment 5857977047](https://github.com/rodriveracom/zeoapp/pull/20#issuecomment-5857977047)).

## 3. A correction: code blocks had no background (#21)

**SOW-17 §2 said** code blocks in records, messages and Intake's preview "sit on a quiet background" (r11 §3.4), and r11's acceptance rested on that. **It was not true as shipped.**
- In the faithful captures, Intake's code line had an 8-pt inset but no background, in either theme (`code-block/before-*.png`).
- I reported what the code intended, not what the screen showed.

**How it was found:**
1. A loud red background still didn't draw.
2. Neither did a TextKit 1 view, or a view that draws its own background.
3. The attributes were right: the code paragraph carried its `NSTextBlock`.
4. Then a probe on eng-uk-0006 drew a text view and counted pixels (`code-block/probe.swift`, `probe-output.txt`). **A text block draws its background only with an explicit width:**
   - 0 red samples without a width, and 140 with a 100% width;
   - the same on TextKit 1 and 2, since TextKit 2 falls back to TextKit 1 here.

**The fix, #21:** two lines giving each code block a 100% width. It shows a quiet grey panel in light mode and a slightly lighter one in dark, inside the column (`code-block/after-*.png`). The editor is unchanged. The experiments were on a local branch that was never pushed.

**What changes in how the stream works:** a visual claim goes into a SOW only after it is seen in a capture, not because the code intends it.

## 4. Evidence

`evidence/zeoapp/ZEOAPP-SOW-20/`, listed with hashes in `SHA256SUMS`:
- `gate-runs/`: three logs and their results;
- `code-block/`: the probe, its output, and before and after crops in both themes.

## 5. Resting status

`HELD` on the operator:
- **merge #20, then #21.** If #20 changes `main`'s code before #21 merges, #21 takes `main` and is gated again;
- **the mock v2 verdict** (SOW-19).

After each merge, ZEOAPP gates `main` and reports it on #740.

**Channel audit:**
- the operator's words are quoted in §1;
- the correction is stated for the steward (o2);
- the pointer goes on #740;
- no decision exists only in chat.

## 6. Rev b: the resting point, at the operator's call

**The operator, verbatim:** "reach a resting point now: let running commands and background agents finish, or stop them and write down where they stopped; commit locally by explicit path; record your next act in your SOW. Then tell me you are there. I will restart you in a correctly seated pane to fix git."

**Merged since rev a:**

| PR | Merged | Commit |
|---|---|---|
| #20 | 17:26:34Z | `9fe27779` |
| #21 | 17:48:37Z | `867998e5` |

`main` is now `867998e5`. It has **not** been gated since those merges.

**Running: nothing.**
- eng-uk-0006 runs no build or capture as `zeobuild`.
- ZEOAPP runs no local command or background agent.
- No command was stopped.

**Uncommitted: nothing.**
- **zeoapp:** the working tree is clean. The checkout is on `zeoapp/code-block-bg-2026-09-27` (`b8c0ec41`), which is merged.
- **Records:** clean, and pushed at `4664975b` before this rev.

**Local git state, for the operator's fix** (none of it holds unmerged work that matters):
- `main` in the naked session's checkout (`/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp`) is at `89062b82`, far behind `origin/main` (`867998e5`). ZEOAPP never moved it: that checkout is read-only for ZEOAPP, and `main` is checked out there. That's why ZEOAPP gates `origin/main` from its own local branches.
- **Local branches whose remote was deleted after merge** (the operator's clean-up): `zeoapp/code-block-bg-2026-09-27` (`b8c0ec41`) and `zeoapp/static-whole-tree-2026-09-27` (`9227500b`), both merged. `scripts/push-pr-branch.sh` refuses to push either.
- **`experiment/code-block-bg`** (`d1a2d6a6`, three commits, local only): the probing experiments of §3. Never pushed, not for merge, safe to delete.
- **`gate/main-849e057` and `gate/main-a9b1644`:** local pointers made to gate `origin/main`. Safe to delete.

**The next act, first after the restart:**
1. `make verify` on `main` at `867998e5`, natively on eng-uk-0006, from a separate local branch made at `origin/main`, reported on #740 (R-41a.4).
   - #21 was gated at `b8c0ec4`, before #20 changed `main`. #20 changed only `scripts/ci/static-v1.sh` and three blank lines, so a clash is unlikely, but this gate is what shows it.
   - If `main` is red, its fix is the next merge.
2. Then the next faithful contact sheet, once eng-uk-0006's console is unlocked, with the code blocks' background seen at last.

**Resting status:** `HELD` on the operator: the restart in a correctly seated pane, and the mock v2 verdict (SOW-19).
