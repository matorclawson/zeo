---
sow: zeoapp
n: 21
rev: a
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-27
updated: 2026-09-27
requested_by: "ZEOAPP-SOW-20 rev b §6 (the next act after the restart); operator 2026-09-27 'git reaches GitHub again, checked with a fetch; confirm with one git fetch yourself, then continue from your SOW', 'eng-uk unlocked', 'continue'"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: b6832b24
last_head_work_repo: 867998e5
open_questions:
  - id: zeoapp#21#o1-contact-sheet
    q: "To the operator: judge the fourth faithful contact sheet, main at 867998e5 (evidence ZEOAPP-SOW-21/contact-sheet/README.md). It replaces SOW-17's for judging."
    status: OPEN
  - id: zeoapp#20#o2-correction
    q: "Resolved: the code blocks' background is now seen in a faithful capture on main (evidence ZEOAPP-SOW-21/code-block/faithful-*.png), so SOW-17's claim holds from #21 on."
    status: RESOLVED
  - id: zeoapp#19#o1-mock-v2
    q: "Carried: the operator's verdict on the authoring-loop mock v2 (SOW-19). r8 §5 step 3 waits on it."
    status: OPEN
  - id: zeoapp#18#o2-gate-host
    q: "Carried: to the elders, where zeoapp's native gate runs under R-41a.5."
    status: OPEN
  - id: zeoapp#17#o3-todo-notes-source
    q: "Carried: to the steward, Show Markdown Source on a to-do's notes."
    status: OPEN
next_three_acts:
  - "operator: judge the sheet (o1); the mock v2 verdict"
  - "ZEOAPP: r8 §5 step 3 once the mock is approved"
  - "ZEOAPP: make verify on main after each merge, reported on #740"
ledger:
  - claim: main-green-867998e
    state: FINDING
    commit: 867998e5
    check: "evidence ZEOAPP-SOW-21/gate-runs/main-867998e-make-verify.result: exit 0 in 431 s; log sha256 1685bb912552e1d96a84aafc9f276e44004aa44517797fc95c59965153e1bf39; the first run on main of #20's whole-tree static check"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: faithful-capture
    state: FINDING
    commit: 867998e5
    check: "evidence ZEOAPP-SOW-21/contact-sheet/full-screens.log, empty-screens.log and unread-screens.log: every window shot's line ends '(faithful)'; only the pill, a self-drawn panel, is not"
    gate: "make screens with SCREENS_CAPTURE=1 on eng-uk-0006"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `HELD` on the operator: the sheet and the mock v2 verdict · **Lifecycle:** HANDOVER · **Rev:** a

# ZEOAPP-SOW-21: git back, main green after #18–#21, and the fourth faithful contact sheet

## 1. What arrived

**The operator, in chat, verbatim:**
1. "Operator: git reaches GitHub again, checked with a fetch; confirm with one git fetch yourself, then continue from your SOW."
2. "run gh api user --jq .login and print"
3. "eng-uk unlocked"
4. "continue"

**The readbacks:**
- `git fetch origin` exits 0, and `origin/main` is `867998e5`.
- `gh api user --jq .login` prints `matorclawson`, the seat's account.
- Both repos were clean, as SOW-20 rev b left them.

## 2. main after #18 to #21

`make verify` on `867998e5`, the #21 merge on top of #20's, natively on eng-uk-0006:
- exit 0 in 431 s (18:29:45Z to 18:36:56Z);
- log sha256 `1685bb91…53e1bf39`;
- reported on #740 ([comment 5858628066](https://github.com/rodriveracom/org-zeroemployeeorg/issues/740#issuecomment-5858628066)).

This is the first run on `main` of #20's whole-tree static check, and it passes. SOW-20 rev b's next act is done.

## 3. The fourth faithful contact sheet

`evidence/zeoapp/ZEOAPP-SOW-21/contact-sheet/README.md`, rendered on GitHub. It is taken from `main` at `867998e5`, in one run, and every window shot is faithful.
- **What it adds** over SOW-17's sheet:
  - the fixes that merged since: the markdown dry run in Settings (#19), the whole-tree static gate (#20), and the code blocks' background (#21);
  - one capture at one head, with no re-taken shots.
- **The code blocks' background** is seen faithfully in both themes (`code-block/faithful-*.png`). SOW-20's correction is now closed (o2 resolved).
- **Measured on this run:**
  - launch to a usable Cockpit: 650 ms;
  - Intake keystroke: p50 1.40 ms, p95 2.06 ms.

## 4. Resting status

`HELD` on the operator:
- the fourth contact sheet (o1);
- the mock v2 verdict (SOW-19), which starts r8 §5 step 3.

**Carried:**
- to the elders: the gate host under R-41a.5;
- to the steward: the to-do notes question.

**Channel audit:**
- the operator's words are quoted in §1;
- the pointer, with the exact commit link, goes on #740;
- no decision exists only in chat.
