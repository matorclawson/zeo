---
genre: principal-recon
project: zero-employee
scope: "runtime:continuous-operations; runtime:recurring-obligations; artifact:lineage; ci:boundary"
created: 2026-09-03
updated: 2026-09-03
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 hard-byte and primary-source recon under Operator direction; architecture, sequencing and acceptance criteria only. No dependency, install, credential, provider-setting, implementation, merge or external-effect authority."
correlation_id: corr_continuous_operations_lifecycle
org_provider_main: 3d47cb0307d9c8ddb699ba5a330a2c024f58ca52
work_provider_main: c0732cea5ade754fe7abc07e604cedd185503c1d
related_programs: [Unit-2D-III, Unit-2D-IV, Unit-4, Unit-5, Unit-7, Unit-11, APP-V0, LC0]
---

# Principal recon — continuous operations, artifact lineage and the CI boundary

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

The Operator's intuition is correct, with one important naming correction:

> Lucy and David's bookkeeping, quote follow-up and other permanent business loops are
> **continuous operations**, not continuous integration.

ZEO should define a provider-neutral **Continuous Operations Kernel** (`COK0`) in
`zeo-runtime`. It owns recurring obligations, finite occurrences, artifact lineage,
quality evidence, decisions, effects, reconciliation and carry-forward. It composes the
already-designed Units 4, 5, 7 and 11; it does not replace them.

Local CI remains a separate execution plane for software candidates. Briefs 48 and 49
remain operative: Woodpecker is still the preferred source-CI executor only if the
APP-V0/no-forge seam survives LC0-P0; Buildbot remains the fallback; no provider-connected
local CI starts before APP-V0 has real hands. A Woodpecker cron may wake a verifier. It may
not create business truth, authorize an effect, close a period or decide that an artifact
is good.

It is **not too early to define and review this object model**. It is too early to install
Temporal, Airflow or Dagster, or to build a second scheduler while Unit 5 and the 2D
journals remain unfinished. These systems are reference models and possible future
execution adapters, not new ZEO authority stores.

The governing design is:

```text
RecurringObligation version
        |
        | deterministic due/event evaluation
        v
finite Occurrence ------------ missed-window/backfill policy
        |
        v
admission + ownership + budget (Units 4/5)
        |
        v
bounded attempts and artifact revisions
        |
        v
checks -> review/decision -> authorized effect (Units 5/7)
        |
        v
effect reconciliation -> immutable close -> carry-forward
        |
        +-------- next finite Occurrence, never one immortal packet
```

## 1. The distinction that prevents a category error

### 1.1 Continuous integration

CI answers a narrow software-delivery question: did the declared gates run against these
exact source bytes, base bytes, dependencies, toolchain and executor, and what happened?
Brief 48 already defines that boundary and chooses a local executor conditionally. Brief
49 places APP-V0 between GitHub and any local executor.

CI inputs are candidate source generations. CI outputs are verification evidence. A CI
run is neither an organizational mandate nor an authorization.

### 1.2 Continuous operations

A continuous operation answers a different question: which obligations are due or
event-triggered, what finite occurrence exists for this window, who owns it, what artifact
revision and evidence were produced, whether a decision or effect is authorized, whether
the effect actually happened, and what must carry into the next window?

The operation can be permanent while each occurrence is finite. That distinction supplies
bounded budgets, idempotency, reviewable closure, recovery and meaningful history.

### 1.3 Continuous improvement

An artifact does not improve merely because a loop ran again. Improvement is a claim
requiring:

1. a named artifact family and immutable prior revision;
2. a new immutable revision bound to its inputs and producing occurrence;
3. declared checks and, where perceptual or judgmental, a qualified reviewer;
4. a comparator or acceptance standard appropriate to the artifact;
5. a recorded verdict, including `NO_PROVEN_IMPROVEMENT`; and
6. an authorized publication or effect where external state changes.

The system may continually produce candidates. It may never silently overwrite history
or call novelty improvement.

## 2. Hard-byte ground in the current program

Ground was read at org `3d47cb0307d9c8ddb699ba5a330a2c024f58ca52` and work
`c0732cea5ade754fe7abc07e604cedd185503c1d`.

