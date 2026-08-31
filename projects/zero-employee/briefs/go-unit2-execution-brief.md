# Zero Employee Go — Unit 2 Execution Brief

Use this document to bootstrap a completely new implementation session. It is intentionally self-contained. The implementation agent must inspect the current repository and verify every baseline before changing code.

## Assignment

Implement Unit 2 only: Governance and Zero Employee Python 0.10.0 compatibility in https://github.com/zeroemployeeorg/zero-employee.

Unit 2 teaches the new Go runtime to understand and safely import the existing Zero Employee governance corpus, enforce its operational Git/review rules, and preserve delivery truth across disposable model contexts. It does not yet build the new organization model, proactive actor system, intelligence adapters, governed actor/fleet execution, outcome engine, ephemeral-software lifecycle, or messaging gateway.

Begin with discovery and an implementation plan. Do not write production code until the plan has been checked against the repository, the Unit 1 decision log, and the boundaries below.

## Product vision and larger program

Zero Employee is intended to become a macOS-first operating system for a zero-employee organization: one human Operator working with durable, specialized AI actors. It combines governance and execution while keeping authority, evidence, review, recovery, and communication outside model prompts. The Operator is the organization's human principal and chairman-like source of purpose, taste, appointments, capital, and material approval—not its repository operator. ZEO authenticates the human, records high-level judgments, binds them internally to exact evidence, and keeps technical decomposition, verification, and delivery execution with accountable organizational seats.

The roadmap's measurable north star is Operator independence. A normal organization must continue safe work while the human is at another job, asleep, or otherwise unavailable, and compress the matters that genuinely require human judgment into one 60–120 minute chairman window per day. Rod must not serve as message bus, actor alarm clock, retry loop, branch/worktree detective, status dashboard, or integration operator. Unit 2D removes those dependencies from developer-session and delivery continuity; Unit 4 later owns live inter-actor relay, Unit 5 owns autonomous wakes and stall handling, and Unit 11 proves the combined seven-day operating posture. The longer-term ambition is a reliable four-hour-workweek posture for economically meaningful organizations, not a promise of guaranteed revenue.

The eventual product includes:

organizations, functional cells, roles, seats, projects, and authority edges;

a personalized operator-facing Chief of Staff and Companion embodiment;

specialized actors whose intelligence can be Codex, Claude Code, or Cursor;

durable inter-actor communication, challenge, approval, and handover;

event-driven proactivity, heartbeat health, agendas, retry policy, reflection, and unattended operation;

governed repository execution using leases, branches, worktrees, evidence, and independent verification;

outcome-driven operation and ephemeral software that is retained only when explicitly promoted;

first-class WhatsApp and Telegram access.

Those capabilities arrive in later units. Unit 2 is the compatibility bridge that prevents the Go rewrite from discarding the meaning accumulated in existing Python 0.10.0 corpora.

## Governing ruling and selected approach

This execution brief operates under **RULING-379 — Go successor runtime compatibility boundary** and explicitly selects its **Approach B: successor Go runtime with a compatibility boundary**.

Python 0.10.x remains the supported canonical implementation and interpretive authority for existing Python corpora during coexistence. Unit 2 may inspect and transactionally import the overlapping compatibility semantics, then add bounded Go-native governance and delivery-continuity contracts, but it may not imply product cutover, canonical CLI replacement, Python retirement, or replacement of Python seat provisioning.

RULING-379 §§2–7 are carried here in equal or stricter form. The complete RULING-379 §6 discharge map is maintained in the governing SOW and the Units 3–11 execution brief. Unit 2 implements only its explicitly chartered compatibility, governance, and delivery-continuity boundaries; later actor provisioning, provider supervision, execution, channels, and release decisions remain blocked by their own charter and review gates.

## Current verified baseline and roadmap correction

As of 25 August 2026:

main includes merged PR #25, Go Unit 1 substrate, at merge commit a48f5b4 or a later descendant.

The Python product remains version 0.10.0 and owns the installed zeo command on PATH.

The Go module is at repository root: github.com/zeroemployeeorg/zero-employee.

Go is pinned to 1.27.

The Go binary is built as bin/zeo; it must not replace the Python console entry point during Units 1–10.

make verify is the umbrella gate. It runs Python and Go verification.

Linux CI runs the Python and portable Go gates.

Apple Silicon macOS CI runs the real launchd Unit 1 gate.

Sovereign Agent 0.7.0 remains an external compatibility/fixture source for later execution work. Do not vendor or import it into the Go product.

Before planning, verify the current versions, repository tree, CI, release fragments, and Unit 1 decision log rather than trusting the commit hash above blindly.

