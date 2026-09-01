---
genre: principal-disposition
project: zero-employee
scope: repository:zero-employee; projects:zeo-runtime,zeo-console
packet_id: planning_53bae14c-7f05-45a6-bfc0-667b07104b8c
document_id: "13"
created: 2026-09-01
updated: 2026-09-01
status: SPARRING_REVIEW_REQUESTED
authority: "Principal judgment grounded in live org and work-repository bytes; proposed holdings require independent Sparring verdicts before implementation."
org_base: 0ca07f2562a978736404241d646146c903576b35
work_repo_base: 185e3dda74bbdc3bac7c99d6fcd5020883cc3454
---

# Principal grounded disposition — multi-project repository and ZEO Console

## 0. Outcome

The predecessor packet is useful design input but is not safe to execute as written.
This disposition adopts its product direction and additive repository posture, corrects
its authority model and protocol/UI conflicts, and asks Sparring to challenge twelve
independently strikeable holdings before any Console worktree or implementation clock
exists.

The target identity model is:

| Object | Stable identity | Meaning |
|---|---|---|
| Repository | `repo_zero_employee` | One Git history and checkout namespace, currently located at `rodriveracom/zero-employee`. |
| Runtime project | `zeo-runtime` | Authority, persistence, execution, protocol semantics, and the existing Python compatibility/tooling surface while that surface exists. |
| Console project | `zeo-console` | Native macOS presentation and interaction: Swift shell plus a private TypeScript renderer. |

The repository is not a project. A repository has no Master, Sparring or clock. Projects
have seats. Repository-wide changes name one coordinating project, one executing Master,
one path lease, and every affected compatibility reviewer. This is the missing general
monorepo rule.

No `Swift Master`, `Go Master`, `Console Integrator`, or `Repository Master` is created.
The canonical seats are `Master (zeo-runtime)`, `Sparring (zeo-runtime)`, `Master
(zeo-console)` and `Sparring (zeo-console)` after the identity migration is accepted.

## 1. Ground that changes the inherited diagnosis

### 1.1 The work repository is already polyglot

At `zero-employee@185e3dda74bbdc3bac7c99d6fcd5020883cc3454`, the root
`Makefile:32-36,97-100` declares one umbrella `make verify` over Python and Go, while
`Makefile:123-142` builds and gates the Go runtime. The migration is therefore not from
"one language" to a monorepo. It is from an existing polyglot repository with one
governed product identity to a repository containing two governed product projects.

Consequences:

1. `zeo-runtime` is not honestly "Go only" on day one. It owns the existing Go runtime
   plus Python compatibility/tooling until a separate packet retires or relocates that
   surface.
2. The root Go module remains at root. Moving it for visual symmetry would churn imports,
   evidence and the live Unit 2D lineage without creating product value.
3. The existing empty repository-root `projects/` directory may receive declarative
   project manifests, but those files cannot grant seats or become a second registry.

### 1.2 The current identity substrate is single-project-shaped

At the same work-repository head:

- `contracts/organization_project.schema.json:1-5` describes one `project_id` and exactly
  four seats.
- `internal/organization/organization.go:21-29` represents one `Project` object.
- `internal/organization/organization.go:98-162` binds one seat within the supplied
  project, and `:176-217` revalidates an effect against that project.

The bytes do not yet represent a repository, a repository-to-project membership edge,
or a repository-wide path lease. A pair of TOML files cannot fill those gaps by prose.

The accepted org doctrine already requires desired topology, actor instances, renewable
seat leases, an accepted event journal, and a cutoff projection to remain separate
objects (`projects/zero-employee/ruling/SPARRING-COSIGN-ORGCHART-MEMBERSHIP-RELIABILITY-2026-09-01.md:47-70`).
It also explicitly prohibits a diagnostic resolver from becoming a rival authority
plane (`:103-110`). Repository manifests must obey that same split.

### 1.3 Project-scoped seats already exist in doctrine

Fleet doctrine says each project carries Principal, Master, Sparring and Steward while
the Operator remains org-wide (`ruling/SPARRING-SEAT-ARCHITECTURE-RESTRUCTURE-2026-08-31.md:28-45`).
It also routes new project filings to `projects/<project>/` and reserves root `ruling/`
for fleet doctrine (`:46-55`). The monorepo does not require new seat kinds; it requires
repository identity and repository-change admission.

The work-repository code still lags that doctrine by retaining four seats and no Steward
(`ruling/SPARRING-SEAT-ARCHITECTURE-RESTRUCTURE-2026-08-31.md:76-92`). M0 must not claim
that adding project manifests closes this known identity-substrate work.

