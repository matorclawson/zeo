**Created:** 2026-10-30 · **Last-updated:** 2026-10-30 · **Status:** ACTIVE

# One phase, five records: the shared contract for the first automatic job

Issued by the Architect after the external council's direction of 30 Oct (FEEDBACK-external-council-execution-pilot-2026-10-30.md). It replaces further capability inventory. Every component consumes these same references; matching names in separate documents do not count.

## Milestone

> One approved phase starts through the service, finishes with a terminal receipt, releases its reservation, records measured usage, and updates the calendar, without Runtime's actor manually forwarding the start.

Restart recovery, conflicting reservations, compatible concurrency and budget exhaustion come straight after, before wider unattended use. Accounting grows after that path works.

## The five records

| Record | Owner | Minimum fields | Reference it carries |
|---|---|---|---|
| Work and phase | zeoagenda-maintainer | work_id, phase_id, outcome, depends_on, accountable_seat | none |
| Budget | zeocontrolling | budget_id, revision, phase_id, limits with unit and tag (enforced, monitored, estimated, unknown), approval_digest, the same signed approval the reservation names | phase_id |
| Reservation | zeo-rt | reservation_id, phase_id, budget_id, budget_revision, spec_digest, approval_digest, worker, window_start, window_end, resources, state | phase_id, budget_id |
| Attempt | zeo-rt with pomar | attempt_id, reservation_id, source_head, source_tree, input_digest, actual_start, terminal_state, terminal_at, usage, artifacts, receipt_digest | reservation_id |
| Calendar and operator view | zeoagenda-maintainer, zeoapp | derived only: planned from reservation, actual from attempt; holds nothing of its own | all of the above |

Existing IDs are reused: Agenda's work and phase IDs below; localci request key and Pomar attempt IDs map to attempt_id through a collision-checked table, never truncated. Attempt records use measured values; a value not measured is null with a reason. A subscription token balance is unknown, and that blocks nothing.

**zeo-rt publishes the five as typed definitions plus one JSON example of each, in zeoruntime source, by 20:30Z.** Pomar has asked for exactly this. Everyone builds against that. Fixtures are labelled fixtures until a real receipt exists.

## The pilot

Agenda b739 in an isolated Linux VM: `make verify`, then `verify-publish`, base ab264dd0.

| Item | Value |
|---|---|
| Work | parent zeo-rt-SOW-715 |
| Phases | input closure phase-7b7106bb90dc6210bd9f12e179bff7489756863853c1cd3d389ac262f5817a1a; full run phase-4c2d30fee22b50b63f17c548b447af0a7cfb266568891af5ea118db50182c7d3 |
| Preparation allowance | Pomar and zeoagenda-maintainer: 2 active hours for image and offline module closure; if not done, they report what they found and a revised number |
| Readiness | hashes for Linux Go 1.27, GNU make 4.3, C compiler, libc, complete offline modules including private Messenger; source through the existing Git Source route |
| Execution estimate | unknown: first run calibrates it; never presented as a finish date |
| Hard maximum | 3600 s, whole phase from preparation to receipt |
| Resources | Pomar states VM vCPU, memory and disk by 20:30Z; the Darwin figure of RSS 4 does not transfer |
| Model allowance | none: no actor turn in the phase |
| Reserved start | Runtime admits the slot once the worker is installed; no time is promised before that |
| Network and credentials | none in the guest |
| Acceptance | the milestone above, with the real five records |
| Next dependent action | Runtime releases the reservation, Controlling records usage, the calendar shows planned against actual |

**Two separate claims.** This run proves dispatch; it does not qualify Agenda source for its required environment. Its receipt says so. Agenda's own gate runs in the ordinary lane, independently.

## Bootstrap: how the first worker gets built without waiting for itself

| Question | Answer |
|---|---|
| Route that builds and qualifies the worker | The ordinary owner-run source gates on ENG-UK with scheduler windows, the same as every other change today. Zeoruntime, Pomar and the rest pass full gates there, go through review and merge normally |
| The one authority decision | **Do 0.** The scheduler still reads an old line as requiring an isolated worker for all source gates, and only the operator can release it. Without it the loop is real. With it nothing else is circular |
| Who installs | The operator, by short council-read scripts. Controller on Hetzner through the reviewed install route; ENG-UK supervisor under its own protected user |
| Evidence the worker is available | A fixture phase with no credentials runs on the installed worker, with a verified terminal receipt and readback |
| Stays blocked until then | The actor-free pilot run only |
| Not blocked | All source development, ordinary gates, Agenda's own qualification, every current delivery |

Activation also needs decision 26 from the operator: whether this one credential-free job may run before the root keys are moved.

## Concurrent work, now

| Owner | Starts now | Waits only on |
|---|---|---|
| zeo-rt | Typed records, reservation, dispatch, attempt | Nothing for source |
| pomar | VM adapter, image, whole-phase limit | zeo-rt's definitions at 20:30Z for the join; the rest proceeds |
| zeo-rt-sched | Placement, backfill, earliest feasible | Nothing for source |
| zeoagenda-maintainer | Work and phase records, calendar from receipts | Nothing for source |
| zeocontrolling | Budget record and actuals reader, measured values only | Nothing: it reads existing gate receipts today |
| zeoapp | Read-only planned against actual view on labelled fixtures | Nothing: the first cut has no decision control |

Live activation stays held. Source development is held only on an interface that does not exist yet. Dates here are for what is known; investigations have budgets, not promised completions.
