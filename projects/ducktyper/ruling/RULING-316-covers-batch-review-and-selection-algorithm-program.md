---
ruling: "316"
title: "Sparring's review of the 901/902/907/910/917/925/930 cover batch against
  the 930 reference bar, and the requested algorithmic program (pseudo-code) for
  polish/uniqueness/beauty in the cover selection pipeline. Verdict: one cover
  (930) at the bar, two near it, four failing -- panel-clip motifs (4), void
  scene-heroes (4), relevance misses (4/7), one crop-through-hand, one render
  artefact, three staircased fields. Structural read: EVERY scene-hero in the
  batch failed, every face-hero succeeded -- RULING-311's own scene-hero-disable
  item is not actually firing and should be a gate, not a reminder. Prescribes,
  with runnable pseudo-code: a pre-render assertCover() gate (panel-clip, void
  scene-hero, title/character intersection, crop-through-anchor, unmotivated
  weather, field-band contrast, chrome, orphan-path, phash-distance); a
  marching-squares field-vectorizer fix (linear interpolation removes the
  staircase); a Poisson-disk GP-thinned motif scatter to replace the
  region-with-contents pattern that keeps re-introducing the panel defect; and
  the full selection algorithm (filter for polish -> DPP for uniqueness ->
  Thompson-sampled preference-GP for beauty) with recommended defaults for
  every knob (lambda=0.5, tau anneals 1.0->0.3, sigma=0.7). Names a concrete
  20-cover acceptance bar for the next batch"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator: live in-session 2026-08-19, relaying a Sparring review
  round run outside this session's own peer-session channel"
created: 2026-08-19
updated: 2026-08-19
landing_commit: self
binds: [covers]
binds-class: stream
conformance: "the next covers dispatch's SOW carries a real ledger entry
  against §7's dispatch order, items 1-3 at minimum (assertCover panel-clip +
  void-scene-hero + crop-through-anchor gates; the marching-squares linear-
  interpolation field fix; the Poisson-disk motif scatter), each proven against
  a fresh re-render of the same seven-episode batch (901/902/907/910/917/925/
  930) or the twenty-cover batch named in §8, viewed directly -- not merely
  code-read. Items 4-6 (relevance-in-filter, the preference-GP selection
  algorithm, composeWorld/scene-hero re-enable) may be separately chartered
  follow-on work, named as such rather than silently deferred."
genre: ruling
---

# RULING-316 — the cover batch review, and the selection algorithm as a real program

## 0 — provenance, stated plainly

This ruling's own content is Sparring's review, relayed to Master by the
operator in this session rather than arriving via the peer-session-files-to-
`org`-main channel this session used for `RULING-314`/`RULING-315`. Master did
not independently re-verify the review's own render-batch measurements against
fresh pixels before filing (unlike `RULING-315`, where Master re-grepped
`RULING-310` directly before repeating a citation). The operator confirmed
directly, asked for provenance, that this is real Sparring output not yet
filed. Filed here as the ruling record per that confirmation. A future reader
should know this ruling's own chain-of-custody differs from `RULING-314`/`315`
even though its `authority:` field is the same.

**Open, not silently assumed:** the batch this review measures against real
rendered PNGs is not yet reproduced or independently re-viewed by Master as of
this filing. The dispatch this ruling charters (§ conformance) requires a
FRESH re-render regardless — so whether or not the original batch's exact
provenance is later clarified further, the next real dispatch's own evidence
stands on its own fresh pixels, not on this ruling's own unverified inheritance
of the original batch.

## 1 — Verdict

**One at the bar, two near it, four failing**, measured against the 200px
rubric (referenced as the handoff's own §5 — not itself present in this
corpus as filed; the rubric's substance is restated concretely per-cover
below, so the ruling is self-contained even where its own citation is not).

