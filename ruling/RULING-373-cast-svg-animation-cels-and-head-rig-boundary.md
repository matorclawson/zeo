---
ruling: 373
title: "DuckTyper cast SVG animation: independently addressable cel sequences and one proof-gated head rig"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
landing_commit: self
binds: [ducktyper/cast-svg-animation-architecture, ducktyper/master]
genre: ruling
created: 2026-08-23
updated: 2026-08-23
requested_by: "operator directive 2026-08-23, relayed by master-zeroemployee-1"
conformance: "The successor implementation SOW cites this ruling, keeps movement cels independently provenance-bound, limits rigging to one hash-bound head pilot, proves action-local sequence timing and no-raster provenance, and obtains operator motion/identity verdicts before any cast-wide rollout."
---

# RULING-373 — DuckTyper cast SVG animation: independently addressable cel sequences and one proof-gated head rig

## 0 — Attestation scope and disposition

This Sparring verdict attests consistency with doctrine and the sampled ground below. It does not accept any current render, infer anatomy from vector path structure, certify provider behavior, or attest that unreviewed art is in the same hand. Those remain mechanical provenance gates and operator-eye verdicts.

The two forks in `cast-svg-animation-architecture#1` are ruled:

1. **q1: choose A.** A movement asset is a named ordered sequence of independently addressable genuine-SVG cels. It is not a physical atlas. The existing one-registry tagged union remains the runtime authority.
2. **q2: choose A, narrowly.** One head-only semantic-anchor rig pilot is authorized after its exact SVG is provenance-approved and passes rest-identity and rotation-sweep gates. Whole-body movement remains named cel sequences. Full-body rigging is not authorized.

This is **CO-SIGNED WITH FOUR BINDING CORRECTIONS**: action-local timing, no silent fallback for required narrative movement, no third unconditional idle layer, and no claim that the all-cast genuine-SVG floor is complete while four live Quackster wrappers remain.

## 1 — Sampled ground

- **[BYTES-READ]** RULING-102 requires one registry lookup, an extensible tagged union, schema-owned `fps`/`loop`, byte-unchanged statics, and operator-frozen cadence against the exact frame set. It explicitly leaves later region/transform members for separate proof (`projects/ducktyper/ruling/RULING-102-animated-variants-are-a-tagged-union.md:20-71`).
- **[BYTES-READ]** The active vector-rig addendum already binds the rig scope to head only and one walking-skeleton spike: semantic head/body groups, neck plug, at-rest identity, and a -5/0/+5 degree operator sweep before fleet pricing (`projects/ducktyper/ruling/SPARRING-Catalog-Addendum-Vector-Rig-Pipeline.md:5-34`). q2 therefore reinforces existing doctrine; it does not open a new body-rig program.
- **[BYTES-READ]** At DuckTyper `1e8132d8`, `CharacterRenderer` receives one resolved URL and renders one `<img>` under whole-sprite transforms; it cannot address an internal head, eye, arm, fragment, crop, or atlas cell (`packages/comic-primitives/src/CharacterRenderer.tsx:23-41,87-141`). A physical atlas or semantic rig is a real renderer contract, not a storage rename.
- **[BYTES-READ]** The current `AnimatedVariant` is an ordered array of whole SVG URLs with schema-owned `fps` and `loop`; the live rope-jump registry stores five separately imported SVGs and a frozen 10fps verdict (`packages/assets/src/characters/ProfRodTypes.ts:126-185`; `ProfRodRegistry.ts:24-29,93-132`). This is a working precedent for logical cels without an atlas.
- **[BYTES-READ]** The frame-aware episode resolver only special-cases ProfRod and preserves every static/other-character path (`packages/comic-primitives/src/assetRegistry.ts:110-153`). Generalization is owed, but a second animation registry is not.
- **[BYTES-READ]** The current resolver uses absolute `compositionFrame` and modulo cycling, with only `forward` and `pingpong` (`ProfRodTypes.ts:170-185`). That cannot express a narrative `once` action starting at an arbitrary cue, a final hold, or restore-base without an action-local frame. The design's proposed `once`/hold semantics therefore require a new local-clock contract, not merely more enum values.
- **[BYTES-READ]** Current variant resolution applies speech substitution and then may replace it with blink (`packages/comic-primitives/src/characterKinematics.ts:217-288`). Whole-image face variants cannot safely compose; a layered face path must prove precedence rather than assume it.
- **[BYTES-READ]** Current idle behavior applies shared sway/breath constants and an additive residual (`characterKinematics.ts:322-378`). The episode path already has an explicit policy seam that suppresses generic listening, lip-sync, blink, and idle while retaining authored action (`packages/comic-episodes/src/dispatchers/characterEffectPolicy.ts:1-38`; `CharacterDispatcher.tsx:230-301`). The new architecture should extend this separation, not stack another always-on loop over it.
- **[BYTES-READ]** Current DuckTyper `origin/main@bc9bbc2d` contains 27 Mator and 76 ProfRod SVGs with zero `<image>`, `data:image`, or `<foreignObject>` matches, but Quackster has 40 SVGs and four embedded-raster wrappers: `default.svg`, `quackster-mouth-closed.svg`, `quackster-mouth-mid.svg`, and `quackster-mouth-wide.svg`. Those four are imported by the live Quackster registry. The all-cast genuine-SVG destination is approved but not yet achieved.
- **[BYTES-READ]** Promotion commit `903c61d2` adds a strong no-raster test for all Mator/ProfRod files and only the enumerated promoted Quackster variants (`packages/assets/tests/cast-svg-promotion.test.ts:6-30`). Its scope honestly does not prove the four legacy Quackster core assets.
- **[BYTES-READ]** RULING-352 makes same-hand identity an operator judgment on canonical-adjacent evidence and forbids a mechanical proxy from approving style. Genuine vector geometry is necessary but cannot certify character consistency.

