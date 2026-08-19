---
ruling: "307"
title: "Comic slides bubble layout solver (Sparring's design): the current push-off-
  collision placement is diagnosed as structurally wrong (post-hoc repair on a
  representation that allows the bad state) and replaced with a real constraint solver
  -- hard exclusions as FILTERS, a solver with MORE degrees of freedom than the bubble
  (the character box moves too), and FAIL-CLOSED when nothing passes, never a shipped
  head-covering bubble. Character anchors derived once from existing PNG assets
  (explicitly does not depend on the not-yet-arrived vector body parts). Carousel
  composition gets its own archetype+DPP variety gate, reusing the covers DPP
  machinery. ADOPTED IN FULL and chartered as a new stream, comic-slides-bubbles,
  DISPATCHED NOW -- confirmed zero file-path overlap with every other in-flight or
  held stream this session"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator, live in-session 2026-08-19, relaying Sparring's own filed
  comic-slides bubble-solver design, with explicit instruction: this one can start
  immediately, run in parallel with the in-flight covers work"
created: 2026-08-19
updated: 2026-08-19
landing_commit: self
binds: [comic-slides-bubbles]
binds-class: stream
conformance: "comic-slides-bubbles's first SOW exists, carries a done_when matching
  this ruling's s2 scope, and cites this ruling"
genre: ruling
---

# RULING-307 — comic-slides bubble layout: a real solver, dispatched now

## 0 — provenance and the diagnosis, preserved because it is the actual argument

Sparring reviewed a real fixture (`974-fixture-profrod-one-register-slides`, slides
S1-S4, LinkedIn 1:1 carousel) and named five real, specific failures — S3's bubble
covering the entire head with only the mouth visible and the tail pointing away from
the speaker; S1/S4's tails pointing at empty air with the bubble clipping the frame
edge; all four slides sharing the same character position/scale/expression, reading as
one image repeated; a translucent grey card floating over the character's chest, a
z-order bug. **The root-cause diagnosis is the actual ruling, not just the symptom
list**: "the current anti-collision fails, structurally... It places the bubble and
then pushes it off the character. That is post-hoc repair on a representation that
allows the bad state... The fix is not a better pusher." This is adopted as binding
reasoning, not merely a bug list to close ad hoc.

**Ruling, restated because it is the crux**: "bubble placement is a constraint
problem, not a GP problem. GPs enter only for outline texture, taste, and variety." A
future implementer who reaches for a GP to fix a placement failure has misread this
design.

## 1 — the design, adopted (Sparring's own structure, preserved in full)

**Character anchors, derived once, committed as data, no vector dependency.** A small
JSON per variant (`tight`/`head`/`body` boxes, a `mouth` point, `facing`) derived from
the existing full-body PNG alpha channel via a documented, deterministic procedure
(erode by the cut-line width, row-width profile to find the neck pinch, facing from
head-vs-body centroid offset). Explicitly stated to NOT depend on the not-yet-arrived
Recraft vector assets — "This spec does not depend on vector body parts... When
Recraft vectors arrive, only §1 is regenerated." A one-hour operator review pass
corrects the few wrong derivations via a contact sheet; **hand-corrected anchors are
never overwritten by a re-derive** (`source: 'derived' | 'hand'`, checked before
writing). A missing anchor file for a variant used in a slide is a BUILD ERROR, never
a silent default to the bbox centre — named explicitly as "how tails point at air."

**The solver itself**: hard constraints (H1-H8) as FILTERS that discard a candidate
outright — bubble-vs-head-hard-box overlap, frame-safe containment, inter-bubble
overlap and tail-crossing for two speakers, reading-order, bubble-area ceiling,
character-clipping, and prop z-order (the S1 grey-card bug). Soft costs (seven
weighted terms — tail-to-mouth distance, body overlap, edge proximity, a
bubble-to-character area ratio band, line count, archetype-scale preference, an
empty-quadrant penalty) rank only the SURVIVORS of the hard filter, never substitute
for it. The solver's own degrees of freedom explicitly include the CHARACTER's x-slot
and scale, not just the bubble — Sparring's own failure-mode list names "only the
bubble moves" as a first-class mistake to avoid, since long text has no escape valve
otherwise. Fail-closed: zero passing candidates is a build error naming which
constraint killed the most candidates (`diagnose()`), never a silent worst-choice
ship. Candidate spaces are small enough (432 single-speaker, ~10⁴ worst-case
two-speaker) for exhaustive enumeration — "no optimizer" needed.

