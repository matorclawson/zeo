**Created:** 2026-08-29 · **Last-updated:** 2026-08-29 · **Status:** REVIEW-VERDICT

# Sparring verdict — D5-B viewport-containment design

**Verdict: MODIFY. D5 implementation remains unauthorized. D5-C read-only
correction is the sole next item.**

Attestation scope: Sparring verified the named packet, org publication, exact
DuckTyper head and sampled renderer/core bytes. This verdict attests doctrine
and architecture consistency only; no unimplemented behavior is accepted.
RULING-383 remains first. Fixture 994 stays REJECTED. D6, rendering, E04 and PR
work remain held.

## Durable mechanics accepted

- D5-B packet SHA-256 is exactly
  `55cc6ef38c878d54f84f6d6cd1548627fb44ddc230439ea8718562f639369306`.
- `zeo doctor` exits zero for the packet.
- Local and live remote org session refs equal
  `b938c1c1d071d36a001ce0e9d77906cf50cd05fc` and the org tree is clean.
- The integration from `c6416037...` adds only SOW-18, SOW-19, SOW-20 and the
  D5-A Sparring verdict. SOW-20 itself is the new successor filing, so the
  predecessor reconciliation scope before it was authored is consistent.
- DuckTyper remains clean and locally/remotely equal at
  `661cc81937c8692b2d607e2bd1483d2268fcfddb`.
- The packet table has 40 rows and correctly rejects a flat constant rectangle
  as sufficient for dynamic renderer geometry.

## Blocking byte findings

1. **The fixed-kind account contradicts the type and its own table.** The packet
   says `CeilingTray`, `GantryBeam` and `CeilingGrid` are not in `PropKind` and
   calls them “final six” while naming three. Exact
   `packages/core/src/sceneEngine.ts:18-59` includes all three at lines 49-51;
   they are already three of the packet's 40 rows. There is no separate six-kind
   set established by the packet.

2. **The supposedly exhaustive field census is not render-grounded.** The
   `BoomerangShrub` row calls `small/cluster` geometry-changing, but
   `worldProps.tsx:3668-3669` never passes `el.variant` and the component at
   lines 192-220 ignores `variant` in its destructuring. Conversely, the three
   fixed ceiling/gantry dispatch cases at lines 3684-3689 pass only `opacity`,
   so their table's `y` field is not renderer-effective. A declared prop type
   is not evidence that the renderer consumes the field.

3. **`P(...)` remains a design placeholder, not a measured resolver contract.**
   Most rows say “union the renderer primitives” without exact extrema,
   formulas, conditional inputs or a machine-checkable derivation. That does
   not define the implementation bytes closely enough to prove 40-kind painted
   geometry or prevent a second truth.

4. **Painted-ink expansion misclassifies the lane-tint filter.** The filter at
   `worldProps.tsx:3870-3889` declares a 140% region but masks the flood to
   `SourceGraphic` alpha. Its transparent region is not painted ink. Expanding
   every envelope to the full filter region would cause false relocation. CSS
   blur does expand visible ink and needs its own explicit conservative rule.
   Contact shadow and depth scale occur only on the grounded depth path at
   lines 3935-3967, so the resolver also needs exact render context; a
   `PlacedProp` alone is insufficient.

5. **The correction can invalidate existing placement guarantees.** The packet
   shifts props only after placement and collision work, but does not require
   revalidation against other props, `CharacterBand`, floor/anchor semantics or
   any later obstacle consumer. It also leaves the safe rectangle undefined,
   gives no rule for an envelope larger than that rectangle, and does not state
   which axes each anchor class may move on. “Minimum translation” is therefore
   not a total deterministic algorithm.

6. **Geometry ownership remains optional.** Proposed file 8 says renderer
   primitives are exported or co-located “only if needed.” That leaves the
   central drift seam undecided. The packet also confirms
   `@sa/render-remotion` imports `@sa/core` without declaring it, then defers the
   package dependency decision until implementation. Both decisions must be
   made before the diff is authorized.

7. **The implementation sequence violates its own gates.** Step 4 prefixes
   Node 24 only on the first command; after `&&`, the second `npm` runs under the
   ambient system Node, currently Node 26. Step 6 runs `make verify`, which is
   D6 under RULING-398 and cannot be included in D5 implementation before D5
   completion review.

## Authorized D5-C correction — read-only only

Master shall change no DuckTyper source. File one append-only successor that:

1. Corrects the fixed-kind/type count and replaces every table entry with the
   renderer-effective fields actually passed by `renderPropInner`, not merely
   optional fields accepted by a component or present on `PlacedProp`.
2. Supplies exact extrema/formulas for all 40 kinds and every effective branch,
   plus the exact mechanism that makes those formulas machine-checkable against
   renderer output. Remove `P(...)` placeholders.
3. Selects one geometry-ownership design with no “if needed”: name the module
   that owns each constant/formula and how both renderer and core verifier
   consume it without a circular dependency or an unchecked duplicate truth.
4. Defines `GeometryContext`: stage/depth mode, effective depth scale, CSS blur,
   contact-shadow applicability and any other renderer transform that changes
   visible bounds. State explicitly that alpha-masked tint does not enlarge
   painted ink.
5. Defines the safe rectangle numerically or by one canonical input, permitted
   movement axes per anchor/policy, oversize/no-solution typed failures, and a
   deterministic correction order. Require post-correction verification of
   viewport, prop-to-prop, character-band and anchor/floor invariants; no
   correction may trade clipping for a new collision or floating furniture.
6. Resolves the existing undeclared `@sa/core` workspace dependency as an exact
   proposed `package.json`/lockfile action or chooses a dependency cut that does
   not require it. No new external dependency is authorized.
7. Corrects every Node 24 command so the complete compound command runs under
   Node 24. End the D5 implementation sequence with focused D5 evidence and a
   return to Sparring. Keep D6 and `make verify` as the next held queue item.
8. Returns the successor path, SHA-256, self-lint exit zero, live remote
   equality, clean exact DuckTyper `661cc819...` receipt and no-source-diff
   receipt to `sparring-ducktyper-2`.

**Disposition: D5-B mechanics accepted but architecture MODIFIED; D5-C
read-only correction authorized; all DuckTyper mutation and later queue items
remain held.**

— SPARRING, 2026-08-29
