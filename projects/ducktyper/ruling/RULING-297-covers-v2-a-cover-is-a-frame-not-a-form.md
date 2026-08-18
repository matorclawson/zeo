---
ruling: "297"
title: "Covers v2, superseding RULING-294/295's slot-form architecture in full: a cover is
  a hero frame rendered by the SAME engine that renders episodes (one-frame IR through
  compile(), same renderer, same pipeline), with typographic chrome laid over it -- not a
  template filled from a subject-glyph library. Names the real cause of v1's sameness (no
  novelty MECHANISM, only a hope) and charters the fix: 6 composition archetypes, real
  staged scenes from existing world/dynamics/atmospherics machinery, character-variant and
  expression rotation, chrome restored to full weight, and -- the piece v1 structurally
  lacked -- a feed-distance gate that makes a too-similar cover a BUILD ERROR, not a
  reviewer's later complaint"
authority: operator
scope: "project:ducktyper"
status: ACTIVE
supersedes: RULING-294-covers-slot-based-thumbnail-redesign-chartered.md, RULING-295-covers-one-grammar-four-format-dialects-plus-wide-render-sweep.md
requested_by: "operator, live in-session (2026-08-18), marked URGENT: a fourth relayed
  design document, explicitly framed as v2 superseding the prior slot-template spec in
  full, diagnosing why RULING-294/295's own correctly-executed slot mechanism still
  produced 20 covers that read as one cover (no novelty-forcing mechanism; a 6-glyph
  subject library; chrome under-weighted; character boxed; cream-void backgrounds) and
  giving a concrete, buildable alternative architecture"
created: 2026-08-18
updated: 2026-08-18
landing_commit: self
binds: [covers]
binds-class: role
conformance: "the next covers SOW ships, in the sequenced order s6 specifies (step 1 alone
  is named as fixing most of the problem -- land it first, prove it, before the rest):
  (a) covers wired through the SAME compile()/render pipeline episodes already use -- a
  cover brief becomes a one-frame IR, same schema class as an episode moment, rendered by
  the SAME renderer at 9:16/1:1/16:9; the standalone episodeCover-specific renderer this
  ruling's own predecessor (RULING-294/295) built is retired in favor of this, not run
  alongside it; (b) the 6-glyph SubjectDevice library (covers-SOW-11) is DELETED as a
  cover-subject source -- a real staged scene from the episode's own world/IR (or, at
  minimum, a real frame still from the episode's own render) replaces it, never an icon;
  (c) 6 composition archetypes (face-hero/scene-hero/object-hero/split/silhouette/
  text-hero) x 3 aspects = 18 real geometries, chosen per-cover not fixed per-format;
  (d) chrome (category/FILE No/wedge) restored to FULL weight, explicitly reversing
  RULING-294 Sec3's 'shrink chrome' instruction, which this ruling names as a real, concrete
  mistake, not a matter of taste; (e) the character sticker's rounded-rect frame box is
  removed -- character sits in the rendered world with its own cut-line and a soft ground
  shadow; (f) a feed-distance gate (CoverSignature: archetype/dominantHue/
  characterVariant/expression/world/phash) that REJECTS a build -- with a stated reason,
  feeding back into a deterministic re-roll -- if a new cover is too close to the last N
  covers on ANY of the named axes; this is the mechanism v1 structurally lacked and is not
  optional scope; (g) the s7 acceptance bar is met and operator-judged on a real batch: the
  grid test, the 'have I watched this' test (named explicitly as the operator's own stated
  failure and therefore the real acceptance criterion), the deck test, title legibility,
  badge-reserve clearance, byte-identity, and a fixture test proving the feed gate actually
  rejects a deliberately-duplicated cover"
genre: ruling
---

# RULING-297 — a cover is a frame, not a form

## 0 — what v1 got right and what it got wrong (read before building anything)

RULING-294/295's slot-based system (`covers-SOW-10`, `covers-SOW-11`) was built and merged
correctly against its own spec, gated 4x, real-rendered, real-viewed by Master before
merging. **This is not a claim that the work was sloppy.** It is a claim that the SPEC was
wrong in a specific, nameable way: it asked for uniqueness without ever building a mechanism
that FORCES uniqueness. "Uniqueness must come from subject, not decoration" (RULING-294 §2)
was a rule stated in prose; nothing in the shipped system made violating it impossible or
even difficult. The result, exactly as the operator found: a 6-glyph subject-device library
(`packages/covers/src/episodeCover/subjectLibrary.ts`, `designs/SubjectDevice.tsx`) reused
across 24 episodes, a boxed character sticker in a cream void, and chrome shrunk to the
point of inertness.

