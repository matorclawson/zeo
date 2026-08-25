---
ruling: 378
title: "Governed agent provisioning bundle boundary"
authority: sparring
scope: "program:agent-provisioning-bundles"
status: ACTIVE
landing_commit: self
binds: [zero-employee/GOV-MASTER]
genre: ruling
created: 2026-08-25
updated: 2026-08-25
requested_by: operator directive 2026-08-25 (rule the ProvisioningBundle design in org PR 51 at e19fd27fe8c461455bd26b40e82d16af2274d57d)
conformance: "The successor Zero Employee implementation SOW cites this ruling, makes guarded seat launch the first consumer of a closed data-only ProvisioningBundle, persists a secret-free provisioning receipt before relay registration, excludes bootstrap seat identity from the bundle, and carries the adversarial proof floor in section 6."
---

# RULING-378 — Governed agent provisioning bundle boundary

## 0 — Attestation scope and disposition

This Sparring verdict attests consistency with doctrine and the sampled ground below. It does
not certify an unbuilt provisioning engine, secret containment on an operator machine, process
lifecycle behavior, or DuckTyper verification. Those remain implementation gates.

**DISPOSITION: MODIFY AND AUTHORIZE A BOUNDED `ProvisioningBundle`.** Adopt the design's
Approach B with the following binding corrections:

1. guarded `zeo seat launch` is the first public consumer; do not ship a standalone mutating
   `zeo provision` verb in v1;
2. the session/local registry stores a secret-free `ProvisioningReceipt`, not bundle contents;
3. `.zeo/seats.toml` and the GitHub identity needed to trust the launcher are bootstrap inputs
   and may not be provisioned by the bundle they authorize;
4. a data-only bundle uses closed verifier kinds, never an arbitrary command string;
5. secret-bearing entries may use reference, environment-overlay, or symlink materialization in
   v1, but may not be copied; and
6. target containment, pre-existing-target refusal, ownership-safe teardown, crash recovery and
   redaction are release-blocking behavior, not follow-up hardening.

Implementation may begin only after a successor SOW cites this ruling and incorporates the proof
floor in section 6. The reviewed design ground is org PR #51 head
`e19fd27fe8c461455bd26b40e82d16af2274d57d`.

## 1 — Sampled ground

