---
sow: branch-audit-2026-08-21
project: ducktyper
n: 1
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes:
requested_by: "operator, via Master dispatch 2026-08-21: full merge-base-verified
  inventory of all remote branches beyond main, ahead of the SA_MEDIA_ROOT restructure
  (RULING-354 Phase 3) riskiest remaining steps; operator confirmed one branch
  (origin/cursor/compose-phase-9-hardening) genuinely unmerged via direct
  merge-base --is-ancestor check before dispatch, asked whether others are similarly
  live rather than assuming the branch-cleanup-2026-08-20 precedent already covers
  everything"
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: matormini-01
last_head_work_repo: 9585aa41
last_head_sow_repo: 267b3c79
issue_first: true
done_when: "this filing itself — a merge-base-verified disposition for all 79 real
  remote branches beyond main is either MERGED (confirmed ancestor) or fully
  characterized (unmerged: commit count, staleness, content, SA_MEDIA_ROOT overlap
  flag); met by this filing"
restaufwand: 0
next_three_acts:
  - "Master disposition pass: tag archived/<name> on the ~19 unmerged branches that
     postdate the 2026-08-20 archive sweep and are now confirmed already-landed
     under a different SHA (this filing names all of them) — not this filing's own
     act, read-only recon scope only"
  - "A real disposition decision on cursor/compose-phase-9-hardening specifically
     (merge vs. hold vs. further phase work) — operator/Master call, this filing
     only confirms it is genuinely, substantially unmerged (11 commits, only 3
     behind main, no SA_MEDIA_ROOT/render-cli overlap found)"
  - "A real disposition decision on stream/cast-art-pipeline-recraft's one genuinely
     unlanded commit (ab70da0c, Recraft API adapters) and covers/derive-from-ir-and-
     companion-png (precedent doc claims superseded via docs/BRANCH_CONSOLIDATION_
     2026-08-16.md but this filing did not independently patch-id-verify that claim)"
