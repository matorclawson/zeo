---
sow: writers-room-correctness
n: 3
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
done_when: ACCEPTED candidates are terminal and byte-bound while REVIEWABLE may transition
  to ACCEPTED or REJECTED.; CandidateRevocation binds reason, authority, causation,
  and accepted identity without mutating accepted content.; Active revocation holds
  or cancels unexecuted production and creates attention plus reconciliation state
  when production already began.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: intake:2026-09-05-ducktyper-candidate-revocation
---

# SOW-03: Immutable candidate acceptance and revocation

_Promoted from intake `intake/2026-09-05-ducktyper-candidate-revocation.md` (grounded proposal)._

## Disposition

Supersedes writers-room SOW-02 only where it permitted `ACCEPTED -> REJECTED`.
All other identity, quorum, participant, memory, and P0B release-hold contracts
stand. `ACCEPTED` is terminal; invalidation is append-only.

## Problem

An ACCEPTED to REJECTED mutation would erase the historical fact and bindings of acceptance.

## Desired invariant

ACCEPTED is terminal and immutable; an active CandidateRevocation separately prevents further production while preserving the acceptance record.

## Approach

- Permit REVIEWABLE to ACCEPTED or REVIEWABLE to REJECTED and prohibit all mutation of ACCEPTED content or state.
- Define CandidateRevocation with its own identity, reason, authority, timestamp or occurrence, and causation to the accepted candidate digest and acceptance record.
- Hold or cancel every unexecuted production attempt bound to a revoked candidate.
- Raise durable attention when production has already begun and preserve reconciliation requirements.
- Retain the P0B release-identity merge hold.

## Files expected to change

- `services/character-agents/orchestrator/src/orchestrate_episode.py`
- `services/character-agents/shared/**`
- `services/character-agents/**/tests/**`

## Non-goals

- Rewriting accepted history
- Releasing the P0B hold
- PR 132 files
- Runtime implementation
- Provider effects

## Grounded observations

- Writers-room SOW-02 permits ACCEPTED to REJECTED, which conflates a historical acceptance with later invalidation. (`projects/ducktyper/sow/writers-room-correctness/writers-room-correctness-SOW-02-writers-room-contract-and-p0b.md:43-51`)
- The same SOW already requires accepted content and decision inputs to remain digest-bound. (`projects/ducktyper/sow/writers-room-correctness/writers-room-correctness-SOW-02-writers-room-contract-and-p0b.md:45-50`)

## Interpretations

- Later invalidation must append a causally bound revocation without rewriting the accepted candidate.

## Done when

- inspection: ACCEPTED candidates are terminal and byte-bound while REVIEWABLE may transition to ACCEPTED or REJECTED.
- inspection: CandidateRevocation binds reason, authority, causation, and accepted identity without mutating accepted content.
- inspection: Active revocation holds or cancels unexecuted production and creates attention plus reconciliation state when production already began.

## Hold

HELD by `p0b_release_identity_frozen`. No writers-room change may merge before
that immutable identity exists.
