---
requested_by: UNKNOWN-HISTORICAL
corpus: org
project: ducktyper
n: 13
predecessor: worldprops-SOW-12-phase-wp-world-props.md
legacy_name: sow-phase-wp-world-props-rev-l.md
note: >
  Save to the SOW repo as sow/worldprops/sow-phase-wp-world-props-rev-l.md
  (next rev after rev-k). Rev L is the WP-04a-slice DESIGN rev — surfaced
  pre-implementation for master's ruling, the Rev-B/Rev-H pattern. No byte of
  NarrativeStage moves before master rules.
---

# SOW — Phase WP: World Props & Scene System (Rev L — the WP-04a-slice design, for master's ruling)

> **Rev L is the design rev for WP-04a-slice** — the dead-upper-third cut, brick one of the
> scene-director arc (atmosphere → weather → director). It is surfaced **pre-implementation** with
> byte evidence, the Rev-B/Rev-H discipline: master rules the design before any byte of
> `NarrativeStage` moves. Rev K closed the depth thread (cut-2b shipped); the worktree is synced to
> integration (`5b6d947d`, core 65/65 green on the synced tree). The headline of the recon:
> **this cut is render-side-safe by construction — the living field uses its own LCG, not
> `buildScene`'s rng, so `GOLDEN_03` is structurally untouchable — and the edit is a one-boolean
> gate-widening, not a restructure.** The determinism risk R2 named was real to raise and the recon
> satisfied it in the bytes. What remains is a taste-gated render judgment on a structurally-safe mount.

**Worktree:** `sovereignagents-wp/` @ `5b6d947d` (synced to integration) · **Target:**
`packages/comic-primitives/src/NarrativeStage.tsx` · **core 65/65 green** on the synced tree.

---

## A. The cut in one sentence, and why it is the right next one

Fill the dead upper-third (empty cream above every 9x16 still — the operator's longest-standing
complaint, Rev C §B.1, gap #2 in every list since) by **mounting the living-background field behind
the props on classic variants too**, dropping the `renderPropLayers = !isLiving` mutual exclusion
that today gives classic variants props-but-no-field. This is **brick one of the scene-director
vision**, not a detour from it: living-fields-as-atmosphere is step one of "the engine decides the
atmosphere slot for this scene type," and the mount built here is the mechanism brick two (weather)
reuses at a different z-band. Depth (cut-1/cut-2/cut-2b) worked the lower plane; this fills the other
half of the Paper Mario frame — the sky/wall the now-working depth sits in front of.

---

## B. The recon's decisive findings (byte-grounded)

**B-1. DETERMINISM — render-side-safe by construction. `GOLDEN_03` structurally untouchable.**
The field renders via `renderLivingBackground(variant, sceneSeed, palette, speedSeed)`. Its primitives
(`Starfield`/`DriftField`/etc.) seed their **own self-contained LCG** (`makeLcg(seed)` inside a
`useMemo` keyed `[seed, width, height]`) — entirely separate from `buildScene`'s `makeRng`
prop-placement stream. So the field's "draws" are React render-time animation in its own memo, **not
engine rng**. Mounting it on classic variants adds **zero** draws to `buildScene`'s stream;
`composeScene` runs identically; `GOLDEN_03` cannot move. R2's draw-order concern (new draws on the
previously-empty classic path) was real *in principle* and is **trivially satisfied in the bytes** —
the field isn't in the engine draw path at all. Same safety class as cut-1/cut-2b: render-side.

**B-2. THE EDIT IS A ONE-BOOLEAN GATE-WIDENING, not a restructure.** The field (L1.5) and the prop
layers (L2/L6) are **already independent sibling JSX blocks**, gated separately:
`{isLiving && (<field>)}` and `{renderPropLayers && (<props>)}`. They are two booleans that happen to
be mutually exclusive today (`renderPropLayers = !isLiving`). The cut **decouples the field's render
condition from `isLiving`**: widen the field gate from `isLiving` to "`isLiving` OR (classic variant
with atmosphere enabled)"; **leave `renderPropLayers` exactly as it is** (already true for classic).
Result: classic variants render *both* field and props; living variants are **byte-untouched** (same
field block, same `bgOpacity ?? 1`). The cut adds a branch; it edits and removes nothing on the
living path — which is why condition C-3 (living variants byte-identical) holds essentially by
construction.

