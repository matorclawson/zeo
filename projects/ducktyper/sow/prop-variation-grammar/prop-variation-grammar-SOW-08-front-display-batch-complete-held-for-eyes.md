---
sow: prop-variation-grammar
project: ducktyper
n: 8
rev: h
schema_rev: 17
incarnation: 20260824-world-prop-variation
created: 2026-08-24
updated: 2026-08-24
supersedes: g
requested_by: "operator directive 2026-08-24"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: matormini-01
last_head_sow_repo: 3695b38
last_head_work_repo: 3695b38
issue_first: true
done_when: "operator returns candidate-level accept/reject decisions from the complete six-source contact sheet; no result leaves tmp without a later explicit conversion authorization"
restaufwand: 1
next_three_acts:
  - "Operator reviews six fresh front-display candidates from the labelled contact sheet."
  - "File a successor recording selected candidate disposition; no conversion/promotion is implied by visual pass."
  - "If selected, plan separate genuine-SVG conversion with source/result/difference and no-raster gates."
ledger:
  - claim: five-incomplete-sources-resumed-without-repeating-completed-small-arm
    state: VERIFIED
    check: "incremental-resume-receipt.json records resumedTiltedRemoval=true, newGenerationCalls=4, newRemovalCalls=5, totalCalls=9/$0.19/retries=0; roboarm-small V2 is present only as prior completed evidence in combined sheet"
    gate: "incremental provider receipt"
  - claim: all-six-fresh-source-candidates-have-complete-review-evidence
    state: READY-FOR-EYES
    check: "front-display-complete-review-contact-sheet.png presents source/result/difference for roboarm-small, roboarm-tilted, standing-double, standing-single, TARS2, and zeppelin; each result has per-candidate provenance-and-cost.json"
    gate: "operator visual review"
  - claim: only-three-visually-passing-results-have-frozen-screen-bounds
    state: READY-FOR-EYES
    check: "frozen-display-region.json exists only for roboarm-small V2, TARS2 V2, and zeppelin V1; tilted arm remains perspective and both standing candidates remain narrow-slot arrays"
    gate: "front-facing screen visual gate"
  - claim: no-candidate-is-live
    state: VERIFIED
    check: "all evidence remains under SA_Media/tmp/world-prop-front-display-batch/20260824175701; no vectorization, registry mapping, replacement, or scene wiring occurred"
    gate: "git-diff and artifact-path inspection"
---

# SOW-08 — Front-display batch resumed and complete; held for eyes

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** HELD

## Resume receipt

After credit restoration, the stream completed only SOW-06's unfinished work. It did not regenerate
or remove-background `roboarm-small-screen-front-v2` again. The quarantined tilted-arm raw image
received its single missing background-removal step; four never-sent source anchors then each
received one generation and one removal. Incremental spend is exactly **nine calls / 190 credits /
$0.19**, zero retries. `tars-data-display-1x1.svg` remained the exact `tars-front` exclusion.

## Operator review packet

The complete labelled comparison is:

`/Users/rodbot/Documents/SA_Media/tmp/world-prop-front-display-batch/20260824175701/front-display-complete-review-contact-sheet.png`

The incremental receipt and all exact prompt/model/seed/hash/cost files are in that same root.

| Candidate | Front-display verdict | Bound status |
|---|---|---|
| `roboarm-small-screen-front-v2` | PASS — large orthographic blank screen; preserved arm | frozen `{x:0.42,y:0.07,w:0.28,h:0.18}` |
| `roboarm-tilted-screen-front-v2` | REJECT — blank screen is still visibly tilted/perspective | none |
| `standing-double-front-v2` | REJECT — result retained a narrow stacked slot array, not two large planes | none |
| `standing-single-front-v2` | REJECT — result retained a narrow stacked slot array, not one large plane | none |
| `tars2-front-display-v2` | PASS — tall blank orthographic cream screen and legible bezel | frozen `{x:0.33,y:0.19,w:0.25,h:0.49}` |
| `zeppelin-front-display-v1` | PASS — wide blank billboard screen is orthographic/readable; this is a separate tmp candidate, not a modification of the accepted zeppelin | frozen `{x:0.35,y:0.40,w:0.42,h:0.20}` |

Each frozen rectangle is tied to its specific result SHA in the corresponding
`frozen-display-region.json`, and becomes invalid if the art changes. The freeze records a visual
pass of the bare blank plane; eventual real-copy render eyes remain required by RULING-89.

## Boundary

These are background-removed raster review candidates only. The operator must make candidate-level
accept/reject decisions before any genuine-SVG conversion. Acceptance does not promote, replace the
approved zeppelin, map a registry key, or wire a story scene.