| Cover | Archetype | Call | Why |
|---|---|---|---|
| `930` | face-hero | **At the bar** | Dark ground, warm character, face ≈ 0.45·H, rain is *motivated* (episode is about weather), title plate clear of the head. |
| `925` | face-hero | Near | Face reads, title clear. Crop runs through the right hand; a stray black jagged glyph upper-left of the head (≈ x 190–260, y 490–560, a render artefact); plain gradient field, no atmospherics. |
| `902` | face-hero | Near | Chin-hand pose relevant to the episode — the relevance gate worked. Field is posterized but staircased (79% of edge pixels axis-aligned — contours lifted from the raw grid with no interpolation/smoothing). Full-width dark title plate has a hard horizontal seam at y≈400. |
| `910` | scene-hero | Fail | Small character (≈0.18·H); motif cluster clipped to a rectangle; pose irrelevant to episode subject; staircased field. |
| `917` | scene-hero | Fail | Diamond-tile wallpaper (already named in `RULING-311` §2.6); motif rectangle; pose irrelevant. |
| `907` | scene-hero | Fail | Motif rectangle — **fifth** review round this defect has appeared in; near-zero band contrast; unmotivated chalkboard; void. |
| `901` | scene-hero | Fail | Furniture-fixture episode with no furniture rendered; third chalkboard in seven; unmotivated rain; motif rectangle; void. |

Tallies across seven: panel-clip motifs **4** (target 0); void scene-heroes
**4** (target 0); relevance misses **4 of 7** (`901 907 910 917`); chrome
header **7/7** (working, keep it); crop-through-hand **1**; render artefact
**1**; distinct variants **5 of 7** (acceptable); posterized-and-staircased
fields **3** (`902 907 910`).

**The one structural read.** Every cover that failed is a scene-hero, and
every scene-hero in the batch failed. Face-hero is 3-for-3 this round (and
was 3-for-3 across `001`/`002`/`939` in an earlier round). `RULING-311`'s own
item 2 said disable scene-hero until a real world-set exists; it is still
firing. **This is `RULING-311` item 2 again, and it needs to be a hard gate,
not an instruction a dispatch can silently not implement.**

## 2 — the render gate: make the bad states unrepresentable

A pre-render `assertCover(ir, recent)` function over the baked cover IR, run
before the renderer sees it — a failing assertion is a build error with a
reason code, the same discipline the existing goldens already use. Full
pseudo-code (TypeScript-shaped, this corpus's own convention for
executable-shaped ruling prose):

```ts
// packages/covers/src/coverFrame/gate/assert.ts — runs on the CoverIR, before render
function assertCover(ir: CoverIR, recent: CoverManifest): void {

  // 2.1 Panel containers — the SHAPE is the offence, not the border.
  // Bordered or clipped, a rectangular cluster of motifs reads as a card
  // sitting on a background. Removing the border alone does not fix this.
  for (const layer of ir.layers.filter(l => l.kind === 'motif-scatter'))
    if (layer.clip !== 'canvas') fail('panel-container', { layer: layer.id, clip: layer.clip });
  if (hasRectangularDensityStep(ir, 3.0)) fail('panel-container-implicit');
  // sample motif density in a 6x10 grid; reject if any interior column/row
  // boundary has a density step > 3x (that step IS a rectangle, whether or
  // not it has a drawn border)

  // 2.2 Scene-hero needs a world — the actual root fix for §1's structural read
  if (ir.archetype === 'scene-hero') {
    if (!ir.world || ir.world.placedProps.length < 3) fail('scene-hero-void');
  }

  // 2.3 Title / character exclusion — hard, from baked rects
  if (intersects(ir.layout.titlePlate, ir.character.headRect)) fail('title-on-head');
  if (iou(ir.layout.titlePlate, ir.character.bodyRect) > 0.05) fail('title-on-character');

  // 2.4 Crop: every sticker anchor fully in or fully out, by margin
  for (const a of ir.character.anchors)
    if (partiallyInside(a.rect, ir.crop, marginPx = 12)) fail('crop-through-anchor', a.name);

  // 2.5 Weather only when motivated by real episode content
  if (ir.atmos?.kind === 'rain' && !(ir.tags.has('weather') || ir.world?.physical))
    fail('unmotivated-weather');

  // 2.6 Field contrast — adjacent bands must be distinguishable at 200px
  for (const [b1, b2] of adjacentBands(ir.field))
    if (deltaLOklch(b1.colour, b2.colour) < 0.08) fail('field-bands-indistinct');

  // 2.7 Chrome is a constant — already working 7/7, keep asserting it
  if (!ir.chrome.topBand || !ir.chrome.fileBadge) fail('chrome-missing');

  // 2.8 No stray geometry: every path belongs to a declared layer (catches 925's glyph)
  if (orphanPaths(ir).length > 0) fail('orphan-path', orphanPaths(ir)[0]);

  // 2.9 Feed distance — belt and braces on top of the DPP
  if (minHamming(phash(ir), recent.last(8).map(phash)) < 14) fail('too-close-to-recent');
}
```