**Root causes, so they are not repeated in v2:**

| v1 instruction | What it produced | Why |
|---|---|---|
| "Uniqueness from subject slot" | A 12-device icon library, reused | No novelty gate — cheapest thing that renders wins |
| "Composition before texture, backgrounds later" | Cream void, 24 times | Background IS composition at thumbnail scale; the void was itself the sameness |
| "Shrink the chrome" (RULING-294 §3) | Inert chrome | The archival system was the strongest identity signal available and was told to get quieter |
| "Face bust, 30% of frame" | Identical crop/pose/expression in a rounded box, 24 times | One expression of ~50 real variants was ever used; the box reads as a pasted sticker |
| One slot geometry per aspect | One layout, 24 times | Twenty covers on one grid is a template regardless of what fills it |

**Kept from v1, correctly, not thrown out:** the 3–5 word / ≤28-char title ceiling enforced
as a build-time typed failure (`displayTitle.ts`); the `badgeReserve` platform-UI exclusion
zone, asserted in code; per-aspect reflow rather than crop-between-aspects; the face must be
present and large; all randomness baked and byte-reproducible per episode; the 200px viewing
test as the real acceptance condition. **RULING-294's own geometry-correctness discipline
(the badgeReserve intersection assertion, the amended 1:1/4:5 tables) is not undone — the
mechanism moves, the discipline doesn't.**

## 1 — the reframe

**A cover is a hero frame rendered by the engine, with typographic chrome laid over it.**
Not a template filled from slots. The engine already renders scenes — living backgrounds
(`@sa/atmospherics`), dynamical-system fields (`@sa/dynamics`: `attractors`/`flowfields`/
`composition`/`koopman`, confirmed present in this repo, not aspirational), weather,
staged characters, world sets, diagrams. **A cover is one more scene — one frame, composed
through the same IR and the same deterministic pipeline every episode already uses.**

```
cover brief (episode id, world, palette, archetype, character variant, expression, hook)
   |
   v  compile() -- a one-frame IR, same schema class as an episode moment
cover IR
   |
   v  render at 9:16, 1:1, 16:9 -- the SAME renderer as episodes
hero frame x3
   |
   v  chrome overlay (category / FILE No / wedge / title on scrim / curiosity mark)
   v  texture pass (grain, contour, blue-noise, field -- @sa/motion's matern.ts already
      built this session's own residual-motion work; reuse, don't rebuild)
   v  feed-distance gate -- reject if too close to the last N covers (the mechanism v1 lacked)
   v  operator eye
cover x3
```

**Consequence, stated plainly because it is the actual architectural claim: the standalone
cover renderer is retired.** Covers are episodes with one frame. Every future improvement to
the engine's scene depth improves covers automatically; every cover is as rich as the show
itself, because it IS the show's own rendering path, not a parallel system that has to be
separately kept rich.

## 2 — the reference bar

"Ultra polished, lead magnet for a four-figure cohort" means the house style is:

- **Full-bleed colour world.** No neutral background as a default; cream is one world among
  several, not the fallback.
- **One staged subject at dramatic scale.** Either the character is enormous and cropped by
  the frame, or small within a vast world. Scale CONTRAST is the mechanism, and it must
  alternate — not settle on one scale choice repeated.
- **A face doing something** — reacting to the subject in-frame, not smiling at the camera
  neutrally.
- **Title on a plate or scrim**, high contrast, 3–5 words — the one guaranteed-legible
  element (kept from v1).
- **A visible unresolved thing** the viewer cannot explain from the title alone.

Test: if it could be a slide from a deck, it is not finished.

## 3 — the axes of variety (existing machinery only, named per-axis)

**Background.** `@sa/atmospherics`'s living backgrounds + `@sa/dynamics`'s field
generators + the brand palette. Full bleed, not a cream default; rotate the brand's colours
as dominant field colour across consecutive covers — 20 covers should show ≥5 distinct
dominant hues. Sample the dynamical texture once from `hash(episodeId, 'cover-bg')`, bake
it (same freeze-time-neutrality discipline this repo already holds elsewhere, e.g.
RULING-091 §3a).

