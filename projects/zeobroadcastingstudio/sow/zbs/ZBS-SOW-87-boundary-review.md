---
sow: zbs
n: 87
rev: 1
created: 2026-10-02
updated: 2026-10-02
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "Agent Concepts 3 repair (corrected render, every boundary for review), the second copy of five evidence originals, and a boundary review before every upload (studio PR, open)"
requested_by: "operator 2026-10-02 (chat): 'we cut the beginning … we don't want to leave something out'; council ruling #735 5958383562 items 1, 6 and 7; council ruling #735 5959891794 items 2 and 3"
authority: "ZBS charter rev 3 §4; council rulings #735 5958383562 and 5959891794 (binding until the organisation is seated); elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-86-post-whole-screen.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm"
branch: zbs/boundary-review-2026-10-02
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-87/
last_host: Mac-mini
last_head_sow_repo: 1223776e
last_head_work_repo: b268e3b
issue_first: true
standdown_cause: AWAITING-OPERATOR
standdown_ground: "the operator reviews the 75 AC3 boundaries and merges the boundary-review PR and assets#1; ZEO-LEDGER acknowledgement of 32d3171f pending"
done_when: "the operator has marked all 75 AC3 boundaries, any flagged pause is kept in a re-render, the corrected AC3 is uploaded unlisted, and the boundary-review PR is merged and deployed in an agreed window"
restaufwand: 3
next_three_acts: ["AC3: apply the operator's boundary verdicts (re-render keeping any flagged pause), then the unlisted upload", "deploy the boundary review in an agreed window", "the engine/content split PRs, prepared in isolation"]
ledger:
  - claim: "Agent Concepts 3 re-rendered from the original take with the corrected cut; published file and upload untouched"
    state: SHIPPED
    commit: 3dc329a
    gate: "cut 1.1 → 1090.6 s; recognizer's first words 'A customer says hello'; audio/video 1049.840/1049.838 s"
    check: "ac3-corrected-render.log, ac3-corrected-render.sha256, ac3-original-recording.sha256"
  - claim: "Every automatic boundary of the corrected AC3 in one review reel (start, 72 joins, punch-in, end)"
    state: PROGRESS
    commit: "n/a (review media on the studio and in the evidence store)"
    gate: "the operator's verdict per boundary"
    check: "ac3-boundary-reel-index.txt"
  - claim: "Second copy of the five originals in zeobroadcastingstudio-assets, recovered from the remote with matching sha256"
    state: SHIPPED
    commit: "assets 1db9d59 (PR #1)"
    gate: "fresh clone of the pushed branch in a separate temp folder; shasum -c"
    check: "all five OK (735 progress comment 5960092981)"
  - claim: "Boundary review before upload: three separate findings, review of every join, upload gate, kept pauses"
    state: PROGRESS
    commit: b268e3b
    gate: "R-41; tests incl. the AC3 opening's measured levels; the card driven in a browser (74 rows, playback before then after, a mark counted and cleared)"
    check: "r41-b268e3b.txt: 222 + 2, exit 0; post-cut-boundaries.jpg"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-87: repairing Agent Concepts 3, and reviewing every cut before upload

**Agent Concepts 3 (ruling 6).**
- **The render:** re-rendered at 18:3x on 10-02 from the original take (sha256 recorded) with the corrected cut (#87), into the evidence store. The published file and its YouTube upload are untouched.
- **The review:** every automatic boundary is in one review reel (18:34), with an index: the opening, the 72 shortened pauses, the punch-in and the ending. Each shows the original with about 3 s of context, then the corrected join. It's with the operator now.
- **Next:** any join the operator flags keeps its source interval in a re-render; then the unlisted upload.

**The second copy (ruling 2 of 5959891794).** The five originals over 1 MB are in `zeobroadcastingstudio-assets/archive/zbs-records/`, with a manifest, and were recovered from the remote with matching sha256 (PR #1).

**Boundary review (ruling 3 of 5959891794).** Studio branch `zbs/boundary-review-2026-10-02` @ `b268e3b`:
- **Three separate findings** for every boundary: words, level and timing. An unreliable recognizer is "inconclusive", never a pass.
- **The review:** Post plays each boundary as recorded, then as cut, and takes a mark.
- **The gate:** the upload refuses until every boundary is marked fine.
- **Re-renders:** a flagged pause is kept as recorded.
- **The proposal:** `docs/post/BOUNDARY-VALIDATION.md`, for the council; not in force.

**Remaining.**
- The operator's verdicts on the 75 AC3 boundaries.
- The PR merge and its deployment in an agreed window.
- ZEO-LEDGER's acknowledgement of `32d3171f`.
- Recording readiness: unverified (Ecamm unavailable at the last deploy).
- Punch-ins are not separate review items in Post. They sit at joins, which are reviewed; AC3's punch-in is in the reel.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
