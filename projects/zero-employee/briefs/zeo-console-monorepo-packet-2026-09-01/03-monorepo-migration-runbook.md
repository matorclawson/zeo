---
genre: principal-planning-input
project: zero-employee
packet_id: planning_53bae14c-7f05-45a6-bfc0-667b07104b8c
document_id: "03"
created: 2026-09-01
updated: 2026-09-01
status: PRINCIPAL_DRAFT
authority: "Predecessor planning input; non-operative until the grounded Principal disposition and independent Sparring review."
source_body_sha256: 57b2de25bcd701db64cc58500f17f9155fe1960620291294fb83e4e9aa1afd79
---

# Additive Monorepo Migration Runbook

Status: `PRINCIPAL_DRAFT`  
Effect authorization: none

## 1. Chosen migration shape

Do not initially move the Go module into `runtime/`.

Target phase-one layout:

```text
zero-employee/
├── go.mod
├── go.sum
├── cmd/
├── internal/
├── contracts/
├── compat/
├── console/
│   ├── App/
│   ├── Renderer/
│   ├── Tests/
│   └── README.md
├── protocol/
│   ├── console-api/
│   └── surface/
├── packaging/
│   └── macos/
├── projects/
│   ├── zeo-runtime.toml
│   └── zeo-console.toml
├── docs/
├── Makefile
└── .github/
```

Benefits:

- Go import/module paths remain stable;
- current Unit 2 evidence paths remain valid;
- migration diff is small and reversible;
- Console obtains an explicit root without moving production code;
- later restructuring remains possible but must earn itself.

## 2. Preconditions

Migration does not begin until:

1. Unit 2D-II recovery has a Principal disposition and no active write window conflicts;
2. every registered worktree and active packet is re-observed;
3. protected base and exact starting SHA are recorded;
4. repository visibility, rulesets, CI and required subjects are verified after privatization;
5. no hidden local Go changes exist in the migration worktree;
6. both Runtime and Console Sparrings accept the migration charter;
7. project/path manifests have schemas and invalid fixtures;
8. rollback is proven in a disposable clone.

## 3. Migration packet scope

Allowed initial changes only:

- `projects/zeo-runtime.toml`
- `projects/zeo-console.toml`
- schemas and validation for project manifests
- empty-but-purpose-documented `console/` roots containing no fake implementation
- `protocol/` source roots and ownership documentation
- `packaging/macos/README.md`
- project-aware gate wiring
- CODEOWNERS/provider routing as non-authoritative convenience
- documentation and release fragment

Do not add the Console application in the migration packet. A directory marker may state `NOT_IMPLEMENTED`; it must not be counted as capability.

## 4. Project manifests

Minimum schema:

```toml
schema_version = 1
project_id = "zeo-console"
repository_id = "zero-employee"
purpose = "Native operator projection and interaction"
state = "ACTIVE"
primary_languages = ["swift", "typescript"]
owned_path_keys = ["console.app", "console.renderer", "console.tests"]
consumed_contracts = ["protocol.surface", "protocol.console_api"]
verify_commands = ["make verify-console"]
release_component = "ZEO.app"
```

Manifest validation rejects:

- duplicate project IDs;
- overlapping primary path ownership;
- nonexistent required commands;
- unknown seat kinds;
- mutable branch names as project identity;
- absolute host paths;
- credentials;
- unversioned schemas;
- a project owning a consumed contract without explicit declaration.

## 5. Gate architecture

Root commands:

```text
make verify-runtime
make verify-console
make verify-protocol
make verify
```

`make verify` remains the umbrella gate and runs every currently supported project gate. Path-based CI may optimize feedback but cannot redefine completion. A protocol or root-CI change runs all projects.

Initial Console gate may report `NOT_IMPLEMENTED` only before the first Console packet and must be a visible non-pass state, not exit-zero placebo. Once Console work begins, it must execute real build/tests.

## 6. Migration execution

1. Fetch and record protected base.
2. Verify canonical worktree is clean and on protected base.
3. Create one dedicated migration worktree and branch.
4. File `ACTIVE` declaration with exact allowed files.
5. Add schemas/manifests and negative fixtures first.
6. Add roots and documentation.
7. Add project-aware gates.
8. Run existing full Go/Python/macOS gates unchanged.
9. Run project-manifest and collision tests.
10. Push exact head; pause.
11. Obtain Runtime and Console Sparring verdicts.
12. Merge through exact-SHA provider fence.
13. Prove containment and run post-merge full gate.
14. Close migration packet before Console implementation declaration.

## 7. Rollback

Before merge, rollback is ordinary PR abandonment with the worktree preserved until closure.

After merge, do not rewrite history. Revert the migration commit through a reviewed PR. The revert must restore:

- previous umbrella gate behavior;
- previous repository interpretation;
- no orphaned project/path registry entries;
- no loss of Unit 2 evidence.

No rollback deletes Console artifacts created by a later authorized packet. At that point a new migration decision is required.

## 8. Deferred structural move

Moving Go into `runtime/` is deferred until all are true:

- Unit 2 complete;
- Console has at least one accepted release consumer;
- module/import-path consequences are measured;
- CI and packaging benefit exceeds churn;
- every durable repository-relative reference has a migration strategy.

The default is never to move it merely for visual symmetry.