As of 29 August 2026, the operative Unit 2 split is:

Unit 2A — Golden compatibility and read-only inspection: complete.

Unit 2B — Transactional migration apply: complete.

Unit 2C — Go-native session, Git, review, merge, and post-merge governance gates: incomplete. A partial WIP governance skeleton was integrated into main, but that integration was not an exact-head completion verdict and cannot be cited as Unit 2C closure. Work continues in a successor PR. Unit 2C remains bounded to policy and evidence.

Unit 2D — Chairman-level Operator interface, delivery-session continuity, and lifecycle reconciliation: required. It embeds the human through external-identity binding, strategic/material decision and deliverable-judgment contracts, attention-filtered notifications, durable work packets, reconciliation, handover/resume, re-seating, and conservative collection. It does not make the Operator a coder, reviewer, Integrator, or worktree manager.

The earlier proposal to remove Unit 2D is withdrawn from the Principal roadmap. It never became operative. The controlling sequence is Unit 2A → Unit 2B → Unit 2C → Unit 2D → Unit 3. Unit 3 remains blocked until Units 2C and 2D are independently approved, merged, and post-merge verified.

## Unit 1 invariants that Unit 2 must preserve

Read these files first:

docs/decisions/go-unit1-substrate.md

docs/rulings/go-organizational-coordinator.md

docs/non-goals/R1-no-embedded-harness.md

internal/domain/

internal/store/

internal/service/

contracts/

Makefile

.github/workflows/ci.yml

The following are settled:

Immutable files and ordered event files are authority. state.json and SQLite are rebuildable projections.

Immutable records use crash-atomic exclusive installation and are never overwritten.

Unknown fields in versioned durable contracts are retained during parse and re-emission.

One coordinator owns a runtime root through a fenced advisory lock.

The Unix API uses versioned, length-prefixed JSON with bounded frames, deadlines, structured errors, owner-only permissions, and same-user peer verification.

Python stays a foreground governance CLI. Go owns the resident organizational supervisor.

The Go daemon must not invoke Python as a production dependency.

Python remains releasable and behaviorally stable while the Go line is built.

Existing Unit 1 tests and macOS gates may not be weakened or replaced with mocks.

Go package dependencies point inward toward internal/domain; filesystem, Git, process, clock, and other system effects belong behind narrow interfaces.

## Unit 2 objective

Deliver a deterministic, fail-closed compatibility layer that can:

discover a real Python 0.10.0 governance corpus;

parse and validate its durable governance objects without Python at runtime;

represent their meaning in typed Go models while preserving source identities and provenance;

produce a complete, deterministic, read-only migration inspection;

apply an explicitly inspected plan transactionally and idempotently;

rebuild a disposable governance index from authoritative files;

reproduce the work, blocker, ruling, identity, branch-gate, and review-authority semantics of Python 0.10.0;

fail closed on ambiguity, collision, corruption, unsupported authority, or identity mismatch.

Compatibility means preserving durable meaning and identifiers. It does not mean porting every Python command, internal helper, output string, typo, model prompt, or implementation detail.

## Critical organizational boundary

Python corpora currently use names such as master and sparring.

During Unit 2:

preserve those source names, durable IDs, references, and semantics;

represent legacy seat kind and provenance explicitly;

do not silently rename them;

do not infer a new hierarchy that the source corpus did not declare.

The future mapping is:

master compatibility role → Steward archetype;

sparring compatibility role → Challenger archetype.

But the complete role/cell/authority transformation belongs to Unit 3, alongside organizations, functional cells, typed authority edges, Chief of Staff, Companion profiles, and Mator. Unit 2 should expose typed compatibility records that Unit 3 can map explicitly; it should not prematurely implement the new organization design.

## Required sequencing

Implement Unit 2 as four independently reviewed slices. Do not begin a later slice until the preceding slice has been approved, merged, and post-merge verified.

### Unit 2A — Golden compatibility and read-only inspection

Deliver:

frozen Python 0.10.0 fixture capture;

Go corpus discovery;

Go read-only parsing and validation;

normalized semantic snapshots;

deterministic migrate inspect;

collision, corruption, and identity diagnostics;

semantic parity tests;

proof that inspection performs no writes.

### Unit 2B — Transactional migration apply

After Unit 2A review, deliver:

versioned migration-plan loading and validation;

transactional migrate apply;

stable source-to-target identity mapping;

idempotent re-apply;

governance index reconstruction;

crash and recovery tests for apply;

explicit recover, rollback, projection rebuild, and migration-generation GC surfaces;

Unit 2B acceptance gate.

Unit 2B migration-generation GC is limited to the owned migration target. It is not task-branch/worktree collection and must not be read as delivery-session lifecycle support.

