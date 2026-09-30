---
sow: zbs
n: 63
rev: 1
created: 2026-09-30
updated: 2026-09-30
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Post-production for recorded episodes: a de-plosive that finds each pop, -14 LUFS, an animated end card appended (studio PRs #51 merged, #52 open); video 1 take 2 processed; R-41 after #50/#51"
requested_by: "operator 2026-09-30 (chat): 'we need to post process the audio, at some point i have plosives, i guess it is because i increased the db in the rodecaster to 60 instead of keeping it at 55, we need to smooth that out somehow, also, we need to add an outro animation with a call to action that we append to the video at the end'"
authority: "ZBS charter rev 3 §4; the operator's request above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-62-take-2-publish.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm (#52)"
branch: zbs/deplosive-2026-09-30
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-63/
last_host: Mac-mini
last_head_sow_repo: 81ed6326
last_head_work_repo: b548198
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "the operator listens to the result and the pop clip, uploads to YouTube and gives the video id; #52 needs the operator's merge; the studio redeploy of main (upload route) waits for the operator's go-ahead"
next_three_acts: ["with the video id: make publish (chapters with trim=1.0, description, playlist) and the thumbnail", "redeploy the studio from main after #52 (the upload route and /outro go live)", "videos 2 to 6: the v3 treatment, recorded at mic gain 55"]
ledger:
  - claim: R-41 after #50 and #51 merged
    state: FINDING
    commit: "zeobroadcastingstudio@282d0e8"
    gate: "make verify"
    check: "exit 0, 151/151; posted on #50 and #51"
  - claim: Post-production pipeline, end card, upload route
    state: SHIPPED
    commit: 929a488
    gate: "tests (upload/list/Range over real HTTP) + make verify at the PR head (R-41)"
    check: "exit 0, 149/149; merged as #51"
  - claim: "De-plosive by hand (replaces #51's adynamicequalizer), end=, clipping counted on decoded samples"
    state: SHIPPED
    commit: b548198
    gate: "measurement on the real take 2 + synthetic-voice tests + make verify at the PR head (R-41)"
    check: "pop windows median 13.8 dB down (min 8.6), voice 0.00 dB; 433 clipped samples to 0; exit 0, 155/155; #52 open"
  - claim: Video 1 take 2 processed
    state: FINDING
    commit: "zeobroadcastingstudio@b548198"
    gate: "scripts/post/post.mjs report + frames of the ending"
    check: "trim 1.0, end 907.3; -19.0 → -14.2 LUFS, true peak +3.8 → -1.3 dBFS; 173 pops; 15:21 with the end card; sent to the operator's iMac by Taildrop"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-63: post-production, and take 2 cleaned

**The ask.** Take 2 was recorded at mic gain 60 instead of 55 and has plosives. The operator also wants an animated outro with a call to action, appended to the video.

**The end card** (`/outro/<id>`, `scripts/post/outro.mjs`) is filmed frame by frame by seeking its CSS animations, 15 s at 4K. It shows the next question ("How do AI agents manage context?"), "Subscribe for one agent idea at a time" and "Try Rasa Mantle yourself", with framed spaces for YouTube's end-screen elements (Watch next, Subscribe). Frame: `end-card-frame.jpg`, from the first render; the design is the same in the final one.

**The de-plosive.** The ffmpeg filter shipped in #51 failed on the real recording (`deplosive-comparison.txt`). In adaptive mode it left the three loudest pops untouched, and those are the only moments that clipped. With a fixed threshold it took pops down only 1–4 dB.

The replacement (#52) works the way an editor would by hand: find each pop (a burst below 120 Hz, far above the voice's own low end and above the speech band), then subtract the low band for just that moment. On take 2:
- Pop windows came down a median 13.8 dB (at least 8.6).
- The loudest pop went from 0.0 to -5.6 dBFS, and clipped samples went from 433 to 0.
- The voice everywhere else is sample-identical.

**Two findings from the real file:**
- The old clipping check reported "no clipping". Ecamm's AAC decodes clipped tops with overshoots, so only 2 samples sit at the peak (+3.8 dBFS). Clipping is now counted on the decoded samples.
- Take 2 ended with 7.7 s of silence and a fade before the end card, so `end=` now trims the tail (`take-2-ending-frames.jpg`).

**Result:** 15:21 including the end card, -14.2 LUFS, true peak -1.3 dBFS. The per-pop list is in `take-2-post-report.json`. The file and a before/after clip of the six worst pops went to the operator's iMac by Taildrop.

**Two blocks, and the route around them:**
- The recording lives on the iMac, and ZBS has no access there. It moved over Taildrop instead: 1.7 GB in about 8 s on the direct connection.
- Deploying the unmerged upload route to the live studio was refused by the session's permission classifier. The studio stays at 7622e59 until the operator says to redeploy main.

**Advice kept for the next take:** go back to mic gain 55. The de-plosive removes a clipped pop's bass, but the flattened wave top can't be restored.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