### 1.4 The inherited packet conflicts with the existing surface-language packet

The existing grounded draft fixes exactly eleven semantic components as the v1 ceiling
(`projects/zero-employee/briefs/22-zeo-surface-language-grounded-normative-draft-2026-08-31.md:104-124`).
The inherited Console packet proposes a much larger component vocabulary. Those extra
names may be renderer-internal Swift/TypeScript views, but they cannot become new
`SurfaceMoment` component kinds without a ruling.

Canonical names are already fixed as `OperatorDecisionRequest`, `SurfaceMoment`, and
`OperatorResponseReceipt`; `OperatorDecisionPacket` is read compatibility only, and no
new `DecisionPacket` type may be introduced
(`projects/zero-employee/briefs/24-zeo-surface-language-post-challenge-disposition-2026-08-31.md:36-43`).
Every use of `DecisionPacket` in the predecessor packet is therefore rejected.

### 1.5 Packet-integrity result

The local packet contains 13 files and 2,123 lines, not the predecessor summary's 2,103
lines. The 12 source-body hashes in its historical manifest match files 00–11. File 12
is self-excluded. This normalization adds frontmatter without changing any source body;
`source_body_sha256` proves each one. File 14 records normalized hashes.

The embedded message IDs in files 09 and 10 are source text only. They are not valid
future transmissions. Dedicated seats receive fresh IDs, current bindings and current
base hashes after the rulings land.

## 2. Proposed holdings for Sparring

### H1 — repository and project are separate governed objects

`Repository` identifies a Git history and its mutable locator. `Project` identifies a
product authority domain. A project may use multiple repositories; a repository may host
multiple projects. Neither cardinality changes the canonical project seats.

Provider owner/name is a locator, not identity. The initial immutable repository ID is
`repo_zero_employee`; its locator is `rodriveracom/zero-employee`.

### H2 — seat occupancy is never packet-qualified

The exclusive seat-lease key is:

```text
(organization_id, project_id, seat_kind, epoch)
```

`packet_id`, repository ID, branch and worktree are assignment/admission metadata, not
part of seat identity. The inherited tuple that includes `packet_id` is rejected because
it would permit two Masters to occupy one project merely by naming different packets.

One occupied Master may own multiple sequential packets. Multiple simultaneous executor
instances under one seat require an explicit delegation model; a packet ID cannot create
that authority implicitly.

### H3 — the legacy project identity migrates, it is not string-renamed

The current `zero-employee` project identity becomes `zeo-runtime` through one accepted
`ProjectIdentityMigrationReceipt` with:

- legacy and successor project IDs;
- exact cutoff;
- corpus and work-repository bases;
- old/new seat-definition mapping;
- active binding disposition;
- compatibility aliases for historical reads;
- a refusal proving the legacy ID cannot authorize a new effect after cutoff.

There must be no interval in which both IDs can authorize the same effect. Existing
Master and Sparring bindings file fresh occupancy claims against the new project seat
after the migration receipt; they are not silently relabelled. The Operator may retain
the same human handles, but authority comes from the new claim/lease and epoch.

### H4 — corpus homes separate project history from repository governance

After cutover:

```text
projects/zeo-runtime/       runtime project briefs, rulings and handovers
projects/zeo-console/       console project briefs, rulings and handovers
repositories/zero-employee/ repository topology, path leases and shared-change records
projects/zero-employee/     append-only legacy project history plus a fixed redirect index
```

No historical mass move occurs. New project-specific filings stop entering the legacy
home at cutoff. Cross-project repository records do not live in either project's ruling
directory because that would make one project appear to own the other's seat or clock.
Creating `repositories/` is fleet doctrine and therefore needs an org-scope ruling.

### H5 — repository manifests declare topology but grant no authority

The work repository may add:

```text
projects/zeo-runtime.toml
projects/zeo-console.toml
```

Each declares `repository_id`, `project_id`, languages, owned/consumed path classes and
gate names. It also declares `authority = "projection-only"`. The authoritative accepted
state remains the event journal/lease substrate; the manifest is validated against its
projection and can refuse a change, but cannot grant a seat or lease.

The manifest linter must fail on duplicate project IDs, unknown repository ID, overlapping
exclusive paths, uncovered paths, cyclic protocol ownership, nonexistent gates and an
attempt to mark a manifest authoritative.

### H6 — cross-project changes use a three-class admission matrix