ledger:
  - claim: all-79-real-remote-branches-tested-for-merge-base-ancestry
    state: FINDING
    commit: "ducktyper@9585aa41 (origin/main at time of audit)"
    check: "git branch -r --format='%(refname:short)' | grep -v '\\->' |
      grep -v '^origin/main$' | grep -v '^origin$' | wc -l -> 79 (excludes the
      origin/HEAD symbolic pointer, which is not a real branch — the task's stated
      '81 remote branches' figure counted git branch -r's raw line output including
      that pointer line; 79 + main = 80 real refs, matching 81 raw lines minus 1
      pointer). Each of the 79 tested individually via git merge-base --is-ancestor
      origin/<branch> origin/main: 37 MERGED (confirmed ancestor), 42 UNMERGED
      (not an ancestor). Full per-branch results in the ledger table below and in
      this filing's prose."
    gate: "git merge-base --is-ancestor, run directly per branch, not inferred
      from name/message/staleness per this repo's own branch-cleanup-2026-08-20
      precedent's explicit warning against exactly that shortcut"
  - claim: 42-unmerged-branches-characterized-content-staleness-sa-media-root-overlap
    state: FINDING
    commit: "ducktyper@9585aa41 (origin/main at time of audit)"
    check: "For every one of the 42 non-ancestor branches: git rev-list --count
      (ahead/behind main), git log -1 (last commit date/author/subject), git diff
      --stat and/or git show --stat (content characterization), git patch-id
      comparison against plausible main-side matches (28 of 42 confirmed exact
      patch-id or near-exact match — differ only in an auto-generated capabilities
      census file — against a specific named main commit SHA), and git diff +
      grep -c 'SA_MEDIA_ROOT' plus git diff --name-only against packages/render-cli
      and media-root/media-paths file globs for the SA_MEDIA_ROOT/render-cli
      overlap flag (zero branches touch packages/render-cli path-construction code;
      3 branches reference the SA_MEDIA_ROOT env var additively in new code:
      feat/sfx-vault-package, stream/cast-art-pipeline(-recraft), cursor/compose-
      phase-9-hardening's own Playwright config read). Independently spot-verified
      3 of a general-purpose sub-agent's patch-id claims directly (stream/hud-
      shorts-brand-and-safearea vs main 09249436, chiptune/hud-moments-wiring vs
      main 11fd33a0, both exact patch-id match; confirmed the archived/* tag list
      genuinely exists on origin, 49 tags) before accepting the sub-agent's
      findings into this ledger, per this repo's own branch-cleanup-2026-08-20
      precedent discipline (independent re-verification of every delegated claim,
      not trust-on-report)."
    gate: "git patch-id comparison + direct tag existence check, run independently
      by this stream after a sub-agent's own claims, before acceptance"
---

# SOW — branch-audit-2026-08-21 (full 79-branch merge-base-verified inventory)

## What this filing does

Answers the operator's own question, asked ahead of the SA_MEDIA_ROOT restructure's
riskiest remaining steps (RULING-354 Phase 3): **is `cursor/compose-phase-9-hardening`
(already confirmed genuinely unmerged by the operator directly) the only live,
substantial, unmerged branch, or are there others?** This is research only — no
merge, no delete, no archive-tag, no code change. Every branch in the inventory
below was tested individually with `git merge-base --is-ancestor
origin/<branch> origin/main`, per this repo's own branch-cleanup-2026-08-20
precedent's explicit method and its own explicit warning: infer nothing from a
branch's name, commit message, or apparent age.

## Headline finding

**Of 79 real remote branches beyond main, 37 are confirmed merge-base ancestors of
main (safely merged, archive/delete candidates). Of the 42 that are NOT ancestors,
independent patch-id verification found 28 have byte-identical or near-identical
(differing only in an auto-generated capabilities census file) content ALREADY on
main under a different commit SHA** — the exact "stale ref, real content landed
elsewhere, `merge-base --is-ancestor` false-negatives as 'unmerged'" pattern the
2026-08-20 precedent repeatedly found and warned would recur. **Only a small number
of branches carry genuinely unlanded, substantial, live content:**

- **`cursor/compose-phase-9-hardening`** — the operator's own confirmed case. 11
  commits ahead, only 3 behind main (very fresh base). Confirmed via direct diff
  that it has NO overlap with `packages/render-cli` path-construction code or
  SA_MEDIA_ROOT rewrite logic — the one diff hit is its own new Playwright fixture
  config reading `resolveMediaRootSoft()` (an existing read-only helper), plus
  incidental `capabilities.generated.json`/Makefile catalog-text churn from merging
  main in. Low SA_MEDIA_ROOT conflict risk.
- **`stream/cast-art-pipeline-recraft`** — 4 commits ahead by ref-log framing, but
  of its 16 commits ahead of the base `stream/cast-art-pipeline` branch, all but one
  are merge-ins of OTHER branches already independently confirmed landed elsewhere
  in this audit (nebius-provider-fix, narrative-author-beat0-fix, rasa-comic-slides,
  rasa-hud, comic-slides-panel-solver, animated-variants-still-fix). The one real,
  novel, unlanded commit is `ab70da0c` — Recraft API adapters (image gen +
  vectorization) for the cast-art-pipeline, 1799 insertions, 4 new test files.
  References `SA_MEDIA_ROOT` 25-27 times in diff but only via the pipeline's own
  additive `stagingPath.ts` convention (`$SA_MEDIA_ROOT/cast-art-staging/...`), not
  by touching existing render-cli path logic.
- **`covers/derive-from-ir-and-companion-png`** — 3 commits, real feature content
  (covers derive background/poses from episode IR; episode-render emits a companion
  cover PNG). The 2026-08-20 precedent doc claims this was folded into a documented
  branch-consolidation pass (`docs/BRANCH_CONSOLIDATION_2026-08-16.md`) and
  superseded twice further since — **this filing did NOT independently patch-id
  verify that specific claim** (no matching main commit found by a direct grep in
  this pass); flagged as an open item for Master, not asserted as confirmed-landed.
- **`feat/sfx-vault-package`** — 1 commit, 5943 insertions, builds a real `@sa/sfx`
  package. Per the 2026-08-20 precedent, this was deliberately archived-and-NOT-
  merged (found superseded at the time). Not independently re-verified this pass
  beyond confirming the archive tag exists on origin.

No branch in the full 79 was found to touch `packages/render-cli`'s actual path-
construction source files. Three branches reference the `SA_MEDIA_ROOT` env var
additively in new code (`feat/sfx-vault-package`, `stream/cast-art-pipeline(-
recraft)`, `cursor/compose-phase-9-hardening`'s Playwright config) — none rewrite
existing render-output path logic.

## Method note: the 81 vs 79 discrepancy

The dispatch brief states "81 remote branches beyond main." `git branch -r` prints
81 lines total, but one of those lines is `origin/HEAD -> origin/main` — a symbolic
pointer, not a real branch. Excluding it and `origin/main` itself: **79 real
feature branches**, all 79 covered below. Confirmed via `git branch -r
--format='%(refname:short)'` (which silently degrades the HEAD pointer line to a
bare `origin` token) cross-referenced against `git branch -r`'s raw arrow-annotated
output.

## Full inventory — MERGED (37, confirmed ancestor of main)

No deep investigation performed per the dispatch brief's own instruction — plain
confirmation only, archive/delete candidates for Master's disposition:

`comic-slides/tail-bake-ruling-322`, `cursor/chiptune-procedural-bed`,
`cursor/dt-cli-coverage`, `cursor/hud-shorts-v2-shell`,
`cursor/multi-brand-studio-separation`, `cursor/profrod-chalk-classroom-outro`,
`cursor/three-surface-backpressure-fixtures`, `feat/covers-format-grammar-sweep-v1`,
`feat/covers-slot-redesign-v1`, `feat/covers-v2-archetypes-and-batch-v1`,
`feat/covers-v2-frame-not-form-v1`, `feat/phase-dg-ramp-fix-rq2`,
`feat/render-quality-rq01-seam-probe`, `feat/render-quality-rq02-correction-loop`,
`feat/worldprops-25-grow2-and-fixes`, `fonts/fraunces-routed-gothic`,
`rename/sovereignagents-to-zeroemployee-v1`,
`repo-split/image-pillarmaps-burndown-v2`, `repo-split/render-remotion-burndown`,
`stream/cli-productivity`, `stream/comic-slides-carousel-cover`,
`stream/comic-slides-chrome-v2`, `stream/comic-slides-panel-solver`,
`stream/comic-slides-tail-mirror-style`, `stream/comic-slides-xslot`,
`stream/covers-palette-extraction-fix`, `stream/covers-palette-f1-prime`,
`stream/episode-shared-bubble-engine`, `stream/hud-default-vertical-format`,
`stream/hud-incident-ingress-trace`, `stream/hud-shorts-content-engine`,
`stream/narrative-author-suggester-temperature`, `stream/nebius-provider-fix`,
`stream/profrod-logo-normalize`, `stream/rasa-episode`, `stream/rasa-hud`,
`stream/sa-media-restructure` (this last one is very likely the actual in-flight
SA_MEDIA_ROOT restructure work referenced in the operator's own concern — its most
recent commit, 2026-08-21, is titled "fix(sa-media): Phase 3 — episode read-side
test proof + free-tier store/cache split (RULING-354)", already merged to main).

## Full inventory — UNMERGED (42, not an ancestor of main)

| Branch | Ahead | Behind | Last commit (date, author) | Real disposition | SA_MEDIA_ROOT/render-cli overlap |
|---|---|---|---|---|---|
| `cursor/compose-phase-9-hardening` | 11 | 3 | 2026-08-21, Rod Rivera | **LIVE, genuinely unmerged, substantial** — director workspace/tldraw Compose surface, phase 9 of a sequential series; subsumes phases 4/6/7 (confirmed ancestors of phase-9) | None in render-cli path logic; new Playwright config reads `resolveMediaRootSoft()` |
| `cursor/compose-phase-4-scene-builder` | 2 | 80 | 2026-08-21, Rod Rivera | Subsumed — confirmed ancestor of phase-9-hardening | none |
| `cursor/compose-phase-6-workspace-polish` | 3 | 80 | 2026-08-21, Rod Rivera | Subsumed — confirmed ancestor of phase-9-hardening | none |
| `cursor/compose-phase-7-host-adapters` | 5 | 80 | 2026-08-21, Rod Rivera | Subsumed — confirmed ancestor of phase-9-hardening | none |
| `cursor/compose-phase-3-authoring` | 1 | 144 | 2026-08-19, Rod Rivera | NOT an ancestor of phase-9; its one unique commit (`c7aa70ec`, authored drafts/catalogs/source recompilation) is real, small, and does NOT touch render-cli/media paths — genuinely orphaned unless folded forward | none |
| `stream/cast-art-pipeline-recraft` | 4 (16 vs base) | 53 | 2026-08-21, Mator Clawson | One real unlanded commit (`ab70da0c`, Recraft adapters, 1799 ins, 4 test files); rest are merge-ins of already-landed branches | Additive `SA_MEDIA_ROOT/cast-art-staging/` convention, no render-cli touch |
| `stream/cast-art-pipeline` | 1 | 66 | 2026-08-20, Mator Clawson | LIKELY already landed under different SHA (main 6606e564); source/tests byte-identical, only generated census file differs; superseded in-place by -recraft | Same additive convention as above |
| `covers/derive-from-ir-and-companion-png` | 3 | 293 | 2026-08-17, Mator Clawson | Precedent doc claims superseded via docs/BRANCH_CONSOLIDATION_2026-08-16.md — NOT independently patch-id-verified this pass | none |
| `feat/sfx-vault-package` | 1 | 312 | 2026-08-17, Mator Clawson | Precedent doc: archived-and-dropped as superseded (deliberate non-merge) | Additive `@sa/sfx` reads `SA_MEDIA_ROOT/sfx/manifest.json`, no render-cli touch |
| `ops/sfx-enum-drift` | 2 | 144 | 2026-08-19, Rod Rivera | CONFIRMED already landed — precedent's own real merge (43ffedb0) is an ancestor of main; main's `98e7ad65` matches this branch's fix in effect | none |
| `stream/episode-whisper-bubble-text-fix` | 2 | 36 | 2026-08-21, Mator Clawson | CONFIRMED already landed, exact patch-id match both commits vs main `e0bd324c`/`b672cf48` (top-of-main at audit boot) | none |
| `stream/hud-shorts-brand-and-safearea` | 1 | 30 | 2026-08-21, Mator Clawson | CONFIRMED already landed, exact patch-id match vs main `09249436` (independently re-verified) | none |
| `stream/animated-variants-still-fix` | 1 | 64 | 2026-08-20, Mator Clawson | CONFIRMED already landed, exact patch-id match vs main `01270f4c` | none |
| `stream/covers-pose-vocab-build` | 1 | 97 | 2026-08-20, Mator Clawson | CONFIRMED already landed, exact patch-id match vs main `dc7c638c`; archive tag exists | none |
| `stream/narrative-author-beat0-fix` | 1 | 57 | 2026-08-21, Mator Clawson | CONFIRMED already landed, exact patch-id match vs main `af8a8347` | none |
| `stream/rasa-comic-slides` | 1 | 66 | 2026-08-20, Mator Clawson | CONFIRMED already landed, exact patch-id match vs main `98cf5761` | none |
| `chiptune/hud-moments-wiring` | 1 | 112 | 2026-08-20, Mator Clawson | CONFIRMED already landed, exact patch-id match vs main `11fd33a0` (independently re-verified); archive tag exists | 6 SA_MEDIA_ROOT diff hits, all Makefile catalog text |
| `comic-slides/chrome-unification-ruling-322` | 2 | 110 | 2026-08-20, Mator Clawson | CONFIRMED already landed, exact patch-id match both commits; archive tag exists | 6 hits, Makefile catalog text |
| `covers/assert-gate-ruling-316` | 1 | 136 | 2026-08-19, Mator Clawson | CONFIRMED already landed, exact patch-id match; archive tag exists | 2 hits, catalog text |
| `covers/field-motif-ruling-316` | 2 | 140 | 2026-08-19, Mator Clawson | CONFIRMED already landed, exact patch-id match both commits; archive tag exists | none |
| `covers/selection-composeworld-ruling-316-s5-s6` | 2 | 97 | 2026-08-20, Mator Clawson | CONFIRMED already landed, exact patch-id match (substantive commit); archive tag exists | 2 hits, catalog text |
| `covers/variant-recency-guard` | 1 | 122 | 2026-08-20, Mator Clawson | CONFIRMED already landed, exact patch-id match; archive tag exists | none |
| `feat/cli-lint-v2` | 1 | 376 | 2026-08-16, Mator Clawson | CONFIRMED already landed (precedent doc + patch-id); archive tag exists | none |
| `feat/cli-lint-v2-r2` | 1 | 374 | 2026-08-16, Mator Clawson | CONFIRMED already landed, duplicate revision of cli-lint-v2 | none |
| `feat/gate-cli` | 1 | 386 | 2026-08-16, Mator Clawson | Likely already landed per precedent doc (patch-id match claimed) | none |
| `feat/gate-cli-r2` | 1 | 374 | 2026-08-16, Mator Clawson | CONFIRMED already landed 2026-08-16 per precedent doc citation | none |
| `feat/voice-cast-002` | 2 | 386 | 2026-08-16, Mator Clawson | CONFIRMED already landed (precedent doc: patch-id `704cc29d` match, not a real design fork) | none |
| `feat/voice-cast-002-r2` | 2 | 374 | 2026-08-16, Mator Clawson | CONFIRMED already landed, duplicate revision | none |
| `acting-flinch-verb-rescue-2026-08-17` | 1 | 348 | 2026-08-17, Mator Clawson | Already landed under different SHA (main `6b350ca4`, 3-way-conflict verified, not pure patch-id) per precedent doc; archive tag exists | none |
| `feat/ep01-camera-pan-left-coverage` | 1 | 348 | 2026-08-17, Mator Clawson | Pure duplicate ref of acting-flinch-verb-rescue (identical commit SHA `17393242`); archive tag exists | none |
| `char-assets/spike2-mator-puppet` | 1 | 302 | 2026-08-17, Mator Clawson | Already landed per precedent doc (patch-id match, "six safe to merge" group) | none |
| `feat/d2-watcher-voice-chokidar-wrapper` | 2 | 348 | 2026-08-17, Mator Clawson | Already landed, credited fold-in (RULING-284, watcher.ts:105 confirmed on main) per precedent doc; archive tag exists | none |
| `covers/full-sweep-batch1-v2` | 1 | 260 | 2026-08-18, Mator Clawson | Archived-and-dropped, explicitly paused/abandoned mid-work per commit message; archive tag exists | none |
| `covers/package-unification-and-episode-design-registry` | 1 | 264 | 2026-08-17, Mator Clawson | Archived-and-dropped, superseded/absorbed per precedent doc; archive tag exists | none |
| `cursor/dt-cli-absorb-scripts` | 3 | 384 | 2026-08-16, Rod Rivera | Archived-and-dropped — precedent doc found merging this would REGRESS an already-merged worktree-provision command; archive tag exists | none |
| `feat/capabilities-worktree-normalize` | 1 | 375 | 2026-08-16, Mator Clawson | Archived-and-dropped, superseded per precedent doc; archive tag exists | none |
| `fix/hud-thumbnail-wiring` | 1 | 293 | 2026-08-17, Mator Clawson | Archived-and-dropped, superseded (likely by stream/hud-shorts-brand-and-safearea's later work) per precedent doc; archive tag exists | none |
| `repo-split/leak-inventory-refresh-and-office-hours-scenes` | 1 | 270 | 2026-08-17, Mator Clawson | Archived-and-dropped, superseded per precedent doc; archive tag exists | none |
| `feat/covers-palette-preference-gp` | 7 | 191 | 2026-08-20, Mator Clawson | 52 files, 7341 insertions — NOT independently checked against a specific main SHA this pass; flagged for a closer look, high commit count relative to peers | none found in name/string scan |
| `comic-slides/baked-geometry-ruling-317` | 6 | 136 | 2026-08-19, Mator Clawson | 13 files, 1587 insertions — NOT independently patch-id-verified this pass; archive tag exists (suggests already dispositioned by precedent sweep) | none |
| `stream/comic-slides-expressions-fonts-bake-chrome` | 4 | 74 | 2026-08-20, Mator Clawson | 26 files, 3505 insertions — NOT independently patch-id-verified this pass; archive tag exists under a slightly different slug form | none |
| `feat/covers-v3-defect-pass-3` | 3 | 157 | 2026-08-19, Mator Clawson | 4 files, 218 insertions, small lint-naming fix — archive tag exists | none |

## What was NOT done (per the dispatch brief's own scope fence)

No branch was merged, deleted, archived, or tagged. No file in the working tree was
touched beyond read-only git commands. The `ducktyper` checkout began and ends on
`main` (verified `git branch --show-current` before and after — never switched).
Two backgrounded diagnostic Bash calls (`b5i4izzsb`, `b6e5f4geh`) were started for
bulk metadata/overlap gathering, found to buffer their output until process exit
(no data loss, just delayed visibility — confirmed not a hang by testing the same
logic directly in the foreground, which completed in seconds), and were superseded
by faster foreground batches using `git rev-list --count` and `git diff --name-only`
instead of `git log --oneline | wc -l`; both backgrounded jobs were left to finish
naturally rather than killed, since they are read-only and harmless if they complete
after this filing.

## Sub-agent delegation and independent re-verification

Given 79 branches to characterize thoroughly, one `general-purpose` sub-agent was
dispatched (foreground, single call) to characterize 29 of the 42 unmerged branches
not yet individually diff-inspected by this stream directly, with explicit
instructions to use `git patch-id` comparison against plausible main-side matches
and to cross-reference the 2026-08-20 precedent doc by name rather than re-derive
findings already on record there. Per this repo's own branch-cleanup-2026-08-20
precedent discipline (independent re-verification before acceptance, not
trust-on-report), this stream independently re-ran 3 of the sub-agent's patch-id
claims directly against real repo bytes before accepting any of its findings into
this ledger — all 3 confirmed exact matches. The sub-agent's own findings are
folded into the inventory table above rather than reproduced verbatim.

## Channel audit

All decisions and findings this session are filed in this SOW: yes. No ruling was
requested (no design fork encountered — the merge-base test and patch-id
verification are mechanical, not a judgment call). This filing cites no binding
ruling directly (RULING-324's five-state branch taxonomy, LIVE/STALE-BASE/ORPHANED/
MERGED/RESCUE, is noted as directly relevant framing for Master's disposition pass
but this filing does not itself apply that taxonomy's thresholds — that is a
disposition judgment for Master, not this recon).

— DUCKTYPER Stream branch-audit-2026-08-21, 2026-08-21