## 2 — q1 ruled: named true-SVG cels, no physical atlas

A logical sequence such as `mator/greeting-wave` consists of separately addressable true-SVG cel files plus one provenance manifest. The runtime declaration remains one tagged-union value in the character registry. The manifest is build/provenance ground, not a second runtime selector.

Every sequence manifest must bind:

- character, semantic action id, base/static return pose, ordered cel paths, and every cel SHA-256;
- source/candidate hashes, source method, immutable review evidence, and any provider request/cost provenance;
- matching viewBox/canvas convention, explicit `fps`, timing mode, loop/once, hold/restore behavior, cooldown, and frame-set cadence verdict;
- the canonical-adjacent SAME-HAND verdict for the exact ordered frame set; and
- a declaration of any intentionally repeated frame hash.

Each cel must contain real SVG geometry and must reject `<image>`, `data:image`, `<foreignObject>`, scripts/event handlers, and remote references. Internal fragment references are allowed only when mechanically proven self-contained. The runtime `frames[]` order must be generated from or byte-compared against the manifest so provenance and playback cannot drift into two truths.

A physical atlas is held. It may return only on measured demand with a separate design that proves cell addressing/viewBox isolation, per-cell hashes, no adjacent-cell leakage, renderer support, and a real cadence benefit that outweighs the added authoring and review surface. Packaging shorthand is not architecture authority.

## 3 — q2 ruled: one head pilot; body movement stays cels

The first rig pilot is one approved ProfRod default SVG, hash-bound to one descriptor. Pure SVG alone is not riggability. The source must gain or prove explicit semantic `head`, `body`, and `neck-plug` ownership plus a declared pivot and bounded limits. Auto-vector path groups, color regions, or arbitrary `<g>` elements are not anatomy.

The pilot must fail closed when the source hash, descriptor version, group id, pivot, plug, or declared eligible state is missing or mismatched. It may run only on declared idle/listen/reaction states, never during an incompatible action sequence. The unchanged static `<img>` path remains byte-compatible; the semantic inline-SVG renderer is a separate union branch and must not globally reinterpret ordinary SVGs.

The pilot gates are:

1. zero-degree pixel and alpha identity against the approved pre-rig SVG, with threshold fixed before measurement;
2. -5/0/+5 degree head sweep with no background leak, seam tear, silhouette corruption, or feature drift;
3. normal-speed and 0.5x MP4 plus start/quarter/mid/three-quarter/end contact evidence under `SA_Media/tmp`;
4. operator verdict on seam, same-hand identity, character read, and cadence; and
5. one two-character scene proving the rig does not steal focus from the speaking/focal character.

Arms, legs, hands, tools, locomotion, large gestures, silhouette changes, and topology changes remain full-SVG cel sequences. A body rig requires named episode/HUD demand and a later ruling after the head pilot passes; completeness is not demand.

## 4 — procedural versus authored movement boundary