### 2.1 What already exists in design

- Unit 4, `05-unit-4.md:20-24`, already defines routing, endpoints, ownership leases,
  delivery attempts and mailbox projection. Lines 54-71 define durable state machines,
  idempotent dispatch and journal-backed projections.
- Unit 5, `06-unit-5.md:24-34`, already defines allowances, attempt usage, variance,
  retry, refinement and attention. Lines 54-56 forbid blind retry after an ambiguous
  effect. Lines 78-80 define scheduler and coalesced-attention policy. Lines 97-102 place
  the kernel, reconciliation, refinement and seven-day proof in the implementation map.
- Unit 7, `08-unit-7.md:20`, puts reusable credentials outside models. Lines 67 and 88
  require ambiguous effects to reconcile before retry and define exact workspace leases.
- Unit 11, `12-unit-11.md:34-36`, already requires a seven-day unattended portfolio in
  which ZEO routes, executes, retries, reviews, integrates, reconciles and preserves
  unresolved work without Operator-carried messages or manual cleanup.
- Briefs 48 and 49 already define local CI and bind it behind APP-V0. Brief 49
  `:201-225` records that APP-V0 A-C are real but no live provider client/effect exists at
  the cited work head.

These are not loose analogies. They are most of the continuous-operations substrate.

### 2.2 What is missing

The current unit briefs do not define one governed object that says:

- this business obligation recurs under this versioned policy;
- this precise time/event window has exactly one occurrence identity;
- these artifact revisions belong to that occurrence and lineage;
- this occurrence closed, was intentionally skipped, or carried debt forward;
- a missed window was caught up, refused or combined under an explicit policy; and
- changing the cadence or procedure affects future occurrences without rewriting past
  ones.

Without those objects, a cron job could create work but could not prove the difference
between due, duplicate, late, skipped, closed or reconciled. The scheduler would be a wake
mechanism wearing the authority of a business ledger.

### 2.3 Current sequencing constraints remain real

This recon does not jump the accepted runtime frontier. COK0 depends on durable native
messages and reconciliation (2D-III/2D-IV), ownership and delivery (Unit 4), and the Unit
5 budget/retry/attention kernel. Real external effects depend on Unit 7. Its product-level
proof belongs in Unit 11.

Likewise, LC0 still waits behind APP-V0 D/E under brief 49. Naming COK0 cannot create a
second executor, a second Master clock or an implicit implementation release.

## 3. Primary-source comparison

Observed 2026-09-03. Moving upstream facts must be rechecked at implementation time.

| System | What its own documentation establishes | What ZEO should adopt | What ZEO must not delegate |
|---|---|---|---|
| Woodpecker CI | Workflows run declared steps; `cron` is one trigger alongside push, PR, tag and manual events. A failed step normally fails the workflow. | Exact, isolated execution of source gates; possibly a wake/adaptor fixture. | Recurring-obligation identity, authority, artifact truth, decision, external-effect reconciliation. |
| Temporal | Workflow state is reconstructed from ordered event history; schedules are independently identified and define overlap, catch-up, pause and backfill policies. | Event-history discipline; separate schedule identity; explicit overlap/catch-up/backfill policy; deterministic replay as a reference standard. | ZEO's mandate, seat authority, capability custody or canonical journal. Do not install yet. |
| Kubernetes controllers | A controller repeatedly compares desired and current state, acts toward convergence, and reports observed state; controllers manage bounded aspects. | Level-triggered reconciliation and one owner per controlled object. A missed notification cannot be the only path to repair. | Business desirability or authority. No requirement to deploy Kubernetes. |
| Dagster | Declarative automation launches runs from asset/dependency status; conditions cover cron, eager dependency change and missing partitions; asset checks verify individual properties. | Artifact-family lineage, partition/window awareness, explicit quality checks, dependency-triggered freshness. | Human taste, legal/accounting sign-off, or ZEO organizational authority. Do not adopt its Python runtime now. |
| Airflow | A DAG describes scheduled finite task runs; each DAG run has a data interval and backfill can instantiate past intervals. Recent state-store docs distinguish per-run checkpoints from cross-run asset watermarks. | Finite occurrences, explicit data windows, backfill, idempotent tasks, separate run and cross-run state. | Long-lived human/authority semantics or ambiguous-effect safety. Do not add a Python control plane now. |

