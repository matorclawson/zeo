---
sow: zbs
n: 57
rev: 1
created: 2026-09-30
updated: 2026-09-30
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Background music on the fly: each chapter's own quiet chiptune from ducktyper's generator, and a MUSIC box in the Director (studio PR #45); R-41 after #44"
requested_by: "operator 2026-09-30 (chat): 'this music on/off button what is it supposed to do? … in the ducktyper repo, we have our own chiptune … in the background but just very quiet and … last as long as the video … generated … on the fly … less dull but without becoming distracting'"
authority: "ZBS charter rev 3 §4; the operator's direction above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-56-topbar-stream-record.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm (#45); the live tailnet studio on 4397 runs 98d1070 (restarted; not recording)"
branch: zbs/chiptune-bed-2026-09-30
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-57/
last_host: Mac-mini
last_head_sow_repo: 4a920429
last_head_work_repo: 98d1070
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR #45 needs the operator's merge; the sound (mood, level) is the operator's judgment"
next_three_acts: ["the operator listens and sets the mood and level; ZBS adjusts bed.generate.mood / showGain", "after #45 merges: R-41 on main", "the host's read of video 1; then videos 2 to 6 (dialogue v2)"]
ledger:
  - claim: R-41 after #44 merged
    state: FINDING
    commit: "zeobroadcastingstudio@7fd4475"
    gate: "make verify"
    check: "exit 0, 132/132; posted on #44"
  - claim: ducktyper's chiptune vendored byte for byte
    state: SHIPPED
    commit: 98d1070
    gate: "VENDOR.lock hash test"
    check: "24 files at ducktyper 1c4e17db (exported from 663fa548; GitHub main 79641102 has no changes to these paths); ducktyper untouched"
  - claim: Chapter pieces made on the fly, played by /audio, shown in the Director
    state: SHIPPED
    commit: 98d1070
    gate: "tests + end-to-end on a test studio + make verify (R-41) + smoke start + live deploy"
    check: "video 1: 5 pieces in 9–11 s; ch1→ch2→ch3, pickup restarts ch2; MUSIC box truthful; exit 0 in 63 s, 136/136"
  - claim: The music sounds right under the voice
    state: OPEN
    gate: "operator"
    check: "not judged by ZBS"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-57: background music on the fly

## 1. What the Music button did

It toggled a looping bed at -26 dB, played by the `/audio` page into the Rodecaster. The file was a **placeholder synth pad**, and the Director gave no sign of whether anything was audible.

## 2. The change (studio PR #45)

**The generator.** ducktyper's `@sa/chiptune` is vendored byte for byte, with a lock file and a hash test; ducktyper itself was not changed.

**One piece per chapter,** seeded by episode and chapter. A single piece for the whole video would take minutes (17 min took 4 min), while chapter pieces are ready in about 10 s. This also helps the edit: a pickup from a chapter card restarts that chapter's piece, so cuts land on a musical boundary.

**The Director's MUSIC box** says whether music is audible, and turns amber with "open /audio" when no armed page reports.

**Defaults:** music is on for pre-recorded episodes and off for live shows.

**A bug caught before shipping:** the server bundle crashed at start once yaml was bundled. The smoke start caught it, because `make verify` doesn't start the server.

## 3. Open

The operator judges the sound, meaning the mood (`deadpan` by default) and the level. Listening links for video 1's pieces were given in chat.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
