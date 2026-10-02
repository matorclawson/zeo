---
sow: zbs
n: 85
rev: 1
created: 2026-10-02
updated: 2026-10-02
retrospective: true
implemented: ["#82 2026-10-02T03:05Z–03:11Z (merged 43e0f72)", "#83 2026-10-02T03:29Z–03:41Z (merged 4ae7aff)", "#84 2026-10-02T03:47Z–04:12Z (merged 8f0b15c)"]
documented: 2026-10-02
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: CLOSEOUT-RECORD
title: "Retrospective: the presenter circle opens and closes like an iris, never with a lower third (studio PR #82); Ecamm by IPv4 without the poll race (PR #83); the circle follows Ecamm's per-scene overlays (PR #84)"
requested_by: "operator 2026-10-02 (chat, quoted in #82–#84): 'add some animation transition for the circle … counter the risk of having a circle with the wrong angle'; 'i don't see the new iris appearing, and we continue having that lag problem'; 'the behavior is very strange with the circle and camera freezes'. This record: council ruling #735 comment 5958383562, item 2"
authority: "ZBS charter rev 3 §4; the operator's requests above; elders' merge bridge R-41; council ruling #735 comment 5958383562 items 2, 4, 5 and 8"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-84-prompter-every-press.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "not recorded; R-41 ran in the clean worktree r41-38"
branch: "zbs/iris-sequence-2026-10-02 (#82); zbs/ecamm-no-race-2026-10-02 (#83); zbs/ecamm-read-real-state-2026-10-02 (#84)"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-85/
last_host: Mac-mini
last_head_sow_repo: 32d3171f
last_head_work_repo: 8f0b15c
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "deployed, but close-ups are held on the Default Scene until a scheduled rehearsal on the real Ecamm (ruling 4); the recording freezes are under investigation (ruling 5)"
next_three_acts: ["a scheduled rehearsal on the real Ecamm: rapid presses, repeated shots, delayed and failed scene changes, reconnection", "the bridge's closure evidence: an older switch or delayed iris action can't alter a newer shot; bounded waits; a usable shot on failure", "the operator's capture of Ecamm's dialog, its time and diagnostics (ruling 5)"]
ledger:
  - claim: "Iris: the circle closes before Ecamm hides the camera and opens once Ecamm reports it showing; never with a lower third"
    state: SHIPPED
    commit: 43e0f72
    gate: "R-41 at a7312ed; fake-Ecamm tests for the delayed hide and its cancellation; filmed in a browser only"
    check: "r41-a7312ed.txt: pass 213 + pass 2, fail 0, exit 0; iris-open-closing-closed-opening.jpg"
  - claim: "Ecamm by IPv4 (5–12 ms per call, not 260–290); status poll queued with switches; iris rebuilt without @property; overlay reports its build"
    state: SHIPPED
    commit: 4ae7aff
    gate: "R-41 at 8bc4638; timings measured on the studio Mac"
    check: "213 + 2, exit 0 (PR #83 comment); no file in the folder"
  - claim: "Each switch hides the circle on air, waits for the new scene, toggles only that scene's circle; reads Ecamm's real state; a repeated shot keeps the hide in flight"
    state: SHIPPED
    commit: 8f0b15c
    gate: "R-41 at 87618b3; two new fake-Ecamm tests that fail on main; a live trial of 15 presses with Ecamm's state read every 50 ms"
    check: "214/214 + 2, exit 0 (PR #84 comment); trial reported in the PR body, not in the folder"
  - claim: "Close-ups"
    state: HELD
    commit: "runtime configuration, not code"
    gate: "ruling 4"
    check: "ECAMM_CLOSE_SCENE and ECAMM_SIDE_SCENE point at no scene; Default Scene only"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `HELD` · **Lifecycle:** CLOSEOUT-RECORD · **Retrospective** · All times UTC

# ZBS-SOW-85 (retrospective): the presenter circle's iris and the Ecamm bridge

**Retrospective record.** Implemented 2026-10-02, 03:05–04:12. Documented 2026-10-02 under the council ruling (#735 5958383562, item 2).

**Scope.**
- **#82** animates the presenter circle as an iris around camera switches, and keeps the circle and a lower third from appearing together. It builds on #72's stage-exit hold, which has no SOW; see the index.
- **#83** reaches Ecamm by IPv4, removes the race between the status poll and switches, and rebuilds the iris without `@property`.
- **#84** makes the bridge follow Ecamm's per-scene circle overlays.

**Commits.** #82 → `43e0f72` (head a7312ed) · #83 → `4ae7aff` (head 8bc4638) · #84 → `8f0b15c` (head 87618b3).

**Evidence.** `ZBS-SOW-85/`: the iris filmed in a browser, and R-41 of #82. Nothing for #83 or #84 is in the folder. Their measurements and the live trial are reported only in the PR bodies.

**Validation.**
- **R-41:** exit 0 at all three heads, with 213 + 2, 213 + 2 and 214 + 2 tests.
- **#82** was not seen through Ecamm before it was deployed.
- **#84's live trial:** 15 presses on the real Ecamm, with its state read every 50 ms. All were right. Most of the 1.2 s for a wide card to a close shot is Ecamm's glide.

**Deployment.** `43e0f72` went live at 03:20 on 10-02, `4ae7aff` at 03:42, and `8f0b15c` at 04:17. `8f0b15c` ran until 18:25.

**Remaining defects.**
- #82 shipped with two bugs. The iris didn't animate in Ecamm's WebKit (fixed in #83). A repeated shot cancelled the delayed hide (fixed in #84).
- The operator was told "ready to record" before any real-device trial, and lost a session.
- Close-ups are held (ruling 4). The bridge's closure evidence is still owed.
- The recording freezes are open (ruling 5). Ecamm was unreachable at the 18:25 deploy.

**Channel audit:** projected on #735 with the index (ZBS-SOW-INDEX-76-86).