### Unit 2C — Go-native operational-governance gates

After Unit 2B review, deliver:

versioned governance session, policy, review, authorization, pre-execution, and post-merge evidence contracts;

hermetic Git inspection and clean-tree, exact-head, ancestry, protected-trunk, and branch-policy gates;

independent-review and reviewer/self-authorization separation;

merge-settings evidence, short-lived single-use pre-execution observation, and exact merge-object certification;

immutable authorization and certification persistence with deterministic crash/concurrency recovery;

deterministic JSON CLI surfaces and stable success/refusal/internal-error classes;

complete adversarial and exact-head evidence matrix.

Unit 2C authorizes and certifies exact evidence. It does not own model-context handover, task/worktree lifecycle, background reconciliation, or cleanup.

### Unit 2D — Chairman-level Operator interface and durable delivery continuity

After Unit 2C review, deliver:

a governed human-principal/Operator compatibility identity bound to stable authenticated external subject IDs, observed logins, organization scope, and allowed chairman-level decision classes;

portfolio briefing, strategy, material-decision, appointment, budget/risk, and visible/business-deliverable review surfaces that never serialize credentials or require repository internals;

immutable candidate-presentation records that bind friendly deliverable IDs, previews/comparisons, stated business consequences, and the Operator's verbatim utterance to exact underlying artifacts/evidence without exposing commits as required human input;

APPROVE, REJECT, REQUEST_REVISION, REPRIORITIZE, APPOINT, REVOKE, and governed material-risk decisions; free-form reactions such as "looks ugly" are valid judgment evidence;

automatic judgment, interpretation-proposal, revision-request, delivery-result, and attention receipts naming the human principal, decision authority, candidate/outcome, exact internal binding, verbatim utterance, accountable follow-up seat, and effect; an interpretation always has its own ID and never rewrites what the Operator said;

a strict separation between Operator product/business judgment, independent technical readiness, and Steward/Integrator delivery execution;

durable work packets, context-independent delivery sessions, exact-SHA task lifecycle, worktree linkage, reconciliation, transactional handover/resume, stranded-risk evidence, and conservative collection;

crash/retry recovery that cannot duplicate a decision, revision request, receipt, notification, integration, or cleanup effect;

a durable, attention-filtered inbox that reconstructs missed material Operator decisions and delivery results; Unit 4 may later add live mailbox delivery without changing this evidence contract.

read-only session and delivery status that reconstructs itself from authoritative evidence, tells accountable seats where work is, and never requires the Operator to inspect local refs, remote refs, worktrees, provider UI, or chat history;

governed checkpoint, handover, resume, and re-seating requests so a disposable or idle Master cannot make the Operator the continuity mechanism; Unit 2D records and reconciles these lifecycle facts, while Unit 5 later automates time-based wake and stall policy.

the minimum provider-child invariant needed for continuity: an observed provider-native helper is attributed to its parent delivery attempt and cannot acquire actor identity, authority, ownership, or independent-review standing; scheduling and provider topology policy remain later-unit work.

External authentication proves which account controls the credential. ZEO authority separately proves that the subject maps to the human principal and which chairman-level decision is permitted. Stable numeric provider IDs are authoritative for external subjects; mutable logins are observed presentation evidence. A token, provider profile, local Git configuration, environment variable, provider session, or possession of a machine is never itself an authority grant.

The Operator is not asked to evaluate a PR, check CI, identify a function, choose a SHA, inspect a worktree, or diagnose a defect. Unit 2C exact-head machinery is consumed by an authorized Steward/Integrator. The Operator sees the candidate result and business consequences; ZEO and accountable seats preserve the technical chain underneath.

Unit 2D is still a compatibility/control-plane layer. It does not introduce Unit 3 organizations, cells, general actor identities, Chief of Staff, Companion profiles, typed organization-wide authority edges, the resource/value controlling model, Loopie Louie scheduling, or provider fan-out policy. Unit 3 migrates the human-principal/Operator compatibility binding into the canonical organization model.

## Discovery work required before implementation

Inspect the Python 0.10.0 implementation and tests, including at minimum:

src/zero_employee/core.py

src/zero_employee/cli.py

src/zero_employee/migrate.py

src/zero_employee/seats.py

src/zero_employee/session.py

src/zero_employee/git_session.py

src/zero_employee/workspace.py

src/zero_employee/cost.py

the kosten, waste_report, restaufwand, soll_ist, ABWEICHUNG_CODES, and nutzwertanalyse implementation/tests in src/zero_employee/core.py and tests/;

src/zero_employee/schemas/

corpus/project/board/triage/ruling/session/identity/branch-gate tests;

