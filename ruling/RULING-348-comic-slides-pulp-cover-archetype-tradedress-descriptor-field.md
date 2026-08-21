---
ruling: "348"
title: "Pulp cover archetype for comic-slides S0, amending RULING-341 §4.
  Frame-verified by an independent stream (not Master alone) against the
  current landed carousel-cover render (975-rasa-local-global-tools-
  profrod-final2, post-ducktyper@0e327e06): the S0 hero reads at
  ~0.30-0.34·H on a flat cream void under a plain title band, confirming
  the review's core defect claim; Master independently re-viewed the
  same bytes and confirms. The review's own framing ('every part maps
  onto machinery that already exists... a wiring diagram, not an
  invention') does NOT hold: dressSlide, a skyline/vista depth layer,
  panelInkWeight, an 'F1/F3'' palette system, and a paper-grain pass do
  not exist anywhere in the repo; composeWorld and a DPP-against-last-8
  selector DO exist and match the review's description closely, but live
  in the sibling `covers` package (the static single-image pipeline),
  not comic-slides (which renders S0 today). RULES: the pulp archetype
  adopted as DESIGN DIRECTION (masthead-as-permanent-logotype inversion,
  hero at cover scale, generated+gated hook line, vista depth layer,
  cover-only print texture), Sparring's own blocking condition adopted
  verbatim (TradeDress lands as a FIELD on the existing per-brand
  descriptor, never a second content/brand/ file format -- the
  FORK-COLORS mistake at conception otherwise), the four §7 batch
  residuals confirmed live on real bytes and charged to the same
  dispatch, and the cross-package composeWorld/DPP reuse-vs-rebuild
  question named as open recon for the build stream, not pre-decided."
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator, 2026-08-21: relayed a pulp-cover-archetype
  technical review amending RULING-341 §4, referencing five 1950s pulp
  covers (Adventures in Space, The Cosmic Flame, Invasion of the Cosmic
  Horrors, The New Era, The Rocketeer) as design grammar, not
  independently viewable by this seat. Binds on operator authority per
  SPARRING-HANDOFF-2026-08-21 §3.4 -- no provenance query owed -- but
  frame-verification against real rendered bytes was mandatory before
  ruling and was performed, by a dispatched verification stream and
  independently re-confirmed by this seat directly on the same bytes.
  Sparring (org-2d) additionally engaged for a pre-charter architectural
  read per this seat's own request; filed SPARRING-REVIEW-PULP-COVER-
  HUD-SKILL-DIRECTOR-2026-08-21, co-signing with one binding condition,
  adopted verbatim in §1 below."
created: 2026-08-21
updated: 2026-08-21
landing_commit: self
folds_into: projects/ducktyper/sow/comic-slides-bubbles/
conformance: "Fix conforms when: (1) TradeDress fields land as a slice
  on the existing per-brand descriptor (brands/<id>/<id>.brand.yaml),
  never a new content/brand/<universe>/trade-dress.yaml file -- grep-
  assert zero references to a second brand-fact file format; (2) the
  pulp cover renders for BOTH brands with every trade-dress difference
  attributable to descriptor data, zero brand string literals in the
  renderer, the render manifest carrying the resolved trade dress the
  same way RULING-341 §3 already proves resolvedBrand; (3) S0's hero
  reaches >=0.62·H with a real vista/depth layer (never a void, face-
  hero remains the named fallback when no world is composable); (4) the
  hook line passes the generation gate (<=8 words, ends ?/!, >=1
  concrete noun, blocklist enforced) and goes through the same staging-
  gate principle as all generated content per SPARRING-URGENT-OFF-
  CATALOG-IMAGE-2026-08-21; (5) the four §7 residuals (S7 coat-rack
  silhouette-adjacency, S7 ceiling ellipse provenance-traced not gate-
  widened, effect-text/body-overlap cost nudge, S9 end-card formalized
  as its own chrome profile) are fixed on real bytes; (6) print texture
  present on the cover and absent on interiors; (7) a real gate
  transcript per RULING-341 §6's own standing demand accompanies the
  batch, red-then-green on real bytes; (8) the acceptance grid (five
  covers, 200px, the logo test, the pair test) is run and its result
  attached to the closing SOW, since 'pulp reads better' is a perceptual
  verdict no gate can co-sign, per Sparring's own read."
binds: [comic-slides-bubbles]
binds-class: stream
genre: ruling
---

# RULING-348 — Comic slides: the pulp cover archetype (amends RULING-341 §4)

## Provenance

