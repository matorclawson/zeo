**Created:** 2026-10-21 · **Last-updated:** 2026-10-21 · **Status:** ACTIVE

# Operator mandate: ZeoAgenda, 2026-10-21 about 16:22Z

Given by the operator in the Architect's session at about 16:22Z, word for word below. The only edit is that the two parts are labelled. His instruction to the Architect with it: "we are summoning the seat for zeoagenda, it already has an empty repo available in /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoagenda" (remote rodriveracom/zeoagenda). "Align with zeoruntime-maintainer, zeomessenger-maintainer, zeocontrolling-maintainer, zeoapp-maintainer, pomar-maintainer and zeoledger-maintainer on who exposes what and how they support or enable zeoagenda-maintainer to implement zeoagenda and also the things that they already provide that zeoagenda can consume or that the zeoagenda-maintainer only needs to wrap or extend, etc".

---

## Part 1: the mandate

I would call it **ZeoAgenda**: the organization's system for commitments, recurring work, and capacity planning.

"Agenda" works for both a seat's daily plan and the organization's priorities. It also leaves room for deadlines, follow-ups, and resource trade-offs beyond a calendar.

Its mandate should be:

> **ZeoAgenda ensures that organizational commitments become actionable at the right time, are planned against available capacity and budgets, and are explicitly replanned when circumstances change. It preserves these obligations across agent sessions and makes missed or endangered commitments visible.**

**ZeoAgenda owns the plan; each seat owns its delivery.** It can detect, schedule, and escalate a missed commitment, but it cannot guarantee a successful result simply by launching an agent.

### What it owns

- **Durable commitments:** owner, intended outcome, deadline or execution window, priority, dependencies, and acceptance criteria.
- **Recurring obligations:** recurrence rules, timezone, preparation time, and catch-up or skip policies.
- **Reminders and follow-ups:** time-based triggers and conditional obligations such as "follow up if no reply by Thursday."
- **Seat agendas:** what is due, planned, underway, blocked, and at risk.
- **Capacity planning:** estimated execution time, concurrency needs, and resource requirements, reconciled with observed consumption and availability.
- **Replanning:** proposed or authorized changes to timing, scope, delegation, and priority.
- **Schedule reliability:** persistent triggers, recovery after downtime, and tracking each occurrence independently.

A recurring definition such as "publish every weekday" should generate individual occurrences. Tuesday's missed post must remain visible even when Wednesday's post succeeds.

### How the responsibilities fit together

These are **proposed boundaries**, to be checked against the components' current contracts.

| Component | Owns | Relationship with ZeoAgenda |
|---|---|---|
| **ZeoAgenda** | Commitments, recurrence, schedules, planned allocations, and schedule risk | Determines what is due and requests execution or replanning within its authority. |
| **ZeoRuntime** | Agent execution lifecycle and execution availability | Receives execution requests; reports admission, start, interruption, termination, and execution status. Agenda must distinguish a requested run from an actual start. |
| **ZeoMessenger** | Durable communication, delivery, threads, and communication acknowledgements | Carries reminders, assignments, follow-ups, and escalations. A delivered or acknowledged message does not by itself mean that work was completed. |
| **ZeoLedger** | Authoritative organizational records, mandates, decisions, and accepted evidence | Supplies the authority behind commitments and retains consequential decisions and acceptance records. Agenda maintains the operational schedule and links to these records. |
| **ZeoControlling** | Resource accounting, budget availability, and budget controls | Supplies measured consumption, estimates, and authorized budget envelopes. Agenda forecasts demand and proposes allocations; Controlling validates reservations and enforces its financial controls. |
| **Architect** | Cross-seat priorities, organizational design, and decisions beyond delegated authority | Resolves conflicting commitments, approves structural capacity changes, and decides trade-offs that seats or Agenda cannot settle themselves. |

The central distinction is between **authority, planning, communication, execution, and accounting**. These should cooperate without each maintaining its own competing version of the plan.

For example, Messenger can retain the promise made in a conversation, while Agenda holds the corresponding scheduled commitment linked to that message. Ledger can record the decision establishing a recurring responsibility, while Agenda manages its individual occurrences. Neither requires copying every scheduling update into a governance document.

### Its decision rights

ZeoAgenda should have enough authority to keep routine work moving:

| Decision | Default authority |
|---|---|
| Trigger an existing recurring obligation | Agenda, under the obligation's standing authorization |
| Remind an owner or follow up on an overdue dependency | Agenda, under the configured follow-up policy |
| Reorder flexible work within a seat's agreed priorities | Seat, assisted by Agenda |
| Retry an interrupted occurrence | Agenda, within retry, budget, and duplicate-prevention limits |
| Spawn a bounded subagent | Seat, within delegated concurrency, access, and budget limits |
| Move a committed deadline or drop a deliverable | Commitment owner and affected parties, or Architect when priorities conflict |
| Create a durable seat | Architect or an explicitly delegated provisioning authority |
| Increase a budget or override a spending limit | The designated budget authority; Agenda cannot grant this itself |

