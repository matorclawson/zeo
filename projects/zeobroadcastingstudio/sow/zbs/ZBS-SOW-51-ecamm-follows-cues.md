---
sow: zbs
n: 51
rev: 1
created: 2026-09-30
updated: 2026-09-30
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Ecamm follows the cues: the Director's → also switches Ecamm Live's camera scene (studio PR #38, stacked on #37)"
requested_by: "operator 2026-09-30 (chat): 'when we swap to for example 3, diagram, we are controlling this from the browser, but we also need to swap on ecamm the scene … i can just swap left and right in director and that also helps change scenes or camera sources, remember that i am also talking at the same time, and can't get distracted or fall into panic that something is not working'"
authority: "ZBS charter rev 3 §4; the operator's direction above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-50-concepts-series-opening.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm (#38); the live tailnet studio on 4397 serves /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs detached at 89562e4"
branch: zbs/ecamm-scenes-2026-09-30
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-51/
last_host: Mac-mini
last_head_sow_repo: 9f6473bf
last_head_work_repo: 89562e4
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "Ecamm needs the operator's one-time approval of 'ZBS Studio' and the two scenes; #37 then #38 need the operator's merge"
next_three_acts: ["after the operator approves and adds the scenes: watch one live camera → stage → camera round trip and record it", "after #37 and #38 merge: make verify on main (R-41)", "the operator's decision on the screensaver scenes at f/1.4, 26 mm (SOW-49 §2)"]
ledger:
  - claim: Ecamm scene follows the cue on air
    state: SHIPPED
    commit: 89562e4
    gate: "make verify (R-41, clean worktree) + fake-Ecamm test + live discovery"
    check: "exit 0 in 25 s, 120/120; server/ecamm.test.ts checks approval gating, the four headers, camera/stage/screen switching, manual hold, screen fallback; live: found Ecamm at rodimac.local:49674, state pending (awaiting approval)"
  - claim: A real scene switch on the set
    state: OPEN
    gate: "operator approval in Ecamm + scenes Studio Camera / Studio Stage"
    check: "not yet observed"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-51: Ecamm follows the cues

## 1. The problem

Stage cards (wide diagrams, code, papers, transcripts, comparisons, simulations) cover the frame except the presenter circle. For the circle to show the host, Ecamm must be on a scene with the small picture-in-picture camera. On-camera cards need the host full frame.

Until now, the Director moved the graphics and the host had to switch Ecamm by hand while talking. SHOW-DAY even said "you never switch scenes", which was true only for the Way 1 framing.

## 2. The change (studio PR #38)

**One rule, in `src/lib/live-model.ts`:** `isStageCue` and `cameraLayoutOf`, read by both the overlay and the bridge.

**`server/ecamm.ts`** drives Ecamm Live through its own Remote Control API (v4.4, the one used by Ecamm's Stream Deck plugin and Bitfocus Companion):
- **Discovery:** Bonjour `_ecammliveremote._tcp`, because the port changes every launch.
- **Identity:** the four headers, and a stable client id in `data/ecamm-client.json`.
- **Approval:** waits for the one-time approval of "ZBS Studio".
- **Scenes:** maps them by title: **Studio Camera**, **Studio Stage**, and an optional **Studio Screen**; with no screen scene, SCREEN cues fall back to Studio Camera.
- **Switching:** `setScene` runs only when the scene differs.
- **Safety:** it never blocks a cue.

**The Director** has one ECAMM line:
- green when it follows the cues;
- amber with the one thing to do;
- **Camera · Stage · Screen** buttons for a manual hold, and **Auto** to resume following.

**The docs:** `docs/ecamm/SCENES.md` gives the one-time setup, for dummies, with the Way 2 PiP numbers. SHOW-DAY and the dry-run sheet point to it.

## 3. Evidence (`evidence/zbs/ZBS-SOW-51/`)

- **`make-verify-pr-89562e4-tail.txt`:** R-41 in a clean worktree. Exit 0, 25 s, 120/120 tests. Also posted on PR #38.
- **`ecamm-tests.txt`:** the fake-Ecamm test run.
- **`ecamm-status-live.json` and `director-ecamm-pending.png`:** the live studio on 4397 at `89562e4` found the real Ecamm on the iMac and waits for approval.
- **`SCENES.md`:** the setup the operator follows.
- **Not yet observed:** a real switch on the set. That needs the operator's approval and the two scenes; the ledger row stays OPEN.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
