---
sow: zero-employee-go
n: 1
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: 2026-08-25
updated: 2026-08-29
genre: sow
done_when: "make acceptance-macos exits 0 on a clean macOS 14+ Apple Silicon host and produces a verified outcome receipt"
restaufwand: "11 implementation units"
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/zero-employee
requested_by: Rod
ledger:
  - claim: "Go host can import and preserve a zero-employee 0.10.0 corpus"
    state: PLANNED
  - claim: "Actors execute bounded turns through Claude Code, Codex, and Cursor adapters"
    state: PLANNED
  - claim: "An outcome reaches ACCEPTED only through independent evidence and verification"
    state: PLANNED
  - claim: "Temporary code is isolated, receipted, and deleted or explicitly promoted"
    state: PLANNED
  - claim: "Every organization has a personalized Chief of Staff who is its human-facing organizational interface"
    state: PLANNED
  - claim: "Specialized functional cells coordinate through durable organizational objects rather than chat-session choreography"
    state: PLANNED
  - claim: "The organization wakes, retries, reconciles, improves, and reports material changes without operator prompting"
    state: PLANNED
  - claim: "Qualitative Operator judgment is captured verbatim at zero interaction tax and translated into accountable work without forcing technical diagnosis"
    state: PLANNED
  - claim: "Resource consumption and demonstrated value remain separate receipt-backed ledgers"
    state: PLANNED
  - claim: "ZEO owns provider-neutral execution topology and bounded refinement rather than delegating organizational fan-out to a runtime"
    state: PLANNED
  - claim: "WhatsApp and Telegram are first-class governed access surfaces rather than transcript-bound agent sessions"
    state: PLANNED
---

# SOW-01: Zero Employee — Go outcome runtime

## Executive decision

Build Zero Employee 1.0 as a macOS-first Go modular monolith that combines the present governance plane and execution plane in one local, durable application.

Zero Employee owns the organization: outcomes, actors, functional cells, projects, authority, policy, decomposition, scheduling, mailboxes, communication rooms, workspaces, approvals, evidence, verification, recovery, learning, and software lifecycle. Claude Code, Codex, and Cursor supply intelligence through replaceable runtime adapters. They are not the organization and they never become the source of truth.

The product is not "another coding agent." It is an operating system for a zero-employee organization:

A human declares an outcome. The organization assembles governed actors, lets them create and use temporary software, evaluates evidence, and continues until the outcome is accepted, blocked, cancelled, or its budget expires.

Every organization also has a personalized human-facing Chief of Staff. The Chief of Staff is the operator's durable relationship with the organization: it receives requests, routes work, monitors commitments, synthesizes status, and interrupts the operator only when attention is valuable. The character, name, voice, appearance, and relationship style through which that actor is experienced form its Companion layer. In Rod's organization, the actor is Mator, Mator occupies the Chief of Staff seat, and the Companion is the familiar Mator Clawson character.

The Chief of Staff is not automatically the general manager of every function. Small organizations may assign the same actor to both Chief of Staff and General Manager seats initially, but those are separate authorities and can be split as the organization matures.

The existing Python projects are inputs, not runtime dependencies:

zero-employee 0.10.0 is the governance compatibility baseline.

sovereign-agent 0.7.0 is the execution and fleet compatibility baseline.

sovereign-agent remains the readable, educational Python implementation.

zeocore remains the capability-contract layer. Go consumes stable manifests and receipts; it does not import Python packages or duplicate every integration.


### Governing rulings

This SOW operates under **RULING-379 — Go successor runtime compatibility boundary** and explicitly selects its **Approach B: successor Go runtime with a compatibility boundary**.

The intended destination is a broader Go organizational runtime with a strict compatibility boundary for inspecting, importing, auditing, coexisting with, and rolling back existing Python 0.10.x corpora. During coexistence, Python 0.10.x remains the supported canonical implementation and interpretive authority for existing Python corpora. Nothing in this SOW authorizes product cutover, destructive corpus migration, canonical CLI replacement, Python retirement, or modification of Python seat provisioning.

RULING-379 §§2–7 are carried here in equal or stricter form. Every later capability remains blocked until its owning unit receives a filed charter, independent scope review, bounded implementation, exact-head approval, authorized merge, and post-merge verification.

#### RULING-379 §6 discharge map

RULING-379 §6 reserves Go actor provisioning and intelligence-runtime supervision for later explicit design and ruling. Its minimum concerns are discharged as follows:

| RULING-379 §6 concern | Roadmap discharge |
| --- | --- |
| Coexistence with Python seat provisioning | Standing constraint through Units 2–11. Unit 2 may not invoke, modify, wrap, duplicate, or replace Python `zeo seat launch`; later units may consume compatibility evidence but cannot imply cutover. |
| Cutover decision | No implementation unit performs cutover automatically. Unit 11 produces release, migration, rollback, and coexistence evidence; a separate post-Unit-11 Operator-authorized cutover ruling is required. |
| Actor/seat identity mapping | Unit 3 defines canonical actors, seats, assignments, compatibility aliases, and authority mapping. Unit 4 separately defines fenced live actor instances; provider sessions and helpers remain non-actors. |
| Credential boundaries | Unit 6 defines adapter credential/redaction boundaries and sanitized provider launch. Unit 7 owns Keychain-backed credential leases and capability-specific access. Secrets never become organizational evidence. |
| Workspace lifecycle | Unit 2D owns developer delivery-session reconstruction, handover/resume, stranded-risk evidence, and conservative collection. Unit 7 owns governed actor/fleet worktree and branch leases, scope amendment, reconciliation, and cleanup. |
| Provider authority | Unit 3 supplies organizational actor/seat authority. Unit 6 proves providers are replaceable capabilities and observable runtime evidence, never actors or authority sources. Unit 7 requires organizational admission before provider or worker effects. |
| Retry/resume evidence | Unit 2D owns delivery-session resume and re-seating evidence. Unit 5 owns retry taxonomy, budgets, wakeups, and stall recovery. Unit 6 revalidates authority, workspace, and capability on provider resume or replacement. |
| Rollback | Unit 2B owns transactional compatibility-import rollback. Unit 6 owns provider cancellation/replacement without organizational identity loss. Unit 7 owns execution/effect reconciliation and reversible workspace disposition. Unit 11 owns product upgrade/rollback evidence. None of these constitutes cutover. |
| Retirement or continued support of Python seat provisioning | Unit 11 must report coexistence and migration evidence but may not decide retirement. Continued support, replacement, or retirement requires the same separate post-Unit-11 cutover ruling. |

The Unit 2D chairman/Operator binding is a human-principal authentication, judgment, attention, and continuity surface under the Operator-control-plane decision of 2026-08-29. It is not Go actor provisioning and does not consume or bypass RULING-379 §6's reserved actor-provisioning authority.

## Problem

The current system contains most of the right primitives but they are split across two Python products and still require an operator to animate the organization.

zero-employee 0.10.0 already provides a Git-backed governance corpus, intake, SOWs, rulings, boards, triage, seats, a durable relay, Master sessions, worktrees, GitHub review closure, execution receipts, a narrow Codex supervisor, and a guarded seat launcher that verifies identity before registering and launching a runtime. Its own documentation is explicit that seat names are roles rather than live actors, the relay is a mailbox rather than a live connection, and the operator must still animate the sessions.

sovereign-agent 0.7.0 already provides the execution substrate: session directories, forward-only state, tickets, SHA-256 manifests, atomic filesystem IPC, session locks, capability registries, durable approvals and concurrency leases, provider-normalized events, native Claude Code and Codex CLI adapters, governed execution requests and receipts, a local Unix-socket service, heartbeats, coordinator fencing, Docker/Podman/SSH workers, fail-closed placement and reservations, secret leases, network-enforcement evidence, content-addressed artifacts, and reconciliation without last-write-wins.

The split and the current two-seat repository model create six product failures:

Governance can describe work without continuously causing it to execute.

Execution can run agents without owning the full organizational outcome loop.

Provider sessions can impersonate roles, but independently opened sessions do not automatically become addressable, supervised actors.

Master and Sparring are treated as the organization rather than two reusable execution-and-challenge archetypes.

Projects do not yet draw on durable specialized functions such as procurement, pricing, marketing, inventory, finance, and customer service.

The operator remains the scheduler, messenger, retry loop, cleanup process, and status dashboard.

The Go application closes that gap by becoming the durable parent process around the intelligence runtimes.

## Operator-independence north star

Zero Employee succeeds only when the human principal is no longer the organization's nervous system. The Operator must not relay messages between seats, wake inactive actors, poll workers for status, reconstruct work from branches and worktrees, discover stale approvals, or remain at a desk so execution continues. Those are organizational responsibilities owned by Zero Employee, the Chief of Staff, Supervisor, accountable Stewards, Integrators, and other governed seats.

The first production target is one bounded chairman session of 60–120 minutes per day, with the organization continuing safe, useful work throughout the rest of the working day and overnight according to policy. The longer-term product ambition is to make a reliable four-hour-workweek operating posture attainable: a human can hold a separate full-time job, govern one or more zero-employee organizations on the side, and spend scarce attention on strategy, relationships, taste, capital, material risk, and business-facing acceptance rather than coordination mechanics.