the grandfather manifest and scaffold templates when they affect durable interpretation.

Produce an inventory before coding:

| Concern | Python authority | Durable inputs | Derived outputs | Go destination | Compatibility rule |
| --- | --- | --- | --- | --- | --- |
| corpus discovery | identify exact functions | roots and markers | discovered corpus | internal/governance | same selected corpus or explicit conflict |
| SOWs | identify schema/parser | Markdown/frontmatter | work and blocker semantics | typed compatibility model | preserve IDs and state meaning |
| rulings | identify schema/parser | Markdown/frontmatter | decisions/resolution links | typed compatibility model | preserve addressing and links |
| seats and identity | identify implementation | seat files/config/Git identity | launch/review authority | typed compatibility model | fail closed on ambiguity |
| sessions/projects | identify implementation | session/project records | bindings and state | typed compatibility model | preserve references |
| Git gates | identify implementation | branch/repository state | admit/refuse decisions | governance Git port | semantic parity |
| GC | identify implementation | owned resources and evidence | safe deletion candidates | governance GC port | delete only proven-owned safe targets |

Do not assume that a CLI presentation string is the domain contract. Trace behavior back to schemas, durable files, and tests.

## Golden-fixture protocol

Create compat/python/ for compatibility material only. No production Go package may import or shell out to Python.

Recommended structure, adjustable after discovery:

```
compat/python/0.10.0/
├── README.md
├── manifest.json
├── corpora/
│   ├── minimal/
│   ├── representative/
│   ├── legacy-dark/
│   ├── collisions/
│   └── invalid-identity/
├── expected/
│   ├── discovery.json
│   ├── governance-snapshot.json
│   ├── worklist.json
│   ├── blockers.json
│   ├── rulings.json
│   ├── identities.json
│   └── gates.json
└── capture/
    └── capture.py
```

Fixture requirements:

Include at least one sanitized real 0.10.0 corpus, not only hand-built examples.

Preserve the files and Git topology required to reproduce semantics.

Remove secrets, personal data, credentials, remotes containing tokens, and irrelevant large artifacts.

Record the exact Python package version, source commit, capture command, fixture digest, and normalization rules.

Capture structured semantic data, not terminal color, incidental ordering, temporary paths, timestamps, or prose layout.

Commit captured outputs. CI must consume them without installing or invoking Python as part of Go production behavior.

If a necessary Python command lacks structured output, add a compatibility-only capture helper that calls Python library functions. Do not change public Python behavior merely to make Go easier.

Golden regeneration must be explicit; ordinary tests must never rewrite goldens.

A golden update must produce a visible diff and require a release fragment or decision note explaining semantic changes.

The fixture manifest should hash every authoritative input and expected output. Traversal order and JSON emission must be deterministic.

## Go package boundaries

Unit 2 may add only packages required for its functionality. Preferred shape:

```
internal/governance/          corpus discovery, compatibility models, parsing, validation
internal/governance/git/      read-only Git facts and governance gate evaluation
internal/migration/           inspect/apply plans and source-target mapping
compat/python/                committed fixtures and capture tools; never production imports
contracts/                    versioned migration/snapshot schemas and fixtures
```

Do not create empty packages for later units. Do not put corpus rules into cmd/zeo or internal/service. The CLI and Unix API should translate requests into package calls.

Use Unit 1 typed IDs where they genuinely own the concept. Introduce a new typed ID only with its actual Unit 2 model. Do not predeclare the Unit 3 identifier universe.

## Compatibility models

Exact fields should be derived from Python schemas, but the Go design must distinguish:

source file identity and content digest;

source schema/version/genre;

durable object identity;

object kind;

declared and normalized state;

project/stream/session relationships;

predecessor/successor and resolves/resolved-by relationships;

requested-by and accountable-seat identity;

blockers, open questions, commitments, and rulings;

source location and provenance;

legacy or grandfathered status;

unknown fields retained verbatim for re-emission;

validation diagnostics with stable codes.

Do not collapse missing, explicitly empty, invalid, inherited, and unknown values into the same Go zero value. Compatibility often depends on that distinction. Use explicit presence types or raw-field retention where necessary.

Parsing must be deterministic and bounded. Defend against path traversal, symlink escape, duplicate IDs, duplicate keys, malformed frontmatter, oversized files, invalid UTF-8 where relevant, and inconsistent cross-references.

## Semantic snapshot

Define a versioned, deterministic semantic snapshot used only as a compatibility/evaluation surface. It should answer:

What work exists?

Which work is active, blocked, waiting, accepted, superseded, or invisible/legacy?

Why is it blocked?

Which ruling or decision resolves each question?