Priority order: 2.1 and 2.2 close four of the seven failures on their own.
2.4 and 2.8 close `925`. 2.6 closes the staircased-field covers. Everything
else in this ruling assumes this gate exists and runs pre-render.

## 3 — the field: why it staircases, and the fix

`902`/`907`/`910` confirm a posterize pipeline is landed, but the marching-
squares step is running on the sampling grid without interpolation, and the
simplify/perturb steps are not visibly applied downstream. The result reads
as an 8-bit pixel-art upscale at 200px — a "mistake, not decision" read.

```ts
function vectorizeField(f: ScalarField, K: number, seed: number): BandPolys {
  const N = 192;
  const g = blur(sampleGrid(f, N), sigma = 0.03 * N);
  const q = quantiles(g, K);                              // quantile thresholds, not fixed
  return q.map((thr, k) => {
    const polys = marchingSquares(g, thr, { interpolate: 'linear' });
      // the missing flag: vertex = lerp along the cell edge by (thr-a)/(b-a),
      // not the cell corner. This one flag removes the staircase.
    return polys
      .map(p => rdp(p, eps = 0.003 * N))                   // simplify
      .map(p => chaikin(p, iterations = 2))                // optional corner-cutting polish
      .map(p => perturbContour(p, hash(seed, k, p.id), amplitudePx = 4))   // periodic RFF, unchanged
      .map(p => scaleTo(p, canvas));
  });
}
```

Test (amending the existing field-vectorizer fixture): at 200px, the
axis-aligned fraction of field edge pixels must be < 0.35 (measured baseline
on `902`: 0.79). Assert it directly in the fixture, not just eyeballed.

## 4 — motif scatter: the panel, solved as a point process

The motif rectangle keeps recurring (fifth round on `907` alone) because the
atmospherics component is architected as a *region with contents* — someone
keeps placing the region, bordered or not. Replace region+contents with a
point process over the whole canvas, masked by reservations, so there is
nothing left to put in a box:

```ts
function scatterMotifs(seed: number, reserve: Rect[], density: ScalarField, motifs: Motif[]): Placed[] {
  // density: an RFF GP field, lengthscale 0.3, mapped to [0.2, 1.0].
  const pts = poissonDisk(seed, canvas, rMin = 70, rMax = 220, accept: p => {
    if (reserve.some(r => inflate(r, 24).contains(p))) return false;   // title, head, badge, chrome
    return rng.uniform() < density.sample(p.x, p.y);
  });
  return pts.map((p, i) => ({
    motif: motifs[hash(seed, i) % motifs.length],
    at: p,
    scale: 0.6 + 0.6 * density.sample(p.x, p.y),
    rot: rng.uniform() * 2 * Math.PI,
    tint: bandColourUnder(p),                              // inherit the field band → reads as one surface
  }));
}
```

Hard-core (Poisson-disk) rather than uniform random: minimum spacing is what
stops clumps and gaps — what makes scatter look designed rather than random.
GP-thinned rather than uniform: a smooth density field gives the scatter a
direction without a boundary; uniform scatter reads as wallpaper. The
reservations are the same rects the layout module already bakes, so scatter
cannot collide with the title or head by construction.

## 5 — the selection algorithm: polish, uniqueness, beauty as three distinct objects

The three goals are not three weights folded into one score — they are three
different mathematical objects, and the balance comes from how they compose:

| Goal | Object | Mechanism |
|---|---|---|
| **Polish** | hard constraints | `assertCover` (§2) — survive or don't, never traded off |
| **Uniqueness** | set-level repulsion | DPP conditional gain against the last-8 manifest |
| **Beauty** | learned taste | preference-GP posterior over a cover feature vector, fitted from operator pairwise judgements |

