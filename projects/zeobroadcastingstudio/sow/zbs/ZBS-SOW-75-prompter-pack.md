---
sow: zbs
n: 75
rev: 1
created: 2026-10-01
updated: 2026-10-01
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: SHIPPED
lifecycle: HANDOVER
title: "The prompter never goes blank (PR #67); the episode pack and thumbnail in the Post panel (PR #68); studio deployed at 92a9c3e"
requested_by: "operator 2026-10-01 (chat): 'in 7 out of 20, the prompter has no text, in \"leave it out\"'; 'how or where do i download the final thumbnail … there should be a way in the UI to download the final version, ideally together as a pack with everything required to have the episode live'; 'we had to switch claude logins … continue where you left'"
authority: "ZBS charter rev 3 §4; the operator's requests above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-74-claps-youtube-text.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm"
branch: main
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-75/
last_host: Mac-mini
last_head_sow_repo: 6a99ec39
last_head_work_repo: 92a9c3e
issue_first: true
standdown_cause: DOD-MET
standdown_ground: "all requested work merged, verified on main and deployed; awaiting the operator's next request"
next_three_acts: ["a 15 s test clip with real claps to confirm the clap thresholds", "the other Agent Concepts episodes' descriptionExtra checked against their current cards", "ITAM agent-loop class callouts for the YouTube re-record"]
ledger:
  - claim: "Prompter: the latest spoken line stays until a newer one; no blank or caption-only steps in any episode"
    state: SHIPPED
    commit: a73572b
    gate: "script tests + a scan of every step of every episode + the prompter page stepped through + R-41"
    check: "0 and 0 (checks.txt); 201/201 at the PR head"
  - claim: "Episode pack (video, thumbnail, YouTube text, captions, chapters, checklist) and the thumbnail in the Post panel"
    state: SHIPPED
    commit: 92a9c3e
    gate: "pack tests incl. a zip round-trip + video 2's real 3 GB pack verified with unzip -t + panel screenshot + R-41"
    check: "204/204 at the PR head and on main"
  - claim: "Studio deployed at 92a9c3e (#65–#68), between takes"
    state: SHIPPED
    commit: 92a9c3e
    gate: "nothing recording, no jobs; full restart env; pages 200; pack and thumbnail routes 200; video 2 back on the operator's card"
    check: "checks.txt"
---

**Created:** 2026-10-01 · **Last-updated:** 2026-10-01 · **Status:** `SHIPPED` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-75: the prompter and the episode pack

**The prompter (#67).** "Leave it out", card 7 of 20, is a comparison whose reveals have no lines of their own. The prompter counted its notes as said at the first press of →, so it went blank. The latest spoken line now stays until a newer spoken line replaces it. A scan of all episodes finds no blank steps and no caption-only steps; before the fix it found 7 more blank steps in other episodes.

**The episode pack (#68).** Each finished video in the Post panel now shows its thumbnail. One download zips everything YouTube Studio needs: the video, the thumbnail, the title, description and tags (made fresh), the captions, the chapters, and a checklist in Studio's order that names anything missing. Video 2's real pack is 3 GB, built in 7.6 s, and passes `unzip -t`.

**Deploy.** This session continues the previous one after a change of Claude login. The studio was deployed at 92a9c3e between takes, with the full restart environment, and video 2 was put back on the operator's card.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
