---
sow: zbs
n: 56
rev: 1
created: 2026-09-30
updated: 2026-09-30
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "A top bar the host can read: labelled boxes, red only for recording or live, a tally frame; pause; stream and record by episode (studio PR #44); R-41 after #42 and #43"
requested_by: "operator 2026-09-30 (chat): 'how do i know if i am recording or not? … how do i pause? how do i stop? … a red counter … what is that even? … an orange counter … the whole top bar is super confusing'; 'a red thin frame around the browser window of the director' while recording; 'office hours and the itam courses are live streams, the agent concepts is pre-recorded … we must support both formats, stream and record'"
authority: "ZBS charter rev 3 §4; the operator's direction above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-55-record-and-dialogue.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm (#44); the live tailnet studio on 4397 runs c60a08e (restarted; not recording at the time)"
branch: zbs/topbar-clarity-2026-09-30
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-56/
last_host: Mac-mini
last_head_sow_repo: 0a826501
last_head_work_repo: c60a08e
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR #44 needs the operator's merge; a real record, pause, stop on the set is the operator's"
next_three_acts: ["the operator records, pauses and stops once on the set; confirm Ecamm's pause-button wording matches (Resume while paused)", "after #44 merges: R-41 on main", "after the host's read of video 1: fix flagged sentences; then videos 2 to 6"]
ledger:
  - claim: R-41 after #42 and #43 merged
    state: FINDING
    commit: "zeobroadcastingstudio@406fcbc"
    gate: "make verify"
    check: "exit 0, 128/128; posted on #42 and #43"
  - claim: Top bar, tally frame, pause, stream and record by episode
    state: SHIPPED
    commit: c60a08e
    gate: "fake-Ecamm tests + every state rendered against a fake Ecamm + make verify (R-41)"
    check: "pause/resume and go-live/end one click each, refused in the wrong mode, stop never ends a broadcast; red frame while recording or live, amber while paused, none otherwise; exit 0 in 51 s, 132/132"
  - claim: A real pause on the set
    state: OPEN
    gate: "operator"
    check: "not yet observed; the pause-button wording is taken from Bitfocus Companion"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-56: a top bar the host can read

## 1. What confused

**The red counter** was the Director's show clock. It started by itself on the first card and had no reset. It looked like recording but wasn't.

**The orange counter** was the time on the current card against its plan.

**Recording state:** only a small REC button showed it, with no pause.

## 2. The change (studio PR #44)

**Labelled boxes:** RECORDING or LIVE STREAM, THIS CARD, SINCE CARD 1 (with ↺), and CIRCLE CAM.

**Red and the frame:**
- Red appears only when the camera records or streams.
- A thin red frame runs round the window while recording or live. It is amber and dashed while paused, and absent otherwise; this is the operator's design.

**The controls follow the episode:**
- **A scheduled start** means a live stream: Go live and End stream, each asking first.
- **Otherwise** pre-recorded: Record, Pause/Resume, and Stop (asks first).
- **Safety:** the server refuses to go live for a pre-recorded episode.
- **Mode mismatches** say which mode to switch Ecamm to.

**Also:**
- A new recording restarts the since-card-1 clock.
- The dry-run sheet was regenerated now that #42 and #43 are merged.

## 3. Deployment

The live studio restarted on `c60a08e`. Ecamm was in Record mode and not recording at the time; the host's session was archived, and video 1 stays loaded.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