This is an economic ambition as well as a usability goal. Zero Employee should make it possible for such organizations to pursue meaningful six- or seven-figure annual revenue, or to fund passion projects that would not justify conventional staffing. The software does not guarantee revenue. It must instead expose verifiable economic outcomes—revenue, margin, cash, service, risk, deadlines, and customer commitments—and prove how much human attention was required to produce them.

Routine operation therefore targets:

zero Operator-carried inter-seat messages;

zero manual wakeups, heartbeat chasing, or "where is the work?" investigations;

zero required Operator Git, GitHub, branch, worktree, CI, or code-review operations;

autonomous recovery or governed escalation for every detected stall, crashed runtime, missed delivery, and stale execution claim;

one coalesced portfolio briefing per configured decision window, plus only genuinely material time-critical exceptions;

continuation under delegated authority while the Operator is unavailable, with safe waiting only when a decision truly exceeds that authority.

The Chief of Staff must present every exceptional request as a chairman decision: the business question, options, recommendation, consequence, deadline, accountable seat, and safe default if no answer arrives. Technical evidence remains available for accountable seats and audit, but is never homework assigned to the Operator.

## Desired invariant

At every point, Zero Employee can answer from durable local state—without reading a chat transcript:

What outcome are we pursuing, for whom, by when, and how is success measured?

Which functional cell owns it, which project assembles the work, and which seat is singly accountable?

Which actors exist, what authority do they hold, and which runtime currently supplies each actor's intelligence?

Who is the operator's Chief of Staff, how should that Companion communicate, and which matters deserve interruption?

What is runnable now, blocked, awaiting approval, or awaiting verification?

What is each actor's next wake condition, last material progress, retry state, and next committed action?

Which process, provider session, worktree, branch, capability, credential lease, and budget belong to each execution?

What evidence supports every claimed result?

What resources were planned and actually consumed, which mandate/attempt/delivery bears them, and which variances explain the difference?

What value evidence was demonstrated separately from resource consumption, and what remains only a hypothesis?

How many minutes of Operator attention, manual relays, manual wakeups, and material interruptions did the organization consume?

Which software is disposable, which was retained as an artifact, and which was deliberately promoted into a reusable capability?

Can the organization restart after the terminal closes, the provider exits, or the Mac reboots?

An actor's statement that work is complete is never sufficient. An outcome becomes ACCEPTED only after its acceptance predicates have been evaluated and an independent verifier has signed an outcome receipt.

## Product principles

### 1. Outcomes are the root object

Tasks are implementation details. The durable hierarchy is:

Outcome → Mission → Execution → Evidence → Outcome receipt

Every mission and execution must cite an outcome. Work without an outcome is refused or explicitly classified as exploration with a time-to-live.

An outcome contains:

beneficiary and desired state;

measurable acceptance predicates;

deadline or review cadence;

resource envelopes for money, provider/model tokens, time, concurrency, Operator attention, and side effects;

required value evidence, kept distinct from the resource ledger;

allowed repositories and capabilities;

approval policy;

evidence requirements;

cancellation conditions;

owner—the human who may change the outcome, not the agent asked to achieve it.

### 2. The human Operator governs the organization without becoming its worker

The Operator is the human principal, owner, and chairman-like source of purpose—not a repository operator, technical reviewer, debugger, project manager, or universal approver. Zero Employee succeeds when the Operator spends attention on strategy, customers, relationships, capital, priorities, appointments, risk appetite, and the quality of externally meaningful results while the organization owns the weeds.

The Operator may say "looks ugly," "tastes bad," "I do not like this," "make it more premium," "we should pursue this market," or even give preferences that conflict with an earlier preference. Those are valid principal judgments. The Operator is not required to identify a function, failed test, component, CSS rule, model prompt, worktree, commit, root cause, rubric, or numeric score. ZEO preserves the utterance verbatim against the exact candidate shown. The Chief of Staff and accountable Steward create separately identified interpretation proposals, business hypotheses, and revision requests; they never rewrite the utterance or silently promote an inferred dimension into Operator doctrine. A changed mind creates a new judgment receipt rather than mutating history. Technical diagnosis and implementation remain below the Operator boundary.

Three acceptance layers remain separate:

TECHNICAL READINESS   independent tests, review, verification, security
PRODUCT JUDGMENT      Operator accepts/rejects a visible or business result
DELIVERY EXECUTION    authorized Steward/Integrator publishes or merges

Operator product judgment cannot substitute for technical readiness. Technical readiness cannot decide whether Rod likes a visual, message, application, product behavior, commercial offer, or final deliverable. The Steward/Integrator—not the Operator—executes exact-head repository effects once all required layers are satisfied.

An external credential authenticates a human subject; it does not grant operational authority. ZEO maps the stable provider subject to the human principal and a narrowly governed chairman/Operator role whose actions include setting direction, appointing accountable seats, allocating budgets, approving material risks, and accepting or rejecting business-facing deliverables. It does not include inspecting code, approving code review, choosing a merge SHA, bypassing gates, or operating worktrees.

The first control surface may be CLI, but it is portfolio- and deliverable-oriented. Later, the Chief of Staff, WhatsApp, Telegram, and native interfaces invoke the same high-level decision contracts. Friendly candidate IDs, previews, comparisons, and business consequences are shown to the Operator; ZEO binds them internally to exact artifacts, evidence, versions, and commits.

The Operator may change strategy or accept a declared business risk. Such a decision is explicit, reasoned to the degree the Operator chooses, evidence-bound, and prospective. It cannot manufacture independent technical approval, erase a failed invariant, or command an unsafe merge. If the Operator acts directly in GitHub or another provider, reconciliation records the out-of-band effect and its consequences; ZEO does not normalize that behavior into the desired workflow.

### 3. The personalized organizational interface is a Chief of Staff with a Companion embodiment

Chief of Staff is the canonical organizational role. Companion is the personalized Tamagotchi-like embodiment through which the operator experiences the actor. Organizational interface is the technical responsibility. "Concierge" may describe the interaction style, but is not the canonical title because the actor coordinates commitments and organizational attention rather than merely serving requests.

The Chief of Staff:

receives natural-language requests and turns them into governed inquiries, outcomes, decisions, or approvals;

knows the organization chart, project portfolio, SOW board, actor commitments, authority graph, and communication routes;

delegates to the accountable functional or project seat rather than doing every job itself;

follows up automatically on due commitments, failures, blocked work, missing evidence, and unattended mailboxes;

synthesizes organization-wide status and exposes drill-down evidence;

represents the organization in approved WhatsApp, Telegram, CLI, and later native interfaces;

applies an operator-attention policy so silence means "no material attention required," not "the organization stopped";

learns communication preferences and relationship context without gaining undeclared authority.

The Companion profile is durable but separable from authority:

Actor identity:        mator
Organizational seat:   chief-of-staff
Optional second seat:  general-manager
Companion embodiment:  Mator Clawson
Intelligence binding:  Codex, Claude Code, Cursor, or successor
Channel account:       dedicated WhatsApp number / Telegram bot

Users define the name, appearance, voice, tone, directness, humor, notification style, quiet hours, and preferred modes of address. These attributes may shape presentation but cannot weaken policy, fabricate emotion, conceal failures, or manipulate the operator into unnecessary engagement. The desired Tamagotchi trajectory is increasing trust and organizational competence with decreasing operator intervention.

### 4. The firm is a graph of cells, roles, seats, projects, and typed authority

Zero Employee does not hard-code one Master/Sparring pair as the organization. It models:

Organization — the durable firm, purpose, policy, assets, portfolio, and operator relationship.

Cell — a durable function such as procurement, pricing, marketing, inventory, finance, customer experience, product, or operations.

Role — a reusable charter with outcomes, duties, authority, budgets, and escalation rules.

Seat — an assignment of one actor to one role in one organization, cell, or project scope.

Actor — the durable identity that may occupy several compatible seats.

Project — a temporary cross-functional coordination boundary pursuing one or more outcomes.

Mission team — the project-specific set of accountable, contributing, consulted, and reviewing seats.

Authority edge — a typed relation such as accountable_for, delegates_to, reviews, may_veto, consults, provides_service_to, escalates_to, or represents_externally.

For every outcome, exactly one seat is accountable. Collaboration may be broad; accountability is singular. Actors communicate through durable organizational objects—outcomes, commitments, requests, proposals, decisions, challenges, evidence, incidents, approvals, and learnings—not unbounded all-to-all chat.

Master and Sparring remain import-compatible names but become archetypes:

| Existing term | Canonical archetype | Responsibility |
| --- | --- | --- |
| Master | Steward | Owns an outcome, manages execution, delegates bounded work, reconciles evidence, and remains accountable. |
| Sparring | Challenger | Independently tests assumptions, evaluates evidence, proposes alternatives, and exercises veto only when policy grants it. |
| Legacy governed Subagent | Worker execution owner | Owns one admitted coherent concern, its workspace, evidence loop, and delivery under the accountable Steward. |

The Challenger is not the Steward's line manager. Greater model capability or reasoning budget may be assigned to challenge work, but provider choice is policy rather than hierarchy. Challenger activation is risk-based: novelty, irreversible side effects, high value, weak evidence, conflict, policy requirement, or explicit request.

Functional cells are durable while projects are temporary. A store operation may retain specialized Procurement, Inventory, Pricing, Marketing, Customer Experience, and Finance cells, while a "launch product A" project assembles seats from those cells and dissolves after closeout. Small organizations may allow one actor to occupy multiple seats, but the ledger preserves which authority was exercised in each action and applies separation-of-duty constraints where needed.

