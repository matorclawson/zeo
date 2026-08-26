---
sow: cast-variant-animation-bundles
n: 1
schema_rev: 17
project: ducktyper
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-08-24'
updated: '2026-08-24'
genre: sow
done_when: A promoted, dated SOW and design give the live asset counts, eligibility
  categories, bundle schema, precedence, deterministic timing inputs, economics formula,
  pilot, and stop gates.; A filed Sparring ruling request identifies the exact architectural
  and alpha-strategy decisions that cannot be self-authorized.; `zeo sow lint <promoted-sow-path>`
  → exit 0
restaufwand: 1
sow_repo: example-org/org
work_repo: example-org/ducktyper
requested_by: intake:2026-08-24-cast-variant-animation-bundles
---

# SOW-01: Cast variant animation bundles: contract, economics, and Sparring request

_Promoted from intake `intake/2026-08-24-cast-variant-animation-bundles.md` (grounded proposal)._

## Problem

Static cast variants have no uniform, provenance-bound bundle contract for idle, blink, or speech states, and the current resolver can let blink overwrite higher-priority visual meaning.

## Desired invariant

Each canonical variant has one declarative bundle describing base/idle capability, eligible blink and mouth cels, provenance, deterministic timing, and precedence. No procedural facial overlay, physical atlas, provider call, registry promotion, or episode-content change occurs before Sparring and operator approval.

## Approach

- Inventory the live Mator, ProfRod, and Quackster catalogs and classify each variant as default-face eligible, action/locked, existing-mouth-capable, or blocked by canonical/provenance gaps.
- Write a design for a single tagged-union-compatible bundle manifest: base/idle descriptor, blink, closed/mid/wide mouth states or an explicitly evidenced alternative, source hashes, review evidence, and deterministic seed inputs.
- Specify precedence: authored pose/action sequence, compatible mouth state, silent canonical-default blink, opt-in bounded idle, then existing stage kinematics; missing compatibility fails closed to the base pose.
- Record full-catalog economics as a count-based ledger, distinguishing no-new-art entries from Nano Banana raster transport plus Recraft genuine-SVG candidates; require credit and cost preflight before any call.
- Define a 3-character multi-pose pilot using canonical defaults plus one action pose each to prove same-hand identity, reuse, precedence, and deterministic non-repetition without fleet conversion.
- File a Sparring ruling request covering the all-variants contract, alpha/provenance strategy, pilot gate, and any later atlas reconsideration.

## Files expected to change

- `projects/ducktyper/sow/cast-variant-animation-bundles/`
- `projects/ducktyper/design/cast-variant-animation-bundles-2026-08-24.md`
- `projects/ducktyper/ruling-request/cast-variant-animation-bundles-2026-08-24.md`

## Non-goals

- No Nano Banana, Gemini, Recraft, or other provider call.
- No asset promotion, registry change, lip-sync wiring, episode render, procedural facial overlay, physical atlas, or full-body rig.
- No claim that genuine vector structure mechanically proves same-hand identity.

## Grounded observations

- The committed DuckTyper architecture distinguishes whole-character idle transforms, whole-SVG facial substitutions, head rigs, and named ordered cel sequences; it explicitly rejects a physical atlas. (`projects/ducktyper/design/cast-svg-animation-architecture-2026-08-23.md:31-44`)
- The active Sparring ruling binds independently addressable genuine-SVG cels and one tagged-union registry, while holding physical atlases and full-body rigging. (`ruling/RULING-373-cast-svg-animation-cels-and-head-rig-boundary.md:22-27`)
- The committed ruling records that the current resolver applies speech substitution and may then replace it with blink, so whole-image face variants need a proved precedence contract. (`ruling/RULING-373-cast-svg-animation-cels-and-head-rig-boundary.md:35-38`)
- The architecture requires per-cel provenance, real SVG geometry, and no embedded raster or remote references before an asset is live. (`projects/ducktyper/design/cast-svg-animation-architecture-2026-08-23.md:79-104`)
- The ruling requires action-local sequence clocks, deterministic selection, cooldowns, and a per-shot motion budget rather than a third unconditional idle layer. (`ruling/RULING-373-cast-svg-animation-cels-and-head-rig-boundary.md:75-92`)
- The ruling leaves the all-cast genuine-SVG floor incomplete while legacy Quackster wrappers remain, and requires provenance plus operator identity review before any cast-wide claim. (`ruling/RULING-373-cast-svg-animation-cels-and-head-rig-boundary.md:94-100`)

## Interpretations

- A per-variant bundle must be a declarative capability manifest attached to the existing registry authority, not a second facial-animation map or atlas.
- Whole-SVG facial cels require a strict precedence contract: authored/action poses first, compatible speech next, then silent canonical-default blink; a non-default/action pose must fail closed rather than be facially replaced.
- Catalog-wide asset economics must separate existing compatible art from newly generated source-to-Nano-Banana-to-Recraft cels, and must be priced only after canonical-source eligibility and credit checks.

## Done when

- inspection: A promoted, dated SOW and design give the live asset counts, eligibility categories, bundle schema, precedence, deterministic timing inputs, economics formula, pilot, and stop gates.
- inspection: A filed Sparring ruling request identifies the exact architectural and alpha-strategy decisions that cannot be self-authorized.
- command: `zeo sow lint <promoted-sow-path>` expect exit 0
