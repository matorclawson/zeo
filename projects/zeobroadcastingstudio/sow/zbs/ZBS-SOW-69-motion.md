---
sow: zbs
n: 69
rev: 1
created: 2026-09-30
updated: 2026-09-30
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "A spring camera, blur marks on screenshots, a cursor that follows a path (studio PR #59); R-41 after #58"
requested_by: "operator 2026-09-30 (chat): 'i don't see any new prs, and i deleted the python environment, let's do the smoother camera moves, the blur mark and the cursor that follows a path'"
authority: "ZBS charter rev 3 §4; the operator's request above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-68-captions-pauses.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm (#59)"
branch: zbs/motion-2026-09-30
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-69/
last_host: Mac-mini
last_head_sow_repo: d7775e1d
last_head_work_repo: 55cda07
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "#59 needs the operator's merge; the live studio still runs b4f8659 and needs a redeploy for #58 (captions, pauses) and #59, on the operator's go-ahead with nothing recording"
next_three_acts: ["on the operator's go: redeploy main so 🎬 Post has captions and pauses, and the overlay the spring camera, blur and cursor paths", "put cursor paths on the screenshot cards where the narration points at something (videos 2 to 6), coordinates checked on the image", "the operator's first real 🎬 Post run with captions and pauses"]
ledger:
  - claim: R-41 after #58 merged
    state: FINDING
    commit: "zeobroadcastingstudio@2d5ba6b"
    gate: "make verify"
    check: "exit 0, 183/183; posted on #58"
  - claim: "Spring camera, blur marks, cursor paths"
    state: SHIPPED
    commit: 55cda07
    gate: "unit tests (spring, runner, path) + browser measurement on the test studio + make verify at the PR head (R-41)"
    check: "velocity-change spike 1511 → 12 px/frame²; the cursor passes its waypoint; blur unreadable and following the camera; exit 0, 187/187; #59 open"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-69: motion, our way

**State.** #58 was already merged when the operator asked ("i don't see any new prs"); R-41 on main passed. The operator deleted the unused Python environment (`~/.zbs/asr`) themselves.

**The spring camera** replaces the timed transitions of the screenshot and diagram cameras. A replaced CSS transition restarts from rest, which jolted the picture on a quick double press; the spring keeps its velocity. The measurement found a second cause: React re-applied the target transform on each render. Both are fixed, and the largest velocity change went from 1,511 to 12 px/frame² (`measurements.txt`).

**Blur marks** apply per card, on every step, and follow the camera. The docs note that the file itself still holds the pixels.

**Cursor paths** travel a smooth curve through their waypoints, lean into the motion, and click on arrival. The click also fired twice before; that's fixed.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
