# Durable workflow controller

The controller inventories every open PR in configured repositories, including
PRs absent from the council register. It never writes that register or grants
approval. An inventory records observed work, not permission to merge.

## Start read-only

Copy `examples/workflow.json` and replace every site-specific path, repository
ID and role identity. Use a private, owned state directory with secure ancestors.
The workflow config is separate from the existing merger and rescue configs.

```sh
zeomerger workflow-inventory --config /private/workflow.json --json
zeomerger workflow-status --config /private/workflow.json --json
zeomerger workflow-tick --config /private/workflow.json --json
```

With `live: false`, ticks inventory and plan; they do not submit workers, publish
PRs or merge. Inventory fetches remote data and writes local state. Status reads
local state. Inventory failures do not erase previously observed work. Two full
paginated scans must agree; a disappearing PR is individually inspected before
being marked closed or merged. Numeric repository IDs prevent alias duplication.

Configure rescue report paths to include uncovered rescued work. Each tick
refetches using the report's original rescue config and stores a fresh immutable
audit. Covered branches never enter the merge path simply because they are covered.

## Enable and schedule

Before `live: true`, provision the read helper, separate preparation helper,
worker adapter and pinned worker public key. Set `merger_config` to the existing
merger config; its own live flag must also permit merging. Preparation identity
must be an approved role App, distinct from both approver and merger. Repository
IDs and register paths must agree across configs.

Run one `workflow-tick` periodically using your existing scheduler (for example,
every minute). The process takes an exclusive state lock, advances at most
`max_actions` items, persists state and exits. Overlapping ticks fail with BUSY.
The command has a 20-minute overall timeout; worker execution is asynchronous.
No resident harness or chat session is required. Do not run multiple independent
state directories for the same repository lane.

Work advances through discovered, prepared, testing, tested, awaiting_council,
merge_pending and merged. Blockers carry a next action. Exact source head or
base changes invalidate evidence, advance the generation and queue cancellation
of the previous job. Fair ordering by last attempt prevents an old blocked item
from monopolizing the budget. Gate failures require new inputs; transient failures
use `retry_seconds`. Expired passed evidence requires a fresh gate.

For ordinary PRs the tested integration commit is local; the PR's source head
is unchanged. Rescue work gets a new attributed review commit, a leased review
branch push and an ordinary PR. Published PRs preserve text outside zeomerger's
managed evidence block. The controller recognizes its own rescue PRs and avoids
scheduling them again as independent work.

Council approval still names the exact PR head. The existing merger performs
all approval, provenance, veto, register and GitHub checks. A new final fence
also checks signed worker evidence against the current head, base and repository.
A filtered controller pass does not overwrite the full merge observation.

## Uncertainty and notices

Every remote effect has a persisted intent before execution. A lost push or PR
creation reply is inspected, never blindly replayed. Use the operation ID in
status output:

```sh
zeomerger workflow-inspect --config /private/workflow.json --operation ID --json
zeomerger workflow-ack --config /private/workflow.json --notice ID --json
```

An absent PR after an uncertain creation is not proof the POST never happened.
Such an operation stays blocked for investigation. Never delete state to force a
retry. Acknowledging a notice does not approve work or clear its blocker. Outbox
notices deduplicate stable blockers and resolve when the blocker changes. They
are local records for zeoapp/zeoagenda integration; this release sends no messages.

State is atomic, fsynced, checksummed JSON with revisions and strict parsing.
Keep its private directory and prepared bundles across restarts. The checksum
finds corruption; it is not protection against the account owning the state.

## Operational limits

The supplied source contains no deployable Pomar API client. This release
provides the strict executable adapter contract and in-VM executor described in
`worker-adapter.md`; the deployment adapter and real VM qualification remain
required. No live GitHub or Pomar effects were exercised during council testing.
GitHub reads and writes are not a distributed transaction: the existing GitHub
branch protections remain necessary. PR body updates preserve the most recently
read human text but cannot guarantee preservation of a simultaneous human PATCH.
Evidence expires; choose cadence and resource budgets with that retesting cost
in mind. Full pairwise branch output is still quadratic in branch count even
though ancestry subprocess work is cached.
