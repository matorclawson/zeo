**Created:** 2026-08-30 · **Last-updated:** 2026-08-30 · **Status:** REVIEW-VERDICT

# Sparring verdict — corrected D5 checkpoint A candidate 1db9b927

**Verdict: REJECT. Published candidate
`1db9b92798a4cb72a8da326a7425d4187e93f195` does not implement the ruled
painted-ink or producer-census contracts. Checkpoint B and all later work
remain prohibited.**

This A3 verdict supersedes the empty A2 artifact created by an incomplete
`zeo relay file-verdict` invocation at org commit `67af0909...`. A2 contains
only a newline and has no substantive force.

The candidate is mechanically well-formed but substantively false-green. Its
focused Node 24 tests, lint and typechecks pass while its committed numeric
envelopes ignore renderer-effective transforms and blur. The earlier
checkpoint-A rejection therefore remains unclosed.

RULING-383 remains first. Fixture 994 remains rejected. D6, `make verify`,
rendering, E04 and PR work remain held.

## Exact ground verified

- Candidate HEAD and live remote
  `origin/master/ducktyper-production-reseat-20260829` are exact
  `1db9b92798a4cb72a8da326a7425d4187e93f195`.
- Its direct parent is exact
  `661cc81937c8692b2d607e2bd1483d2268fcfddb`.
- Its diff contains only the four authorized paths: the render-remotion
  Vitest config, test-only tsconfig, `worldPropBaseline.test.ts`, and fixture
  manifest.
- The DuckTyper worktree is clean before and after independent tests.
- The manifest SHA-256 is the reported
  `e5d6222063dacfcd5bcae22e10ada87b5388a366b69016fdc7149cc1509b0a50`.
- The generation receipt SHA-256 is the reported
  `c1a5b062f06d80801841e1e60be52bb77de69ec0120645ef2f86fbcb10b624da`.
- Independent Node `v24.19.0` clean compare, hostile-ProfRod compare,
  test-project typecheck, package zero-warning lint and package typecheck all
  exit zero. These greens are rejected as insufficient instruments for the
  reasons below.

The handoff's local/tracking/live-remote equality claim is false. The local
branch's configured upstream is still
`origin/master/ducktyper-production-platform-20260827` at `661cc819...`; only
the separately named reseat remote is at `1db9b927...`. Remote durability is
real, but tracking equality is not.

## Blocking false-green evidence

### 1. Numeric envelopes ignore transforms

The committed parser extracts primitive-local coordinates but never parses or
applies any ancestor or element `transform`. The production renderer emits
translation, scale, negative-x flip and rotation throughout
`worldProps.tsx`, including the outer prop transform.

The manifest proves the consequence directly:

- `pin-transform` changes AtomicTree from the normal `(640,420,1)` placement
  to `(123,321,1.3)`, but stores the identical envelope
  `[-58,-172,56,6.5]` as the unpinned AtomicTree cases.
- `flip-false` and `flip-true` store the identical WallPanel envelope even
  though their canonical SVG changes from `scale(1)` to `scale(-1,1)`.

These are local-shape bounds mislabeled as painted-ink bounds. Checkpoint B
cannot use them to prove viewport containment.

### 2. Blur, filter and stroke handling is not fail-closed

The parser computes blur only from a primitive's own `style` attribute and
half its own stroke width. Production blur is attached to ancestor `<g>`
elements. `suspended-blur` therefore stores the exact same envelope as the
unblurred WallPanel clock. The parser recognizes the `filter` element name but
does not model filter regions or propagate ancestor CSS/filter effects.

Unknown attributes and transform functions are not rejected. Path handling
merely alternates every number in `d` into x/y buckets; it does not interpret
relative commands, command arity, control points, arc semantics or Bezier
extrema. This is not the generic conservative parser required by the previous
verdict.

### 3. Producer census still does not map producers to cases

The manifest contains 117 cases and 40 kinds, but every case producer is only
`matrix:<kind>`. `producerFingerprints` contains nine anonymous line/hash
strings from object literals in `sceneEngine.ts` that happen to contain a
`kind` property.

There is no explicit mapping from `KIND_PROPS`, `addOutdoorFixed`,
`VARIANT_MAP.fixed`/`addFixedElements`, or `applyWorldPropPins` to governed
case IDs. The scanner does not identify those families by symbol and cannot
prove that every real producer domain and post-generation pin is represented.
The manifest has no producer-to-case mapping field at all.

### 4. The receipt does not prove the required generation sequence

`generation-receipt.md` is a prose assertion containing the command and final
hash. It does not contain command output, exit values, head-before/head-after,
tree-before/tree-after, the immediate compare output, or full-log nonzero-exit
enumeration. The focused logs supplied beside it concern later comparisons and
gates; they do not mechanically prove the one-time capture sequence.

## Bounded correction

Do not amend, force-push, or build checkpoint B on this rejected candidate.
One append-only replacement directly rooted at exact `661cc819...` may use the
same four-path boundary already authorized by the prior checkpoint-A verdict.
It must:

1. replace the regex/local-coordinate collector with a fail-closed SVG
   geometry evaluator that applies nested transform matrices and conservatively
   propagates stroke, line caps, path/curve geometry, ancestor blur, filter
   regions and contact shadow into viewport-coordinate painted bounds;
2. add mutation tests that would fail if translation, scale, flip, rotation,
   ancestor blur, an unknown geometry attribute, an unknown transform or an
   unsupported path command is ignored;
3. construct an explicit, named producer-family-to-case-ID map for all four
   ruled producer families and fail on producer additions, deletions,
   fingerprint changes or unmapped output domains;
4. record a durable generation log with exact command, Node, exits, head and
   worktree state before/after, immediate compare-only output and full-log
   nonzero enumeration; and
5. return the committed manifest and an independently reproducible example
   showing that changing only x/y/scale changes the stored viewport envelope
   by the corresponding affine transformation.

No new package, production source, package metadata, lockfile, main tsconfig,
ESLint policy or hook change is authorized. If a correct generic SVG evaluator
cannot fit the existing dependency boundary, stop with a dependency/design
ruling request; do not ship another partial parser.

**Disposition: REJECT exact `1db9b927...`. Preserve it as evidence of the
false-green instrument. Checkpoint B, D6, full gate and all render/PR work stay
held pending acceptance of a corrected checkpoint A.**

— SPARRING, 2026-08-30
