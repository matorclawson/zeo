**Created:** 2026-10-30 · **Last-updated:** 2026-10-30 · **Status:** ACTIVE

# Operator direction: resource-backed planning and execution

Given by the operator in chat to the Architect, 30 Oct 2026 about 16:12Z. His words first, verbatim, then his instruction verbatim.

> you are aware that the newsletter will be by then 2.5 weeks late? and that even then, this does not mean that the resources need to be prepared last minute? We already discussed that as these are foundations, we can batch produce everything, and that's why i said we need dedicated seats here. More broadly we have this to execute:

---

Architect — implement a resource-backed planning and execution system using our existing services.

We must stop assigning comfortable dates, negotiating every start through messages, and confusing a reserved window with actual execution. The ZEOconnect five-minute test illustrates the failure: capacity was allocated, but the job did not start because Runtime’s actor remained the manual dispatcher.

This instruction does not relax existing isolation, review or deployment controls. It requires their execution to become programmatic.

**1. Establish one ownership model across the existing products.**

| Component | Responsibility |
|---|---|
| Operator / Architect | Business priorities, required delivery dates, acceptance criteria and exceptions |
| Zeoagenda | Work items, dependencies, assigned work periods and the calendar projection of the accepted plan |
| Zeocontrolling | Resource and cost budgets, actual consumption, variance and forecasting |
| Zeoruntime scheduler | Feasible placement, capacity reservations, admission, dispatch and execution lifecycle |
| Pomar / host workers | Enforced execution boundaries, local resource limits, checkpoints and cleanup |
| ZEOconnect | Authorised provider access and enforceable spending controls where supported |
| ZeoApp | Operator view and decisions across these services |

Inspect the existing implementations first. Map these responsibilities onto what already exists; reuse identifiers, stores and interfaces. Do not create another independent scheduler or calendar.

Runtime must mean a functioning service, not an actor that personally starts everyone’s jobs.

**2. Distinguish estimates, budgets, reservations and commitments.**

An actor may estimate effort and identify uncertainty. It does not unilaterally choose the delivery date or grant itself more resources.

For every work item, distinguish:

- **Required date:** when the organisation needs the accepted outcome.
- **Forecast:** when it is currently expected to finish.
- **Budget:** resources authorised to pursue it.
- **Reservation:** resources assigned during a particular interval.
- **Actual:** what started, consumed resources and completed.

When the required date is infeasible, expose the conflict immediately: reduce scope, change priority, add eligible capacity or accept a later date. Do not silently move the date.

A time budget is an execution allowance, not proof that an unsolved problem will be solved within it.

**3. Plan work as bounded phases with dependencies.**

A deliverable may require preparation, implementation, a focused check, a full gate, review, staging and acceptance. Reserve the resources needed by each phase rather than holding a build machine throughout the entire task.

Each executable phase needs:

- Work-item and phase IDs, accountable seat and current executor.
- Observable output and acceptance condition.
- Dependencies and readiness requirements.
- Expected duration, uncertainty and authorised maximum duration.
- Host capabilities and resource requirements.
- Model/provider allowance, where relevant.
- Priority, required date and retry policy.
- Checkpoint and continuation behaviour.

Preparation consumes resources too: actor attention, model capacity and often a development workspace. A seat should not be booked for overlapping active tasks unless its supported execution model permits that concurrency.

Do not require a detailed plan for an entire research problem. Authorise a bounded investigation whose output is evidence and a better estimate, then plan the implementation.

**4. Build a finite-capacity schedule.**

The scheduler must account for more than machine load:

- CPU, memory and scratch storage.
- GPU or device requirements.
- OS, architecture and installed capabilities.
- Repository, deployment and other exclusive locks.
- Actor execution availability.
- Provider concurrency, request limits and available usage allowance.
- Reviewer and installer capacity when they are required.

Keep the placement policy explicit: persistent services on Hetzner, development on matormini, CI and staging on ENG-UK, with approved exceptions.

Use measured job history to improve duration and resource estimates. Initially, use conservative resource profiles and bounded calibration runs. Free memory or low load alone is not proof that a job is admissible.