**Bubble geometry**: a compass-ring of candidate tail-base anchors around the head's
hard-exclusion box, real text measurement (not character counting) for bubble sizing,
a tail whose tip is clamped to STOP at the head-exclusion boundary (never enters the
head box) with a cubic-Bézier gentle-S shape and no wobble — "Wobble on the tail" is
named as its own failure mode, distinct from the outline's own periodic-GP texture
(§3.4/§6.1), which is the ONE place a GP legitimately enters this module, reusing the
exact periodic-RFF mechanism `RULING-303`'s own covers work already proved out
(same function, same seed-hashing convention).

**Carousel composition**: five named archetypes (`wide`/`two-shot`/`close-up`/
`text-forward`/`cta`) with their own scale/slot rules, a binding rule that slide 1
obeys the COVER rules (hook legible, face large, no small-character-on-empty-field —
the exact defect class `RULING-303`'s own defect-pass work is fixing in the covers
surface, named here as a cross-module consistency requirement, not a coincidence),
expression/pose driven by the SAME relevance-tag mechanism already wired for covers
(`RULING-304`) and screenwriter (`RULING-301`), and a DPP variety gate over
`(archetype, variant, x-slot)` across one carousel's four slides — explicitly reusing
the covers DPP gate code with a swapped feature vector, not a reimplementation.

**Preference-GP over layouts (§6.2)**: the SAME `PreferenceGP` class `RULING-304`'s
palette module built, applied to a third feature space now (the seven soft-cost
terms). This is the third confirmed reuse of that one class across three modules this
session (palette, and now bubble-layout-ranking) — a real, deliberate shared
investment, not incidental convergence.

## 2 — chartered scope, dispatched immediately (no hold)

Full nine-item build per Sparring's own §9 sequencing: anchor derivation + contact
sheet + operator review → single-speaker solver (fail-closed, hard filters, cost
ranking) → two-speaker rules → archetypes + tag-driven variant/expression + DPP →
periodic outline + tail geometry → the preference session over layouts. **Sparring's
own binding instruction, restated: "Step 2 is the one that ends the bubble saga. Do
not start §5 before it passes."** The single-speaker solver, re-rendering S1/S3/S4 to
either a correct layout or an honest `no-legal-layout` failure, is the gate before
carousel-level work (archetypes, DPP) begins.

