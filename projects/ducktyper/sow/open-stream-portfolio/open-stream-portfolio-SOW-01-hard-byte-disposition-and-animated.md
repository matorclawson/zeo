---
sow: open-stream-portfolio
n: 1
schema_rev: 17
project: ducktyper
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-03'
updated: '2026-09-03'
genre: sow
done_when: '`npm test -- --run packages/comic-primitives/src/assetRegistry.test.ts
  packages/comic-primitives/src/BoosterJetTvProp.test.tsx packages/comic-episodes/src/dispatchers/PropDispatcher.boosterJetTv.test.tsx`
  → exit 0 with animated data-surface and negative-control cases green; `make verify`
  → exit 0 with the complete DuckTyper gate enumerated; Operator reviews a debug-region
  render and confirms that code and long text remain legible inside the Booster Jet
  TV screen across all four animation cels.; The portfolio brief names a next act
  and owner class for every one of the 68 non-terminal board rows.'
restaufwand: 1
sow_repo: example-org/org
work_repo: example-org/ducktyper
requested_by: intake:2026-09-03-ducktyper-open-stream-portfolio-and-animated-generated-props
---

# SOW-01: Hard-byte disposition and animated generated prop execution

_Promoted from intake `intake/2026-09-03-ducktyper-open-stream-portfolio-and-animated-generated-props.md` (grounded proposal)._

## Problem

Open board tails conflate historical records, landed-but-unclosed work, real product gaps, release blockers, and operator checkpoints. In the highest-value live prop gap, the type system forbids the Booster Jet TV from being both animated and a live data surface.

## Desired invariant

Every open tail receives an evidence-backed disposition; an animated data-surface always selects one approved SVG cel deterministically, binds its region to every cel hash, and passes code or long text only through the existing clipped data region; generated definitive props remain genuine SVGs with provider provenance and operator approval.

## Approach

- File an exhaustive portfolio matrix grouping every non-terminal DuckTyper stream into close-stale-tail, active-product, release-gated, operator-checkpoint, evidence-only, or superseded/historical disposition.
- Move the optional animation contract to the shared prop base, require a data-surface region freeze against every animation cel, and keep static data surfaces backward compatible.
- Resolve the authored animation frame in the dispatcher, then render that frame through PropRenderer so clipping and live content work without a Booster-specific data path.
- Add negative controls proving a backdrop cannot display data and an animated data-surface cannot declare a single-art freeze that omits its other cels.
- Follow with a generic Nano Banana prop candidate workflow that accepts a descriptor, produces raster evidence only in SA_Media staging, vectorizes via Recraft, rejects embedded raster SVG, and requires operator approval before asset-store promotion.
- Render one Booster Jet TV debug-region/contact-sheet packet for operator eyes before freezing production screen geometry.

## Files expected to change

- `packages/assets/src/props/PropTypes.ts`
- `packages/assets/src/props/PropsRegistry.ts`
- `packages/comic-episodes/src/dispatchers/PropDispatcher.tsx`
- `packages/comic-episodes/src/dispatchers/PropDispatcher.boosterJetTv.test.tsx`
- `packages/comic-primitives/src/assetRegistry.test.ts`
- `projects/ducktyper/briefs/ducktyper-principal-open-stream-portfolio-2026-09-03.md`

## Non-goals

- No paid Google or Recraft provider call in the first packet.
- No silent closure of a stream whose perceptual or release gate is still open.
- No raster asset promotion and no PNG or image element hidden inside an SVG.
- No redesign of the existing prop placement grid or arbitrary JSX in episode IR.

## Grounded observations

- The live board contains 68 DuckTyper stream tails whose status is neither SHIPPED nor CLOSEOUT; their statuses mix FINDING, HELD, HANDOVER, PROGRESS, DESIGN, STALE, and SUPERSEDED, so status alone is not execution readiness. (`STATE.md:19-277`)
- The prop type makes animation a capability of BackdropPropEntry only, while DataSurfacePropEntry alone owns a frozen dataRegion. (`/private/tmp/ducktyper-principal-open-stream-recon-20260903/packages/assets/src/props/PropTypes.ts:53-90`)
- Booster Jet TV is registered as a backdrop with four approved Recraft SVG cels and deterministic holdFrames, but has no dataRegion. (`/private/tmp/ducktyper-principal-open-stream-recon-20260903/packages/assets/src/props/PropsRegistry.ts:108-123`)
- The episode dispatcher sends animated backdrops to BoosterJetTvProp and sends every other prop to PropRenderer, so an animated prop cannot receive dataContent through the clipped data path. (`/private/tmp/ducktyper-principal-open-stream-recon-20260903/packages/comic-episodes/src/dispatchers/PropDispatcher.tsx:168-192`)
- PropRenderer already implements the correct fail-closed display primitive: content is drawn only for data-surface role and is clipped to a frozen dataRegion. (`/private/tmp/ducktyper-principal-open-stream-recon-20260903/packages/comic-primitives/src/PropRenderer.tsx:86-124`)
- Basic blinking is already active in the character render path: a silent default-pose character selects its registered blink asset when shouldBlink fires. (`/private/tmp/ducktyper-principal-open-stream-recon-20260903/packages/comic-primitives/src/characterKinematics.ts:275-283`)
- The Booster Jet TV staging script already proves the canonical raster-to-Recraft path, including background removal, genuine-vector verification, per-stage hashes, receipts, and an operator review sheet. (`/private/tmp/ducktyper-principal-open-stream-recon-20260903/packages/cast-art-pipeline/src/scripts/runBoosterJetTvPropStaging.ts:90-168`)
- Nano Banana generation exists only as character-specific scripts with hard-coded character catalogs and blink prompts; it is not yet a reusable prop workflow. (`/private/tmp/ducktyper-principal-open-stream-recon-20260903/packages/cast-art-pipeline/src/scripts/runNanoBananaBlinkCharacterPilotV2.ts:14-35`)

## Interpretations

- Booster Jet TV needs a capability composition fix, not a second bespoke renderer: frame selection and data-surface clipping already exist independently.
- The existing blink streams should be closed against landed behavior, while look-shift and other facial idles remain a separate perceptual packet.
- A generic generated-prop pipeline can reuse proven provider, vectorization, receipt, and review mechanisms without embedding raster art in the definitive asset store.

## Done when

- command: `npm test -- --run packages/comic-primitives/src/assetRegistry.test.ts packages/comic-primitives/src/BoosterJetTvProp.test.tsx packages/comic-episodes/src/dispatchers/PropDispatcher.boosterJetTv.test.tsx` expect exit 0 with animated data-surface and negative-control cases green
- command: `make verify` expect exit 0 with the complete DuckTyper gate enumerated
- inspection: Operator reviews a debug-region render and confirms that code and long text remain legible inside the Booster Jet TV screen across all four animation cels.
- inspection: The portfolio brief names a next act and owner class for every one of the 68 non-terminal board rows.
