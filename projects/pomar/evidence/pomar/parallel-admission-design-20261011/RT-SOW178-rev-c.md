---
sow: zeo-rt
rev: c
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
  - "Reconcile the adopted single-host-first order with Pomar's exact capacity/queue contract and obtain review of this revision before implementation."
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

This document is a locally staged before-build design, not yet committed or published in the canonical org. It deliberately does not move frozen records PR833 at cf603e288. The Architect's p0 at 05:26:07Z relays the Operator's requirement: capacity admission instead of a host-wide exclusive queue, multiple Pomar managers, per-seat fairness and visible wait reasons. RT answered ans_e60863d2009de59f and requested Pomar's owner contract in msg-zeo-rt-rt-parallel-capacity-host-queue-contract-20261011-v1. That initial pending paragraph is historical: Pomar returned exact SOW52 at 05:41:57Z, SHA256b37730b15350df56b8b4a499984faaf759d3405be441a1ddbbe9acdc3920bb3e, and earlier attributed capacity evidence at05:29Z. The proposed versioned telemetry schema, implemented placement journal and independently qualified simultaneous execution remain pending.

## Immediate job and scope

Pomar owns the requested 15-minute capacity assessment for profrod-8eb28242-1791696234, declared 2 CPU / 8 GiB, alongside the current App job. RT owns no heavy reservation. RT will not pre-empt App, release its holder, rewrite its admission, bypass the current shared wrapper, or infer capacity from one low load sample. Actual reservations, admitted/in-flight jobs and VM allocations must be accounted for in addition to measured pressure. No capacity or concurrent admission result is asserted here.

The Architect withdraws its earlier no-VM condition in this message and replaces it with fits-the-budget. That supersedes its documentary condition; it does not prove a modified admission helper safe or installed. Pomar must identify the exact supported owner change and any Operator host act. Existing production and verification processes retain their supported mechanisms until a qualified replacement is active. One exact host command can then carry the reviewed owner packet rather than an improvised lock bypass.

Architect H1 now assigns Pomar the single durable placement journal and its fencing, as well as P1 capacity reservation, P2 placement execution/manager protocol and P3 fairness. RT supplies P2's current-incarnation/fencing requirements, explicitly reviews Pomar's placement and manager fencing against R5/R8, and owns P4's queue projection into the observed chart. Messenger owns notification transport. Queue state is independent evidence beside seat activity and canonical progress. Waiting for CI does not establish a dead actor, useful progress, a vacant seat or permission to resume it.

## P1: capacity is a reservation decision, not a load-only check

Each owner-admitted host policy names an immutable host/node, manager incarnation, permitted executor classes and capabilities, integer CPU/memory/disk capacities, a host reserve, pressure limits, class concurrency ceilings and fresh-sample bounds. CPU is an integer bounded unit such as millicores; byte arithmetic is integer with overflow checks. Actual numbers require owner measurement and adoption; this document supplies no guessed capacity for either host.

The atomic reservation must fit every declared worst-case resource demand against capacity minus reserve minus all retained reservations. Include admitted operations before VM creation, existing idle/running retained VMs, active jobs, preparation scratch, retained environments and uncertain allocation effects. Avoid subtracting the same demand twice if a job is inside an already accounted VM: the owner contract must distinguish VM envelope from incremental job resources. Disk and memory pressure remain independent admission predicates even when declared arithmetic fits. Missing/inconsistent/stale host data is unavailable capacity, not zero usage.

A class ceiling of two allows up to two jobs when the remaining resource and pressure predicates pass; it does not reserve the whole host. No automatic CPU oversubscription or reliance on low instantaneous memory use is introduced. Admission samples should be fresh at effect time; a proposed maximum age is 15 seconds, to be adopted or replaced by Pomar's explicit policy, not treated as an installed bound. The existing disk floor remains until a qualified replacement policy explicitly changes it.

## P2: one placement, many eligible hosts

The caller submits a stable intent, exact payload digest, class, authority/policy revision and resource requirements. It does not select a host. The scheduler filters owner-admitted eligible hosts by capability, reachability/freshness, capacity and policy, then makes a deterministic placement among feasible choices. A public explanation names considered hosts and why each was unavailable. Host preference can be a scheduler policy; location never substitutes for admission.