Unlike `RULING-305`/`RULING-306`, **this ruling dispatches execution immediately** —
the operator's own explicit instruction this round, and confirmed safe: this module's
entire file footprint (`@sa/comic-primitives/layout`, `@sa/comic-primitives/bubble`,
`content/definitions/characters/*/variants/*.anchors.json`, `scripts/
derive-anchors.ts`) touches none of the paths any other in-flight or held stream this
session owns (`covers`/`covers-palette`'s own `packages/covers/`; `chiptune`'s
future `@sa/chiptune`; `hud-shorts-v2`'s future `packages/hud-sm-shorts` work) —
confirmed by direct grep before this ruling landed, not assumed from the operator's
own framing alone (the same discipline `RULING-304`'s own §3 applied when it found
the opposite result for a different module and held one step back).

## 3 — real infrastructure findings, checked before adopting (not assumed)

**The current, defective bubble-placement code is real and confirmed present**:
`packages/comic-primitives/src/{BubbleRenderer,SpeechBubble,organicBubbleBody}.tsx`,
plus `characterLayout.ts` and `packages/comic-slides/src/compositions/helpers/
layout.ts` as the likely real homes of the push-based collision logic Sparring's
review diagnoses. This module replaces/extends that code, it is not being built
against a hypothetical.

**The referenced fixture is real**: `content/protocols/
974-fixture-profrod-one-register-slides.md` exists, confirmed by direct file check —
Sparring's review is against real, on-disk content, not a synthetic example.

**Zero character-anchor JSON files exist today** — confirmed by a repo-wide search,
genuinely new data layer, nothing to migrate or reconcile.

**The covers DPP gate's real export surface was confirmed** (`packages/covers/src/
coverFrame/gate/index.ts`) as a going concern the carousel-variety work can genuinely
import from, per `RULING-303`/`RULING-300`'s own merged code (`c03d4c60`) — the reuse
claim in §5's placement table is grounded in a real, already-shipped module, not
aspirational.

**Not independently traced line-by-line**: the exact current push-based
anti-collision algorithm's own implementation detail. Sparring's diagnosis (post-hoc
repair, treats overlap as a cost not a filter) was adopted on the strength of the
five concrete, named symptom cases against the real fixture, plus confirmation that
the relevant files genuinely exist and plausibly house that logic — full algorithmic
tracing is properly the implementing stream's own recon at dispatch time, not
something this ruling needed to redo to charter a fix whose failure symptoms are
already well-evidenced.

## 4 — placement (Sparring's own table, binding)

| Concern | Where |
|---|---|
| Anchor derivation script + contact sheet | `scripts/derive-anchors.ts` |
| Anchor JSON | `content/definitions/characters/<id>/variants/*.anchors.json` |
| Candidate enumeration, hard filters, cost, solver | `@sa/comic-primitives/layout` — pure, React-free subpath export (explicitly closes a named prior finding that `@sa/comic-primitives` welds geometry to the React tree) |
| Bubble rect, tail, outline | `@sa/comic-primitives/bubble` (pure) |
| Archetypes, weights, gutter, margin, ratio band | descriptor data |
| DPP + PreferenceGP | existing packages, reused not reimplemented |
| Renderer | thin: receives a `Layout` with baked polygons, draws it |

## 5 — tests (Sparring's own §8, binding, do not weaken)

Anchor invariants (`head ⊂ body ⊂ tight`, `mouth ∈ head`) for every variant, and
hand-corrected files surviving a re-derive. **S3 regression**: its real inputs must
produce zero head overlap or fail with `no-legal-layout` — never the currently-shipped
image. **S1/S4 regression**: tail tip within `gutter` of the head-exclusion boundary
on the mouth side. Frame containment for every aspect. Two-speaker reading-order and
non-crossing tails. Fail-closed with a named diagnostic (H1 on a 4-line/wide/close-up
case with no split allowed). Carousel diversity (≥3 archetypes, ≥3 variants, no
consecutive identical x-slot across four slides). Z-order (a fronted prop fails H8).
Determinism. Outline closure (no seam, amplitude ≤4px).

## 6 — what this ruling does NOT do

Does not block on the Recraft vector assets — explicitly named as unnecessary for
this entire module. Does not touch `packages/covers/`, `packages/screenwriter/`, or
`packages/hud-sm-shorts/` — confirmed zero overlap. Does not authorize starting
carousel-level work (§5 of the design, archetypes/DPP) before the single-speaker
solver (§9 step 2) passes its own S1/S3/S4 regression — Sparring's own sequencing
instruction is binding, restated in §2 above.

## CHANNEL AUDIT

Read Sparring's design in full before ruling. Independently verified before adopting:
the three real bubble-component files and two layout-helper files in `@sa/
comic-primitives`/`@sa/comic-slides` (direct file search, confirming this is a real
replacement of real existing code, not a green-field invention against a strawman).
The referenced fixture's real existence (direct file check). Zero existing anchor
JSON files (repo-wide search). The covers DPP gate's real, current export surface
(direct read of `gate/index.ts`) — the third confirmed instance this session of
grounding a "reuse existing infrastructure" claim in actually-checked bytes rather
than trusting the citation. File-path overlap with every other in-flight/held stream
this session checked and confirmed zero, which is what allows this ruling to
dispatch immediately rather than hold or sequence behind anything, unlike
`RULING-304`'s own partial hold for a different module. NOT independently traced: the
current anti-collision algorithm's own exact implementation — named honestly as the
implementing stream's own recon, not re-derived here.

— DUCKTYPER Master, 2026-08-19, ratifying Sparring's design, dispatching immediately
