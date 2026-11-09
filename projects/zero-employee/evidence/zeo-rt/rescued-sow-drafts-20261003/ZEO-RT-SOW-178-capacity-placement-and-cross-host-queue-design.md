---
sow: zeo-rt
rev: a
n: 178
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-11
updated: 2026-10-11
supersedes: ZEO-RT-SOW-177-independent-incident-checks-and-actuator-design-return.md
requested_by: "operator directive 2026-10-11: parallel admission by capacity and multiple Pomar hosts, relayed in msg-architect-pomar-parallel-admission-operator-20261011."
status: HELD
lifecycle: DESIGN-MEMO
issue_first: false
restaufwand: 3
abweichung: SCOPE-CHANGED
next_three_acts:
  - "Reconcile Pomar's owner-verified admission and queue contract against P1-P4; obtain Architect before-build review."
  - "After the frozen records input integrates, file this additive design through the next own records input without rewriting history."
  - "Build only the agreed Runtime observation adapter and queue projection, then qualify exact source with the admitted shared process."
done_when: "Before-build design review plus owner-verified placement and queue contract; subsequent focused race and full/signed exact-head qualification demonstrate concurrent capacity accounting, lost-reply fencing and independent host visibility before any installation claim."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-observed-liveness-20261011
last_host: matormini
last_head_sow_repo: cf603e2881c74cbd032e334eec626f7567145f90
last_head_work_repo: a7b22d8079e5ee11f899f17d53b5cd4bc5a7e818
ledger:
  - claim: capacity-placement-and-queue-contract-proposal
    state: DESIGN
    check: "none — before-build proposal; no scheduler, parallel reservation or live host admission is claimed."
---

# ZEO-RT-SOW-178: capacity placement and cross-host queue design

**Created:** 2026-10-11 · **Last-updated:** 2026-10-11 · **Status:** HELD

This document is a locally staged before-build design, not yet committed or published in the canonical org. It deliberately does not move frozen records PR833 at cf603e288. The Architect's p0 at 05:26:07Z relays the Operator's requirement: capacity admission instead of a host-wide exclusive queue, multiple Pomar managers, per-seat fairness and visible wait reasons. RT answered ans_e60863d2009de59f and requested Pomar's owner contract in msg-zeo-rt-rt-parallel-capacity-host-queue-contract-20261011-v1. That contract and fresh capacity evidence remain pending.

## Immediate job and scope

Pomar owns the requested 15-minute capacity assessment for profrod-8eb28242-1791696234, declared 2 CPU / 8 GiB, alongside the current App job. RT owns no heavy reservation. RT will not pre-empt App, release its holder, rewrite its admission, bypass the current shared wrapper, or infer capacity from one low load sample. Actual reservations, admitted/in-flight jobs and VM allocations must be accounted for in addition to measured pressure. No capacity or concurrent admission result is asserted here.

The Architect withdraws its earlier no-VM condition in this message and replaces it with fits-the-budget. That supersedes its documentary condition; it does not prove a modified admission helper safe or installed. Pomar must identify the exact supported owner change and any Operator host act. Existing production and verification processes retain their supported mechanisms until a qualified replacement is active. One exact host command can then carry the reviewed owner packet rather than an improvised lock bypass.

Pomar owns P1 capacity reservation, P2 placement execution and manager protocol, and P3 fairness. RT supplies P2's current-incarnation/fencing requirements and P4's queue projection into the observed chart. Messenger owns notification transport. Queue state is independent evidence beside seat activity and canonical progress. Waiting for CI does not establish a dead actor, useful progress, a vacant seat or permission to resume it.

## P1: capacity is a reservation decision, not a load-only check

Each owner-admitted host policy names an immutable host/node, manager incarnation, permitted executor classes and capabilities, integer CPU/memory/disk capacities, a host reserve, pressure limits, class concurrency ceilings and fresh-sample bounds. CPU is an integer bounded unit such as millicores; byte arithmetic is integer with overflow checks. Actual numbers require owner measurement and adoption; this document supplies no guessed capacity for either host.

The atomic reservation must fit every declared worst-case resource demand against capacity minus reserve minus all retained reservations. Include admitted operations before VM creation, existing idle/running retained VMs, active jobs, preparation scratch, retained environments and uncertain allocation effects. Avoid subtracting the same demand twice if a job is inside an already accounted VM: the owner contract must distinguish VM envelope from incremental job resources. Disk and memory pressure remain independent admission predicates even when declared arithmetic fits. Missing/inconsistent/stale host data is unavailable capacity, not zero usage.

A class ceiling of two allows up to two jobs when the remaining resource and pressure predicates pass; it does not reserve the whole host. No automatic CPU oversubscription or reliance on low instantaneous memory use is introduced. Admission samples should be fresh at effect time; a proposed maximum age is 15 seconds, to be adopted or replaced by Pomar's explicit policy, not treated as an installed bound. The existing disk floor remains until a qualified replacement policy explicitly changes it.

## P2: one placement, many eligible hosts

The caller submits a stable intent, exact payload digest, class, authority/policy revision and resource requirements. It does not select a host. The scheduler filters owner-admitted eligible hosts by capability, reachability/freshness, capacity and policy, then makes a deterministic placement among feasible choices. A public explanation names considered hosts and why each was unavailable. Host preference can be a scheduler policy; location never substitutes for admission.

A durable placement owner must claim an intent once before reservation or dispatch. Bind the claim to intent/revision/payload, chosen host, host manager incarnation, allocation ID, policy revision and a monotonic placement epoch. The chosen host atomically accepts the exact claim while reserving its budget. Admission/dispatch must recheck the current authority and host incarnation. A retry under the same key with changed payload or expectations conflicts; replay of exact bytes returns the retained result and does not create another reservation.

