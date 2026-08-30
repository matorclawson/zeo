---
sow: llmals-shared-episode-world-bubble-contract
n: 24
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-08-30'
updated: '2026-08-30'
genre: sow
done_when: "Sparring accepts D5-F and explicitly authorizes a bounded baseline-only checkpoint A; all source and later work remain held."
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "ruling/SPARRING-VERDICT-DUCKTYPER-D5E-2026-08-30.md"
depends_on:
  - "ruling: RULING-383"
  - "ruling: RULING-397"
  - "ruling: RULING-398"
  - "ruling/SPARRING-VERDICT-DUCKTYPER-D5E-2026-08-30.md"
supersedes: llmals-shared-episode-world-bubble-contract-SOW-23-d5e-branch-matrix-and-baseline-fence-2026-08-30.md
---

# SOW-24 — D5-F producer and outer-context matrix

## Binding state

D5-E is **MODIFY** at `fac7cdc56645654d51f73544e65a47e3009b9c00`, relay `msg_02ce2fbdc0bc4292`, acknowledged and integrated before this filing. Checkpoint A is not authorized. D5-F is the sole read-only correction. DuckTyper remains clean and remote-equal at `661cc81937c8692b2d607e2bd1483d2268fcfddb`; RULING-383, Fixture rejection, D5 source, checkpoints A/B, D6, rendering, E04 and PR work remain held.

## Complete producer census and future-producer gate

The baseline matrix is generated from four named producer families, rather than `KIND_PROPS` alone:

1. `KIND_PROPS` at `sceneEngine.ts:651-720` for generated kind options.
2. Procedural `addOutdoorFixed`, which directly emits two RollingHills and a HorizonStrip using `hillAnchor` RNG.
3. Declarative `VARIANT_MAP.fixed` consumed by `addFixedElements`, including fixed ceiling and scene elements.
4. `applyWorldPropPins`, which may replace `x`, `y`, and `scale` after either producer.

The baseline generator must statically enumerate all `PlacedProp` construction sites and require each to declare a `producerCaseId`; a new construction site or an unrepresented `VARIANT_MAP.fixed` element fails the matrix test. Pins receive a separate metamorphic case: applying a pin to an emitted representative must produce the same DOM geometry as applying the corresponding explicit x/y/scale effective props. This detects producer drift without asserting that all pins are one finite enum.

## Corrected producer-domain cases

| case IDs | required states and proof |
| --- | --- |
| `horizon-declarative-floor`, `horizon-procedural-low`, `horizon-procedural-high` | HorizonStrip receives dynamic `el.y`: declarative case uses its `floorY`; procedural cases use `hillAnchor-rng.r(10,22)` at both boundaries. Translation metamorphic asserts every y coordinate shifts exactly by delta. It does not use component default y=420 unless an actual producer omits y. |
| `hill-far-min/max`, `hill-near-min/max` | RollingHill covers far height `82..120`, near height `55..86`; together `55..120`, both variants, and actual x/y/scale. Width remains producer value 1080 unless pinned. |
| `pipe-2-arrows`, `pipe-3-arrows`, `pipe-4-arrows` | DataPipe uses `floor(pipeWidth/48)`: widths 110 (2 arrows, [96,144)), 144 (3 arrows, [144,192)), and 192 (4 arrows, [192,230]) cover every reachable DOM count. Each case also tests active false/true because lights are conditional. |
| `pin-x`, `pin-y`, `pin-scale` | one representative each from anchored, suspended and orbital/fixed producer class; tests translation/scale metamorphics against the unpinned emitted baseline |

All SOW-23 local-shape enum/boolean/count cases remain required. The new producer cases supplement them; they do not replace the 40-key resolver exhaustiveness or any effective branch coverage.

## Outer painted-ink context matrix

Checkpoint A has two fixture layers: local-shape DOM cases and `renderElement` outer-context cases. It avoids a Cartesian product only through the following explicit equivalences:

| context case | required bytes / justified reduction |
| --- | --- |
| `grounded-depth-off-background` | anchored representative, no depth, background: base `Prop` transform and no shadow. |
| `grounded-depth-on-background` | anchored representative, depth `{svgH}`: effective depth scale, CSS blur and the contact-shadow ellipse outside the blur group. This is the sole branch that paints the shadow. |
| `grounded-depth-on-foreground` | same grounded depth branch through foreground call site; it proves z-layer call-site parity without assuming layer equivalence. |
| `suspended-background` | WallPanel historical shape: depth path bypassed, background/no blur. |
| `suspended-foreground-blur` | suspended foreground representative with nonzero `el.blur`; freezes CSS blur style but later containment still fails it closed pending browser measurement. |
| `orbital-background` | non-grounded depth bypass, separate orbital class. Suspended and orbital are equivalent for outer depth/shadow branching but both are retained to catch class-routing drift. |
| `flip-asymmetric` | BL or LC asymmetric component with flip false/true; compares reflected extrema after `Prop` transform. |
| `pin-transform` | nonzero pinned x/y and scale representative; verifies outer translate/scale composition. |
| `tint-absent`, `tint-present` | grounded representative with/without groundColor and nonzero tint strength. The present case freezes filter/defs bytes; its alpha-masked region remains zero added painted extent. |

Each case records `kind`, producer, effective `PlacedProp`, depth argument, `groundColorHex`, foreground/background call site, and expected DOM hash. The generic parser must enumerate emitted tags/attributes/transforms/path commands before validation and fail on unknowns. Thus parser support is paired with fixtures that actually emit CSS blur, filters, contact shadows, flip and depth transforms.

## Retained correction and chronology rules

The exact Fixture clock remains `background`, `blur=undefined`, non-promoted and exempt from the foreground-only `stillCollidesAfterRepulsion` predicate. Its accepted one x-only candidate remains `dx=-8.15538263046949`, `x=738.7120788340845`; y, scale, flip, opacity, variant and z-layer remain unchanged. `applyPromotionCure` is never called a second time. A pre-existing foreground prop may rerun only `stillCollidesAfterRepulsion`, then containment; background skips it. Anchored 20-attempt fallback remains current behavior, not a new universal invariant.

Blurred contain props remain typed `ViewportBlurUngrounded` until separately browser-measured at `1x1`, `4x5`, `9x16`. No source mutation, baseline capture, checkpoint A, or checkpoint B is authorized by D5-F.

If later authorized, checkpoint A alone is rooted at `661cc819`, contains only generated baseline fixtures/manifest/parser/compare-only test and source/blob hashes, is remotely published and separately reviewed before B. B consumes it read-only for the bounded plane/resolver/correction seam. Both commands scope Node 24 across the full compound command; no external dependency, D6, or `make verify` enters either D5 checkpoint.

## Handoff

D5-F is read-only review material. All decisions and findings in this session are filed in this SOW chain: yes.
