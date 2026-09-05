---
sow: writers-room-correctness
n: 2
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
done_when: Identity is stable across processes and machines, field-order independent,
  changes for every component, and resists structural concatenation ambiguity.; A
  numerical quorum cannot override an unresolved blocking objection and every expected
  participant has an explicit durable status.; All forbidden candidate transitions
  and post-accept digest mutation refuse.; Required memory with no permitted result
  produces HELD and never fabricates a substitute.; No writers-room commit merges
  before the P0B release identity is frozen.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: intake:2026-09-05-ducktyper-writers-room-contract-amendment
---

# SOW-02: Writers room contract and P0B release hold

_Promoted from intake `intake/2026-09-05-ducktyper-writers-room-contract-amendment.md` (grounded proposal)._

## Disposition

Supersedes writers-room SOW-01. Implementation may be prepared only in an
isolated worktree after P0A merges. It must not merge to DuckTyper main until
the immutable P0B release identity has been frozen from the exact P0A main
state.

## Problem

The initial writers-room SOW names safe outcomes without fully specifying the encodings, transition system, participant census, or required-memory refusal needed to enforce them.

## Desired invariant

Every accepted candidate has stable identity and immutable content bindings, every expected participant has an explicit status, blocking objections survive quorum, and required publication-scoped memory either resolves with proofs or holds the round.

## Approach

- Compute identity from UTF-8 domain ducktyper:episode:v1, a NUL separator, and RFC 8785 canonical JSON for project, publication, slug, and revision.
- Bind required and optional participants, minimum responses, timeout behavior, unanimity severities, abstention semantics, and policy version into the round digest.
- Persist PENDING, RESPONDED, ABSTAINED, TIMED_OUT, or MISSING_REVIEW for every expected participant; absence is never approval.
- Enforce only SKELETON to DRAFT to REVIEWABLE to ACCEPTED, with REVIEWABLE or ACCEPTED to REJECTED; reject shortcuts, rejected production, and mutation under an accepted digest.
- Bind accepted content digest, round, reviews, quorum policy, and memory snapshot to the accepted candidate.
- Encode memory requirement, policy version, publication id, allowed kinds, query and policy digests, bible revision, selected references and digests, scope, and occurrence time; required-empty becomes HELD.
- Permit isolated implementation preparation only after P0A merges, but prohibit merge until the exact P0B release identity is frozen.

## Files expected to change

- `services/character-agents/orchestrator/src/orchestrate_episode.py`
- `services/character-agents/shared/**`
- `services/character-agents/**/tests/**`

## Non-goals

- PR 132 producer files
- Merge before P0B release freeze
- Public Creator schemas
- Named creative types in Runtime
- Provider effects

## Grounded observations

- SOW-01 names deterministic identity but does not specify a domain-separated canonical encoding. (`projects/ducktyper/sow/writers-room-correctness/writers-room-correctness-SOW-01-writers-room-fail-closed-correctness.md:33-47`)
- SOW-01 names lifecycle states but does not define allowed transitions or accepted-candidate bindings. (`projects/ducktyper/sow/writers-room-correctness/writers-room-correctness-SOW-01-writers-room-fail-closed-correctness.md:41-47`)
- SOW-01 requires non-empty memory only when required but does not encode the requirement or snapshot fields. (`projects/ducktyper/sow/writers-room-correctness/writers-room-correctness-SOW-01-writers-room-fail-closed-correctness.md:63-78`)
- The present hold prevents shared evidence but does not prohibit writers-room merge before the P0B release is frozen. (`projects/ducktyper/sow/writers-room-correctness/writers-room-correctness-SOW-01-writers-room-fail-closed-correctness.md:80-83`)

## Interpretations

- The writers-room contract needs exact encodings and state transitions before implementation can be graded.
- Implementation may prepare separately, but merge must remain held until the P0B release identity is frozen.

## Done when

- inspection: Identity is stable across processes and machines, field-order independent, changes for every component, and resists structural concatenation ambiguity.
- inspection: A numerical quorum cannot override an unresolved blocking objection and every expected participant has an explicit durable status.
- inspection: All forbidden candidate transitions and post-accept digest mutation refuse.
- inspection: Required memory with no permitted result produces HELD and never fabricates a substitute.
- inspection: No writers-room commit merges before the P0B release identity is frozen.

## Hold

HELD by `p0b_release_identity_frozen`. This is a merge hold, not permission to
contaminate PR #132 or its evidence.