Composition: **filter → relevance filter → DPP-weighted Thompson sample from
the beauty posterior.** Uniqueness enters as a prior weight on the sample,
beauty as the posterior, polish as the support set. Nothing beautiful can
violate polish; nothing unique can be irrelevant; beauty only ever ranks
candidates already legal and already distinct.

```ts
function selectCover(ep: Episode, recent: CoverManifest, gp: PreferenceGP, seed: number): CoverIR {

  // 5.1 Enumerate — the typed parameter space, never free-form
  let C = enumerate({
    archetype: ARCHETYPES.filter(a => a !== 'scene-hero' || worldSetAvailable(ep)),   // §2.2
    paletteMode: PALETTE_MODES, variant: VARIANTS, expression: EXPRESSIONS,
    scaleClass: ['huge-crop', 'medium'], fieldSeed: [0, 1, 2, 3],
  }).sampleCap(256, seed);

  // 5.2 Relevance — a FILTER, not a weight. Fallback is neutral, never random.
  C = C.filter(c => jaccard(tags(c.variant), ep.tags) >= 0.25 &&
                    jaccard(tags(c.expression), ep.tags) >= 0.2);
  if (C.length === 0) C = neutralCandidates(ep);

  // 5.3 Cheap polish pre-filter on the parameter tuple, before any render
  C = C.filter(c => paletteFilters(c.paletteMode, c.variant));

  // 5.4 Uniqueness — DPP conditional gain vs the last 8 shipped
  const L = kernel(recent.last(8), C);                    // L_ij = q_i q_j exp(-||phi_i-phi_j||^2 / 2*sigma^2), sigma~0.7
  const gain = C.map(c => det(L.sub([...recent, c])) / det(L.sub(recent)));

  // 5.5 Beauty — Thompson sample from the preference GP, seeded per-episode (deterministic)
  const f = gp.sampleFunction(hash(seed, 'thompson'));
  const beauty = C.map(c => f(features(c)));

  // 5.6 Combine: softmax over beauty + lambda*log(gain), take top 4 for full render
  const logit = C.map((_, i) => beauty[i] / tau + lambda * Math.log(gain[i]));
  const top4 = argTopK(logit, 4);

  // 5.7 Render the four, run the hard gate (§2), score the rendered result
  const rendered = top4.map(c => render(c, ep)).filter(ir => passes(assertCover, ir, recent));
  if (rendered.length === 0) fail('no-legal-cover');      // fail closed; never least-bad
  const best = argmax(rendered, ir =>
      0.35 * faceAreaAt200px(ir) + 0.25 * titleContrast(ir) +
      0.20 * saliencySeparation(ir) + 0.20 * phashDistanceToRecent(ir, recent));
  return { ...best, alternates: rendered.filter(r => r !== best) };   // A/B alternates for free
}
```

**Knob defaults.** `lambda` (uniqueness vs beauty) = 0.5 — at λ→0 the feed
converges on one favourite look; at λ→∞ it is maximally varied regardless of
taste; 0.5 means a candidate must be roughly e² more distinct to overcome one
SD of lower predicted beauty. `tau` (exploration) = 1.0 while the GP has
under 50 pairwise judgements, annealing to 0.3 past 200 — Thompson sampling
makes exploration automatic without a separate schedule to hand-tune. `sigma`
(DPP bandwidth) = 0.7, unchanged from the existing DPP spec.

**Feature vector for the preference GP:** the DPP's own φ plus rendered
proxies — `[onehot(archetype), onehot(paletteMode), hueSinCos, onehot(variant),
onehot(expression), scaleClass, faceArea200, titleContrast, fieldBandCount,
motifDensityMean]`. ARD Matérn-5/2 kernel over continuous dims, Hamming-style
over one-hots. ~12 dims — the GP is trivial at this size.

**Preference session:** show the operator four rendered alternates two at a
time; record `(winner, loser)`; update via probit likelihood. Twenty sessions
of four pairs (~10 minutes) is enough to move the model off uniform. CTR, if
it arrives later, becomes a second weaker observation channel on the same GP.

**Optional refinement, explicitly NOT a default:** an Ornstein-Uhlenbeck
process on palette-mode hue across episode index (θ≈0.3/episode, ~3-episode
memory) would make the feed read as one house with a slow mood rather than
maximally jumpy — a real trade-off (coherence up, peak distinctness down).
Recommended: **off** until there are twenty covers in the manifest to look at
as a grid and the operator can make that call by looking, not by default.