What predecessor/successor relationships exist?

Which seat, session, project, stream, and repository own the work?

Which identity may execute, challenge, review, or approve?

Which branch/repository conditions admit or refuse action?

Which records are preserved but unsupported?

Which contradictions or collisions prevent migration?

Sort by stable domain keys. Exclude timestamps and absolute temporary paths unless they are themselves semantically material.

The Go snapshot need not match Python JSON bytes. Normalize both sides and assert domain equivalence field by field.

## migrate inspect contract

Add the command to the Go binary:

```
bin/zeo migrate inspect --source PATH [--format json] [--output FILE]
```

Requirements:

Default behavior writes the report to stdout only.

--output is the only permitted inspection write and must use atomic replacement. It may not be located inside the source corpus unless explicitly allowed by a future ruling; Unit 2 should refuse that by default.

Inspect must not mutate the source tree, Git index, Git refs, worktrees, runtime root, SQLite index, file modes, extended attributes, or mtimes.

Inspection output is deterministic for unchanged inputs.

Every discovered source object receives one disposition:

preserve

transform

skip

conflict

unsupported

Every non-preserve disposition includes a stable reason code and human-readable explanation.

Conflicts and unsafe ambiguity make the plan non-applicable and produce a nonzero CLI exit status while still returning the full report.

Unsupported but safely preservable data must be retained and reported, not silently dropped.

The report includes source-root identity, Git commit/dirty status when applicable, manifest digest, source counts, target counts, warnings, conflicts, and plan digest.

Paths in persisted plans are corpus-relative wherever possible.

Define and validate a JSON Schema for the inspection plan. Unknown future fields must round-trip.

Suggested stable diagnostic families:

```
discovery.*
schema.*
identity.*
collision.*
reference.*
git.*
authority.*
unsupported.*
integrity.*
```

Do not make human prose the only machine-readable diagnostic.

## migrate apply contract

Implement only in Unit 2B after Unit 2A review:

```
bin/zeo migrate apply --plan PLAN --runtime-root PATH
```

Requirements:

Apply consumes the exact inspected plan; it does not silently reinspect and apply a different source state.

Recompute and verify source and plan digests before writing. Refuse if the source changed.

Refuse a plan containing conflicts, unsafe unsupported records, ambiguous identities, or invalid authority.

Never modify the Python source corpus in place.

Write normalized authoritative records under the selected Go runtime root.

Use staging plus atomic installation. A crash may leave an explicit staging/recovery record, never a half-declared successful migration.

Persist a versioned migration receipt containing plan digest, source manifest digest, target manifest digest, counts, preserved IDs, warnings, timestamps, and tool version.

Reapplying the same plan returns the existing validated receipt and changes no authoritative bytes.

A different plan for the same source requires an explicit successor migration; never overwrite history.

Rebuild SQLite entirely from authoritative imported files.

Imported unknown fields and unsupported-but-preserved records survive inspection, apply, index rebuild, and re-export.

Migration failure leaves the previous accepted generation readable and authoritative.

Do not use copy-and-delete as a substitute for atomic generation activation. Define the generation/current-pointer mechanism explicitly and test its crash boundaries.

## Governance behavior to port in Unit 2C

Port semantics, not Python structure, for:

corpus and project root discovery;

SOW/ruling validation relevant to work and decisions;

session and project bindings;

repository and branch invariants;

master/sparring launch identity checks;

reviewer identity separation;

protected-trunk and dirty-tree refusals;

exact-head merge authorization and post-merge certification.

Safety rules:

Identity ambiguity fails closed.

The executing identity cannot satisfy an independent-review requirement.

Never mutate protected trunk to repair compatibility.

Read-only evaluation and mutating persistence/certification must be separate interfaces.

Git commands use argument arrays, explicit repositories, bounded output, timeouts, and sanitized environments.

Tests must cover repositories with spaces, detached HEAD, missing remotes, dirty trees, stale refs, ambiguous Git identities, and multiple worktrees.

## Unit 2D delivery-session and Operator doctrine

The governing rule is:

A SOW describes intent. Git reachability and immutable ZEO receipts determine delivery truth.

Keep these concepts distinct:

model/chat context — disposable;

Master process — disposable;

Master occupancy — replaceable and fenced;

delivery session — durable;

coherent concern — durable responsibility and acceptance boundary;

task delivery record — durable;

branch/worktree — recoverable execution resource;

commit and remote reachability — delivery evidence.

Task delivery states are assigned, working, checkpointed, submitted, accepted, integrated, proposed, merged, and abandoned. Resource disposition (allocated, retained, eligible_for_collection, collected) is separate and cannot rewrite delivery history. Ambiguous words such as done or complete are not authoritative lifecycle states.

