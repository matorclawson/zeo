# SOW — Phase WP: World Props & Scene System (Rev E — Part B done, the Paper Mario depth model)

> **Rev E is the depth-model rev.** Rev A is the contract; Rev B split WP-03; Rev C
> re-sequenced after the patience signal; Rev D handed Part B to master and banked
> S6/S7/S8. Rev E records what Rev D's Part B *produced* — indoor characters grounded
> as the **near actor** — and, more importantly, captures the reframe that NO prior
> rev contained: **the Paper Mario depth model.** The operator supplied it with a
> screenshot mid-cut, and it changes the remaining 04a from "fill atmosphere/far/mid/
> floor slots" to "place 2D cutouts at DEPTH on a receding plane." This is the rev
> master plans the rest of 04a from.

**Branch:** `feat/54-arxiv` · **HEAD:** `4adf47ed` (BR work at tip; Part B commit
pending clean WP label — see §F)
**Status:** WP-00…02 ✅ · 03a ✅ · 03c ✅ · 03b ✅ · 04a Part A ✅ · **04a Part B ✅
SHIPPED+VISIBLE (indoor char grounded as near actor, INDOOR_DROP=22)** · 909 ✅ CLOSED ·
**depth model = the reframed 04a-rest, THIS REV** · core 51/51 green

---

## A. Part B shipped — and it validated a bigger idea than it set out to fix

Master ruled Part B **Option 2** (indoor dispatcher offset, not variant-aware
`floorLine`) on the lock-model principle: don't push a local indoor-composition change
up through a shared core symbol FX clearance + a 913 golden depend on. Shipped exactly
to that ruling:

- **Mechanism:** `CharacterDispatcher` resolves the scene variant from the
  `stageTimeline` it already receives (mirroring `EnvironmentDispatcher`'s
  `findLastActiveBefore(e => e.kind==="environment")`) — **zero new props, no
  threading, no prop-contract change at the dispatcher boundary.** `yAnchorStyle` gains
  the scene variant and gates on `floorTreatment(sceneVariant)==="tiled"`.
