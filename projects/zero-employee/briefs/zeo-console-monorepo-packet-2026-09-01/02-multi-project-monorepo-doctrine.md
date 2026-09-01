---
genre: principal-planning-input
project: zero-employee
packet_id: planning_53bae14c-7f05-45a6-bfc0-667b07104b8c
document_id: "02"
created: 2026-09-01
updated: 2026-09-01
status: PRINCIPAL_DRAFT
authority: "Predecessor planning input; non-operative until the grounded Principal disposition and independent Sparring review."
source_body_sha256: b60b9ed5b6071e55df32f048c7da9aca5d70377f46d1fcbd4d5aac44dc7427a5
---

# Multi-Project Monorepo Doctrine

Status: `PRINCIPAL_DRAFT`  
Scope: private `zero-employee` repository

## 1. Object model

### Repository

`Repository` records:

- `repository_id`
- provider owner/name and stable provider repository ID
- canonical local path
- protected base ref
- topology profile
- visibility
- allowed projects
- integration queue policy
- required checks
- current observed head and observation time

It owns Git facts. It does not own project purpose or seat authority.

### Project

`Project` records:

- `project_id`
- repository ID
- purpose and product boundary
- lifecycle state
- owned and consumed path keys
- language/toolchain evidence
- build/test commands
- artifact types
- dependent projects/contracts
- seat assignments
- review policy
- release participation

Initial registry:

| Project | Purpose | Primary language | Primary paths |
|---|---|---|---|
| `zeo-runtime` | organizational authority, persistence, execution and protocol semantics | Go | root Go module, `cmd/`, `internal/`, `contracts/`, source schemas under `protocol/` |
| `zeo-console` | native Operator presentation and interaction | Swift + TypeScript | `console/` and Console-specific assets/tests |

### Packet

Every packet adds:

```yaml
repository_id: zero-employee
primary_project_id: zeo-console
cross_project_scope: []
owned_path_keys:
  - console.app
starting_repository_head: <full sha>
starting_project_contract_versions:
  surface_spec: v1
```

### Runtime binding

Every binding adds:

- stable seat;
- project ID;
- actor ID;
- provider subject;
- runtime/session ID;
- worktree ID;
- packet ID;
- capability evidence such as Swift, TypeScript or Go toolchains.

Capability evidence never changes the seat name.

## 2. Path ownership registry

Recommended initial keys:

| Ownership key | Paths | Primary project | Notes |
|---|---|---|---|
| `runtime.go` | `go.mod`, `go.sum`, `cmd/**`, `internal/**`, Go sources elsewhere | `zeo-runtime` | existing runtime |
| `runtime.contracts` | `contracts/**` | `zeo-runtime` | durable organizational contracts |
| `protocol.surface` | `protocol/surface/**` | `zeo-runtime` | Console is mandatory consumer |
| `protocol.console_api` | `protocol/console-api/**` | `zeo-runtime` | IPC/API schemas |
| `console.app` | `console/App/**`, Xcode project/workspace | `zeo-console` | native shell |
| `console.renderer` | `console/Renderer/**` | `zeo-console` | private TypeScript renderer |
| `console.tests` | `console/Tests/**` | `zeo-console` | Swift, renderer and journey tests |
| `packaging.macos` | `packaging/macos/**` | `zeo-console` until Unit 11 release packet | cross-project release input |
| `repo.ci` | `.github/**`, root gate scripts, `Makefile` | `zeo-runtime` by default | cross-project scope when Console checks change |
| `repo.docs` | `docs/**` | packet-specific | must name exact paths |

The registry is authoritative. A filesystem prefix not present in it cannot be mutated by an active packet.

## 3. Project-scoped seats and occupancy

Each project has assignments for the same four seat kinds. An actor may hold assignments in multiple projects, but each message and effect selects one.

Examples:

```text
seat=Master, project_id=zeo-runtime
seat=Master, project_id=zeo-console
```

These may be occupied by different models simultaneously. They are not “two Masters on the same project.”

Occupancy uniqueness key:

```text
(organization_id, repository_id, project_id, seat, packet_id)
```

Worktree uniqueness key:

```text
(repository_id, worktree_id)
```

Path-lease exclusion operates across the entire repository, not merely within a project. A Console packet and Runtime packet with overlapping `repo.ci` paths cannot both be `ACTIVE`.

## 4. Change classes

### Project-local

Touches only path keys owned by the primary project. One project Sparring verdict.

### Contract-producer

Changes a canonical schema/API owned by Runtime. Requires:

- Runtime semantic verdict;
- Console compatibility gate;
- Console Sparring verdict only when visible behavior, permitted actions or compatibility changes materially.

### Contract-consumer

Console adapts to an already accepted protocol revision without changing source schemas. Console review only.

### Cross-project atomic

One coherent outcome necessarily changes both Runtime and Console paths. Requirements:

- explicit `cross_project_scope` before mutation;
- one owning Master;
- exact path keys from both projects;
- one worktree;
- both project acceptance commands;
- two exact-head verdicts when both semantics and interaction change;
- one repository merge.

Use sparingly. It is not a license for a permanent integration branch.

### Product release

Consumes already accepted component states and produces packaging/signing/update artifacts. It must not repair component behavior during release.

### Repository migration

Changes paths, project manifests or CI topology. It runs alone with all implementation packets paused.

## 5. Branch, worktree and PR naming

Recommended:

```text
master/zeo-console/<packet-id>
master/zeo-runtime/<packet-id>
principal/repo-migration/<packet-id>
```

PR metadata:

- exactly one `project/<id>` label for local packets;
- `cross-project` plus both project labels for cross-project atomic packets;
- packet ID and exact starting head in durable declaration;
- no language-based seat labels such as `swift-master`.

Every active packet uses one dedicated linked worktree registered with project and packet. No two active packets share a worktree. The canonical worktree remains on the protected base.

## 6. Integration ordering

The repository has one protected base and therefore one merge serialization point.

- Disjoint PRs may build concurrently.
- Before merge, re-observe base and rerun required checks against the merge candidate.
- A merged Runtime protocol change invalidates a Console PR whose declared protocol version is stale.
- A merged Console-only change does not invalidate a Runtime packet unless shared CI or packaging changed.
- Merge queue ordering must be visible in the project ledger.

## 7. Review matrix

| Delta | Runtime Sparring | Console Sparring |
|---|---:|---:|
| Runtime Go only | required | no |
| Console only | no | required |
| Protocol additive, Console unchanged and compatibility proven | required | optional challenge |
| Protocol changes visible rendering/actions | required | required |
| Root CI adds Console checks | required for no-regression | required for Console correctness |
| Repository migration | required | required |
| Product release | receipt verification | product/install verification |

Provider review identities must satisfy the existing independence rule. One actor may not review its own authored change by switching project labels.

## 8. Status and communication

Every message binds:

```text
repository_id
project_id
packet_id
full head when technical state is involved
```

Portfolio status must show project separately:

| Repository | Project | Packet | Seat | Occupancy | Head |
|---|---|---|---|---|---|

“ZEO work is active” is insufficient when Runtime is paused and Console is active.

## 9. Failure rules

- Unknown project ID: refuse.
- Path not registered: refuse.
- Path owned by another active packet: refuse.
- Message names a language seat: quarantine as envelope/identity defect.
- Cross-project delta without declaration: scope breach.
- Console changes protocol semantics in consumer code: authority breach.
- Runtime declares Console compatibility without executing consumer gate: evidence failure.
- Shared CI changed under a local packet without cross-project scope: scope breach.
- Surviving dirty worktree after binding loss: `STRANDED_RISK`, not automatic adoption.