A durable placement owner must claim an intent once before reservation or dispatch. Bind the claim to intent/revision/payload, chosen host, host manager incarnation, allocation ID, policy revision and a monotonic placement epoch. The chosen host atomically accepts the exact claim while reserving its budget. Admission/dispatch must recheck the current authority and host incarnation. A retry under the same key with changed payload or expectations conflicts; replay of exact bytes returns the retained result and does not create another reservation.

Multiple host-local budgets alone cannot prevent two managers from admitting the same intent. Existing standingrecovery is explicitly a single-host transactional broker; it is not a distributed placement journal or cross-host consensus protocol. Pomar owns the placement authority and durable intent journal by Architect H1. Its exact deployment store, current-incarnation enforcement, availability and receiver protocol remain before-build contract details for Pomar to supply. Do not turn the current single-host store into invented cluster authority. A single active admitted placement owner can be an initial implementation, with a clearly stated availability limit. Any failover needs verified predecessor fencing and retained intent reconciliation; a partition cannot produce two valid owners.

States distinguish QUEUED, RESERVED, DISPATCH_INTENT, RUNNING, UNKNOWN, TERMINAL and RELEASED. The final enum/API belongs to the owner contract. A lost response after possible dispatch remains UNKNOWN under the original allocation. Do not send the job to another host merely because the first host is silent, its lease expired, its PID disappeared or a caller timed out. Reassign only with durable proof of no injection or reconciled termination/custody release and predecessor fencing. A late predecessor response is recorded against its original generation; it cannot renew successor authority. Resource release follows verified release, not presumed abandonment. Unknown retained operations stay charged.

## P3: fairness without restoring a global exclusive lock

Under contention, allocate by adopted per-seat shares and class ceilings; FIFO applies inside a class. A job that cannot fit must not block unrelated eligible classes or hosts. Whether a class may bypass its own oversized head requires an explicit policy; do not silently claim strict FIFO and then skip it. Expose reservation age and reasons so starvation is measurable. Share denominators, borrowing unused shares, oversize jobs, ageing and admission fairness windows remain Pomar policy facts, not Runtime defaults. No seat receives an implicit whole-host share.

## P4: bounded metadata, separate from actor liveness

The owner export should provide version, immutable snapshot/revision, host/node/manager incarnation, sequence, receiver-bound sample time and policy digest, together with bounded host and job arrays. Required host facts are capacity, reserve, allocated/reserved/free resources, pressure and sample coverage. Required job facts are stable intent/revision, owner seat, class, declared demand, state, chosen allocation when any, submission/reservation/progress times, class position and wait reasons by eligible host. Never export command bodies, environment values, credentials, raw logs or private arguments.

Wait reasons must be typed and name the deficient resource and host, for example CPU_BUDGET, MEMORY_BUDGET, DISK_BUDGET, PRESSURE, CLASS_LIMIT, SEAT_SHARE, HOST_UNAVAILABLE, CAPABILITY_MISMATCH, POLICY_CHANGED or CUSTODY_UNRESOLVED. Reason enums and bounds require owner adoption. Suggested document bounds are 1 MiB, 32 hosts, 256 jobs and 128 characters per public identifier; these are proposed input bounds, not a deployed endpoint. Partial pagination/coverage must remain explicit. Truncation cannot silently become an empty queue.

Runtime receives only the admitted metadata contract, binds it to current host-manager identity and receiver clock, checks sequence/incarnation, and keeps the last successful snapshot when a host stops reporting. Stale or missing coverage is shown as UNKNOWN/UNREACHABLE with its original timestamp and last known wait reason marked historical; it does not appear as fresh capacity. Host clocks cannot extend freshness or order cross-host claims. Reject or isolate a malformed host row so one bad source cannot erase unrelated host evidence; never accept an invalid authority row merely to keep rendering.

The org chart exposes a separate per-seat queue summary and links to bounded per-job/per-host detail. Actor WORKING/IDLE/STALE remains derived from admitted activity/contact/mail facts, not the job's state. Two output formats carry the same snapshot identity. An incomplete queue observation leaves counts unknown; zero requires complete fresh coverage. Existing receiver-timed Observe and canonical checkpoint progress remain separate, and chart polling must not call the lease-renewing Heartbeat endpoint. Automatic delivery and all-seat coverage still require R5/R8 evidence; this design grants neither.

