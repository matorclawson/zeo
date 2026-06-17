# SOW — Phase WP: World Props & Scene System (Rev A)

**Repo:** `sovereignagents-platform`, branch `feat/54-arxiv` · **Role split:** architect/reviewer (master Claude) rules forks; implementing Claude (WP Claude) recons, builds, and ships idempotent `.tar.gz` cuts; operator (riverar) applies, renders, and judges.
**Runs in parallel with:** Phase FX (bubble-style, flip-print — owned by FX Claude) and Phase LS (LS-07+). This SOW **takes ownership of the depth/“orange pill” defect** away from FX.

---

## 0. Doctrine (inherited, non-negotiable)

- **Model proposes, humans freeze, downstream is deterministic.** The scene engine is downstream: same IR + same seed → byte-identical scene, forever.
- **Grep-first / live-bytes-win.** Header comments, prior reports, and external recon (incl. Gemma's) are *leads, not facts*. Every claim in §2 marked ⚠ must be verified against committed bytes before any anchor is written.
- **Installers:** idempotent, stage-then-swap atomic, fail-loud anchors on current bytes, `.sa-applied-tarballs.log` is the sole oracle, delta-on-HEAD.
- **Oracles:** `make verify-full` + the `episode-midpoints` stills target. **Stills are the verdict** — this program's predecessor (FX placement) proved that a render instrument beats four rounds of theory.
- **lint:ci** = `ESLINT_STRICT=1 --max-warnings=0` (sonarjs complexity 15).

---

## 1. Why this phase exists (the product gap)

Individually excellent parts, collectively basic scenes. The repo already contains: a complete procedural placement engine with a physics grammar (anchored / suspended / orbital), ~30 hand-crafted retro-futurist SVG props, nine living-background primitives (differential-equation / Kandinsky-style animated fields in `@sa/atmospherics`), seeded determinism, and depth-of-field. Yet rendered scenes read as flat and sparse, and the system's one emergent behavior this week was a defect: a blurred orange orbital compositing visually *onto* Rod's face.

Phase WP turns "stuff behind the characters" into a designed, character-aware, backend-agnostic subsystem — the layout-artist crew member, finished.

---

## 2. Current-state census — verified vs. hearsay

**Verified bytes (cited from committed files in this program's recon):**

- `packages/core/src/sceneEngine.ts` — **the placement engine is COMPLETE, pure, and already backend-agnostic.** `buildScene(variant, seed, aspectRatio) → PlacedProp[]`. Three passes: `placeAnchored` (floor-locked, dispersion `minGap = 0.16·W`), `placeSuspended` (per-kind Y bands, 32% foreground-promotion), `placeOrbital` (golden-ratio energy centers via `attractorPos`, opacity 0.055–0.22, blur 2–7px via `scaleToBlur`). Seeded FNV/LCG RNG (`makeRng`, `hashSeed`). Zero React, zero DOM. This file is the proof the pure-core/adapter split is *achievable* — it already exists at the math layer.
- **Living backgrounds still run the prop engine.** `VARIANT_MAP` maps all nine living variants (`starfield`, `diamond-wave-lattice`, …) to `LIVING_VMAP` (orbital: `OrbitalDecoration`, `StarburstOrnament`; suspended: `OrbitalCloud`, `BoomerangBanner`) with `LIVING_BUDGET = {anchored: 0, suspended: 1, orbital: 4}`. **913's scenes therefore carry up to 4 orbital props + 1 suspended prop on top of the procedural field.**
- `OrbitalDecoration` = orange (`#E8621A`) nucleus + three orbital ellipses; `placeOrbital` gives it blur up to 7px and clamps position only to the viewport (24px inset) — **no character-zone avoidance anywhere in the engine.**
- `worldProps.tsx` (header says `packages/animated-comic/src/primitives/`) — the prop catalog: ~30 SVG components + `renderPropInner`/`renderElement` (the React-SVG adapter; applies `filter: blur()` per prop).
- `NarrativeStage` (`@sa/comic-primitives`) layer contract, from FX recon HE4/HB1: L1.5 living background (`absolute`, `inset 0`, **no z**), L2 background SVG (`svgBaseStyle`, **no z**), L3/L4 floor/grain, L5 characters (`relative`, **z2**), L6 foreground SVG (**z3**). Source order is correct; backgrounds paint below characters today — *by source order and auto-z, not by pinned contract.*
- `EpisodeComposition.tsx` — `EnvironmentDispatcher` (→ `NarrativeStage`) wraps `CameraDispatcher`; `FurnitureDispatcher` + `CharacterDispatcher` inside the camera; notation/captions/bubbles outside. `FurnitureDispatcher` contains a **TEMP `zIndex: 9999` debug box** (confirmed stray scaffold; latent bug on any furniture-bearing episode).
- `EnvironmentDispatcher` — per-moment `sceneSeed` from the IR (`T10-auto-variety`), episode-constant `speedSeed`, `palette`, `bgOpacity` all thread through. The IR-side contract is healthy.

**Hearsay — verify before acting (⚠):**

- ⚠ Gemma reports `worldProps.tsx` at `packages/render-remotion/src/worldProps.tsx`; the file's own header says `packages/animated-comic/...`. Header comments have lied before (`Equation.tsx` carried its old path after a copy — the **two-trees lesson**). There may be one file with a stale header, or **two copies**. WP-00 resolves which exists, which is imported, and by whom.
- ⚠ Gemma reports the placement math "incomplete or trapped." The bytes above falsify "incomplete"; "who actually calls `buildScene`" (NarrativeStage? which layer renders its output?) is unverified and is WP-00's first question.
- ⚠ Whether the L2 SVG `viewBox` (e.g. `1080×440` for living variants per `VIEWPORT_H`) maps to canvas in a way that lands orbital props in the character band — compute, don't assume.

---

## 3. The motivating defect, reframed (import from FX)

Four FX recon rounds established: **the layer order on 913 is correct** (backgrounds below z2 characters by source order + auto z). The "orange pill over Rod's face" is therefore not a stacking leak. The prime suspect, from §2: a `LIVING_VMAP` **orbital prop** (`OrbitalDecoration`, orange, blurred 2–7px) placed by `buildScene` with no knowledge of where characters stand — *correctly behind* Rod, but saturated, face-height, and abutting his sticker outline, so it **reads** as on him. The atmospherics refactor (`e6a15931`) is the likely origin of when this combination started rendering.

**WP-00 must prove or kill this with arithmetic, not opinion:** replay `buildScene(<beat's variant>, <beat's IR seed>, "9x16")` for the offending beat, map prop coordinates through the actual viewBox→canvas transform, and name the element at the pill's position. Deterministic seeds make the scene exactly reproducible — this is the whole point of the freeze doctrine, used as a debugging instrument.

Whatever the identification, the *class* of defect is the deliverable: **the scene engine is character-blind.** Fixing one seed is worthless; teaching the engine about the character band is the cut.

---

## 4. Target architecture

```
@sa/core (or extracted @sa/scene)        ── PURE: buildScene, prop grammar, seeds,
   PlacedProp[] + SceneSpec                 character-aware constraints, z-contract
        │                                    (data in, data out — testable, golden-able)
        ├── adapter: react-svg (today)    ── worldProps catalog + renderElement
        ├── adapter: pixijs (future)      ── same PlacedProp[], WebGL draw calls
        └── adapter: webgpu (future)
```

Principles:

1. **The contract is `PlacedProp[]` (+ a small `SceneSpec` envelope: variant, seed, palette, layers).** Everything above the adapter line is pure data and pure functions — already true for `buildScene`; WP makes it true for the *whole* scene decision (including z-layer assignment and character avoidance), so PixiJS/WebGPU backends consume identical scenes.
2. **Prop catalog stays per-backend; grammar stays in core.** The SVG components are the SVG backend's asset library, not the contract. `PROP_CLASS`/`PROP_GRAMMAR` (currently duplicated in core *and* worldProps ⚠) collapses to a single core-owned source.
3. **Characters become first-class scene inputs.** `buildScene` (or a wrapping `composeScene`) accepts the character band/anchors (from `resolveCharacterAnchorPx` math — note: geometry only; no package import cycle, mirror the two-suite pattern from FX `-11` if needed) and treats them as **repulsors for orbital/suspended passes** and a **saturation/opacity ceiling** for anything placed behind the band. Same craft rule as bubble placement: the engine knows where the actors are.
4. **Z becomes a pinned contract, not an emergent property.** Named constants (e.g. `Z = {living: 0, background: 1, floor: 1, characters: 2, foreground: 3}`) exported from one place, consumed by `NarrativeStage`, asserted by a golden. Today's correctness-by-source-order survives refactors only by luck; the atmospherics refactor already demonstrated the luck running out once.
5. **Depth recipe, not flat layers.** A scene = atmosphere (living field, low contrast) → horizon/silhouette → far props (blur 3–7, low opacity) → mid props → floor → characters → near/foreground props (z3, the 32% promotion already in `resolveSuspendedLayer`). The pieces all exist; WP-04 composes them deliberately per scene variant.

---

## 5. Cut ledger

**WP-00 — `phase-wp-census-and-pill`** (recon + one fix; small)
- Census: who imports `buildScene`; where `renderElement` output mounts (which NarrativeStage layer); resolve the worldProps one-file-or-two question (⚠); document the viewBox→canvas transform; confirm living variants render props (and whether that pre/post-dates `e6a15931`).
- **Pill arithmetic:** replay the offending beat's seed; name the element; record coordinates vs. Rod's rect in the census doc.
- Fix only what the arithmetic convicts, with the narrowest correct change: if it's a character-blind orbital → ship the **interim guard** (exclusion band: orbital/suspended candidates rejected or opacity-floored within the character floor band) as the first character-aware constraint; if it's genuinely a z leak → pin the z contract early.
- Rider: delete the `FurnitureDispatcher` TEMP `zIndex: 9999` box (confirmed, ready; label as latent-furniture-bug fix, *not* the 913 defect).
- Oracle: 913 midpoint stills — pill gone, scene otherwise unchanged; `buildScene` determinism golden (same seed → deep-equal output) lands here as the program's first test.

**WP-01 — `phase-wp-z-contract`**
- Named z constants in core; `NarrativeStage` consumes them; explicit `zIndex` on L1.5/L2 (today: implicit) and assertions. Golden: render-free DOM-structure test or constant-consumption test; stills confirm no visual change (a *no-op by design* cut, like the `-10` retime arm).

**WP-02 — `phase-wp-pure-core-extraction`**
- Single source for the prop grammar; `SceneSpec`/`PlacedProp` as the published contract; move any scene *decision* logic currently living in React (NarrativeStage/adapters ⚠ — census decides) down into core. If `worldProps` has two copies, the dead one is recorded (FX dead-husk precedent: record, don't delete in the same cut). Explicit acceptance: **a Node script with no DOM can produce the full scene description for any (variant, seed, ratio)** — that script becomes the future PixiJS backend's fixture generator.
- Renderer-side `renderElement` stays the react-svg adapter; document the adapter interface in the package README.

**WP-03 — `phase-wp-character-aware-composition`**
- The full version of WP-00's interim guard: character anchors/band as engine inputs; orbital repulsion radius; suspended-band clipping; saturation/contrast policy for props within N px of a character rect (opacity ceiling or palette shift to neutrals). Adversarial golden: seed sweep (e.g. 100 seeds × lab/living variants) asserting **no orbital prop above opacity X intersects the character band** — the scene engine's analogue of the bubble clearance golden.
- Decision for operator embedded here (see §7-a): repulse vs. attenuate.

**WP-04 — `phase-wp-depth-and-art-direction`**
- The "backgrounds look ultra basic" cut. Per-variant depth recipes combining atmospherics field + horizon + prop passes; density/budget retune; palette discipline (brand tokens; orange reserved for accents, never face-height mass); optional parallax hooks for the camera. Judged entirely by stills across 912/913/002 + one new fixture, `914-fixture-scene-matrix` (one beat per scene variant — the scene system's 913).
- This cut is **taste-gated**: ships with a contact-sheet stills set for riverar; expect iteration.

**WP-05 (future, not this SOW's commitment) — `phase-wp-pixi-adapter-spike`**
- Consume `SceneSpec` in PixiJS for one variant; proves the WP-02 contract. Scheduled only after FX/LS arcs close.

Sequencing: WP-00 → WP-01 → WP-02 can proceed without operator taste input; WP-03/04 interleave with riverar's judgment. No cut touches `BubbleRenderer`, notation, or compiler surfaces — zero collision with FX/LS Claudes by construction (shared file risk: `NarrativeStage.tsx` and `EpisodeComposition.tsx` only; FX's remaining cuts touch `comic-primitives/BubbleRenderer` and `CharacterDispatcher` — coordinate via master Claude if a cut must touch `EpisodeComposition`).

---

## 6. Oracles, fixtures, goldens

- `914-fixture-scene-matrix`: one beat per scene variant (8 classic + selected living), fixed seeds, minimal dialogue. The `episode-midpoints` target renders one still per variant = the scene contact sheet. (Fixture IDs 900–919 are the multi-program coverage range per LS-00.)
- Goldens: `buildScene` determinism (WP-00); z-contract consumption (WP-01); pure-core no-DOM scene script (WP-02); character-band clearance seed-sweep (WP-03).
- Stills remain the human verdict at every cut; the seed-replay technique from §3 is the standing debugging instrument: **any visual defect in a deterministic scene is reproducible arithmetic — replay the seed before theorizing.**

## 7. Open decisions (operator)

a. **Repulse or attenuate** props near characters: move them away (cleaner silhouettes, sparser mid-band) vs. keep position but cap opacity/saturation (denser scenes, risk of mush). WP-03 can prototype both behind one flag for a stills A/B.
b. **Where the pure core lives:** stay in `@sa/core` (it's already there) vs. extract `@sa/scene` (cleaner for backend adapters, one more package). Recommendation: stay in `@sa/core` until WP-05 forces the question — rule-of-three.
c. **Prop budget direction** for WP-04: current scenes feel sparse; doubling anchored/orbital budgets is cheap but taste-bound.

## 8. Lessons imported as standing fixtures

1. **Suspect the probe before the fixture; suspect the report before the bytes.** (V1, Gemma's "incomplete engine.")
2. **Same filename, two packages: confirm the import chain before editing.** (Equation.tsx; worldProps ⚠.)
3. **Replay the seed before theorizing the layer.** (Four pill recons vs. one arithmetic replay.)
4. **Correct-by-luck must become correct-by-contract** the moment a refactor demonstrates the luck. (Auto-z survival of `e6a15931`.)
5. Stage-then-swap installers; anchors on current bytes; stills as the regression instrument.