A provider-native subagent spawned inside Codex, Claude Code, or another runtime is not the legacy governed Subagent above. It is an ephemeral helper under its parent execution: it has no seat, lease, independent task ownership, acceptance authority, or organizational address. Its output is an untrusted proposal until the accountable worker validates it. Any permitted effect remains attributed to, fenced by, and within the scope of the parent execution.

ZEO owns the execution tree. Provider-native delegation depth is zero by default. Any exception is an explicit topology authorization with bounded depth, breadth, concurrency, tokens, money, time, tools, and writable scope. A helper cannot create a durable actor, extend its parent's authority, satisfy independent review, or recursively delegate merely because a provider offers that feature. Sequential single ownership is the default for coupled concerns; parallelism requires positive independence and ownership-key evidence.

### 5. Actors are durable identities; runtime processes are ephemeral bindings

An actor is not a prompt and not a provider session.

ActorDefinition is durable and contains:

actor ID and display name;

seat/role and charter;

authority and capability grants;

outcome scope;

preferred runtime and permitted fallbacks;

budgets, approval policy, and escalation target;

mailbox address and verification responsibilities.

ActorInstance is temporary and contains:

unique instance ID;

actor ID;

runtime kind and probed capabilities;

provider session/thread ID;

process and process-group identifiers;

execution lease and heartbeat;

worktree/workspace;

current turn and last acknowledged mailbox offset.

Many instances may enact one actor over time, but there is only one current fenced lease for a given actor/outcome scope. A role name such as master or sparring is never treated as a live address.

### 4A. Worker executions own coherent concerns; parallelism follows independence

The actor is the durable unit of agency. The seat supplies authority. A worker execution is the governed attempt to resolve one coherent concern. A provider session is its replaceable cognitive runtime.

Before dispatch, Zero Employee records:

concern identity, objective, owner actor/seat, and accountable Steward;

acceptance predicates and required evidence;

dependencies and shared invariants;

initial write/effect scope and prohibited effects;

coupling class: independent, ordered, coupled, or speculative;

admitted execution topology and independent-review policy.

Execution defaults:

| Coupling class | Meaning | Default topology |
| --- | --- | --- |
| independent | Stable contract, disjoint effects, no shared invariant | Parallel dedicated workers permitted |
| ordered | Separate concerns whose contracts must land in sequence | Sequential dedicated workers |
| coupled | Shared state machine, invariant, architecture, or interacting behavior | One coherent owner and serial reasoning loop |
| speculative | Read-only search, hypotheses, alternatives, or critique | Parallel ephemeral helpers permitted |

Unproven independence is not permission to parallelize. A worker owns an outcome rather than a directory, but it does not receive implicit repository-wide authority. If causal investigation crosses its admitted scope, it must obtain an amended authorization before the additional effect.

Fresh context strengthens review but does not create organizational independence. Where independent review is required, the reviewer must be a separately authorized actor/seat in a fresh execution context.

Zero Employee owns orchestration topology. Provider-native fan-out is speculative execution, not organizational design.

### 6. Intelligence is pluggable

The Go host implements one provider-neutral contract:

```go
type IntelligenceRuntime interface {
    Probe(ctx context.Context) (Capabilities, error)
    Start(ctx context.Context, req TurnRequest, emit EventSink) (TurnHandle, error)
    Resume(ctx context.Context, req ResumeRequest, emit EventSink) (TurnHandle, error)
    Cancel(ctx context.Context, handle TurnHandle) error
    Wait(ctx context.Context, handle TurnHandle) (TurnResult, error)
}
```

Capabilities—not provider names—control placement: streaming, resume, structured result, tool events, usage, fork, sandbox evidence, and interactive approval support.

The first release uses subprocess adapters because Go has no first-party SDK parity across all three runtimes:

| Runtime | v1 integration | Required event surface | Continuity |
| --- | --- | --- | --- |
| Codex | codex exec --json | JSONL thread, turn, item, command, file, tool, usage, and terminal events | codex exec resume <session-id> |
| Claude Code | claude -p --output-format stream-json --verbose | stream JSON messages, tool calls/results, usage, result, and session ID | --resume; fork only when probed |
| Cursor | agent --print --output-format stream-json | NDJSON assistant/tool/result events and terminal result | session support only when proven by the installed CLI |

Codex app-server and Cursor ACP are valuable later integrations, but they are not required for the first vertical slice. The CLI adapters give all providers the same supervised process boundary. Adapter-specific functionality remains available through capability negotiation; the product must not collapse to an imaginary lowest common denominator.

No execution may silently switch providers mid-turn. If a provider cannot resume, Zero Employee creates a successor execution with a bounded handover artifact and preserves the broken execution as evidence.

### 7. The organization is durable; the software it creates is ephemeral by default

Each execution receives an isolated Git worktree or scratch workspace. Code created only to achieve the current outcome is an ephemeral tool capsule:

it lives inside the execution workspace;

it has an owner execution, purpose, inputs/outputs, dependency lock, tests, provenance, and TTL;

its invocations produce tickets and artifacts;

it cannot mutate protected trunk directly;

when the outcome closes, it is deleted unless an explicit retention rule applies.

Promotion is a governance act, not a side effect of reuse. `zeo software promote <capsule-id>` requires:

at least one successful invocation with evidence;

a named destination repository/package;

tests and a capability manifest;

security/license review where dependencies were introduced;

a human or authorized Challenger approval;

a migration note linking the promoted capability back to the originating outcome.

This creates the intended economic loop:

```
outcome → temporary code → result → discard
                         ↘ repeated value → governed capability
```

The default is disposal, not accumulation. "We wrote code" is not an outcome.

### 8. Files remain inspectable; indexes are rebuildable

Preserve the strongest property of both Python systems: failures are diagnosable with ordinary filesystem tools.

Governance records remain Markdown/YAML in the Git corpus.

Requests, events, tickets, messages, evidence, manifests, and receipts are JSON/JSONL files written through temp-file + atomic rename.

A local SQLite/WAL database may index runnable work, leases, deadlines, and mailbox offsets for speed, but it is never the only copy of authority or evidence. `zeo repair index` must rebuild it from durable files.

Provider-native transcripts are referenced, not imported as organizational truth.

### 9. Proactivity is an organizational metabolism, not an endless prompt loop

Heartbeat, proactivity, and autonomy are separate mechanisms:

Heartbeat proves that a runtime component is live and gives a narrow opportunity to notice due attention.

Event wake reacts immediately to a message, completed execution, failure, approval, deadline, changed board item, delivery receipt, or external signal.

Automation owns recurring work with a durable schedule.

Reflection allocates a bounded budget to inspect outcomes, operating metrics, recurring friction, risks, and improvement opportunities.

Autonomy policy determines what the resulting actor may inspect, propose, execute, or escalate.

Every durable actor or seat commitment has a next_wake_at or explicit wake_on condition. "Idle" means no admitted work is currently runnable; it never means forgotten. The supervisor operates four cadences:

```
seconds      execution events, mailbox delivery, approvals, completion wakes
~1 minute    retry eligibility, stalled work, expiring leases, board reconciliation
5–15 minutes repository/worktree hygiene, delivery recovery, operational maintenance
hours/daily  bounded reflection, opportunity discovery, cross-cell planning, digests
```

Failure handling is policy outside the model. Transient failures retry with capped exponential backoff and jitter; authentication and policy failures pause for repair; deterministic defects create a bounded diagnosis-and-correction attempt; destructive or ambiguous failures escalate. A failure report must include classification, attempts, evidence, cleanup state, recommended next action, and whether operator attention is actually required.

Reflection cannot invent unlimited busywork. Each organization allocates explicit delivery, maintenance, and exploration budgets. Proposals are deduplicated, scored against active outcomes and organizational purpose, challenged when material, and expire if not promoted. The Chief of Staff communicates only material state changes, decisions, risks, commitments, and accepted outcomes according to the operator-attention policy.

### 9A. Controlling keeps resource consumption separate from demonstrated value

The Python sow-lint/Zero Employee lineage already implemented useful controlling semantics: fixed per-session context tax, artifact cost, token estimates labeled as estimates, provider-grounded session usage where available, Restaufwand trend instead of fictional percent-complete, Soll/Ist comparison, coarse Abweichung codes, Wirtschaftlichkeit as a question, and explicit Opportunitätskosten. Go preserves those semantics but does not port the prose-parsing and self-declared-frontmatter implementation shape.

ZEO maintains two related but non-substitutable ledgers:

the resource ledger records receipt-bound consumption by resource kind, seat/function cost center, mandate/attempt/delivery cost object, provider/model, time, tokens, money, Operator attention, retries, and confidence/source (OBSERVED or visibly labeled ESTIMATE);

the value ledger records accepted deliveries, Operator judgments, independent evaluations, business outcomes, market signals, risk reduction, reusable capabilities, and learning evidence.

Tokens and provider charges measure resource consumption. They are not value. A ratio such as tokens per accepted delivery may trigger a Wirtschaftlichkeit question; it is never an automatic pass/fail score or optimization target. The initial variance vocabulary preserves SCOPE-CHANGED, ESTIMATE-WRONG, BLOCKED-EXTERNAL, DISCOVERED-WORK, and AS-PLANNED, and adds the witnessed operational classes REWORK, RECOVERY-REPLAY, IDLE-STALL, FIXED-CONTEXT-TAX, and QUALITY-BAR-ESCALATION. More granular price, model-mix, volume, process-cost, contribution-margin, and target-cost constructs remain deferred until real multi-provider spend, product, revenue, and pricing objects justify them.

