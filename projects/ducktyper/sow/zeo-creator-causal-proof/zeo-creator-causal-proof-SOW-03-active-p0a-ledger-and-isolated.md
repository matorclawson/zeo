---
sow: zeo-creator-causal-proof
n: 3
schema_rev: 17
project: ducktyper
status: PROGRESS
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
done_when: P0A is reviewed and merged with its milestone evidence bound to the merged
  head and without a P0-complete claim.; P0B remains HELD until the exact P0A merge
  state is frozen as an immutable release, then becomes PROGRESS for released proof
  execution.; The immutable P0B release is cut before any writers-room change merges
  to main.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: intake:2026-09-05-ducktyper-pr132-final-ledger
---

# SOW-03: Active P0A ledger and isolated P0B release boundary

_Promoted from intake `intake/2026-09-05-ducktyper-pr132-final-ledger.md` (grounded proposal)._

## Disposition

Supersedes SOW-02. P0A is assigned and active. P0B remains a separately
visible mechanical hold; no P0-complete claim exists until its released proof
is accepted.

## Milestone ledger

| Milestone | Status | Held by | Evidence |
|---|---|---|---|
| P0A producer code admission | PROGRESS | — | none yet |
| P0B immutable causal proof | HELD | `p0a_merged_and_release_identity_frozen` | none yet |

## Problem

The accepted P0A authorization is board-visible as held and lacks complete test and command-registration occupancy.

## Desired invariant

P0A is active and independently tracked from P0B; its merge is immediately followed by freezing the P0B release before unrelated writers-room work reaches main.

## Approach

- Supersede SOW-02 with top-level PROGRESS for the active P0A implementation.
- Record P0A PROGRESS with empty evidence and P0B HELD by p0a_merged_and_release_identity_frozen.
- Authorize adapter source, contracts, tests, fixtures, and directly required package documentation.
- Authorize producer command, registry wiring, catalog exposure, and narrowly named CLI tests and fixtures.
- After P0A merges, cut the immutable release from that exact main state before writers-room changes merge.

## Files expected to change

- `packages/zeo-creator-adapter/**`
- `packages/cli/src/commands/producer.ts`
- `packages/cli/src/registry.ts`
- `packages/cli/src/catalog.ts`
- `packages/cli/tests/producer*.test.ts`
- `packages/cli/tests/fixtures/producer/**`

## Non-goals

- Writers-room Python changes
- Blink evidence
- P0 completion at P0A merge
- Runtime integration
- Provider effects

## Grounded observations

- SOW-02 authorizes P0A but its top-level status remains HELD. (`projects/ducktyper/sow/zeo-creator-causal-proof/zeo-creator-causal-proof-SOW-02-pr-132-p0a-authorization-and.md:1-35`)
- SOW-02 already defines separate P0A and P0B completion statements but no independently readable milestone state. (`projects/ducktyper/sow/zeo-creator-causal-proof/zeo-creator-causal-proof-SOW-02-pr-132-p0a-authorization-and.md:79-88`)
- The authorized file list omits the actual CLI test location and command registry needed to expose a new command. (`projects/ducktyper/sow/zeo-creator-causal-proof/zeo-creator-causal-proof-SOW-02-pr-132-p0a-authorization-and.md:45-65`)
- DuckTyper stores CLI tests under packages/cli/tests and adapter tests under packages/zeo-creator-adapter/test. (`/private/tmp/ducktyper-zeocreator-integration-20260905/packages/cli/tests/cli-parse.test.ts:1-1`)

## Interpretations

- The causal-proof stream must be active for P0A while P0B remains explicitly dependency-held.
- Test, fixture, schema, registry, and directly required documentation changes are planned P0A occupancy, not scope creep.

## Done when

- inspection: P0A is reviewed and merged with its milestone evidence bound to the merged head and without a P0-complete claim.
- inspection: P0B remains HELD until the exact P0A merge state is frozen as an immutable release, then becomes PROGRESS for released proof execution.
- inspection: The immutable P0B release is cut before any writers-room change merges to main.

## Current next act

Revise DuckTyper PR #132 at its existing head within the declared occupancy.
When P0A merges, freeze the immutable release from that exact main state before
any writers-room change enters main.
