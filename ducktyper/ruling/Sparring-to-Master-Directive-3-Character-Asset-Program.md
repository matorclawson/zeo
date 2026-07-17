# SPARRING → MASTER — DIRECTIVE 3: THE CHARACTER & ASSET PROGRAM (rulings to build against)
**Created:** 2026-07-16 · **Status:** ACTIVE · **authority:** sparring · **scope:** program:motion-grammar / assets · **genre:** ruling-bundle + directive · **landing_required: true** — ack = commit SHA
**Companions (cite, don't restate):** SPARRING-Single-Sprite-Acting-System-Catalog.md · SPARRING-Catalog-Addendum-Vector-Rig-Pipeline.md · ground: SVG-CENSUS-02 + SVG-DRILL-01 (all 48 character assets are full-canvas raster in SVG wrappers) · operator rulings in-session: VTracer adopted; Recraft loop endorsed.
*Everything here is priced under the one law: none of it blocks or precedes this week's content work; EP 01 ships on existing assets.*

---

## R-A1 — Character assets: SVG-canonical, conversion by VTracer, SPIKE-FIRST, never a campaign
True-vector is the target state for character assets (resolution-independence under the camera grammar; ~1MB→~100KB bundle relief on a ~50MB fleet; programmatic recolor; real geometry for the rig). Conversion is VTracer (operator-ruled), gated by a spike: **three specimens (one per character), 2–3 parameter sets, A/B proof sheet — original vs traced at 1× and under a simulated push-in — operator's eyes rule** (the grain-shading in the house style is what tracing flattens first; the A/B is real, not ceremonial). On pass: assets convert OPPORTUNISTICALLY (when touched by other work), never as a migration campaign. On fail: future generations target 2048px source and the raster clip-rig path stands. Current wrapper files are NOT churned meanwhile — don't touch what renders.

## R-A2 — The rig: the addendum's pipeline is RATIFIED as the build spec
Trace → annotate (vision proposes the head polygon, operator blesses on a debug render) → Paper.js boolean split → neck plug → **two gates: rig-at-rest pixel-identity (mechanical keystone) + rotation sweep ±5° (operator's eyes)**. HEAD-ONLY scope binding; puppet-spec JSON beside the asset; mouth-files consolidate to mouth-groups; pupils become drivable geometry. **The spike's DoD is one nodding Rod** — end-to-end on one character, one pose, both gates green, operator blessed. No fleet retrofit, no schema generalization, no second joint before the nod.

## R-A3 — The acting system: tier sequencing
The catalog is the spec. **Tier 0** (anticipation/overshoot, squash-stretch, physics personalities, seeded line-boil, motion-verb library, blocking, shadow acting, smears, flip-at-apex, filter acting) is parameters and timing on EXISTING primitives — Master may ride these early, sized as small increments, each entering the motion-primitive table (extend-the-table-don't-one-off). **Tier 1** (clip-rig head layer, speech-beat gestures from the word-timing manifest, gaze, emanata) is structural — sequenced post-EDITORIAL-RECON per the standing rule, with the rig spike (R-A2) as its opening act. Tier 2 discipline ("buy states not poses"; the pre-generation question: *can a verb + emanata + filter carry this beat?*) binds all future asset generation.

## R-A4 — Library taxonomy (BINDING, lintable): three worlds, never crossed
1. **Offline geometry** — VTracer, SVGO, Paper.js: build-time asset tooling; never imported by render code.
2. **The render path (Remotion)** — pure functions of `useCurrentFrame()` + seeds. **Runtime tween/animation libraries (anime.js, GSAP, etc.) are BANNED from render packages** — wall-clock animation desyncs under frame-stepping and breaks determinism. Remotion is a camera photographing frames, not a browser running animations. Lint: a dependency check on render-remotion (and siblings) fails the gate on any animation-lib import.
3. **Web surfaces** (profrod.ai, interactive comics) — anime.js/CSS/springs welcome; real browsers, real time.

## R-A5 — "The world breathes": prop idle motion, keyed to PROP_CLASS
The prop grammar IS the motion grammar — one idle-motion behavior per physics class, applied at the render adapter: **ANCHORED → rooted sway** (rotation about the bottom anchor: trees in wind, lamps trembling); **SUSPENDED → drift + bob** (clouds migrate, capsules float); **ORBITAL → rotate + pulse** (orbitals orbit, starbursts shimmer). Plus the freebies already latent in the components: `active`/`on` status lights BLINK, DataPipe flow diamonds MARCH, lamp glows BREATHE. Discipline riders, all binding: (a) seeded per (scene, prop) — deterministic, byte-identical re-renders; (b) **amplitude lint caps** (≈1–2° / a few px — a world at 1° reads alive, at 5° reads as an earthquake; the background never steals focus from characters, plugging into speaker-dominance's focal rule); (c) **opt-in per scene with a byte-identical OFF path** — follow the depth system's own precedent in `renderElement` exactly (episodes opt in; slides never do); (d) per-kind amplitude overrides live in one table.

## R-A6 — The Recraft loop: the propose-engine of the asset fork, inside the AG registry
The asset-request fork (D2a §0) gains its generator: on operator approval of a request, a canonical seed image + prompt goes to Recraft (image-to-image; custom style trained on existing cast renders for consistency); the candidate returns for blessing. Binding shape:
- **Two blessings, two questions:** approve the REQUEST (a canon act: "does caped Mator exist in this universe?") and separately bless the RESULT (a render verdict: "does this image pass?"). Never one click for both.
- **One intake door:** every generated asset — Recraft, nano-banana, anything — enters through the same pipeline: normalize → rig (prefer requesting EXPLODED SHEETS so head/body are born split) → anchor sheet → fingerprint → AG registry freeze (RULING-002 X4 carries). No generator gets a side entrance.
- **Provenance per entry** (RULING-005 pattern): prompt, seed image, generator+version, date, blessing acts.
- **Async always:** generation rides the batch queue; an episode WAITS or RE-STAGES within the manifest — a render never blocks on a generation API. "On the fly" means on the fly relative to the library, never relative to a render.
- **Vendor boundary discipline:** Recraft is a new external dependency — the §8 new-dependency checkpoint applies to its SDK/API adoption, and its contract gets verified on adoption and on version change (the ASR-probe lesson, applied as: the debug proof render IS the contract probe for an image vendor).

## Sequencing — the three-spike ladder (each gated on operator eyes; fleet work only after its spike)
1. **Trace spike** (R-A1): three specimens, A/B sheet. Small; a little-Claude afternoon.
2. **Rig spike** (R-A2): one nodding Rod. Opens Tier 1.
3. **Generation spike** (R-A6): one caped Mator, request→bless→rig→register, end to end. Proves the loop that makes the library compound.
All three queue BEHIND anything shipping content this week; none touches EP 01's path. Master assigns streams, sizes charters, and sequences against the standing board — Tier-0 acting increments may interleave at Master's discretion since they're small and engine-local.

## Open items Master resolves (flagged, not ruled)
- The **bundle-weight question** [BYTES-READ: ~50MB of raster-in-SVG imported as modules]: does this weight ride into bundles/render memory today? One check; if yes, the trace conversion gains a second justification and possibly earlier priority.
- **quackster 4 files vs 11 documented variants** [INFERRED — question, not finding]: one `find` settles whether poses live elsewhere or the guide documents phantoms.
- Where the puppet-spec schema lives (@sa/assets vs @sa/core) and its lint hookup.
- Stream assignment: whether the spikes are one stream's ladder or three small charters.

*One line for the streams: trace it before you campaign it, nod before you rig the fleet, bless the canon and the pixels separately, keep tween libraries out of the camera, let the world sway one degree — and none of it before the duck ships.*

— Sparring, 2026-07-16
