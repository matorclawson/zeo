---
sow: prop-variation-grammar
project: ducktyper
n: 4
rev: d
schema_rev: 17
incarnation: 20260824-world-prop-variation
created: 2026-08-24
updated: 2026-08-24
supersedes: c
requested_by: "operator approval and directive 2026-08-24"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: matormini-01
last_head_sow_repo: 5eca2a0
last_head_work_repo: 5eca2a0
issue_first: true
done_when: "operator reviews both contact sheets and accepts/rejects individual review-only candidates; no result is promoted automatically"
restaufwand: 1
next_three_acts:
  - "Operator reviews Track A and Track B sheets plus provisional-region proof."
  - "File a successor recording candidate-level approval/rejection and whether selected raster candidates may enter genuine-SVG conversion."
  - "Keep every source/result in tmp and make no registry/render changes absent that successor authorization."
ledger:
  - claim: two-track-batch-completed-within-prefiled-cap
    state: VERIFIED
    check: "eight provenance-and-cost.json files each record 35 generation + 10 remove-background credits, alpha min 0/max 255, zero retries; batch receipt records 16 calls and $0.36 cap"
    gate: "provider receipt audit"
  - claim: track-a-native-style-hypothesis-is-promising-not-promoted
    state: READY-FOR-EYES
    check: "A-decorative-review-contact-sheet.png compares source/result/difference for Sputnik and no-screen zeppelin; both retain their named silhouette families"
    gate: "operator visual review"
  - claim: track-b-front-facing-screen-gate-rejects-three-and-provisionally-passes-three
    state: READY-FOR-EYES
    check: "B-display-review-contact-sheet.png shows roboarm-small, TARS, and TARS2 with large blank planes; tilted roboarm remains tilted and both standing cabinets retain narrow slots. Three provisional normalized region debug artifacts are provided."
    gate: "operator visual review and later frozen-region render"
  - claim: no-generated-output-is-live
    state: VERIFIED
    check: "all eight candidates reside under SA_Media/tmp/world-prop-variation-batch/20260824175000; no DuckTyper source/registry/vectorization/render file was changed"
    gate: "git diff and artifact-path inspection"
---

# SOW-04 — Two-track prop batch complete; held for operator eyes

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** HELD

## Execution receipt

The pre-filed batch ran exactly eight source-anchored candidates: two decorative Track A props and
six Track B display-surface candidates. Each used one `recraftv4_1` image-to-image call (35
credits) and one Recraft background removal (10 credits). The recorded total is 360 credits / $0.36,
exactly the cap, with zero retries and alpha `min=0`, `max=255` on every result. The approved
`zeppelin-1x1` was not sent, changed, or referenced as a provider image. No character asset was
used.

The evidence root is:

`/Users/rodbot/Documents/SA_Media/tmp/world-prop-variation-batch/20260824175000/`

| Review track | Sheet | Result |
|---|---|---|
| A — decorative | `A-decorative-review-contact-sheet.png` | Sputnik orbit V2 and no-screen zeppelin bank V1 are visually promising: both preserve their recognizable world silhouette and sticker/atomic treatment. They remain review-only raster. |
| B — display surface | `B-display-review-contact-sheet.png` | `roboarm-small-front-v1`, `tars-front-v1`, and `tars2-front-v1` have a large blank cream front plane and are provisional candidates. `roboarm-tilted-front-v1` remains tilted; both standing displays keep narrow horizontal slots, so all three are rejected as data surfaces despite otherwise reasonable art. |

The provisional display-region proof for the three candidates is:

`B-display-provisional-region-review.png`

Their recorded normalized rectangles are deliberately **not frozen** yet:

| Candidate | Provisional dataRegion |
|---|---|
| `roboarm-small-front-v1` | `{ x: 0.42, y: 0.07, w: 0.26, h: 0.18 }` |
| `tars-front-v1` | `{ x: 0.37, y: 0.22, w: 0.30, h: 0.46 }` |
| `tars2-front-v1` | `{ x: 0.33, y: 0.22, w: 0.25, h: 0.46 }` |

They must be rendered with actual large-type content and approved by operator eyes before a
region is frozen against each exact candidate hash. This preserves RULING-89's render-verdict rule.

## What this answers

Recraft is viable as a **review-first prop variation instrument**, noticeably more viable than the
character-pose experiment because controlled prop deltas preserve their use more readily without
requiring an exact cast identity match. It is not a drop-in production asset generator: every
result is a raster candidate, and display usability meaningfully constrains Track B. The blank
surface gate correctly prevented four source families from being treated as interchangeable visual
decoration.

## Operator checkpoint

Please give individual accept/reject decisions for the two Track A candidates and the three
provisional Track B candidates. The rejected tilted arm and two slot-cabinet candidates will not
be retried under this SOW. An acceptance still only authorizes a later, separately filed genuine-SVG
conversion/review stage; it does not map, vectorize, or wire any result now.

