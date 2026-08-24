# DuckTyper SVG cast animation architecture

**Created:** 2026-08-23 · **Last-updated:** 2026-08-23 · **Status:** DRAFT — Sparring ruling requested in `cast-svg-animation-architecture-SOW-01-animation-contract-and-sparring-request.md`

## Outcome

The cast should feel alive without making every character a rubber sticker or
requiring a bespoke animation system per episode. The contract is:

1. pure, provenance-bound SVG is the asset floor;
2. facial and idle life is additive, sparse, deterministic, and character-specific;
3. meaningful body movement is an explicit named sequence, selected by narrative
   intent, never a generic background loop;
4. all runtime timing is declarative data, while renderer code is a dumb consumer;
5. the render and operator eyes remain the final motion verdict.

This is designed for daily episodes and at least two HUDs per day: variation is
an authored palette with cooldowns and seeded selection, not random movement at
every frame.

## Recon facts and consequences

| Ground | Consequence |
|---|---|
| `CharacterRenderer.tsx:115-141` applies one transform around one `<img>`. | Existing whole-sprite entrance, travel, settle, shadow, mirror, and sticker treatment can continue; no current path can target an SVG eye, head, or arm. |
| `characterKinematics.ts:217-288` already resolves mouth and blink variants before the renderer. | Whole-pose mouth/blink fallback remains useful immediately, but it is a replacement image rather than an independently composable face layer. |
| `characterKinematics.ts:322-378` gives all cast a small deterministic breath/sway and speaker responsiveness. | New idle motion must compose with this, be opt-in by descriptor, and use a budget/cooldown so it does not become visible glitching. |
| `ProfRodTypes.ts:126-180` has `AnimatedVariant { frames, fps, loop }`; rope-jump is live. | A named full-SVG cel sequence is already a proven runtime shape. Extend it generically rather than create a parallel animation registry. |
| Existing SVG wrappers are not semantic rigs; a `<g>` count does not establish anatomy. | Rigging is blocked until a candidate has explicit semantic anchors and the addendum's at-rest proof. Pure SVG is necessary, not sufficient. |

## The five animation tiers

| Tier | What it does | Asset requirement | Runtime shape | Examples | Default policy |
|---|---|---|---|---|---|
| 0 — stage kinematics | moves the complete character in world/screen space | any approved registry SVG | current `Kinematics` transform | entrance, exit, walk-to-position, flinch, brief settle | existing; preserve |
| 1 — idle descriptor | changes the complete character subtly with a named, bounded signature | static SVG plus descriptor only | transform offsets/rotation/scale; no path targeting | Mator servo settle, Quackster cloak buoyancy, ProfRod teaching lean | safe after render review |
| 2 — facial variants | changes expression or speech state | whole-SVG mouth/blink cels now; later named face layers | precedence-aware replacement/overlay | mouth closed/mid/wide, blink, look-left/right | immediate, but never during an incompatible action pose |
| 3 — head rig | rotates/tilts a semantic `head` group around a neck pivot | one rig-ready SVG, rig descriptor, neck plug | group transform inside an inline SVG renderer | nod, tilt, look-at, small reaction | one proof-gated pilot only |
| 4 — action sequence | shows a body action with readable poses | ordered full true-SVG cels | `frames[]`, `fps`, `loop`, timing mode | wave, chalk point, short flight/landing | named narrative cue only |

Tier 0 is not a substitute for Tier 4: translating a single frozen pose across
the stage can sell blocking, but does not turn it into a walk cycle. Tier 3 is
not a reason to rush full-body bones: a head is where attention lands; arms and
legs need independently demonstrated segmentation and seam quality.

## Authoritative asset model

The proposal extends the existing tagged-union entry rather than adds a second
map. The exact type names are illustrative; an implementation stream must work
from `ProfRodTypes.ts` and generalize across the three character registries
without breaking existing static entries.

