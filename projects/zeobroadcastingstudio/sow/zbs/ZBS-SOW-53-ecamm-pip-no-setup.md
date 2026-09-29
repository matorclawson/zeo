---
sow: zbs
n: 53
rev: 1
created: 2026-09-30
updated: 2026-09-30
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Ecamm with nothing to set up: the scene's round camera shows on diagrams and hides otherwise, proven live (studio PR #40); R-41 after #39"
requested_by: "operator 2026-09-30 (chat): 'if you can now control ecamm remotely, can't you also create everything needed remotely? we've never really used ecamm seriously, so you can delete the scenes, etc, if you consider it necessary'"
authority: "ZBS charter rev 3 §4; the operator's direction above (permission to change Ecamm's scenes); elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-52-ecamm-onto-main.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm (#40); the live tailnet studio on 4397 serves /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs detached at dbf3264 (same runtime as a0a344e)"
branch: zbs/ecamm-pip-2026-09-30
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-53/
last_host: Mac-mini
last_head_sow_repo: e4938efe
last_head_work_repo: a0a344e
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR #40 needs the operator's merge; the operator should look once at the circle on a diagram card"
next_three_acts: ["after #40 merges: make verify on main (R-41)", "the operator checks the face sits in the circle on a diagram card (docs/ecamm/SCENES.md 'If the circle and the round camera don't line up')", "the operator's decision on the screensaver scenes at f/1.4, 26 mm (SOW-49 §2)"]
ledger:
  - claim: R-41 after #39 merged
    state: FINDING
    commit: "zeobroadcastingstudio@6cb0923"
    gate: "make verify"
    check: "exit 0 in 24 s, 120/120; posted on #39"
  - claim: Ecamm's API cannot create, rename or arrange scenes
    state: FINDING
    commit: "bitfocus/companion-module-ecamm-live@4f8d7e09"
    gate: "Ecamm Live Remote API v4.4 endpoint list (docs/ecamm-live-remote-api-v4.4.md; ecamm-api-v4.4-endpoints.txt)"
    check: "scenes: list, dict, image, current, set, next, prev; overlays: list, dict, image, toggle; no create, rename, delete or position"
  - claim: The round camera follows the cues on the set's Ecamm, no setup
    state: SHIPPED
    commit: a0a344e
    gate: "live round trip read back from Ecamm + make verify (R-41, clean worktree)"
    check: "hide 547 ms, show 526 ms, hide 524 ms; no toggle when already right; scene and graphics overlay untouched; exit 0 in 35 s, 121/121"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-53: nothing to set up in Ecamm

## 1. What the API allows

The operator allowed ZBS to create and delete scenes in Ecamm. Ecamm's Remote Control API v4.4 has no endpoint for that: none creates, renames or deletes a scene, and none adds or positions a source (`ecamm-api-v4.4-endpoints.txt`). It can:
- switch scenes;
- pick a camera;
- change the source mode;
- toggle an overlay and report whether it is visible.

ZBS read the set's Ecamm, read-only first (`scene-default.jpg`, `scene-new.jpg`). "Default Scene" already holds the camera, the studio's web overlay, and a round Elgato 4K X PiP at bottom left, over the presenter circle. That PiP was visible all the time, including over the host's full-frame shot.

## 2. The change (studio PR #40)

**PiP mode**, the default when the named scenes don't exist:
- the bridge shows that PiP on stage cards and hides it on every other card;
- it reads Ecamm's real state before each toggle, and runs one toggle at a time;
- it never touches the graphics overlay.

**Scenes mode** stays for named scenes.

**The Director** says "circle camera shown/hidden", and `docs/ecamm/SCENES.md` says there is nothing to set up. ZBS deleted nothing in Ecamm.

## 3. Proven live (`ecamm-roundtrip.txt`, `director-ecamm-pip.png`)

**The round trip** (question → diagram → transcript → section → question), each state read back from Ecamm:
- the PiP hid, showed and hid again, in about half a second each;
- it was not toggled when it was already right;
- one live detail: Ecamm leaves `Visible` out for a hidden overlay. The tests now include that shape.

**The session.** The test's `goto` commands started the Director's own LIVE clock. No stream ran. ZBS reset the session afterwards: nothing on air, clock off, PiP hidden.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