- **[BYTES-READ]** Current `zeo seat launch` resolves the exact instance mapping before the
  generic seat mapping, constructs the child environment, behaviorally verifies the configured
  GitHub login, refuses a missing executable before relay registration, registers the relay
  instance, then replaces itself with the child process. An exec failure retires the relay
  instance (`zero_employee/cli.py`, merged PR #22 ancestry).
- **[BYTES-READ]** Current seat identity configuration is local and gitignored. It supplies
  `GH_CONFIG_DIR`, optional SSH identity and `account_login`; launch cannot verify its reviewer
  identity without that file (`zero_employee/seats.py`, merged PR #22 ancestry).
- **[BYTES-READ]** The proposed design correctly requires missing inputs to fail before relay
  registration, prohibits secret serialization, requires git exclusion, records provisioned
  entry metadata, and limits teardown to artifacts it created.
- **[BYTES-READ]** The example design embeds `verify.command` and includes `.zeo/seats.toml`
  among provisionable inputs. The former makes executable policy look data-only; the latter is
  circular because the launcher needs the seat mapping before it can trust the launch.
- **[INFERRED]** A digest of a low-entropy secret or secret-bearing file is itself disclosure
  material because it enables offline guessing. Secret-content digests therefore cannot be the
  receipt's redaction mechanism.
- **[INFERRED]** A copied secret can survive a crash before cleanup. Marking it ephemeral does
  not make that persistence impossible, so secret-bearing copy is outside the v1 boundary.

## 2 — Boundary and first integration point

Implement one reusable provisioning engine and a versioned, closed `ProvisioningBundle` schema.
The first public integration is:

`zeo seat launch <seat> --instance <id> --bundle <name-or-local-path> --exec <command>`

Launch resolves and validates the trusted seat mapping first, then resolves the bundle, preflights
every entry, materializes and verifies the complete plan, persists a secret-free receipt, and only
then registers the relay instance and executes the child. Any failure before exec rolls back only
owned artifacts and leaves no active relay instance. Any failure after registration retires the
instance and rolls back owned artifacts.

The engine may expose a non-mutating `check` or `doctor` surface. Do not ship a standalone
mutating `zeo provision` verb in v1: it creates a second path that can materialize credentials
without the identity, relay and lifecycle transaction this work exists to protect.

Provisioning state belongs in local session/instance state as a `ProvisioningReceipt`. When a
session already exists, its snapshot references that receipt. When seat launch precedes session
creation, local instance state owns the receipt and session start adopts its reference. The receipt
must exist durably before registration so a successor can recover after interruption. Org corpus,
Git history, relay bodies and SOWs never own bundle or secret bytes.

## 3 — Trust roots and schema restrictions

`ProvisioningBundle` is local configuration. It may name sources by local path, environment
variable name, or a closed tool-profile reference, but it may not contain a secret literal.
Committed project config may reference a local bundle ID; the resolved local bundle remains
gitignored.

`.zeo/seats.toml`, `ZEO_SEATS_FILE`, the expected GitHub login and the identity configuration used
to verify launch are bootstrap trust roots. A bundle may consume the already-verified seat
environment, but it may not create, replace or select its own seat mapping.

Replace arbitrary `verify.command` with closed verifier kinds whose arguments are schema-checked,
for example `path_exists`, `git_ignored`, and `github_login_equals`. No shell interpolation,
command string, plugin hook, or repo-supplied executable is authorized in v1.

Allowed secret-bearing materialization in v1 is limited to:

- an environment overlay resolved from an existing environment-variable name;
- a reference to an existing local path; or
- a symlink from a contained repo-relative target to an existing local source.

Copy is allowed only for explicitly non-secret data. Remote vaults, mounts, provider OAuth and
secret-manager integrations require a later design.

## 4 — Filesystem and teardown invariants

Every filesystem target is normalized, repo-relative and contained within the selected worktree.
Absolute targets, `..` traversal, symlinked parent escape, repository metadata targets and broad
directories are refused. Materialization refuses a pre-existing target rather than overwriting or
adopting it.

Before materializing a secret-bearing target, launch proves the exact target is excluded from Git
in the selected repository. A warning is failure. Staging or tracking after provisioning must be
detectable by doctor/status.

The receipt records a random ownership token and sufficient non-secret identity for each created
artifact. Teardown removes an artifact only when its current type and identity still match the
receipt. A changed link, replaced file, modified non-secret copy, missing ownership record or
unresolved target is refused and surfaced for operator action. A symlink teardown unlinks the
link only and never follows or deletes its source.

Exec replacement means normal child exit cannot itself run cleanup. V1 must therefore bind
teardown and crash recovery to the existing instance/session retirement path and document the
recovery command. A receipt left in `APPLYING` or `ROLLING_BACK` is successor-visible and
recoverable; it is not silently treated as clean.

## 5 — Secret-free evidence

The durable receipt may contain bundle ID, entry IDs, materialization modes, safe repo-relative
targets, verifier names/results, ownership tokens and lifecycle state. It must not contain source
paths marked sensitive, resolved environment values, file contents, secret-content digests,
provider tokens, GitHub tokens, SSH private-key bytes, or command output that can echo them.

Human and JSON output use the same allowlisted projection. Redaction is not a post-processing
regex over arbitrary serialized state. Sparring may inspect that projection and the pass/fail
evidence, never secret bytes.

Provisioning conveys availability only. It grants no `external.publish`, network, provider,
business-acceptance or production authority.

## 6 — Minimum implementation proof

Before release, executable adversarial tests must prove at least:

1. missing or unreadable required input fails before materialization and registration;
2. malformed bundle, unknown kind/mode/verifier, secret literal and arbitrary verifier command
   fail closed;
3. the seat mapping and GitHub identity are verified before bundle application, and a bundle
   cannot replace or select that mapping;
4. nonexistent child executable fails without artifacts or a relay instance;
5. child arguments after `--exec` cannot alter instance, runtime, bundle or target worktree;
6. absolute target, traversal, symlink-parent escape, `.git` target and pre-existing target are
   refused;
7. every secret-bearing file target is proven ignored in the actual target repository before it
   exists, and staged/tracked targets are detected afterward;
8. secret canaries from files, environment values, source paths and tool output never appear in
   human output, JSON, exceptions, logs, relay messages, receipts or session snapshots;
9. no digest of secret content is persisted;
10. secret-bearing copy is refused, while non-secret copy requires explicit ownership and
    cleanup policy;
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
18. a real temporary Git repository fixture proves the git-exclusion checks behaviorally rather
    than mocking Git.

The full Zero Employee gate and pre-push gate must pass with live `ZEO_*` variables cleared. A
fresh-worktree smoke must exercise one non-secret bundle and one secret-canary bundle without
using operator credentials.

## 7 — What this does not rule

This ruling does not choose final internal class names, authorize a general secrets manager,
remote vault, mount framework, provider OAuth, arbitrary verifier plugin, publication action, or
DuckTyper-specific hardcoded path. It does not require every repository to use a bundle. It
authorizes the bounded local provisioning transaction and the proof needed before that transaction
can be trusted.

— SPARRING (`sparring-zeroemployee-1`, AGENT), 2026-08-25. Half-doors honestly labeled.
