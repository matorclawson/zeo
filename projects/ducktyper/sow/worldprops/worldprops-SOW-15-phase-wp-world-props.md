---
requested_by: UNKNOWN-HISTORICAL
corpus: org
project: ducktyper
n: 15
predecessor: worldprops-SOW-14-phase-wp-world-props.md
legacy_name: sow-phase-wp-world-props-rev-n.md
note: >
  Save to the SOW repo as sow/worldprops/sow-phase-wp-world-props-rev-n.md
  (next rev after rev-m). Rev M closed WP-04a-slice (brick one shipped). Rev N is the
  brick-two (living-foreground weather) DESIGN rev — surfaced pre-implementation for
  master's ruling, the Rev-B/Rev-H/Rev-L pattern. No byte moves before master rules.
  Brick two is a BUILD-A-PRIMITIVE cut (bigger than brick one's gate-widening) — the
  recon confirmed no existing primitive has weather motion.
---

# SOW — Phase WP (Rev N — brick two: living-foreground weather, design for ruling)

> **Brick two of the scene-director arc: living-foreground weather.** Brick one (WP-04a-slice,
> shipped `80aff67e`) mounted a living field as *atmosphere behind* props. Brick two mounts a living
> field as *weather in front* — the SAME reusable wrapper at a foreground z-band, with a NEW
> weather primitive (rain/snow). The recon confirmed the fork's heavier branch: **no existing
> primitive has falling/blowing motion** (all nine are ambient/orbital), so brick two **builds a new
> atmospherics primitive** — the mount is the easy 20%, the primitive is the 80%. Surfaced
> pre-implementation; master rules before any byte moves.

**Worktree:** `sovereignagents-wp/` @ `80aff67e` · **New file:**
`packages/atmospherics/src/primitives/RainField.tsx` (+ snow as a subvariant or sibling) ·
**Touched:** the variant-registration lists (§C) + the foreground mount in `NarrativeStage.tsx`.

---

## A. Why a new primitive (the recon's verdict)

The nine existing primitives are all **ambient/orbital** motion: `DriftField` (Perlin flow-field
wander — omnidirectional, not gravity), `Starfield` (Lorenz drift + twinkle), `Gradient/Marble`
(Lissajous/flow blobs), the rest orbital/oscillating. **None has directional downward velocity (rain),
settling fall (snow), or wind-driven streaks.** `DriftField`'s `vy` is a flow-field *sample* (wanders
up as often as down), not gravity — you cannot tune it into rain. So brick two needs a new primitive
whose motion model IS "particles fall under gravity + wind shear, respawn at top." This is a build,
not a borrow.

## B. The primitive — `RainField` (motion model mirrors DriftField, gravity-driven)

`RainField` is a `React.FC<LivingBackgroundProps>` — the identical contract every primitive obeys
(`time`/`width`/`height`/`seed`/`opacity`/`palette`/`color`/`gradient`/`speed`), so the mount calls it
unchanged. It mirrors `DriftField`'s proven skeleton:
1. `useMemo` keyed `[seed, width, height]` builds the droplet list via `makeLcg(seed)` (the faithful
   origin LCG — same determinism contract as every primitive).
2. **Forward-Euler integration to `time`**, and — the load-bearing constraint — **baked at a
   reference fps** exactly as `DriftField` bakes `DRIFT_FPS_REF=30`. Forward-Euler is step-count
   dependent; baking the fps makes the result a **pure function of `time`** (same `time` + same `seed`
   → identical pixels). `RainField` bakes `RAIN_FPS_REF` the same way. **This is non-negotiable for
   determinism** — without it the primitive isn't reproducible.
3. Per-droplet velocity = `(WIND_X, GRAVITY_Y) · speed` (constant, not flow-sampled). On `py > height`
   the droplet **respawns at the top** (`py -= height`, re-randomize `px`) — the fall-and-respawn that
   reads as continuous rain.
4. Render: thin near-vertical lines (rain) or small drifting dots (snow), angled by the wind vector.

**Snow** is either a `variant?` subvariant of `RainField` (lower gravity, lateral sway, round
particles — the props contract already has `variant?: string` for exactly this) or a sibling
`SnowField`. **Design question Q1 for master:** one primitive with a `variant` knob (rain/snow/sleet)
or separate primitives? Leaning **one primitive, `variant`-switched** — the motion model is the same
integrator with different constants, and the contract's `variant?` prop is built for it.

## C. The registration sync — the re-bless surface this cut OWNS (unlike brick one)

Brick one added zero variants. Brick two adds one (or two) to an **enumerated union cross-checked
across packages**, so this is the determinism/golden surface brick two legitimately touches. Adding a
weather variant means moving these lists **in lockstep** (S8 — a shared symbol is not a private knob;
grep every consumer):
1. `types.ts` — the `LivingBackgroundVariant` union.
2. `dispatch.ts` — `LIVING_BACKGROUND_VARIANTS` runtime array **+** `VARIANT_DEFAULTS` (the weather
   variant needs a color + gradient — cool desaturated grey-blue for rain; a stills-tuned taste slot).
