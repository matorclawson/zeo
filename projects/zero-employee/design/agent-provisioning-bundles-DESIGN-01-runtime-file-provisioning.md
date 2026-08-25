---
design: agent-provisioning-bundles
sow: agent-provisioning-bundles
project: zero-employee
genre: design
created: '2026-08-25'
updated: '2026-08-25'
status: OPEN
requested_by: operator:Rod
---

# DESIGN-01 — governed runtime-file provisioning for ZEO agents

QUESTION: how should Zero Employee provision `.env` and other required runtime files into
Master/Sparring/Worker sessions so a junior operator can launch agents safely without manual
copying, hidden profile setup or secret leakage?

## Ground

The immediate trigger was DuckTyper capability-census verification in a fresh integration
worktree. The code repair from DuckTyper commit `cb031f54` was already present in
`origin/main`, but full verification needed DuckTyper's local `.env` because repo commands read
runtime settings such as media-root paths. A local symlink was sufficient for the Master
worktree, but the act was outside Zero Employee's launch/session model.

That is the product defect. A senior can remember to make a symlink. A student or marketing
operator should not have to know that invisible setup exists.

The same class covers more than `.env`:

- GitHub profile directories and `GH_CONFIG_DIR`;
- SSH command/profile selection;
- provider credential references;
- media-root or artifact-root pointers;
- local-only fixture inputs;
- tool cache directories; and
- per-seat config files such as `.zeo/seats.toml`.

APPROACHES:

- name: "A — document manual copying/symlinking only"
  evidence: "This solved the immediate DuckTyper verification locally by linking the canonical repo `.env` into the fresh worktree."
  tradeoff: "Lowest implementation cost, but keeps the failure invisible to `zeo seat launch`, relay, session resume and junior users. It also trains agents/operators to improvise around secrets and hidden runtime state."

- name: "B — first-class ProvisioningBundle attached to seat/session launch (recommended)"
  evidence: "`zeo seat launch` already owns account verification and relay registration transactionality. Extending launch/session state with an explicit provisioning plan keeps identity, worktree, branch and runtime files in one audited setup path."
  tradeoff: "Adds schema, CLI and teardown behavior, but makes failures deterministic and keeps Zero Employee from becoming a credential store."

- name: "C — require every work repo to vendor non-secret config and reject secret-bearing local files"
  evidence: "Some settings, such as media-root paths, can be represented as non-secret config committed to the repo or documented in examples."
  tradeoff: "Useful as a hygiene rule for non-secrets, but insufficient for provider profiles, local machine paths and credentials. It also does not solve per-seat account selection."

## Recommended boundary

Adopt Approach B with a closed, data-only `ProvisioningBundle` schema. It should be local-first
and should describe materialization, not contain secret values.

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
  - id: github-sparring-profile
    kind: tool_profile
    tool: gh
    env:
      GH_CONFIG_DIR: /Users/rodbot/.config/gh-profrodai
    required: true
    secret_bearing: true
    verify:
      command: gh api user --jq .login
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
- `copy`
- `env`
- `reference_only`

`copy` is only allowed for non-secret files unless an explicit `ephemeral: true` cleanup policy
is present. `symlink` and `reference_only` must never delete the source during teardown.

## Required behavior

1. `zeo seat launch` accepts a provisioning bundle by path or configured name.
2. Required entries are checked before relay registration or child process exec.
3. Registration plus provisioning plus exec is transactional; failure leaves no active ghost
   instance.
4. Secret-bearing entries are never printed in normal output, JSON status, relay bodies, SOWs or
   logs. Status may show entry IDs and redacted paths/digests only.
5. Target files are verified ignored by git when `git_excluded: required`.
6. A launch record stores the bundle ID, entry IDs, materialization modes, redacted target paths,
   and verification results so successor resume can explain the environment.
7. Teardown removes only files/links/directories it created and refuses broad or unresolved
   targets.
8. Sparring can inspect the provisioning record but must not receive secret bytes.

## Required implementation proof

The implementation SOW should require adversarial tests for:

1. missing required `.env` fails before registration;
2. nonexistent `--exec` fails without ghost active instance;
3. child arguments after `--exec` cannot override launcher `--instance`, `--runtime` or bundle;
4. secret canaries inside provisioned files never appear in CLI JSON, relay messages or logs;
5. a non-ignored secret-bearing target is refused;
6. symlink teardown removes the symlink, not the canonical source;
7. copy teardown only removes a recorded ephemeral copy;
8. resume/status reports the provisioning bundle and redacted entries;
9. Sparring GitHub profile verification uses the configured account mapping, not relay instance
   name; and
10. existing `zeo seat launch` without a bundle remains compatible for repos that need no runtime
    files.

## Must NOT

- Do not store `.env` contents or provider tokens in the org corpus.
- Do not serialize secret values into session YAML, events, relay messages or receipts.
- Do not infer `external.publish` or any business authority from the presence of credentials.
- Do not let workers broaden their provisioning scope.
- Do not delete canonical operator files during GC.
- Do not make Git a workflow database for provisioning state; session records own that memory.

NOT DECIDING HERE:

This design does not choose final CLI spelling, authorize a general secrets manager, define
provider OAuth flows, mandate `.env` for every repo, implement remote secret vault support, or
approve any DuckTyper content/publication action. It asks Sparring to decide the architecture
boundary before implementation.