### 9B. Loopie Louie is a bounded refinement policy, not a lifecycle

Loopie Louie is the product name for governed refinement over existing mandates, attempts, immutable deliveries, judgments, evaluations, and budgets. It introduces one durable RefinementRound record containing the triggering evidence, largest coherent revision one accountable owner can hold, allowance, resulting delivery, comparison verdict, resource variance, value evidence, and continuation disposition.

The policy may use blinded comparative evaluation when the domain supports it, but never fabricates numeric taste dimensions. Coupled gaps stay with one sequential owner. Rounds continue while inside delegated allowance; Operator absence is normal. ZEO wakes the Operator only for governed divergence, exhausted capital, a brand/strategy decision, irreversible risk, or another authority boundary. Continuation is a reasoned judgment under budget—expected marginal value compared with marginal resource cost, opportunity cost, and risk—not fake arithmetic and not "loop until the human stops watching."

These roadmap statements propose two durable doctrine rulings before implementation: one for the two-ledger/anti-Goodhart law and one for ZEO-owned execution topology. Unit charters must consume the independently approved rulings at their normal gates. No anecdote—including the currently unlocated "Claude-of-Duty" account—is a foundation for topology authority unless its bytes are later filed and independently assessed.

### 10. Communication channels are governed organizational rooms

WhatsApp, Telegram, CLI, and future surfaces are transports over durable organizational conversations. They are never the memory, authority, scheduler, or actor identity.

Each inbound message is normalized, authenticated, deduplicated, and admitted as an organizational intent before any intelligence runtime sees it. A room binds a provider chat/group/topic to an organization, optional project/outcome, spokesperson actor, membership policy, context boundary, and authority profile. Unknown members cannot acquire execution authority through natural language.

The v1 channel contract supports receive, send, acknowledge, reply/quote, react, media download/upload, delivery status, capabilities, and health. Transcript creation, outbound enqueue, provider acceptance, and recipient delivery are recorded separately and retried idempotently.

The default public behavior is one organizational spokesperson per room—the Chief of Staff or an explicitly assigned actor. Internal Steward/Challenger deliberation remains in the organizational ledger; external rooms receive conclusions, evidence, risks, and required decisions rather than agent swarm chatter.

WhatsApp has two replaceable adapters behind the same contract:

Linked-device adapter for local dogfooding with a dedicated number such as Mator's SIM. It is isolated, allowlisted, rate-limited, QR-repairable, credential-backed-up, kill-switchable, and explicitly marked as dependent on an unsupported third-party web protocol.

Official WhatsApp Business adapter for compliant commercial deployment, subject to current Meta product, template, group, regional, and AI-assistant policies.

Telegram is the official reference adapter because its Bot API offers a documented group/topic surface. WhatsApp remains the priority end-user experience. The organizational core cannot depend on either provider.

First-class messaging includes voice notes, documents, images, mentions, replies, reactions/buttons where supported, immediate acknowledgement for long work, milestone-based progress, proactive digests, quiet hours, per-room permissions, reconnection diagnostics, and visible delivery failure.

## Scope

### In scope

One signed Go CLI binary, zeo, with an internal daemon mode, zeo daemon.

macOS 14+ on Apple Silicon as the required v1 platform.

launchd installation for restart-on-login and crash recovery.

Local Unix-domain-socket API between the CLI and daemon.

Outcome, mission, actor, actor-instance, execution, approval, evidence, artifact, software-capsule, and receipt models.

Operator-judgment, interpretation-proposal, resource-entry, value-evidence, variance-disposition, and refinement-round records.

Organization, cell, role, seat, project, mission-team, authority-edge, commitment, organizational-room, Chief-of-Staff, and Companion-profile models.

Durable actor mailboxes with claim/ack/nack, leases, retry/backoff, dead letters, expiry, conversation/reply linkage, and artifact references.

Bounded scheduler with event wakes, automations, actor agendas, next_wake_at, global/per-provider/per-outcome/per-repository concurrency, retry classification, stall detection, and reflection budgets.

Claude Code, Codex, and Cursor subprocess adapters with probe-derived capability manifests.

Git repository leases, per-execution branches/worktrees, dirty-tree policy, delivery receipts, independent review, and safe garbage collection.

Capability discovery and invocation through versioned JSON contracts suitable for ZeoCore/ZEO Capabilities, local commands, MCP servers, and HTTP services.

Human approvals and side-effect gates.

Telegram Bot API adapter plus WhatsApp channel contract, fake conformance adapter, linked-device dogfood adapter, and an official WhatsApp Business adapter gated by platform eligibility and policy review.

Personalized Chief-of-Staff onboarding, Companion profile, room binding, operator-attention policy, proactive briefings, voice-note ingestion, and delivery health.

Outcome verification and signed closeout receipts.

Import/migration from a zero-employee 0.10.0 corpus and sovereign-agent 0.7.0 execution/fleet fixtures.

Preservation of the 0.7 fleet contracts: worker registration, placement constraints, reservations, credential leases, network evidence, artifact transfer, and fenced reconciliation. The local macOS worker ships first; Docker/Podman and authenticated SSH workers follow behind the same contract before 1.0 final.

Deterministic fake-runtime fixtures for CI plus opt-in live provider tests.

Homebrew and GitHub Release installation for macOS.

### Explicit non-goals for 1.0

Training or hosting foundation models.

Reimplementing Claude Code, Codex, or Cursor's agent loops.

Letting a provider runtime choose the durable organizational execution graph or recursively delegate without an explicit ZEO topology allowance.

Collapsing tokens, provider spend, artifact volume, or a composite efficiency number into organizational value or an automatic acceptance score.

Requiring the Operator to complete a taste rubric, infer numeric dimensions, monitor refinement rounds, or act as their stop button.

A general-purpose workflow language or visual DAG editor.

A general desktop GUI, web dashboard, or standalone mobile app. The CLI, generated local status view, and first-class messaging surfaces are sufficient for v1; Companion assets and behavior are represented in the contracts for later native visual experiences.

Linux/Windows coordinator parity, Kubernetes, or a hosted/public cloud control plane. Authenticated remote workers are in scope; a hosted service is not.

Hard macOS network isolation. If the host cannot prove a requested boundary, admission must fail rather than label it isolated.

Automatic real-world publishing, payments, email sends, destructive cloud actions, or merges without the outcome's explicit approval policy.

Importing private provider transcript/session directories as authority.

Preserving the entire Python module/API surface or performing a line-by-line port.

Folding ZeoCore, ZEO Capabilities, ZEO Video, or Zeoconnect implementations into the Go binary.

Unbounded recursive actor spawning. The organization may define many actors, but every live instance consumes a governed concurrency and budget lease.

One phone number per internal actor, visible bot-to-bot deliberation in human groups, engagement streaks, artificial neediness, or other Companion mechanics designed to make the operator check the organization compulsively.

## Architecture

### Process topology

```mermaid
flowchart TD
    CLI["zeo CLI"] --> API["Local Unix API"]
    CH["WhatsApp / Telegram"] --> CG["Channel gateway"]
    CG --> API
    API --> D["Go coordinator"]
    D --> G["Organization + outcome engine"]
    D --> M["Autonomic supervisor"]
    D --> A["Actor supervisor"]
    D --> V["Verifier + receipts"]
    G --> COS["Chief of Staff + functional cells"]
    A --> R["Runtime adapters"]
    R --> P["Claude / Codex / Cursor"]
    A --> C["Capabilities + ephemeral software"]
```

One coordinator owns a runtime root under ~/Library/Application Support/Zero Employee/. A fenced lease prevents two coordinators from scheduling the same organization. launchd restarts the coordinator; execution leases and process reconciliation decide whether child processes are resumed, adopted, failed, or quarantined.

### Durable locations

```
<corpus>/
├── governance/
├── outcomes/
├── projects/
├── ruling/
└── .zeo/                         # repo-local config; secrets excluded

~/Library/Application Support/Zero Employee/
└── orgs/<org-id>/
    ├── actors/
    ├── organization/
    │   ├── cells/
    │   ├── roles/
    │   ├── seats/
    │   ├── projects/
    │   ├── authority/
    │   └── companion/
    ├── mailboxes/
    ├── agendas/
    ├── rooms/
    ├── channels/
    ├── executions/<execution-id>/
    │   ├── request.json
    │   ├── events/provider.jsonl
    │   ├── tickets/
    │   ├── evidence/
    │   ├── artifacts/
    │   ├── manifest.json
    │   └── receipt.json
    ├── software/<capsule-id>/
    ├── approvals/
    ├── service/
    └── index.db                  # disposable/rebuildable index

~/Library/Caches/Zero Employee/
└── worktrees/<execution-id>/     # disposable execution checkouts
```

Secrets live in macOS Keychain or provider-owned credential stores. They never enter the corpus, event log, prompt, receipt, or SQLite index.

### Go package boundaries

