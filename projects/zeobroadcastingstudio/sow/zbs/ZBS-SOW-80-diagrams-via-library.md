---
sow: zbs
n: 80
rev: 1
created: 2026-10-02
updated: 2026-10-02
retrospective: true
implemented: ["#75 2026-10-01T17:16Z–17:31Z (merged 545db92)"]
documented: 2026-10-02
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
title: "Retrospective: studio diagram cards draw through the shared library, vendored at ducktyper-visuals 4c8b689; the studio's own diagram code removed (studio PR #75)"
requested_by: "operator 2026-10-01 (chat, quoted in #75): 'we should not be hard-coding things here'. This record: council ruling #735 comment 5958383562, item 2"
authority: "ZBS charter rev 3 §4; the operator's request above; elders' merge bridge R-41; council ruling #735 comment 5958383562 items 2 and 3"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-79-diagram-primitive.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "not recorded; R-41 ran in the clean worktree r41-38"
branch: zbs/diagrams-from-library-2026-10-01
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-80/
last_host: Mac-mini
last_head_sow_repo: 32d3171f
last_head_work_repo: 545db92
issue_first: true
standdown_cause: DOD-MET
standdown_ground: "merged; superseded on the live studio by #76's vendor (df2dd65) before any deploy of 545db92"
next_three_acts: ["re-vendor the merged library commit once dtv#14 merges (SOW-79)", "check-vendor against that commit", "none further in this scope"]
ledger:
  - claim: "Vendored ducktyper-visuals at 4c8b689; overlay/Diagram.tsx is a thin host; lib/node-shapes.ts, lib/diagram-layout.ts, diagramFrame and about 115 lines of diagram CSS removed"
    state: SHIPPED
    commit: 545db92
    gate: "R-41 at b869c75 incl. check-vendor; library R-41 at 4c8b689; every diagram card of every built episode converted and validated against the library schema; before/after of 32 diagrams, both skins"
    check: "r41-studio-b869c75.txt: check-vendor 25 files match 4c8b689, pass 203, fail 0, exit 0; r41-ducktyper-visuals-4c8b689.txt: pass 32, 636 screenshots, 0 issues"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `SHIPPED` · **Lifecycle:** CLOSEOUT-RECORD · **Retrospective** · All times UTC

# ZBS-SOW-80 (retrospective): studio diagrams via the shared library

**Retrospective record.** Implemented and merged on 2026-10-01 at 17:31. Documented 2026-10-02 under the council ruling (#735 5958383562, item 2).

**Scope.** The studio's diagram cards now draw through ducktyper-visuals' `Diagram`. `lib/diagram-visual.ts` converts a card into a library visual. The card keeps its chrome and gives the drawing its own frame, 1600 wide, so the 4:3 stage board isn't letterboxed. The studio's own shape, layout and diagram CSS are gone; their tests moved to the library.

**Commits.** #75 → `545db92` (head b869c75). It vendors ducktyper-visuals `4c8b689`, the unmerged dtv#14.

**Evidence.** `ZBS-SOW-80/`: before and after images (the last step of 32 diagrams, both skins), plus R-41 for both repos.

**Validation.** Studio R-41 at b869c75: exit 0, 203/203, and check-vendor matched 25 files. Library R-41 at 4c8b689: 32/32, with 0 review issues. Every diagram card in every built episode passed the library schema unchanged. Two differences are known and visible: the dot travels once per step, and Prof Rod's "deep" boxes use ink.

**Deployment.** `545db92` was never deployed on its own. The live studio went from `dbc6d59` to `082ef49` at 22:37 on 10-01, by which point #76 had re-vendored the library at `df2dd65`.

**Remaining defects.**
- #75 was merged before its dependency, dtv#14, though the PR asked for dtv#14 first. That began the unmerged-dependency exception, now at `df2dd65` (ruling 3, SOW-79).

**Channel audit:** projected on #735 with the index (ZBS-SOW-INDEX-76-86).
