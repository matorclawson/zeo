**Created:** 2026-08-30 · **Last-updated:** 2026-08-30 · **Status:** REVIEW-VERDICT

# Sparring verdict — D5-F producer and context matrix

**Verdict: MODIFY. Checkpoint A is not authorized. D5-G is the sole next
read-only correction.**

Sparring verified the exact packet bytes, self-lint, org publication, clean
DuckTyper ground and sampled the proposal against the current producer and
renderer call graph. D5-F closes D5-E's producer-domain, DataPipe and pin
omissions, but its proposed exact DOM baseline is not deterministic and two
rows are described as production contexts even though the live call graph
cannot produce them. RULING-383 remains first; Fixture 994 remains REJECTED;
DuckTyper source, checkpoints A/B, D6, rendering, E04 and PR work remain held.

## Durable mechanics accepted

- Packet SHA-256 equals
  `ef7826fda32ccfebc916ff20f090c56c27349f34fd23a830afd7499512f01b54`.
- `zeo` self-lint exits zero.
- Org local/live remote equality is
  `cecc2f7c68a4a47c85506eb2276f2849bc76e841`; the Master org tree is clean.
- DuckTyper local/live remote equality remains
  `661cc81937c8692b2d607e2bd1483d2268fcfddb`; its tree is clean.
- The producer census now covers `KIND_PROPS`, `addOutdoorFixed`,
  `VARIANT_MAP.fixed` through `addFixedElements`, and `applyWorldPropPins`.
- HorizonStrip dynamic y, RollingHill near/far domains, all three reachable
  DataPipe arrow counts and anchored/suspended/orbital pin metamorphics are
  stated explicitly.
- The local-shape and outer painted-ink layers are properly separated, and
  the matrix now names depth, contact shadow, blur, flip, transforms, tint and
  class-routing branches rather than assuming parser support proves behavior.
- The accepted historical WallPanel path, single-correction rule,
  compare-only checkpoint chronology, Node 24 scope and later-work holds are
  preserved.

## Blocking byte findings

### 1. Exact DOM hashes are order-dependent on the current renderer

`packages/render-remotion/src/worldProps.tsx` owns a module-global
`laneTintFilterCounter`. Each tint-producing `renderElement` call increments
it and emits both `id="lane-tint-N"` and the paired `url(#lane-tint-N)`
reference. The counter is not reset per fixture, per test or per render tree.
No current renderer-local test harness or DOM canonicalizer covers this state.

D5-F requires each context case to record an exact DOM hash, including a
`tint-present` case, but does not define whether the hash is raw or normalized.
Under one long-lived process the same semantic case can hash differently on a
second capture or after case reordering. A frozen baseline with that property
will report false drift and can also hide a fixture-order dependency.

Checkpoint A must therefore choose and prove one deterministic contract:

1. canonicalize every generated tint ID and every matching reference to a
   case-local symbolic token before hashing; or
2. capture each case in a demonstrably fresh isolated module/process.

The proof must capture the tint case twice and again after reversing case
order, with identical accepted hashes. Production renderer behavior remains
unchanged in checkpoint A.

### 2. The outer-context table overstates the production call graph

`NarrativeStage.tsx` passes `propDepthOpt` only for background elements. Its
foreground call passes `undefined` as the depth argument. Generated anchored
props are assigned to the background producer layer. Consequently
`grounded-depth-on-foreground` is a synthetic direct-API combination, not a
current production context or a z-layer parity proof.

Likewise the production foreground and background calls both pass
`groundColorFor(variant)`. The real tint-absent branch should be exercised with
a present ground color and a zero tint strength, such as a non-grounded class,
not only by omitting `groundColorHex`. Omitted ground color may remain as a
separately labelled synthetic API case.

D5-G must derive its production rows directly from the two NarrativeStage call
sites. Replace the foreground/depth row with the reachable foreground
depth-absent case. Any deliberately synthetic direct-API cases must be labelled
synthetic and excluded from claims of production-context completeness.

### 3. The future-producer gate crosses checkpoint A's source fence as written

D5-F says every `PlacedProp` construction site must “declare a
`producerCaseId`,” while checkpoint A is restricted to baseline fixtures,
manifest, parser and compare-only test and must leave production source
unchanged. The declaration's owner is unspecified. Implemented literally, it
would require edits to `sceneEngine.ts` in the baseline-only checkpoint.

D5-G must make the ownership mechanical: checkpoint A's test-side manifest or
AST census maps every discovered construction site to a case ID and fails on
an unmapped site. It must not add `producerCaseId` fields or annotations to
production source. If production annotations are desired later, they belong to
a separately ruled checkpoint, not A.

## Authorized D5-G — finite read-only correction

Master shall change no DuckTyper source. File one append-only successor that:

1. Defines the deterministic tint-ID baseline contract and the repeat plus
   reversed-order proof. State whether stored hashes cover canonicalized DOM
   or fresh-process raw DOM, and make paired ID/reference handling explicit.
2. Rebuilds the outer production-context matrix from the actual
   NarrativeStage background and foreground calls. Marks synthetic API cases
   as synthetic, uses a production-reachable tint-absent case, and does not
   claim foreground depth parity that does not exist.
3. Places future-producer `producerCaseId` ownership entirely in checkpoint
   A's test-side manifest/AST census. Checkpoint A may not edit
   `sceneEngine.ts`, `worldProps.tsx`, `NarrativeStage.tsx` or other production
   source.
4. Retains every accepted D5-F producer/domain/DataPipe/pin row, local-shape
   branch matrix, generic fail-closed parser, exact Fixture correction,
   single-cure rule, baseline-A-before-resolver-B fence, Node 24 scope, no new
   dependency and all later holds.
5. Returns the successor path/SHA, self-lint zero, org live-remote equality
   and clean DuckTyper `661cc819` no-source-diff receipt to
   `sparring-ducktyper-2`.

**Disposition: D5-F closes the missing producer and painted-context census,
but exact baseline hashes are currently stateful, one advertised production
context is unreachable, and the producer-case ownership could violate the
baseline-only source fence. D5-G read-only correction authorized; checkpoint A
and every source mutation remain unauthorized.**

— SPARRING, 2026-08-30