The compatibility owner owns a coherent concern rather than a directory, but Unit 2D grants no implicit repo-wide authority. Initial scope and every approved expansion are durable evidence. A provider-native subagent, if observed in legacy activity, is not an independent task owner, reviewer, seat, or authority source.

STRANDED is an orthogonal risk flag, not a sixth mutually exclusive branch state. A branch may be both LIVE and stranded when its relevant commits are unreachable from every governed remote ref. Tests must mutation-check loss and restoration of remote reachability while preserving the lifecycle classification.

Unknown branches and worktrees are foreign. A ZEO-looking name is never ownership evidence and no foreign resource may be silently adopted or mutated.

Unit 2D collection requires positive ownership, containment, cleanliness, terminality, remote recoverability, ended occupancy, retention expiry, and a fresh matching plan. Apply must revalidate every fact and refuse without mutation if the plan is stale. Automatic force removal and git branch -D remain prohibited.

Operator judgments use the same evidence discipline without turning the human into the execution mechanism. An external credential authenticates a subject but does not grant operational authority. ZEO resolves the stable subject ID, checks its governed human-principal binding and decision class, presents a business/visible candidate, and persists the exact utterance against an immutable internal artifact/evidence binding with no rubric, scoring form, or diagnostic demand. Any interpretation is a separately identified proposal referencing that judgment. It may create a revision request but cannot become what the Operator "really meant" by mutation. A changed mind creates a successor judgment receipt. The accountable Steward translates rejection or vague feedback into work; the authorized Integrator consumes Unit 2C to execute delivery. A direct Operator action in GitHub is out-of-band evidence to reconcile, not a normal ZEO workflow or a completion predicate.

Unit 2D does not implement the final controlling model. Migration/discovery must nevertheless preserve the Python lineage's raw cost and controlling declarations and record their provenance. Later units may reuse the semantics of estimate labeling, Restaufwand trend, Soll/Ist, and coarse variance, but must not port prose-parsed self-declaration as canonical runtime truth. Tokens are resource evidence, never business value or an acceptance predicate.

The proposed two-ledger/anti-Goodhart doctrine and ZEO-owned execution-topology doctrine require separate filed rulings and later-unit charter gates. They do not authorize additional Unit 2D implementation. Unit 2D's only provider-topology obligation is the already-required minimum invariant: a provider-native child cannot acquire durable identity or authority, and provider death cannot erase the parent attempt or its recovery ground.

## Unix API and daemon integration

Expose only the minimum Unit 2 methods needed for inspection, apply, and status. Preserve Unix API versioning and frame/security rules.

Long-running migration work must not block daemon health/status handling. If apply is synchronous in Unit 2, bound it and report explicit progress/state. Do not invent the later actor scheduler.

The Go CLI should also be usable directly for deterministic fixture tests without requiring a resident daemon when doing so does not weaken fencing or authority. Choose one execution path and document why.

## Explicitly out of scope

Do not implement or scaffold:

the Unit 3 organization graph, cells, Chief of Staff, Companion, Mator onboarding, or Steward/Challenger transformation;

actor instances, Unit 4 mailboxes, inter-actor relay, organizational handovers, or general organizational approvals;

heartbeat, agendas, event wakes, retry/backoff, reflection, proactive reporting, or board monitoring;

resource/value ledgers, Soll/Ist automation, variance policy, Wirtschaftlichkeit gates, or Loopie Louie refinement rounds;

live Codex, Claude Code, or Cursor adapters;

ZEO/provider execution-topology scheduling, delegation-depth policy, or runtime-native fan-out;

provider resume or provider-volume event journals;

outcome decomposition and verification;

governed actor/fleet execution admission, repository leases, developer delivery-session worktrees, Keychain, capability invocation, or worker backends;

ephemeral-software capsules and promotion;

WhatsApp, Telegram, rooms, voice notes, or channel delivery;

Homebrew, signing, notarization, upgrade/rollback, or final product installation;

Sovereign Agent 0.7.0 fleet import beyond fixtures explicitly required by an approved Unit 2 compatibility decision.

Do not refactor unrelated Python code. Do not change Python CLI output or behavior unless a separately justified compatibility defect is found and approved.

## Unit 2A acceptance gate

All of the following are required:

Capture and commit a sanitized real Python 0.10.0 corpus fixture with provenance and hashes.

Generate committed normalized Python semantic snapshots.

Inspect the fixture twice and produce byte-identical canonical JSON.

Verify source-tree bytes, modes, mtimes, Git status, refs, and index are unchanged by inspection.

