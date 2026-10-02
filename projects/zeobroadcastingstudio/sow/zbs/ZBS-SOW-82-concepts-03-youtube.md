---
sow: zbs
n: 82
rev: 1
created: 2026-10-02
updated: 2026-10-02
retrospective: true
implemented: ["#78 2026-10-01T23:01Z–23:28Z (merged 6a6f185)"]
documented: 2026-10-02
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: CLOSEOUT-RECORD
title: "Retrospective: Agent Concepts 3 (agent skills) restructured for YouTube (studio PR #78); the published video lacks its first three words, a corrected render awaits review"
requested_by: "operator 2026-10-01 (chat, quoted in #78): 'we will record the next video in the agent concepts for rasa, prepare everything and make sure that the script is optimized for youtube and that our visuals use our latest improvements'. This record: council ruling #735 comment 5958383562, item 2"
authority: "ZBS charter rev 3 §4; the operator's request above; elders' merge bridge R-41; council ruling #735 comment 5958383562 items 2 and 6"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-81-chalk-phone-diagrams.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "not recorded; R-41 ran in the clean worktree r41-38"
branch: zbs/concepts-03-youtube-2026-10-01
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-82/
last_host: Mac-mini
last_head_sow_repo: 32d3171f
last_head_work_repo: 6a6f185
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "the script shipped; the published video is defective and its corrected render awaits the operator's review of every automatic boundary (rulings 6; #735 5959891794 item 3)"
next_three_acts: ["after the operator approves: upload the corrected render as unlisted", "after approval of that upload: make it public, update controlled links, unlist (not delete) the defective upload", "record the old and new video IDs and their supersession"]
ledger:
  - claim: "concepts-03 restructured: hook on camera, five question chapters each closed on camera, a five-check recap; spoken track rewritten to the voice rules"
    state: SHIPPED
    commit: 6a6f185
    gate: "R-41 at fd05f01; every card at every reveal step rendered, incl. phone width; content:lint and content:market; evidence-bound self-review"
    check: "r41-fd05f01.txt: pass 203, fail 0, exit 0; voice lint 24 → 100 (PR body); self-review kind self: audience 10/10, voice 8/10, visual 10/10"
  - claim: "The recorded episode, published"
    state: HELD
    commit: "not applicable (post output)"
    gate: "the corrected render reviewed by the operator, then the unlisted replacement"
    check: "published without 'A customer says'; corrected render cut at 1.1 s, opens 'A customer says hello…' (#735 5958965008); not uploaded"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `HELD` · **Lifecycle:** CLOSEOUT-RECORD · **Retrospective** · All times UTC

# ZBS-SOW-82 (retrospective): Agent Concepts 3 for YouTube

**Retrospective record.** Implemented and merged on 2026-10-01 at 23:28. The operator recorded the episode on 10-02. Documented 2026-10-02 under the council ruling (#735 5958383562, item 2).

**Scope.** concepts-03, "What Are Agent Skills?", is brought to video 2's shape:
- 28 cards, about 10 minutes of speech;
- a 62-word hook on camera;
- five question chapters, each closed on camera;
- a Rasa Mantle walkthrough that pays off the hook;
- a recap rewritten as a five-check list.

Its brief is unchanged.

**Commits.** #78 → `6a6f185` (head fd05f01).

**Evidence.** `ZBS-SOW-82/`: two contact sheets with every card, the episode at phone width, the self-review JSON, and R-41.

**Validation.** R-41 exited 0, with 203/203 tests. Every card rendered at every reveal step with no page errors. The voice lint went from 24 to 100, and `content:market` is clean. The review is a **self**-review by the authoring session, not an independent one. Its open items were the operator's read-aloud and a timed rehearsal; neither is recorded.

**Deployment.** Live in `c3d7fe0` at 00:08 on 10-02. The take was recorded later on 10-02 and published on YouTube; the upload time isn't recorded here.

**Remaining defects.**
- **The published video lacks its first three words, "A customer says".** The automatic cut started at 2.2 s, 0.7 s into the speech. The cause is post, not this script; it was fixed in #87 (SOW-86).
- A corrected render, cut at 1.1 s, is with the operator for review. It has not been uploaded.
- Its 72 internal shortened pauses still need review (#735 5959891794, item 3).

**Channel audit:** projected on #735 with the index (ZBS-SOW-INDEX-76-86).
