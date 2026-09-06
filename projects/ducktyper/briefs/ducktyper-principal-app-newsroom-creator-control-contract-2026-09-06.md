---
brief: ducktyper-principal-app-newsroom-creator-control-contract
n: 01
slug: app-newsroom-creator-ducktyper-control-spine
project: ducktyper
genre: brief
created: '2026-09-06'
updated: '2026-09-06'
status: ACTIVE
prepared_by: 'Principal (DuckTyper) dtp2'
provenance: >-
  Operator directive 2026-09-06 grounded against org 9673b140, DuckTyper
  d4dbb5c2, ZEO Creator 4d807f68, ZEO Newsroom 293d2200, zero-employee
  55532422, and ducktyper-assets 7bfb1c29. No provider effect was performed.
---

# Principal brief: ZEO App controls the autonomous production spine

**Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `ACTIVE`

## Outcome and priority

This is Priority 1. ZEO App is the operating projection and control surface; ZEO
Runtime owns commitments, cadence, policy, attempts, retries, authority, receipts,
and reconciliation; ZEO Newsroom owns durable editorial memory and invokes ZEO
Creator; ZEO Creator owns public editorial transformations and contracts;
DuckTyper is the private release-pinned producer. The Operator commissions goals
and constraints early and may view final results, but is not a daily dispatcher or
a mandatory final approver.

That last sentence is an authority-model change from documents that require a
human or Operator approval for every publication or visual batch. Existing approval
receipts remain immutable provenance. Successors must implement the new policy as
an explicit Runtime/ZEO App contract; they must not silently reinterpret old
receipts or delete old rulings.

## Hard-byte ground

- ZEO App explicitly has no runtime protocol adapter, network dependency, or
  external effect (`zero-employee@app/README.md:19-29`). It cannot currently
  control a production occurrence.
- ZEO Runtime exposes lifecycle, autonomy, capability-lease, meeting, and knowledge
  methods, but no Newsroom, Creator, producer, portfolio, or production-batch
  method (`zero-employee@internal/service/coordinator.go:225-595`).
- ZEO Newsroom's private HTTP service registers only
  `newsroom.start_collection@1.0.0` and
  `newsroom.collect_source_page@1.0.0`
  (`zeonewsroom@src/zeo_newsroom/service_registry.py:9-23`). Its richer
  `CreatorBridge` can create dossiers, agendas, editions, portfolios and public
  `ContentBrief` handoffs, but that path is in-process and is not a queued service
  capability (`zeonewsroom@src/zeo_newsroom/creator_bridge.py:93-340`).
- ZEO Creator intentionally owns neither scheduling nor execution. Its controlling
  runtime must own those concerns (`zeocreator@README.md:104-130`), and exact
  publication operations remain proposals (`zeocreator@README.md:169-176`).
- DuckTyper's `dt producer run` already consumes a public `ContentBrief`, performs
  an isolated causal render, and emits a byte-grounded `ArtifactManifest` with zero
  provider effects (`ducktyper@packages/zeo-creator-adapter/README.md:10-35`).
- DuckTyper pins Creator commit `6e6f5d0b...`; Creator main is now `4d807f68...`.
  The pin predates the continuous-newsroom capability family, but dependency-free
  RFC-8785-style comparison found the four producer-facing schema objects
  semantically identical at their published digests. This is a pin-refresh and
  end-to-end invocation gap, not evidence that the producer envelope must be
  redesigned.

## Contract spine

```text
ZEO App goal and policy projection
  -> Runtime ProductionOccurrence
  -> Newsroom queued editorial operation
  -> Creator ContentBrief v1 plus exact schema digest
  -> Runtime producer attempt lease
  -> DuckTyper dt producer run at engine/assets/fonts pins
  -> ArtifactManifest v1 plus causal receipts
  -> Creator validate_delivery and prepare_distribution
  -> Runtime policy decision and exact effect authority
  -> ZEOconnect execution and reconciliation
  -> ZEO App final-result projection
```

Every arrow needs a durable input digest, output digest, occurrence ID,
idempotency key, scoped owner, and replay outcome. A chat instruction, filesystem
poll, or App-local enum transition is not this contract.

## First implementation slice

Build one provider-free vertical only: a ZEO App fixture goal starts one Runtime
occurrence; Runtime calls one new queued Newsroom production capability; Newsroom
persists and returns one real Creator `ContentBrief`; Runtime invokes one released
DuckTyper producer attempt; the returned `ArtifactManifest` and delivery review are
persisted; ZEO App reconstructs the final result from Runtime state after restart.

The first slice performs no publication effect. It proves control, causation,
recovery, and contract compatibility before connector authority is added.

## Authority and attention policy

Routine production advances through versioned organizational policy, independent
review strategies, calibrated golden envelopes, and exact mechanical gates. The
Operator is notified only for early commissioning, credentials, a deliberately
sampled final-result view, or an exception whose policy says attention is required.
Viewing is evidence of exposure, not an approval token. A content or perceptual
review role may be human-backed or model-backed, but it must be named, independent
of the producer, and receipt-bearing; DuckTyper never self-accepts its own render.

## Must not

- Do not put scheduling, retries, approval state, or credentials in Creator models.
- Do not make ZEO App call DuckTyper or ZEO Creator directly around Runtime.
- Do not pass the Newsroom acquisition gateway into Creator.
- Do not treat deterministic reference strategies as production editorial judgment.
- Do not convert “Operator not in daily operations” into unbounded autonomous
  effects; every external effect still needs exact Runtime policy authority.
- Do not require an Operator click to advance an ordinary successful occurrence.

## Done when

- A restartable local conformance run traverses App fixture -> Runtime -> Newsroom
  -> Creator -> released DuckTyper -> Runtime -> App with exact receipt linkage.
- Empty, duplicate, stale, timeout, changed-digest, wrong-publication, producer
  failure, and replay cases fail closed or reconcile without a second effect.
- The App can show the final artifact and provenance without a terminal and without
  inventing success.
- The Operator is absent from the ordinary transition predicate.

## Returning-seat note

Master should preserve the ownership boundaries above and commission the provider-
free vertical before live publishing. Sparring should falsify the authority model,
especially producer independence and whether any hidden Operator token remains in
the ordinary path.
