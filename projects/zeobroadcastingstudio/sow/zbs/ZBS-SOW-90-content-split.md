---
sow: zbs
n: 90
rev: 1
created: 2026-10-06
updated: 2026-10-06
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "Engine and content split (studio #97, assets #2, open); deploy of #88–#94 at c7fbf07; untested labels (#95) and the countdown proving the opening (#96), open"
requested_by: "operator 2026-10-06 (chat): 'separate the engine from the content … each of them can grow independently and be managed by different actors'; 'we should deploy now'; 'we can show proposal or untested'; 'i don't understand why we need two real trials'; 'ok, go and do it'"
authority: "ZBS charter rev 3 §4; council rulings #735 5958383562, 5959891794 and 5964642889; the operator's decisions on the adviser's note 6024005995 (recorded on #735 6025133132); elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-89-itam-mcp-jev.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: "rodriveracom/zeobroadcastingstudio; rodriveracom/zeobroadcastingstudio-assets"   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-split, /Volumes/ZeoWork/tmp/zbs/assets-zbs"
branch: "zbs/engine-content-split-2026-10-06; zbs/content-split-2026-10-06"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-90/
last_host: Mac-mini
last_head_sow_repo: 319fbfe7
last_head_work_repo: 3016f05
read_735_through: 6025133132
issue_first: true
standdown_cause: AWAITING-OPERATOR
standdown_ground: "#95, #96, #97 and assets #1, #2 await the operator's merge; going live with the split is a maintenance-window act"
done_when: "#95 and #96 merged and carried into the content branch; #97 and assets #2 merged together (assets with a merge commit); the split taken live in an agreed window with the deployment manifest written"
restaufwand: 3
next_three_acts: ["carry #95's content change into assets #2 and re-pin, if #95 merges first", "take the split live in an agreed window (docs/content/SPLIT.md, Going live)", "move the authoring generators to the content repository (phase 2)"]
ledger:
  - claim: "Deployed c7fbf07 (#88, #89, #92, #93, #94 together) in the operator's window; return to service reported"
    state: SHIPPED
    commit: c7fbf07
    gate: "R-41 on the candidate (224 + 2); pages 200; browser check; rollback kept"
    check: "#735 6025133132"
  - claim: "Every untested idea in Thursday's class says so on the card (operator adopted the adviser's answer 3)"
    state: PROGRESS
    commit: 826a814
    gate: "R-41; lint; cards rendered"
    check: "r41-826a814-labels.txt"
  - claim: "The countdown proves the opening: one GO, silence through the countdown to the cut, speech after GO; else a listen"
    state: PROGRESS
    commit: fa1984f
    gate: "R-41 (227 + 2); six-case rule test; GO marks from a studio database; end to end on a real clip"
    check: "r41-fa1984f-go-marker.txt"
  - claim: "Content moved to zeobroadcastingstudio-assets with history (filter-repo from c7fbf07, 93 commits, 1,196 files byte-identical), per-show layout, contract v1, ENGINE.lock / CONTENT.lock pair"
    state: PROGRESS
    commit: "assets a25fa05 + ENGINE.lock; engine 3016f05"
    gate: "blob-by-blob check; engine R-41 in a fresh clone with content only from CONTENT.lock; the content repo's make check against the pinned engine; a full build comparison against main"
    check: "r41-3016f05-fresh-clone.txt (227 + 2, exit 0); content-check-against-3016f05.txt; build-comparison.txt; filter-repo-paths.txt"
---

**Created:** 2026-10-06 · **Last-updated:** 2026-10-06 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER · All times UTC · **#735 read through comment 6025133132**

# ZBS-SOW-90: the engine and the content, split

**The split.**
- **What moved:** the content now lives in `rodriveracom/zeobroadcastingstudio-assets` (assets #2):
  - one folder per show: `shows/profrod/` and `shows/rasa/`, with Agent Concepts as a format of Rasa;
  - `editorial/`.
- **History and identity:** it moved with its history through `git filter-repo` on a disposable clone, the source
  commit and mapping recorded in `MIGRATION.md`. Every file is byte-identical.
- **How the engine reads it** (studio #97): the 1,196 files are untracked, and `make content` links them back to the
  same paths from the content's machine-readable contract (v1).
- **Safety:** the link step refuses a real folder, a missing target, a dirty pinned checkout, and the live checkout
  without `--live`.
- **Pins:** `CONTENT.lock` and `ENGINE.lock` are a tested pair. `deploy-manifest.mjs` records what's deployed.
- **Left in the engine,** classified in `MIGRATION.md`: schemas and validators, brand tokens (code), fonts, vendored
  libraries, and the authoring generators.

**Evidence.**
- **The engine's R-41** in a fresh clone, with content only from `CONTENT.lock`: 227 + 2, exit 0.
- **The content repo's own check** against the pinned engine: exit 0.
- **A build comparison against main:**
  - Manifests, lessons and media are identical.
  - On-air pages are identical apart from Astro's island id.
  - 304 static preview pages list the same stylesheets in another order: at most 5/255 brightness on up to 185 of
    921,600 pixels in the pages compared. **Not identical, and reported as such.**

**Also in this period.**
- **Deployed `c7fbf07`** in the operator's window (#735 6025133132).
- **#95:** "proposal, untested" on the cards.
- **#96:** the countdown proves the opening, with one trial plus a check on every recording, as the operator decided.

**Remaining.**
- **Merges:** #95, #96, #97, assets #1 and #2.
- **Ordering:** #95 changes content that the split moved. If it merges first, its change has to be carried into
  assets #2 and re-pinned.
- **Going live** with the split, in a window.
- **Phase 2:** moving the authoring generators to the content repository.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
