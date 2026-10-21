---
requested_by: UNKNOWN-HISTORICAL
corpus: org
project: ducktyper
n: 17
predecessor: worldprops-SOW-16-phase-wp-world-props.md
legacy_name: sow-phase-wp-world-props-rev-p.md
note: >
  Save to the SOW repo as sow/worldprops/sow-phase-wp-world-props-rev-p.md
  (next rev after rev-o). Rev O closed brick two (shipped). Rev P is the brick-three
  (THE SCENE DIRECTOR) DESIGN rev — surfaced pre-implementation for master's ruling,
  the Rev-B/Rev-H/Rev-L/Rev-N pattern. NO engine byte moves before master rules.
  Brick three is the cross-cutting capstone: the three seeds (atmosphere/prop-vocab/
  weather per variant) are all in hand, and the recon found the keystone — seed 2 is
  ALREADY the mature per-variant recipe table in core. The design leans on that finding.
---

# SOW — Phase WP (Rev P — brick three: the scene director, design for ruling)

> **Brick three of the scene-director arc: the scene director itself.** The capstone the three
> bricks were built toward — the engine deciding, per scene type, its full recipe (props + atmosphere
> + weather). All three seeds are now proven, tunable, and rendered. The recon found the **keystone**:
> seed 2 (prop-vocabulary) is **already an exhaustive, depth-structured, per-variant recipe `Record`
> in core** (`VARIANT_MAP`). That reframes the director from "invent a recipe engine" to "extend the
> recipe table that already exists" — and that reframe is the spine of this design. Surfaced
> pre-implementation; **master rules the architecture (and the layering question inside it) before
> any engine byte moves.** Design-first, on proven ground.

**Worktree:** `sovereignagents-wp/` @ `bf116981` · **Central decision:** where the unified per-variant
recipe lives (extend core `VARIANT_MAP`, or coordinate three per-layer maps) · **NO build until ruled.**

---

## A. The keystone finding — seed 2 is ALREADY the per-variant recipe table

The recon's decisive result, which reframes the whole brick: **seed 2 is not a map to build — it
exists.** In `packages/core/src/sceneEngine.ts`:

```
const VARIANT_MAP: Record<
  BackgroundVariant,
  { anchored: PropKind[]; suspended: PropKind[]; orbital: PropKind[] }
> = { outdoor: {…}, lab: {…}, office: {…}, "server-room": {…}, marketplace: {…},
      factory: {…}, garden: {…}, void: {…} };
```

This is **an exhaustive, per-variant recipe `Record`, structured by the Paper Mario depth model**
(anchored / suspended / orbital — the depth bands cut-1/cut-2/cut-2b built). Every scene variant has a
full prop recipe. The cut-2b/brick-one cityscape finding is concrete here: `office.anchored` literally
lists `…ComputeStack, AtomicTree` — the interior-borrows-exterior-vocabulary issue is a **one-line
recipe edit** in this table, not a mechanism change. **Seed 2 is the mature recipe table the director
needs; it already lives in core.** That is the finding that turns brick three from a from-scratch
recipe-engine design into an extend-the-existing-table design — and finding it *before* drafting was
the point of the recon-first rule.

## B. The three seeds, by current shape and maturity (the build-sequencing fact)

The three seeds are at three layers in three maturities — naming this shapes the build even after the
architecture is ruled:

| Seed | Axis | Current form | Layer | Maturity |
|------|------|--------------|-------|----------|
| 2 | prop-vocabulary | `VARIANT_MAP: Record<Variant,{anchored,suspended,orbital}>` | **core** (engine) | **mature** — exhaustive table exists |
| 1 | atmosphere | `atmosphereOnClassic: Set` + `classicAtmosphere(v)→LivingBackgroundVariant` | comic-primitives (**render**) | **medium** — working function, render-layer, same `BackgroundVariant` domain |
| 3 | weather | `WEATHER_PRESETS: Record<WeatherKind,physics>` (subvariant→physics) | atmospherics (**primitive**) | **immature** — physics exists, but the **scene→weather lookup does NOT exist at all** |

