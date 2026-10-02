---
sow: zbs
n: 86
rev: 1
created: 2026-10-02
updated: 2026-10-02
retrospective: true
implemented: ["#85 2026-10-02T06:53Z–07:16Z, merged 17:14Z (5e624b3)", "#86 2026-10-02T07:13Z (a0a6e02, OPEN, superseded)", "#87 = #86 re-applied on main 2026-10-02T17:27Z, merged 17:41Z (3dc329a)"]
documented: 2026-10-02
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: CLOSEOUT-RECORD
title: "Retrospective: Post takes the whole screen, with a library of every episode and one studio menu (studio PR #85); the automatic cut keeps fast and soft opening words (PR #87, replacing #86); deployed at 3dc329a"
requested_by: "operator 2026-10-02 (chat, quoted in #85 and #86): 'the whole post panel should be redone … it should just use the whole screen … no direct way to access the thumbnail'; 'in the last episode, we cut the beginning, thus, there are 1 or 2 words that are missing'. This record: council ruling #735 comment 5958383562, item 2"
authority: "ZBS charter rev 3 §4; the operator's requests above; elders' merge bridge R-41; council ruling #735 comment 5958383562 items 2 and 7; #735 comment 5959891794 item 3"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-85-presenter-iris.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "not recorded; R-41 ran in the clean worktree r41-38"
branch: "zbs/post-studio-2026-10-02 (#85); zbs/cut-never-inside-speech-2-2026-10-02 (#87)"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-86/
last_host: Mac-mini
last_head_sow_repo: 32d3171f
last_head_work_repo: 3dc329a
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "deployed in the operator-approved window; the edge check that shipped in #87 gives false alarms and its replacement is owed (#735 5959891794 item 3)"
next_three_acts: ["replace the word-based edge check: separate transcription, audio-level and timing findings, 'inconclusive' where the recognizer is unreliable", "a review surface for internal joins as well as the first and last 5 s", "close #86 as superseded"]
ledger:
  - claim: "Post on the whole screen: a library of every episode in post; each episode's video, sound, captions and chapters (click to seek), thumbnail, YouTube, pack, files and takes; one studio menu on every page; a warning when the cut may have gone into a word"
    state: SHIPPED
    commit: 5e624b3
    gate: "R-41 at fe4f2e3 and at a62661b; browser walk-through on the test studio at desktop, laptop and phone sizes"
    check: "r41-fe4f2e3.txt: pass 215 + pass 2, fail 0, exit 0; a62661b exit 0 (PR comment, no count); eight screenshots, chapter click 2:29 → 150 s"
  - claim: "Automatic cut: dips up to 150 ms don't break speech; edges reach out up to 1 s to soft words; a word-based edge check in the report"
    state: SHIPPED
    commit: 3dc329a
    gate: "R-41 at 46f63ee; new tests, two of which fail on the old code; AC3 cut 2.2 s → 1.1 s, context engineering 0.70 s → 0.35 s"
    check: "218/218 + 2, exit 0 (PR #87 comment); no file in the folder"
  - claim: "Deployed 3dc329a (#85 + #87) in the operator-approved window"
    state: SHIPPED
    commit: 3dc329a
    gate: "running version and env preserved; R-41 on 3dc329a; rollback dist.prev-192517 + 8f0b15c; after: Director, Post, booth, prompter, overlay 200; Post lists both episodes; corrected AC3 render"
    check: "running since 18:25:28 (19:25 London), about 10 s interruption (#735 5958965008); Ecamm unreachable; no ready-to-record claim"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `HELD` · **Lifecycle:** CLOSEOUT-RECORD · **Retrospective** · All times UTC

# ZBS-SOW-86 (retrospective): Post on the whole screen, the studio menu, the cut fix

**Retrospective record.** Written 2026-10-02 from 06:53 to 07:16, merged 17:14–17:41 and deployed at 18:25. Documented the same day under the council ruling (#735 5958383562, item 2).

**Scope.**
- **#85** turns Post into a full-screen library of every episode in post. It adds a Director · Post · Thumbnails menu to every page; before, the booth couldn't be reached from any menu.
- **#86/#87** fix the Agent Concepts 3 incident, where the cut dropped "A customer says". #87 is #86 re-applied on top of #85, with no code change.

**Commits.** #85 → `5e624b3` (heads fe4f2e3 and a62661b) · #87 → `3dc329a` (head 46f63ee). #86 (a0a6e02) is still open.

**Evidence.** `ZBS-SOW-86/`: eight screenshots of Post, the Director and the booth, plus R-41 at fe4f2e3. The folder was committed before #86 existed, so it holds nothing for #86 or #87, nor for a62661b.

**Validation.** R-41 exited 0 at fe4f2e3 (215 + 2), at a62661b, at 46f63ee (218 + 2) and on main 3dc329a (218/218). The walk-through had no failed requests.

**Deployment.** Running `3dc329a` since 18:25:28 on 10-02 (19:25 London), in an operator-approved window (ruling 7), with rollback ready. The council's status applies: "Web service restored; Ecamm unavailable; recording readiness unverified".

**Remaining defects.**
- **The word check gives false alarms at the start edge.** The recognizer stamps its first word at 0.00 s. Post's "may cut into a word" warning can't be trusted until the check is replaced.
- "No word is ever cut" isn't established; the council asked for a verifiable claim.
- The internal joins haven't been reviewed (72 in AC3).
- #86 should be closed.

**Channel audit:** projected on #735 with the index (ZBS-SOW-INDEX-76-86).