```
cmd/zeo/                    CLI and daemon entrypoint
internal/domain/            immutable IDs, models, state machines
internal/organization/      cells, roles, seats, projects, authority graph
internal/chiefofstaff/      routing, portfolio synthesis, attention policy
internal/companion/         persona, presentation, relationship preferences
internal/outcomes/          decomposition, acceptance, closeout
internal/governance/        corpus, SOW/ruling compatibility, policy
internal/actors/            registry, supervisor, mailbox, leases
internal/scheduler/         event wakes, automations, agendas, budgets, backoff
internal/reflection/        bounded improvement proposals and promotion
internal/controlling/       resource/value ledgers, Soll/Ist, variance, Wirtschaftlichkeit questions
internal/refinement/        Loopie Louie round policy and continuation dispositions
internal/execution/         requests, lifecycle, tickets, receipts
internal/fleet/             workers, placement, reservations, reconciliation
internal/providers/         provider-neutral contract
internal/providers/codex/   Codex JSONL adapter
internal/providers/claude/  Claude stream-json adapter
internal/providers/cursor/  Cursor stream-json adapter
internal/capabilities/      manifests, admission, invocation adapters
internal/workspaces/        Git leases, branches, worktrees, cleanup
internal/software/          capsule lifecycle and promotion
internal/evidence/          manifests, content hashes, verification
internal/approval/          policy and human decision queue
internal/channels/          normalized envelopes, rooms, routing, delivery
internal/channels/telegram/ Telegram Bot API adapter
internal/channels/whatsapp/ official and linked-device adapter contracts
internal/service/           Unix API, coordinator, launchd, recovery
internal/store/             atomic files and rebuildable SQLite index
contracts/                  versioned JSON Schemas and fixtures
compat/python/              migration fixtures; no production imports
```

Package dependencies point inward toward domain; provider, storage, Git, process, Keychain, and clock implementations sit behind interfaces. The modular monolith is one deployable binary, not one undifferentiated package.

### State machines

Outcome

```
DRAFT → ACTIVE → VERIFYING → ACCEPTED
                 ↘ BLOCKED
ACTIVE → PAUSED → ACTIVE
ACTIVE|PAUSED|BLOCKED → CANCELLED
```

Only the verifier can produce ACCEPTED. Reopening creates a successor outcome linked to the accepted receipt; accepted history is immutable.

Execution

```
QUEUED → ADMITTED → PREPARING → RUNNING → VERIFYING → SUCCEEDED
   ↘ REFUSED          ↘ FAILED      ↘ WAITING_APPROVAL
RUNNING → CANCELLING → CANCELLED
```

Retries are new execution attempts with predecessor IDs. State never moves backwards.

Actor instance

```
REGISTERED → STARTING → READY → BUSY → READY
                          ↘ STALLED → RECOVERING
READY|BUSY|STALLED → DRAINING → RETIRED
```

Heartbeats indicate liveness, not success. A provider process may be alive while its turn is stalled; progress events and idle deadlines are tracked separately.

Commitment and agenda

```
PROPOSED → ACCEPTED → RUNNABLE → IN_PROGRESS → SATISFIED
                 ↘ WAITING        ↘ RETRY_WAIT
                 ↘ DECLINED       ↘ BLOCKED → ESCALATED
```

Every nonterminal commitment has a responsible seat, deadline/review cadence, next wake condition, retry policy, and evidence requirement. Startup reconciliation reconstructs runnable watches from durable desired state and reports configured, registered, last-success, next-tick, and route health separately.

Channel delivery

```
RECEIVED → AUTHENTICATED → ADMITTED → ROUTED → ACKNOWLEDGED
                                      ↘ REJECTED
OUTBOUND_CREATED → ENQUEUED → PROVIDER_ACCEPTED → DELIVERED
                       ↘ RETRY_WAIT          ↘ FAILED_VISIBLE
```

Provider message IDs and normalized idempotency keys prevent duplicate actor turns and duplicate outbound reporting after reconnects or daemon restarts.

Software capsule

```
CREATED → TESTED → USED → EXPIRED → DELETED
                    ↘ CANDIDATE → PROMOTED
                    ↘ RETAINED_ARTIFACT
```

RefinementRound is deliberately not another state machine. It is an immutable record whose disposition is CONTINUE, ACCEPT, STOP, or ESCALATE; a successor round cites its predecessor and a new delivery.

## Command surface

The beginner path must be outcome-first:

```
zeo init
zeo doctor
zeo chief-of-staff create
zeo channel add telegram
zeo channel add whatsapp
zeo outcome new "Publish one short video per day at 16:00"
zeo outcome plan <outcome-id>
zeo start
zeo status
```

Required v1 commands:

| Command | Contract |
| --- | --- |
| zeo init | Initialize or adopt a corpus without overwriting governance. |
| zeo operator briefing/decisions/deliverables/strategy | Present the portfolio, material decisions, visible/business deliverables, and strategic controls without exposing implementation weeds by default. |
| zeo deliverable show/compare/approve/reject | Let the Operator judge a human-meaningful candidate; internally bind that judgment to immutable artifact and evidence identities. |
| zeo controlling resources/value/variance | Show separately what was consumed, what value was demonstrated, and which receipt-bound variances require attention; never emit one synthetic value score. |
| zeo refinement show/continue/stop | Accountable-seat surface for Loopie Louie rounds; the Operator gives ordinary judgment rather than operating the loop. |
| zeo governance evaluate/authorize/prepare/certify | Advanced Steward/Integrator machinery for exact-head delivery; not a normal Operator surface. |
| zeo migrate inspect/apply | Dry-run then import 0.10.0 records and 0.7.0 runtime/fleet metadata. |
| zeo daemon install/start/stop/status/logs | Manage the fenced launchd service. |
| zeo outcome new/show/list/plan/pause/resume/cancel | Operate outcome lifecycle. |
| zeo org show/chart/health | Inspect cells, projects, seats, authority, commitments, and organizational health. |
| zeo cell/role/seat create/list/show/assign | Define specialized functions and assign actors without conflating identity and authority. |
| zeo chief-of-staff create/show/configure | Create the human-facing actor and its separate Chief-of-Staff seat and Companion profile. |
| zeo actor create/list/show/retire | Manage durable actor definitions. |
| zeo actor instances | Show real live bindings, leases, providers, and heartbeats. |
| zeo agenda [actor-or-seat] | Show commitments, next wakes, retries, reflection budget, and unattended work. |
| zeo runtime doctor | Probe installed Claude, Codex, and Cursor capabilities. |
| zeo inbox [actor] | Read durable messages and pending work. |
| zeo approvals list/show/approve/deny | Resolve gated actions with recorded identity. |
| zeo execution list/show/status/logs/cancel/retry | Inspect and control coherent worker attempts without treating provider sessions as actors. |
| zeo evidence verify | Recompute hashes and acceptance commands. |
| zeo software list/show/gc/promote | Govern ephemeral software. |
| zeo repair index | Rebuild all operational indexes from durable records. |
| zeo gc --dry-run/--apply | Remove only resources proven safe to delete. |
| zeo channel add/list/status/doctor/remove | Onboard accounts, show desired and observed connection state, repair safely, and revoke routing. |
| zeo room bind/show/policy/unbind | Bind a chat/group/topic to organizational scope and authority. |
| zeo briefing now/schedule | Produce or schedule an evidence-linked, attention-filtered organizational briefing. |

zeo status --json is a stable machine interface. Human output must always lead with outcomes, blockers, approvals, and the next useful action—not internal SOW mechanics.

Operator-facing commands speak in outcomes, candidate deliverables, comparisons, material risks, budgets, appointments, and business consequences. They do not ask the Operator for a branch, function, test, worktree, review ID, or commit SHA. Technical identifiers remain available as drill-down provenance for accountable seats and auditors, not as required Operator input.

## Governance and execution contract

Before a runtime starts, admission validates:

outcome and mission are active;

actor authority covers the requested operation;

repository, base ref, and branch are allowed;

worktree and repository leases are available;

provider capability evidence meets the request;

required capabilities are present and version-compatible;

budget and concurrency leases are available;

dirty-tree, sandbox, network, delivery, and secret policies are explicit;

requested side effects have an approval or a policy that permits them;

the concern's coupling class permits the selected serial/parallel topology;

the initial write/effect scope is explicit and any expansion has separate authorization.

Every admitted turn receives a frozen ExecutionRequest. Every terminal attempt produces an immutable ExecutionReceipt containing:

all organizational and provider IDs;

exact request digest and authority references;

provider and capability manifests;

process/workspace/Git evidence;

normalized event-log digest;

tickets and approval references;

commands run and exit status;

artifact hashes;

usage, elapsed time, and cost when supplied;

terminal reason and successor/predecessor linkage;

verification verdict.

Unknown contract fields are retained during parsing and re-emission. Contract fixtures are shared with ZeoCore and the Python reference so changes cannot drift silently.

## Adopted lessons and rejected patterns from adjacent systems

Zero Employee deliberately adopts useful mechanisms without copying the product model of a personal assistant gateway.

