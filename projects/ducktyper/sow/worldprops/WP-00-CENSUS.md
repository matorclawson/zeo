<!-- MOVED-FROM: sovereignagents-platform/docs/phase-wp/WP-00-CENSUS.md
     last-code-commit: 494792b26a4bf89623c2063aaa1e104b44869fcf
     moved-by: DOCS-SORT (SOW-02-Rev2, uid DS-02-MOVEPREP-Rev2), 2026-07-09 -->
**Created:** 2026-06-13 · **Last-updated:** 2026-06-13 · **Status:** MOVED-FROM-CODE · STALE (references retired arxiv branch — historical, not live)  (§13)

# WP-00 Census — World Props & Scene System (phase-wp-00-census-and-pill)

Recon at HEAD `c3c3c927`, branch `feat/54-arxiv`. Three recon blocks + one
deterministic seed replay; zero anchors written before the arithmetic convicted.
This document is the SOW §2 census, corrected against live bytes, plus the §3
defect conviction. Feeds SOW Rev B.

## 1. The conviction (corrects SOW §3 twice)

**The "orange pill" is not an orbital, and 913 is not a living-background
scene.** 913's beats are `scene: lab`. The pill is the foreground-promoted
**`WorkflowCapsule`** — `resolveSuspendedLayer`'s 32% promotion
(`canPromote = !hasForeground && index >= 1 && rng.bool(0.32)`) flips one
suspended prop to `zLayer: "foreground"`, blur 2, opacity ~0.4–0.65, which
NarrativeStage mounts in **L6 at `zIndex: 3` — above the z2 characters by
design**. The component is literally a pill: rounded-rect body with an end-cap
ellipse that renders orange when `active` (52% roll).

Replay arithmetic, `buildScene("lab", <IR seed>, "9x16")`, canvas transform
`(x,y) = (vb.x·2.112 − 600.48, 364.8 + vb.y·2.112)`; Rod md = 335px,
floor-anchored rects left `[65..400]×[1047..1382]`, right `[680..1015]×[1047..1382]`:

| beat | seed | promoted capsule (canvas) | Rod rect | verdict |
|---|---|---|---|---|
| rf-glossary-left-03 | 3051192893 | (294, 1205) op .589 blur 2 | left | **inside, face height** |
| rf-glossary-right-04 | 4137910208 | (763, 1164) op .568 blur 2 | right | **inside, face height** |
| rf-eq-display-left-01 | 4193640359 | (−434, 1153) | — | promoted but slice-cropped |

Everyone was partially right: FX's "layer order is correct" — true, z3-over-z2
is the intended near-plane contract. The operator's "props compositing above
characters" — true, it IS a prop above the characters. The defect is neither
stacking nor the orbital pass: **foreground promotion with character-blind x/y
placement**. The orbitals in all eight beats sit behind characters at
op ≤ 0.22 — subtle-by-design, within envelope, NOT this defect. No orbital
guard ships in WP-00 (scope discipline; WP-03 owns the full character band).

## 2. The fix and its honest cost

`FOREGROUND_PROP_PROMOTION = false`, exported named constant in
`packages/core/src/sceneEngine.ts`, consumed at `placeSuspended`'s **call
site**: `resolveSuspendedLayer` runs untouched (all rng draws consumed
identically), only the returned `zLayer` is forced to `"background"`. This
makes "scene otherwise unchanged" provable rather than hoped — same props,
same coordinates, same opacities; the capsule paints behind the character
instead of over the face. Pinned by
`packages/core/tests/sceneEngine.determinism.test.ts` (full 16-prop transcript
golden for seed 3051192893).

**Cost, stated plainly:** scenes lose their occasional near-plane prop until
WP-03 — foreground depth flattens slightly; faces clear completely. The
foreground depth plane is wanted and returns character-aware in WP-03 (band as
repulsor for the promotion's x placement).

## 3. Census — verified bytes

- **worldProps is ONE file**: `packages/render-remotion/src/worldProps.tsx`
  (3085 lines, sha 8c7513833b07). Its header lies
  (`packages/animated-comic/src/primitives/…` — a package that no longer
  exists). Two-trees lesson, mild form: stale header, single tree.
- **Half-husk**: `packages/brand/src/primitives/world/` — abandoned partial
  migration of worldProps with "TODO: migrate" markers; `types.tsx` re-declares
  `PROP_GRAMMAR`. Recorded, not touched (FX dead-husk precedent).
- **Grammar duplicated three ways**: `PROP_CLASS` (core/sceneEngine.ts:93),
  `PROP_GRAMMAR` (worldProps.tsx:50), `PROP_GRAMMAR` (brand/world/types.tsx:44).
  WP-02 collapses to a single core-owned source.
- **`.bak` husks for riverar's sweep list** (record, don't touch):
  `packages/comic-episodes/src/dispatchers/EnvironmentDispatcher.tsx.bak`,
  `packages/comic-primitives/src/NarrativeStage.tsx.bak`.
- **Seed pipeline (healthy)**: IR `moment.visual.background.seed` (per-moment,
  T10-auto-variety) → `stageTimeline` environment event →
  `EnvironmentDispatcher:48` `sceneSeed={env.background.seed}` →
  `NarrativeStage:269` `buildScene(isLiving ? "void" : variant, sceneSeed,
  aspectRatio)`. `speedSeed` = first environment event's seed
  (episode-constant). `buildScene` is called exactly once per render with pure
  inputs — "trapped/incomplete" (external recon) falsified.
- **Layer contract (today, by source order + auto-z)**: L1.5 living bg (no z)
  → L2 background SVG (no z, `bgElements`) → L3 floor → L4 grain → L5
  characters (`zIndex: 2`) → L6 foreground SVG (`zIndex: 3`, `fgElements`).
  WP-01 pins this as named constants.
- **viewBox→canvas (9x16, lab)**: SVG `viewBox 0 0 1080 500`,
  `bottom: 26%`, `height: 55%`, `preserveAspectRatio="xMidYMax slice"` →
  scale 2.112, x-offset −600.48. **Slice-crop window: only vb-x ∈ [284, 796]
  is visible in 9x16 — roughly half of every lab scene's props are cropped
  out of portrait.** Part of why 9x16 scenes feel sparse; a WP-04 design
  input, not a defect.
- **Lab budgets/pool**: `{anchored: 4, suspended: 3, orbital: 7}`; orbital
  pool `[OrbitalDecoration ×3, StarburstOrnament, CredentialNode ×2]`. The
  WP-03 clearance golden must sweep classic variants (lab/office/server-room),
  not just living ones.
- **`OrbitalDecoration`**: orange (`W.orange`) nucleus r = size·0.18 + three
  ellipses rx = size (size 24–46 via KIND_PROPS), engine opacity 0.055–0.22,
  blur 2–7. Behind characters; in envelope.
- **Rider applied**: `FurnitureDispatcher.tsx` TEMP magenta `zIndex: 9999`
  debug box deleted — latent bug on any furniture-bearing episode, NOT the
  913 defect.

## 4. Oracle

`make episode-midpoints episode=913-fixture-notation-reflow-matrix ratio=9x16`
— acceptance: pill gone at beats 03/04 midpoints, scene otherwise unchanged;
plus one 912/002 spot-render confirming the only cross-fixture delta is absent
foreground props. `npm run test -w @sa/core` runs the determinism goldens.

## 5. Standing lessons confirmed by this hunt

Replay the seed before theorizing the layer — four prior recon rounds vs. one
arithmetic replay; the replay also overturned this SOW's own §3 suspect.
Suspect the report before the bytes — including our own reports.