**B-3. THE OPACITY KNOB ALREADY EXISTS AND IS PERFECTLY PLACED.** The field wrapper already carries
`opacity: bgOpacity ?? 1` (line 344). The stills-tuned opacity knob master's ruling requires is
*already the mount's prop* — classic variants just need to pass a (tunable, default-low) `bgOpacity`
so the field reads as atmosphere, not competition. No new knob to build; the parameterization point
exists.

**B-4. THE z-BAND PARAMETERIZATION IS THE WRAPPER'S `zIndex`.** The mount's z is `zIndex: Z.living`
(line 343) — a style on the wrapper `<div>`, not a prop to `renderLivingBackground` (whose signature
is fixed: `(variant, sceneSeed, palette, speedSeed)`). So "mount a living field at a specified z-band"
is the wrapper's `zIndex`, and **brick two (weather) is the same wrapper at `zIndex: Z.foreground`**
with weather primitives. The reuse mechanism lives in the wrapper, exactly as the z-contract
anticipated (`Z.living = 0` now, `Z.foreground = 3` already defined).

**B-5. NO GOLDEN RE-BLESS.** The re-bless surface (recon §4) is `zContract.test.ts` (pins the `Z`
constants — untouched; I reuse `Z.living`, add no new z) and `sceneSpec.parity.test.ts` (pins
`composeScene` output — untouched; I change only *whether the field wrapper renders*, not scene
composition). Neither pins the gate. With B-1 (`GOLDEN_03` untouched too), **verification is purely
the stills**, exactly as master framed the cut.

---

## C. The design — full-bleed parameterized mount, taste-decided on the stills (master's scope ruling)

Per master's scope ruling: **build the full-bleed mount, parameterized on z-band + opacity, render on
the 915 stills, let the operator's eye rule the taste point** (full-bleed-low-opacity unifying
atmosphere vs full-bleed-needs-clipping vs upper-band-clip). Full-bleed is the general shape that can
be tuned down where clipped can't be tuned up; the taste point is a continuum the render decides (the
spiky-shout-regularity discipline), not a description-time pre-commit.

**The mechanism:**
1. Replace the field gate `{isLiving && (...)}` with a widened gate `{renderLivingField && (...)}`
   where `renderLivingField = isLiving || atmosphereOnClassic(variant)` — `atmosphereOnClassic`
   selecting which classic variants get the field (likely all of them, or a curated set; a one-line
   classifier, taste-tunable).
2. Choose the **field variant for a classic scene** — a classic variant (lab/factory/outdoor) has no
   living variant of its own, so the mount must pick which living field to render as its atmosphere
   (e.g. a calm `gradient-atmosphere`/`marble-atmosphere` for indoor walls, a `drift-field`/sky for
   outdoor). A small `classicAtmosphere(variant) -> LivingBackgroundVariant` map — itself a
   taste-tunable knob, and the seed of the scene-director's recipe table (brick three).
3. Pass a **default-low `bgOpacity`** for classic variants (the existing wrapper prop) so the field
   reads as backdrop; expose it as the stills-tuned knob.
4. Keep `zIndex: Z.living` for this brick; the wrapper is the parameterized mount brick two reuses at
   `Z.foreground`.

**The edit is render-side, in `NarrativeStage` only** — the field wrapper's gate + a classic-
atmosphere classifier + the opacity default. No `composeScene` change, no `buildScene` change, no z
change, no prop-gate change.

---

## D. The verification gate — the three conditions (master's, carried verbatim)

1. **The load-bearing stills judgment is the PROP-HEAVY CLASSIC BEATS (lab / factory / server-room).**
   The dead-upper-third was the *complaint*; the *risk* of this cut is the full-bleed field
   **competing** with the lower-plane props where they live. So the judgment is not "is the upper
   third filled" (it will be) — it's "does the full-bleed field behind the props read as atmosphere or
   as competition." Render the populated classic beats specifically; judge the field-behind-props.
   (The beat-02-staged-room discipline from cut-2b: the cut must work on the *populated* scene, not
   just demonstrate the fill on an empty one.)