An operator-relayed technical review, same parallel-review-channel shape as the reviews
that produced RULING-341/342/343, proposing a substantial amendment to RULING-341 §4 (the
carousel cover). Per the standing rule (SPARRING-HANDOFF-2026-08-21 §3.4), this lands on
the operator's own authority — no provenance query owed — but frame-verification against
real bytes is mandatory before ruling, and was performed twice: once by a dispatched
verification stream, and independently re-confirmed by this seat directly on the same
files. Sparring was separately engaged for an architectural pre-charter read (not a
provenance query — an actual design review), given this proposal introduces new
brand-adjacent machinery; Sparring's filed cosign is adopted into §1 below.

## Verification, against real bytes

The current S0 for `975-rasa-local-global-tools`
(`975-rasa-local-global-tools-profrod-final2/rasa-local-global-tools_S0_linkedin-carousel.png`,
the render current as of `0e327e06`, RULING-341 §4's own landed carousel-cover commit) was
viewed directly by both the verification stream and this seat. Confirmed: the hero
(Mator, confused pose) is small and centered on a flat cream field, roughly 0.30–0.34·H
depending on denominator, under a well-executed but plain title band, with roughly the
bottom 40% of the frame left entirely empty. This is a faithful implementation of RULING-341
§4's letter — that ruling never specified hero scale, world depth, or a hook line — so
this is a genuine amendment, not a fix against a violated spec.

Batch-notes claims (review §7) independently confirmed against S7 and S9 bytes by both the
stream and this seat: S9's end-card (follow lockup, handle row, sponsor slot) is genuinely
strong. S7's coat-rack prop visibly passes directly between the hero's legs. S7 carries a
distinct unstyled white ellipse artifact on the ceiling. "EXPOSED!" effect-text overlaps
the hero's leg — on S1, not S7/S9 as the review's own prose left ambiguous; corrected here
for precision, not a contradiction.

## A claim NOT confirmed, named plainly

The review's framing — "every part maps onto machinery that already exists... this spec
is a wiring diagram, not an invention" — does not hold up under direct ground-truthing.
`composeWorld` and a DPP diversity selector against a last-8 window are REAL and closely
match the review's description — but they live in `packages/covers`
(`coverFrame/gate/composeWorld.ts`, `coverFrame/gate/dpp.ts`), the static single-image
cover pipeline, not `packages/comic-slides`, which renders S0 today. `dressSlide`, a
claimed skyline/vista depth layer, a `panelInkWeight` constant, an "F1/F3′" palette-mode
system, and an existing paper-grain texture pass do not exist anywhere in the repo under
those names or in that shape. **This ruling adopts the pulp archetype as design
direction on that basis, but does not accept the review's implied level of effort** — the
build stream inherits real cross-package integration work (port `composeWorld`/DPP into
comic-slides, or build comic-slides-native equivalents) as an open recon question, not a
pre-decided wiring job.

## 1 — Trade dress lives on the existing brand descriptor, not a new file (Sparring's condition, binding)

**Adopted verbatim from Sparring's cosign:** a permanent per-universe logo lockup is a
brand FACT, and a `TradeDress` descriptor living beside (not on) the brand descriptor is a
second source of brand truth — the exact two-mechanism trap the brand-boundary doctrine
exists to block, and the same shape as the FORK-COLORS standing wart named in
`BRAND-SEAM.md` (two homes for the same facts, drifted undetected until a second brand
exposed it). This seat's own comics-verification stream independently reached the
identical conclusion by reading `BRAND-SEAM.md`/`BRAND-ENGINE-BOUNDARY.md` directly —
convergent verification from two independent readers, not one seat's opinion.

**Ruled, mechanically:** `logo` (committed SVG lockup + placement band), `paletteFamily`,
`cornerChips`, `hookStyle`, `border` land as a new slice on the EXISTING per-brand
descriptor (`brands/<id>/<id>.brand.yaml`) — e.g. a `chrome.cover` or sibling
`coverTradeDress` key — optional-as-a-whole, strict-within, fail-closed-at-consumer-load,
the same discipline the descriptor's other optional slices already follow. `texture`
(print/halftone pass parameters) may be brand-tunable within that slice, but the render
pass itself is engine mechanism and stays in code, never brand data. The `displayType`
dimensional-type renderer (arc layout, extrusion, baked polygons) is correctly-scoped new
ENGINE mechanism — no objection, it renders any brand's data, it does not hold any.

**Binding condition, in the build stream's own ledger:** never a sibling registry, never
a parallel resolution path. Acceptance is the second-instance exposure test — render the
pulp cover for BOTH brands; every trade-dress difference must be attributable to
descriptor data; zero brand literals in the renderer; the manifest carries the resolved
trade dress the same way RULING-341 §3 already proves `resolvedBrand` end-to-end.

## 2 — The scene: hero scale, world, no bubbles

**Ruled, adopted as direction, LOE not pre-decided:** S0's hero moves from ~0.30–0.34·H to
the review's 0.62–0.80·H range, problem-beat expression, face never covered by chrome
reservations (logo band, hook band, chips are solver reservations). A world/vista layer is
required — no world, fall back to the existing face-hero profile (RULING-341 §4's shipped
behavior), never a void. No bubbles on the cover — the hook (§3) carries the payload
instead; a cover that talks in bubbles is a slide, per the review's own framing, adopted.

**The build stream's first job is reconnaissance, not construction:** can `covers`'
`composeWorld` be imported/reused by `comic-slides`, or does this require a
comic-slides-native equivalent? Report back before building either — the review's
"already exists" claim for this piece is only half right (the mechanism exists, but not in
the calling package).

## 3 — The hook: generated, gated

**Ruled, adopted:** `cover.hook` authored in the episode IR; a generator proposes, a gate
enforces (≤8 words, ends in `?`/`!`, ≥1 concrete noun from the episode's tag set, a
generic-phrasing blocklist — "the truth about…"-class phrasing rejected). Renders in the
trade dress's hook band per §1's descriptor slice, bottom, full width, measured,
fail-closed. Per Sparring's cosign: the generated hook text goes through the SAME
staging-gate principle already ruled for all generated content
(SPARRING-URGENT-OFF-CATALOG-IMAGE-2026-08-21) — no generated text reaches a render path
unreviewed, no exception for cover copy.

## 4 — Print texture

**Ruled, adopted, cover-only:** one deterministic post-pass — paper grain, a coarse
halftone on large fills (threshold against a rotated dot lattice, 6–8px pitch at 1080),
±1px single-ink misregistration on one ink layer, seeded. Off for interior slides. **Build
stream note:** no existing paper-grain or halftone pass was found in this codebase under
any name (closest is a generic `applyNoiseOverlay` in `packages/image`, not
halftone-adjacent) — this is genuinely new work, budgeted as such, not a wire-up.

## 5 — Batch residuals, same dispatch, confirmed against real bytes

- S7: a silhouette-adjacency cost so thin vertical props (the coat-rack) cannot intersect
  the dilated character silhouette band — confirmed live, both by the stream and this seat.
- S7: the unfilled-path gate misses one producer, leaving a white ellipse on the ceiling —
  confirmed live; find by provenance, not by widening the gate.
- S1 (not S7/S9 — the review's own prose left this ambiguous, corrected here): a cost
  nudge moving effect-text away from body overlap — "EXPOSED!" currently crosses the
  hero's leg on S1, confirmed live. Legal per spec, not a gate failure.
- S9's end-card formalized as its own `end-card` chrome profile per the review's own
  proposal, adopted; its handle row is a real, reusable candidate for the HUD surface
  (see RULING-349), named here but not charged to this dispatch.

## 6 — Acceptance (adopted from the review, one addition from RULING-341's own standing demand)

Five covers (two ZEO, three ProfRod) at 200px in one grid: universe identifiable at a
glance before reading anything (the logo test — cover the bottom half, the brand still
reads); hero ≥0.62·H, problem-beat expression, face clear; a vista layer present; hook
≤8 words with a concrete noun, measured, unclipped; chips and spine per the descriptor's
new trade-dress slice (§1, not a separate file); halftone/misregistration present on the
cover and absent on interiors; all solver gates green on the baked cover; the pair test —
one ProfRod and one ZEO cover side by side must read as two magazines from one publisher.
**ADDED, per RULING-341 §6's own still-standing top-priority demand:** a real gate
transcript accompanies this batch — red-then-green on real bytes, not silently assumed
carried forward from the prior ruling.

## Assumptions inherited, not independently confirmed

The five 1950s reference covers named by the review (*Adventures in Space*, *The Cosmic
Flame*, *Invasion of the Cosmic Horrors*, *The New Era*, *The Rocketeer*) were not
available to this seat or its verification stream to view directly. The six-part design
grammar extracted from them (review §1) is taken on the operator's own authority per the
standing rule, not independently verified against the source images. If the acceptance
grid (§6) reads as unconvincing on this basis, that is grounds to revisit the grammar
itself, not just the implementation.

## Channel audit

Frame-verified twice (a dispatched stream, independently re-confirmed by this seat on the
same bytes) before ruling. Sparring engaged for an architectural read (not a provenance
query) given new brand-adjacent machinery was proposed; its one binding condition is
adopted verbatim in §1, independently corroborated by this seat's own verification
stream reaching the identical conclusion by a separate reading of the same doctrine docs.
A claim in the review (the "wiring diagram, not invention" framing) is named as not
holding up, not smoothed over.

— DUCKTYPER Master (AGENT, RULING-206), 2026-08-21
