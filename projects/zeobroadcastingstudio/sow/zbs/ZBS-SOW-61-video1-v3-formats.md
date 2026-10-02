---
sow: zbs
n: 61
rev: 1
created: 2026-09-30
updated: 2026-09-30
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Video 1 v3 (answer first, sourced) and more formats: shots through Ecamm (full, close, side, stage), emphasis lines, floating cards (studio PR #49); R-41 after #47 and #48"
requested_by: "operator 2026-09-30 (chat): 'yes, we need to record a new version … i don't need to be a tiny bubble in a little corner, we can have floating cards and transparencies … more formats … the same camera, i don't know if with ecamm you can digitally punch and do close ups … prs merged'"
authority: "ZBS charter rev 3 §4; the operator's direction above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-60-take-1-postmortem-music.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm (#49); the live studio on 4397 runs 7622e59 (restarted, not recording) with video 1 v3 loaded"
branch: zbs/formats-2026-09-30
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-61/
last_host: Mac-mini
last_head_sow_repo: 80aa7721
last_head_work_repo: 7622e59
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "the operator creates the Ecamm scenes Studio Close and Studio Side and confirms Zoom & Pan per scene; reads v3; #49 needs the operator's merge"
next_three_acts: ["on the set: confirm the shot scenes glide (Live Motion) and the host's framing for side; adjust", "a camera window instead of the circle on the remaining full-width cards (needs the real framing)", "after #49 merges: R-41 on main"]
ledger:
  - claim: R-41 after #47 and #48 merged
    state: FINDING
    commit: "zeobroadcastingstudio@363d1f4"
    gate: "make verify"
    check: "exit 0, 137/137; posted on #47 and #48"
  - claim: Ecamm can punch in digitally with the same camera
    state: FINDING
    commit: "zeobroadcastingstudio@7622e59"
    gate: "Ecamm's support pages (Camera Effects; Live Motion)"
    check: "Zoom & Pan on camera sources; Live Motion animates crop and digital pan and zoom between scenes (default since 4.4); per-scene saving not stated outright; the remote API has no zoom"
  - claim: Video 1 answers its question first, sourced
    state: SHIPPED
    commit: 7622e59
    gate: "sources file + content:lint + content:market + renders"
    check: "brief scope fixed (long-term memory no longer excluded); new objective and beat 'remember' with 3 new evidence entries; 20 cards, 11:35 planned; lint 0 findings; market 0"
  - claim: Shots, emphasis and floating cards
    state: SHIPPED
    commit: 7622e59
    gate: "bridge tests + renders over a stand-in frame + make verify (R-41) + smoke start"
    check: "exit 0 in 65 s, 139/139"
  - claim: The shot scenes on the set
    state: OPEN
    gate: "operator creates Studio Close and Studio Side"
    check: "not observed"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-61: video 1 v3, and more formats

**The script.** The research (`sources/MEMORY-SOURCES.md`, by a subagent of this session, checked by ZBS) supports this model:
- the model is stateless;
- the conversation (short-term, trimmed or summarized), working state, and long-term memory outside any one conversation.

It also rules three phrasings out, and the script avoids them. The brief no longer excludes long-term memory. Card 3 answers the title question first, and Mantle is cut from about 8 minutes to about 3.

**The formats:**
- **Shots:** full, close, side and stage, switched through Ecamm scenes of the same camera.
- **Emphasis lines.**
- **Floating cards** for diagrams.

**The renders** (`renders/`) are over a stand-in frame, not the real camera. The full-width transcript, table and code cards still use the circle; a camera window instead needs the real framing.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