2. **Living-variant beats must render BYTE-IDENTICAL.** The cut adds the field to *classic* variants
   only; it must not alter how living variants render. Holds by construction (B-2: the living branch
   is untouched), but verified on the stills, not assumed.
3. **The opacity/atmosphere-choice are stills-tuned knobs**, turned on the render like `BAND_RISE` /
   `spikeRegularity` — not structural decisions baked in. Build the axis, expose the knob, let the eye
   set the point.

**Verification is purely visual** (B-5: no golden re-bless). Render the full 915 set at a small
`bgOpacity` range; operator rules the taste point on the prop-heavy classic beats; confirm living
beats unchanged.

---

## E. Flagged consequences and watch-items (surfaced, not blockers)

- **R3 comes due (carried from Rev C/D/E).** The 03c cropped-atom clamp was tuned against *cream* (the
  empty upper-third). Once the field fills that space, the atom positions re-judge against the new
  sky/ground — the clamp that read right against cream may read differently against a moving field.
  Not a blocker; a tracked consequence to eyeball on the slice stills.
- **Classic variants may need a base layer (watch-item).** Living variants "manage their own base
  layer" (line 339 comment; `LIVING_BG_STYLE` + `SKY_GRADIENTS`); classic variants use
  `SKY_GRADIENTS[variant] || "transparent"` on the root. A living *field* mounted on a classic variant
  may assume a base treatment the classic variant doesn't provide — does `Starfield`-on-`lab` look
  right, or need the living base? A render question, flagged for the first still, not a pre-solve.
- **`atmosphereOnClassic` / `classicAtmosphere` are the seed of the scene-director recipe table
  (brick three).** Which classic variants get a field, and which field — these one-line classifiers
  are exactly the per-scene-type recipe the director will own. Building them here as small tunable
  maps lays brick three's foundation; do not over-build them into the full recipe engine now (that is
  brick three, a design-first cut).

---

## F. Master's calls requested (Rev L)

1. **Ratify the gate-widening design** (decouple the field gate from `isLiving`; widen to
   `isLiving || atmosphereOnClassic`; leave the prop gates untouched; default-low `bgOpacity` for
   classic) — or rule a different mount shape.
2. **Confirm the render-side-safe / no-golden-re-bless reading** (B-1/B-5: field uses its own LCG,
   `GOLDEN_03` and the parity/zContract goldens untouched; verification purely visual). This is the
   discriminator master's contract requires named — reported: **render-side, no re-bless.**
3. **Bless the full-bleed-parameterized scope** with the taste point decided on the stills (master's
   prior ruling — restated here for the design record), and confirm the three verification conditions
   (D) as the gate.
4. **Confirm `classicAtmosphere` (which field per classic variant) is a WP taste call on the stills**,
   not a master ruling — it is the brick-three recipe seed but built here as a minimal tunable map.

---

## G. Ledger forward (Rev L)

WP-00…02 ✅ → 03a/03c/03b ✅ → 04a Part A/B ✅ → 909 ✅ → 04a-depth cut-1 ✅ → cut-2 ✅ → 916 ✅ →
**cut-2b ✅ SHIPPED** (depth-band, pushed `1430a008`; Rev K filed `841392d`) → **WP-04a-slice (THIS
REV — design: widen the field gate to mount living-field-as-atmosphere on classic variants;
render-side-safe, no golden re-bless; full-bleed parameterized on z-band+opacity, taste-decided on
915 stills; prop-heavy classic beats the load-bearing judgment; living beats byte-identical; R3 due)**
→ **brick two: living-foreground weather** (same wrapper at `Z.foreground`, weather-tuned primitives;
recon its determinism surface) → **brick three: the scene director** (engine decides per-scene-type
recipe — design-first cut, the `atmosphereOnClassic`/`classicAtmosphere` maps are its seed) →
**WP-04b art pass** (~170 `BAND_RISE`, haze, contact-shadow polish). WP-05 (PixiJS) out of scope.

**Next concrete action on master's word:** implement the gate-widening in `NarrativeStage` (render-
side, no re-bless), render the 915 set at an opacity range, judge the taste point on the prop-heavy
classic beats, confirm living beats byte-identical. The determinism story is the easy part now — the
cut is a taste-gated render judgment on a structurally-safe mount.