Primary references:

- Woodpecker workflow events and execution:
  <https://woodpecker-ci.org/docs/usage/workflow-syntax>
- Woodpecker cron configuration: <https://woodpecker-ci.org/docs/usage/cron>
- Temporal workflow event history and replay: <https://docs.temporal.io/workflows>
- Temporal schedules, overlap, catch-up and backfill: <https://docs.temporal.io/schedule>
- Kubernetes controller pattern:
  <https://kubernetes.io/docs/concepts/architecture/controller/>
- Dagster declarative automation:
  <https://docs.dagster.io/guides/automate/declarative-automation>
- Dagster asset checks: <https://docs.dagster.io/guides/test/asset-checks>
- Airflow DAGs and finite DAG runs:
  <https://airflow.apache.org/docs/apache-airflow/stable/core-concepts/dags.html>
- Airflow task/asset state distinction:
  <https://airflow.apache.org/docs/apache-airflow/stable/core-concepts/task-and-asset-state-store.html>

## 4. COK0 governed objects

### 4.1 `RecurringObligation`

Versioned policy, never mutable history:

```text
obligation_id
organization_id / project_id
mandate_id and authorizing decision
artifact_family_ids
trigger_spec: calendar | interval | event | reconciliation
time_zone and calendar version
window_policy
overlap_policy
catchup_policy and maximum lateness
admission_requirements
ownership_keys
allowance_policy
quality_plan
decision_policy
effect_policy
attention_policy
effective_from / effective_until
supersedes_version
```

A policy edit creates a new version. It never changes which policy governed an existing
occurrence.

### 4.2 `Occurrence`

One immutable identity per obligation version and trigger window/event:

```text
occurrence_id = digest(obligation_version, canonical_window_or_event_key)
scheduled_for / window_start / window_end
observed_due_at
admission_state and reason
packet_id / attempt_ids / ownership_fence
artifact_revision_ids
check_receipt_ids / verdict_ids / decision_ids
effect_request_ids / effect_receipt_ids
reconciliation_state
carry_forward_ids
terminal_state and closure_receipt
```

Repeated evaluation of the same due window resolves the same identity. It cannot mint a
second occurrence.

### 4.3 `ArtifactFamily` and `ArtifactRevision`

An artifact family names the durable business object: for example, `books:2026-09`,
`weekly-brief:2026-W36`, or `customer-quote:<quote-id>`. Each revision is immutable and
binds:

- bytes/content digest and storage locator;
- producing occurrence and attempt;
- input revisions and external observations;
- compiler/model/toolchain identity where relevant;
- checks and review verdicts;
- sensitivity and retention policy;
- publication/effect receipt; and
- `supersedes_revision` without deleting its predecessor.

### 4.4 `CheckReceipt`, `DecisionRequest`, `EffectReceipt`, `CarryForward`

Checks state what was tested, on which exact revision, by which instrument, with skips and
blind spots. A check passing grants no authority.

A decision request contains only the material judgment standing policy cannot make. An
effect receipt records observed external state and idempotency evidence. A carry-forward
record names unresolved debt, why it survived closure, and which future occurrence must
admit it.

## 5. State machines

### 5.1 Obligation

```text
DRAFT -> ACTIVE -> PAUSED -> ACTIVE
                 \-> RETIRED
ACTIVE ----------------> SUPERSEDED
```

Pausing future starts does not cancel an already-admitted occurrence. Superseding policy
does not rewrite history.

### 5.2 Occurrence

```text
PLANNED -> DUE -> ADMITTED -> CLAIMED -> WORKING -> EVALUATING
                                              |          |
                                              |          +-> REVIEW_WAIT
                                              |                    |
                                              +--------------------+
                                                                   v
AUTHORIZED -> EFFECTING -> RECONCILING -> CLOSED
```