**Scene.** The subject is a staged scene drawn from the episode's own world/IR, or at
minimum a real still from the episode's own render — never a decorative icon.
**`packages/covers/src/episodeCover/subjectLibrary.ts` and `designs/SubjectDevice.tsx` are
deleted as a cover-subject source per this ruling's own conformance (b).** If a genuinely
staged per-episode scene isn't buildable yet for some episode, render a still from that
episode instead of falling back to a device — a real frame beats an icon in every case.

**Character.** Rotate variants — 20 covers should use ≥10 distinct character variants
(exact variant count/registry to be confirmed by the dispatched stream against real bytes,
not assumed from this ruling's own estimate). Expression must react to the subject
(alarmed/puzzled/delighted/etc.) — neutral is one option among several, not the default.
Scale is a real per-cover choice: huge-and-cropped (head fills ~60% of a 9:16 frame,
deliberately cut by the frame edge) or small-in-a-large-world (~15%) — alternating between
the two is most of what makes a feed read as varied. **No frame box around the character**
— sticker sits in the rendered world with its own cut-line and a soft ground shadow, not a
rounded-rect border (the v1 box is explicitly named as reading "pasted").

**Composition — 6 archetypes, chosen per cover, not fixed per format:**

| Archetype | Shape | Use |
|---|---|---|
| Face-hero | Character head enormous, cropped by frame, subject small near the face | Reaction-driven episodes |
| Scene-hero | Full staged world, character small within it, title on scrim | World/atmosphere episodes |
| Object-hero | One large native object dominates, character reacts from a corner | Concept/mechanism episodes |
| Split | Two halves, hard diagonal/vertical cut, before/after or A-vs-B | Comparison, bug/fix, ratchet |
| Silhouette | Character as dark shape against a bright field, subject glowing | Mystery/teaser |
| Text-hero | Title enormous, 50%+ of frame, character peeks from an edge | Provocative titles carrying alone |

Each archetype defines its own title-plate position, face slot, subject slot, badge
reserve, and type scale, per aspect — 6 × 3 = 18 real geometries. **RULING-294's own
badgeReserve-intersection-assertion discipline applies to every one of these 18** (§9's
process fix — the actual code check, not hand arithmetic — was already landed in RULING-294
and stays binding here).

**Chrome.** `@sa/brand`. Category label / `FILE №` / wedge or band return to FULL weight —
**this explicitly reverses RULING-294 §3's "shrink chrome ~60%" instruction**, named here as
a real, concrete correction, not a stylistic preference: chrome is the ONLY element that
stays constant across every cover, which is exactly why it can and should be strong — it is
the property/recognizability signal, and a quiet constant signals nothing. Chrome sits on
its own compositing plane above the rendered frame; it never participates in the scene
itself.

**Texture.** `@sa/motion`'s existing `matern.ts`/contour-adjacent machinery (built and
operator-approved this session for the residual-motion work, RULING-285/289) is the
reference implementation to extend, not a new mechanism: wedge/band edge perturbation via a
periodic-kernel Gaussian process over arc length (a few pixels, torn-paper not
ruler-straight); any scattered particles via Poisson-disk placement plus a correlated 2D
field over scale/rotation/opacity (uncorrelated jitter reads as a bug, per RULING-294 §5's
own already-established rule); low-opacity baked film grain over the whole composited frame,
unifying the rendered scene and the chrome overlay into one image. **Amplitude ceiling is
tight, tuned at 200px — RULING-294 §5's own already-established warning against reusing the
motion-tuning protocol unchanged stays binding.**

## 4 — title and hook (unchanged in mechanics, sharpened in intent)

3–5 words, ≤28 chars, enforced by a builder returning a typed failure (kept verbatim from
RULING-294 §3 / `covers-SOW-10`'s `displayTitle.ts` — do not rebuild this, it already
works). The title states the tension; the scene shows the evidence; the curiosity mark
points at the unexplained detail — three distinct jobs, not one element doing all three.
v1's actual title copy was good ("Why attention, really?", "The ratchet only tightens") —
keep that voice, this is not a copywriting critique.

## 5 — the feed-distance gate (the mechanism v1 structurally lacked)

Sameness must be **unconstructable**, not merely discouraged in prose. A cover is rejected
at BUILD TIME — before any operator review — if it is too close to recently-built covers.

```ts
interface CoverSignature {
  archetype: Archetype;
  dominantHue: number;   // 0-360, measured from the actual rendered frame
  characterVariant: VariantId;
  expression: Expression;
  world: WorldId;
  phash: bigint;          // 64-bit perceptual hash of the 200px render
}

// Reject (build error, stated reason) if ANY of:
//   same archetype as any of the last 3
//   same dominantHue (+/-20 deg) as any of the last 2
//   same characterVariant as any of the last 4
//   phash Hamming distance < 18 from any of the last 8
```