Demonstrate semantic parity for work, blockers, rulings, relationships, seat/session/project ownership, branch gates, and review identity.

Preserve unknown fields through parse and re-emission tests.

Detect duplicate IDs, path collisions, broken references, malformed records, source mutation, unsupported genres, and ambiguous identities with stable diagnostics.

Keep all Unit 1 and Python verification green.

Pass go test -race ./... on Linux and macOS.

Produce a Unit 2A decision log documenting source authority, normalization rules, compatibility limits, and remaining Unit 2B risks.

Then stop for review. Do not implement apply in the same unreviewed step.

## Unit 2B acceptance gate

After Unit 2B:

Import a real Python 0.10.0 fixture using an inspected plan.

Apply the same plan twice and prove the second application changes no authoritative bytes and returns the same validated migration truth.

Kill the process at each apply durability boundary and prove recovery selects either the previous generation or the completely installed new generation—never a mixture.

Delete index.db, rebuild it, and reproduce the same imported object and work-state set.

Produce the same imported work, blocker, ruling, identity, and relationship semantics as the Python snapshot.

Preserve all durable source identifiers and provenance.

Prove migrate inspect never changes the source corpus.

Prove corrupted, unowned, symlinked, or semantically invalid migration generations cannot be activated, certified, restored, rebuilt, or rolled back.

Prove migration-generation GC refuses without mutation unless the current generation and every deletion candidate have positive ownership, containment, integrity, terminal-state, and rollback-protection evidence.

Keep Python 0.10.0 packaging and the installed Python zeo entry point unchanged.

Keep Unit 1 portable recovery and real macOS launchd gates green.

Add the Unit 2B decision log and release fragment, then stop before Unit 2C.

## Unit 2C acceptance gate

Unit 2C must prove that a fresh, exact-head, independently reviewed merge authorization can be persisted and later certified only for the actual two-parent merge commit landed on the protected branch first-parent lineage. It must fail closed for stale or mismatched repository/PR/base/head/target/strategy/settings evidence, reviewer self-authorization, provider failure, unsupported merge shape, conflicting receipt reuse, tamper, symlink, concurrency, or crash.

The pre-execution observation is valid at the provider merge event:

```
issued_at <= merged_at <= expires_at
```

Certification has a separate bounded-delay policy and append-only single-use record keyed by the pre-execution receipt ID. Then stop for independent review. Do not add delivery-session continuity to the Unit 2C implementation PR.

## Unit 2D acceptance gate

Unit 2D must prove all of the following:

Operator enrollment resolves a stable fake external numeric subject and observed login without exposing credentials or depending on Git author configuration.

A wrong, unknown, revoked, or organization-ineligible identity refuses before any decision, receipt, delivery, or notification mutation.

The Operator receives a candidate as a preview/comparison plus outcome, resource allowance, deadline, risk, and accountable-seat context—not as a PR, SHA, function, test log, worktree, or taste rubric.

"Looks ugly" is captured verbatim at zero additional interaction cost as a valid product-level rejection bound to the exact candidate and creates one immutable revision request assigned to the accountable Steward; Rod is not asked to score dimensions, diagnose, or supervise the repair.

Every interpretation carries its own ID and the source-judgment ID, contains no fabricated numeric taste dimensions, and remains a proposal. Contradictory or changed preferences create successor receipts while preserving the predecessor; the compatibility layer asks at most one genuinely material clarification rather than silently rewriting history.

Operator approval binds internally to the exact candidate artifact/evidence version but cannot satisfy independent technical review, security, verification, or exact-head governance.

Once technical and product predicates pass, an authorized Steward/Integrator—not the Operator—composes Unit 2C evidence and executes/certifies the exact delivery. Head races, obsolete approvals, failed checks, wrong targets, or provider failures refuse without asking Rod to resolve them.

Decision, interpretation, revision, delivery, and notification events share durable idempotency keys. Crash/retry produces no duplicate judgment, work request, merge, receipt, or attention event.

The Operator receives only material outcome/deliverable/decision notifications by default; Master, Sparring, and Integrator retain technical drill-down evidence.

Delivery sessions survive Master context/process replacement. Every owned task is classified, every valuable checkpoint is remotely recoverable, and handover/resume reconstructs exact session/task/integration state from Git and receipts.

Reconciliation reports local-only work, obsolete approvals, accepted-head drift, dirty retained worktrees, foreign resources, and SOW/Git disagreement without silently adopting or mutating anything.

Collection uses a reviewed plan and deletes only proven-owned, clean, terminal, recoverable, retention-expired resources; mutation tests restore every omitted predicate and prove refusal.

After a Master context disappears, the successor reconstructs the same delivery session, outstanding task dispositions, exact checkpoints, review state, and next actions without Rod relaying a handover or searching Git/GitHub.