Resting alternatives are `HELD`, `FAILED_RETRYABLE`, `FAILED_TERMINAL`,
`SKIPPED_BY_POLICY`, and `CLOSED_WITH_CARRY_FORWARD`. `FAILED_RETRYABLE` always creates a
new attempt. `EFFECT_AMBIGUOUS` can only enter `RECONCILING`, never a blind retry.

### 5.3 Artifact revision

```text
CANDIDATE -> CHECKED -> REVIEWED -> ACCEPTED -> PUBLISHED
        \-> REJECTED       \-> NO_PROVEN_IMPROVEMENT
```

These states are claims bound to receipts, not filenames or mutable provider badges.

## 6. The bookkeeping fixture

Bookkeeping is the right first sandbox because it exposes recurrence, append-only truth,
late evidence, reconciliation, adjustment and period closure without requiring aesthetic
judgment.

Example monthly obligation:

1. Transaction observations append throughout the month with provider identity and
   deduplication keys.
2. A month-end occurrence materializes exactly once for the canonical accounting period.
3. It verifies source completeness, reconciles accounts and produces an exception set.
4. Unambiguous policy repairs may run within allowance; material exceptions route to the
   qualified human.
5. The accepted close artifact is immutable.
6. A later correction is an adjustment occurrence and a new revision, never a rewrite of
   the closed books.
7. The next month receives declared carry-forward, not hidden state in an agent session.

This fixture is a runtime proof, not permission to implement real accounting treatment or
touch live bank/provider credentials. Domain rules and retained-professional authority
remain separate gates.

## 7. Where CI participates

CI validates the code and declarative definitions that implement continuous operations:

- compile and test obligation schemas and transitions;
- replay known event histories deterministically;
- fuzz duplicate, late, reordered and missing events;
- validate artifact compilers and checks on fixtures;
- run migrations against disposable stores;
- test adapters without live credentials; and
- certify exact candidate and post-integration bytes.

CI does not own the live obligation clock or business state. A CI outage leaves an
obligation due. A green cron pipeline cannot close an occurrence. A CI rerun cannot repeat
an external effect. Local CI evidence enters ZEO through APP-V0 under briefs 48/49.

## 8. Provider and dependency ruling

### 8.1 No workflow engine dependency now

Do not install Temporal, Airflow or Dagster for COK0. Adding any would create a second
scheduler/state store before the ZEO object boundary exists and before the current runtime
frontier reaches its own routing, retry and reconciliation units.

Temporal is the strongest future candidate for a **durable execution adapter** because
its event history, replay and schedule policies closely match the needed mechanics and it
has a Go SDK. That is not an adoption decision. A later bounded spike must compare:

1. native ZEO journal plus launchd scheduler;
2. Temporal as a replaceable execution adapter; and
3. crash/replay/upgrade operational cost on matormini.

Whichever executor wins, ZEO remains able to reconstruct authoritative obligation and
occurrence state without the executor database. Provider run IDs are observations, never
canonical identities.

### 8.2 Airflow and Dagster disposition

Their interval, partition, lineage and check semantics inform the model. Their Python
control planes do not fit the current Go runtime boundary, credential architecture or
organizational authority model well enough to justify adoption.

### 8.3 Woodpecker disposition

Woodpecker remains in LC0 only. Its cron support does not promote it into COK0. At most, a
Woodpecker cron can exercise a non-authoritative projection or test fixture.

## 9. Acceptance floor

Every refusal probe is run against a known-bad control first.

1. Evaluating one due window repeatedly creates exactly one occurrence.
2. Two controllers racing on the same due window yield one winner and one fenced loser.
3. A missed window follows the recorded catch-up policy; it is never silently forgotten.
4. Backfill creates the exact historical windows requested and cannot alter already-closed
   occurrences.
5. Daylight-saving and time-zone database changes cannot duplicate or erase a window.
6. Changing cadence creates a new obligation version and does not reinterpret history.
7. An active occurrence at the next tick follows the declared overlap policy.
8. A process crash after attempt admission resumes without duplicating the attempt.
9. A crash after an external effect but before its receipt enters reconciliation and does
   not retry.
