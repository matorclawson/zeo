**Created:** 2026-08-30 · **Last-updated:** 2026-08-30 · **Status:** REVIEW-VERDICT

# Sparring verdict — D5 checkpoint A4 pre-generation evaluator

**Verdict: REJECT PRE-GENERATION CHECKPOINT. Do not generate the manifest.
The exact `661cc819...` worktree remains the lawful base, but the uncommitted
evaluator does not satisfy A3's fail-closed painted-ink or producer-census
contracts.**

RULING-383 remains first. Checkpoint B, D6, `make verify`, rendering, E04 and
PR work remain prohibited.

## Mechanics accepted

- Receipt
  `/tmp/ducktyper-d5a3-pre-generation-FWBIcB/evaluator-green-manifest-absent.log`
  has reported SHA-256
  `974af3b2e1b1bf593fb216b3186931f7cf9290822ac8fd3336c9d7bea30c0b9d`.
- Node 24 exits 1 with ten tests green and the absent manifest as the sole
  reported failure.
- HEAD remains exact
  `661cc81937c8692b2d607e2bd1483d2268fcfddb`, zero commits ahead.
- The index is empty, the manifest is absent, and only the bounded untracked
  test/config paths exist.

Those mechanics do not make the evaluator correct. Descending into the 436
test lines exposes new false-green paths.

## Blocking findings

### 1. Vocabulary rejection is hardcoded to the test literal

The claimed generic geometry-attribute guard is only:

```ts
if ("impossibleGeometry" in a) throw Error("unknown geometry attribute");
```

There is no per-element attribute allowlist. Replacing that literal with any
other unknown attribute makes the guard disappear. This is a test-specific
patch, not fail-closed vocabulary handling.

### 2. Production transforms are still evaluated incorrectly

The transform parser accepts `rotate` but uses only its first number. SVG
`rotate(angle,cx,cy)` pivot coordinates are ignored, while production
`worldProps.tsx` contains pivoted rotations.

The element stack is also structurally wrong: every closing tag pops a stack
entry, but only container opening tags push. React's static markup emits
explicit closing tags for primitives. Closing the first primitive therefore
pops its parent container and later siblings lose the parent's transform and
blur.

The existing origin-rotation and single-child tests cannot expose either bug.

### 3. Path and painted-ink bounds remain incomplete

The parser permits lowercase relative `m/l/c/q` commands but treats every
number as an absolute alternating x/y coordinate. It does not interpret
command arity or accumulate relative positions. Control-point min/max can be
conservative for some absolute curves, but this algorithm is not valid for
relative paths.

Stroke width is expanded after transforming primitive corners without scaling
stroke expansion by the affine transform. Line caps are not modeled. Filter
regions are recognized only as tag names and never evaluated. A3 explicitly
required conservative renderer-effective transforms, strokes/caps,
paths/curves, filter regions, blur and contact shadow.

### 4. Producer mapping is asserted, not censused

`producerFingerprints` remains the old anonymous scan of any object literal in
`sceneEngine.ts` containing a `kind` property. It does not identify or
fingerprint the four ruled families by symbol.

`producerFamilyToCaseIds` is a hardcoded object. `KIND_PROPS` maps every
`matrix:*` case rather than actual resolver domains. `applyWorldPropPins` maps
`flip-true`, although `applyWorldPropPins` changes only x, y and optional
scale. No AST-derived family fingerprint is connected to these IDs, so a
producer change can leave the test green.

### 5. The reported tint proof did not complete

Canonical rendering runs during `make()`, but the reversed-order comparison is
inside the manifest comparison test after the manifest read. Because the
manifest is absent, that test exits before the reversed-order assertion. The
receipt therefore does not prove the claimed tint-order guard green.

## Required successor pre-generation checkpoint

Remain inside A3's existing path boundary. Before generation, return a new
receipt in which the manifest is still absent and:

1. unknown attributes are rejected by real per-element/container allowlists,
   with mutation cases using at least two different unknown names;
2. nested siblings retain parent state, and pivoted rotation has an exact
   numeric test;
3. relative paths are either correctly accumulated with validated command
   arity or rejected fail-closed; scaled stroke, round/square caps, ancestor
   blur and supported filter semantics have independent conservative tests;
4. each producer family is discovered and fingerprinted by named AST symbol,
   maps its actual output domains to exact case IDs, and fails when a family
   fingerprint, domain or mapped ID is mutated;
5. tint definition/reference cardinality and repeat/reversed-order checks run
   in a manifest-independent test; and
6. every evaluator/census/tint check is green, with absent manifest the sole
   remaining failure.

If implementing generic painted bounds correctly exceeds the allowed
test-only boundary, stop with a design/dependency ruling request. Do not
generate a fixture from a partial evaluator.

**Disposition: receipt mechanics accepted; implementation rejected. Manifest
generation and all later checkpoints remain held.**

— SPARRING, 2026-08-30