| Source | Adopt | Do not copy |
| --- | --- | --- |
| OpenClaw | Narrow quiet heartbeat, durable automations, active hours, busy deferral, channel gateway, isolated sessions, explicit owner route, delivery visibility. | Heartbeat as a work database; host-access defaults; one large configuration surface; unofficial WhatsApp transport as the only production path. |
| NanoClaw | Per-group memory/workspace boundaries, private administrative channel, container isolation, small inspectable core, skills as reusable transformations. | "Fork the product to configure it," no operational observability, code mutation as the normal user interface, or provider-specific organizational semantics. |
| Hermes | Cross-channel continuity, searchable summarized memory, reusable skills, scheduled delivery, programmatic tool pipelines, learning from repeated successful work. | Unreviewed self-modifying skills, unbounded memory retention, local-host execution defaults, or reporting desired heartbeat state as operational runtime state. |
| NemoClaw | External filesystem/network/process enforcement, policy evidence, model routing, guided secure onboarding. | Equating sandbox permission with operational safety, requiring a heavyweight deployment stack for the macOS-first path, or vendor/model lock-in. |

These become testable cautions:

Startup must reconstruct live watches from durable agendas; "configured" and "operational" are separate fields.

Missed schedules coalesce to one reconciliation wake rather than replaying an unbounded backlog.

A quiet or stalled scheduler is externally detectable through last-attempt, last-success, next-tick, and watchdog health.

Self-created skills and learned procedures are immutable candidates until evaluated, challenged where material, promoted, versioned, and made rollback-capable.

The executing intelligence never provides the only safety or success judgment for its own high-risk action.

Per-room memory and mounts prevent cross-project or cross-group disclosure.

Channel upgrades preserve or explicitly migrate credentials; destructive credential reset requires backup, warning, and confirmation.

The organization never emits stale "still working" messages after cancellation, drain, restart, or terminal failure.

Multiple internal actors cannot reply to one public message unless the room policy explicitly coordinates a single final spokesperson.

## Security and authority boundaries

Provider CLIs run as child process groups with explicit working directories, environment allowlists, bounded stdout/stderr, timeouts, cancellation, and teardown deadlines.

Provider-native login is reused where safe. API keys are injected only for the invocation that needs them and never exported process-wide.

--dangerously-skip-permissions, --yolo, full-access sandboxes, force pushes, protected-branch mutation, self-approval, and self-merge are refused by default.

Repository-authored settings cannot silently weaken host policy. The resolved effective policy is recorded before execution.

Strong isolation is evidence-bearing. Worktree isolation is not described as a security sandbox; macOS v1 refuses a request requiring hard network isolation if it cannot prove it.

Mailbox envelopes are idempotent, leased, ordered per conversation, and quarantined on corruption.

Channel messages, attachments, quoted history, contact names, reactions, and voice transcripts are untrusted input. Authentication, room membership, intent classification, authority admission, and data-boundary checks occur before tool access.

Outcome budgets are enforced outside the model prompt. Prompts explain limits; Go code enforces them.

The actor that performs work cannot be the only verifier for that work. Review identity is mapped to a real account or a separately leased verifier actor.

External identity authentication and organizational authority are separate checks. Bind stable provider subject IDs to the human principal and permitted chairman/Operator decisions, record the observed mutable login separately, and refuse unknown, revoked, mismatched, or out-of-scope bindings before mutation.

Operator judgment may accept/reject product-facing results, set strategy, appoint seats, allocate resources, or accept explicitly delegable business risk. It cannot satisfy technical review, choose/bypass an exact-head gate, self-certify code, or become repository execution authority.

Companion personality and learned relationship preferences cannot override policy, expand authority, suppress material failure, or conceal which actor/seat made a decision.

Learned memories, procedures, and skills preserve provenance and move through propose, evaluate, promote, activate, and rollback states; an actor cannot silently rewrite its own governing charter.

Public rooms default to status/inquiry authority and mention-gated activation. Execution and approval rights require explicit sender bindings and cannot be inferred from membership in a group.

## Migration and compatibility

This is an incremental replacement, not a big-bang rewrite.

Add the Go tree beside the Python source in zeroemployeeorg/zero-employee.

Capture 0.10.0 golden corpora and CLI JSON outputs before changing formats.

Map imported master and sparring seats to the Steward and Challenger archetypes without renaming existing durable IDs; create explicit role, seat, and authority-edge records during migration.

Capture 0.7.0 governed request/receipt, provider-event, registry/relay, approval, session-directory, worker, placement, reservation, secret-lease, network-evidence, artifact, and reconciliation fixtures.

Implement read compatibility first. zeo migrate inspect reports every transformed, preserved, skipped, and conflicting item without writing.

Dual-run deterministic scenarios through Python and Go and compare semantic results, not presentation bytes.

Keep the Python package releasable during the alpha period. Do not make the Go daemon invoke it.

Cut v1.0.0-alpha.1 only after read compatibility and core recovery pass.

Make Go the canonical zeo distribution only after the acceptance gates below pass on a clean Mac.

Freeze the Python governance CLI on a named python-v0 maintenance line. Keep Sovereign Agent as the educational surface and contract conformance implementation.

Compatibility means preserving durable meaning and identifiers. It does not mean carrying every historical command, internal module, typo, or provider-specific prompt into 1.0.

## Implementation units

### Unit 1 — Contracts, storage, and macOS service substrate

Deliver IDs, schemas, atomic record store, event/ticket/manifest primitives, rebuildable index, Unix API, coordinator fencing, launchd, structured logging, process reconciliation, and fake clock/process/provider implementations.

Gate: kill the daemon during each execution state, restart it, and prove exactly one terminal receipt or an explicit quarantined recovery state—never duplicate dispatch.

### Unit 2 — Compatibility and operational governance

Deliver four independently reviewed slices:

2A: corpus discovery, golden compatibility, strict read-only inspection, and semantic snapshots;

2B: transactional migration apply, recovery/rollback, rebuildable projection, and migration-generation GC;

2C: Go-native session/Git/review/merge governance gates, exact-head authorization, pre-execution settings observation, and post-merge certification.

2D: chairman-level Operator identity and decision binding, portfolio/deliverable surfaces, attention-filtered evidence, durable delivery sessions, work packets, reconciliation, transactional handover/resume, re-seating, stranded-risk evidence, and conservative collection. Exact-head effects remain Steward/Integrator work using Unit 2C.

Unit 2 therefore contains four independently reviewed slices. The earlier proposal to remove Unit 2D is withdrawn from this roadmap and never became operative. Unit 2 closes only after 2A, 2B, 2C, and 2D are independently approved, merged, and post-merge verified.

Gate: import a real 0.10.0 fixture transactionally, reproduce governance semantics, authorize and certify an exact independently reviewed merge, authenticate Rod's governed Operator binding, present a human-meaningful candidate, record "looks ugly" as a product-level revision request without requiring technical diagnosis, let the accountable Steward/Integrator execute the corrected eligible head, notify Rod only for the material result, reconstruct the durable delivery session after context loss, and report its true state without Rod relaying a message, waking a Master, inspecting Git/GitHub, or locating a branch/worktree, while preserving Python coexistence and protected-trunk policy.

### Unit 3 — Organization model and Chief-of-Staff experience

Implement organizations, cells, roles, seats, projects, mission teams, typed authority edges, separation-of-duty checks, Chief-of-Staff onboarding, Companion profiles, portfolio synthesis, attention policy, immutable Operator-judgment records, interpretation proposals, and the Master→Steward / Sparring→Challenger compatibility mapping.

Unit 3 begins only after Unit 2D closes and complete Unit 2 is independently confirmed. Unit 3 consumes the Operator compatibility binding and delivery evidence without reinterpreting Git reachability or recreating the Unit 2 policy engine.

Gate: initialize Rod's fixture organization with Mator as Chief of Staff and optional General Manager, create Procurement, Inventory, Pricing, Marketing, Customer Experience, and Finance cells, assign specialized actors, launch a cross-functional project, and prove that every action records the exact seat and authority exercised. Present an exact visual candidate; capture "looks cheap" verbatim with no rubric or numeric scoring; preserve Mator's interpretation as a separately identified proposal; and prove that a changed mind creates a successor judgment while Mator summarizes the portfolio without becoming executor or taste authority.

### Unit 4 — Actor system and durable relay

Implement actor definitions, instances, fenced leases, mailboxes, supervisor, approvals, dead letters, handovers, durable organizational requests/decisions/challenges, and bounded dispatch.

These are organizational actor handovers. They remain distinct from Unit 2D developer-session handover, Operator re-seating, and worktree lifecycle.

Unit 4 establishes that an actor/seat—not a provider session or helper—is the authority-bearing owner above every worker execution.

Gate: a Procurement Steward sends a decision request to Pricing and a material-risk challenge request to a separately leased Challenger; the daemon restarts between claim and ack; each request is delivered exactly once at the application level, linked to the originating outcome, without spawning an impersonator or leaking another cell's room context.

### Unit 5 — Autonomic supervisor and organizational metabolism

Implement event wakes, durable automations, actor agendas, mandatory next-wake semantics, heartbeat health, desired/observed watcher reconciliation, retry classification, capped backoff, stall detection, deadline/risk review, concern coupling/topology decisions using deterministic fake handlers, SOW-board reconciliation, repository/worktree maintenance, bounded reflection, proposal deduplication, active/quiet hours, attention-filtered briefings, receipt-bound resource accounting, Soll/Ist and variance dispositions, and Loopie Louie refinement-round scheduling.

The observed work-packet/heartbeat incident protocol is a Unit 5 design input: bounded packets, declared active windows, mandatory evidence heartbeats, configurable wake/at-risk/stalled thresholds, and attention-filtered escalation. This does not mean Unit 5 is implemented or silently authorize repository lifecycle effects. Unit 5 may propose maintenance, but it may not invent ownership, merge authority, or cleanup permission.