| Change class | Example | Admission |
|---|---|---|
| `PROJECT_LOCAL` | `console/App/**` | Owning project Master executes; owning Sparring reviews. |
| `OWNED_CONSUMED` | `protocol/**`, runtime semantic API consumed by Console | Semantic owner Master executes; owner Sparring reviews; every mandatory consumer supplies compatibility evidence and its Sparring verdict. |
| `REPOSITORY_SHARED` | root `Makefile`, `.github/**`, repository manifests | Principal names one coordinating project; one Master executes; every affected project Sparring reviews; unresolved conflict returns to Principal/Operator. |

One PR has one coordinating project even when it changes multiple classes. It may not
smuggle unrelated local work under a shared-file approval.

`CODEOWNERS` may automate review requests, but it is only an enforcement aid. GitHub's
own documentation says one approval from any owner on a multi-owner pattern can satisfy
the rule; it therefore cannot encode the required dual compatibility verdict by itself.

### H7 — repository-wide path leases are concrete and mechanically overlapping

Every mutating packet binds:

- repository ID and starting head;
- project ID and occupied Master binding;
- concrete normalized path set after glob expansion;
- change class and semantic owner;
- expiry and release receipt.

Admission rejects exact overlap, ancestor/descendant overlap, symlink escape, case-folded
collision on macOS, unexpanded patterns and changes outside the declared set. Shared-path
leases are exclusive even when project-local clocks run concurrently.

Branch names remain seat/handle based, for example:

```text
master/<handle>/zeo-console-c0-20260901
master/<handle>/zeo-runtime-m0-20260901
```

The project qualifier is useful topic metadata; it does not replace the registered handle.

### H8 — M0 is additive and makes no hollow gate claim

M0 keeps `go.mod`, `cmd/`, `internal/`, `contracts/`, Python packaging and existing gates
where they are. It adds repository/project declarations, `console/`, `protocol/`,
`packaging/` and the path-ownership validator. It does not move runtime bytes.

The root `make verify` remains green over real implemented gates. M0 may validate topology,
but it may not add a `verify-console` target that exits zero without compiling or testing a
Console. C0 atomically adds real Swift and renderer gates when those projects exist. Until
then, topology reports Console as `DECLARED_NOT_IMPLEMENTED`; that state cannot satisfy a
Console acceptance claim.

GitHub warns that a required workflow skipped by path filtering remains pending and blocks
merge. The CI design therefore uses always-created umbrella checks that decide which real
sub-gates are applicable, rather than marking path-filtered workflows themselves required.

### H9 — protocol has one semantic owner and three generated consumers

`zeo-runtime` owns organizational meaning and canonical schema under `protocol/`.
`zeo-console` is a mandatory compatibility consumer. Swift and TypeScript may implement
transport adapters and renderers; neither may reinterpret authority, stale state, action
eligibility or receipt meaning.

R0 defines canonical JSON/schema fixtures first, then generated or mechanically checked
Go, Swift and TypeScript bindings. Any new generator or package is a new-dependency
checkpoint before installation. Hand-maintained duplicate enums are not accepted as the
steady state.

Breaking semantic change requires Runtime Sparring and Console Sparring verdicts. A
nonbreaking presentation-only extension still requires Console compatibility evidence.

### H10 — the native app is a three-process boundary, with two decisions left to C0

Adopt this responsibility split:

```text
ZEO.app
├── SwiftUI shell
│   ├── scenes, menu bar, windows, permissions, audio, notifications
│   ├── artifact preview, print/export/share
│   └── bridge allowlist and helper lifecycle
├── bundled TypeScript renderer in WKWebView
│   └── eleven SurfaceMoment components and renderer-internal composition
└── bundled zeo-runtime helper
    └── authority, persistence, execution, receipts and effects
```

For v0 the Go helper is a bundled externally built command-line tool supervised by the app,
uses an app-container Unix-domain socket, and terminates with the app. Apple documents this
packaging path and notes XPC is often preferable. C0 must compare the supervised-helper
mechanics with an XPC wrapper before Unit 11 fixes signing, sandbox and long-lived service
topology. No background continuation after quit is authorized in v0.

The inherited `zeo-api://` command bridge is not adopted. Apple documents
`WKURLSchemeHandler` as a custom-resource loader, while
`WKScriptMessageHandlerWithReply` exists specifically for JavaScript request/reply.
Therefore C0 tests:

1. reply-capable message-handler RPC in an isolated `WKContentWorld` for typed commands;
2. a custom `zeo-resource://` handler only for allow-listed bundled or local resources;
3. cancellation, navigation, origin, size and schema failure behavior.

