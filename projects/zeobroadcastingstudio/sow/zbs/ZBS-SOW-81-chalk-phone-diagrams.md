---
sow: zbs
n: 81
rev: 1
created: 2026-10-02
updated: 2026-10-02
retrospective: true
implemented: ["#76 2026-10-01T18:05Z–21:01Z (merged 082ef49)", "ducktyper-visuals#14 head df2dd65 committed 2026-10-01T17:55Z (unmerged)"]
documented: 2026-10-02
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
title: "Retrospective: Prof Rod diagrams on the chalkboard; every node kind legible on a phone, by shape, color and icon (studio PR #76, vendoring ducktyper-visuals df2dd65)"
requested_by: "operator 2026-10-01 (chat, quoted in #76): 'they don't work so well on small resolutions … for prof rod … they should look like hand drawn with chalk … see on the profrod-site'. This record: council ruling #735 comment 5958383562, item 2"
authority: "ZBS charter rev 3 §4; the operator's request above; elders' merge bridge R-41; council ruling #735 comment 5958383562 items 2 and 3"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-80-diagrams-via-library.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private; the library change is ducktyper-visuals#14 (SOW-79)
work_worktree: "not recorded; R-41 ran in the clean worktree r41-38 and a clean library clone"
branch: zbs/diagrams-chalk-phone-2026-10-01
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-81/
last_host: Mac-mini
last_head_sow_repo: 32d3171f
last_head_work_repo: 082ef49
issue_first: true
standdown_cause: DOD-MET
standdown_ground: "merged and deployed; it rests on the unmerged library head df2dd65 (ruling 3)"
next_three_acts: ["re-vendor after dtv#14 merges and compare hashes to df2dd65", "look at a diagram on a real phone, not only a 390 px browser", "none further in this scope"]
ledger:
  - claim: "Each kind is a shape, a theme color and a large icon; stronger silhouettes and larger lettering; profrod-board draws profrod-site's chalkboard and chalk strokes; Prof Rod cards use it"
    state: SHIPPED
    commit: 082ef49
    gate: "studio R-41 at 450d69c incl. check-vendor; library R-41 at df2dd65; a test that model, store, tool, rule and person differ in color in every theme; images incl. 390 px width"
    check: "r41-studio-450d69c.txt: 25 files match df2dd65, pass 203, fail 0, exit 0; r41-ducktyper-visuals-df2dd65.txt: pass 33, 636 screenshots, 0 issues"
  - claim: "Deployed in 082ef49 (with #72–#75)"
    state: SHIPPED
    commit: 082ef49
    gate: "live checkout's reflog"
    check: "2026-10-01 22:37"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `SHIPPED` · **Lifecycle:** CLOSEOUT-RECORD · **Retrospective** · All times UTC

# ZBS-SOW-81 (retrospective): chalkboard and phone-legible diagrams

**Retrospective record.** Implemented 2026-10-01, 17:55–21:01. Documented 2026-10-02 under the council ruling (#735 5958383562, item 2).

**Scope.** In the library (dtv#14 at df2dd65):
- each kind gets its own color in every theme, plus a large icon inside the box;
- silhouettes are stronger;
- lettering is larger;
- a `chalk` board copies profrod-site's `chalkboard-v1.js`.

In the studio (#76), Prof Rod's diagram cards use `profrod-board`, and Rasa keeps its own theme.

**Commits.** #76 → `082ef49` (head 450d69c). It vendors ducktyper-visuals `df2dd65`, which is unmerged.

**Evidence.** `ZBS-SOW-81/`:
- chalk diagrams for Prof Rod and phone-legible diagrams for Rasa;
- a view at 390 px width;
- the library catalog on the board;
- the profrod-site reference;
- R-41 for both repos.

**Validation.** Studio R-41: exit 0, 203/203, with check-vendor at df2dd65. Library R-41: 33/33, with 0 review issues. Legibility on a phone was judged from a 390 px browser render, not from a phone.

**Deployment.** Live in `082ef49` at 22:37 on 2026-10-01, and still running in `3dc329a`. That deploy exposed the chalkboard-thumbnail failure fixed in SOW-77 (#77).

**Remaining defects.**
- The studio depends on the unmerged library head `df2dd65` (ruling 3, SOW-79).
- No check on a real phone has been run.

**Channel audit:** projected on #735 with the index (ZBS-SOW-INDEX-76-86).
