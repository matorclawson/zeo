---
sow: zbs
n: 62
rev: 1
created: 2026-09-30
updated: 2026-09-30
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Video 1 take 2 recorded (one clean pass, about 14:48); publishing a recorded episode: section chapters, t=0 at Record, the latest complete take (studio PR #50); R-41 after #49"
requested_by: "operator 2026-09-30 (chat): 'we did this and recorded it, so now, should we do a new thumbnail? what next?'"
authority: "ZBS charter rev 3 §4; the operator's question above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-61-video1-v3-formats.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm (#50)"
branch: zbs/publish-recorded-2026-09-30
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-62/
last_host: Mac-mini
last_head_sow_repo: 9b9ca9be
last_head_work_repo: b7f0545
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "the operator edits (trim), uploads and gives the video id; decides the thumbnail A/B; #50 needs the operator's merge"
next_three_acts: ["with the video id and trim: make publish (chapters, description, playlist) and the thumbnail", "videos 2 to 6: the v3 treatment (answer first, sourced; product part about 3 min; shots and emphasis), planned at the host's measured pace", "the camera window instead of the circle on the full-width cards, framed from Studio Side"]
ledger:
  - claim: R-41 after #49 merged
    state: FINDING
    commit: "zeobroadcastingstudio@ee518d4"
    gate: "make verify"
    check: "exit 0, 139/139; posted on #49"
  - claim: Take 2 of video 1
    state: FINDING
    commit: "zeobroadcastingstudio@7622e59"
    gate: "the take's cue log (data/studio.db)"
    check: "one clean pass, 20 cards, no pickups; about 14:48 against 11:35 planned (+28%); Mantle cards 401 s against 280"
  - claim: Publishing a recorded episode
    state: SHIPPED
    commit: b7f0545
    gate: "tests + a run on a copy of the live database + make verify (R-41)"
    check: "picks the take of 04:31; six section chapters; exit 0 in 56 s, 141/141"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-62: take 2, and publishing it

**The take** (`take-2-timings.txt`): one clean pass, about 14:48 against 11:35 planned, and 3 minutes shorter than take 1. The Mantle part still ran over: 401 s against 280.

**Publishing.** `make publish` was built for live shows. For a recorded video it would have skipped the section cards (the chapter questions), lacked a start time, and picked a rehearsal. Studio PR #50 fixes all three; the chapters are in `chapters.txt`.

A note for anyone reading the live database: recent writes sit in `studio.db-wal`. A copy of `studio.db` alone is stale; copy the `-wal` and `-shm` files too.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
