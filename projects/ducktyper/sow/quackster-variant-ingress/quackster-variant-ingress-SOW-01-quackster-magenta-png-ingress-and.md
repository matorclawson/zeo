---
sow: quackster-variant-ingress
n: 1
schema_rev: 17
project: ducktyper
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-08-23'
updated: '2026-08-23'
genre: sow
done_when: '`transparent-ingress validation` → all 37 outputs decode as 2048x2048
  PNGs with alpha, have no connected magenta background, and map one-to-one to source
  hashes; an SA_Media/tmp contact sheet lets the operator accept matte edge quality
  and name each semantic role before registry promotion'
restaufwand: 1
sow_repo: example-org/org
work_repo: example-org/ducktyper
requested_by: intake:2026-08-23-quackster-magenta-background-png-ingress-and-transparent-asset
---

# SOW-01: Quackster magenta PNG ingress and transparent asset catalog

_Promoted from intake `intake/2026-08-23-quackster-magenta-background-png-ingress-and-transparent-asset.md` (grounded proposal)._

## Problem

37 supplied Quackster 2048px PNG variants have magenta backdrops and opaque generated names; the active registry lacks a safe mapping for them.

## Desired invariant

Change only the contiguous magenta background into alpha; preserve foreground pixels, dimensions, and source provenance. Never overwrite a source or replace a live registry asset without explicit reviewed semantic mapping.

## Approach

- Create a deterministic connected-background matte pipeline using the source corner colour, tolerance measurements, and edge-safe alpha output.
- Write all transient previews, masks, contact sheets, and logs under $SA_MEDIA_ROOT/tmp/quackster-variant-ingress/.
- Emit transparent PNG catalog files under packages/assets/src/assets/quackster/imported/ with a source-hash manifest and collision-safe stable filenames.
- Add structural alpha, dimensions, foreground-preservation, provenance, and duplicate-detection tests; render an operator review sheet before registry wiring.
- Keep the live QuacksterVariant enum and QUACKSTER_ASSETS mapping unchanged until the operator supplies or approves the semantic role for each imported image.

## Files expected to change

- `packages/assets/src/assets/quackster/imported/`
- `packages/assets/src/assets/quackster/imported/manifest.json`
- `packages/cast-art-pipeline/src/`
- `packages/cast-art-pipeline/test/`
- `projects/ducktyper/sow/quackster-variant-ingress/`

## Non-goals

- Generative redrawing, vectorization, or style changes
- Unreviewed registration of generic source names as live Quackster variant roles
- Writing temporary artifacts outside SA_Media/tmp

## Grounded observations

- The live Quackster registry resolves the named action variants to default artwork while individual variant assets do not yet exist. (`/Users/rodbot/code/zeroemployeeorg/ducktyper/packages/assets/src/characters/QuacksterRegistry.ts:24-38`)
- The asset convention currently expects Quackster art beneath packages/assets/src/assets/quackster/. (`/Users/rodbot/code/zeroemployeeorg/ducktyper/packages/assets/src/characters/QuacksterRegistry.ts:3-9`)
- The current semantic type admits fourteen named variants, whereas the supplied source set has 37 generically named images, so source filenames cannot safely determine registry roles. (`/Users/rodbot/code/zeroemployeeorg/ducktyper/packages/assets/src/characters/QuacksterTypes.ts:10-26`)

## Interpretations

- The ingress must be catalog-first and non-destructive: source-to-output provenance and a contact-sheet review precede semantic registry assignment.

## Done when

- command: `transparent-ingress validation` expect all 37 outputs decode as 2048x2048 PNGs with alpha, have no connected magenta background, and map one-to-one to source hashes
- inspection: an SA_Media/tmp contact sheet lets the operator accept matte edge quality and name each semantic role before registry promotion
