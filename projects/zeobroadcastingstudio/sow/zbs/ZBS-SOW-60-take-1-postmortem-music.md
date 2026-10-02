---
sow: zbs
n: 60
rev: 1
created: 2026-09-30
updated: 2026-09-30
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Video 1 take 1: postmortem (the question was not answered; 45% of the take was Mantle configuration; one shot throughout) and quieter, softened music (studio PR #48)"
requested_by: "operator 2026-09-30 (chat): 'first episode recorded, it was 17:56min … I am not sure that we answer at all the question … it feels we spoke about something different, but what was that? … it gets boring that it is only really one scene or camera … how we can emphasize things … feel like a powerpoint presentation or a webinar … the chiptune music is too loud and sometimes annoying'"
authority: "ZBS charter rev 3 §4; the operator's direction above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-59-prompter.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm (#48); the live studio on 4397 serves pages from a local, unpushed merge of #47 and #48 (3890f6f); no server change"
branch: zbs/music-softer-2026-09-30
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-60/
last_host: Mac-mini
last_head_sow_repo: 7808dd56
last_head_work_repo: 647fde0
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "the operator decides: re-record video 1 with a restructured script, or publish take 1 retitled; and which cameras give a second angle"
next_three_acts: ["on the operator's decision: restructure video 1 (answer first, Mantle cut to about 2.5 min, sourced general claims) or retitle take 1", "shot grammar (two cameras via Ecamm setInput) and emphasis cards", "after #47 and #48 merge: R-41 on main"]
ledger:
  - claim: What take 1 answered
    state: FINDING
    commit: "zeobroadcastingstudio@cd33a36"
    gate: "the spoken script (video 1 as rewritten in #43) + per-card timings from data/studio.db"
    check: "one card (57 s) on how agents remember, redefining memory as 'that list'; about 15 min on who may write state values; Mantle part 488 s = 45% of 17:56"
  - claim: Quieter, softened music
    state: SHIPPED
    commit: 647fde0
    gate: "browser check + make verify (R-41)"
    check: "-27 dB with a 2 kHz low-pass, peak -45 dBFS leaving /audio; exit 0 in 52 s, 137/137"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-60: take 1, and what it taught

The postmortem is `POSTMORTEM-video-1-take-1.md`, and the timings are `take-1-timings.txt`.

**What went wrong.** The video promised "how agents remember" and answered it in one card, by redefining memory as a short list of named values. It then spent about 15 minutes on who may write those values, and 45% of the take was Rasa Mantle configuration. With one camera shot throughout and no emphasis, it read as a webinar.

**The proposal.** Answer the question first, with three places memory lives, as sourced claims. Then the writer rule as "where it breaks", and Mantle cut to about 2.5 minutes. Add a two-camera shot grammar through Ecamm, and emphasis cards. The target is 10–11 minutes. The operator decides between re-recording and retitling.

**The music** is 9 dB quieter and softened (studio PR #48). It is live, from a local, unpushed merge with #47.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
