---
sow: covers
project: ducktyper
n: 19
rev: a
schema_rev: 17
seat: MASTER
created: 2026-08-19
updated: 2026-08-19
supersedes: 18
status: DESIGN
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-covers-v3-phase23
branch: feat/covers-v3-phase2-3
last_host: rodbot
last_head_work_repo: ae2bc340
issue_first: true
requested_by: "operator, live in-session 2026-08-19: 'implement first v3 phase
  2/3... I want only to judge the definitive version and not something
  intermediate' -- explicit direction to build both phases end to end in one
  pass with a single final operator checkpoint, superseding RULING-300 s4's
  default per-phase operator checkpoint for THIS dispatch only"
done_when: "RULING-300's own technical-proposal s2.8 + s3.8 tests, both
  phases, all passing; a real batch render (>=10 episodes) through the full
  phase1+2+3 pipeline produced and stored at $SA_MEDIA_ROOT; the four-gate
  merge ritual green; merged to main. The operator's own eye-verdict on the
  COMBINED (phase 1+2+3) output is the one and only checkpoint -- not
  requested mid-stream, not split across phases."
restaufwand: |
  2 charter milestones: (1) phase 2 saliency-constrained layout implemented,
  tested, internally render-checked (not operator-checked) before phase 3
  starts; (2) phase 3 relevance tags + DPP gate + 4-candidate scoring
  implemented, tested, and the combined pipeline batch-rendered for the
  single end-of-work operator review. FLAT at introduction, not a trend yet.
