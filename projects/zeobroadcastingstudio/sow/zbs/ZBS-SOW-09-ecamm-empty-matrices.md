---
sow: zbs
n: 9
rev: 1
created: 2026-09-24
updated: 2026-09-24
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: SELF-CORRECTION
title: "ZBS: on air, matrix cards were empty in Ecamm; cause reproduced (entrances depend on the animation clock); fix in PR #13; the live-day actions recorded"
requested_by: "operator 2026-09-24 (chat): the matrix animations did not render in Ecamm pushing to Zoom; 'On screen, we would see an empty matrix with no value or animations, i don't understand why'"
authority: "ZBS-SOW-01 §5; elders' ruling r1 §3"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/fix-stalled-clock-2026-09-24
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-09/
last_host: Mac-mini
last_head_sow_repo: 64bd3b37
last_head_work_repo: a0292cc
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR #13 needs the operator's approval; the proof in Ecamm is his"
next_three_acts: ["merge PR #13 once approved at its exact head; ask the operator to test one matrix card in Ecamm → Zoom", "add a stalled-clock render to the browser review as a regression check", "file the book Chapter 5.5 round (branch ch05-5-vector-databases @ 30dcb56; PR creation blocked by permission, operator's act)"]
ledger:
  - claim: cause of the empty matrices reproduced
    state: FINDING
    commit: this commit
    check: "readback-01: with requestAnimationFrame stopped after 2 frames, cues 10/11/20/23 show 0 of 25/12/15/5 values on the build of main; the older diagram/retrieval cards keep their content"
  - claim: fix
    state: SHIPPED
    commit: "zeobroadcastingstudio@08b0d1a (PR #13, with a0292cc)"
    check: "readback-01: same stall after the fix shows all values on cues 10/11/20/23/36 and every step of cues 30 and 20; make check exit 0 (79/79). NOT verified in Ecamm itself: the operator's test after merge."
---

**Status:** `HELD` · **Lifecycle:** SELF-CORRECTION

# ZBS-SOW-09: empty matrices in Ecamm

## What happened

- **On air,** in Ecamm pushing to Zoom, the matrix cards showed empty grids. The other cards were fine.
- **The operator's workaround** was sharing the Ecamm window on screen.

## Cause (reproduced)

- **Where:** the instruments ZBS added this session (MATRIX LAB and EMBEDDING SPACE, commit `647864c`). They hold every cell and new point at opacity 0, and fade them in on the animation clock (`useWorksheetMotion`).
- **What broke:** if the embedded browser delivers a frame or two and then stops ticking, the content stays invisible.
- **Why only those cards:** the older instruments never hide their content first.
- **Evidence:** readback-01, which includes the scripts.
- **Not proven:** that Ecamm's widget stops the clock this way. It is the mechanism that reproduces the symptom exactly, and it matches the screen-share workaround.

## Fix (PR #13)

Both motion hooks start a timer that needs no animation frames. Shortly after each animation should have ended, it lands on the authored final frame, unless the workbench is deliberately scrubbing. Under the same stall, all content shows, and every step lands (readback-01).

## Self-correction

- **The gap:** the rendered review (ZBS-SOW-04 to 07) checked every frame in Chromium, which keeps its clock running. No check covered a stalled clock, and ZBS's new instruments were the first to make visible content depend on the clock.
- **Regression check to add:** a stalled-clock render in the browser review.

## Live-day actions, recorded

1. **At about 13:00Z,** the operator's controller (pid 6119) served the old "Measure a voice turn" draft. ZBS loaded `profrod/2026-09-24-vector-databases` through the controller's `/api/episode`, the same action as the Director's episode picker. `data/episode.json` in the operator's checkout was rewritten by the controller as a result. #735 comments 5814614814 and 5814665683.
2. **Earlier that day:** PR #12, the Colab notebook, was merged by the operator.
3. **The book's Chapter 5.5** is on `profrodai/sovereign-agent` branch `ch05-5-vector-databases` @ `30dcb56`, under `interludes/`, outside `book/`. Creating its PR was blocked by the session's permission settings; the operator opens it (#735 comment 5814434866).

**Channel audit:** all decisions and requests are on #735: yes.