## 6 — scene-hero: what "a world" means algorithmically, for re-enable

Do not re-enable scene-hero until this exists. Applies the comic-slides
staging model (ground plane, depth lanes, x-slots) to the cover:

```ts
function composeWorld(ws: WorldSet, char: Character, reserve: Rect[], seed: number): World {
  const lanes = ['far', 'mid', 'near'];
  const props = poissonDisk1D(seed, xSlots = 5, rMin = 1)
      .flatMap(x => lanes.map(l => ({ lane: l, x, prop: ws.pick(l, seed) })))
      .filter(p => !reserve.some(r => r.intersects(footprint(p))))
      .filter(p => zOrder(p) < zOrder(char) || !footprint(p).intersects(char.headRect));
  if (props.length < 3) return null;                     // caller falls back to face-hero — never void
  return { placedProps: props, floor: ws.floor, horizon: laneY('far') };
}
```

A floor line and a horizon are what make "small in a vast world" read as a
world rather than a void. `901` (the furniture fixture episode) should
produce a floor with an armchair, a lamp, and a bookshelf across three lanes,
character in the near lane, title in the upper band. Until `composeWorld`
returns non-null for an episode, the archetype gate (§5.1) excludes
scene-hero for it — this is the concrete mechanism behind `RULING-311` item
2's own instruction, closing the gap §1 found still open.

## 7 — dispatch order

1. `assertCover` §2 — items 2.1, 2.2, 2.4, 2.8 first. Turns four fails into
   four rejections-with-reason, the correct intermediate state.
2. Field fix: `interpolate: 'linear'` in marching squares + RDP + Chaikin
   (§3). Assert the axis-aligned fraction in the fixture.
3. Motif scatter as GP-thinned Poisson-disk with reservations (§4). Delete
   the region-with-contents component entirely — that is what stops it
   recurring a sixth time.
4. Relevance filter in candidate enumeration (§5.2) — the content tag files
   already exist; three chalkboards in seven says this is still a rotation,
   not a filter.
5. Preference session UI + `PreferenceGP` wiring (§5). After this the beauty
   axis learns from the operator instead of running on a constant.
6. `composeWorld` (§6); re-enable scene-hero only behind it.

Items 1-3 are presentation/gating and should lift this batch's own shape to
five or six at-bar without touching the schema. Item 5 is where "beautiful,
programmatically" actually starts.

## 8 — acceptance bar for the next batch

Twenty covers, 5×4 at 200px. Zero panels (bordered or clipped). Zero
scene-heroes unless `composeWorld` produced a floor and ≥3 props. Zero
staircased fields (axis-aligned fraction < 0.35). Zero crops through a hand.
Zero orphan paths. Every variant/expression tag-matches its episode; no
variant appears more than twice in twenty. At least four palette modes, at
least six covers in the dark-ground-warm-character mode. Chrome on all
twenty. At least five at the level of `930`.

## 9 — what this does NOT do

Does not reopen the dissented "910 boxed panel" claim from an earlier round
as re-litigated — this ruling's own `910` finding (motif-cluster-clipped-to-
a-rectangle) is a fresh, independent measurement this round, named on its own
evidence, not a re-assertion of the earlier dissented claim. Does not
mandate the Ornstein-Uhlenbeck coherence refinement (§5, explicitly optional,
default off). Does not itself re-enable scene-hero — §6 states the
precondition, it does not claim the precondition is met.

## CHANNEL AUDIT

This review's own measurements (pixel offsets, axis-aligned fractions, tally
counts) are Sparring's own, relayed by the operator rather than independently
re-measured by Master before filing — stated plainly in §0 rather than
presented as Master's own verification. The dispatch this ruling charters
requires a fresh re-render as its own proof, independent of whatever
provenance gap exists in the original batch. No claim in this ruling is
presented as Master-verified pixels; every pixel-level claim in §1/§3/§4 is
attributed to Sparring's own review, not restated as fact Master independently
confirmed.

— DUCKTYPER SPARRING (relayed via operator, filed by Master), 2026-08-19
