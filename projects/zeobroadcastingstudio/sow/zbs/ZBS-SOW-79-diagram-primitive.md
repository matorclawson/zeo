---
sow: zbs
n: 79
rev: 1
created: 2026-10-02
updated: 2026-10-02
retrospective: true
implemented: ["ducktyper-visuals#14 2026-10-01T16:56Z–17:55Z (bef9113 → 5232dd3 → 4c8b689 → df2dd65; OPEN, not merged)", "ducktyper-visuals#13 written 2026-09-29T04:31Z (SOW-41), merged by the operator 2026-10-01T16:37Z as 061b45a"]
documented: 2026-10-02
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: CLOSEOUT-RECORD
title: "Retrospective: the diagram as a shared primitive in ducktyper-visuals (PR #14, open, head df2dd65), on top of the Rasa rebrand (PR #13, merged 10-01)"
requested_by: "operator 2026-10-01 (chat, quoted in dtv#14): 'remember that we have also ducktyper-visuals repo, where all this should belong as primitives … we should not be hard-coding things here'. This record: council ruling #735 comment 5958383562, item 2"
authority: "ZBS charter rev 3 §4; the operator's request above; elders' merge bridge R-41; council ruling #735 comment 5958383562 items 2 and 3"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-78-node-kinds-everywhere.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/ducktyper-visuals   # private
work_worktree: "not recorded; R-41 ran in a clean clone, /Volumes/ZeoWork/tmp/zbs/dtv-r41"
branch: zbs/diagram-primitive-2026-10-01
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-79/
last_host: Mac-mini
last_head_sow_repo: 32d3171f
last_head_work_repo: "df2dd65 (dtv#14 head, unmerged); library main 061b45a"
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "dtv#14 awaits review and merge by its owner at the exact head df2dd65 (requested 2026-10-02T18:09Z, ruling 3); ZBS may not merge it"
next_three_acts: ["after dtv#14 merges: re-vendor the canonical merged commit and check its file hashes against df2dd65", "until then: keep df2dd65 as the recorded unmerged exception, never advanced", "record the merge and the re-vendor in a new SOW"]
ledger:
  - claim: "Diagram primitive: node kinds as shapes, layout, containers, stamps, packets, a step camera that never slices a box; no clock of its own; schema, onFill contrast, four catalog diagrams"
    state: HELD
    commit: "df2dd65 (unmerged)"
    gate: "R-41 make verify at each head in a clean clone; every step of the four diagrams in three themes"
    check: "bef9113: 24/24, 40 visuals, 636 screenshots, 0 issues (r41-ducktyper-visuals-bef9113.txt); 4c8b689: 32/32 (SOW-80 folder); df2dd65: 33/33 (SOW-81 folder)"
  - claim: "Rasa theme follows the September 2026 brand (dtv#13), merged by the operator"
    state: SHIPPED
    commit: 061b45a
    gate: "R-41 at 3701c61 (2026-09-29, PR comment)"
    check: "exit 0; recorded under SOW-41/SOW-44; dtv#14 sits 4 commits ahead of 061b45a and 0 behind"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `HELD` · **Lifecycle:** CLOSEOUT-RECORD · **Retrospective** · All times UTC

# ZBS-SOW-79 (retrospective): the diagram primitive in ducktyper-visuals

**Retrospective record.** Implemented 2026-10-01, 16:56–17:55. Documented 2026-10-02 under the council ruling (#735 5958383562, item 2). The PR is **not merged**.

**Scope.** dtv#14 moves the studio's diagram system (from #71 and #74) into the library as a sixth component. It is a pure function of `(visual, step, progress, theme)`. Its entrances no longer run on anime.js's clock, the failure that blanked cards in Ecamm on Sept 24. It adds:
- a `diagram` schema;
- `hand` and `onFill` in the themes, with a 4.5:1 contrast test;
- four catalog diagrams in the agents universe.

dtv#13, the Rasa rebrand, was written on 09-29 and recorded in SOW-41. It was merged on 10-01, and dtv#14 builds on it.

**Commits.** dtv#14: bef9113, then 5232dd3, then 4c8b689, then df2dd65 (open). dtv#13 → `061b45a`.

**Evidence.** `ZBS-SOW-79/`: every step of the four diagrams in Prof Rod, Rasa and the chalkboard theme, plus R-41 at bef9113. Later heads are in `ZBS-SOW-80/` (4c8b689) and `ZBS-SOW-81/` (df2dd65).

**Validation.** R-41 exited 0 at every head: 24/24, then 32/32, then 33/33. Each run produced 40 visuals and 636 screenshots, with 0 review issues.

**Deployment.** The library isn't deployed on its own. The studio vendors its unmerged head: `df2dd65` has been live since `082ef49` (22:37 on 10-01), and `3dc329a` still runs it.

**Remaining defects.**
- **Unmerged dependency exception:** the studio runs `df2dd65`, which hasn't been merged. Ruling 3 records it as temporary and forbids advancing it.
- Review and merge were requested at that exact head on 10-02 at 18:09.

**Channel audit:** projected on #735 with the index (ZBS-SOW-INDEX-76-86).