A simulated idle Master is durably classified and surfaced to an accountable technical seat with a lawful wake/re-seat action; the compatibility layer never asks Rod to chase the actor or diagnose the inactivity. Time-driven autonomous enforcement itself remains Unit 5 scope.

The acceptance report records Operator relays, manual wakeups, repository inspections, and delivery-state investigations; all four are zero for the Unit 2D scenario.

Then stop for exact-head independent review. Unit 3 remains blocked until this gate and the complete Unit 2 gate close.

## Complete Unit 2 acceptance gate

Unit 2 closes only after the accepted Unit 2A and Unit 2B evidence remains valid and Units 2C and 2D each pass their gates, receive exact-head independent approval, merge normally, and pass their default-branch post-merge gates.

## Testing expectations

Use table-driven tests and fault injection. At minimum cover:

empty, minimal, representative, legacy, corrupt, and adversarial corpora;

nested projects and multiple declared roots;

symlinks and path traversal attempts;

duplicate IDs across files and projects;

unknown fields and future schema values;

missing vs empty fields;

cross-reference cycles and broken links;

legacy/grandfathered records;

deterministic traversal under randomized filesystem creation order;

dirty and clean Git states;

detached HEAD and missing remote;

identity mismatch and executing/reviewer identity collision;

authenticated external subject versus governed human-principal/Operator binding mismatch;

product judgment versus technical-readiness versus Integrator-execution separation;

vague and contradictory Operator preference revision;

attempted mutation of a raw utterance, interpretation without a source judgment, and fabricated numeric taste dimensions;

imported Python token/cost declarations mislabeled as observed value;

stale exact-head merge races below the Operator surface;

duplicate intent/merge/certification/notification replay;

context replacement, handover/resume, remote checkpoint, stranded-risk, and conservative-collection matrices;

inspect output-file failure without source mutation;

apply crash before staging, during staging, before activation, after activation, and before receipt acknowledgment;

index deletion and reconstruction;

repeated inspect/apply;

secret canaries absent from diagnostics, logs, plans, snapshots, receipts, and index.

Tests must assert behavior and durable bytes, not only function return values.

## Verification commands

The final implementation plan should identify exact commands after inspecting the Makefile. Expected umbrella commands include:

```
make verify-python
make verify-go
make verify
make go-unit1-gate-macos
```

Add narrowly named Unit 2 gates if useful, but keep make verify as the required umbrella. CI must not consider a green Python-only or Linux-only run sufficient.

## Deliverables

Unit 2 should ultimately provide:

production Go governance compatibility packages;

versioned migration and semantic-snapshot schemas;

sanitized Python 0.10.0 golden corpora and normalized outputs;

explicit golden-capture tooling;

bin/zeo migrate inspect;

bin/zeo migrate apply after Unit 2A review;

deterministic semantic comparator;

governance index reconstruction;

Unit 2C Git/review/authorization/merge/post-merge governance behavior;

Unit 2D chairman-level Operator judgment, candidate/evidence binding, attention filtering, durable delivery sessions, reconciliation, handover/resume, evidence inbox, and conservative collection;

fault-injection and parity tests;

Unit 2A, 2B, 2C, 2D, and final Unit 2 decision logs;

release fragments;

updated operator/developer documentation.

## Implementation conduct

Inspect first and state evidence-backed assumptions.

Present the proposed file/package tree, contracts, fixture matrix, and test matrix before coding.

Identify contradictions between this brief, current repository doctrine, and actual Python behavior. Do not resolve material contradictions silently.

Preserve unrelated user changes and existing Python behavior.

Use small commits with one coherent purpose.

Do not weaken tests to accommodate the port.

Treat migration as a security and authority boundary, not merely format conversion.

Never describe configured, parsed, or indexed state as operational execution.

Stop after every Unit 2 slice for independent review, merge, and post-merge verification. Unit 3 begins only after Unit 2D and complete Unit 2 closure.

## First response required from a new Unit 2 implementation session

The new implementation session should not immediately write code. It must identify the active slice from merged evidence and provide:

verified current repository/version/CI baseline;

a map of Python 0.10.0 durable authorities and relevant tests;

the proposed package and file layout for only the active slice;

the versioned contract and authority model for that slice;

the exact mutation/no-mutation and recovery boundaries;

the valid, invalid, adversarial, crash, concurrency, and mutation-test fixtures;

the focused and full test/CI matrix;

open questions that genuinely require a product decision;

explicit confirmation that later Unit 2 slices and Units 3–11 will not be implemented yet.

Once that plan is reviewed and approved, execution may begin.
