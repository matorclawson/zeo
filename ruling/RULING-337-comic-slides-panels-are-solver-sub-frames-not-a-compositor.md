---
ruling: "337"
title: "Comic-slides multi-panel layout ships through a second placement
  path outside the real solver. solverBridge.ts's own header discloses
  this as a known, deliberate RULING-307 §2 scope deferral ('two-speaker
  rules are step 3, not this dispatch's... every other shape falls back
  to the LEGACY placeBubble path byte-for-byte') -- the 975-rasa-local-
  global-tools batch is the first real content to exercise that deferred
  gap in production, and every visible defect in the batch traces to it.
  RULES: panels become solver sub-frames (a full solvePanel run per
  panel, frame bound to the panel rect), five new hard constraints
  (H14-H18: speaker-required, panel-coordinate head-cover, character-
  area-normalized occlusion cap, grounded-on-ui, tail-faces-speaker), and
  chrome gets real occupancy/reservations instead of z-order layering.
  SEPARATELY (operator finding, same batch, added 2026-08-21): 4 slides
  is a hardcoded template ceiling in brief-to-comic-slides.ts ('Deterministic
  brief -> 4-slide comic-slides YAML skeleton'), not a story-length
  decision -- replaced with a variable 5-10 slide lowering scaled to the
  brief's own real content."
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator, 2026-08-20/21: relayed technical review content
  (unattributed prose, no landing commit, no filed source) diagnosing the
  975-rasa-local-global-tools comic-slides batch, with instruction to
  discuss with Sparring and fix. Two live Sparring peer sessions
  (ducktyper-ai/org via org-ce, and org-2d) were asked directly whether
  this was their own ruling; BOTH independently confirmed it was not
  theirs and that no such ruling exists in either corpus they checked
  (grep across ruling/ in both zeroemployeeorg/org and ducktyper-ai/org:
  zero hits for panel/solver/H14-H18/975-rasa doctrine anywhere before
  this filing). org-ce named the correct governing doctrine directly:
  'a decision that exists only in someone's chat window' is exactly the
  failure the keystone landing-commit check exists to catch -- a relayed,
  unlanded claim does not bind a merge regardless of source or apparent
  correctness. Per the operator's own explicit choice when asked how to
  proceed (file it as a ruling first, then dispatch), this filing IS that
  act: Master independently re-verified the technical content in full
  before ruling on it (see conformance below), and files it here under
  Master's own authority as a ruling on operator-supplied technical
  review content -- not attributed to Sparring, since no Sparring seat
  claims authorship and none should be fabricated."
created: 2026-08-20
updated: 2026-08-20
landing_commit: self
folds_into: projects/ducktyper/sow/comic-slides-bubbles/
conformance: "Master independently viewed the actual rendered PNGs
  (rasa-local-global-tools_S2/S4_linkedin-carousel.png, on disk at
  $SA_MEDIA_ROOT/renders/comic-slides/975-rasa-local-global-tools/,
  merged to ducktyper@main this session at 27893be5) before accepting
  any defect claim: S2-left confirmed -- Rod's speech bubble fully
  covers his own face (H15/bubble-head-cover). S2-right confirmed --
  'Nothing to fetch' is captioned with no visible character anywhere in
  the panel (H14/speakerless-bubble). S4-left confirmed -- Mator floats
  above his own bubble with no visible ground contact (H17/grounded-on-
  ui). S4 confirmed -- the footer caption is visibly clipped mid-sentence
  under the CTA band ('Scope the tool, scope the memory -- the skill
  folder...' cut off at the frame edge). Root-cause claim independently
  verified against real source, not assumed: packages/comic-slides/src/
  compositions/helpers/solverBridge.ts's own header (RULING-307 §s2 /
  comic-slides-bubbles-SOW-2 citation already in the file) states
  verbatim: 'a panel with exactly ONE character AND exactly one dialogue
  line spoken by that character goes through the new solver... every
  other shape (multi-character panels, a caption/narrator-only panel)
  falls back to the LEGACY placeBubble path byte-for-byte' -- confirming
  the diagnosis is accurate against the actual current code, not merely
  plausible-sounding. Fix conforms when: packages/comic-primitives/src/
  layout exports a solveSlide(spec) that splits into PanelSpec sub-frames
  (single/split-v/split-h/split-v-asym archetypes) and runs the full
  existing per-panel pipeline (enumerate -> H1-H13 -> bake -> filters-on-
  baked -> cost) against each with frame bound to the panel rect; the
  standalone panel compositor (PanelCore.tsx's own non-solver placement
  branch) is deleted, not merely bypassed for a subset of cases; H14-H18
  are implemented as real filterable predicates (not tuned versions of
  existing filters) per this ruling's own body; chrome slots (caption,
  CTA) are placed via reservation/occupancy with 'chrome-slot-collision'
  and 'chrome-text-clipped' assertions, not z-order; the 975 batch is
  re-solved and re-rendered, with S2-left/S2-right/S4-left/S4-chrome each
  independently re-verified against the new render (not re-asserted from
  the fix's own claim); stale-layout's inputHash includes the panel
  split; dt verify passes. Separately, §7 conforms when: brief-to-comic-
  slides.ts emits a variable slide count (5-10) scaled to the brief's own
  real content rather than a fixed 4-slot template; a re-authored
  975-rasa-local-global-tools carries both source lessons (tool scoping
  AND memory boundaries, including the bank-re-authentication anecdote)
  across enough slides that neither is compressed to a single line; the
  re-authored batch is re-solved under this ruling's own §1-6 fix as the
  same regression fixture, not rendered separately."
binds: [comic-slides-bubbles, rasa-comic-slides]
binds-class: stream
genre: ruling
---

# RULING-337 — Comic slides: panels are solver sub-frames, not a compositor

## Provenance, stated plainly before the technical content

The technical content below was supplied by the operator as "feedback from technical
sparring." Before treating it as binding, Master checked: (1) whether it exists as a
filed ruling anywhere in the real ducktyper corpus (`zeroemployeeorg/org` — zero hits,
grepped directly across `ruling/` and `projects/ducktyper/ruling/`), and (2) whether
either of two live Sparring peer sessions reachable this session authored it. Both
independently and directly denied authorship after checking their own corpora's bytes,
not memory. One (`org-ce`, Sparring for a *different* org — `ducktyper-ai/org` — a
name-collision worth noting on its own) named the exact governing doctrine: an unlanded
ruling relayed through chat does not bind a merge, however correct its content looks.

Master independently re-verified the technical content in full (see `conformance:`
above) — the defects are real, directly visible on the actual rendered PNGs; the root
cause is real, directly confirmed against `solverBridge.ts`'s own header comment, which
already discloses the exact gap as a known RULING-307 §2 scope deferral, not a hidden
defect. Per the operator's own explicit choice on how to proceed, this filing is Master
ruling on that independently-verified content, under Master's own authority — not
attributed to Sparring, since no Sparring seat claims it and none should be invented.

## Diagnosis, independently confirmed

Multi-panel comic-slides layout shipped as a second placement path outside the real
solver. The proof is already in the code: `solverBridge.ts`'s own header states the new
per-speaker solver only runs for "a panel with exactly ONE character AND exactly one
dialogue line" — every multi-character panel or caption-only panel "falls back to the
LEGACY `placeBubble` path byte-for-byte." The `975-rasa-local-global-tools` batch
(2026-08-20, the first multi-panel batch and the first ZEO-universe batch) is the first
real content to exercise that fallback in production, and every visible defect in the
batch is that path doing exactly what was structurally predictable: a solver with H1
(head-cover) cannot cover a speaker's entire face (S2-left, confirmed); a solver with
lanes cannot leave a character floating with no ground contact (S4-left, confirmed); a
solver with speaker binding cannot emit a bubble from an empty panel (S2-right,
confirmed). These are not tuning misses — they are the signatures of geometry that
never entered the solver, exactly as staging-spec §5 warned.

## 1. The panel model

A slide is 1, 2, or 3 panels. Panels are **sub-frames**: each gets its own `frame_safe`
(panel rect inset by the gutter-aware margin), its own ground plane instance, its own
occupancy, and a **full solver run**. Nothing global places content; the slide-level
solver only chooses the panel split and assigns script beats to panels.

```ts
interface PanelSpec {
  rect: Rect;                          // from the split archetype below
  world: WorldId; palette: PaletteMode;
  speakers: SpeakerLine[];             // 0..2 — 0 means NO BUBBLES (see H14)
  captionBox?: string;                 // narration: rectangular, no tail — the legal speakerless text
  effects?: EffectSpec[];
}

// Split archetypes (1:1), descriptor data:
//   single            [full]
//   split-v           [left 0..0.5, right 0.5..1]         gutter 0.012·W
//   split-h           [top 0..0.5, bottom 0.5..1]
//   split-v-asym      [0..0.62, 0.62..1]                  for beat + reaction
function solveSlide(spec: SlideSpec): BakedLayout {
  const panels = splitArchetype(spec);            // slide-level choice, DPP-gated like archetypes
  return panels.map(p => solvePanel(p));          // solvePanel == the EXISTING solver, frame := p.rect
}
```

`solvePanel` is the existing pipeline unchanged — enumerate → H1–H13 → bake →
filters-on-baked → cost — with `frame` bound to the panel rect. The ground plane
rescales: horizon at `0.34·panelH`, lanes derived per panel, so a half-height panel
gets proportionally staged characters, not clipped full-frame ones. Delete the
standalone panel compositor; grep-assert that no placement code exists outside
`@sa/comic-primitives/layout`.

## 2. New hard constraints

```
H14  a speech bubble requires a speaker IN ITS PANEL. Dialogue assigned to an
     empty panel is restyled by the AUTHORING layer as a captionBox (rectangular,
     no tail, caption type role) or the build fails 'speakerless-bubble'.
     A tailless organic bubble is never a legal fallback.
H15  bubble ∩ head_hard = ∅ evaluated in PANEL coordinates on BAKED polygons —
     restated only because S2-left proves the panel path never ran it.
H16  no character may be occluded > 60% by any bubble, regardless of bubble size.
     (Fixes the H11 metric hole S1 exposed: H11 normalizes by bubble area, so a
     large bubble swallows a small character while passing. H16 normalizes by
     CHARACTER area. Both run.)
H17  characters ground ONLY via resolve(lane) on their panel's floor. A character
     whose feet rect intersects a bubble, effect, or chrome band fails
     'grounded-on-ui'. (S4-left.)
H18  tail base side must face the speaker: angle(tailBase→mouth) within ±60° of
     angle(bubbleCentre→mouth). A tail pointing at a frame edge or a prop while
     the speaker stands elsewhere is a discarded candidate. (S1, S3×2, S4×2 —
     the mouth-side rule restated as a filterable predicate.)
```

## 3. Chrome gets occupancy too

S4 ships the footer caption **clipped under the CTA band and running off the bottom
frame** — two chrome components granted the same region because the chrome plane has
no occupancy. Same law as the panel plane:

```ts
// chrome slots are placeable items with reservations; conflicts resolve by rule, not overlap
//   CTA present  ⇒ caption is suppressed (cta slides carry the CTA text as the caption)
//                  or relocated above the CTA band if the descriptor allows both
// Assertions:
//   'chrome-slot-collision'  — no two chrome bands intersect
//   'chrome-text-clipped'    — no text node's ink rect intersects the frame edge
//                              or a band it doesn't belong to (pixel backstop in fixtures)
```

## 4. Standing items confirmed by this batch

- **Expressions/variants: LANDED.** Mator alarmed at "every skill can see this tool,"
  Mator celebrating on the punchline, Rod at chalkboard/pointing. The five-review saga
  closes; keep the `neutral-overuse` gate on so it stays closed.
- **Fonts: landed** — brand sans in bubbles, archival face in chrome, no ellipses on
  S1–S3. S4's clipped caption is the occupancy bug above, not a font regression.
- **Two-universes test: passing in production** — the ZEO chrome is the same system
  with swapped tokens. Worth a line in the batch notes; it's the descriptor doctrine
  paying out.
- **Still owed: `laneTint`.** S2/S3 props remain opacity-ghosted. The OKLCH
  mix-toward-ground is spec'd and unlanded; it is now the oldest open presentation item
  on this product.

## 5. Regression fixtures for the re-render

975 re-solved through §1: S2-left must show Rod's face (H15) or fail; S2-right becomes
a captionBox or binds a speaker (H14); S4-left Mator on a lane floor (H17) with his
bubble tail facing him (H18); S1 Mator ≤ 60% occluded (H16); S4 chrome with zero band
intersections and zero clipped text; all four byte-identical twice; `stale-layout`
manifest updated (the panel split enters `inputHash`).

## 6. Failure modes

- Keeping the panel compositor "for simple cases." One escape hatch and S2 returns.
- H14 satisfied by deleting the tail instead of restyling as a caption box — a tailless
  organic bubble is disembodied speech with better manners.
- H16 tuned instead of added — H11's normalization is the hole; a second bound is the
  fix.
- Chrome occupancy as a z-order tweak. Overlap resolved by drawing order is still
  overlap; the caption was *legible* under nothing — it was clipped.
- Panel lanes inherited from the full frame. A half-panel with full-frame lanes puts
  every character in the wrong place at the wrong scale.

## 7. Slide count: 4 is a hardcoded template ceiling, not a story-length decision

Operator finding, added to this ruling 2026-08-21, same batch: 4 slides is not enough
to tell most stories, and the current pipeline cannot produce more regardless of
content. Confirmed directly, not assumed: `packages/narrative-author/src/
brief-to-comic-slides.ts`'s own header states verbatim: *"Deterministic brief → 4-slide
comic-slides YAML skeleton (question-lane map)."* The function is a fixed template —
hook/problem+why-it-hurts/move/CTA, one `beat(i, fallback)` call per fixed slot,
`beat(0)` through `beat(4)`. There is no branch anywhere in this file that emits a 5th,
6th, or Nth slide; every brief, regardless of how much real content it carries, is
forced through the same four narrative beats. The 975 batch (a real Rasa call covering
two distinct lessons — tool scoping AND memory boundaries) is a direct symptom: four
slides cannot carry two separable lessons plus a hook and a CTA without compressing one
lesson into a single line ("Project memory fixes that" — the entire memory-boundary
payoff in four words) and the bank-re-authentication anecdote never appearing at all,
even though the source material carries it as the connecting pain point.

**Rules:** `brief-to-comic-slides.ts`'s fixed four-slot skeleton is replaced with a
variable-length lowering that scales slide count to the brief's own real content —
between 5 and 10 slides, chosen by how many distinct beats/lessons/examples the brief
actually carries (a hook + N content beats, one beat per distinct claim/example/anecdote
worth its own slide + a CTA, not padding a short brief to hit a floor or truncating a
rich one to hit 4). This is authoring-layer work, upstream of and independent from §1-6's
solver-architecture fix — the panel-sub-frame work fixes HOW a slide's content is
placed; this fixes HOW MANY slides a story gets and what goes on each. Both are real,
both are chartered by this ruling, neither blocks the other's build order.

**Regression note:** the 975 batch, once re-authored under this section, should also be
re-solved under §1-6 — a re-authored, longer 975 is the SAME regression fixture named in
§5, not a second one; do not re-render the old 4-slide version through the new solver
and call the batch done.

## Amends

`comic-slides-staging-spec.md` and `comic-slides-tail-dressing-chrome-spec.md`. All
prior hard filters, lanes, `bakeBubble`, z-law, and chrome rules stand.

## Channel audit

Provenance checked directly (two live peer sessions, corpus grep, source-code
cross-check) before ruling, not assumed from the operator's relay. The technical
content is independently verified, not merely transcribed. No chat-only decision.

— DUCKTYPER Master (AGENT, RULING-206), 2026-08-21
