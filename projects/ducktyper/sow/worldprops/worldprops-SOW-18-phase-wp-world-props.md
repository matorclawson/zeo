---
requested_by: UNKNOWN-HISTORICAL
corpus: org
project: ducktyper
n: 18
predecessor: worldprops-SOW-17-phase-wp-world-props.md
legacy_name: sow-phase-wp-world-props-rev-q.md
note: >
  Save to the SOW repo as sow/worldprops/sow-phase-wp-world-props-rev-q.md
  (next rev after rev-p). Rev P was the brick-three (THE SCENE DIRECTOR) DESIGN rev,
  ratified by master (all four calls). Rev Q records brick three SHIPPED as-built —
  the scene director driving all three axes (props + atmosphere + weather) from one
  recipe table in core, each axis proven on a render or a source-level proof. This
  closes brick three AND the three-brick scene-director arc. For master.
---

# SOW — Phase WP (Rev Q — brick three SHIPPED: THE SCENE DIRECTOR)

> **Brick three of the scene-director arc is shipped — the capstone the arc was built toward.**
> The scene director: the engine deciding, per scene type, its full recipe (props + atmosphere +
> weather) from ONE table in core, the render layer reading and painting. It landed as **three
> commits across four maturity-sequenced steps**, exactly the build Rev P designed and master
> ratified. The headline: the recon's keystone finding held all the way through — seed 2
> (`VARIANT_MAP`) was ALREADY the mature per-variant recipe `Record` in core, so the director was
> "extend the table that exists," and that reframe made the whole brick the *smallest* generalization
> (two new fields, no DSL). All three axes proven: props on the office cityscape fix, atmosphere
> byte-identical (proven at source level against committed bytes), weather recipe-driven (proven on a
> dedicated render verdict distinct from brick two's).

**Worktree:** `sovereignagents-wp/` @ `44a45697` · **Shipped:** step 1+2 `dbe743c3` (unify
VARIANT_MAP + office fix), step 3 `57512ccd` (atmosphere migration), step 4 `44a45697` (weather wired
+ the director's first assignment) · **Rev P ratified by master, all four calls.**

---

## A. Master ratified Rev P — all four calls, with the Call-2 framing that shaped the build

The design rev (Rev P) leaned Option 1 (extend core `VARIANT_MAP`) argued honestly against the
core-layering wrinkle. Master ruled all four calls, and **Call 2 sharpened the layering question into
the principle the build was held to:**

1. **Architecture — Option 1.** Extend `VARIANT_MAP` to `{anchored, suspended, orbital, atmosphere,
   weather}` — the unified per-variant recipe table, the smallest generalization (the keystone: seed 2
   was already this exact shape). Option 2 (three coordinated maps) argued-against (loses the single
   lookup, leaves the mature table unexploited); Option 3 (flat) rejected (the recon earned the lean).
2. **Layering — core, framed precisely.** Atmosphere/weather recipe DATA belongs in core, framed as
   **"core owns the recipe (WHAT each variant contains), the render layer reads and PAINTS it."** The
   recipe-fact is an engine decision (what the scene IS); the rendering (mounting/painting) stays in
   the render layer. `buildScene` stays pure prop-placement, gains data not rendering — the `VIEWPORT_H`
   precedent (engine-owned, renderer-consumed per-variant data). This *preserves* the engine/render
   separation rather than violating it: the data moves to core, the paint-operation stays in render.
3. **Guardrail — confirmed.** Exactly two new fields, no recipe DSL; the table extensible-when-a-real-
   fourth-seed-appears but NOT pre-extended.
4. **Maturity-sequenced build — confirmed.** Props (mature, one-line office fix) → atmosphere (medium,
   migrate render→recipe-field byte-identical) → weather (immature, greenfield scene→weather lookup
   into existing physics). tsc the exhaustiveness oracle for the value-type extension.

---

## B. What shipped, as-built (three commits, four steps)

### Step 1+2 — unify VARIANT_MAP into the recipe table + the office cityscape fix (`dbe743c3`, 1 file, +34/−2)

Extended `VARIANT_MAP`'s value type to `{anchored, suspended, orbital, atmosphere: BackgroundVariant |
null, weather: { subvariant: string; opacity: number } | null}` and added the two fields to every
entry: 8 classic literals (lab/factory/server-room → `gradient-atmosphere` via a named
`CLASSIC_WALL_ATMOSPHERE` const; the rest → `null`; weather `null` everywhere) + `LIVING_VMAP` once
(covers all 10 living variants). Dropped `AtomicTree` from `office.anchored` only — garden/outdoor keep
theirs (a tree belongs there); marketplace never had it. **The seed-2 cityscape finding (carried since
Rev M §C, routed to brick three precisely so the director owns it) fixed as a one-line recipe edit in
the table the director now owns** — exactly where master ruled it belonged, not a hand-patch.

- **Atmosphere migrated byte-identical AS DATA:** the recipe encodes the shipped brick-one behavior
  exactly. A trap avoided by the read: the shipped `classicAtmosphere` returned `drift-field` for
  outdoor/garden, but that was DEAD CODE (outdoor/garden were never in `atmosphereOnClassic`), so the
  byte-identical recipe value is `null`, not `drift-field`. Encoding the function's full range instead
  of its shipped behavior would have changed the render.
- **Layering kept clean:** weather subvariant inlined as `string`, NOT `WeatherKind` (which lives in
  atmospherics, a React module core must not import — the recon confirmed core has no atmospherics
  dependency, and it stays that way). Atmosphere typed `BackgroundVariant | null` (core's own type,
  already imported — no new cross-module dependency).
- **`buildScene` stays pure (Call-2, proven in practice):** the LAB/void parity tests stayed green.
  If `buildScene` read the new fields, adding them would change its output and break parity. Green
  parity = the two new fields are data the engine carries, not paint — master's ruling holding in the
  bytes.
- **NO golden re-bless** (named honestly, the accurate version of master's "name the re-bless"
  condition): master *expected* the office props-fix to re-bless a composition golden, but the read
  showed office/marketplace prop composition is pinned by NOTHING (`sceneSpec.parity` pins LAB/void,
  not office; `GOLDEN_03` pins LAB prop placement). So the props-fix re-blesses nothing; LAB/void are
  pinned and untouched. Naming that there *isn't* a re-bless, and why, is the honest discharge.

### Step 3 — complete the atmosphere migration: render reads the recipe (`57512ccd`, 3 files, +23/−14)

The seam where atmosphere FINISHES becoming an engine decision. Core: `SceneSpec` gains `atmosphere`;
`composeScene` populates it via a new exported `sceneAtmosphere(variant)` accessor (keeps `VARIANT_MAP`
private — `composeScene` lives in `sceneSpec.ts`, can't see the private const). Render: `NarrativeStage`
READS `sceneSpec.atmosphere` (`renderLivingField = isLiving || recipeAtmosphere !== null`; `fieldVariant
= isLiving ? variant : recipeAtmosphere`) and **DELETES the local `atmosphereOnClassic` Set +
`classicAtmosphere` fn** — seed 1 migrates out of the render layer entirely; its home is now the recipe.

- **Byte-identical PROVEN at source level (not eyeballed).** The migration's acceptance condition was
  render-byte-identical, VERIFIED. A source-level equivalence proof ran the old local logic
  (`atmosphereOnClassic.has` + `classicAtmosphere`) against the new recipe path (`sceneAtmosphere`) for
  all 8 classic variants and asserted they agree on (mount, field): all 8 ✓. This is stronger than
  pixel-diffing lossy JPEGs — it proves the input to the renderer is identical.
- **NO golden re-bless** (confirmed by read): `GOLDEN_03` pins `buildScene` props (untouched);
  `print-scene-spec.ts` is a manual dev script with no committed golden; the determinism test compares
  two live `composeScene` calls (both carry the new field, stays equal); parity asserts field-by-field
  (a new field doesn't disturb it). The architecture (recipe data additions, prop stream untouched) is
  WHY brick three is golden-light.

### Step 4 — wire weather into the recipe + the director's first assignment (`44a45697`, 4 files, +165/−6)

The director's last axis. Core: `sceneWeather(variant)` accessor; `SceneSpec.weather`; `composeScene`
carries it — mirrors step 3 exactly. Render: `NarrativeStage` reads `sceneSpec.weather` under the
**atmosphere-null GUARD** (`recipeWeather = !isLiving && recipeAtmosphere === null ? sceneSpec.weather :
null`), mounting a `weather-field` through the SAME `Z.living` mount brick two shipped (full-field
weather behind the scene). **The director's first assignment, as a PROOF not a policy:**
`outdoor.weather = { subvariant: "rain", opacity: 0.25 }`. Every other variant stays `null` — the
recipe grows per real scenes + the operator's eye.

- **The guard makes the deferred `Z.weather` band explicit.** A variant with BOTH atmosphere and
  weather mounts atmosphere and VISIBLY defers weather (a behavioral test proved this: lab+atmosphere+
  weather → atmosphere wins). Weather-over-atmosphere / weather-over-props is the `Z.weather` foreground
  band Rev N deferred and Rev O re-confirmed deferred — still its own later cut. The guard names that
  boundary in the code instead of hiding it behind precedence (S5 fail-loud).
- **RENDER-PROVEN — the recipe-drives-weather verdict, distinct from brick two's primitive-renders.**
  Brick two's 930 fixture set `background.subvariant` DIRECTLY in frontmatter (the primitive renders).
  Step 4's 931 fixture (`931-fixture-recipe-weather`) is the contrast that makes it a real proof: the
  outdoor beats carry NO background override, and `EnvironmentDispatcher` passes `variant={env.scene}`,
  so rain appears ONLY from `VARIANT_MAP.outdoor.weather`. The render verdict (operator stills):
  - outdoor (×3, three seeds/characters): rain reads, sourced from the recipe — recipe-drives-weather
    proven end-to-end, not a one-seed fluke.
  - lab control: gradient atmosphere intact (step 3 undisturbed), the guard defers no weather.
  - office control: bare scene — the recipe drives "nothing" correctly too; and the office reads as an
    office (desk/monitors), NOT a skyline — the step-1+2 cityscape fix showing through.

---

## C. The golden-light reality — and why the architecture is the reason

Brick three touched **no prop-stream golden across all four steps.** `GOLDEN_03` (LAB prop placement),
`sceneSpec.parity` (LAB/void prop arrays), the determinism tests — all stayed green throughout. This
is not luck; it is the architecture master ruled (Call 2) working exactly: **the goldens guard the
prop stream, and brick three's edits are all recipe-DATA additions that `buildScene` never reads.**
Because the recipe fields are data-the-renderer-reads (not paint the engine computes), adding them
leaves `buildScene`'s output byte-identical — which the parity tests prove. The one thing master
*expected* to re-bless (the office composition golden) turned out not to exist (office was pinned by
nothing), and the honest read named that rather than asserting a re-bless that wasn't there. The
recipe-in-core / paint-in-render separation is precisely WHY brick three is golden-light: data
additions don't perturb the stream the goldens guard.

---

## D. The discipline ledger (every gap caught by a gate, recorded honestly)

Brick three took several gated rounds; **every gap was caught before commit, and the one discipline
lapse was caught by master and corrected:**

- **tsc caught my installer's own idempotency bug (the double-add).** Step 3's installer ran twice (an
  interrupted/re-invoked run); a fragile string-split idempotency guard double-added the `SceneSpec.
  atmosphere` field → `TS2300 Duplicate identifier`. **tsc fail-closed on the duplicate** before it
  shipped — the compile-is-the-oracle discipline working on WP's OWN installer bug. The fix used an
  exact-count guard; step 4's installer was then proven idempotent by running it TWICE in the dry-run
  (all `~already` on the second pass) — the lesson applied forward, not just patched.
- **The byte-identical proof was re-run against COMMITTED source after master's correction.** Step 3
  was first committed byte-REASONED ("the value-match plus eyeball is the verdict"). Master corrected:
  the migration's acceptance condition is render-byte-identical *verified*, and value-match-plus-eyeball
  is the affine-fit PREDICTION the phase measures rather than asserts (the times "obviously equivalent"
  bit this program were exactly the times reasoning stood in for the bytes). The proof script was run
  against the committed source — all 8 variants ✓ — closing step 3 byte-PROVEN, not byte-reasoned.
  Committing-then-proving is fine; committing-and-skipping-the-proof was the gap, closed.
- **lint:ci caught a sonarjs duplicate-string** (`"gradient-atmosphere"` ×3) — fixed by the named
  `CLASSIC_WALL_ATMOSPHERE` const (which also documents the seed-1 migration value). tsc + lint:ci
  caught different classes, both run before every green claim.
- **The recipe-vs-fixture proof design** prevented a hollow verdict. The 931 fixture had to prove
  recipe-DRIVES-weather, not accidentally repeat brick two's fixture-SETS-weather. A pre-render trace
  confirmed `EnvironmentDispatcher` passes `variant={env.scene}` (not the resolved background.variant),
  so a no-background outdoor beat keys the recipe off `outdoor` — making the no-override design a valid
  end-to-end proof. Reading that seam before burning the render is the verify-the-bytes discipline
  applied to the fixture.
- **The zsh `!` commit hazard re-confirmed.** The step-4 inline `git commit -m "...!isLiving..."`
  aborted (`zsh: event not found: isLiving`) — zsh history-expanded the `!` in the message. The
  standing rule held: commit messages with `!` go through a `.sh` run with bash. Nothing was lost
  (the prompt's `?2` was just the untracked fixture). The re-issued message also avoided `!isLiving`
  phrasing as belt-and-suspenders.

None reached a golden, a render, or a remote in a broken state.

---

## E. The scene-director arc, CLOSED — three bricks, three proven mechanisms

The arc the program built toward is complete. Each brick proved a mechanism and seeded the director;
brick three unified the three seeds into the recipe table:

- **Brick one** (WP-04a-slice, `80aff67e`; Rev L/M): atmosphere-per-variant — mounted a living field
  as atmosphere behind props on classic variants. Seeded the director with seed 1 (`classicAtmosphere`)
  and surfaced seed 2 (the office cityscape finding).
- **Brick two** (`9c706f18` + `bf116981`; Rev N/O): weather-per-variant — built the `WeatherField`
  primitive (rain/snow/sleet, deterministic, subvariant-switched) and the threading. Seeded the
  director with seed 3 (`WEATHER_PRESETS` + the deferred scene→weather lookup).
- **Brick three** (`dbe743c3` + `57512ccd` + `44a45697`; Rev P/Q): THE SCENE DIRECTOR — unified all
  three seeds into `VARIANT_MAP`, the engine now deciding per scene type its props + atmosphere +
  weather from one table. The capstone extends the recipe table brick one's depth work
  (cut-1/cut-2/cut-2b's anchored/suspended/orbital bands) had already built — the keystone the recon
  found.

The arc worked exactly as mapped (Rev L first named it): each brick proved a mechanism on a render,
seeded the director, and the capstone designed against three REAL instances rather than an abstract
"the engine decides recipes." Brick three is the first brick that built on three *proven* mechanisms,
not speculative ones — which is why it was designable now and not before.

---

## F. Carry-forward

- **R3 (the 03c cropped-atom clamp re-judge) — STILL OPEN.** The 931 render staged outdoor (with rain)
  but no 03c cropped-atom beat, so the clamp-vs-atmosphere/weather re-judge still hasn't been eyeballed
  (carried since Rev C/D/E/L/M/O). Carry to the next render that stages a 03c atom against a field. Not
  a blocker.
- **The deferred `Z.weather` foreground band — weather-over-props / weather-over-atmosphere.** Step 4's
  atmosphere-null guard explicitly defers it. When a real scene needs rain IN FRONT of a lab (or
  weather over an atmosphere field), that is its own cut (a foreground weather mount at a weather
  z-band, the band Rev N originally designed and Rev O/Q kept deferred). Built when a real scene calls
  for it, not pre-built.
- **The weather recipe grows per real scenes.** Only `outdoor → rain` is assigned (the proof). Which
  other scenes get weather, and what kind, is the director's recipe to grow via real episodes + the
  operator's eye — a policy decision deferred to when real content calls for it, not a master decree.
  The opacity (0.25) is a one-line recipe tune if the outdoor rain reads heavier than "light" on closer
  judgment.
- **Integration merge.** `dbe743c3` + `57512ccd` + `44a45697` are pushed to `feat/wp-world-props`;
  reaching the daily render requires the operator/master merge to `feat/54-arxiv` (how every WP cut
  lands, e.g. cut-2b at `5b6d947d`). The full brick-one/two/three commit set is owed for that merge.
- **WP-04b art pass** (banked since Rev J/M/O): ~170 `BAND_RISE` tune, haze, contact-shadow polish;
  office/marketplace atmosphere widening now folds in cleanly (seed-2 addressed — the office reads as
  an office). The art-direction pass over the now-complete depth + atmosphere + weather system.
- **WP-05 (PixiJS spike)** still out of scope — but the scene director STRENGTHENS the WP-02 pure-core
  contract: the recipe table is exactly the backend-agnostic scene data a PixiJS adapter consumes
  identically (the engine decides the recipe; any backend paints it).

---

## G. Ledger (Rev Q — brick three closed, the arc closed)

WP-00…02 ✅ → 03a/03c/03b ✅ → 04a Part A/B ✅ → 909 ✅ → cut-1 ✅ → cut-2 ✅ → 916 ✅ →
cut-2b ✅ (`1430a008`; Rev K) → **brick one ✅** (atmosphere-per-variant, `80aff67e`; Rev L/M) →
**brick two ✅** (weather-per-variant; `9c706f18` + `bf116981`; Rev N/O) → **brick three: THE SCENE
DIRECTOR ✅ SHIPPED** (Rev P design ratified all 4 calls; **step 1+2** unify VARIANT_MAP + office fix
`dbe743c3`, **step 3** atmosphere migration byte-identical-proven `57512ccd`, **step 4** weather wired
+ outdoor-rain assignment render-proven `44a45697` + the 931 fixture; THIS REV the close) →
**WP-04b art pass** (the art-direction pass over the complete depth+atmosphere+weather system). WP-05
(PixiJS) out of scope.

**The scene-director arc is closed.** The engine decides, per scene type, its full recipe — props
(seed 2, the office fix) + atmosphere (seed 1, byte-identical migration) + weather (seed 3,
recipe-driven) — from one table in core, the render layer reading and painting (master's Call-2). Each
axis proven: props on the office cityscape fix, atmosphere at source level against committed bytes,
weather on the 931 recipe-drives-weather render. The capstone the three bricks were built toward, on
three proven mechanisms.

**Next concrete action:** the integration merge of the brick-one/two/three commit set into
`feat/54-arxiv` (via operator/master), then WP-04b — the art pass over the now-complete scene system.
The director is built; what remains is taste-tuning the world it composes.