## Architect review, rev-b conditions and the first increment

Architect msg-architect-parallel-ci-sow178-review-and-first-increment-20261011 reviewed rev-a SHA2565db55dba as APPROVE-WITH-CONDITIONS. RT accepts ownership H1 and single-host-first sequencing; this revision preserves rev-a locally and does not inherit approval for changed text. The initial pending-owner paragraph above is historical: Pomar has returned an attributed 05:29Z observation and confirmed the current local interface lacks P2/P4. ProfRod started after App's normal release, so that exchange is sequential proof only. Contact resumed; automatic wake provenance was not supplied.

Pomar first replaces the outer host-exclusive wrapper for Pomar-managed jobs with the manager's atomic summed-claim reservation mechanism, sets the ci-* ceiling to two, accounts for native gates, and exposes local reserved/free vectors plus typed wait reasons. This does not require multi-host P2 or a second Runtime scheduler. RT's first increment consumes the agreed single-host capacity/queue observation and presents it beside, not as, actor liveness. P2 journal plus a second host and P3 shares follow as separately reviewed increments. RT does not change wrappers, host policies or foreign jobs to implement this directive itself.

H2/L1 candidate numerical policy for the reported ENG host is an 8-CPU/20-GiB managed budget out of the owner-reported 16-core/48-GiB host, leaving 8 CPU/28 GiB for the host, native gates and other unmanaged workloads together. The proposed disk reserve is the larger of 32 GiB or the existing 15-percent free floor, with VM images, retained disks and scratch reservations additionally accounted. These are proposed allocation bounds requiring Pomar's owner verification and adoption, not a measured native capacity fit or a silent budget raise. A 15-second maximum admission sample age is likewise proposed; a stale 05:29 snapshot does not admit later work.

Native execution outside Pomar, including Xcode and dt-host-lock native gates, must either have measured and enforced worst-case CPU/memory/disk demands fitting that reserve, or file a fenced unmanaged reservation against the shared host budget. A CPU subtraction alone does not establish memory/disk coverage. Unbounded/unaccounted native demand is explicitly NATIVE_COVERAGE_UNKNOWN; it cannot be ignored because instantaneous pressure is low. The owner must define how those claims are enrolled, rechecked and released. A controlled regression starts a native gate while two managed jobs run; it must preserve all vector bounds or refuse the new request with the named reason, without pre-empting the incumbents. This requirement does not install a new native reservation interface by declaration.

For P3, propose a contention entitlement of the managed CPU/memory budget divided by N active eligible authenticated seats, with checked integer accounting units and remainder carry, not 4 CPU/10 GiB for every seat. N counts distinct current authorized seat bindings with queued eligible demand or retained admitted work, never caller-selected display identities or extra requests from one seat. An idle declaration cannot create another share. The owner catalogue defines the minimum eligible job envelope; for the described bounded classes the proposal is at least2 CPU and6 GiB plus300 MiB VM overhead, to be adopted or replaced explicitly. Never round a proportional entitlement up to a guaranteed concurrent grant that exceeds capacity. When the minima or actual demands of all N seats cannot fit simultaneously, retain incumbents and use fair deficit/age rotation for the next feasible admission; an entitlement is a time-fair allocation target, not simultaneous resource custody. With N=2 the proportional target is4 CPU/10 GiB; with N=4 it is2 CPU/5 GiB and the minimum memory requires rotation instead of oversubscription. Class ceilings remain at most two. Borrowing unused shares is bounded by the host vector and stops for new admissions when another eligible seat waits; existing work is not pre-empted. Oversize jobs and an explicit disk share remain owner policy. P1 can land first with fairness coverage NOT_IMPLEMENTED. Concurrency permission does not guarantee doubled throughput.

M1: every wait reason is a typed tuple with resource, host and since. Resource identifies the failed CPU/memory/disk/pressure/class/share/custody predicate. Since is the receiver-timed start of that reason occurrence, persisted across repeated sweeps and reopening; rewriting a chart or polling the API cannot renew it. If the reason clears and later recurs, the new occurrence has its own identity/time. Coverage errors have an original first-observed time, not a guessed provider timestamp.