- **The desync guard (master's binding constraint) is in the bytes:**
  `calc(${floorLine(aspectRatio)} - ${INDOOR_DROP}%)` — computed RELATIVE to the frozen
  `floorLine`, never a sibling absolute. If `floorLine` ever moves, indoor tracks it.
  Confirmed not constant-folded (the `calc()` string passes through to CSS).
- **The FX read-path confirm (master's gate) is satisfied-by-bytes:**
  `bubblePlacementUtils.ts` imports `floorLine` directly (line 12) and computes
  clearance from it (line 99) — it does NOT read `CharacterDispatcher`'s rendered
  position (zero `CharacterDispatcher` import). So Option 2's offset is provably
  invisible to FX's clearance contract; `floorLine` stays frozen.
- **Verification (master's gate — purely visual, no golden pins feet):**
  - REGRESSION (correctness, judged FIRST): outdoor/garden/void/starfield/lattice —
    Rod byte-unchanged from Part-A. The `floorTreatment!=="tiled"` gate held.
  - TASTE: `INDOOR_DROP` tuned 14→22 across two renders (14 undershot — feet mid-band;
    22 lands feet at the floor's front edge). Rod now stands big+low+front on the
    indoor beats (lab/factory/office/server-room/marketplace).
- 51/51 core, episodes lint green. (verify-full is pre-existing-red — §F.)

**The validation:** grounding Rod low+front, with the existing furniture sitting
higher+smaller behind him, made indoor scenes read with REAL DEPTH — server-room and
lab show three depth bands (Rod near, desks mid, far monitor back). The "furniture
floats" read from the 14% render was actually "furniture is at a different depth and
the near actor wasn't grounded to contrast it." This is the seed of §B.

---

## B. THE PAPER MARIO DEPTH MODEL — the reframe no prior rev contained

The operator supplied the governing mental model mid-cut, with a Paper Mario
screenshot. It supersedes the "slot recipe" framing of Rev B §B.3 (atmosphere → far →
mid → floor → near) — not by contradicting it, but by naming WHAT the slots are FOR
and HOW to place within them.

**The model:** every object is a flat 2D cutout — character, furniture, props, trees.
The 3D does NOT come from the cutouts having depth. It comes from **placing flat
cutouts on a RECEDING ground plane at DIFFERENT depths**, where depth d∈[0 near…1 far]
drives three coupled variables:
  1. **Y-on-plane** — near = LOW on screen (feet near bottom); far = HIGHER up the
     receding plane.
  2. **Scale** — near = LARGER; far = SMALLER.
  3. **Stacking** — nearer draws OVER farther (z-order = −d).
  4. (optional) **Atmospheric perspective** — far slightly hazier/lighter (the
     screenshot's back trees show it).

**The load-bearing insight:** a scene reads as 3D when objects are **SPREAD across d**,
not clustered at one d. Mario (d≈0: big, low, front), fence (d≈0.4: mid, partly
behind Mario), trees (d≈0.8: small, high, back). **The spread IS the depth.**

**What this corrects about our own prior plan:** the furniture "grounding" I was about
to build — character + furniture + floor on ONE shared plane — is the FLAT failure
mode (cardboard cutouts in a row). The screenshot caught it before it shipped. The
right treatment is the opposite: furniture at VARIOUS depths, deliberately spread.

**What we already have toward it (byte-grounded):**
- The floor recedes (tiled grid, `rotateX(58deg)`) — that's the plane. ✓ (Part A)
- The near actor is grounded low+front. ✓ (Part B — Rod IS the Mario)
- Furniture `position` slots (`bottom-*` vs `left/center/right`) ALREADY differentiate
  near vs. set-back, which is why depth emerged accidentally. The slots are a latent
  depth axis.
- The engine already height-varies orbital props (the atom/lamp) — they're the "far
  tree" layer.

**What's MISSING (the 04a-rest cut):** depth is currently ACCIDENTAL, not DELIBERATE.
To make it intentional:
- A pure `depthTransform(d) → {scale, yOffset, z}` helper in `@sa/core` (data in/out,
  testable, golden-able — the same pure-core discipline as `floorTreatment`).
- Map furniture `position` slots → explicit depth bands (`bottom-*`→d≈0 near big low
  front; `left/center/right`→d>0 set back, scaled, raised, drawn behind the near actor).
- Apply scale·Y·z per placed object from its depth band.
- Optional atmospheric haze on the far band.
- The dead upper-third (still empty cream above every scene) wants the living-field
  atmosphere slice to fill it — the OTHER 04a cut (Rev C/D's 04a-slice), which is the
  "sky/treeline" layer of the Paper Mario frame.

---

## C. What's missing from the program as a whole (the honest gap list)

Reconciling all five revs against the current stills, the gaps between "where we are"
and the operator's bar (70% Kurzgesagt at daily cadence):

1. **Deliberate depth (§B)** — the headline missing piece. Depth emerged by accident
   from Part B; it must become an explicit, tunable model. This is 04a-rest's core.
2. **The dead upper-third** — every 9x16 still has empty cream/grey above the scene
   (the landscape-band-cropped-by-portrait problem, Rev C §B.1). The living-as-
   atmosphere slice (04a-slice) fills it; without it, ~half the frame is wasted even
   with depth working below.
3. **Furniture has no shadows-on-the-plane** — Paper Mario cutouts cast contact
   shadows that PIN them to the floor. Our furniture has drop-shadows but they don't
   sit on the perspective plane, so even at the right depth a cutout can read as
   floating. Contact-shadow-on-plane is part of the depth model.
4. **No atmospheric perspective** — far objects are full-saturation, full-contrast.
   The screenshot's back trees are hazier; ours aren't. A depth→opacity/desaturation
   ramp is cheap and high-impact.
5. **Living variants are still bare** (08/10/11) — the living field renders but no
   props/depth; Rod floats centered on wallpaper. The atmosphere-slice + depth model
   should reach these too (living field as the atmosphere band, props at depth in
   front).
6. **03b A/B still deferred-and-unrun** (S6) — repulse shipped+correct, attenuate
   never rendered. "Repulse is keeper" remains unestablished; comparison owed on the
   same three promote beats IF triggered.
7. **boЯ mirrored-sprite** on right-position beats — out of WP scope, still owed to
   master for the character/sticker pipeline.

---

## D. The reframed ledger (Rev E)

Done: WP-00…02 → 03a → 03c → 03b → 04a Part A → **04a Part B (near-actor grounding)** →
909 closed.

Remaining, re-sequenced under the depth model:

1. **WP-04a-depth (was "04a-rest", now the headline cut).** The deliberate Paper Mario
   depth model: pure `depthTransform(d)` in core; furniture position-slots → depth
   bands; scale·Y·z per object; contact-shadow-on-plane; optional atmospheric haze.
   Taste-gated on 915 re-renders. **R-contract:** if any object's depth derives from a
   seeded value, the depth transform must be POST-DRAW/PURE (like the 03c clamp) — no
   new rng in the depth pass, or the determinism golden breaks. State "depth transform
   is pure, applied post-placement" and prove on the golden.
2. **WP-04a-slice (living-as-atmosphere full-bleed).** Drop `renderPropLayers=!isLiving`;
   render the living field behind props on classic variants to fill the dead upper-
   third (the sky/treeline band). **R2 (carried):** pin the draw-order — "field draws
   fully THEN props" — and confirm living-variant goldens unperturbed (mounting a field
   on a classic variant introduces draws that don't happen today). Re-judges R3 (the
   03c clamp against the new atmosphere).
3. **WP-04b — the art/taste pass.** Palette discipline, density, atmospheric-haze
   tuning, contact-shadow polish — judged entirely on 915 re-renders. Iterative.

WP-05 (PixiJS spike) still out of scope — but note the depth model STRENGTHENS the
WP-02 pure-core contract: `depthTransform` is exactly the kind of backend-agnostic
scene math a PixiJS adapter would consume identically.

---

## E. Master's calls requested in this rev

1. **Ratify the depth model as 04a-rest's core** (the pure `depthTransform` + furniture
   position-slot→depth-band mapping + contact-shadow-on-plane), and its R-contract
   (depth transform pure/post-draw, golden unperturbed). Or rule a different depth
   encoding.
2. **Sequence:** depth model (04a-depth) FIRST, then atmosphere-slice (04a-slice), then
   art pass (04b)? Or atmosphere-slice first (it fills the dead third, the loudest
   visible gap) then depth? WP bias: depth first — it's the structural win that makes
   the atmosphere band have something to sit behind; but the dead-third is the
   operator's longest-standing complaint, so master may invert.
3. **Part B commit hygiene** (§F): the INDOOR_DROP=22 edit needs a clean WP label;
   rule on its disposition if it rode into BR/sows commits.
4. **03b A/B:** confirm it stays deferred-and-unrun (carried from Rev D, unchanged).

---

## F. Carried / housekeeping (recorded)

- **909 — CLOSED (was elevated in Rev D).** Settled by controlled re-render: rendered
  twice, all 4 midpoint stills AE=0 (byte-identical). The original 19.6% AE did NOT
  reproduce — a one-off from two uncached renders sampling the sidebar's startFrame
  spring at different sub-frame positions (FX fixture, not a WP scene; +/○ cache
  markers confirm). Scene-engine determinism invariant INTACT (golden, 51/51). Recorded
  /home/claude/wp03-ruling/909-CLOSED.md. NOT a P1.
- **verify-full is pre-existing RED (non-WP).** Three failures — `retime-stage` (audio
  anchoring), `voice-loader` (`Cannot find module '@sa/studio/character'`),
  `cache-key-and-cache` (audio cache). All in audio/voice/studio; NONE imports
  `CharacterDispatcher`/`floorLine`/`floorTreatment`. `render-diagnostics` passes 75/75
  IN ISOLATION but fails inside verify-full → an ORCHESTRATION FLAKE (stale
  `@sa/studio/character` build the sequence doesn't rebuild before `@sa/voice` consumes
  it), not stable logic failures. **A broad gate that's red for unrelated reasons can no
  longer certify ANY cut** — flag for the audio/voice/studio owner. Until restored, WP
  self-certifies on per-package gates (episodes lint + core 51/51).
- **Commit hygiene (Part B):** the INDOOR_DROP=22 edit showed present-but-clean with no
  WP-labeled commit in the last 8 (HEAD=`4adf47ed BR-01`, before it `160b3a2b "adding
  more sows"`). It must land as its own labeled WP commit — NOT folded into BR/sows work
  (the `9a745d8f` mislabel lesson). The Part B commit heredoc diagnoses where it landed
  and commits cleanly if dirty.
- **G1 (scoped, from Rev D):** `9a745d8f` carries 8 WP files (correct) + FX's
  `sa-tail-seam-scan.mjs` (real mislabel, KEEP as the doctrine's worked example) + the
  `.sa-applied-tarballs.log` (correctly shared — that flag WITHDRAWN). Pushed →
  record-don't-rewrite.
- **R3** — 03c clamp provisional-until-atmosphere (re-judge when 04a-slice lands).
- **`NarrativeStage.tsx.bak`** — inert litter, flag for cleanup.
- §7-b: core stays `@sa/core`. §7-c: prop-budget is an 04 taste call.

---

## G. Standing principles (full set, S1–S8)

- S1 — explicit-path commits; never `git add -A` (the branch carries WP+FX+BR+LS).
- S2 — grep-first / live-bytes-win; replay the seed before theorizing.
- S3 — stills are the verdict.
- S4 — front-load visible payoff (honored: 03c/03b/04a-A/04a-B all visible).
- S5 — installers converge, not anchor-replace.
- S6 — a verification that didn't run is unrun, not passed (the 03b A/B no-op; the
  "render produced stills so verify-full is probably fine" near-miss this rev).
- S7 — re-grep after every write; the formatter rewraps.
- S8 — a shared symbol is not a private knob (floorLine; and Part B's scene-variant,
  where `state.variant` was the CHARACTER variant, not the scene — caught before
  shipping a silent no-op gate).
- **S9 (NEW) — consistency is not depth; the shared plane is the flat trap.** Aligning
  objects to one ground line makes them CONSISTENT but FLAT. Dimensionality comes from
  spreading flat cutouts across a depth axis (Y+scale+z), not from making them agree on
  one baseline. (The Paper Mario reframe — the furniture-on-Rod's-plane cut, withdrawn
  before it shipped.)

---

## H. Ledger forward (Rev E)

WP-00…02 ✅ → 03a ✅ → 03c ✅ → 03b ✅ → 04a Part A ✅ → **04a Part B ✅ (near-actor
grounded)** → 909 ✅ closed → **WP-04a-depth (the Paper Mario depth model — pure
depthTransform, furniture depth bands, contact shadows, haze)** → WP-04a-slice
(living-as-atmosphere, fills the dead upper-third) → WP-04b (art pass). WP-05 (PixiJS)
out of scope but reinforced by the depth model's pure-core shape.

**Next concrete action on master's word:** ratify the depth model + sequence (depth
first vs atmosphere first), then cut WP-04a-depth — the cut that turns accidental
dimensionality into the deliberate Paper Mario world.
