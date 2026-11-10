# Go Unit 2B — transactional migration apply

Date: 2026-08-27
Scope: Unit 2B only
Predecessor: `docs/decisions/go-unit2a-golden-compatibility.md`
Python baseline: `0cd4a0e2f7c20a52bc9437ff5332c2027f531c5b`
Current base: `9ff4167b0d1cf7d0281b05cc947fba8fbc9e3416`

## Objective

Unit 2B applies a Unit 2A `migrate inspect` snapshot into an isolated Go
organization root. The migration is transactional, receipt-backed, recoverable
after interruption, and source-read-only with respect to the Python corpus.

The result is not a Python retirement and not a switch of the installed `zeo`
command. Python 0.10.x remains the supported transitional authority during this
unit.

## Inputs

Unit 2B accepts only a versioned Unit 2A inspection snapshot/plan matching
`contracts/migrate_inspect.schema.json`.

Before apply, Go must verify:

- schema version and compatibility boundary;
- readiness is `READY`;
- `python_baseline_commit` matches the supported Unit 2A baseline;
- `corpus.source_sha256` and `plan_digest` still match the current source bytes;
- Git governance facts still match the inspected source state; and
- excluded `.zeo/provisioning/` state remains excluded rather than imported.

A stale inspection must fail before any target mutation.

## Target layout

Apply writes into a caller-specified isolated Go organization root, never into
the Python corpus.

Minimum authoritative layout:

```text
<go-org-root>/
  generations/
    <generation-id>/
      manifest.json
      source-snapshot.json
      governance-index.json
      receipts/
        migration-receipt.json
      authority/
        documents.json
        seats.json
        sessions.json
        references.json
        tombstones.json
      projections/
        governance.sqlite
  current -> generations/<generation-id>
  locks/
    migrate.lock
```

`current` is the only authoritative generation pointer. SQLite is a rebuildable
projection and never the sole source of truth.

## Transaction protocol

Unit 2B uses one exclusive migration lock per Go organization root.

Apply stages a generation in a non-current location and records every transition
durably:

1. acquire migration lock;
2. load and validate inspection snapshot;
3. re-read source bytes and Git state;
4. refuse stale, blocked, unsupported, ambiguous, or corrupt source;
5. create generation directory with exclusive creation;
6. write receipt intent and source binding;
7. materialize authoritative JSON records;
8. build SQLite projection from authoritative records;
9. validate projection can be rebuilt from authority;
10. fsync generation contents;
11. atomically install `current`;
12. fsync parent directory;
13. record terminal receipt.

An interruption before `current` changes cannot create an authoritative
generation. An interruption after `current` changes must recover to exactly that
generation or roll back to the prior `current` when the transition receipt proves
the prior state.

## Idempotence

Reapplying the same valid plan to the same target must converge to the same
authoritative generation identity or an explicitly equivalent already-applied
receipt. It must not duplicate governance records or create divergent current
pointers.

## Provenance

Every migrated fact must carry enough provenance to trace it to the Unit 2A
source:

- source path or local-state source identifier when safe to expose;
- source digest;
- snapshot plan digest;
- source record identity;
- migration generation id; and
- migration receipt id.

Secrets, host paths, credentials, and `.zeo/provisioning/` source paths must not
enter snapshots, receipts, projections, or diagnostics.

## Rollback and recovery

Rollback must leave the Python corpus byte-identical and restore the Go target
to the prior authoritative generation or no generation.

Recovery must be deterministic for crash injection at every transition:

- before lock acquisition;
- after lock acquisition;
- after source validation;
- after generation directory creation;
- after receipt intent;
- after each authority file family;
- after SQLite projection write;
- before `current` install;
- after `current` install;
- before terminal receipt; and
- during rollback.

Each injected crash must either recover idempotently or report a blocked state
that cannot be mistaken for success.

## Projection rebuild and garbage collection

`zeo migrate rebuild-projection --target … --json` atomically rebuilds the
current generation's SQLite projection solely from its validated JSON authority.
It validates the authority manifest, receipt, snapshot and authority-file
digests before replacing the projection; SQLite is never read as authority.

`zeo migrate gc --target … --json` removes only proven-safe stale committed
generations. It must never remove:

- current generation;
- rollback base generation;
- generations referenced by nonterminal receipts; or
- generations whose receipt provenance cannot be validated.

Malformed, symlinked, noncanonical and nonterminal generation directories are
retained conservatively. GC is fenced by the same exclusive migration lock as
apply, recovery and rollback.

## Explicit exclusions

Unit 2B must not:

- switch the installed `zeo` command from Python to Go;
- retire or mutate Python 0.10.x;
- import `.zeo/provisioning/`;
- modify Python `zeo seat launch` or relay registration;
- introduce Steward/Challenger, cells, Chief of Staff, Companion, or Mator;
- start provider supervision or communication-channel work;
- introduce actor scheduling, retries, WhatsApp, Telegram, Codex/Claude/Cursor
  adapters, or Python retirement.

## Acceptance gates

Implementation is not complete until tests prove:

- Python source bytes and Git state are unchanged after apply, crash, rollback,
  and failed stale-plan attempts;
- changed source after inspection blocks before target mutation;
- concurrent applies cannot both become authoritative;
- every injected crash either recovers idempotently or rolls back;
- reapplying the same plan produces the same authoritative result;
- unknown, unsupported, ambiguous, or corrupt input cannot partially land;
- secrets, host paths, and credentials never enter snapshots, receipts,
  projections, or diagnostics;
- existing Python 0.10.x operation remains usable;
- SQLite can be rebuilt from authority and is not the sole truth;
- safe generation GC refuses unsafe cases and removes only proven safe stale
  generations; and
- `make verify` plus `make go-unit1-gate-macos` pass.

## Unit 2C deferral and closure condition

Unit 2B completed transactional migration only. Its approved implementation
merged at `80c4971a546f0a9a93a3edc19e53c97ca0d1a989`; it did not complete Unit 2
as a whole.

The Go-native operational-governance ports are deferred to Unit 2C under the
merged charter `projects/zero-employee/sow/go-migration-governance/go-migration-governance-SOW-03-unit-2c-go-operational-governance.md`
in `zeroemployeeorg/org` (org PR #65, merge
`8144e188c4bcdd98a6bde861a602b82bd2fa6aff`). Unit 2C owns:

- session Git invariants and clean/dirty worktree enforcement;
- protected-trunk and branch-policy gates;
- review-identity mapping with Master/Sparring separation;
- exact-head review evidence and merge authorization; and
- post-merge verification with deterministic, redacted governance receipts.

This deferral does not broaden Unit 2B. Actors, providers, Python provisioning
or retirement, and installed-CLI cutover remain excluded. In particular, Unit
2C must not modify Python `zeo seat launch`, relay registration, or the
RULING-378 provisioning boundary.

Unit 2 completes only after the Unit 2C implementation is independently
approved, merged, and post-merge verified. Unit 3 remains blocked until then.