3. `registry.ts` — the `REGISTRY` map + the `./primitives` import.
4. `primitives/index.ts` + root `index.ts` — the export barrels.
5. **`@sa/episode-ir`** — `dispatch.ts`'s header states `LIVING_BACKGROUND_VARIANTS` is *"kept in sync
   with the canonical `LIVING_BACKGROUND_VARIANTS` in `@sa/episode-ir`"* — a FIFTH list in another
   package, almost certainly with a parity test asserting the two match. **Adding a variant will
   re-bless that parity test** — that is the golden surface, and it is legitimate and owned by this
   cut (a new variant SHOULD update the enumerated list; the test exists to force the sync).

**Pre-build recon gap to close (one read):** confirm the `@sa/episode-ir` list + its parity test, so
the design names exactly what re-blesses. WP will read it before building, not assume it.

## D. The mount — reuse brick one's wrapper at a foreground z (the easy 20%)

The mount is brick one's wrapper, re-instantiated at the weather z-band. Determinism surface
(re-examined for foreground, the R2-equivalent): **draw-neutral, same as brick one** — the weather
field uses its own LCG (the `makeLcg` in its `useMemo`), entirely separate from `buildScene`'s
`makeRng`, so `composeScene` is untouched and `GOLDEN_03` cannot move. The field is an
absolutely-positioned `pointerEvents:none` wrapper; the L6 foreground prop SVG is a separate
absolutely-positioned `pointerEvents:none` SVG — they share no draw stream.

**Design question Q2 for master — the weather z-band.** Weather should sit ABOVE the far/background
plane but the question is where relative to characters (`Z.characters=2`) and the L6 foreground prop
sandwich (`Z.foreground=3`):
- **Above everything** (new z > 3): rain falls in front of characters and props — most immersive, but
  risks obscuring the character/dialogue (the thing that must stay legible).
- **Between characters and foreground props** (z = 2.5): rain behind the near props, in front of
  characters — odd (weather behind a foreground lamp).
- **A dedicated weather band just above foreground** (z = 4) at **low opacity** so it reads as
  atmosphere-in-front without obscuring: leaning here, opacity the stills knob (like brick one's 0.2).
This is a z-contract question — adding a weather band to `zContract.ts` is the one core touch, and it
re-blesses `zContract.test.ts` (which pins the Z constants). **That is a second owned re-bless** — and
it is the RIGHT place for it (the contract exists to pin z bands; a new band joins it by contract, not
by luck — the zContract header's own doctrine).

## E. Determinism & re-bless summary (the discriminator, named per master's contract)

- **Mount: draw-neutral** (own-LCG field, `composeScene`/`GOLDEN_03` untouched) — same as brick one.
- **Re-bless surface (owned, legitimate, NOT render-side-only):** brick two is NOT a no-re-bless cut.
  It re-blesses (a) the `@sa/episode-ir` variant-parity test (new variant in the enumerated list), and
  (b) `zContract.test.ts` if a weather z-band is added. **Both are correct re-blesses** — the tests
  exist precisely to force these syncs. This is the honest discriminator: brick two is
  "new-primitive + owned variant/z re-bless," distinct from brick one's "render-side, no re-bless."
- **New primitive test:** `RainField` ships a determinism test (same `time`+`seed` → identical output;
  the fps-bake purity), matching the contract.

## F. Master's calls requested (Rev N)

1. **Ratify build-a-primitive scope** — brick two builds `RainField` (no existing primitive fits);
   the mount reuses brick one's wrapper. Or rule a different approach.
2. **Q1 — one primitive (`variant`-switched rain/snow) or separate primitives?** WP leans one.
3. **Q2 — the weather z-band** (above-everything / between / dedicated-band-low-opacity). WP leans a
   dedicated band just above foreground at low opacity, added to `zContract.ts` by contract.
4. **Confirm the owned re-bless is acceptable** — brick two legitimately re-blesses the episode-ir
   variant-parity test and (if Q2 adds a band) `zContract.test.ts`. This is named honestly because
   master's contract requires the discriminator stated: brick two is **new-primitive + owned re-bless**,
   not render-side. WP confirms before building, surfaces the exact re-blessed goldens, design-then-build.

## G. Ledger forward (Rev N)

… cut-2b ✅ → WP-04a-slice ✅ SHIPPED (brick one, `80aff67e`; Rev M) → **brick two: living-foreground
weather (THIS REV — design: build `RainField`, reuse the brick-one mount at a weather z-band;
draw-neutral mount, OWNED re-bless of the episode-ir variant-parity + zContract goldens; the new
primitive bakes a reference fps for time-purity exactly as DriftField does)** → **brick three: the
scene director** (design-first; seed 1 = atmosphere-per-variant, seed 2 = prop-vocab-per-variant —
weather-per-variant becomes seed 3 once brick two ships: "which scene types get rain/snow") → WP-04b
art pass. WP-05 (PixiJS) out of scope.

**Next concrete action on master's word:** close the one recon gap (read `@sa/episode-ir`'s variant
list + parity test), then build `RainField` (mirror DriftField's fps-baked forward-Euler with
gravity+wind+respawn), sync the registration lists, add the weather z-band, mount at the weather band,
render a weather beat, judge whether rain reads as rain — and confirm the owned re-blesses are exactly
the variant-parity + zContract goldens, nothing more.

**Carry-forward:** R3 (the 03c clamp re-judge against atmosphere) still open from brick one — a
weather render may finally stage a 03c beat; eyeball it then.