**Agents should be able to propose their own plans and request help. They should not be able to manufacture new capacity by silently expanding their authority or spending envelope.**

Architect should receive exceptions requiring judgment, rather than every reminder. A useful escalation would be:

> "The newsletter and release qualification compete for the remaining shared allowance. Both are due tomorrow. Deferring exploratory research is insufficient. Recommend preserving the newsletter commitment and moving release qualification by one day. Decision needed by 14:00."

That presents a conflict, a recommendation, and a decision deadline.

### How a recurring task should run

For "publish every morning," the relationship would be:

1. **Ledger** records the standing mandate and applicable publishing authority.
2. **Agenda** creates the next occurrence and plans preparation, review, and publishing time.
3. **Controlling** confirms the applicable resource envelope.
4. **Runtime** admits and starts the work; **Messenger** carries coordination where needed.
5. The responsible seat produces the result and the required completion evidence.
6. **Agenda** updates the occurrence based on that evidence, reconciles consumption, and replans outstanding work.
7. **Architect** intervenes only when the exception exceeds delegated authority.

Retries must refer to the same occurrence. The publishing operation also needs duplicate protection: a scheduler alone cannot prevent a repeated external action after an interrupted response.

### The first mandate I would give its seat

> **Establish ZeoAgenda as the durable planning and recurrence service for ZEO. Deliver reliable recurring obligations, reminders, per-seat agendas, and explicit missed-work recovery. Integrate with ZeoRuntime for execution, ZeoMessenger for communication, ZeoLedger for authority and evidence, and ZeoControlling for budget visibility. Escalate unresolved cross-seat priority and capacity conflicts to Architect.**
>
> **Demonstrate one recurring workflow across seven days, including session replacement, service downtime, a missed execution window, duplicate-trigger handling, and a budget-related deferral. Every occurrence must have an accountable owner and an explicit outcome.**

I would start with that reliable scheduling foundation, then add increasingly capable planning. **ZeoAgenda should first make the organization remember and act; its next responsibility is helping the organization decide what can realistically fit.**

---

## Part 2: the implementation

**ZeoAgenda should be a Go service that persists obligations, calculates when they become actionable, requests execution, and tracks each occurrence through to an explicit outcome.** Agents use its API to manage their agendas. The service keeps running independently of their sessions.

The distinction from our earlier discussion is that **the Go implementation performs scheduling, bookkeeping, constraint checks, and recovery. Agents make the judgments involved in planning and prioritization.**

### 1. Persist obligations and their occurrences

It needs three principal objects:

| Object | Purpose | Example |
|---|---|---|
| **Obligation** | Defines work that must happen once or repeatedly | "Publish a social post every weekday at 09:00 Europe/London." |
| **Occurrence** | Tracks one particular instance of that obligation | "The post for 22 October." |
| **Attempt** | Tracks one execution attempt for an occurrence | "First run interrupted; second run resumed the same work." |

An obligation should include:

- Stable ID, owning seat, and originating instruction or authority reference.
- Task description or reference to a maintained procedure.
- Schedule, timezone, preparation window, and deadline.
- Priority, dependencies, and completion requirements.
- Resource estimates and applicable budget reference.
- Retry, overlap, missed-window, and escalation policies.

**Obligations belong to stable seat identities, never terminal names or individual sessions.**

### 2. Run a durable scheduler

The service should:

- Calculate upcoming occurrences from one-time and recurring schedules.
- Persist occurrences before requesting any external action.
- Detect due work, deadlines, expired execution leases, and overdue dependencies.
- Recover after restart by reconciling persisted state.
- Apply each obligation's catch-up policy: run late, skip explicitly, or escalate.
- Prevent overlapping occurrences where the workflow prohibits them.
- Handle timezone changes and daylight-saving transitions through explicit scheduling rules.

Start with one active scheduler and durable storage. There is no need to introduce distributed scheduling before multiple active instances are actually required.

### 3. Request execution and reconcile what happened

When work becomes due, ZeoAgenda should submit an execution request to ZeoRuntime containing:

```text
occurrence_id
attempt_id
owner_seat_id
task_reference
input_references
deadline
budget_reference
idempotency_key
```

The exact contract must be agreed with Runtime. Agenda must record separate facts:

**Execution requested → execution admitted → execution started → result reported → completion accepted.**

