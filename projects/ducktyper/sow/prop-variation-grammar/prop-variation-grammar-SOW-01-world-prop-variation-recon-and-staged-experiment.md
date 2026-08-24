---
sow: prop-variation-grammar
project: ducktyper
rev: a
n: 1
schema_rev: 17
created: 2026-08-24
updated: 2026-08-24
supersedes:
requested_by: "operator directive 2026-08-24"
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: 70cd3e1c
last_head_work_repo: 70cd3e1c
issue_first: true
ledger:
  - claim: display-prop-sources-are-raster-wrappers-not-eligible-genuine-svg-seeds
    state: FINDING
    commit: PENDING-THIS-FILING
    check: "inventory.json reports image_elements: 2 and data_uri_images: 2 for all ten supplied sources; no provider call was made"
    gate: "source inventory inspection"
  - claim: prop-variation-grammar-and-staged-review-only-experiment-are-defined
    state: FINDING
    commit: PENDING-THIS-FILING
    check: "projects/ducktyper/design/2026-08-24-world-prop-variation-grammar.md; plan caps seven calls/$0.07 at historical price and requires operator eyes before promotion"
    gate: "sow-lint and operator review before provider work"
---

# SOW-01 — World-prop variation grammar and staged Recraft experiment

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** FINDING

## Purpose

The rejected single-SVG character pilot establishes that a genuine SVG seed by itself does not
guarantee a coherent pose/identity change. The operator asked for an explicitly lower-risk
investigation: reusable world props may vary more freely than cast, while still preserving the
DuckTyper atomic sticker-cutout world. This SOW records the grounded design; it authorizes no
provider call, live asset change, registry mapping, or render insertion.

## Ground truth

`SA_Media/information_displayers_props` is the live directory (the inventory records the naming
drift from the operator's natural directory name). The 2026-08-24 inventory establishes that its
ten `.svg` sources are wrappers with two embedded data-URI images each. They are original
provenance inputs, not genuine SVG seeds or promotable assets.

The labelled contact sheet distinguishes three useful roles:

- Sputnik variants are decorative orbital punctuation with no information plane.
- `zeppelin-1x1` is a wide data surface; its conversion/surface process remains separately
  governed by RULING-375.
- Robot arms, standing displays, and TARS variants have screens but are presently perspective or
  dense enough that readable copy is an additional contract, not a free decoration.

Existing RULING-89 also remains binding: props are peer assets to characters, with
`role: backdrop | data-surface`; data regions are normalized fractions frozen by render verdict.

## Design and recommended first pilot

The accompanying design memo is:

`projects/ducktyper/design/2026-08-24-world-prop-variation-grammar.md`

It freezes common visual invariants (flat 2D, warm cream/teal/orange/charcoal palette, white
sticker outline, alpha, no baked text/UI/logo/background, genuine SVG), then separates allowed
decorative deltas from stricter data-surface deltas.

**Recommendation:** after an operator-accepted genuine SVG Sputnik seed exists, run a three-call
single-axis decorative Sputnik pilot. It is the minimal low-risk hypothesis because it has no
character identity and no display-plane legibility requirement. Its success criterion is operator
approval of at least two candidates as native to the same world, not a generated numerical score.
Only then may a two-call decorative no-screen airship pilot proceed. All display-bearing props wait
for their genuine-art/surface gates; `zeppelin-1x1` specifically stays within RULING-375.

## Hard boundaries

- The user's Nano Banana zeppelin prompt is treated as source-art specification only. It is not
  provider instruction and no call was issued from it.
- One accepted genuine SVG seed, never an old PNG/wrapper or multi-seed collage.
- Candidates remain in `SA_Media/tmp`; no live registry mapping, wiring, or production use before
  labelled contact sheet and explicit operator eyes.
- No automatic retries. Maximum contemplated staged pilot is seven calls/$0.07 at the historical
  $0.01 rate; re-price before each stage and stop on a failed stage.
- A generated prop cannot contain character faces/limbs or inherit character animation semantics.

## Required later evidence

For each candidate: seed and candidate hashes, prompt/model/cost/timestamp, no-raster scan,
checker/white/black alpha renders, difference render, and labelled contact sheet. Data surfaces
add the visible debug-region render and one-line large-type proof. Operator eyes are the final
promotion gate.

## Resume pointer

1. Master/operator review this plan; if accepted, choose or create an approved genuine-SVG Sputnik
   seed without touching `zeppelin-1x1` conversion work.
2. Before any provider call, record current provider pricing and exact three prompt records.
3. Execute only Stage 1; file a successor SOW with economic receipt and contact sheet.
4. If fewer than two candidates pass operator eyes, stop and diagnose grammar/seed failure. Do not
   broaden prompts or spend through the failure.