The maturity asymmetry is load-bearing for the build: seed 2's recipe table is **the spine**; seed 1
is an existing render-time decision to **migrate** into the table; seed 3's scene→weather lookup is
**greenfield** (it doesn't exist), though the `WEATHER_PRESETS` physics it would point into is already
built. So even under one ratified architecture, the three axes build differently — migrate, extend,
greenfield — and the rev sequences them by maturity (§E).

## C. The central decision — where the unified recipe lives (master rules)

There is **no existing unifying per-variant recipe object** spanning the three seeds (the only other
`Record<BackgroundVariant>` in core are `VIEWPORT_H` / `getFloorY`'s `base` — geometry, not recipe).
So the director's architecture is a genuine fork. WP leans **Option 1**, grounded in the keystone
finding, and argues it honestly against the real layering wrinkle inside it.

### Option 1 (WP's lean) — extend core `VARIANT_MAP` to the unified recipe table

Grow the existing table from three fields to five:

```
VARIANT_MAP: Record<BackgroundVariant, {
  anchored: PropKind[]; suspended: PropKind[]; orbital: PropKind[];  // seed 2 (exists)
  atmosphere: LivingBackgroundVariant | null;                       // seed 1 (migrate)
  weather: { subvariant: WeatherKind; opacity: number } | null;     // seed 3 (greenfield)
}>
```

**Why this is the right lean:** it is the **smallest possible generalization** — adding exactly two
fields to a table that already exists, each field backed by exactly one proven seed. It is NOT a
recipe DSL; it is the recipe table that exists, plus the two axes the other two bricks proved. It
delivers the director's whole reason for being: a **single lookup** — "given this scene variant, here
is its full recipe (props + atmosphere + weather)" — from one table in one place. And seed 2 being
*already* this exact shape (an exhaustive per-variant `Record`) is what makes extending it the small
move rather than a speculative unification.

**The layering wrinkle — surfaced for master's ruling WITHIN this lean, not glossed.** Seed 2 lives in
`core` (the pure engine — `buildScene` is pure prop-placement, no React). Seed 1 (atmosphere) currently
lives in `NarrativeStage` (comic-primitives, the React **render** layer) because "which living field to
mount" is today a *render-time* decision. Folding atmosphere (and weather) into core's `VARIANT_MAP`
means **core would carry recipe fields the renderer consumes**. The honest question master should rule:
**is "which atmosphere/weather this variant gets" an ENGINE decision (belongs in core's recipe table)
or a RENDER decision (belongs in the render layer)?**
- *Case for core:* core **already** carries renderer-consumed per-variant data (`VIEWPORT_H`,
  `getFloorY`) — recipe data the renderer reads is precedented; the single-lookup is the payoff; the
  recipe is conceptually "what this scene IS," which is engine-level, not presentation.
- *Case against core:* atmosphere/weather are *visual atmosphere*, not prop placement; core has stayed
  React-free and presentation-free; moving a render-time decision into core couples the engine to
  rendering concerns it has been kept clean of. The conservative read keeps recipe-of-appearance in
  the render layer.

WP leans "core is defensible and the single-lookup justifies it" (the `VIEWPORT_H` precedent is real),
but flags this as the **live sub-decision** — it is a conceptual-boundary call master should rule
explicitly, not have pre-decided by "props are in core so atmosphere should be too."

### Option 2 (the conservative alternative — argued against) — three coordinated per-layer maps

Keep each seed at its own layer (seed 2 in core, seed 1 in the render layer, seed 3 a new render-layer
scene→weather map), and make the "director" a **consistency layer** that reconciles the three sources.

**Why it is NOT the lean:** it avoids the core-layering question (atmosphere/weather stay out of core)
— a real benefit — but it **pays the director's whole reason for being**: there is no single lookup;
the director becomes a coordinator reconciling three separate maps rather than one table answering
"what is this scene's recipe." And it leaves seed 2's **mature recipe-table shape unexploited** — you
would have the exhaustive per-variant recipe `Record` *right there* in core and build two sibling maps
beside it instead of extending it. The cost Option 2 avoids (core-layering) is **resolvable** (the
`VIEWPORT_H` precedent); the cost it pays (no single-lookup, director-as-coordinator) is the
architecture's point. So Option 2 is the honest alternative the rev argues against — presented for
completeness and as the fallback if master rules atmosphere/weather must stay out of core.

### Option 3 (rejected) — present the fork evenly, no lean

Rejected: the recon **earned** a lean. One of the three seeds is *already* the target shape (seed 2 is
the exhaustive per-variant recipe `Record`), which is real byte-evidence tipping toward extend-into-it.
A flat 50/50 presentation would be falsely neutral — the design-rev discipline (Rev-H/Rev-L) is to
surface the design *with* the recommendation the evidence supports, and let master rule. Feigning
neutrality would abdicate the recommendation the recon earned.

## D. The don't-over-build guardrail (the standing rule, made specific to the director)

The risk in "unify into one recipe table" is the table inviting speculative axes (lighting? camera?
density curves?) designed-in ahead of real seeds. **The rule holds, stated concretely:** `VARIANT_MAP`
grows to `{anchored, suspended, orbital, atmosphere, weather}` and **STOPS there** — exactly the two
fields the two proven bricks justify, no more. The table is **extensible when a real fourth seed
appears** (a new brick proves a new axis) but is **NOT pre-extended** into a general recipe language
now. This is what keeps Option 1 from sliding into the recipe-DSL over-build: it is "add two proven
fields to an existing table," full stop — not "design a recipe engine that could hold any axis." If
master rules Option 1, the build adds exactly two fields and the office/AtomicTree one-line recipe fix,
and does not introduce a recipe-config abstraction layer.

## E. The build, sequenced by maturity (under Option 1, for the ratification)

Even under one ratified architecture, the three axes build differently — by their maturity (§B):
1. **Props (seed 2 — already there):** the field exists. The only prop-recipe work is the **one-line
   office/marketplace fix** (drop the exterior `AtomicTree`/far-structure vocabulary from the interior
   tables — the cut-2b finding, finally addressed, now that the director owns the recipe). A recipe
   edit, no mechanism change.
2. **Atmosphere (seed 1 — migrate):** move `atmosphereOnClassic`/`classicAtmosphere` from
   `NarrativeStage` into the `atmosphere` field of `VARIANT_MAP` (a `LivingBackgroundVariant | null`
   per variant; `null` = no atmosphere). `NarrativeStage` then *reads* the recipe field instead of
   computing it locally — a refactor of working code, render output byte-identical (verified on stills,
   not assumed). This is the seam where "atmosphere becomes an engine decision" actually happens.
3. **Weather (seed 3 — greenfield lookup, existing physics):** build the `weather` field
   (`{subvariant, opacity} | null` per variant) — the scene→weather lookup that does NOT exist today —
   pointing into the existing `WEATHER_PRESETS` physics. Default `null` for every current variant
   (weather stays opt-in; the director decides which scene types get weather, the brick-two fixture
   already proved the rendering). This is where "which scenes get rain/snow" finally lives.

**The re-bless surface (to be confirmed by recon at build time, per the cut-one lesson):** extending
`VARIANT_MAP`'s value type touches core, so it likely re-blesses whatever pins `VARIANT_MAP`'s shape
(if anything) and any test asserting the recipe structure — named exactly by a pre-build read, not
assumed, with tsc as the exhaustiveness oracle (the cut-one discipline: the compile finds the consumers
the sweep misses). The atmosphere migration must keep living/classic render byte-identical (the
brick-one D-3 condition). No new variant is added (unlike cut one), so no enumeration sync.

## F. Master's calls requested (Rev P)

1. **Rule the architecture:** Option 1 (extend core `VARIANT_MAP` to the unified `{props, atmosphere,
   weather}` recipe table — WP's byte-grounded lean) or Option 2 (three coordinated per-layer maps,
   director-as-coordinator — the conservative alternative).
2. **Rule the layering sub-question (within Option 1):** does atmosphere/weather recipe data belong in
   **core** (the `VIEWPORT_H` precedent; single-lookup payoff) or must it stay in the **render layer**
   (keep core presentation-free)? This is the live conceptual-boundary call; WP leans core-is-defensible
   but surfaces it for explicit ruling.
3. **Confirm the don't-over-build guardrail:** `VARIANT_MAP` grows to exactly `{anchored, suspended,
   orbital, atmosphere, weather}` and stops — two proven fields, no recipe DSL, extensible-when-a-real-
   -seed-appears but not pre-extended. (§D)
4. **Confirm the maturity-sequenced build** (§E: props = one-line office fix; atmosphere = migrate from
   render to recipe field, byte-identical; weather = greenfield scene→weather lookup into existing
   physics) as the build shape under a ratified Option 1.

## G. Ledger forward (Rev P)

… cut-2b ✅ → WP-04a-slice ✅ (brick one, `80aff67e`) → brick two ✅ SHIPPED (cut one `9c706f18`,
cut two `bf116981`; Rev O) → **brick three: the scene director (THIS REV — design: the three proven
seeds unify; the keystone is that seed 2 (`VARIANT_MAP`) is ALREADY the mature per-variant recipe
`Record` in core; WP leans Option 1 — extend it to `{props, atmosphere, weather}`, the smallest
generalization — argued against the real core-layering question surfaced for ruling; Option 2
(three coordinated maps) the conservative alternative; build sequenced by seed maturity: props=one-line
fix, atmosphere=migrate, weather=greenfield lookup into existing physics; don't-over-build = exactly
two new fields, no DSL)** → **WP-04b art pass**. WP-05 (PixiJS) out of scope.

**Next concrete action on master's word:** on the ratified architecture (and layering ruling), recon
the exact re-bless surface of extending `VARIANT_MAP` (tsc the exhaustiveness oracle), then build by
maturity — the one-line office/marketplace prop fix, the atmosphere migration (render-byte-identical),
the greenfield weather scene→weather lookup — each gated (lint:ci + tsc + the render verdict). The
director is buildable on three proven mechanisms because the three bricks proved them; the recon found
the spine (seed 2's table) already in core. Do NOT extend `VARIANT_MAP` before the architecture +
layering are ruled — brick three's whole point is that this is the cross-cutting decision the three
seeds were accumulated to inform.

**Carry-forward:** R3 (the 03c clamp re-judge) still open — the atmosphere migration render may stage a
03c beat; eyeball then. The `feat/54-arxiv` integration merge of brick one + brick two owed via
operator/master (how every WP cut lands).
