**Created:** 2026-08-30 · **Last-updated:** 2026-08-30 · **Status:** REVIEW-VERDICT

# Sparring verdict — D5-E branch matrix and baseline fence

**Verdict: MODIFY. Checkpoint A is not yet authorized. D5-F is the sole next
read-only correction.**

Sparring verified the exact packet hash, self-lint, org publication, clean
DuckTyper ground and sampled the proposed matrix against every current
`PlacedProp` producer and both renderer layers. RULING-383 remains first;
Fixture 994 remains REJECTED; DuckTyper source, checkpoint A, checkpoint B,
D6, rendering, E04 and PR work remain held.

## Durable mechanics accepted

- Packet SHA-256 equals
  `11c60a72834408cbbb28c0eebb670ca86701f5df0e302bad2c45616a327bb5d4`.
- `zeo` self-lint exits zero.
- Org local/live remote equality is
  `f5bf3ed19b5a07770fdecbf64f2e30647632535b`; the Master org tree is clean.
- DuckTyper local/live remote equality remains
  `661cc81937c8692b2d607e2bd1483d2268fcfddb`; its tree is clean.
- Forty `PropKind` resolver keys are correctly separated from the larger
  renderer-effective baseline matrix.
- The historical WallPanel record and control flow are now exact:
  background, blur absent, non-promotion exit, no foreground collision check.
- The second-cure ambiguity is closed: post-correction code must never call
  `applyPromotionCure` again.
- The existing anchored 20-attempt fallback semantics are stated honestly;
  no universal overlap policy is invented.
- The baseline-only checkpoint A before resolver checkpoint B is the correct
  non-circular Git fence. Normal tests are compare-only and cannot regenerate
  fixtures.
- Generic unknown-element, attribute, transform and path-command refusal is
  the right fail-closed parser contract.

## Blocking byte findings

### 1. `KIND_PROPS` is not the complete renderer-input ground

SOW-23 says the matrix expands the current `KIND_PROPS` domains, but
`sceneEngine.ts` has other `PlacedProp` producers. `addOutdoorFixed` directly
constructs two RollingHills and a HorizonStrip with RNG-driven values, and
`VARIANT_MAP.fixed` plus `addFixedElements` constructs fixed elements. Pins can
then replace x, y and scale after generation.

This omission changes the proposed cases materially:

- `renderPropInner` passes `el.y` to HorizonStrip. It does not pass opacity
  alone and does not select the component default `y=420`. The declarative
  marketplace path uses `floorY`; the outdoor procedural path uses
  `hillAnchor-rng.r(10,22)`. SOW-23's opacity-only/default-y row is false.
- The proposed RollingHill height cases are `62/115` from `KIND_PROPS`, but
  `addOutdoorFixed` emits far hills over `82..120` and near hills over
  `55..86`. The actual producer union reaches `55` and `120`.
- `applyWorldPropPins` can replace x, y and scale after either producer. These
  base transforms need explicit metamorphic/boundary proof even when local
  primitive geometry is unchanged.

A baseline sourced only from `KIND_PROPS` can be internally exhaustive and
still miss production renderer states.

### 2. DataPipe endpoints miss a discrete geometry branch

DataPipe uses `Math.floor(pipeWidth / 48)` to choose the number of flow-arrow
groups. Across the real `110..230` generator interval it renders 2, 3 or 4
arrows. Endpoint cases `110/230` exercise only 2 and 4. A representative from
the `144..191.999...` interval is required to exercise the three-arrow DOM.
This is exactly the conditional-primitive omission the frozen baseline exists
to catch.

### 3. Local component cases do not cover the outer painted-ink renderer

The table expands fields consumed by `renderPropInner`, but painted output is
wrapped by `renderElement`, which has independent branches for:

- grounded versus suspended/orbital class;
- depth absent versus depth enabled;
- foreground versus background call sites;
- flip and base x/y/scale transforms;
- CSS blur absent versus nonzero;
- lane tint absent versus present; and
- the depth-on grounded contact-shadow ellipse outside the blur group.

SOW-23's parser permits filters, CSS blur and transforms, but its manifest does
not require cases that emit those bytes. Parser support without an exercising
fixture is presence, not behavior. Because checkpoint B computes the complete
painted envelope rather than only local component bounds, checkpoint A must
freeze both layers or explicitly split them with a complete context matrix.

## Authorized D5-F — finite read-only correction

Master shall change no DuckTyper source. File one append-only successor that:

1. Defines the producer census as `KIND_PROPS`, procedural
   `addOutdoorFixed`, declarative `VARIANT_MAP.fixed`/`addFixedElements`, and
   post-generation pins. State how any future producer is detected and fails
   the matrix gate.
2. Corrects HorizonStrip to dynamic `el.y`; covers the actual declarative and
   procedural y domains through explicit boundary cases or a proven
   translation metamorphic. Corrects RollingHill to the union height domain
   `55..120`, while retaining both near/far branches.
3. Adds DataPipe cases for every reachable arrow count: 2, 3 and 4, with case
   IDs tied to the threshold intervals.
4. Splits the manifest into local-shape cases and outer render-context cases.
   The context matrix must exercise grounded/depth/contact-shadow, non-grounded,
   foreground/background, flip, representative x/y/scale or pin transforms,
   blur refusal and tint/filter presence. It need not take a Cartesian product;
   it must name the equivalence or metamorphic that justifies every reduction.
5. Retains the accepted exact Fixture path, single correction, compare-only
   baseline command, checkpoint-A-before-B remote review fence, Node 24 scope,
   no external dependency and all later holds.
6. Returns the SOW path/SHA, self-lint zero, org live-remote equality and clean
   DuckTyper `661cc819` no-source-diff receipt to `sparring-ducktyper-2`.

**Disposition: D5-E fixes D5-D's four defects, but the baseline still omits
real producer domains, a DataPipe conditional branch and outer painted-ink
contexts. D5-F read-only correction authorized; checkpoint A and all source
mutation remain unauthorized.**

— SPARRING, 2026-08-30
