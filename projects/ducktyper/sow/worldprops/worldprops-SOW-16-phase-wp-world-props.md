---
requested_by: UNKNOWN-HISTORICAL
corpus: org
project: ducktyper
n: 16
predecessor: worldprops-SOW-15-phase-wp-world-props.md
legacy_name: sow-phase-wp-world-props-rev-o.md
note: >
  Save to the SOW repo as sow/worldprops/sow-phase-wp-world-props-rev-o.md
  (next rev after rev-n). Rev N was the brick-two DESIGN rev (+ the amendment + the split
  ruling). Rev O records brick two SHIPPED — and records it honestly, because brick two
  shipped SMALLER than Rev N designed: the recon collapsed it cut by cut. This rev is the
  as-built record + the brick-three seed catalogue (all three seeds now in hand). For master.
---

# SOW — Phase WP (Rev O — brick two SHIPPED: living-foreground weather)

> **Brick two of the scene-director arc is shipped.** Living-foreground weather — a new
> `WeatherField` primitive (rain/snow/sleet), deterministic and subvariant-switched, render-verified
> on a dedicated fixture. It landed as **two cuts** per master's split ruling: cut one registered the
> `weather-field` variant (core+schema, no rendering, `9c706f18`); cut two built the primitive +
> subvariant threading + fixture (`bf116981`). The headline of the build: **the recon collapsed brick
> two, cut by cut, far below Rev N's design** — no `Z.weather` band, no NarrativeStage weather-mount,
> no `zContract` re-bless, no scene-schema touch. Full-field weather renders through brick one's
> EXISTING living mount, because cut one registered `weather-field` as a `LIVING_VARIANT`. What Rev N
> scoped as a primitive-plus-mount-plus-z-band-plus-schema cut shipped as **primitive + a four-wire
> threading tail + a fixture, touching no golden in cut two at all.** The split, the compile-as-oracle,
> and the read-don't-assume discipline each did exactly their job.

**Worktree:** `sovereignagents-wp/` @ `bf116981` · **Shipped:** cut one `9c706f18` (register
weather-field), cut two `bf116981` (WeatherField + threading + fixture).

---

## A. What shipped (as-built, both cuts)

**Cut one — register `weather-field` (`9c706f18`, 13 files, +39/−5, no rendering).**
The pure core+schema registration master's split ruling isolated. Added `weather-field` to the
canonical `episode-ir/constants.ts` and propagated in lockstep (S8) to every enumeration: core
(`types.ts` union, `sceneSpec.ts` `LIVING_VARIANTS` Set, `sceneEngine.ts` `LIVING_VMAP`+`LIVING_BUDGET`
+`VIEWPORT_H`+`getFloorY`'s `base` — four Records), atmospherics (`types.ts` union, `dispatch.ts`
`VARIANT_DEFAULTS`+runtime array, `registry.ts`), comic-primitives `rendering-types.ts` (both unions),
image + comic-slides `z.enum` schemas. `REGISTRY` pointed at a no-op `WeatherFieldStub` (renders
`null`) — the visible-failure-beats-plausible-wrong placeholder. **One owned re-bless, named to the
character:** `sceneSpec.parity` `LIVING_VARIANTS.size).toBe(9)` → `toBe(10)`.

**Cut two — WeatherField + subvariant threading + fixture (`bf116981`, 10 files, +451/−20).**
The primitive (the 80%) on the registered green variant:
- `WeatherField.tsx` — `React.FC<LivingBackgroundProps>`, fps-baked forward-Euler (`WEATHER_FPS_REF=30`,
  `steps=round(time·30)`, `dt=1/30`) so positions are a pure function of `time`; gravity+wind velocity
  with positive-mod top-respawn; `variant`-switched rain/snow/sleet via the `WEATHER_PRESETS` table.
- `WeatherField.test.tsx` — the determinism gate (same `time`+`seed` → identical markup; different
  seed → different placement; rain `<line>` / snow `<circle>` distinct). 5/5.