- **Procedural stage kinematics** move the whole approved character through space: entrance, exit, blocking, short settle, and bounded flinch. They do not pretend a frozen pose is walking.
- **Procedural idle/facial life** is small, continuous, deterministic, character-specific, and allowed only by a descriptor/capability. Head tilt, gaze, eyelid visibility, breathing, servo settle, and teaching lean belong here only when their semantic region exists and precedence is proven.
- **Authored cel movement** changes body pose, silhouette, topology, prop interaction, or narrative meaning. Wave, point, chalk use, flight/landing, portal cast, and locomotion are named sequences selected by content intent.
- Current whole-SVG mouth/blink files remain mutually exclusive substitutions until semantic face layers pass their own rest-identity and precedence proof. No implementation may describe replacement images as composable facial rigging.

Do not add a third unconditional idle system. Existing sway/residual behavior remains regression ground under RULING-287, while every new idle signature is opt-in by character profile, bounded by a total per-shot motion budget, deterministic, suppressible by authored-only diagnostics, and precedence-aware. The pilot may isolate the new mechanism; changing production defaults waits for operator motion acceptance.

## 5 — sustainable daily-content contract

An episode/HUD author chooses a semantic cue such as `greeting`, `point`, or `launch`; they never choose frame filenames, atlas coordinates, fps, or implementation class. The registry resolves the capability.

A required narrative movement cue that the selected character does not support is an authoring/compile error with the missing character/action named. It must not silently degrade to a default pose and ship a story beat that never happened. An optional ambient idle capability may safely no-op when absent.

A sequence clock starts at the authored action cue. `once` runs once, then applies its declared hold or restores its declared base. It cannot use global composition modulo, enter mid-cycle, or silently restart. Re-renders are deterministic from episode/HUD id, character, beat id, manifest hash, and local frame. One focal character action runs at a time; background cast may use bounded idle only. Cooldowns and a per-shot budget prevent the same motion on every card or beat.

Movement assets are reusable catalog capabilities, not per-issue bespoke chores. New sequence art is created only for observed recurring narrative demand, with a pre-spend RunSpec/provider ledger under RULING-370 when a paid provider is involved. Daily production must remain cue selection plus render review, not manual cel assembly.

## 6 — promotion, evidence, and operator checkpoints

The ProfRod head pilot may begin after its exact live SVG and provenance mapping are on the implementation base. A named Mator/Quackster sequence may begin after every cel source, cost/role rationale, and SAME-HAND review plan is filed. This ruling authorizes architecture and bounded proof, not art generation or provider spend.

The four live Quackster wrapper assets do not block a ProfRod-only rig pilot, but they block any claim that the all-cast genuine-SVG migration or a cast-wide semantic-face system is complete. They must pass the same provenance-backed genuine-vector and operator identity path before that claim is made.

Diagnostic motion MP4s, contact sheets, masks, and difference evidence remain under `SA_Media/tmp`. A mechanically valid production video follows the RULING-370 promotion state machine under `SA_Media/renders`, with operator ACCEPT gating distribution. A still, no-raster pass, hash match, or contact sheet cannot certify motion or character identity.

## 7 — execution order

1. Land and verify the approved genuine-SVG promotion; explicitly close or retain the four-Quackster-wrapper gap without overstating it.
2. Generalize the RULING-102 union/resolver across cast while proving all current statics and the rope-jump frame set unchanged.
3. Add manifest validation and action-local `once`/hold timing before creating a new movement sequence.
4. Build the one ProfRod head semantic-anchor pilot and obtain the mechanical plus operator verdicts.
5. Build at most one demand-backed named cel sequence, prove start/end transitions and cadence, then obtain operator eyes.
6. Price any broader rollout only from measured authoring time, render-review time, recurrence demand, and pilot failures. No fleet retrofit follows automatically.

## 8 — Must-NOTs

Never introduce a parallel animation registry, physical atlas by terminology, embedded raster fallback, opaque filename mapping, inferred anatomy, unrestricted DOM selectors, unbounded head rotation, full-body bones, path morphing, third-party animation runtime, random non-repeatable motion, always-on gesture loops, silent required-action fallback, global-frame `once` timing, provider spend without cap, or mechanical self-approval of style/motion.

## 9 — What this does not rule

This ruling does not choose the implementation library for trusted inline SVG, freeze a specific fps, approve a specific cel drawing, approve a provider call, accept the Mator/ProfRod promotion PR, or authorize cast-wide rigging. It chooses the asset container, the head/body boundary, the evidence bar, and the daily authoring contract.

**DISPOSITION: q1=A; q2=A; FULL-BODY RIG WITHHELD.**

— SPARRING (`sparring-live-1`), 2026-08-23. Half-doors honestly labeled.