M2: a host may return a definite refusal only after its current fenced manager proves and durably records that the exact claim made no reservation and no dispatch. The response binds intent/revision/payload, placement claim, manager incarnation and policy. The coordinator durably reconciles that refusal against the current placement before selecting another eligible host; concurrent retry is still the same intent. A missing/ambiguous/unauthenticated response is UNKNOWN, never this refusal. A post-reservation error is not converted into no-reservation merely because its caller received an error.

M3: after 15 minutes since unresolved host contact or the original ambiguous dispatch observation, expose RECONCILIATION_REQUIRED with action_owner OPERATOR, packet kind pomar.placement-reconciliation/v1 and the original UNKNOWN outcome. The bound is for durable escalation, not for proving death, releasing a budget or permitting replay. Pomar is the producer of the packet; Runtime projects its availability and requested action, never fabricates an Operator disposition. The packet binds intent/claim/payload, placement epoch, manager identity, host, exact policy, retained reservation, original attempt and last reliable receiver times, uncertainty, read-only probes and evidence digests. Its operations are bounded owner-mediated inspection and a separately admitted disposition; no key, token, private arguments or automatic stop is included. Resolution requires durable no-injection evidence, or reconciled external outcome and verified resource/predecessor custody. If the host cannot be recovered or fenced, UNKNOWN remains charged and the packet states that blocker rather than offering an unsafe retry. First chart projection may show the requested act even before a live packet-producing service exists, labelled PROPOSED/NOT_AVAILABLE.

These conditions are for before-build review. H1 assigns ownership; H2/M1-M3/L1 define proposed constraints; none assert that current APIs already implement them. Pomar must return its exact SOW and accepted bounds before RT builds against an invented capacity endpoint. Frozen833 remains unchanged. The updated document text and SHA256 will be sent in message BODY so ENG-UK can read it without access to matormini volumes.

## Rev-c: retained review and drained restart boundary

Architect ans_2f2936c9b3dbfaa4 approved rev-b exactc24f6708 with lows. Rev-c applies those lows without inheriting the verdict: RT explicitly reviews fencing; proportional shares plus a minimum and rotation replace the over-subscribing per-seat guarantee; Pomar produces reconciliation packets; the original pending-owner statement is marked historical; native make verify and the graded mixed native/managed regression are named; CPU units and a safe restart window are explicit. SOW52 is a peer before-build proposal, not evidence that its future placement store or capacity/v2 and queue/v1 endpoints are installed.

Setting ci-* ceilings to two requires a root-owned class configuration change and manager restart: the current manager reads classes at startup and has no supported live reload. Pomar prepares the exact checksum-pinned attended Operator packet. The drained window begins only after its owner-supported admission fence prevents new submissions, all currently admitted jobs finish naturally, and read-only reconciliation proves zero running/starting/uncertain allocations that would conflict with restart. Record the observed admission fence, incumbent IDs, original terminal outcomes and verified resource release; a live==0 counter alone is insufficient. Refuse the host act if any custody is unknown. Do not pre-empt an actor, VM, native gate or managed job.

Restart changes only approved class-ceiling fields and the explicitly adopted manager epoch/config binding. Preserve all durable reservation/intent and historical journals, signing/key custody, caller bindings and resource records; never rebuild accounting as empty because the process is new. On start, reconcile retained reservations, including any unexpected nonterminal record, before restoring admission. Requests from predecessor epochs and stale policies must be refused by the actual manager, not merely omitted by the chart. Current APIs lack the proposed incarnation/policy fields; this paragraph is a requirement to qualify, not a statement that a config-only restart already enforces them. If the existing manager cannot provide that guarantee, its owner packet must defer the relevant act until the needed source is qualified rather than inventing a live fence. Retain the old configuration and signed release for a reviewed rollback that also preserves journals. No exact ready-to-run Operator command is available from RT until Pomar's packet is verified.

Native make verify, Xcode and other dt-host-lock native gates are explicitly unmanaged host consumers in H2. The native wrapper serializes that native lane today; it does not account all memory or disk automatically, provide CPU affinity, or reserve physical cores for Pomar. Its declared/measured/enforced vector must fit the retained native/system envelope, or enroll a qualified unmanaged claim against the same budget. Pomar-managed submissions omit the outer wrapper only through their owner-approved direct path. These are two resource-accounting lanes, not permission to ignore either one's demand.

