---
sow: prop-variation-grammar
project: ducktyper
n: 2
rev: b
schema_rev: 17
incarnation: 20260824-world-prop-variation
created: 2026-08-24
updated: 2026-08-24
supersedes: a
requested_by: "operator directive 2026-08-24"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: matormini-01
last_head_sow_repo: e8f1448
last_head_work_repo: e8f1448
issue_first: true
done_when: "operator eyes determine whether Recraft's single generated Sputnik retains a recognizable source silhouette and native atomic sticker language; no promotion follows automatically"
restaufwand: 1
next_three_acts:
  - "Operator reviews the three-panel Sputnik proof and returns accept/reject with style observations."
  - "If accepted, Master decides whether a bounded second decorative family is worth a new authorization."
  - "If rejected, diagnose seed/prompt/model constraints before any further provider spend."
ledger:
  - claim: one-sputnik-candidate-generated-review-only
    state: READY-FOR-EYES
    check: "review sheet at /Users/rodbot/Documents/SA_Media/tmp/world-prop-variation-pilot/20260824173827/sputnik-prop-variation-review.png shows original identity anchor, background-removed result, and amplified difference"
    gate: "operator visual review"
  - claim: transparent-raster-result-and-provenance-are-recorded
    state: VERIFIED
    check: "provenance-and-cost.json records source/output SHA256, prompt, model, strength, seed, endpoint response IDs, and alphaMin=0/alphaMax=255; result-on-white.png and result-on-charcoal.png expose alpha behavior"
    gate: "artifact inspection"
  - claim: style-anchor-was-not-sent
    state: VERIFIED
    check: "provenance-and-cost.json styleReference.used=false because imageToImage uses one image_url; Sputnik source was the sole identity anchor and accepted zeppelin was not sent"
    gate: "request provenance inspection"
  - claim: no-live-asset-change-or-promotion
    state: VERIFIED
    check: "all generated artifacts remain under SA_Media/tmp/world-prop-variation-pilot/20260824173827; no DuckTyper registry, vectorization, or episode file was changed"
    gate: "git diff and artifact-path inspection"
---

# SOW-02 — Sputnik Recraft prop pilot held for operator eyes

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** HELD

## Scope actually executed

The operator released one capped execution pilot to test whether Recraft can turn the current
DuckTyper Sputnik art into a coherent decorative world prop. The source was the current
`sputnik-variant-1-1x1.svg` wrapper rasterized as the **sole identity anchor**. Recraft's
image-to-image request supports one `image_url`; the accepted zeppelin therefore was not sent and
was not incorrectly represented as an active second reference.

The request used `recraftv4_1`, `strength: 0.18`, and a fixed seed. It demanded the retained
Sputnik silhouette, flat 2D vector/sticker-cutout construction, white sticker outline,
cream/teal/orange/charcoal atomic palette, transparent/simple neutral background, and excluded
text/logos/gradients/photorealism/3D. The output is deliberately review-only raster evidence, not
source art. It must be separately vectorized and pass genuine-SVG gates if ever approved later.

## Evidence

All artifacts are contained under:

`/Users/rodbot/Documents/SA_Media/tmp/world-prop-variation-pilot/20260824173827/`

- `source-identity-anchor.png` — current source rendered for transport.
- `raw-provider-quarantine.png` — untouched provider raster.
- `result-background-removed.png` — result after provider background removal.
- `source-result-amplified-difference.png` — visual delta, not a character-style pixel gate.
- `sputnik-prop-variation-review.png` — labelled three-panel operator review.
- `result-on-white.png` and `result-on-charcoal.png` — alpha inspection.
- `provenance-and-cost.json` — hashes, request data, response identifiers, alpha range and costs.

The generated prop visibly retains a round cream body, diagonal teal band, two coloured orbital
rings, antenna rods, charcoal contours, and a continuous white sticker outline. It adds the
requested small atomic signal detail. This is promising evidence for the **props** hypothesis,
but only operator eyes can say whether it reads as native DuckTyper rather than a near match.

## Honest cost/retry record

One candidate generation occurred (estimated 35 credits / $0.035). The first background-removal
response used Recraft's `ProcessImageResponse.image` shape, while the temporary evidence script
incorrectly expected `GenerateImageResponse.data[0]`; it did not download the returned URL. A
single repair call used the correct response shape and persisted the background-removed artifact.
That is one generated candidate but two background-removal calls (estimated 20 credits / $0.020),
for estimated total $0.055. There were no generation retries and no more calls are authorized by
this SOW.

## Decision checkpoint

This is not a character-pose result: props are allowed controlled visual variation, but native
world cohesion remains a strict perceptual requirement. The required operator decision is:

1. Does the result still read as a DuckTyper Sputnik with enough source silhouette continuity?
2. Does the outline/palette/flat atomic construction look native beside the accepted zeppelin?
3. If yes, should a successor pilot test one further decorative family; if no, what is the visible
   failure to solve before spending again?

No acceptance authorizes registry mapping, vectorization, render wiring, data-surface work, or a
second provider request without an explicit successor decision.