10. Duplicate provider events converge by idempotency key.
11. A stale ownership fence cannot write an artifact revision or effect receipt.
12. A passing check cannot authorize review, publication or effect.
13. A check bound to revision A cannot satisfy revision B.
14. `NO_PROVEN_IMPROVEMENT` is a valid terminal artifact verdict and cannot be relabeled
    success by presence of new bytes.
15. A closed accounting period cannot be overwritten; a correction creates an adjustment
    occurrence and new revision.
16. Unresolved debt closes only through an explicit carry-forward receipt.
17. A paused obligation starts no new occurrence but preserves already-admitted work.
18. A retired obligation cannot be resurrected by an old scheduler projection.
19. CI unavailable leaves the live obligation visible as due/blocked; it never erases it.
20. A green Woodpecker cron creates no business authority or closure.
21. Loss of an execution-provider database reconstructs authoritative state from ZEO
    journals and reports execution uncertainty honestly.
22. Replay produces the same decisions from the same event history; external calls are
    represented by recorded activities/effects, not repeated during replay.
23. Artifact and receipt logs redact secrets and sensitive bookkeeping payloads.
24. Attention coalesces routine exceptions and wakes the Operator only for a material
    judgment or terminal uncertainty.
25. A seven-day accelerated simulation spans due, late, duplicate, pause, policy change,
    crash, ambiguous effect, adjustment and carry-forward with bounded attention.
26. A month-close fixture shows finite closure and next-period continuity without an
    immortal packet.

## 10. Sequencing

```text
NOW     Review and disposition of this COK0 architecture
        no implementation clock

FIRST   Existing accepted frontier
        T0-R0 -> RIM0 -> 2D-III -> 2D-IV

THEN    Units 4 and 5 minimum substrate
        routing/ownership/delivery + allowance/retry/attention/reconciliation

COK0-A  Schema and journal events
        obligation versions, occurrences, lineage, checks, carry-forward

COK0-B  Deterministic evaluator and reconciliation controller
        native journal + launchd only for the first proof

COK0-C  Bookkeeping sandbox fixture
        synthetic data, no live credentials or accounting authority

COK0-D  Optional executor bake-off
        native versus Temporal adapter; evidence before dependency ruling

LATER   Unit 7 live effects and Unit 11 seven-day portfolio proof
```

LC0 follows its own already-ruled APP-V0 sequence. COK0 and LC0 may eventually use the
same local compute, but path disjointness alone does not create a second executor or
license concurrent clocks.

## 11. Questions for Sparring

1. Is COK0 a faithful composition seam over Units 4/5/7/11, or does it duplicate a hidden
   adopted object?
2. Does finite occurrence identity close the permanent-loop/unbounded-packet hazard?
3. Are obligation versioning, overlap, catch-up, pause and backfill policies sufficiently
   explicit to prevent scheduler semantics living in code?
4. Does the artifact lineage model distinguish new, improved, accepted and published?
5. Is the bookkeeping fixture safe and representative without smuggling accounting
   authority into the runtime?
6. Is Temporal correctly held as a future replaceable adapter rather than adopted now?
7. Does any sequence edge jump the live runtime frontier or create hidden parallelism?
8. Which acceptance probe would still allow a duplicate or ambiguous external effect?

## 12. Immediate disposition

1. File this brief in the governed org corpus and request exact-head Sparring review.
2. Add COK0 as one row in the consolidated dependency map only after that review and the
   map's current predecessor gates.
3. Do not start implementation, install a workflow engine, create a live schedule, handle
   credentials, or alter provider settings under this brief.
4. Keep building the already-authorized runtime sequence. This recon is a durable design
   input, not a reason to stop the frontier.

## 13. Evidence limits and self-lint

This brief proves the cited local bytes existed at the named heads and records what the
linked primary documentation stated on 2026-09-03. It does not prove an unbuilt COK0,
provider availability, real bookkeeping correctness, APP-V0 D/E, LC0, or any external
effect.

`sow-lint` may report this `principal-recon` genre as ungraded. If so, a successful
workflow proves only that the linter ran, not that this document received a mechanical
grade. The exact-head Sparring verdict remains the review floor; provider review state is
navigation, never evidence.
