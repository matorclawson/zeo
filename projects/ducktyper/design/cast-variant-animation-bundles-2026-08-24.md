# DuckTyper cast variant animation bundles

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** DRAFT — awaits the ruling request in `projects/ducktyper/ruling-request/cast-variant-animation-bundles-2026-08-24.md`

## Decision to obtain

Turn every existing cast variant into a declarative mini bundle without implying
that every still must receive new facial art. The bundle says which states are
available, which are intentionally locked, and why. It is metadata in the
existing character-registry authority, not a second renderer selector.

## Live inventory

This count is from DuckTyper `origin/main@89436570`, inspected 2026-08-24.

| Character | SVG files | Authorable/static vocabulary | Current facial material | Bundle treatment |
| --- | ---: | ---: | --- | --- |
| Mator | 27 | 27 | default plus `mouth-closed`, `mouth-mid`, `mouth-wide` | Default is face-capable; 23 named poses are locked-base until a named narrative need proves otherwise. |
| ProfRod | 76 | 66 authorable poses (plus 4 internal directional keys) | default plus closed/mid/wide mouth states | Default is face-capable; action and expression poses are locked-base by default. |
| Quackster | 36 | 36 catalog variants | default and mouth entries exist, but legacy-wrapper provenance must be rechecked against the promoted genuine-SVG floor | Default is provisional face-capable only after the live provenance/genuine-vector gate; named poses are locked-base. |

The total catalog is 129 authorable/canonical variants. “Bundle coverage” means
each has a declaration; it does **not** mean facial cels for all 129. That
distinction prevents a fleet art spend from being smuggled into an architecture
decision.

## Canonical bundle

```ts
type VariantAnimationBundle = {
  version: 1;
  character: "mator" | "profrod" | "quackster";
  variant: string;
  base: { assetKey: string; sourceSha256: string; reviewEvidence: string };
  idle: { capability: "none" | "stage-only" | "bounded-profile"; profile?: string };
  face:
    | { capability: "locked"; reason: "action" | "expression" | "provenance-pending" }
    | {
        capability: "whole-svg";
        blink: { assetKey: string; sha256: string };
        mouth: {
          closed: { assetKey: string; sha256: string };
          mid: { assetKey: string; sha256: string };
          wide: { assetKey: string; sha256: string };
        };
      };
  provenance: {
    canonicalSourceSha256: string;
    sourceMethod: "existing-approved" | "nano-banana-raster-transport-recraft";
    operatorSameHandEvidence: string;
  };
};
```

`base` is always required. `idle` is a capability descriptor, not a new image:
the existing stage kinematics remain the baseline, and `bounded-profile` may be
used only after its character-specific motion and render proof pass. `face` is
locked for a non-default/action pose unless a later named pilot supplies an
exact compatible whole-SVG face set. There are no CSS/canvas/procedural eye or
mouth overlays and no physical atlas.

The `closed/mid/wide` three-state mouth set is retained because it matches the
live Mator and ProfRod vocabulary. An alternate set is allowed only if a pilot
shows a better, source-backed phoneme mapping and adds its own compatibility
tests; it cannot silently change the existing authoring contract.

## Runtime precedence and deterministic timing

The resolver must choose one complete SVG, in this order:

1. an authored timeline pose or active action-sequence frame;
2. an action-declared compatible mouth state while the character is speaking;
3. a face-capable **canonical default** mouth state while speaking;
4. a face-capable **canonical default**, silent blink cel;
5. opt-in bounded idle transform; then
6. existing stage kinematics.

Missing face capability, an action pose, a held expression, an active sequence,
or an active speaker with no mouth cel all fail closed to the selected base
pose. Blink never replaces speech, a non-default pose, or an authored action.

Blink and idle scheduling use a stable hash of `(compositionId, character,
variant, beatId, bundle-version, canonicalSourceSha256)` and an action-local
frame clock. This preserves repeatable rerenders while allowing separate HUDs
or episodes to avoid identical beats. The bundle contains only the capability;
the timing policy owns the fixed interval, duration, cooldown and one-focal-
motion-per-shot budget. No global-frame modulo may drive a narrative `once`
action.

## Art/provenance routes and economics

| Class | Initial count | New art now | Route | Batch blocker |
| --- | ---: | --- | --- | --- |
| Mator/ProfRod canonical defaults | 2 | no new mouth art; approved blink cels may be promoted only through their separate review chain | existing approved genuine SVG | provenance and same-hand evidence must resolve to live registry entries |
| Quackster canonical default | 1 | no new art only if its default/mouth provenance is genuine-vector and approved | existing approved genuine SVG, otherwise blocked | legacy-wrapper or hash/provenance gap |
| Named action/expression variants | 126 | none: `face.capability = locked` | no provider path | a content cue must demonstrate recurring demand before new art is proposed |
| Future face-capable non-default pilot | 3 selected poses maximum | four cels per pose (blink + closed/mid/wide) | canonical genuine SVG → measured PNG transport → Nano Banana edit → JPEG → Recraft genuine SVG | provider credit preflight, source/result/difference evidence, no-raster gate, SAME-HAND operator verdict |

The full catalog’s architecture cost is zero provider calls: 129 manifests or
generated declarations, with no raster/vector generation. A future three-pose
face pilot is exactly 12 generated cels, therefore at most 12 Nano Banana
edits and 12 Recraft vectorizations. Recraft credit price and Gemini usage are
not estimated from memory: the pre-spend ledger must record the currently
returned provider cost and available credits first. A batch stops on the first
identity, structural, transparency, canvas/viewBox, or precedence failure;
there is no blind retry or partial registry promotion.

## Minimal pilot that proves reuse

Use the three canonical defaults—ProfRod, Mator, Quackster—with their already
operator-approved blink evidence as the only face-capable entries. Add one
existing named static pose per character (ProfRod `pointing`, Mator `teaching`,
Quackster `casting`) as locked-base entries. The runtime proof must show, for
all three characters:

1. silent default resolves base → blink → base deterministically;
2. speaking default resolves closed/mid/wide and never blink;
3. the named action pose remains its own image while silent and speaking;
4. two repeat renders resolve an identical state sequence; and
5. one contact-sheet plus normal-speed and 0.5x MP4 earns operator eyes.

This falsifies the method cheaply: a single action replacement, blink/speech
collision, unsupported catalog lookup, or same-hand rejection stops the pilot.
It proves daily reuse without pretending every pose needs a facial subcatalog.

## Non-negotiable gates

- Canonical source is a genuine SVG with retained SHA-256; PNG/JPEG is temporary
  transport only and never becomes the authority.
- Every generated SVG rejects embedded `<image>`, `data:image`, `foreignObject`,
  remote references, scripts, and event handlers.
- Provider receipts record model, exact prompt, request parameters, output hash,
  actual cost, credit precheck and immutable source/result/difference evidence
  under `SA_Media/tmp`.
- Mechanical gates can reject but cannot approve same-hand style. Operator eyes
  approve each exact set before promotion.
- The registry maps reviewed semantic keys only; opaque files never become live
  identifiers. No provider calls or registry changes are authorized by this
  design.