No arbitrary localhost listener exists. All remote navigation, popups, downloads and
undeclared schemes refuse. The web data store is nonpersistent unless a later requirement
proves persistence is necessary.

### H11 — Console v0 has five capabilities and eleven semantic components

The capability ceiling remains:

1. Presence
2. Decision inbox
3. Artifact review
4. Capture
5. Operating log

Presence is persistent chrome, not a sixth destination. The materialized window exposes
four primary destinations: Decisions, Artifacts, Capture and Log. Settings, connection
state and recovery are supporting routes, not new resident product modules. A "Library"
or "Connections" top-level module requires a scope ruling.

The renderer implements the existing eleven protocol components:

`text.question`, `text.body`, `text.weight`, `text.whisper`, `media.preview`,
`media.compare`, `stat.row`, `choice.set`, `input.number`, `input.text`, and
`timeline.list`.

Names such as `QuotePreview`, `DecisionCard`, `RecoveryBanner` and `ConfirmationHold`
may exist as private view composition or domain adapters; they do not cross the protocol
as new component kinds. Irreversible actions must always have an accessible keyboard and
non-voice deliberate-confirmation route.

The app includes a normal recoverable window as well as `MenuBarExtra`; Apple documents
that a menu-bar-only app is terminated if the user removes its extra. v0 must not make
recovery depend on a control the user can remove.

### H12 — the quote desk is the first domain proof, not a new authority system

The Lucy/David shared quote desk remains the first business function. It proves:

- local quote intake and artifact preview;
- evidence-backed comparison;
- one authoritative decision request and response receipt;
- export/share from Swift;
- later connection-backed retrieval through runtime-owned authority.

Quote-specific views adapt domain data into the canonical SurfaceMoment vocabulary.
They do not create a `QuoteDecisionPacket`, bypass stale/digest checks or store Google
credentials in the renderer. Media production remains downstream dogfood, not Console v0.

## 3. UI scene and component plan

### 3.1 Ambient layer

- `MenuBarExtra` title is accessible and reflects only coarse state: ready, attention,
  working, offline or recovery.
- Popover shows presence, the next eligible moment, active work summary, capture entry and
  "Open ZEO".
- No irreversible action completes in the menu-bar popover.

### 3.2 Summoned layer

- A compact Swift window hosts the renderer for one `SurfaceMoment` or capture session.
- Focus lands on the semantic heading, never directly on the primary action.
- Escape follows the declared safe route. Closing the window never implies acceptance.
- Stale or unknown content remains readable but all authority-consuming controls disable.

### 3.3 Materialized layer

- Swift split view: persistent presence header; Decisions, Artifacts, Capture and Log.
- Renderer owns the content surface, not shell navigation or operating-system services.
- Artifact review provides source digest, preview digest, derivation receipt and an explicit
  open-original route before an authority action.
- Log is receipt-derived and cannot present a proposal as accepted work.

### 3.4 Accessibility and perceptual verdict

Acceptance requires keyboard-only operation, visible focus, VoiceOver labels/order,
200% zoom/reflow, reduced motion, increased contrast, color-independent status and an
Operator-reviewed real render. Snapshot tests are instruments; the Operator's eyes and
ears remain the perceptual verdict.

## 4. Corrected execution sequence

| Gate | Owner | Exit condition |
|---|---|---|
| G0 | Principal + current Sparring | H1–H12 verdicts; repository/project and identity-migration rulings filed. |
| G1 | Operator + existing runtime seats | `zero-employee` → `zeo-runtime` migration receipt; fresh runtime occupancy claims; legacy ID cannot authorize. |
| G2 | Operator | Seat `Sparring (zeo-console)` first, then `Master (zeo-console)` for orientation only; no worktree. |
| M0 | Master (zeo-runtime), both Sparrings | Additive topology, manifest validator, repository corpus home, real unchanged root gates; no runtime relocation. |
| C0 | Master (zeo-console) | Swift shell spike proves window/menu recovery, helper lifecycle, message bridge, resource boundary, keyboard/VoiceOver basics. |
| R0 | Master (zeo-runtime) with Console compatibility | Canonical request/moment/receipt kernel and cross-language fixtures; no `DecisionPacket`. |
| C1 | Master (zeo-console) | Honest A0: presence, one decision, one artifact, capture entry and receipt log against real runtime data. |
| Q0 | Master (zeo-runtime) | Quote-domain contracts, invariants and fixtures. |
| C2 | Master (zeo-console) | Local quote desk with real persistence and export. |
| ZC1/ZC2 | separate zeocore repository | Custody foundation then Google vertical against a frozen contract. |
| R1 | Master (zeo-runtime) | Connection authority adapter; renderer remains credential-blind. |
| C3 | Master (zeo-console) | Connected quote desk. |
| C4 | Master (zeo-console) | Push-to-talk with microphone disclosure, permission denial/recovery and transcript correction. |
| D0 | both projects | November media dogfood after quote proof. |
| U11 | both projects + Operator | Signing, sandbox, update channel, XPC/background disposition and supportability. |

