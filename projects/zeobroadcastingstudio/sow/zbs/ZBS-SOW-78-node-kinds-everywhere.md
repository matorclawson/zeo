---
sow: zbs
n: 78
rev: 1
created: 2026-10-02
updated: 2026-10-02
retrospective: true
implemented: ["#74 2026-10-01T15:30Z–16:56Z (merged 825c7cc)"]
documented: 2026-10-02
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
title: "Retrospective: diagrams in every episode say what each box is, 134 more nodes typed by hand, edge labels at their arrows (studio PR #74)"
requested_by: "operator 2026-10-01 (chat, quoted in #74): 'what about improving the diagrams?'. This record: council ruling #735 comment 5958383562, item 2"
authority: "ZBS charter rev 3 §4; the operator's request above; elders' merge bridge R-41; council ruling #735 comment 5958383562 item 2 (retrospective records)"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-77-class-post-production.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "not recorded; R-41 ran in the clean worktree r41-38"
branch: zbs/diagram-kinds-everywhere-2026-10-01
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-78/
last_host: Mac-mini
last_head_sow_repo: 32d3171f
last_head_work_repo: 825c7cc
issue_first: true
standdown_cause: DOD-MET
standdown_ground: "merged and deployed; the kinds are data that the shared library now draws (SOW-80, SOW-81)"
next_three_acts: ["inspect the earlier reveal steps, not only the last", "type the nodes of new episodes as they are written", "keep claims and states untyped"]
ledger:
  - claim: "134 concrete nodes given a kind by hand after reviewing 411 untyped labels; generators carry the kinds; edge labels no longer pushed below their arrows"
    state: SHIPPED
    commit: 825c7cc
    gate: "R-41 at 91ee96d; before/after of the last reveal step of 32 diagrams, both skins; the reviewed list"
    check: "r41-91ee96d.txt: pass 207, fail 0, exit 0; node-kinds-reviewed.json (124 distinct labels)"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `SHIPPED` · **Lifecycle:** CLOSEOUT-RECORD · **Retrospective** · All times UTC

# ZBS-SOW-78 (retrospective): node kinds everywhere

**Retrospective record.** Implemented and merged on 2026-10-01 at 16:56. Documented 2026-10-02 under the council ruling (#735 5958383562, item 2).

**Scope.** After #71, only 28 of 439 diagram nodes had a kind. #74 reviewed the 411 untyped labels by hand and typed the 134 concrete ones. Claims and states stay plain rectangles. The two class generators carry the kinds, so a rerun keeps them. Nodes now reserve room for a status stamp only when they show one, so short edges keep their labels at the arrow.

**Commits.** #74 → `825c7cc` (head 91ee96d).

**Evidence.** `ZBS-SOW-78/`: before and after images for both skins, `node-kinds-reviewed.json`, and the R-41 record.

**Validation.** R-41 at 91ee96d: exit 0, 207/207. The reviewed list holds 124 distinct labels; #74 reports 134 typed nodes, and a label can repeat. Only the final reveal step of each diagram was checked. An R-41 on main after the merge is not recorded.

**Deployment.** Live in `082ef49` at 22:37 on 2026-10-01, together with #72, #73, #75 and #76. By then the shapes were drawn by the shared library (#75 and #76). The kinds are data that the library reads.

**Remaining defects.**
- The earlier reveal steps were not inspected.
- The 32 before/after diagrams show the studio's drawing before #75. Their look changed again in SOW-80 and SOW-81.

**Channel audit:** projected on #735 with the index (ZBS-SOW-INDEX-76-86).
