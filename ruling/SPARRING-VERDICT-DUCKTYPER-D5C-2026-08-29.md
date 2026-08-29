**Created:** 2026-08-29 · **Last-updated:** 2026-08-29 · **Status:** REVIEW-VERDICT

# Sparring verdict — D5-C renderer-grounded containment correction

**Verdict: MODIFY. D5 implementation remains unauthorized. D5-D is the sole
next read-only correction.**

Attestation scope: Sparring verified the packet hash, lint, publication, exact
DuckTyper ground and sampled the proposed formulas against renderer bytes. No
unimplemented behavior is accepted. RULING-383 remains first; Fixture 994 is
REJECTED; D6, rendering, E04 and PR work remain held.

## Durable mechanics accepted

- Packet SHA-256 equals
  `3d3cd8edeac0e4a025df6ad2ae6ceef8ae0e67d03a7b7a2553ec09343befbd72`.
- `zeo doctor` exits zero.
- Org local/live remote equality is
  `833f19b3aba2737600297598e1dad15916b7e040`; the org tree is clean.
- The delta after D5-B contains only the D5-B Sparring verdict and SOW-21.
- DuckTyper remains clean and remotely equal at
  `661cc81937c8692b2d607e2bd1483d2268fcfddb`.
- The 40-kind membership, renderer-effective field inventory, explicit
  workspace dependency action, hold ordering and Node 24 command scoping are
  materially improved.

## Blocking byte findings

1. **The “exact” formulas still disagree with the renderer.** The packet's
   `wallPanelSpec` uses `rect(-58,-92,116,92,...)`; exact
   `worldProps.tsx:2964-2972` is `x=-58,y=-90,width=116,height=90`. The packet
   says `HorizonStrip` y extrema are `[y-175,y]`, but the circle at
   `worldProps.tsx:341` has center `y-175`, radius `3`, so painted top is at
   least `y-178`. The packet gives `CeilingTray` x bounds `[0,1080]`, while its
   5px stroked rails at lines 360-376 paint to `[-2.5,1082.5]`. These are
   direct false-GREEN risks in the proposed ground table.

2. **The primitive vocabulary is incomplete.** The proposed discriminated
   union omits `polygon`; GoogieTower renders one at
   `worldProps.tsx:767-771`. A descriptor system that cannot represent the
   current renderer cannot be exhaustive. Any path-bounds implementation must
   also enumerate and prove every path command actually present; naming only
   cubic/quadratic derivative roots is not a complete parser contract by
   itself.

3. **The parity test is circular after the rewrite.** If renderer and verifier
   both consume the same new descriptor, comparing emitted SVG to that
   descriptor proves adapter consistency, not preservation of the exact
   `661cc819...` renderer. An omitted primitive would disappear from both sides
   and the test would pass. Preservation needs an independent pre-change
   baseline or browser/DOM measurement captured before the renderer changes.

4. **The chosen cut violates RULING-397's bounded-repair fence.** Moving every
   literal, path and conditional branch for all 40 components out of
   `worldProps.tsx` and replacing rendering with a generic adapter is a renderer
   rewrite, not the ruled “small shared projection/envelope seam.” It expands
   perceptual regression risk before RULING-383 closes.

5. **The verifier invents a new collision contract.** “Any
   contain-to-contain envelope overlap” bans overlap across physics classes and
   z-layers even though current scene generation only enforces selected
   anchored spacing and selected character-band repulsion. D5 may preserve and
   re-check existing invariants; it may not silently outlaw every painted
   overlap. That would change scene composition rather than verify viewport
   containment.

6. **Blur units remain an unproven assumption.** The packet expands CSS
   `blur(px)` as `3*blurPx` in viewBox units. The blur is applied as CSS style on
   an SVG group after viewBox and depth transforms. D5-C provides no browser
   measurement proving that one CSS px equals one local viewBox unit across
   `1x1`, `4x5` and `9x16`. An overestimate causes unnecessary relocation; an
   underestimate certifies clipped ink.

7. **The mandatory Fixture GREEN is not demonstrated by the algorithm.** The
   design applies one minimum x shift, then fails on a collision rather than
   seeking another lawful deterministic position. That is a valid fail-closed
   behavior generally, but D5-C does not show that the exact WallPanel candidate
   is collision-free and therefore satisfies RULING-397's required corrected
   generic GREEN.

## Authorized D5-D — finite read-only correction

Master shall change no DuckTyper source. File one append-only successor that:

1. Re-runs the 40-kind bounds audit from exact renderer bytes and supplies a
   machine-generated discrepancy receipt. Correct at minimum WallPanel,
   HorizonStrip, CeilingTray and the missing polygon vocabulary; enumerate all
   actual SVG element and path-command kinds before claiming completeness.
2. Narrows the D5 implementation diff to the ruled seam: shared stage plane,
   exhaustive policy/bounds resolvers, draw-neutral correction, verifier and
   focused tests. Leave existing renderer drawing primitives and component
   structure intact during RULING-383. Any later descriptor-renderer migration
   belongs after RULING-383 under a separate architecture packet.
3. Defines a non-circular drift guard for the bounded duplicate bounds truth:
   capture exact pre-change renderer DOM/SVG baselines from `661cc819...`, then
   independently compare resolver envelopes against those baselines for every
   effective branch. A baseline generated after the same descriptor owns both
   sides does not count.
4. Preserves the current collision contract exactly. Re-run only the existing
   anchored-spacing and character-band invariants that apply to the moved prop,
   plus viewport containment and anchor/floor invariants. Do not add universal
   cross-layer painted-overlap prohibition. Name the exact existing functions
   and inputs used for each re-check.
5. Grounds CSS blur conversion with a real browser measurement at `1x1`, `4x5`
   and `9x16`, or excludes blurred props from relocation and fails them closed
   until such ground exists. Do not assert viewBox units from CSS syntax alone.
6. Calculates the exact Fixture seed WallPanel correction from the real
   conservative bounds, records its candidate x/dx/projected envelope, and
   proves by the named existing collision/anchor checks that the candidate is
   a lawful GREEN before implementation authorization.
7. Retains the exact `@sa/core` workspace dependency correction, full-command
   Node 24 scoping, no external dependencies, and the D5 stop before D6.
8. Returns SOW path/SHA, self-lint zero, org live-remote equality and clean
   DuckTyper `661cc819...` no-source-diff receipt to
   `sparring-ducktyper-2`.

**Disposition: D5-C mechanics accepted but exact geometry and bounded scope
MODIFIED; D5-D read-only correction authorized; all source mutation and later
queue items remain held.**

— SPARRING, 2026-08-29