Gate: leave the organization unattended for a simulated full working day through a sleepy or stalled accountable actor, transient provider failure, deterministic test failure, a daemon restart, an overdue commitment, a completed worker branch, an empty reflection cycle, two independent fake concerns, and a bounded three-round refinement fixture. It detects the absence without an Operator prompt, wakes or safely re-seats according to policy, retries what is safe, diagnoses within budget, serializes coupled work under one owner, records observed versus estimated resources and witnessed variance classes, continues refinement inside allowance, escalates divergence or exhaustion rather than asking Rod to watch, and waits for the next chairman window unless one genuinely material decision cannot safely wait.

### Unit 6 — Intelligence runtime adapters

Implement probe-first Claude Code, Codex, and Cursor adapters; normalized events; process controls; durable execution-to-provider-session binding; progress, resume, replacement, and cancellation rules; capability gating; redaction; deterministic fixtures; and opt-in live tests. Provider-native delegation is disabled by default; when explicitly admitted, helpers remain bounded, attributed proposals under the parent execution.

Gate: the same provider-neutral turn runs through all three fake adapters in CI and each installed live provider on a developer Mac. Unsupported resume/structured/fork requirements fail before invocation. A hidden or over-depth child attempt is refused/terminated; explicit helper budgets enforce depth, count, tokens, money, time, tools, and writable scope. Provider-session replacement preserves concern/execution provenance, while helper activity remains attributed to its parent and cannot satisfy independent review.

### Unit 7 — Governed repository, capability, and fleet execution

Implement concern-bound admission, ZEO-authored execution-topology authorization, ownership keys, execution requests/receipts, repository leases, worktrees, branch creation, declared and amendable effect scopes, acceptance commands, evidence production, delivery evidence, capability discovery/invocation, Keychain integration, side-effect approvals, content-addressed artifacts, worker placement, reservations, secret leases, network evidence, and fenced reconciliation. Bring up the local macOS worker first, then port the 0.7 Docker/Podman and authenticated SSH backends without changing the execution contract.

Unit 7 governs repository and fleet effects and extends Unit 2D continuity into actor/fleet execution. It does not replace the Unit 2D lifecycle. Unit 7 consumes relevant principal decisions while repository authority remains with governed Steward/Integrator and execution seats.

Gate: two demonstrably independent concerns with disjoint ownership keys run safely in parallel on different fenced worktrees, while two concerns sharing one state-machine invariant are refused parallel ownership and run serially under one coherent owner. A provider request to manufacture unbudgeted descendants cannot alter the ZEO topology. No worker can mutate protected trunk or silently expand scope. One failed execution preserves evidence; one accepted execution delivers a reviewable branch and immutable receipt. A worker loss during artifact publication is reconciled without duplicate success, leaked reservation, last-write-wins state, or unverified network-isolation claims.

### Unit 8 — Outcome engine and verification loop

Implement outcome creation, decomposition proposals into coherent concerns, dependency and coupling classification, mission lifecycle, serial/parallel topology proposals, next-action selection, budget/deadline policy, independent verifier assignment, value-evidence evaluation, comparative verdicts for refinement rounds, closeout, and successor outcomes.

Gate: an actor's false "done" claim is rejected when the runnable predicate fails; a proposed parallel decomposition sharing one invariant is rewritten as a serial coherent concern; a blinded comparison hides revision labels; resource efficiency cannot substitute for value evidence; and after corrected evidence the independently authorized verifier in a fresh context alone advances the outcome to ACCEPTED.

### Unit 9 — Ephemeral software and organizational learning lifecycle

Implement capsule manifests, dependency/provenance capture, TTL, invocation evidence, outcome-close cleanup, retention, promotion workflow, safe garbage collection, learned-procedure candidates, evaluation fixtures, Challenger review, activation, versioning, and rollback.

Gate: a temporary tool is created and used, survives failure for inspection, and is deleted after accepted closeout, while a second tool and one improved procedure remain only because evaluation evidence and a signed promotion receipt moved them to declared destinations; the promoted procedure is then rolled back without losing provenance.

### Unit 10 — Messaging gateway and first-class WhatsApp/Telegram experience

Implement the normalized channel contract, room bindings, sender/group authentication, mention gating, context boundaries, deduplication, idempotent delivery, health/doctor surface, Telegram adapter, fake WhatsApp conformance adapter, linked-device WhatsApp dogfood sidecar, official WhatsApp Business adapter boundary, voice notes, media, replies, reactions/buttons, immediate acknowledgements, milestone updates, proactive digests, and reconnection/credential migration safety.

Gate: add Mator's dedicated number to an allowlisted fixture group, ask for project status by text and voice note, have Mator consult the accountable Steward and Challenger internally, and receive one evidence-linked answer. Restart the gateway mid-turn and replay the inbound webhook/event; no duplicate execution or reply occurs. An unknown sender cannot execute or approve, an unbound group receives nothing, delivery failure is visible and retried, and the organization continues operating while the channel is offline.

### Unit 11 — Product vertical slice, packaging, and release

Deliver Homebrew/GitHub Release packaging, completions, upgrade/rollback, backup/restore, docs, telemetry-off default, performance budgets, threat model, and end-to-end examples.

Gate: make acceptance-macos on a clean Apple Silicon Mac installs the binary, initializes an organization and personalized Chief of Staff, installs the daemon, binds a fake conformance room, runs the reference outcomes and an unattended Loopie Louie fixture across a seven-day simulated working week in which Rod is available only for one 60–120 minute chairman window per day, replaces a provider mid-round without changing organizational truth, captures qualitative judgment at zero form-filling cost, reports resource and value ledgers separately, survives forced restarts and injected stalls, produces attention-filtered briefings, verifies results, closes outcomes, and uninstalls without leaving live processes, live channel sessions, or untracked secrets.

## Reference acceptance outcomes

### A. Deterministic core acceptance

Given a fixture repository with a failing test, the human creates the outcome:

"Make the test suite pass without changing the public API. Require independent review and preserve a patch plus test evidence."

Zero Employee must:

create an outcome and acceptance predicate;

have an accountable Steward actor propose missions;

dispatch a Builder in a separate worktree;

accept or request a required approval without blocking the daemon;

have a different Challenger/verifier actor inspect the exact commit and rerun tests;

reject a fabricated success result;

produce an immutable accepted outcome receipt;

remove the worktree while retaining the patch, evidence, event digest, and receipt;

recover correctly when the daemon is killed once during the run.

The CI version uses fake providers. The opt-in live matrix rotates Builder and Verifier across Claude Code, Codex, and Cursor.

### B. Vision acceptance: ephemeral media operation

Given a small local video fixture, companion text, and a local fake social connector, the outcome is:

"Create three captioned shorts with a poster and outro, then queue one per day at 16:00, starting tomorrow."

Zero Employee coordinates external ZEO Video/capability contracts, allows an actor to create a temporary transformation helper when necessary, verifies media manifests and schedule entries, requests approval before the simulated publish boundary, and deletes the helper after closeout unless promoted. The Go core does not implement ASR, FFmpeg editing, OAuth, or social APIs; it governs and verifies their capability invocations.

This is the proof that the product can operate a business outcome rather than merely edit a repository.

### C. Vision acceptance: specialized autonomous store organization

Given local fixture inventory, products, suppliers, orders, customer messages, campaign data, and fake external capabilities, the outcome is:

"Operate the store for seven simulated days, maintain service and margin targets, avoid stockouts, and ask the operator only for decisions outside delegated authority."

Zero Employee must:

configure a personalized Chief of Staff and specialized Inventory, Procurement, Pricing, Marketing, Customer Experience, and Finance cells;

detect a projected stockout without an operator asking for status;

create a replenishment commitment and coordinate inventory, supplier, margin, campaign, and customer-impact decisions through durable organizational objects;

allow approved routine replenishment to proceed autonomously while routing a novel high-value supplier through independent challenge and operator approval;

receive a customer complaint through a bound group/DM fixture, preserve room isolation, and route it to Customer Experience rather than the Chief of Staff solving it directly;

let the Chief of Staff provide one concise organization-wide briefing with outcomes, evidence, risks, expected next actions, and exactly one required decision;

survive coordinator and channel restarts without losing watches, replaying missed heartbeats, duplicating orders, or claiming undelivered communication;

propose one operating improvement, evaluate it, and leave it as an unactivated candidate unless its promotion gate passes.

operate for seven simulated days while Rod is unavailable outside one bounded daily chairman window, routing all inter-seat work internally and waking, retrying, re-seating, or escalating without Rod acting as relay or supervisor;

report exact Operator-attention minutes, manual-relay count, manual-wakeup count, material interruptions, autonomous recoveries, and economic results, with zero required Git/GitHub inspection by Rod.

This is the proof that Zero Employee models a firm rather than a project-specific pair of coding sessions.

## Release gates

All gates are required:

go test -race ./...

static analysis, formatting, vulnerability, license, and generated-schema drift checks;

deterministic tests run without network or live credentials;

golden import compatibility for 0.10.0 and governed execution/fleet contract fixtures for 0.7.0;

crash/restart fault injection across every nonterminal execution state;

no duplicate execution after lease expiry or coordinator restart;

active agenda watches and scheduled automations reconstruct after restart; configured and observed state cannot disagree silently;

missed recurring ticks coalesce and empty heartbeat/reflection cycles produce no user notification and no stale work;