next_three_acts:
  - "read RULING-300 in full (binding authority), then
    covers-v3-technical-proposal.md s2 and s3 (the full spec, pseudocode
    included) -- implement against the proposal's math, reconciled against
    real module boundaries per RULING-300 s6, same discipline covers-SOW-16/17
    already established for phase 1"
  - "phase 2 first: saliency map, candidate-position search, cost function,
    title-contrast solver -- render internally against a few real episodes to
    sanity-check before starting phase 3, but do NOT stop for operator review
    at this checkpoint (operator directive, this SOW's own requested_by)"
  - "phase 3 second, on top of a real (not mocked) phase-2 layout: relevance
    tags + DPP gate + 4-candidate scoring -- then one real end-to-end batch
    render of the FULL phase1+2+3 pipeline for the single operator checkpoint"
ledger: []
---

# SOW — covers, Rev 19 (phase 2+3 dispatch: one pass, one checkpoint)

## 0 — the operator directive this SOW executes, and how it interacts with RULING-300

RULING-300 §4 sequences phase 2 (saliency layout) and phase 3 (DPP gate) with a
real operator-viewed render **between** them, gating each phase independently.
The operator has explicitly directed otherwise for this dispatch: implement
both end to end, one pass, and be shown only the final combined result — "I
want only to judge the definitive version and not something intermediate."

**This SOW does not amend RULING-300.** It executes a one-time operator
override of its own default sequencing discipline for this specific dispatch,
per the operator's live direction. RULING-300 §4's default (checkpoint between
phases) remains binding for any FUTURE covers work unless the operator says
otherwise again. The engineering discipline inside the ritual (each phase gets
a real render before the code that depends on it is written) is unchanged —
what's waived is only the OPERATOR-FACING checkpoint between phase 2 and phase
3, not internal verification.

## 1 — required reading, in order (same chain as covers-SOW-16/17, extended)

1. `RULING-297` — the base architecture (frame-not-form), still binding.
2. `RULING-300` — full text. §2 (the 5 named defects), §3 (module-boundary
   reconciliation note), §4 (the sequencing this SOW overrides for its own
   dispatch only), §5 (acceptance discipline), §6 (reconcile proposal paths
   against real boundaries).
3. `covers-v3-technical-proposal.md` §2 (saliency layout) and §3 (DPP gate) —
   the full spec this SOW implements. §1 (field vectorization) is DONE
   (covers-SOW-17/18, merged `27372235`) — read it for context on what
   phase 2/3 build on top of, do not re-implement it.
4. `covers-SOW-16`/`covers-SOW-17`/`covers-SOW-18` — phase 1's own real
   module-placement decisions (`packages/covers/src/coverFrame/vectorField.ts`,
   NOT `packages/motion/src/field/` as the proposal originally sketched) and
   the render-evidence discipline that proved it. Follow the same discipline:
   every claim checkable against a real rendered pixel must be checked against
   one, not reasoned about.

## 2 — phase 2 scope (technical proposal §2)

Saliency-aware layout: a busy-ness map (Sobel edge density + character alpha +
local contrast, box-blurred) computed from the rendered scene, then a
candidate-position search (grid-aligned anchors per archetype, reuse v2's slot
tables, never free-form) minimizing a cost function with hard constraints
(zero overlap with character/badge-reserve, enforced as filters not weights —
fail the build with a named reason if no candidate satisfies them, never
silently pick the least-bad). Title contrast solved by bisection over plate
opacity to hit WCAG AA (≥4.5:1), asserted in a test.

**Module placement**: proposal sketches `packages/core/src/layout/`. Confirm
against real boundaries first — `packages/covers/src/coverFrame/` is the
established precedent from phase 1 (`vectorField.ts`, `dominantHue.ts`,
`titleFit.ts`); state the decision and why in the ledger, same as phase 1 did.

**Tests** (proposal §2.8, verbatim, do not weaken): a fixture with a character
under the default title position must show the layout relocating the title to
zero overlap; a fixture with bright and dark scenes must show text colour
flipping and contrast ≥4.5:1 in both; a fixture with no legal placement must
fail the build with `no-legal-layout`, not silently degrade.

## 3 — phase 3 scope (technical proposal §3)

Relevance tags (2-5 semantic tags per character variant and per expression,
`content/` data not code, ~40-tag fixed vocabulary) scored by Jaccard/cosine
against episode title+summary tags, threshold ≥0.25, falling back to
neutral/teach variants (never random) when nothing clears it. A DPP
(determinantal point process) over a feature vector (archetype, hue, world,
variant, expression, scale) with kernel `L_ij = q_i q_j exp(-||φ_i-φ_j||²/2σ²)`
conditioned on the last N (8) shipped covers, replacing every ad-hoc "not the
same as last N" rule from the v2 gate. Generate 4 candidates, score the
*rendered* candidates (faceAreaAt200px, titleContrast, saliencySeparation,
phashDistanceToRecent per the proposal's own weights), surface the top one,
keep the other 3 as stored A/B alternates.

**Module placement**: proposal sketches `packages/cover/src/gate/` (singular
`cover` — does not exist, RULING-300 §6 already flagged this). Reconcile
against `packages/covers` (plural, real) and phase 1's own precedent.

**Tests** (proposal §3.8, verbatim): 20 synthetic episodes with overlapping
tags must produce ≥5 archetypes, ≥5 dominant hues, ≥10 variants, zero
out-of-relevance variants. A deliberately duplicated episode must get a
materially different cover (phash distance above threshold) from its
predecessor. An episode with no matching tags must get a neutral/teach
variant, never random.

## 4 — the one checkpoint (not two, per operator direction)

Do NOT stop after phase 2 for operator review. Build phase 2, verify it
internally against real renders (your own eyes, your own judgment, recorded
honestly in the ledger — same discipline phase 1 used to catch its own two
real bugs), then proceed directly into phase 3 on top of real phase-2 output
(never mocked). Only once BOTH phases are complete, gate-green, and batch-
rendered end to end does this stream stop and hand back to Master for the
single combined review + merge.

**Batch render requirement**: at minimum 10 real episodes through the FULL
phase1+2+3 pipeline (field vectorization + saliency layout + DPP-gated
candidate selection), stored at `$SA_MEDIA_ROOT`, plus the same-seed
side-by-side comparisons the technical proposal's own tests call for (§1.7,
§2.8, §3.8) — this is the evidence Master and the operator review together,
not a description of it.

## 5 — what this does not do

Does not touch `packages/covers/src/comicCover/` or `videoCover/` (unaffected,
same boundary phase 1 already established). Does not re-open RULING-291's
3-repo-split gate. Does not amend RULING-300 itself — this SOW's own §0 names
the one-time scope of the operator override precisely so it isn't read as a
permanent change to the ruling's sequencing discipline.

— ducktyper Master (AGENT, RULING-206), 2026-08-19