- The subvariant threading TAIL (see §C — the recon's biggest collapse).
- `REGISTRY` swap stub → `WeatherField`, stub deleted.
- Fixture `930-fixture-weather-field.md` (+ materialized `.actions.json`) — the render-verdict harness.

---

## B. The recon collapse — brick two shipped SMALLER than Rev N designed (the honest as-built)

Rev N (ratified, then amended, then split) designed brick two as: a new primitive + a dedicated
`Z.weather` foreground band + a NarrativeStage weather-mount + a `zContract.test.ts` re-bless, with a
flagged scene-schema touch for the subvariant. **The pre-build reads collapsed every one of those
except the primitive:**

- **No `Z.weather`, no weather-mount, no `zContract` re-bless.** The recon found a living scene sets
  `scene: weather-field` directly (exactly as `001-memory-architecture.md` sets `scene: drift-field`).
  Because cut one registered `weather-field` in `LIVING_VARIANTS`, `isLiving` is true → brick one's
  EXISTING living mount fires → `renderLivingBackground("weather-field",…)` routes to `WeatherField`
  via REGISTRY, rendering at `Z.living`. **Full-field weather needs no new band or mount.** The
  `Z.weather` foreground band Rev N designed is for weather *over props* (rain in front of a lab) —
  which is **brick three's weather-per-variant layering**, not brick two. Deferred, correctly.
- **No scene-schema touch.** Rev N flagged the subvariant as a possible schema field-add to scope
  carefully. The read found `ResolvedBackgroundSchema.subvariant: z.string().optional()` **already in
  the IR schema**, and the compiler `validate/visual.ts` stage **already threads** `background.subvariant`
  into the validated block. The schema front half was already built; nothing to add there.

So cut two collapsed to: the primitive + a four-wire render TAIL + the fixture, **touching no golden.**
This is the read-don't-assume discipline producing a materially smaller, safer cut than the design —
the same way brick one collapsed to a one-boolean gate-widening. The design was the conservative
upper bound; the bytes set the true (smaller) scope.

---

## C. The subvariant threading — the tail, not the surface (Option 1, ratified)

`WeatherField` is the **first** subvariant-switched living primitive. The recon found the threading
path did not exist end-to-end: `renderLivingBackground(variant, seed, palette, speedSeed)` had no
subvariant slot, and `LivingBackgroundProps.variant?` existed in the contract but nothing set it (a
slot the nine ambient primitives never needed). Master ruled **Option 1 — thread the subvariant
through the existing contract slot** (over three-scene-names, which undoes Q1 + cut one, and over
rain-only, which defers the ratified capability). The wire shipped as four additive, optional edits —
nine existing primitives + ComicCover + PanelCore all byte-untouched:
1. `renderLivingBackground` — optional 5th `subvariant?` param → the primitive's `variant` prop.
2. `NarrativeStage` — `subvariant?` prop + destructure + pass at the dispatch call.
3. `EnvironmentDispatcher` — `subvariant={env.background.subvariant}` (the IR already carried it).
4. `WeatherField` reads `variant` to switch the preset table.

Frontmatter `subvariant: rain` → [compiler already threads to IR] → dispatcher → the new optional
param → the existing `LivingBackgroundProps.variant` slot → `WeatherField`. The contract's `variant?`
slot was waiting for exactly the first subvariant-switched primitive; brick two connected the wire.

---

## D. The two verdicts, both landed in cut two (the structural-gate + aesthetic-verdict pattern)

- **Structural — the determinism test (proven by execution, not asserted).** `WeatherField.test.tsx`
  5/5: the fps-bake makes positions a pure function of `time`; reproducible by construction. WP ran it
  in a real sandbox before shipping (the cut-one lesson: a proof that didn't run is unrun).
- **Aesthetic — the fixture render (operator ruled).** `930-fixture-weather-field` swept rain/snow/sleet
  × opacity as a contact sheet (the 916/917 sweep pattern). First render: motion + threading correct,
  all three subvariants distinct, **but too faint and too sparse at the light end** (operator verdict).
  Tuning pass: density 140→220, opacity floor 0.35→0.55, thicker strokes, bigger snow dots, longer rain
  streaks — determinism re-proven 5/5 (constants changed, the spine didn't). Operator ruled the
  re-render: **all three read.** Both verdicts in-cut, neither deferred.

A render bonus worth recording: the **per-beat palette field-color reads well** — rain on cool grey
(blueprint), snow/sleet on warm terracotta (atomic) — each weather type gets a distinct mood from the
existing `VARIANT_DEFAULTS`/palette path, at no extra cost.

---

## E. What the build cost, and what caught it (the discipline ledger)

Brick two took several gated rounds; **every gap was caught by a gate before commit, never in a render
or after a push** — which is the system working, recorded honestly:
- **Cut one, three rounds.** A `\n`-literal bug (bash→python boundary) wrote a backslash-n into two
  enumeration lists — grep-count gave false-green, **tsc caught it** (the banked lesson: a grep that
  counts is not fail-closed; the parser is). Then tsc flagged **two more `Record<BackgroundVariant>`
  consumers the sweep missed** (`VIEWPORT_H`, `getFloorY`'s `base`) — the compile-as-exhaustiveness-
  oracle master named, working exactly: the sweep found ~11, the compiler found the last two.
- **Cut two, one lint round.** A `WeatherField` `eslint-disable` directive missing its inline
  `-- description` — tsc + determinism green, **lint:ci caught it** (the brick-one lint lesson: run
  lint:ci AND tsc, they catch different classes).
- **Fixture, one collision.** `917`/`918` taken (917 by speech-bubble; 918 in-flight in a sibling
  worktree, invisible from this tree's `ls`). The placement guard + the block-jump to `930` caught it
  before clobbering — live-bytes-win over the inferred listing, at the namespace seam.

None reached a golden, a render, or a remote in a broken state. The split (core-touching cut alone),
the compile-as-oracle, the dry-run-with-a-parse, and the full-gate-before-green each earned their keep.

---

## F. The scene-director (brick three) now has ALL THREE recipe seeds

Brick three — the scene director, the design-first cross-cutting brick — is no longer abstract. Each
prior brick deposited a working, tunable map that the director will grow from:
- **Seed 1 — atmosphere-per-variant** (`classicAtmosphere`, brick one): which living field a classic
  variant borrows as backdrop. A minimal tunable map in `NarrativeStage`.
- **Seed 2 — prop-vocabulary-per-variant** (the cut-2b/brick-one cityscape finding): which props
  belong in which scene variant (why `office` borrows `AtomicTree`+far-structures that read as an
  interior skyline). Documented, not hand-patched.
- **Seed 3 — weather-per-variant** (brick two): the `WEATHER_PRESETS` table + the deferred
  `weatherOnScene` gate (built OFF-by-default in an early cut-two draft, then removed when the recon
  showed full-field weather needs no gate) + the deferred `Z.weather` band. Brick three decides WHICH
  beats get weather and adds the weather-OVER-props layering (the `Z.weather` band + the foreground
  mount Rev N designed — deferred here precisely so brick three owns it).

Brick three is "the engine decides, per scene type: atmosphere (seed 1) + prop-vocabulary (seed 2) +
weather (seed 3)." Three documented instances, three tunable maps, one design-first cut when it opens.
**Do NOT over-build the recipe engine ahead of brick three** (the standing rule) — the maps are
minimal and tunable; the director grows them.

---

## G. Carry-forward

- **R3 (the 03c clamp re-judge) still OPEN.** No 03c cropped-atom beat appeared in the 930 weather
  render (the fixture stages full-field weather with a single centered character, no 03c atom). The
  clamp was tuned against empty cream; the atmosphere/weather now fills that space, so a 03c atom
  re-judges against the field. Carry to the next render that stages a 03c beat. Not a blocker.
- **Integration merge.** `9c706f18` + `bf116981` are pushed to `feat/wp-world-props`; reaching the
  daily render requires the operator/master merge to `feat/54-arxiv` (how every WP cut lands, e.g.
  cut-2b at `5b6d947d`). Recorded, not forced from WP's branch.
- **WP-04b art pass** (banked): ~170 `BAND_RISE` tune, haze, contact-shadow polish; office/marketplace
  atmosphere widening folds in once seed-2 is addressed. WP-05 (PixiJS) out of scope.

---

## H. Ledger forward (Rev O)

WP-00…02 ✅ → 03a/03c/03b ✅ → 04a Part A/B ✅ → 909 ✅ → cut-1 ✅ → cut-2 ✅ → 916 ✅ →
cut-2b ✅ (`1430a008`; Rev K `841392d`) → **WP-04a-slice ✅ SHIPPED** (brick one, atmosphere on
lab/factory/server-room @ 0.2, `80aff67e`; Rev L design, Rev M close) → **brick two: living-foreground
weather ✅ SHIPPED** (Rev N design+amendment+split; **cut one** register weather-field `9c706f18`;
**cut two** WeatherField + subvariant threading + fixture `bf116981`; collapsed below design — no
Z.weather/mount/zContract/schema-touch, full-field weather rides brick one's living mount; determinism
5/5 + aesthetic ruled on the 930 contact sheet; THIS REV the close) → **brick three: the scene
director** (design-first; **all three seeds in hand** — seed 1 atmosphere-per-variant, seed 2
prop-vocab-per-variant, seed 3 weather-per-variant) → **WP-04b art pass**. WP-05 out of scope.

**Next concrete action:** brick three is a **design-first cut** (the Rev-B/Rev-H/Rev-L/Rev-N pattern) —
recon the three seeds' current shape, surface the scene-director recipe-engine design Rev-style for
master's ruling, build on the ruling. The director unifies what the three bricks proved separately:
the engine deciding, per scene type, its atmosphere + prop-vocabulary + weather. Do not start building
the recipe engine before the design rev is ratified — brick three's whole point is that it's the
cross-cutting design decision the three seeds were accumulated to inform.
