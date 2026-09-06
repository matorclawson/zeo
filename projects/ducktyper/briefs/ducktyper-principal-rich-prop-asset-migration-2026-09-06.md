---
brief: ducktyper-principal-rich-prop-asset-migration
n: 01
slug: generated-world-props-replace-code-drawn-furniture
project: ducktyper
genre: brief
created: '2026-09-06'
updated: '2026-09-06'
status: ACTIVE
prepared_by: 'Principal (DuckTyper) dtp2'
provenance: >-
  Operator directive 2026-09-06 grounded against DuckTyper d4dbb5c2,
  ducktyper-assets 7bfb1c29, the local SA_Media asset inventory, RULING-393,
  and the 2026-08-24 Recraft migration design. No provider call was made.
---

# Principal brief: make generated in-world props the default visual vocabulary

**Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `ACTIVE`

## Outcome and priority

This is Priority 2. DuckTyper should progressively replace flat code-drawn room
furniture with approved, generated, genuine-SVG in-world props supplied through the
same immutable asset-release mechanism as production. The migration is additive and
scene-proven: old primitives remain rollback until each replacement survives a real
scene comparison and the new path becomes the default.

## Hard-byte ground

- The local media vault contains 529 SVG files and retained Nano Banana/Recraft
  run families, including approved information displays, Sputniks, Booster cels,
  source/difference proofs, and contact sheets. This is an existing corpus, not a
  greenfield generation request.
- DuckTyper currently registers nine prop IDs, including Archivist, Periscope,
  Robot Arm, Departures Board, two Sputniks, Zeppelin, and Booster Jet TV
  (`ducktyper@packages/assets/src/props/PropTypes.ts:125-135`).
- The production asset repository contains exactly one manifest entry and one asset:
  Booster state 0 (`ducktyper-assets@manifest/asset-manifest.v1.json:1-23`). The
  remaining registered props and three Booster cels still live directly in the
  engine checkout.
- Six baseline furniture kinds still dispatch to code components—whiteboard,
  terminal, dashboard, sticky notes, framed posters, and plant
  (`ducktyper@packages/comic-episodes/src/dispatchers/FurnitureDispatcher.tsx:25-45,128-176`).
- The prior Recraft migration contract already requires genuine SVG, registry
  resolution, clipped React content for data surfaces, and a real-scene comparison
  before replacement (`projects/ducktyper/design/2026-08-24-recraft-world-prop-migration.md:5-47`).
- RULING-393 already prohibits embedded raster and text on non-data-surface props
  and permits conversion-first for the measured source set
  (`ruling/RULING-393-information-display-props-taxonomy-conversion-gates-approved.md:39-58`).

## Architectural decision

Do not create a second “rich furniture” mechanism. Promote generated objects into
the existing prop registry and asset-release contract, then let scene recipes select
them. `furniture` remains a compatibility input during migration; a deterministic
adapter maps a migrated furniture kind/variant to a versioned prop ID. The semantic
fork is explicit: generated world objects become first-class `PropId` entries, not
asset paths glued onto the six component cases.

The asset catalog must carry role, source digest, provider/vectorizer provenance,
license, art digest, dimensions/viewBox, painted bounds, data regions when present,
animation cels and cadence when present, approval/review policy reference, and first
asset release. Scenes refer only to logical IDs. Engine releases bind an exact asset
release; no moving media-vault path is a production dependency.

## Migration sequence

1. Complete transport integrity first: promote every already-live registry prop and
   all four Booster cels into `ducktyper-assets`, materialize them by logical ID, and
   prove engine bytes match the asset manifest.
2. Build a generated-prop catalog/contact sheet from retained existing candidates;
   classify each as backdrop, data-surface, or rejected/held. No new provider spend
   is needed for this census.
3. Choose one high-frequency primitive replacement tranche from real corpus usage.
   The first target should be a terminal/dashboard/server-room object if a retained
   candidate passes the gates; otherwise record the missing candidate and generate
   it through the existing Nano Banana -> background removal -> Recraft vector path.
4. Add a compatibility mapping and two-scene proof: legacy-only control, then
   generated-prop default under the same content and composition seed.
5. After independent perceptual review under Runtime policy, switch that one recipe
   default. Keep explicit legacy selection until a later removal census proves zero
   production callers.

## Animation contract

Animation is a capability orthogonal to prop role. A prop may be backdrop or data
surface and independently carry an authored cel sequence. The current `PropAnimation`
shape is the reusable seam; Booster must not remain a one-off dispatcher exception.
Cadence, ordered cel identities, and per-cel frozen data-region hashes belong in the
asset manifest and registry validation.

## Must not

- No SVG containing `<image>`, data URI, `foreignObject`, script, or remote reference.
- No baked dynamic copy or UI inside generated art.
- No silent fallback to a code primitive when a scene requires a rich prop.
- No deletion of legacy components before real-corpus usage is zero and rollback is
  separately retired.
- No per-asset Operator approval loop in daily operations. Existing approvals remain
  provenance; future promotion uses a versioned review policy and sampled final-result
  exposure through ZEO App.
- No provider call until retained candidates are inventoried and the exact missing
  art requirement is named.

## Done when

- Every live registered prop resolves from one immutable `ducktyper-assets` release
  with byte identity and provenance.
- One real server-room/office scene defaults to a generated in-world replacement,
  with the legacy control still runnable.
- Registry, compiler, renderer, asset materializer, release gate, and producer attempt
  all consume the same logical ID and asset digest.
- Mechanical gates pass and an independent reviewer evaluates the real scene render;
  DuckTyper does not self-grade perceptual richness.

## Returning-seat note

Master should split transport completion from the first visual replacement, because
they have different failure domains. Sparring should sample the manifest-to-render
data flow and challenge any alias that can resolve to mutable engine-local art.
