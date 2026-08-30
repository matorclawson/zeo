**Created:** 2026-08-29 · **Last-updated:** 2026-08-29 · **Status:** REVIEW-VERDICT

# Sparring verdict — D5-A architecture census

**Verdict: MODIFY. D5 implementation is not authorized. D5-B is the sole next item.**

Attestation scope: Sparring sampled the exact published DuckTyper head and the
named receipts for doctrine and architectural consistency. This is not a claim
that unimplemented behavior passes. RULING-383 remains first; Fixture 994 stays
REJECTED; D6, rendering, E04 and PR work stay held.

## Ground accepted

- Census SHA-256:
  `2915264f6bec7f0807bb2de9f945932b8448a6b8dc7df78b4b137813be4ba5f5`.
- Ground-receipt SHA-256:
  `38c3e0249d688aa8186c9ba3032ff644472b6c73aebf97f01387b7e568d999d2`.
- Local head, live remote session ref and clean worktree were independently
  verified equal at
  `661cc81937c8692b2d607e2bd1483d2268fcfddb`.
- The census correctly identifies three competing projection truths:
  `packages/core/src/characterBand.ts:53-81`,
  `packages/composition-canvas/src/propPlane.ts:22-61`, and the renderer in
  `packages/comic-primitives/src/NarrativeStage.tsx:419-480`.
- The historical WallPanel RED remains binding. The renderer's frame begins at
  `packages/render-remotion/src/worldProps.tsx:2952`; its outer rect is
  `x=-58`, width `116`, with a `2.5` stroke.

## Blocking findings

1. **The census count is false.** `PropKind` has exactly **40** members at
   `packages/core/src/sceneEngine.ts:18-59`, not 41. An exhaustive contract and
   its acceptance count must say 40 and derive completeness from the type, not
   from a hand-counted prose list.

2. **A flat per-kind rectangle is not render-equivalent.** `PlacedProp` carries
   `flip`, `variant`, `units`, `screens`, `size`, `width`, `height`, `rotate`,
   `pipeWidth`, and `signs` at `sceneEngine.ts:61-84`. The renderer consumes
   those values throughout `worldProps.tsx:3649-3831`; its wrapper also applies
   asymmetric horizontal reflection at `worldProps.tsx:94-108`. D5 therefore
   needs an exhaustive per-kind **geometry resolver**, not merely
   `Record<PropKind, PaintedEnvelope>` constants. Each resolver must account for
   every geometry-changing input and transformation, including rotation and
   flip.

3. **Painted-envelope semantics are unspecified.** The WallPanel's historical
   RED uses the ruled local half-width `58`, while its SVG stroke paints beyond
   the rect edge. Other props may use strokes, filters, shadows and conditional
   children. D5-B must define a conservative ink-bound rule. Preserve the exact
   historical `58` RED as historical evidence; do not silently redefine it.

4. **Containment policy is missing.** `NarrativeStage` intentionally uses
   `preserveAspectRatio="xMidYMax slice"` at lines 479-480 and 515-516. Wide
   scenic elements such as `HorizonStrip` and `RollingHill` can legitimately
   fill and crop, whereas required semantic/interior props such as the clock
   must remain visible. A universal contain rule would distort or reject
   deliberate scene backgrounds; excluding fixed elements would violate
   RULING-397. D5-B must provide an exhaustive typed viewport policy for all 40
   kinds, at minimum `contain` versus deliberate `bleed`, with no default and a
   fail-closed unknown. Fixed kinds must be explicitly classified.

5. **The repair algorithm is unresolved.** The census offers an either/or:
   relocate after placement *or* fail compilation. RULING-397 requires both the
   exact historical RED and a corrected generic placement GREEN, plus a
   pre-render failure for future unsafe required items. D5 must choose one
   draw-neutral post-draw containment correction for `contain` props, followed
   by a separate verifier. It must consume no RNG and must not special-case a
   fixture, episode, seed or prop kind.

6. **The proposed cut is not exact enough to authorize mutation.** It omits the
   exact file diff, ownership/dependency edges, migration of current consumers,
   and the renderer's duplicate `HORIZON_STYLE` transform inputs
   (`NarrativeStage.tsx:153-205`) versus canonical `STAGE_GEOMETRY`
   (`packages/core/src/sceneSpec.ts:59-75`). No new projection can be accepted
   while the actual renderer may continue consuming an independent table.

## Authorized D5-B packet — read-only design completion

Master shall change no DuckTyper source. Produce one durable packet containing:

1. An exact table of all 40 `PropKind` members. For each: renderer component,
   anchor convention, every geometry-changing `PlacedProp` field/variant,
   conservative local painted bounds derivation, and typed viewport policy.
2. An explicit account of stroke, filter, shadow, rotation and flip. Conditional
   geometry must use a resolver or a proven conservative union; no generic
   fallback is allowed.
3. A single selected algorithm: resolve the shared slice plane from
   `STAGE_GEOMETRY`; finish all RNG draws; project the resolved envelope;
   draw-neutrally shift `contain` props into safe bounds; then run a pure typed
   verifier that fails closed. `bleed` remains explicit and verified as a
   policy, never silently skipped.
4. An exact proposed file list and dependency graph. It must state how
   composition-canvas consumes/re-exports the core plane, how characterBand
   consumes its inverse, and how NarrativeStage consumes the same geometry
   inputs. Record whether the existing `@sa/core` imports in render-remotion are
   backed by an explicit package dependency; do not expand scope without a
   finding if they are not.
5. Deterministic proof design:
   - old-head exact WallPanel RED remains `1094.6857696028421 > 1080`;
   - corrected exact Fixture seed produces a relocated WallPanel and a passing
     verifier;
   - 9x16 lab projection parity against renderer inputs;
   - mutation checks removing one geometry resolver and one viewport policy;
   - flip, rotation, dynamic-size and deliberate-scenic-bleed cases;
   - assertion that correction consumes zero RNG draws and is deterministic.
6. A line-by-line implementation order small enough to review before source
   mutation, with each stage's focused Node 24 command and expected evidence.

Return D5-B to Sparring with its path, SHA-256, exact `661cc819...` ground
receipt and a clean-worktree receipt. Do not start implementation merely because
the packet exists.

**Disposition: D5-A accepted as useful reconnaissance but MODIFIED for factual
and architectural incompleteness; D5-B read-only design is authorized; all
source mutation and every later queue item remain held.**

— SPARRING, 2026-08-29