```ts
type CharacterAsset =
  | { kind: "static"; src: string; idle?: IdleProfileId; face?: FaceSetId }
  | {
      kind: "cel-sequence";
      frames: readonly string[];
      fps: number;                 // frozen by operator eyes for this exact set/order
      loop: "once" | "forward" | "pingpong";
      hold: "first" | "last" | "restore-base";
      semantic: "gesture" | "locomotion" | "flight" | "reaction";
      cooldownFrames: number;
    }
  | {
      kind: "rigged";
      src: string;
      rig: RigDescriptorId;
      idle?: IdleProfileId;
      face?: FaceSetId;
    };
```

`static` must remain byte-compatible for every existing registry entry. The
current `AnimatedVariant` is the backwards-compatible ancestor of
`cel-sequence`; evolution must retain `frames`, `fps`, and `loop` semantics and
add `once`/hold only with a rule and test.

### Physical storage and provenance

For a sequence named `mator/greeting-wave`, store independently addressable
SVG cels, not a raster atlas:

```
packages/assets/src/assets/mator/sequences/greeting-wave/
  00.svg
  01.svg
  02.svg
  03.svg
  manifest.json
```

The manifest must bind source hash(es), candidate/review evidence path, canonical
frame order, SVG hashes, authoring/source method, and the operator cadence
verdict. Each cel must pass the same genuine-vector gate: SVG root, geometry,
no `<image>`, no `data:image`, no `foreignObject`, and no remote references.
The manifest is not a live registry entry until its role review has passed.

This calls the *logical* animation a sprite sheet/sequence, but deliberately
does not make a physical atlas. A physical SVG atlas is a different renderer
contract: it needs crop or fragment addressing, atlas viewBox correctness,
per-cell provenance, and a proof that no unrelated cell can leak into frame.
Sparring is asked to rule that fork rather than letting wording silently create
it.

## Facial/idle composition and precedence

The runtime resolves, in this order:

1. timeline-authored action/pose;
2. action sequence frame, when a sequence is active;
3. speech mouth state for a compatible face set;
4. blink/gaze reaction only if it does not obscure speech or a held expression;
5. head rig gesture only when an eligible rig descriptor is present;
6. tier-1 idle transform, then existing stage kinematics.

An action may explicitly declare `face: "locked"`, `face: "mouth"`, or
`face: "full"`; absence fails closed to `locked` for movement sequences. That
prevents a mouth or blink image from replacing an action such as a waving or
chalk-pointing pose. In the initial SVG-only state, mouth/blink are whole-frame
substitutions. A rig-ready SVG later replaces this with individual layer
visibility, but it must preserve the same precedence contract.

### Rig descriptor (Tier 3)

```json
{
  "version": 1,
  "character": "profrod",
  "variant": "default",
  "sourceSha256": "<approved-svg-sha>",
  "groups": { "head": "head", "body": "body", "neckPlug": "neck-plug" },
  "pivot": { "x": 512, "y": 294 },
  "limits": { "tiltDeg": 5, "nodDeg": 4, "gazePx": 3 },
  "eligible": ["idle", "listen", "reaction"],
  "restIdentity": { "maxMae": "<frozen threshold>", "baselineSha256": "<render-sha>" }
}
```

The descriptor is hash-bound to one SVG and has no implied applicability to a
different pose. Its requirements are inherited from the existing vector-rig
addendum: named semantic head/body groups, an explicit neck plug behind both,
at-rest pixel identity, and a -5/0/+5 degree render sweep judged by the
operator. No auto-vectorized `<g>` becomes a rig anchor merely by being present.

## Motion direction, variation, and repetition control

Each character owns a small `IdleProfile`, selected by the character and scene
role rather than globally:

| Character | Tier-1 signature | Tier-2 character | Tier-4 candidates |
|---|---|---|---|
| Quackster | slow cloak/staff buoyancy; tiny anticipatory lean | beak close/open and compact blink | staff flourish, brief hover/land, deliberate portal cast |
| Mator | servo settle; small side-to-side head response | eyelid/indicator blink and speech mouth | greeting wave, two-step scan/inspect, short rocket lift only where named |
| ProfRod | teaching weight shift; nod after explanation | eye blink, mouth and eyebrow expression | chalk/point gesture, book turn, hat-tip; retain existing rope jump as proof of full-cel semantics |

Rules that prevent generic movement:

- no idle starts during a narration key word, an action sequence, an entrance,
  or another character's focal reaction;
- one focal character animation at a time; background cast may breathe but not
  execute a gesture;
