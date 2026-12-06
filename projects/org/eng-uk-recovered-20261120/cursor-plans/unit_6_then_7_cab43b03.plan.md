---
name: Unit 6 then 7
overview: "Close remaining Unit 6 identity/expiry gaps against the live filesystem registry and relay, then implement Unit 7 as a typed ZEO handshake: extend the Unit 1 request/receipt contracts to the spec §8 fields and drive the existing GovernedExecutionEngine plus CLI through those fields."
todos:
  - id: unit6-registry-fields
    content: Add immutable seat binding fields (session, provider session, capability ref) and two-instance / identity tests
    status: completed
  - id: unit6-relay-wire
    content: Add conversation/reply/ack/artifact/expiry relay fields; dead-letter expiry; keep RuntimeAddress and restart recovery
    status: completed
  - id: unit6-truth
    content: Sync Unit 6 docs, API counts, changelog; make verify green before Unit 7 contract edits
    status: completed
  - id: unit7-contracts
    content: Extend GovernedExecutionRequest and ExecutionReceipt with spec §8 typed fields, schemas, byte-stable fixtures
    status: completed
  - id: unit7-engine
    content: Drive admission, verification, delivery, and finalized refuse/failure receipts from typed fields
    status: completed
  - id: unit7-cli-tests
    content: Spec CLI names plus aliases; execution tests for success and each terminal class; Unit 7 docs
    status: completed
isProject: false
---

# Unit 6 land, then Unit 7 handshake

This is a work-repo implementation plan. It does not file a corpus SOW. Reality: Units 0–5 are in-tree; [docs/v0.3-unit6-registry-relay.md](docs/v0.3-unit6-registry-relay.md) already describes the current `SeatRegistry` / `DurableRelay`; [src/sovereign_agent/execution/engine.py](src/sovereign_agent/execution/engine.py) already composes them. Unit 6 is **not done** against spec §7.1–7.2. Unit 7 exists as an engine plus `sovereign-agent governed …` CLI, but it still reads nested `governance` FrozenDicts and has **no** `tests/execution/` suite.

Do not import Zero Employee internals. Do not add Sandcastle. Do not merge to `main` from an agent session.

```mermaid
flowchart LR
  ZEO[GovernedExecutionRequest]
  Admit[Admission]
  Seat[SeatRegistry]
  WT[RepositoryManager]
  Prov[AgentProvider]
  Work[WorkerBackend]
  Rec[ExecutionReceipt]
  Relay[DurableRelay]
  ZEO --> Admit
  Admit --> Seat
  Admit --> WT
  Admit --> Prov
  Admit --> Work
  Prov --> Rec
  WT --> Rec
  Rec --> Relay
```

## Phase A — finish Unit 6

**Goal:** registration and relay match spec “done when” without turning the relay into a network broker.

### Seat registry ([src/sovereign_agent/registry/models.py](src/sovereign_agent/registry/models.py), [manager.py](src/sovereign_agent/registry/manager.py))

Add **immutable identity fields** (included in `_identity()`, rejected on conflict):

- `sovereign_session_id: SovereignSessionId | None`
- `provider_session_id: ProviderSessionId | None`
- `capability_manifest_ref: str | None` (artifact reference only; never embed a manifest or secrets)

Heartbeat continues to mutate only `lifecycle`, `status`, `heartbeat_at`, `updated_at`. Do **not** treat `provider_session_id` as `instance_id` or as `RuntimeAddress`.

Keep `local://<seat-instance-id>` addressing. Two instances with the same `seat_id` remain separately addressable (add an explicit test; it is missing today).

Optional `runtime_status` may stay derived (`is_live` / stale inspection) rather than a second source of truth.

### Relay envelopes ([src/sovereign_agent/relay/models.py](src/sovereign_agent/relay/models.py), [manager.py](src/sovereign_agent/relay/manager.py))

Keep `RuntimeAddress` as the durable address. Add typed wire fields that match spec §7.2 without dropping existing claim/ack/nack/quarantine:

- `conversation_id` (today’s `correlation_id` becomes this name; accept old key on `from_dict` once)
- `reply_to` (today’s `causation_id`)
- `requires_ack: bool` (default true)
- `artifact_refs: tuple[str, ...]` (references only; no payload copying)
- `expires_at: datetime | None` — expired pending/recovered messages go to dead letter with retained `last_error`

`from_instance` / `to_instance` stay derived from addresses (`local://sparring-solweb-01` → instance id). Body stays in `payload` (e.g. `payload.body`) so canonical bytes remain stable for idempotent enqueue.

### Tests and truth

Extend [tests/relay/test_registry_relay.py](tests/relay/test_registry_relay.py):

- two instances, one `seat_id`, distinct addresses
- provider session id cannot be used as organizational identity
- restart reconstructs registrations and queues (already present; keep)
- duplicate enqueue idempotent; conflicting reuse still `DuplicateMessageConflict`
- expiry → dead letter with failure ground
- `artifact_refs` round-trip; queue records do not grow with artifact bytes

Update counts and lists in [docs/API.md](docs/API.md), [CHANGELOG.md](CHANGELOG.md), [Makefile](Makefile) test-count comments, [scripts/preflight.py](scripts/preflight.py) / [scripts/verify_setup.py](scripts/verify_setup.py) if they hard-code `__all__` length. Add any new public names to `__all__` only if they are already exported via registry/relay packages.

**Unit 6 done when:** `make verify` (or the repo’s supported local gate) is green on this phase; docs match shipped symbols; CLI for register/send/receive is **deferred to Unit 7**.

## Phase B — extend wire contracts (Unit 7 prerequisite)

Unreleased v0.3 contracts have no stability promise. Extend typed dataclasses; keep `unknown_fields` and `additionalProperties: true` in bundled JSON Schema.

### [src/sovereign_agent/contracts/execution.py](src/sovereign_agent/contracts/execution.py)

Keep existing ids (`execution_id`, `seat_instance_id`, `sovereign_session_id`, `invocation_id`, `repository_id`, `capability_manifest`). Add spec §8.1 as **first-class fields**, not nested FrozenDicts:

- `conversation_id: str`
- `seat_type: SeatId` (organizational role name; not authority)
- `requested_by: str`
- `authority_refs: tuple[str, ...]`
- `work_artifact_refs: tuple[str, ...]`
- `base_ref: str`
- `branch: str`
- `constraints: ExecutionConstraints` (typed: `trunk_mutation`, `self_merge`, `sandbox_minimum`, `network`, `max_invocations`, `idle_timeout_seconds`, plus existing engine knobs that already live in `governance.constraints`)
- `required_evidence: tuple[str, ...]`
- `acceptance_commands: tuple[str, ...]`
- `predecessor_execution_id: ExecutionId | None`

Keep `operation` + `input` as the provider task surface (ZEO does not send prompts as doctrine). `governance` FrozenDict remains only as a compatibility bag for unknown nested keys during one round-trip; admission must not *require* `governance.authority` once `authority_refs` exists.

Impossible combinations fail in `__post_init__` (e.g. `trunk_mutation` allowed while `sandbox_minimum` is filesystem-isolated for governed mutation; empty `authority_refs`; `branch` that is protected trunk). Unknown capability evidence levels still round-trip unchanged.

### [src/sovereign_agent/contracts/receipts.py](src/sovereign_agent/contracts/receipts.py)

Keep one-shot `finalize()` / `evidence_sha256` / `supersede()`. Add:

- identity block: `seat_type`, `seat_instance`, `sovereign_session`, `provider`, `provider_session`, `worker_backend`, `capability_manifest_ref`
- `predecessor_execution_id`
- `termination` aligned with [TerminalReason](src/sovereign_agent/orchestrator/lifecycle.py) plus `completed`, `refused`, `idle-timeout` (map `succeeded` → `completed`; admission failure → `refused`)
- independent predicate flags: `completion_signal_seen`, `structured_result_valid`, `technical_verification_valid`, `dataflow_integrity_valid` — **no ZEO conformance/acceptance flag**
- `repository` evidence object (remote, branch, base_commit, commits with `remote_contains`)
- `verification: tuple[{command, exit_code}, ...]`
- `usage` with `source`
- `artifact_refs`, `warnings`
- `bare_mode_visible` / worker name so `none`/`bare` is labeled on every receipt

