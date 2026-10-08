---
sow: zbs
n: 76
rev: 1
created: 2026-10-02
updated: 2026-10-02
retrospective: true
implemented: ["#69 2026-10-01T02:51Z–11:13Z (merged 685e795)", "#70 2026-10-01T11:28Z–12:12Z (merged cb8b33c)", "#71 2026-10-01T12:15Z–12:50Z (merged dbc6d59)"]
documented: 2026-10-02
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
title: "Retrospective: the ITAM Chapter 6 class (studio PR #69), the MCP class Part 1 (PR #70), diagram nodes that say what they are (PR #71)"
requested_by: "operator 2026-09-30/10-01 (chat, quoted in the PRs): 'we have tomorrow our itam course …'; 'prepare the next class, it will be about MCP …'; 'our diagrams they all look the same, always little rectangles …'. This record: council ruling #735 comment 5958383562, item 2"
authority: "ZBS charter rev 3 §4; the operator's requests above; elders' merge bridge R-41; council ruling #735 comment 5958383562 item 2 (retrospective records)"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-75-prompter-pack.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "not recorded; R-41 ran in the clean worktree r41-38"
branch: "zbs/itam-class-2026-10-01 (#69); zbs/mcp-class-2026-10-01 (#70); zbs/node-kinds-2026-10-01 (#71)"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-76/
last_host: Mac-mini
last_head_sow_repo: 32d3171f
last_head_work_repo: dbc6d59
issue_first: true
standdown_cause: DOD-MET
standdown_ground: "all three PRs merged by the operator and deployed on 2026-10-01; documented retrospectively on 2026-10-02"
next_three_acts: ["MCP class Parts 2–4, after ruling 9's prerequisites", "run both Chapter 6 notebooks on Colab itself", "record the operator's approval of class sheets in the SOW when given"]
ledger:
  - claim: "ITAM Chapter 6 class (51 cards, 66 planned minutes); the Director records a Zoom class in Ecamm's Record mode"
    state: SHIPPED
    commit: 685e795
    gate: "R-41 make verify at e79e516 and on main 685e795; both solution notebooks run locally; every card and step filmed"
    check: "exit 0, 204/204 (PR #69 comments); make-verify-pr69-e79e516-tail.txt shows exit 0 without a test count; both notebooks HOLDOUT_RESULT PASSED"
  - claim: "MCP class (Chapter 14) Part 1, 10 cards"
    state: SHIPPED
    commit: cb8b33c
    gate: "R-41 at 31cb659 and on main cb8b33c; Part 1 frames"
    check: "exit 0, 204/204 (PR #70 comments); mcp-part1-frames-01/02.jpg"
  - claim: "Diagram node kinds (llm, prompt, code, tool, db, log, server, client, user, gate) in both skins"
    state: SHIPPED
    commit: dbc6d59
    gate: "R-41 at ae90c95 and on main dbc6d59; both skins side by side"
    check: "exit 0, 206/206 (PR #71 comments); diagram-node-kinds-both-skins.png"
  - claim: "Deployed: 685e795 11:21, cb8b33c 12:14, dbc6d59 14:36 (2026-10-01)"
    state: SHIPPED
    commit: dbc6d59
    gate: "live checkout's reflog; PR #69–#71 deploy comments"
    check: "#71 deployed after the live class, Ecamm not recording"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `SHIPPED` · **Lifecycle:** CLOSEOUT-RECORD · **Retrospective** · All times UTC

# ZBS-SOW-76 (retrospective): the ITAM class, MCP Part 1, node kinds

**Retrospective record.** The work was implemented and merged on 2026-10-01. It was documented on 2026-10-02 under the council ruling (#735 5958383562, item 2). No new work is claimed here.

**Scope.** #69 is the Chapter 6 class (Embeddings) at the Agent Concepts level, with its class sheet. It also adds the Director's "LIVE ON ZOOM" Record mode and stat cards that keep their authored precision. #70 is Part 1 of the MCP class, "What does every tool cost?". #71 gives each diagram node a shape by its kind, and makes the MCP opening ready for YouTube.

**Commits.** #69 → `685e795` (head e79e516) · #70 → `cb8b33c` (head 31cb659) · #71 → `dbc6d59` (head ae90c95).

**Evidence.** `ZBS-SOW-76/`:
- the class sheet;
- eight Chapter 6 frame sheets and two MCP Part 1 frame sheets;
- the node-kinds image;
- both notebook runs;
- the #69 `make verify` tail.

**Validation.** R-41 exited 0 at each PR head and on main: 204/204, 204/204 and 206/206. The counts come from the PR comments; the folder holds only #69's tail, which shows no count. Both solution notebooks were run locally on Python 3.14.3, not on Colab. Content lint found 0 findings, as the PR states. Every card and reveal step was filmed on the test studio.

**Deployment.** The studio went from `92a9c3e` to `685e795` at 11:21 and to `cb8b33c` at 12:14. It reached `dbc6d59` at 14:36, after the 13:00 live class.

**Remaining defects.**
- The class sheet is "DRAFT until the operator approves it by eye". That approval is not recorded.
- The notebooks have not been run on Colab.
- The live class reached cards 1–22 of 51, as #73's take log shows.
- MCP Parts 2–4 are not built.
- #70's and #71's R-41 results exist only as PR comments.

**Channel audit:** projected on #735 with the index (ZBS-SOW-INDEX-76-86).