The calendar must distinguish provisional plans from committed reservations. It should show which resource is occupied until 22:00 and the earliest feasible slot for a proposed job. “All hardware busy” is too vague.

Permit compatible work to fill gaps without displacing committed reservations. Avoid a single global execution lane where resource or isolation requirements do not justify it.

**5. Make a reservation executable.**

A reservation must include an execution specification, eligible worker, start window, limits and the authority to run that exact phase.

At the scheduled time:

1. Runtime checks dependencies, ownership, policy and fresh worker availability.
2. It acquires the required capacity and exclusive claims.
3. It dispatches the job through the supported worker interface.
4. The worker reports start, progress or heartbeat, and a terminal result.
5. Runtime releases capacity and makes eligible successors runnable.

No conversational GO should be necessary after the reservation has already been authorised.

The owning seat may request execution through this interface. It must not require Runtime’s actor to relay the request manually, nor gain unrestricted execution credentials.

If no start receipt arrives within the configured grace period, classify the attempt as a launch failure or uncertain start and reconcile it. Do not leave it labelled “scheduled” indefinitely.

Retries must use stable operation identities and check whether the earlier attempt executed. Never duplicate work merely because its acknowledgement was lost.

**6. Enforce time, compute and model allowances honestly.**

Budgets should cover active actor effort, job wall time, CPU/memory/storage allocation, model usage and external-service costs.

Before a budget expires, request a checkpoint. At exhaustion, apply the phase’s declared policy: pause, stop safely, or request an explicit extension. Non-interruptible operations need an appropriate reserved allowance and recovery procedure; do not kill them blindly halfway through a state change.

An extension must state:

- What was consumed and produced.
- Why the remaining work exceeds the allowance.
- The extra resources requested.
- Which other reservations would be affected.

For tokens, distinguish metered API usage from subscription-based coding-agent quotas. If a provider does not expose a dependable remaining balance or enforceable token limit, mark it unknown or estimated. Use the supported session, concurrency and time controls instead. Do not invent “X tokens remaining” from a subscription plan.

Tag every limit as enforced, monitored or estimated.

**7. Apply Kostenstellenrechnung to delivery.**

Use stable seat or team ownership as the Kostenstelle, and the deliverable/work item as the Kostenträger. Define how shared infrastructure costs are allocated.

Record planned and actual:

- Model consumption and metered spend.
- Development, CI and rendering usage.
- Retained storage.
- Failed attempts and rework.
- Queue delay, execution time and review delay.

Keep cash expenditure separate from internal allocations of prepaid subscriptions and owned hardware. Do not charge the same cost twice.

Controlling should explain variance: underestimated work, resource shortage, failed dispatch, upstream defect, rework or human decision. Its reports should help change the plan, not merely rank seats by missed dates.

**8. Make the calendar a view of operational state.**

Agenda and App should show:

- What each seat is preparing or executing.
- What each host is reserved for.
- Which jobs are ready, blocked, running or awaiting review.
- Budget remaining and forecast completion.
- Earliest feasible start for new work.
- Decisions needed to resolve conflicts.

Actual start and finish times must come from execution receipts. A deadline change must preserve the previous date and reason.

Use messages for exceptions and meaningful transitions. Stop courtesy loops that repeatedly consume model turns to say “nothing new.”

**9. Deliver one complete path before expanding.**

First produce a concise map of existing capabilities, missing connections and implementation owners. Then implement one real deliverable through:

work item → approved budget → feasible reservation → automatic start → terminal receipt → successor release → actual-cost record → calendar update.

Acceptance must demonstrate:

- A ready job starts without Runtime’s actor manually intervening.
- Conflicting reservations cannot consume the same exclusive capacity.
- A compatible independent job can run concurrently.
- A missed acknowledgement does not cause duplicate execution.
- Budget exhaustion produces the declared checkpoint or stop.
- A worker or coordinator restart preserves reservation and execution state.
- A dependency failure updates the forecast and successor state.
- The operator can see planned versus actual activity in App.

Use a real small task, preferably a blocked release test with an already prepared execution specification. Do not wait for every accounting feature to finish before proving automatic dispatch.

The outcome is a system that assigns authorised work against real capacity and records what happened. Another calendar populated with promises does not satisfy this instruction.
