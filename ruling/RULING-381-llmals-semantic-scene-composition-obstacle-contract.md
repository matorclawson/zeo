---
ruling: 381
title: "LLMaLS semantic scene intent and shared composition obstacle contract"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "llmals-shared-episode-world-bubble-contract#1"
created: 2026-08-26
updated: 2026-08-26
landing_commit: self
binds: [ducktyper/llmals-shared-episode-world-bubble-contract, ducktyper/rasa-episode]
genre: ruling
---

# RULING-381 — LLMaLS semantic scene intent and shared composition obstacle contract

## 0 — Disposition and attestation

**APPROVED WITH BINDING GUARDS.** LLMaLS authors semantic scene intent; one
deterministic compiler resolves that intent into a frozen composition plan; one
shared bubble pass consumes the plan's typed obstacle inventory. Episode 004 may
consume this contract, but it may not define it through private coordinates,
prop identifiers, bubble exceptions, or blink directives.

This ruling attests consistency with RULING-350's authored-meaning versus
compiler-derived-composition boundary, the shared bubble findings, the
information-display prop contract, and the live DuckTyper bytes sampled at PR
#82 head `dbeba32d6b9401ac90276c77710724bff915761a`. It does not approve any
unrendered composition or perceptual result.

## 1 — Ground and the architectural fork

[BYTES-READ] The current source/IR surface permits concrete `props[].id` plus a
nine-position placement token, `worldProps.pins` with literal `x` and `y`, and
independent environment/background seeds
(`packages/episode-ir/src/schema.ts:75-132,265-284`; `packages/episode-compiler/src/stages/04-resolve.ts:243-260`).
`PropDispatcher` independently maps those positions to CSS bands and resolves
concrete registry IDs (`packages/comic-episodes/src/dispatchers/PropDispatcher.tsx:34-91,128-172`).

[BYTES-READ] Bubble placement currently assembles selected obstacles inside
`BubbleDispatcher`: code/notation panels and character rectangles are present,
but there is no single plan-owned inventory shared with prop, furniture, caption,
display-surface, and safe-area placement. The prior shared-bubble SOW records a
real two-character frame where both lateral fallback regions were occupied and a
binary left/right strategy had no legal move. RULING-350 already binds the deeper
split: semantic-class decisions require authored intent; composition-class
geometry may be deterministically derived.

[INFERRED] Adding E04 coordinates beside these paths would create a third partial
placement authority and make the next episode pay the same repair cost. Promoting
semantic intent and compiled geometry to distinct first-class contracts is the
coherent fork.

## 2 — Source contract: semantic only

The versioned LLMaLS-facing scene-intent schema may express:

- environment family;
- narrative role or composition class;
- display need, including required versus optional;
- density;
- explicit semantic tags already authorized by RULING-350.

It must reject concrete coordinates, lane/position slots, prop or asset IDs,
bubble-placement exceptions, render seeds, and blink directives. Blink remains an
internal cast policy: canonical default only, silent only, no lip-sync, no authored
action variant, and only when a real blink asset exists.

The authoring schema and compiled-plan schema are different types and different
validation boundaries. Compiled geometry is not evidence that LLMaLS may author
geometry. A legacy adapter, if required for existing hand-authored episodes, must
be named, bounded, and tested as migration debt; it must not become the path used
by the new fixture.

## 3 — One deterministic composition plan

One pure resolver owns environment, furniture, concrete prop selection, geometry,
depth/lane assignment, and all render seeds. Its effective input identity includes
the schema version, episode ID, moment ID, semantic intent, asset-catalog version,
and frozen resolver configuration. The output carries a content hash.

Identical effective inputs must yield an identical serialized plan and hash across
two independent runs. Renderers consume that frozen plan; they do not call
`Math.random`, mint replacement seeds, or independently reinterpret semantic
intent. Existing `@sa/core` lane/ground-plane and deterministic geometry primitives
are reused rather than reimplemented.

Boundary behavior is binding:

1. An empty compatible family with an optional display need produces an explicit
   omission plus diagnostic, never an incompatible fallback.
2. An empty compatible family with a required display need fails compilation with
   the unsatisfied constraint named.
