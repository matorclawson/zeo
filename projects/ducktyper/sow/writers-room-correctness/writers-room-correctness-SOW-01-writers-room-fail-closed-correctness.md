---
sow: writers-room-correctness
n: 1
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
done_when: Repeated runs produce the same namespaced episode identity for the same
  project, publication, slug, and revision.; A missing required response produces
  a durable HELD or MISSING_REVIEW record and convergence refuses unless an explicit
  bound quorum policy permits progress.; SKELETON or DRAFT candidates cannot enter
  comparison or production, while only ACCEPTED candidates can become production inputs.;
  Curated memory is non-empty when required, digest-bound, publication-scoped, and
  cross-publication leakage tests refuse.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: intake:2026-09-05-ducktyper-writers-room-correctness
---

# SOW-01: Writers room fail-closed correctness

_Promoted from intake `intake/2026-09-05-ducktyper-writers-room-correctness.md` (grounded proposal)._

## Disposition

Authorized as an independent DuckTyper packet. It must not change PR #132 or
contribute artifacts or attestations to the causal-producer proof.

## Problem

The current writers room can assign unstable identities, erase missing participants, advance placeholder content, and claim memory while providing none.

## Desired invariant

Only deterministic, publication-scoped, explicitly quorate, fully reviewed ACCEPTED candidates can become DuckTyper production inputs.

## Approach

- Replace Python hash identity with a namespaced SHA-256 over project, publication, slug, and revision.
- Persist every required participant and convert timeout into HELD or MISSING_REVIEW.
- Bind explicit quorum and severity-unanimity policy into each round.
- Enforce SKELETON, DRAFT, REVIEWABLE, ACCEPTED, and REJECTED candidate states.
- Retrieve participant-bible, objection, precedent, and publication-scoped memory with digest-bound references and cross-publication refusal tests.

## Files expected to change

- `services/character-agents/orchestrator/src/orchestrate_episode.py`
- `services/character-agents/shared/**`
- `services/character-agents/**/tests/**`

## Non-goals

- PR 132 producer boundary
- Public ZEO Creator contracts
- Named DuckTyper creative types in ZEO Runtime
- Provider effects
- Blink animation

## Grounded observations

- The writers-room identity uses process-randomized Python hash semantics and must become a namespaced SHA-256 identity. (`projects/ducktyper/briefs/ducktyper-principal-zeo-creator-causal-producer-proof-2026-09-05.md:302-314`)
- Timeout, quorum, and lifecycle behavior are not fail closed in the current service. (`projects/ducktyper/briefs/ducktyper-principal-zeo-creator-causal-producer-proof-2026-09-05.md:312-320`)
- Private curated memory must be publication-scoped and Runtime must carry only opaque references and digests. (`projects/ducktyper/briefs/ducktyper-principal-zeo-creator-causal-producer-proof-2026-09-05.md:321-329`)

## Interpretations

- These failures form one private creative-state safety packet and must not expand the TypeScript producer proof boundary.

## Done when

- inspection: Repeated runs produce the same namespaced episode identity for the same project, publication, slug, and revision.
- inspection: A missing required response produces a durable HELD or MISSING_REVIEW record and convergence refuses unless an explicit bound quorum policy permits progress.
- inspection: SKELETON or DRAFT candidates cannot enter comparison or production, while only ACCEPTED candidates can become production inputs.
- inspection: Curated memory is non-empty when required, digest-bound, publication-scoped, and cross-publication leakage tests refuse.

## Hold

HELD behind the currently active P0A producer-boundary implementation so the
two independent proof surfaces do not share a diff or review claim.
