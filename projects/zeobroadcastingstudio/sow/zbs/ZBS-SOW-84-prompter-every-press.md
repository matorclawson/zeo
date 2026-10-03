---
sow: zbs
n: 84
rev: 1
created: 2026-10-02
updated: 2026-10-02
retrospective: true
implemented: ["#80 2026-10-02T00:58Z–02:26Z (merged ae4bbfa)", "#81 2026-10-02T02:39Z–02:55Z (merged 4ce6d4b)"]
documented: 2026-10-02
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
title: "Retrospective: every press brings something new on the prompter (studio PR #80); Ecamm switches in fewer calls, and a switch that flips the circle waits for the scene to land (PRs #80, #81)"
requested_by: "operator 2026-10-02 (chat, quoted in #80): 'switching between cards … does not update the text in the prompter … awkward silences, we should never have that … i only see the prompter'; 'the transitions between cameras are too laggy'. This record: council ruling #735 comment 5958383562, item 2"
authority: "ZBS charter rev 3 §4; the operator's requests above; elders' merge bridge R-41; council ruling #735 comment 5958383562 items 2, 4 and 8"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-83-standard-ctas.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "not recorded; R-41 ran in the clean worktree r41-38"
branch: "zbs/prompter-every-step-2026-10-02 (#80); zbs/ecamm-preset-circle-2026-10-02 (#81)"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-84/
last_host: Mac-mini
last_head_sow_repo: 32d3171f
last_head_work_repo: 4ce6d4b
issue_first: true
standdown_cause: DOD-MET
standdown_ground: "both merged and deployed; the camera half was later reworked (SOW-85) and close-ups are held (ruling 4)"
next_three_acts: ["a scheduled rehearsal on the real Ecamm before close-ups return (ruling 4)", "live trials only inside an operator-approved window (ruling 8)", "keep presses.test and voice/silent-step on every new episode"]
ledger:
  - claim: "Prompter: one line per press for the five cards of the take and four verdict presses; otherwise the card's text is spread over its presses; lint voice/silent-step; presses.test over every built episode in a new test:built step"
    state: SHIPPED
    commit: ae4bbfa
    gate: "R-41 at 733268c; 1,754 presses each with something new; the prompter rendered at the Inspector card's four presses"
    check: "r41-733268c.txt: pass 211 + pass 2, fail 0, exit 0; prompter-inspector-four-presses.jpg"
  - claim: "Camera: one remembered toggle per known scene (#80); a switch that also flips the circle waits for the scene to land (#81)"
    state: SHIPPED
    commit: 4ce6d4b
    gate: "#80: a fake Ecamm only; #81: R-41 at 8596824 and probes against the real Ecamm with the studio stopped"
    check: "before: 1016–2177 ms per switch (ecamm-switch-timings-before.txt); after #81: 0.27 / 0.43 / 1.3 s (PR #81 body, not in the folder); #81 R-41 211 + 2 (PR comment)"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `SHIPPED` · **Lifecycle:** CLOSEOUT-RECORD · **Retrospective** · All times UTC

# ZBS-SOW-84 (retrospective): the prompter at every press, and Ecamm timing

**Retrospective record.** Implemented 2026-10-02, 00:58–02:55. Documented 2026-10-02 under the council ruling (#735 5958383562, item 2).

**Scope.**
- **#80, the prompter.** The operator reads only the prompter. A press without its own line became a silence on camera; now every press brings new text, and a lint rule and a test enforce it.
- **#80, the camera.** Each switch now makes one call instead of two to four.
- **#81, the circle.** Measured on the real Ecamm: a circle toggle sent right after a scene switch could be lost. A switch that flips the circle now waits for the scene to land.

**Commits.** #80 → `ae4bbfa` (head 733268c) · #81 → `4ce6d4b` (head 8596824).

**Evidence.** `ZBS-SOW-84/`: the prompter at four presses, Ecamm's switch timings **before** the fix, and R-41 of #80. The folder holds no evidence for #81.

**Validation.** #80's R-41 passed 211 tests plus 2 built tests, including all 1,754 presses. #80's camera change was tested only against a fake Ecamm. #81 was probed live, with the studio stopped for each probe while nothing was recording. Its R-41 passed 211 + 2 (PR comment).

**Deployment.** #80 went live in `ae4bbfa` at 02:31 on 10-02. #81 went live in `43e0f72` at 03:20, together with #82.

**Remaining defects.**
- On the real Ecamm, #80's camera change lost a circle toggle once, and the background check had to correct it. #81 fixed this the same night.
- The per-scene overlay fault was found later (#84, SOW-85).
- Close-ups are held, with the live studio on the Default Scene (ruling 4).
- The live probes caused repeated restarts and "lost the studio" banners. Ruling 8 now governs live trials.

**Channel audit:** projected on #735 with the index (ZBS-SOW-INDEX-76-86).
