---
design: agent-provisioning-bundles
sow: agent-provisioning-bundles
project: zero-employee
genre: design
created: '2026-08-25'
updated: '2026-08-25'
status: DECIDED
requested_by: RULING-378
supersedes: projects/zero-employee/design/agent-provisioning-bundles-DESIGN-01-runtime-file-provisioning.md
decided_into: ruling/RULING-378-governed-agent-provisioning-bundle-boundary.md
---

# DESIGN-02 — RULING-378 decided provisioning bundle boundary

QUESTION: how should Zero Employee provision `.env` and other required runtime files into
Master/Sparring/Worker launches so a junior operator can launch agents safely without manual
copying, hidden profile setup or secret leakage?

DECISION: RULING-378 modifies and authorizes a bounded, local-first `ProvisioningBundle`.

APPROACHES:

- name: "A — standalone mutating `zeo provision` command"
  evidence: "A standalone command would make provisioning independently callable and easy to test, but RULING-378 identifies it as a second materialization path outside launch identity, relay and lifecycle transactionality."
  tradeoff: "Rejected for v1. It would let credentials or local runtime files be materialized without the guarded seat launch sequence this design exists to protect."

- name: "B — guarded `zeo seat launch` first consumer with secret-free receipt"
  evidence: "Current `zeo seat launch` already owns seat/account verification, relay registration transactionality and child process exec. RULING-378 explicitly selects this path and requires a durable secret-free `ProvisioningReceipt` before relay registration."
  tradeoff: "Authorized. It keeps provisioning in the same transaction as identity and instance lifecycle, at the cost of a narrower first surface and stricter launch tests."

- name: "C — documentation-only manual symlink/copy instructions"
  evidence: "Manual symlink solved the immediate DuckTyper `.env` problem in a senior-operated worktree."
  tradeoff: "Rejected as product behavior. It keeps hidden setup outside session state, exposes juniors to accidental secret handling, and leaves successors unable to reconstruct runtime inputs from durable ZEO records."

## Decided boundary

Zero Employee will implement one reusable local provisioning engine and a closed, data-only
`ProvisioningBundle` schema. The first public consumer is guarded `zeo seat launch`; v1 must
not ship a standalone mutating `zeo provision` command. A non-mutating doctor/check surface is
allowed.

Launch order is binding:

1. resolve trusted seat mapping;
2. verify GitHub/account identity from that mapping;
3. resolve and preflight the bundle;
4. materialize the complete provisioning plan;
5. persist a secret-free `ProvisioningReceipt`;
6. register the relay instance; and
7. exec the child process.

Failures before registration leave no active instance. Failures after registration retire the
instance and roll back only artifacts proven owned by the receipt.

## Bootstrap identity exclusion

`.zeo/seats.toml`, `ZEO_SEATS_FILE`, expected GitHub login and the identity configuration used
to trust launch are bootstrap trust roots. A bundle may consume the already-verified seat
environment, but it may not create, replace or select its own seat mapping.

This prevents the circular failure where the data being authorized also manufactures the identity
that authorizes it.

## Bundle shape

Minimum v1 fields:

```yaml
schema_version: 1
bundle_id: ducktyper-local-dev
scope:
  project: ducktyper
  seats: [master, sparring, worker]
entries:
  - id: ducktyper-env
    kind: env_file
    source:
      mode: local_path
      path: /Users/rodbot/code/zeroemployeeorg/ducktyper/.env
    target:
      mode: symlink
      path: .env
    required: true
    secret_bearing: true
    git_excluded: required
    expose_to_logs: never
  - id: sparring-gh-profile
    kind: tool_profile
    tool: gh
    profile_ref: sparring-verified-gh
    required: true
    secret_bearing: true
    verify:
      kind: github_login_equals
      equals: profrod-ai
```

Allowed entry kinds for v1:

- `env_file`
- `plain_file`
- `directory`
- `tool_profile`
- `environment_variable`

Allowed materialization modes for v1:

- `symlink`
- `env`
- `reference_only`
- `copy` for explicitly non-secret entries only

Secret-bearing copy is forbidden in v1. `symlink` and `reference_only` must never delete the
source during teardown.

Allowed verifier kinds for v1 are closed and schema-checked, such as:

- `path_exists`
- `git_ignored`
- `github_login_equals`

No shell command string, repo-supplied executable, plugin hook or command interpolation is
authorized as a v1 verifier.