Multiple host-local budgets alone cannot prevent two managers from admitting the same intent. Existing standingrecovery is explicitly a single-host transactional broker; it is not a distributed placement journal or cross-host consensus protocol. The placement authority and its durable store/availability/fencing design are OPEN for Pomar to identify. Do not turn the current single-host store into invented cluster authority. A single active admitted placement owner can be an initial implementation, with a clearly stated availability limit. Any failover needs verified predecessor fencing and retained intent reconciliation; a partition cannot produce two valid owners.

States distinguish QUEUED, RESERVED, DISPATCH_INTENT, RUNNING, UNKNOWN, TERMINAL and RELEASED. The final enum/API belongs to the owner contract. A lost response after possible dispatch remains UNKNOWN under the original allocation. Do not send the job to another host merely because the first host is silent, its lease expired, its PID disappeared or a caller timed out. Reassign only with durable proof of no injection or reconciled termination/custody release and predecessor fencing. A late predecessor response is recorded against its original generation; it cannot renew successor authority. Resource release follows verified release, not presumed abandonment. Unknown retained operations stay charged.

## P3: fairness without restoring a global exclusive lock

Under contention, allocate by adopted per-seat shares and class ceilings; FIFO applies inside a class. A job that cannot fit must not block unrelated eligible classes or hosts. Whether a class may bypass its own oversized head requires an explicit policy; do not silently claim strict FIFO and then skip it. Expose reservation age and reasons so starvation is measurable. Share denominators, borrowing unused shares, oversize jobs, ageing and admission fairness windows remain Pomar policy facts, not Runtime defaults. No seat receives an implicit whole-host share.

## P4: bounded metadata, separate from actor liveness

The owner export should provide version, immutable snapshot/revision, host/node/manager incarnation, sequence, receiver-bound sample time and policy digest, together with bounded host and job arrays. Required host facts are capacity, reserve, allocated/reserved/free resources, pressure and sample coverage. Required job facts are stable intent/revision, owner seat, class, declared demand, state, chosen allocation when any, submission/reservation/progress times, class position and wait reasons by eligible host. Never export command bodies, environment values, credentials, raw logs or private arguments.

Wait reasons must be typed and name the deficient resource and host, for example CPU_BUDGET, MEMORY_BUDGET, DISK_BUDGET, PRESSURE, CLASS_LIMIT, SEAT_SHARE, HOST_UNAVAILABLE, CAPABILITY_MISMATCH, POLICY_CHANGED or CUSTODY_UNRESOLVED. Reason enums and bounds require owner adoption. Suggested document bounds are 1 MiB, 32 hosts, 256 jobs and 128 characters per public identifier; these are proposed input bounds, not a deployed endpoint. Partial pagination/coverage must remain explicit. Truncation cannot silently become an empty queue.

Runtime receives only the admitted metadata contract, binds it to current host-manager identity and receiver clock, checks sequence/incarnation, and keeps the last successful snapshot when a host stops reporting. Stale or missing coverage is shown as UNKNOWN/UNREACHABLE with its original timestamp and last known wait reason marked historical; it does not appear as fresh capacity. Host clocks cannot extend freshness or order cross-host claims. Reject or isolate a malformed host row so one bad source cannot erase unrelated host evidence; never accept an invalid authority row merely to keep rendering.

The org chart exposes a separate per-seat queue summary and links to bounded per-job/per-host detail. Actor WORKING/IDLE/STALE remains derived from admitted activity/contact/mail facts, not the job's state. Two output formats carry the same snapshot identity. An incomplete queue observation leaves counts unknown; zero requires complete fresh coverage. Existing receiver-timed Observe and canonical checkpoint progress remain separate, and chart polling must not call the lease-renewing Heartbeat endpoint. Automatic delivery and all-seat coverage still require R5/R8 evidence; this design grants neither.

## Before-build checks and acceptance plan

Ask Pomar for the current implementation and telemetry shapes before building a parallel scheduler or a Runtime adapter. Review the source mechanisms already in standingrecovery/detection.go, service/standing_recovery.go and service/native_recovery_adapter.go rather than creating another supervisor. The native recovery boundary currently has no qualified production implementation; descendant containment cannot be asserted from a provider exit alone.

Controlled regressions must cover: two concurrent requests fitting the budget; a third refusing for the exact deficient resource; distinct intents atomically unable to exceed each resource; duplicate same-intent admission across two hosts yielding one placement; lost admission and dispatch replies retaining original charged custody; crash/reopen at every placement boundary; stale samples and manager reseating refusing old epochs; policy revocation during reservation/dispatch; verified pre-injection release exactly once; a hung host leaving unrelated-host jobs visible and admissible; per-seat contention and class FIFO without global head blocking; retained idle VM budgets; chart queue UNKNOWN versus complete zero; and original observation timestamps preserved on repeated sweeps/reopening.

These are planned tests, not reported PASS. Exact source heads need focused/full and signed qualification through the supported admitted process; installation and changed host admission require their own verified owner/Operator packet. Source review, native execution, publication, installation, actual parallel admission and distributed acceptance remain separate receipts. R5/R8 stay open. The current work is the before-build design required by the p0; no implementation, protected host act or service mutation has begun.

Resume with Pomar's return to the named coordination message and the Architect's review of this exact staged file. Preserve the frozen PR833 and its exact-head reviews. File this successor only after integration sequencing permits the next records input; until then the local path and SHA256 identify it, without pretending to be a record_ref with an unpublished commit.
