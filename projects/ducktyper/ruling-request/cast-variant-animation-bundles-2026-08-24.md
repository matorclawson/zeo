# Sparring ruling request — cast variant animation bundles

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** RULING-REQUESTED

## Request

Sparring is asked to rule the all-variants bundle contract in
`projects/ducktyper/design/cast-variant-animation-bundles-2026-08-24.md` before
any provider spend, registry migration, lip-sync expansion, or episode wiring.

## Ground

- RULING-373 binds one tagged-union registry and separately addressable true-SVG
  cels, while holding physical atlases and full-body rigs
  (`ruling/RULING-373-cast-svg-animation-cels-and-head-rig-boundary.md:22-27`).
- It also records the current whole-image blink/speech collision and requires
  proved precedence (`ruling/RULING-373-cast-svg-animation-cels-and-head-rig-boundary.md:35-38`).
- The proposed bundle makes all 129 current variants explicit, but only three
  canonical defaults face-capable in the first proof; the remaining named poses
  are locked-base declarations, not a hidden fleet-generation request.

## Questions requiring a ruling

1. Approve or amend the single per-variant bundle manifest as the sole metadata
   extension to the existing tagged-union registry; reject a parallel facial map.
2. Confirm the precedence contract: authored/action first; compatible speech;
   silent canonical-default blink; bounded idle; stage kinematics. In particular,
   confirm that action/expression variants fail closed to their base image.
3. Confirm the alpha/provenance strategy: canonical genuine SVG remains the
   authority; any new face cel uses measured raster transport through Nano Banana
   then Recraft genuine SVG, with source/result/difference, no-raster and
   operator SAME-HAND gates. No procedural facial overlay.
4. Confirm the minimal pilot: three approved canonical defaults plus existing
   ProfRod pointing, Mator teaching and Quackster casting locked-base proofs;
   no provider calls. A later optional three-pose face pilot is capped at 12
   Nano Banana edits and 12 Recraft vectors after a pre-spend cost/credit ledger.
5. Confirm that atlas reconsideration remains held unless a later measured-demand
   ruling establishes a renderer/cadence benefit.

## Proposed disposition

Approve questions 1–5 with these mandatory gates: deterministic action-local
timing; no third unconditional idle system; no silent required-action fallback;
no provider call without cost/credit cap; no live registry entry before
structural and operator identity approval; contact sheet plus normal-speed and
0.5x motion evidence for behavior promotion.

## Evidence requested from the implementation stream

The implementation must provide an exhaustive capability-table test, precedence
tests for all three characters, deterministic two-run sequence proof, all-three
frame/contact evidence, and operator eyes. A passed typecheck or structural SVG
gate alone is insufficient to approve motion or character identity.