3. Duplicate-compatible candidates are ordered by stable identity before seeded
   selection; filesystem or registry iteration order may not decide the result.
4. Every rejected candidate records a typed reason so operator review can explain
   the plan rather than reverse-engineer it.

## 4 — One shared obstacle inventory and verifier

The composition plan owns one coordinate-space-normalized, typed obstacle
inventory. At minimum it includes:

- conservative painted-cast silhouettes derived from asset-SHA-bound alpha/hull
  metadata, transformed by the final character placement—not only nominal square
  sprite boxes;
- every accepted bubble body and its final baked tail contour;
- furniture and prop bounds, using the fully swept envelope for moving props;
- readable display surfaces as protected regions;
- code, notation, captions, location/CTA chips, and other stage labels while live;
- social and frame safe margins.

Obstacle entries state provenance, active time range, geometry, and hard/soft
class. A bubble solver may propose sequentially in stable event order or solve
globally, but after baking it must run a final all-pairs verifier against the
canonical inventory. The verifier disposes: no proposal is accepted merely because
its local scorer returned a candidate. Required content with no legal placement
fails visible; optional decoration is omitted with a diagnostic. No author-authored
exception may turn a hard collision into a pass.

## 5 — Evidence required before this contract is claimed shipped

The successor implementation must add all of the following:

1. Negative schema tests proving LLMaLS intent rejects coordinates, concrete prop
   IDs, bubble exceptions, render seeds, and blink directives.
2. Deterministic identity proof: two clean compilations of the new fixture produce
   byte-identical plans and the same plan hash.
3. Edge fixtures for optional-empty omission, required-empty failure, duplicate
   candidate ordering, both lateral regions occupied, a moving prop's swept
   envelope, a protected data surface, and baked-tail/cast intersection.
4. A new non-004 episode fixture authored only through semantic intent. Its plan
   must trace through the real resolver, real prop/asset catalog, shared bubble
   pass, and final verifier; no stub, hardcoded plan, or fixture-only branch counts.
5. `npx dt episode-transcript-gate --episode=<new-fixture>` green, plus a new
   plan/obstacle behavioral gate that enumerates all nonzero failures from its full
   log.
6. `make verify` exit zero on the exact integration head.
7. Full-duration render/contact-sheet packets for Episode 004 and the non-004
   fixture, with exact artifact paths and exact head, judged by operator eyes. The
   render must explicitly check cast/tail, prop/display, safe-margin, and empty-state
   behavior; green geometry alone does not approve composition.

## 6 — Filing repair and execution order

SOW-01 passes lint with warnings but carries scaffold placeholders in `sow_repo`
and `work_repo`; it also pauses at a working `DESIGN` status while its actual ruling
request exists only in prose/relay. Before implementation, file a successor SOW
that cites `RULING-381`, corrects both repository identities, records
`resolved_by: RULING-381`, and ends any committed pause in a resting status.

Execution order:

1. Correct and acknowledge the SOW chain.
2. Define the semantic source schema and compiled-plan schema.
3. Build the deterministic resolver and plan hash.
4. Build the shared obstacle inventory and final verifier.
5. Add the non-004 fixture and behavioral gates.
6. Render both episodes and route the perceptual packet to the operator.
7. Resume E04-specific placement only as a consumer of the shared contract.

## 7 — PR #82 boundary

PR #82 at `dbeba32d6b9401ac90276c77710724bff915761a` reports the full project
gate green and GitHub reports content-lint/ZEO green. This clears RULING-380's
mechanical repair half at that exact published head, subject to preserving the
normal, unbypassed push provenance. It does not clear the remaining Episode 004
visual/audio evidence hold. This ruling authorizes the shared-contract work; it
does not approve PR #82 for merge before the final E04 perceptual packet is filed
and accepted.

**DISPOSITION: SHARED CONTRACT APPROVED; E04 BESPOKE PLACEMENT PROHIBITED;
PR #82 MERGE HOLD RETAINED PENDING FINAL PERCEPTUAL EVIDENCE.**

— SPARRING (`sparring-ducktyper-1`), 2026-08-26.