`ReceiptStatus` can remain as a coarse projection of `termination` for existing helpers. Finalized receipts stay immutable; corrections still create a superseding receipt.

Update [src/sovereign_agent/contracts/schemas/*.json](src/sovereign_agent/contracts/schemas/) and [tests/contracts/test_contracts.py](tests/contracts/test_contracts.py) so round-trips are byte-stable on canonical JSON.

## Phase C — Unit 7 engine and CLI

Rewrite admission and finalization in [src/sovereign_agent/execution/engine.py](src/sovereign_agent/execution/engine.py) to consume the typed fields. Preserve existing durability: execution lock, journal, resume identity, refuse to replay ambiguous `provider_invoking` / `delivering`.

Admission (fail closed, no invocation):

- request shape and constraint legality
- seat instance registered and addressable; session binding matches `sovereign_session_id` when the registry record has one
- provider/worker pair can meet `sandbox_minimum` / network at `EvidenceLevel.ENFORCED` when requested; Docker stays unavailable
- repository preconditions via [RepositoryManager](src/sovereign_agent/repository/manager.py); governed trunk mutation and self-merge refused
- lock ownership from Unit 5 leases

Lifecycle: keep Unit 3 `ExecutionLifecycle` internally; expose spec nonterminal/terminal names on `ExecutionStatus` / receipts (`requested` → `admitted` → `preparing` → … → verifying-delivery). Every phase including **admission refuse** writes a **finalized** terminal receipt (`termination=refused`), fixing today’s rejection-only JSON file.

Execution path:

- Native / Codex / Claude providers already in [src/sovereign_agent/providers/](src/sovereign_agent/providers/); CLI must configure `NativeProvider` and `OSIsolatedWorker`, not only Codex/Claude + bare/subprocess/docker
- `acceptance_commands` run as technical verification (argv, no shell); record exit codes on the receipt
- `required_evidence` gates labeling: local SHA is produced; `remote_containment` required before delivery is claimed
- dataflow/business predicates stay distinguishable from technical verification; never set a ZEO acceptance bit
- retry = new `execution_id` + `predecessor_execution_id`

CLI: implement spec names on the existing Typer app in [src/sovereign_agent/cli/__init__.py](src/sovereign_agent/cli/__init__.py) / [execution/cli.py](src/sovereign_agent/execution/cli.py):

- `sovereign-agent seat register …`
- `sovereign-agent execute --request <file>`
- `sovereign-agent execution status <exec_…>`
- `sovereign-agent receipt show <exec_…>`
- `sovereign-agent relay send|receive …`

Keep `governed run|status|receipt` as aliases so any in-tree scripts do not silently break.

## Phase D — tests, docs, gate

Add [tests/execution/](tests/execution/) (deterministic; fake provider/backend; temp git repos):

- happy path: request → locked non-trunk worktree → provider inside requested worker → verification commands → optional delivery with remote containment → immutable receipt
- each lifecycle failure class yields a truthful terminal receipt
- isolation unavailable refuses **before** `AgentProvider.invoke`
- observers/redaction: no secrets in receipts or capability refs
- YAML/JSON request load if `execute --request` accepts yaml (prefer JSON first if PyYAML is not a runtime dep)

Docs: [docs/v0.3-unit7-governed-execution.md](docs/v0.3-unit7-governed-execution.md), changelog fragment, API.md `__all__` recount, architecture note that ZEO validates receipts (predicate 8) outside this repo.

**Out of scope here:** Unit 8 (semver 0.3.0, wheel audit, migration guide, tutorial drift). Corpus filing (`sow_repo`). Deleting remote branches.

**Verify:** `make verify` (format, lint, mypy, tests). Update hardcoded test counts if they exist.
