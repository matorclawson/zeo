---
requested_by: UNKNOWN-HISTORICAL
corpus: org
project: ducktyper
n: 14
predecessor: worldprops-SOW-13-phase-wp-world-props.md
legacy_name: sow-phase-wp-world-props-rev-m.md
note: >
  Save to the SOW repo as sow/worldprops/sow-phase-wp-world-props-rev-m.md
  (next rev after rev-l). Rev L was the WP-04a-slice DESIGN rev (pre-impl, ratified).
  Rev M records the cut SHIPPED (narrow scope per master's 1+3 ruling), credits the
  misdiagnosis-corrected-by-bytes, and documents the two scene-director (brick three)
  recipe seeds the cut surfaced.
---

# SOW — Phase WP: World Props & Scene System (Rev M — WP-04a-slice shipped)

> **WP-04a-slice shipped.** The dead upper-third — the operator's longest-standing complaint
> (named Rev C §B.1, carried in every gap list since) — is **filled** on the prop-heavy interior
> beats (lab / factory / server-room) by mounting the living-background field as atmosphere behind
> the props. Render-side, no golden re-bless, core 65/65 green, **commit `80aff67e`** (pushed to
> `feat/wp-world-props`, `1430a008..80aff67e`). This is **brick one of the scene-director arc**
> (atmosphere → weather → director), built as a reusable living-field-at-z mount so brick two reuses
> it. Scoped narrow per master's 1+3 ruling; office/marketplace deferred to the scene-director with a
> documented finding (§C).

---

## A. What shipped

Single-file render-side change to `packages/comic-primitives/src/NarrativeStage.tsx` (+19/−3):
- Widened the living-field gate from `isLiving` to `renderLivingField = isLiving ||
  atmosphereOnClassic.has(variant)`, with `atmosphereOnClassic = {lab, factory, server-room}`.
- `classicAtmosphere(variant)`: classic interiors borrow `gradient-atmosphere` (palette-sampling, so
  it tints to each scene's wall); outdoor/garden would borrow `drift-field` (not in the shipped set).
- `CLASSIC_ATMOSPHERE_OPACITY = 0.2` — the stills verdict (see §B).
- Field variant + opacity parameterized so the **living path is byte-identical** (`fieldVariant =
  isLiving ? variant : ...`, `fieldOpacity = isLiving ? (bgOpacity ?? 1) : ...`); prop gates untouched.

**Safety, made concrete not asserted:** the living field uses its own LCG (`makeLcg` in a `useMemo`),
separate from `buildScene`'s `makeRng`, so `composeScene` is unperturbed. **Core 65/65 green** on the
shipped bytes (incl. `sceneEngine.determinism` 6/6 and `sceneSpec.parity` 7/7) — `GOLDEN_03`,
`zContract`, `sceneSpec.parity` all untouched. Same safety class as cut-1/cut-2b: render-side.

## B. The render verdict (stills are the verdict)

Rendered the 915 stress fixture at an opacity sweep (0.2 / 0.3 / 0.4) on the prop-heavy beats:
- **0.2 is the verdict.** At 0.4 the field was a muddy wash that competed (read as fog over the
  scene); 0.3 borderline; **0.2 reads as intended atmosphere — felt, not seen** — fills the dead
  third without pulling focus from props/character. Atmosphere-behind-props biases low, exactly as the
  design predicted; the contact sheet let the eye pick low for the principled reason.
- **lab/factory/server-room: clean** — the palette gradient gives each a tinted interior wall (mint
  lab, peach factory, teal-grey server-room); props sit clearly in front; D-1 (atmosphere vs
  competition) **passes** on all three load-bearing beats.
- **living beats byte-identical** (D-3 — verified on stills, holds by construction).
- **base-layer watch-item resolved:** `gradient-atmosphere`-on-interior does not look bare; no second
  edit needed.

## C. The finding the cut surfaced — and the misdiagnosis the bytes corrected

Widening to office/marketplace exposed a **pre-existing scene-authoring issue**: those interior beats
show a faint **tree + cityscape behind an interior** (incongruous). Master ruled this OUT of the cut
(option 2 rejected): it is `composeScene` content that re-blesses `sceneSpec.parity` goldens, so it
must not ride in on a cut ratified as one-boolean render-side. Office/marketplace deferred.

**The misdiagnosis-corrected-by-bytes (credited per master's direction):** WP's *first* read was
"pre-existing backdrop bug in `SKY_GRADIENTS`/`HORIZON_STYLE`." **The bytes corrected it:**
- `SKY_GRADIENTS` per interior variant are correct interior gradients (office = warm cream; server-
  room = teal-grey) — not a skyline.
- `HORIZON_STYLE` is dimensions-only — draws no art.
- `sceneEngine.ts` emits no `building`/`skyline`/`horizon` kinds; the cityscape is **scene props** —
  the `office` table places `AtomicTree` plus far-rendered structural props (`ComputeStack`,
  `ModularShelf`, `WallPanel`) that, at `variant: "far"` (small/faint/high), stack as a distant
  skyline. The office borrowed exterior vocabulary into an interior table.

This correction is **why the routing is right**: it is a prop-table (recipe) question, so it seeds the
scene-director — not a backdrop-map patch. Had WP acted on its first inference it would have edited the
backdrop maps, found no skyline, fixed nothing, possibly broken the correct interior gradients. The
operator's eye caught the incongruity; the grep corrected WP's explanation of it. The pause was
load-bearing twice: it held the commit at the blessed scope AND held it until the bytes corrected the
diagnosis. (Probe the real thing; don't act on the inference — applied when the instrument being
corrected is WP's own first read.)

## D. The scene-director (brick three) now has two concrete recipe seeds

The atmosphere cut surfaced two real instances of "the engine should decide per-scene-type vocabulary"
— making brick three's eventual design rev concrete rather than abstract:
- **Seed 1 — atmosphere-per-variant** (`classicAtmosphere`): which living field a classic variant
  borrows as its backdrop. Built as a minimal tunable map in this cut.
- **Seed 2 — prop-vocabulary-per-variant** (the §C finding): which props belong in which scene
  variant — why does `office` borrow `AtomicTree` + far-structures that read as an interior cityscape.

Brick three is "the engine decides atmosphere-per-variant (seed 1) AND prop-vocabulary-per-variant
(seed 2)" — two documented instances, a design-first cut when it comes. The finding is not parked; it
is accumulating the brick-three design surface. **Do NOT hand-patch seed-2's office/marketplace tables
ahead of the recipe engine** (that re-blesses goldens for a one-off and leaves the general question
unaddressed until brick three reopens it anyway).

## E. Carry-forward

- **R3 (the 03c clamp) still open.** No cropped-atom (03c) beat appeared in the 915 set, so the
  clamp-vs-atmosphere re-judge hasn't been eyeballed. The clamp was tuned against empty cream; the
  atmosphere now fills that space, so a 03c atom will re-judge against the field. Carry to the next
  render that stages a 03c beat (likely the brick-two weather render). Not a blocker (the three
  shipped beats stage no 03c atom).
- **Integration merge.** `80aff67e` is pushed to `feat/wp-world-props`; reaching the daily render
  requires the operator/master merge to `feat/54-arxiv` (how every WP cut lands, e.g. cut-2b at
  `5b6d947d`). Recorded, not forced from WP's branch.

## F. Ledger forward (Rev M)

WP-00…02 ✅ → 03a/03c/03b ✅ → 04a Part A/B ✅ → 909 ✅ → cut-1 ✅ → cut-2 ✅ → 916 ✅ →
cut-2b ✅ (depth-band, `1430a008`; Rev K `841392d`) → **WP-04a-slice ✅ SHIPPED** (atmosphere on
lab/factory/server-room @ 0.2, render-side, no re-bless, `80aff67e`; Rev L design, Rev M close) →
**brick two: living-foreground weather** (the SAME mount at `Z.foreground` with motion-tuned
primitives — rain/snow/wind; recon its determinism surface: does a foreground field add draws?) →
**brick three: the scene director** (design-first; the engine decides per-scene-type recipe —
**seed 1 = atmosphere-per-variant `classicAtmosphere`, seed 2 = prop-vocabulary-per-variant** from the
§C finding) → **WP-04b art pass** (~170 `BAND_RISE`, haze, contact-shadow polish; office/marketplace
atmosphere widening folds in once seed-2 is addressed). WP-05 (PixiJS) out of scope.

**Next cut: brick two (weather).** The mount built this cut — a living field at a parameterized z-band
— is the mechanism: brick two is the same wrapper at `Z.foreground` (3) instead of `Z.living` (0),
with weather-tuned primitives, judged on whether rain reads as rain. Recon-first per the program: pin
its determinism surface (a foreground field's draw behavior), surface the design Rev-style, build on
the ruling.