A successful request does not mean an agent started. A terminated process does not establish whether the task succeeded.

If the response is lost, Agenda should reconcile using the request's stable identity before creating another attempt. It should retain interrupted and unsuccessful attempts as history.

### 4. Implement reminders as durable conditions

Reminders should support:

- **Time:** "Remind me tomorrow at 10:00."
- **Deadline:** "Warn me two hours before this is due."
- **No response:** "Follow up if this request remains unanswered after four hours."
- **Dependency:** "Make this actionable when the review is accepted."

ZeoMessenger supplies communication events; Agenda evaluates the configured conditions and requests the appropriate notification or execution.

A reminder must distinguish **notify only** from **start work**. Sending a reminder should not automatically launch an expensive agent session.

### 5. Provide an agenda and planning API

Agents need structured operations such as:

```text
agenda.list
obligation.create
obligation.update
obligation.pause
occurrence.defer
occurrence.report_result
plan.propose
plan.commit
capacity.inspect
```

These are illustrative operation names, not a prescribed transport.

The implementation should answer:

- What do I own?
- What is due next?
- What is overdue or blocked?
- What work is already allocated to this period?
- Which commitments conflict with available capacity?
- What changed since I last inspected my agenda?

Expose this through a machine-readable API and CLI; an MCP adapter can expose the same operations. All mutations need authorization, validation, and an audit trail.

### 6. Check plans against resource constraints

**Go should calculate feasibility from declared inputs; it should not invent estimates or independently decide which business outcome matters more.**

For example, a seat proposes:

```text
Task A: 90 minutes, estimated token usage, deadline 14:00
Task B: 45 minutes, estimated token usage, deadline 15:00
Concurrency limit: 1
```

Agenda can detect overlapping allocations, insufficient time, missing dependencies, or projected allowance exhaustion.

Its inputs come from:

| Input | Source |
|---|---|
| Execution slots and environment availability | ZeoRuntime |
| Resource balances, consumption, and authorized budgets | ZeoControlling |
| Task estimates and proposed sequencing | Responsible agent |
| Organizational priorities and delegated authority | Applicable Ledger records and Architect decisions |

Keep measured balances, estimated consumption, and unknown values distinguishable. Initially, simple allocations and conflict detection are sufficient. Automated optimization can come later.

When a plan cannot fit, Agenda should return a structured conflict for the seat to resolve. The seat may propose deferral, reduced scope, or delegation. Requests for new durable seats go to Architect through the established organizational process.

### 7. Keep completion evidence separate from execution status

The implementation should support an occurrence lifecycle along these lines:

```text
planned → ready → dispatched → running → awaiting_acceptance → completed
```

It must also represent blocked, cancelled, skipped, and unsuccessful outcomes, with reasons. An unsuccessful attempt can lead to a retry without closing the occurrence.

Deadline status should be tracked separately: **an occurrence can be running and overdue at the same time.**

For a social post, completion might require a publication ID and verification from the publishing integration. For reviewed code, it might require an authorized reviewer's acceptance. Agenda records and checks the required evidence references; it does not treat an agent's "done" message as universally sufficient.

### Component boundaries

| Component | What the Go service uses it for |
|---|---|
| **ZeoRuntime** | Request, inspect, and reconcile execution. Runtime owns processes and sessions. |
| **ZeoMessenger** | Deliver notifications and escalations; observe relevant communication events. Messenger owns message delivery. |
| **ZeoLedger** | Reference mandates, authority, decisions, and accepted evidence. Agenda owns live scheduling state. |
| **ZeoControlling** | Obtain resource information and request budget authorization or reservations where supported. Controlling owns accounting. |
| **Architect** | Receive unresolved priority conflicts and structural capacity requests. Architect is a decision authority, not the scheduler loop. |

These integrations need explicit contracts; the implementation must not assume the necessary endpoints already exist.

### First Go deliverable

I would commission:

**A daemon, a durable database, a scheduling engine, an API/CLI, and adapters for Runtime and Messenger.**

Its first acceptance scenario should demonstrate:

1. A seat creates a recurring obligation through the API.
2. Agenda creates the occurrence and requests execution at the correct time.
3. Restarting Agenda or replacing the agent session preserves the obligation.
4. A lost execution response is reconciled without blindly launching duplicate work.
5. An interrupted attempt follows the configured retry policy.
6. A missed window produces an explicit catch-up, skip, or escalation outcome.
7. Completion requires the configured evidence.
8. The seat can inspect the history and next occurrence.

Use a controllable clock to test recurrence and failure recovery without waiting days, followed by a real recurring pilot.

**That is the implementation's core: a durable temporal work service with agent-facing planning operations.** The "Sunsama for agents" experience is built on top of that reliable foundation.