- seed selection by episode/HUD id plus character and beat id, so rerenders are
  deterministic while separate issues do not repeat the same beat;
- profile cooldowns and an explicit per-shot motion budget; a 30–35 second HUD
  gets one character beat, not a loop on every card;
- Tier-4 sequences run only from a semantic cue (`greeting`, `point`, `launch`,
  `celebrate`), not from time elapsed or a random picker;
- action sequences must have a neutral start/end or a declared hold, avoiding
  visual pops when a scene cuts early.

## Candidate first tranche

This is deliberately not a cast-wide asset request.

1. **ProfRod default head-only pilot** — semantic-anchor descriptor, one nod and
   small tilt. It tests the hard part (group targeting and seam proof) on the
   most common explanatory character, but creates no new body art.
2. **Mator greeting-wave sequence** — 4–5 full SVG cels, `once` + `restore-base`.
   A clear, high-use HUD/intro gesture with no need to fake walking.
3. **Quackster staff flourish or hover/land** — 4–6 cels, only if a concrete
   episode/HUD beat needs it. This creates a visibly in-universe motion motif,
   not a generic decorative loop.
4. **Existing ProfRod rope-jump** — regression fixture, not a new art request.
   Its frame-aware resolver proves the new generic schema did not freeze or
   alter an already approved sequence.

Only item 1 may introduce rig behaviour. Items 2–3 are quarantined until their
sources, sequence manifests, exact cels, and cost/role rationale are approved.

## Required QA

### Mechanical gates

- registry exhaustiveness: every authorable static pose resolves exactly as it
  did before the union expands; missing animation data falls back only to its
  declared static base, never another character;
- SVG purity: every live cel and rig source passes the strict no-raster/no
  external-reference gate; source/provenance SHA and review artifact are present;
- sequence validity: at least 2 frames, contiguous ordered indexes, matching
  viewBox/canvas convention, bounded fps, explicit loop and hold, no duplicated
  frame hashes unless intentionally declared;
- determinism: `(compositionFrame, compositionFps, sequence manifest)` resolves
  the same URL on repeated runs; `once` does not silently restart;
- precedence: speech, blink, locked action, and sequence cases prove that only
  the highest compatible layer wins;
- rig safety: a missing descriptor/group/hash mismatch disables Tier 3 rather
  than guessing a DOM selector; 0-degree pixel/alpha comparison is within its
  frozen threshold.

### Render review

For each new mechanism, make a short MP4 and contact sheet under `SA_Media/tmp`
while it is diagnostic; put any accepted production video only in
`SA_Media/renders`. Inspect at normal speed and 0.5x, including the
start/25%/50%/75%/end frames of every motion. The operator judges: seam,
silhouette, motion cadence, character read, and whether the motion tells the
same story as the HUD/episode beat. A still cannot certify timing.

## Migration and definition of done

1. Separate promotion work installs reviewed Mator/ProfRod genuine SVGs into
   `SA_Media` backups and DuckTyper assets with hash/provenance mappings; it
   removes legacy wrapper art only after exact registry and render proof.
2. An implementation stream generalizes the existing ProfRod frame sequence
   resolver into one all-cast tagged union with static regression tests.
3. It implements the smallest Tier-1/2 descriptor path without changing Tier-0
   episode blocking, then renders a two-character and a single-character case.
4. It builds the ProfRod head pilot only after semantic grouping and both rig
   gates pass. A failed seam or identity proof is a rejection, not a threshold
   adjustment.
5. It builds one named Tier-4 sequence only after its manifest and art review
   pass, then proves the rope-jump regression and obtains operator eyes.
6. Cast-wide rollout is not implied. It is authorized only after the pilot
   render is accepted and a later SOW records actual episode/HUD demand and
   batch economics.

## Explicit non-goals

- no raster fallback, embedded image, generated texture, or opaque SVG wrapper;
- no physical atlas/sprite-sheet packer without the requested ruling;
- no full-body bone system, path morphing, Rive dependency, or third-party
  runtime in this tranche;
- no auto-run idle/reaction effects that can recreate the previously rejected
  unexplained glitching;
- no production art or renderer implementation in this design stream.