CPU accounting uses declared logical-CPU/vCPU units (one unit per requested guest vCPU against the host's declared logical CPU count); for fractional fair-share arithmetic the policy can use1000 millicores per unit. Both performance and efficiency logical cores count as one accounting unit under this initial policy. This is a resource envelope count, not equal performance, throughput or affinity. Do not combine host CPU percentages with vCPU reservations as if they measured the same quantity. Pressure and bounded mixed-load receipts remain separate predicates, and a later weighted P/E policy needs its own measured version and adoption. The exact host topology must be owner-verified; no hardware mix is guessed here.

### Graded acceptance, before installation

G1. Under a qualified native/system reserve or unmanaged-claim adapter, start native make verify while two managed CI jobs are already running. Either all actual/vector and pressure bounds remain satisfied or the new gate receives the precise typed refusal; incumbents continue, no pre-emption or global idle check. This is H2's mandatory graded mixed-load regression, with measured/enforced CPU, peak memory and disk, not just two compiler workers.

G2. Concurrent same-host claims never exceed CPU/memory/disk or class ceilings; retained, preparation and UNKNOWN claims are included. Distinct-seats N=2 and N=4 fixtures cannot over-subscribe minimum envelopes; N=4 rotates fairly when simultaneous minima do not fit. Fake names/duplicate requests do not multiply shares.

G3. A drained class-policy restart retains journals and their original times, refuses old manager epochs/config, reconciles reservations before readmission, and never deletes an unknown allocation to obtain a zero counter. Lost reserve/dispatch replies remain the same charged intent through restart and host re-placement attempts.

G4. Definite host refusal durably proves no reservation or dispatch for the exact claim and permits one reconciled re-placement. Timeout alone does not. At15 minutes, Pomar's retained UNKNOWN emits one current-incarnation/policy-bound reconciliation request without budget release, automatic replay or fabricated packet availability.

G5. Complete fresh capacity/queue metadata shows correct reserved/free vectors and original resource/host/since reasons. Partial/stale/malformed source coverage remains UNKNOWN and does not erase healthy host observations. Two chart formats share one snapshot; polling grants no execution authority. Actual parallel execution, source qualification, installation and R5/R8 acceptance retain separate receipts.

All G1-G5 are planned acceptance checks, not PASS claims. Exact implementation and schemas come from Pomar's reviewed source/contract. A chart field must not substitute for a reservation invariant enforced by the admission owner.

## Before-build checks and acceptance plan

Ask Pomar for the current implementation and telemetry shapes before building a parallel scheduler or a Runtime adapter. Review the source mechanisms already in standingrecovery/detection.go, service/standing_recovery.go and service/native_recovery_adapter.go rather than creating another supervisor. The native recovery boundary currently has no qualified production implementation; descendant containment cannot be asserted from a provider exit alone.

Controlled regressions must cover: two concurrent requests fitting the budget; a third refusing for the exact deficient resource; distinct intents atomically unable to exceed each resource; duplicate same-intent admission across two hosts yielding one placement; lost admission and dispatch replies retaining original charged custody; crash/reopen at every placement boundary; stale samples and manager reseating refusing old epochs; policy revocation during reservation/dispatch; verified pre-injection release exactly once; a hung host leaving unrelated-host jobs visible and admissible; per-seat contention and class FIFO without global head blocking; retained idle VM budgets; chart queue UNKNOWN versus complete zero; and original observation timestamps preserved on repeated sweeps/reopening.

These are planned tests, not reported PASS. Exact source heads need focused/full and signed qualification through the supported admitted process; installation and changed host admission require their own verified owner/Operator packet. Source review, native execution, publication, installation, actual parallel admission and distributed acceptance remain separate receipts. R5/R8 stay open. The current work is the before-build design required by the p0; no implementation, protected host act or service mutation has begun.

Resume with Pomar's exact before-build SOW/contract return and the Architect's review of this exact rev-c file. Preserve the frozen PR833 and its exact-head reviews. File this successor only after integration sequencing permits the next records input; until then the local path and SHA256 identify it, without pretending to be a record_ref with an unpublished commit.