C0 and R0 may run concurrently after M0 because their initial path leases are disjoint,
but C1 waits for both. No Console clock starts from a draft boot brief.

## 5. Required refusal and acceptance probes

### Governance

- duplicate active Master for one project under different packet IDs refuses;
- one repository with two project Masters and disjoint leases succeeds;
- overlapping shared path, ancestor path, symlink escape and macOS case collision refuse;
- a project manifest cannot grant occupancy;
- legacy `zero-employee` effect after identity cutoff refuses;
- one compatibility verdict missing keeps a shared/protocol change unaccepted;
- CODEOWNERS approval alone cannot substitute for canonical Sparring verdicts.

### Bridge and helper

- unknown method, wrong schema version, oversized payload, duplicate request ID, timeout,
  cancellation and helper restart fail visibly and produce no effect;
- remote navigation, popup, download, undeclared URL scheme and arbitrary localhost fail;
- socket parent permissions, symlink substitution, stale socket and wrong peer refuse;
- quitting ZEO terminates the v0 helper; no orphan process remains;
- bundled renderer assets are immutable release inputs, never runtime-downloaded executable
  code.

### Surface and quote desk

- stale request, digest mismatch, unknown component and missing artifact preview disable the
  authority action while preserving readable evidence;
- two identical quote options remain distinguishable by stable identity;
- zero quotes, one quote, duplicate quotes and maximum allowed set have explicit states;
- irreversible confirmation works without voice and without pointer input;
- decision receipt binds the exact rendered digest and source evidence;
- renderer receives no raw credential and cannot directly call Google.

## 6. External primary-source ground

Accessed 2026-09-01:

- Apple, `WKScriptMessageHandlerWithReply`: request/reply bridge for JavaScript —
  https://developer.apple.com/documentation/webkit/wkscriptmessagehandlerwithreply
- Apple, `WKURLSchemeHandler`: loading resources for custom schemes —
  https://developer.apple.com/documentation/webkit/wkurlschemehandler
- Apple, `WKContentWorld`: script namespace isolation —
  https://developer.apple.com/documentation/webkit/wkcontentworld
- Apple, embedding a command-line tool in a sandboxed app —
  https://developer.apple.com/documentation/xcode/embedding-a-helper-tool-in-a-sandboxed-app
- Apple, creating XPC services —
  https://developer.apple.com/documentation/xpc/creating-xpc-services
- Apple, `MenuBarExtra` lifecycle and window style —
  https://developer.apple.com/documentation/swiftui/menubarextra
- Apple App Review Guidelines 2.5.2 and 4.2 —
  https://developer.apple.com/app-store/review/guidelines/
- Apple, `NSMicrophoneUsageDescription` —
  https://developer.apple.com/documentation/bundleresources/information-property-list/nsmicrophoneusagedescription
- GitHub, CODEOWNERS behavior —
  https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-code-owners
- GitHub, path-filtered workflow behavior —
  https://docs.github.com/en/actions/how-tos/write-workflows/choose-when-workflows-run/trigger-a-workflow

## 7. Questions Sparring must answer separately

1. H1–H5: Does the object/corpus model avoid both a rival registry and an invented third
   project?
2. H2: Is the seat uniqueness key correct, and does excluding packet ID close the
   multiple-Master defect?
3. H6–H8: Does the repository-change admission model preserve independent project clocks
   without making shared paths ownerless?
4. H9: Is Runtime semantic ownership plus mandatory Console compatibility the correct
   protocol authority split?
5. H10: Is reply-capable WebKit messaging the safer initial command bridge, with custom
   schemes restricted to resources?
6. H10: Is a supervised bundled helper acceptable for C0/C1 while XPC/background topology
   stays a measured Unit 11 decision?
7. H11–H12: Do the five-capability and eleven-component ceilings remain intact under the
   proposed app scenes and quote desk?
8. Are any of G0–U11 sequenced before a prerequisite, especially the project-identity and
   occupied-seat cutover?

Sparring may cosign, amend or strike each holding independently. No implementation release
is implied by this draft.