Thresholds are starting points to be tuned against real output — the SHAPE (multiple
independent axes, each a real rejection trigger, not a single loose check) is what's
binding, not these exact numbers. A rejection feeds back into the cover-brief stage for a
deterministic re-roll (`hash(episodeId, 'cover', attempt)` — same freeze-time discipline as
everywhere else in this system, attempt-indexed so re-rolls are still reproducible). This is
what turns "make them different" from a hope into a type-checked property.

## 6 — sequencing (do not reorder; step 1 alone fixes most of the problem)

1. **Delete the glyph library and the standalone cover renderer. Wire covers through
   `compile()` as one-frame IRs, rendered by the episode renderer.** Prove ONE cover renders
   from an episode's own richest real moment. Named explicitly: this step alone is expected
   to fix most of the sameness problem, because it forces every cover's subject to be real
   content, not a device selected from a finite library.
2. Six archetype geometries × three aspects. Chrome overlay plane. Title plate.
3. Character variant + expression rotation. Remove the frame box.
4. Background rotation: hue schedule + dynamical field, full bleed.
5. The feed-distance gate.
6. Texture pass (last, per RULING-294 §5's already-established composition-before-texture
   discipline, still binding).
7. Regenerate a real fixture batch (≥20, matching `covers-SOW-11`'s own real scale, not a
   single-fixture proof) and lay out as a 200px grid for operator review.

## 7 — acceptance (operator-judged, not self-certified)

1. **The grid test.** ~20 covers at 200px in a grid. Every cover must be nameable — sayable
   which episode it is without reading the title. Confusable pairs mean the feed-gate
   thresholds are too loose.
2. **The "have I watched this" test** — named explicitly as the operator's own stated
   failure mode and therefore the real, binding acceptance criterion, not a nice-to-have:
   shown to someone who has seen roughly half the episodes, they must be able to say which.
3. **The deck test.** No cover may read as a slide — full-bleed world, staged subject,
   reacting face, checked against every output.
4. Title legible at 200px, every cover, every aspect, across the darkest and lightest
   backgrounds the palette actually produces.
5. `badgeReserve` clearance on all three aspects, asserted in code (RULING-294 §9's real
   check, extended to all 18 archetype×aspect geometries).
6. Byte-identical across two builds of the same brief.
7. A fixture test proves the feed gate actually rejects a deliberately-duplicated cover —
   not just that the gate function exists, that it fires.

## 8 — what this does NOT do

Does not relitigate RULING-291's 3-repo-split sequencing hold — covers-first-then-split
stays binding, this ruling is still "the covers work" that gate is waiting on, just with a
corrected architecture. Does not touch `comicCover`'s live pipeline (still out of scope,
same boundary RULING-293/294/295 already drew — though note §1's "same renderer as
episodes" framing may eventually make this boundary worth revisiting; not decided here).
Does not mandate deleting `DossierRow`/`SignalSplit`/`SlotComposite`/`HeroSpotlight`/etc.
wholesale from the repo's history — they may be referenced for reusable chrome/geometry
ideas per §3's archetype table, but the standalone-renderer PATH they represent is retired
per conformance (a). Does not authorize skipping RULING-296's rename work or vice versa —
independent threads, no dependency.

## CHANNEL AUDIT

The operator's relayed v2 document is reproduced in substance throughout §§0-7, not
paraphrased into vagueness — the exact table, the exact archetype list, the exact
`CoverSignature` shape and rejection rules are preserved. Before filing, checked real bytes
for the claimed existing machinery: confirmed `@sa/dynamics` (attractors/flowfields/
composition/koopman), `@sa/atmospherics` (LivingBackground.tsx/registry.ts), and `@sa/motion`
(matern.ts, the same file this session's own RULING-285/289 motion-residual work landed and
the operator already approved) all genuinely exist in this repo, not aspirational —
`packages/dynamics/src` and `packages/atmospherics/src` initially read empty via a shell
`ls` alias artifact (a recurring, previously-documented quirk this session), corrected via
`/bin/ls` before trusting the negative result. The exact character-variant count (v1's own
"~50 variants" framing) was NOT independently verified to an exact number — named honestly
as unconfirmed, left for the dispatched stream to establish against real bytes rather than
asserted here.
