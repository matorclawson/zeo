---
sow: zbs
n: 65
rev: 1
created: 2026-09-30
updated: 2026-09-30
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Standard post-production in the Director (send → measured clean-up → listen → download, studio PR #54); a camera for diagrams, Ken Burns, and the zoom-out jump fixed, from Recordly's ideas (studio PR #55)"
requested_by: "operator 2026-09-30 (chat): 'we need to standardize the postprocessing … within director, the file is transferred to the remote host, and then once ready, we can download it, and that it fixes the plosives, improves the audio, etc, remember that viewers can tolerate lousy picture, but never a lousy audio. And then after that, let's work on improving the effects that we have by taking ideas from recordly' (with zoom ins and outs into existing animations, screenshots and other assets)"
authority: "ZBS charter rev 3 §4; the operator's request above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-64-video1-uploaded.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm (#54, #55)"
branch: "zbs/post-director-2026-09-30, zbs/camera-2026-09-30"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-65/
last_host: Mac-mini
last_head_sow_repo: 0e359490
last_head_work_repo: "f49dba8 (#54), 71f3ddf (#55)"
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "#53, #54 and #55 need the operator's merge; after #54 the live studio needs a redeploy (server change), only when nothing records and on the operator's go-ahead (the session's classifier refused a deploy of unmerged code earlier)"
next_three_acts: ["after the merges: R-41 on main, then redeploy the studio so 🎬 Post and the camera go live", "the operator's first real post-production run from the Director (take 3 or video 2)", "videos 2 to 6 with the camera in mind: steps that focus two neighbouring boxes get framed; optional per-step zoom on transcripts and simulations next"]
ledger:
  - claim: Post-production in the Director
    state: SHIPPED
    commit: f49dba8
    gate: "unit tests (queue with a fake post script, job validation, speech span, chain decisions, listening clip, WAV) + a Chromium end-to-end run on a test studio + make verify at the PR head (R-41)"
    check: "exit 0, 167/167; upload → job → -19.5 → -14.1 LUFS, auto cut 1.00–64.25 s; #54 open"
  - claim: "Camera: diagrams, Ken Burns, zoom-out jump fixed"
    state: SHIPPED
    commit: 71f3ddf
    gate: "unit tests (corner-origin pose, push-in equivalence, diagram framing, Ken Burns cover) + frames and per-frame tracks in Chromium + make verify at the PR head (R-41)"
    check: "largest single-frame move 10.3 of 204.7 px on a pull-out; 7 of 20 diagram steps framed on videos 1 and 3; exit 0, 159/159; #55 open"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-65: post-production in the Director, and a camera

**Post-production (#54)** is a 🎬 Post panel in the Director: send the recording, clean it up on the studio, listen, download. After ■ Stop, the Director offers it.
- **Measurements came first.** Take 2 has a noise floor of -80 to -85 dBFS, no hum, and a loudness range of 4.5 LU. Only the pops and the clipping needed treatment.
- **The standard chain follows from that:** de-plosive and a 75 Hz high-pass always; noise reduction only above a -60 dBFS floor; leveling only above 10 LU; then -14 LUFS. Each decision carries its reason into the panel and the report.
- **The cut is found from the speech band.** On take 2 it matches the hand-picked cut.
- **A listening check** of the six worst pops comes with every result.
- **The browser run found three real bugs, all fixed:** a missing results folder, an EPIPE crash, and a save race.

**The camera (#55)** is based on a survey of Recordly (AGPL, so ideas and constants only) and of our own motion.
- **The survey found a real bug.** Every screenshot pull-out and pan jumped, because `transform-origin` snapped while only the transform animated. The camera now scales about the corner. Measured: the largest single-frame move is 10 px of 205 px.
- **Diagrams frame each focused step** through the SVG viewBox, so the text stays sharp. 7 of 20 steps on videos 1 and 3 frame at 1.3–1.5×; three-column flows stay wide.
- **Ken Burns** drifts held screenshots and code, and pauses while zoomed.
- **The cursor** presses when it clicks.
- **Skipped on purpose:** motion blur (cost at 4K in Ecamm) and springs (a refinement).

A 34-second demo of the camera went to the operator by Taildrop (`camera-demo-frames.jpg`).

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
