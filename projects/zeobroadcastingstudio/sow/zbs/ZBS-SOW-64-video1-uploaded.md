---
sow: zbs
n: 64
rev: 1
created: 2026-09-30
updated: 2026-09-30
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Video 1 uploaded (97V21YjOcEQ, private while processing): description with chapters and thumbnail A sent to the operator; video id on the episode (studio PR #53); R-41 after #52"
requested_by: "operator 2026-09-30 (chat): 'perfect, this is the video link https://youtu.be/97V21YjOcEQ, i'll set it to private while it uploads and everything'"
authority: "ZBS charter rev 3 §4; the operator's message above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-63-post-production.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm (#53)"
branch: zbs/video1-id-2026-09-30
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-64/
last_host: Mac-mini
last_head_sow_repo: d88091d4
last_head_work_repo: edd4874
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "no YouTube OAuth client or tokens on the studio machine, so the operator pastes the description, sets the thumbnail, end screen and playlist, and chooses when to go public; #53 needs the operator's merge"
next_three_acts: ["YouTube credentials on the studio machine (a Desktop OAuth client in .env, then make yt-auth channel=rasahq), so publish and thumbnail run from here next time", "publish: take t=0 from the recording's creation_time rather than the ● Record click (about 1.6 s apart on take 2)", "videos 2 to 6: the v3 treatment, recorded at mic gain 55, then the same post-production"]
ledger:
  - claim: R-41 after #52 merged
    state: FINDING
    commit: "zeobroadcastingstudio@dba7cb5"
    gate: "make verify"
    check: "exit 0, 155/155; posted on #52"
  - claim: Description with chapters for video 1
    state: FINDING
    commit: "zeobroadcastingstudio@dba7cb5"
    gate: "yt.mjs describe (touches nothing) + frames of the final video at the first chapter"
    check: "t=0 = creation_time 04:47:19Z + trim 1.0; chapters 0:35 2:22 6:06 7:18 12:27; the section card is on screen at 0:35"
  - claim: Video id on the episode
    state: SHIPPED
    commit: edd4874
    gate: "make verify at the PR head (R-41)"
    check: "exit 0, 155/155; #53 open"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-64: video 1 on YouTube

The operator uploaded the post-produced take 2 as `97V21YjOcEQ`, private while it processes.

**Publishing had to be by hand.** The studio machine has no YouTube OAuth client and no tokens, so `make publish` can't write to the channel. `yt.mjs describe`, which touches nothing, produced the text (`youtube-description.txt`). It went to the operator by Taildrop with the three variants of thumbnail A (4K JPEGs, 0.7–0.9 MB).

**Chapter anchor** (`chapter-anchor.txt`): the recording's creation_time is 04:47:19Z, about 1.6 s after the logged ● Record click. Anchoring on the click would put every chapter about 2 s late, cutting into each section's opening. The file's time plus trim 1.0 puts the first chapter at 0:35, and the video shows the section card there.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