## Receipt and redaction

Durable state stores a secret-free `ProvisioningReceipt`, not bundle contents. The receipt may
include:

- bundle ID;
- entry IDs;
- materialization modes;
- safe repo-relative targets;
- verifier names and pass/fail results;
- ownership tokens; and
- lifecycle state.

The receipt must not contain source paths marked sensitive, resolved environment values, file
contents, secret-content digests, provider tokens, GitHub tokens, SSH private-key bytes or
command output that can echo them.

Redaction is an allowlisted projection, not a regex pass over arbitrary serialized state.
Sparring may inspect that projection and pass/fail evidence, never secret bytes.

## Filesystem and teardown invariants

Every filesystem target is normalized, repo-relative and contained within the selected worktree.
Absolute targets, `..` traversal, symlinked parent escape, repository metadata targets and broad
directories are refused. Materialization refuses pre-existing targets rather than overwriting or
adopting them.

Before materializing a secret-bearing target, launch proves the exact target is excluded from Git
in the selected repository. A warning is failure. Staging or tracking after provisioning must be
detectable by doctor/status.

Teardown removes an artifact only when its current type and identity still match the receipt. A
changed link, replaced file, modified non-secret copy, missing ownership record or unresolved
target is refused and surfaced for operator action. A symlink teardown unlinks the link only and
never follows or deletes its source.

Exec replacement means normal child exit cannot itself run cleanup. V1 therefore binds teardown
and crash recovery to the existing instance/session retirement path and documents the recovery
command. A receipt left in `APPLYING` or `ROLLING_BACK` is successor-visible and recoverable.

## Minimum implementation proof

The implementation SOW must require executable adversarial tests proving at least:

1. missing or unreadable required input fails before materialization and registration;
2. malformed bundle, unknown kind/mode/verifier, secret literal and arbitrary verifier command
   fail closed;
3. seat mapping and GitHub identity are verified before bundle application, and a bundle cannot
   replace or select that mapping;
4. nonexistent child executable fails without artifacts or a relay instance;
5. child arguments after `--exec` cannot alter instance, runtime, bundle or target worktree;
6. absolute target, traversal, symlink-parent escape, `.git` target and pre-existing target are
   refused;
7. every secret-bearing file target is proven ignored in the actual target repository before it
   exists, and staged/tracked targets are detected afterward;
8. secret canaries from files, environment values, source paths and tool output never appear in
   human output, JSON, exceptions, logs, relay messages, receipts or session snapshots;
9. no digest of secret content is persisted;
10. secret-bearing copy is refused, while non-secret copy requires explicit ownership and cleanup
    policy;
11. partial multi-entry failure rolls back already-created entries and leaves no active relay
    instance;
12. post-registration exec failure retires the instance and rolls back owned entries;
13. teardown removes an unchanged owned symlink without touching its source, and refuses a
    replaced link, modified copy, unowned artifact or changed target;
14. interrupted apply/rollback is visible on resume and converges idempotently through recovery;
15. session/instance status reports only the allowlisted receipt projection and retirement invokes
    the same teardown path;
16. launch without a bundle remains compatible for repositories that require no provisioning;
17. two concurrent launches cannot both claim or delete the same target; and
18. a real temporary Git repository fixture proves git-exclusion checks behaviorally rather than
    mocking Git.

The full Zero Employee gate and pre-push gate must pass with live `ZEO_*` variables cleared. A
fresh-worktree smoke must exercise one non-secret bundle and one secret-canary bundle without
using operator credentials.

## Must NOT

- Do not store `.env` contents or provider tokens in the org corpus.
- Do not serialize secret values into session YAML, events, relay messages or receipts.
- Do not persist secret-content digests.
- Do not let a bundle create, replace or select `.zeo/seats.toml`, `ZEO_SEATS_FILE` or trusted
  launch identity mapping.
- Do not run arbitrary verifier commands from a bundle.
- Do not copy secret-bearing entries in v1.
- Do not infer `external.publish` or any business authority from the presence of credentials.
- Do not let workers broaden their provisioning scope.
- Do not delete canonical operator files during GC.

NOT DECIDING HERE:

This design does not choose final internal class names, authorize a general secrets manager,
remote vault, mount framework, provider OAuth, arbitrary verifier plugins, publication action or
DuckTyper-specific hardcoded path.
