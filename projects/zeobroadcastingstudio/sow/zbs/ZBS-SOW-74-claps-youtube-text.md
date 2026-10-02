---
sow: zbs
n: 74
rev: 1
created: 2026-10-01
updated: 2026-10-01
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Video 2 recorded and posted; clap markers for the cut (studio PR #65, merged); title, description and tags with every finished video (PR #66)"
requested_by: "operator 2026-10-01 (chat): 'after finishing, i pause … move out of the camera to hit the stop record button … i can applaud to make a loud noise to set the markers'; 'where do we download the episode notes, title, etc?'"
authority: "ZBS charter rev 3 §4; the operator's requests above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-73-stage-shot.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm (#66)"
branch: zbs/youtube-text-2026-10-01
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-74/
last_host: Mac-mini
last_head_sow_repo: ce3ec243
last_head_work_repo: 31862d7
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "#66 needs the operator's merge; then one studio restart for #65 and #66 together, between takes"
next_three_acts: ["after #66 merges: R-41 on main, one restart (full env, video 2 reloaded)", "a 15 s test clip with real claps to confirm the thresholds", "the other Agent Concepts episodes' descriptionExtra checked against their current cards"]
ledger:
  - claim: "Clap markers and a tighter automatic cut (0.4 s before, 1 s after)"
    state: SHIPPED
    commit: b38da00
    gate: "unit tests (synthetic claps, tonal effect, crack inside speech) + 0 false claps on two real takes + R-41 at the head and on main"
    check: "200/200; not yet checked on a real clap"
  - claim: "YouTube text beside every finished video; video 2's sources corrected; the file made for the video already posted"
    state: SHIPPED
    commit: 31862d7
    gate: "youtubeText test + R-41 at the PR head"
    check: "201/201; #66 open"
---

**Created:** 2026-10-01 · **Last-updated:** 2026-10-01 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-74: claps and the YouTube text

**Video 2 was recorded and posted.** The automatic cut was already clean: the take starts as the host speaks and ends with them still in place. The score came out in E, from dorian at 128 bpm for the hook down to major at 100 bpm.

**Clap markers (#65, merged).** The cut is now detected from claps. The first detector fired 157 times on two real takes without claps: hard consonants and the studio's own sound effects. Requiring that a clap be isolated from speech, loud and noise-like brought that to 0 (`clap-tuning-notes.txt`). The cut without claps is also tighter: 0.4 s before the first speech and 1 s after the last. A real clap has not been tested yet.

**YouTube text (#66).** The description generator timed its chapters from the raw cue log, minutes off after the pause cuts. Video 2's source list was stale: it lacked the Chroma study, still listed memory.yml, and mentioned a removed card. The post step now writes the title, the description (with the edit's chapters), the tags and the captions instructions beside the video, and the Post panel offers a download. Video 2's file was produced from its post report (`video2-youtube.txt`).

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