corrupt records are quarantined, never silently ignored or overwritten;

index deletion followed by zeo repair index restores the same runnable set;

provider output parsers tolerate truncation, malformed lines, unknown events, missing terminal events, and non-zero exits;

log/event/receipt scans find no seeded secrets;

channel replay, reconnect, duplicate-event, out-of-order-delivery, revoked-room, unknown-sender, prompt-injection, media, and offline-delivery fixtures pass;

linked-device credential upgrades preserve or explicitly back up and migrate the session; destructive reset is never implicit;

self-created memories, procedures, and skills cannot become active without evaluation and promotion evidence and can be rolled back;

protected trunk, self-review, self-merge, dirty-tree, budget, and approval gates fail closed;

an authenticated but unbound/wrong external numeric subject cannot exercise the Operator role, and a mutable login change cannot silently replace the bound subject;

Rod can accept or reject a visible/business candidate without seeing repository internals or completing a rubric; the immutable raw utterance binds internally to the exact candidate and evidence;

"looks ugly" is captured verbatim at zero additional interaction cost; every inferred explanation is a separately identified proposal, no numeric taste dimensions are fabricated, and a changed mind creates a successor judgment rather than rewriting history;

each refinement round names one largest coherent revision, accountable owner, allowance, resulting delivery, comparison verdict, resource variance, value evidence, and reasoned continuation disposition;

a refinement round without allowance refuses, budget exhaustion escalates rather than continuing silently, and the Operator is never the required monitor or stop button;

provider-native delegation depth defaults to zero; over-depth or unbudgeted helpers refuse before effect, never acquire actor/seat authority, and never satisfy independent review;

resource entries bind to attempt/delivery receipts and label estimates honestly; value evidence remains separate, and no Wirtschaftlichkeit threshold can automatically accept or reject work;

an authorized Integrator—not Rod—executes the exact-head merge after technical and product predicates pass; crash/retry cannot duplicate the merge or notification;

a direct out-of-band Operator provider action is reconciled and disclosed but cannot close a unit or satisfy independent review;

a seven-day unattended-workweek fixture completes with one 60–120 minute Operator window per day, zero Operator-carried inter-seat messages, zero manual wakeups, zero manual delivery-state investigations, and no hidden stale work;

every Operator escalation states the business decision, options, recommendation, consequence, deadline, accountable seat, and governed safe default; routine technical or coordination events remain filtered;

simulated revenue, margin, service, and cash outcomes are reported separately from autonomy and attention metrics; no acceptance artifact represents fixture economics as guaranteed real-world revenue;

all deletion commands default to dry-run and prove their exact target set;

the signed macOS artifact passes clean-install, upgrade, rollback, backup, restore, and uninstall tests;

all three reference acceptance outcomes pass; deterministic core, fake-channel, and simulated-store scenarios are mandatory in CI, while live-provider, linked-device dogfood, and media scenarios are required before public 1.0.

## Performance and operational budgets

Idle daemon: target under 75 MB RSS and negligible CPU.

Default heartbeats and reflection perform no model call when no due agenda, monitor scratch, changed evidence, or explicit review condition exists.

CLI status from a warm index: p95 under 150 ms for 10,000 durable records.

Daemon restart to reconciled ready state: under 5 seconds for 100 nonterminal executions, excluding provider recovery time.

Event and log growth is bounded by rotation and artifact retention policy; authority records and receipts are never rotated away automatically.

Default live concurrency is conservative: 1 writer per repository, configurable global/provider caps, and no implicit "unlimited agents."

Default operator notifications are bounded by attention policy: silent healthy heartbeats, one coalesced alert per incident, and configurable digest/quiet hours.

Routine-operation budget: no more than one 60–120 minute chairman window per day in the release fixture, with zero required Operator relays, wakeups, repository operations, or status-discovery sessions outside it.

Track Operator attention minutes, material interruptions, manual relays, manual wakeups, unreported stalls, autonomous-recovery rate, and work completed within delegated authority as release metrics rather than anecdotes.

## Documentation deliverables

One-page mental model: outcome, actor, instance, execution, capability, evidence, ephemeral software.

Organizational design guide: organization, cell, role, seat, actor, project, mission team, authority edge, Steward, Challenger, and worker.

Chief-of-Staff and Companion guide, including Mator as the reference example without making Mator the universal default identity.

Proactivity guide: heartbeat versus event wake versus automation versus reflection, retry taxonomy, agendas, next wakes, and operator-attention policy.

Operator guide: strategic direction, portfolio briefings, deliverable judgment, material approvals, appointments, risk decisions, external identity enrollment/revocation, attention policy, and out-of-band action reconciliation—explicitly excluding code review, debugging, worktree management, and exact-head execution.

Messaging guide: room binding, WhatsApp deployment choices, Telegram, group safety, voice/media, delivery state, and platform-policy caveats.

Ten-minute macOS quick start.

Migration guide from Python 0.10.0 and Sovereign Agent 0.7.0.

Provider setup and capability matrix for Claude Code, Codex, and Cursor.

Controlling guide: Kostenarten/Kostenstellen/Kostenträger mapping, observed versus estimated resources, Restaufwand trend, Soll/Ist, the bounded variance vocabulary, value evidence, and anti-Goodhart rules.

Loopie Louie guide: qualitative judgment, interpretation proposals, coherent revision rounds, delegated allowances, comparative evaluation, continuation/escalation, and why it is a policy rather than a lifecycle.

Execution-topology guide: sequential default, ownership keys, independence evidence, provider-native delegation budgets, helper non-authority, and vendor replacement.

Recovery runbook: daemon crash, stalled actor, corrupt mailbox, lost worktree, expired credential, failed provider resume.

Security model distinguishing governance, approval, workspace isolation, provider sandboxing, and host isolation.

"Why temporary software?" guide with discard, retain, and promote examples.

Contract versioning and ZeoCore integration guide.

## Open design constraints resolved by this SOW

One product or two? One production product: Zero Employee in Go. Sovereign Agent remains educational/reference Python.

Governance plane versus execution plane? Internal module boundary, not separate deployables in v1.

Does Go replace the intelligence runtimes? No. It supervises them through adapters.

Are actors provider sessions? No. Provider sessions are revocable bindings of durable actors.

Database or filesystem? Inspectable files are authority/evidence; SQLite is a rebuildable operational index.

How does communication become automatic? The daemon owns addressable actor instances, mailboxes, leases, wakeups, and bounded turn dispatch.

How is software ephemeral? Execution-local by default, TTL-governed, evidence-bearing, and removed at closeout unless explicitly promoted.

What is the unit of success? An accepted outcome receipt, not a completed chat, commit, task, or agent claim.

What is the operator-facing role called? Chief of Staff. Companion names its personalized embodiment; organizational interface names its technical responsibility.

Is the Chief of Staff the whole organization? No. It routes, follows up, synthesizes, represents, and protects operator attention. Functional Stewards own specialized outcomes.

Are Master and Sparring the organization chart? No. They remain compatibility names for the Steward and Challenger archetypes that can be instantiated across functions and projects.

How is the firm organized? Durable functional cells contribute seats to temporary cross-functional projects under a typed authority graph and singular outcome accountability.

How does it act without micromanagement? Durable agendas, event wakes, automations, retry policy, reconciliation, maintenance, and bounded reflection keep work moving; the Chief of Staff reports material state changes proactively.

Is WhatsApp the organization? No. It is a first-class access surface over governed rooms. Organizational state survives channel loss, replacement, and policy changes.

Do tokens measure value? No. Tokens and provider charges measure resources; accepted deliveries, judgments, outcomes, market signals, risk reduction, and learning demonstrate value separately.

How does iterative improvement work? Through Loopie Louie, a bounded refinement policy over existing objects with one immutable round record—not a new lifecycle or an endless provider loop.

Who chooses fan-out? ZEO. Provider runtimes execute the admitted topology; delegation depth is zero by default and any helper allowance is bounded, attributed, non-authoritative, and unable to satisfy independent review.

## Sources checked on 2026-08-25

zeroemployeeorg/zero-employee, tag v0.10.0, commit c011ce8e36f79b438972908f53c6b274743d8ff2; current main also inspected at 22b9f57344f9a5f57dfe0e8e8d9c6d07a40c3487.

zeroemployeeorg/sovereign-agent, tag v0.7.0, commit be2a41bbee202c52a40b2e87c00215827be302a0; current main also inspected at 5a507b39875d2311b895c3371cdd8c7dd17414b7.

OpenAI Codex non-interactive mode and Codex SDK.

Claude Code programmatic/headless use and Agent SDK overview.

Cursor CLI output formats, Cursor ACP, and Cursor TypeScript SDK.

OpenClaw heartbeat design, WhatsApp channel, and linked-device credential-loss caution (issue #92546).

NanoClaw for per-group workspace/memory isolation, scheduled work, channel transformations, and container boundaries.

Hermes Agent for cross-channel continuity, scheduled delivery, reusable skills, and memory; persisted-versus-live heartbeat recovery caution (issue #92584).

NVIDIA NemoClaw for externally enforced sandbox policy and the independent-verification gap (issue #800).

Telegram Bot API introduction and bot feature reference.

WhatsApp Business AI-platform policy background (TechCrunch) and the evolving European regulatory position (Reuters); production eligibility requires current policy and legal review rather than assumptions frozen into this SOW.
