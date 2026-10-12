---
sow: pomar
project: pomar
n: 52
rev: 1
schema_rev: 17
created: 2026-10-11
updated: 2026-10-11
supersedes: 51
requested_by: "operator directive 2026-10-11 parallel CI P1-P4; Architect first-increment and H1-H2/M1-M3/L1 review"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar
work_repo: zeroemployeeorg/pomar
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/pomar-product-upgrade-20261010/fix-forward-20261011/source
branch: records/continuation-runner-lifecycle-20261007
last_host: ENG-UK-0006
last_head_sow_repo: 12fddd78201655670c63af6b8cd8a017972c7333
last_head_work_repo: 59a9d186cb562ee45ec97099e1c6504940add568
restaufwand: 4
abweichung: SCOPE-CHANGED
next_three_acts:
  - "Obtain operator/Architect review of this exact P1-P4 design and RT c24f6708 alignment before building the scheduler"
  - "Finish authorized direct CI launch migration; qualify a bounded administrator packet for class ceiling 2 after current jobs finish naturally"
  - "Implement and qualify single-host reserved/free and typed wait observation first; then journal plus matormini, fairness and RT projection"
ledger:
  - claim: parallel-capacity-multiple-hosts-fairness-visible-waits-design
    state: DESIGN
    check: "none — before-build proposal; no new scheduler, host budget, parallel qualification or placement API is installed"
---

**Created:** 2026-10-11 · **Last-updated:** 2026-10-11 · **Status:** HELD

# Parallel admission and a pool of Pomar hosts

This is the requested full P1-P4 before-build SOW. The operator rejects one-job-at-a-time as an overload fix and withdraws the old no-VM admission condition. Preserve source/workspace/account separation, existing workloads and signed release checks. No pre-emption, new host service or privileged configuration change is performed by this document. Architect msg-architect-parallel-ci-sow178-review-and-first-increment-20261011 assigns the placement journal and fencing to Pomar; RT owns the cross-host observation and org chart. Exact RT SOW 178 rev-b c24f670826b96c93820260bb80e922caf24a9c7d50749966cad217d6ad0a852b was received and hash-verified. Rev-a review does not approve changed rev-b or this SOW.

## Immediate observations and implemented boundary

At 05:29–05:35 UTC ENG-UK-0006 has 16 physical/logical cores and 48 GiB RAM. Observed noninitial CPU idle samples were 72.60%, 72.55%, 71.31%; load averages 5.11/5.55/6.03. Kernel memory pressure level is 1 (normal), swap use and swap-in/out are zero. PhysMem reported about 45 GiB used and 2.4–2.5 GiB unused; used includes cache and is not a reservation total. Do not claim 28 GiB physically free from subtracting a configured VM budget. A fresh admission repeats the pressure check, rather than relying on these historical values.

Installed manager 2195b7f9 remains signed and uses an 8-CPU/20-GiB aggregate managed budget. Source capacity.Admit sums every nonterminal claim under the manager mutex; its class ceiling is not a global lock. Capacity.live is global, classes are caller-filtered, and fits_idle is an idle-host estimate, not currently free slots. ProfRod original profrod-8eb28242-1791696234 was admitted through actual caller 65020 at 05:26:47.380227 UTC and is running. Its 2 CPU/8 GiB plus 300 MiB overhead, together with a declared ci-zero-employee 4 CPU/6 GiB plus 300 MiB, claim 6 of 8 CPU and 14.5859375 of 20 GiB. Their conservative disk claims total 31 GiB: peaks 8+3 GiB plus the existing 10-GiB headroom per job. Fresh captured data-device free space is about 330 GiB, and claimed fill about 67.69%, below 85%. Thus a second job of that bounded shape fits, subject to claim-time freshness and intervening reservations. This is not evidence of a successful concurrent gate.

App owner reports its native holder 64606 finished normally at 05:26:41.690693 UTC. ProfRod acquired holder 89897 afterwards. App declared two Swift workers, not a CPU quota, and no measured/enforced RSS or disk peak; arbitrary App-plus-VM fit cannot be inferred. No App job, VM or reservation remains from that increment. No running job was stopped. Existing ProfRod holder finishes normally; do not manipulate the shared lock to release it early.

Architect ans_a864f8312534762b approves an immediate scoped change without waiting for this design: Pomar submissions and their waits omit the outer dt-host-lock wrapper and all global idle-VM/live==0 predicates. Pins, immutable requests, source/input seals, class policy, signatures and result checks remain. The installed public CLI already submits directly. Own entry tmp/parallel-admission-20261011/owned-ci-start-v2.sh binds installed signed CLI 0d88e3a8, fixed ENG control socket, normal pressure and three CPU samples, then invokes its atomic start. Its read-only check passed while a VM was live; no job was submitted. Initial v1 falsely refused due to awk string-versus-number comparison; v2 explicitly converts numeric fields. Both historical scripts remain, and v1 is not an admitted entry. Supplemental caller pressure is a preflight, not a claim that installed manager has an atomic pressure protocol.

ProfRod's current immutable preflight also asserts capacity.live==0; owner was told to remove that independent global blocker in the NEXT version, without rewriting the current run. Historical class snapshots stay unchanged. ProfRod, App and DuckTyper acknowledged the new boundary. Heavy native Xcode/browser/make-verify outside Pomar keeps the existing native wrapper; its generated shared files are another owner's and are not edited, unlocked or killed here.

## Authority and first-increment sequence

1. Direct fixed-caller submission is a Pomar/caller-owned code change, requiring no sudo. Current jobs and their historical wrappers are not relaunched. There is no operator command needed to launch the already running ProfRod original.
2. Set all configured ci-* class ceilings to 2. Current ProfRod ceiling is 1; ci-zero is 3. This is a protected administrator configuration change, not a rodbot-owned edit. The installed manager reads the classes file at startup; there is no supported live class reload. Prepare a qualified exact-hash administrator packet that checks the current signed baseline, fences new admissions and refuses live/unknown jobs, archives config/record, changes only the approved ceiling fields, restarts only after jobs finish naturally, verifies history/key/policy/caller/class/budget, and restores admission after verification. Release one exact attended command after Architect source review. No improvised live launchctl restart or chmod is offered as a safe shortcut.
3. Retain today's 8 CPU/20 GiB managed budget: it leaves an explicit 8 CPU/28 GiB envelope for system and native work, not a measurement of their usage. No protected file change is needed for that existing reserve. Native demand must be measured/enrolled or marked coverage unknown; subtracting CPUs alone cannot prove native memory/disk safety.
4. Implement local reserved/free vectors and typed wait metadata, then RT's single-host chart projection. This first source increment must show fairness/multi-host coverage NOT_IMPLEMENTED rather than claiming P2/P3 from the removal of a wrapper.
5. Add the durable placement journal and independently qualified matormini host, then seat-share scheduling. No full distributed scheduler implementation before this design review. Native qualification is still supported through its native reservation wrapper.

The proposed measured raise is 12 CPU/32 GiB on ENG, leaving 4 CPU/16 GiB for system/native work. It needs mixed-load measurements, worst-case native bounds, and administrator plist/config/install-record changes. Do not apply it from physical arithmetic. If the reserve cannot contain the native gate, retain 8/20 or register that gate against the shared ledger; never solve overload by admitting exactly one job. matormini's physical and admitted budgets remain UNKNOWN until its owner supplies current measurements; no ENG figures or volume paths transfer there.

## P1: one host, atomic resource claims and pressure

Every host policy binds node ID, manager incarnation, allowed executor capabilities/classes, policy digest, configured CPU/memory/disk budget, system/native reserve, class ceilings and sample bounds. Resource counters are checked nonnegative integers with overflow refusal. Keep guest CPU/memory hard limits, per-VM overhead, per-job disk peak plus existing 10-GiB headroom, log/output caps and the 85% shared-disk fill floor. Measured:false remains visible; a provisional reservation cap is not a passing concurrency qualification.

Reserve the full declared worst-case vector before materialization or execution. Count starting/preparing, running, retained idle environments and unresolved allocations. A job inside an already charged VM has an explicit envelope versus incremental demand; never charge the same memory twice, and never omit preparation scratch, retained disk or shared-cache growth. A host's free vector is budget minus retained/reserved vectors, distinct from OS free RAM and free filesystem bytes. Current manager includes known nonterminal attempts but does not provide a qualified all-environment/native reservation ledger; that coverage is OPEN until implemented.

Admission has two predicates: vector fit and fresh host pressure. Proposed ENG defaults are pressure level 1, three noninitial one-second CPU-idle samples each at least 40%, no active swap-growth observation, and pressure observation age at most 15 seconds at the effect boundary. Missing, malformed, stale or unknown coverage produces a typed wait; an existing VM is not itself a refusal. Materialize outside the brief reservation mutex, holding the durable claim, and repeat freshness/policy before dispatch. Keep a separate native envelope initially; native owners declare/enforce their cap or enroll a fenced unmanaged claim before using shared managed capacity. A native process is not silently assumed to fit merely because it uses two compiler workers.

Running jobs are not killed to make room. New admissions pause only for the named violated resource/pressure/coverage predicate; fit jobs on another eligible host can proceed. Native gates outside Pomar retain their wrapper until a reviewed nonexclusive native adapter exists. Include a regression that starts a native gate while two managed jobs run: it either fits its explicit envelope or is refused for its precise resource, with incumbents unchanged.

## P2: many managers, one durable placement authority

Pomar owns a single active placement coordinator and its durable journal, with RT reviewing fencing against R5/R8. Proposed initial placement store is a dedicated owner-private product journal on ENG-UK under /private/var/pomar/placement, separate from attempts, signing keys and Runtime standingrecovery. Its owner is the permanent Pomar service identity; administrator installs it only through an approved product packet. No such store/service is installed today. It retains an append-only, fsync-backed intent/placement/release journal, monotonically increasing epochs, atomic checkpoints, and an exclusive coordinator-owner fence. One coordinator's unavailability stops new placements, not existing jobs. Initial design has no automatic coordinator failover; moving authority requires independently verified predecessor fencing and journal reconciliation. Single-host standingrecovery is not reused as invented cluster authority.

Each eligible host runs its own Pomar and enforces its own budget atomically. ENG and matormini are the first inventory targets, not automatically eligible by hostname. Host qualification binds architecture, executor/image/kernel/source capabilities, caller authorization, policy/manager identity and an independently retained result/transport recipient key. Account IDs and socket paths are per-host facts. Rod/administrator owns privileged host/gateway provisioning, host owners own measurement and publication, Pomar owns admission; Runtime receives metadata. Existing fixed/owner-approved transports are reused only after exact binding verification. There is no unrestricted build-user SSH substitute, copied provider credential, owner-socket exposure, or use of the code-signing certificate as an invented network authentication key.

A caller submits {intent_id, revision, payload_digest, seat_binding, class, demand, policy_revision}; it cannot choose a host. Filter by capability, policy, reachability/freshness and vector fit. Among feasible hosts, select smallest projected dominant utilization; tie-break by stable node ID. Journal one current intent placement BEFORE asking the chosen host to reserve. Reservation binds placement epoch/allocation, exact payload, host manager incarnation and policy. Exact replay returns the retained outcome; changed payload under an existing identity conflicts. Then journal dispatch intent, revalidate authority and dispatch once. The placement owner tracks unresolved effects; a network timeout never authorizes a second-host attempt.

Lifecycle: QUEUED -> RESERVED -> DISPATCH_INTENT -> RUNNING -> TERMINAL -> RELEASED. Any possibly effective lost response is UNKNOWN under the original allocation and stays charged. A host definite refusal must bind the exact claim/current incarnation and durably prove neither reservation nor dispatch occurred; coordinator reconciles that record before re-placement. A post-reservation failure is not a definite no-effect refusal. Verified no-injection release or reconciled terminal outcome/resource custody permits exactly-once release; leases expiring, silent hosts, absent PIDs or old observer timestamps do not.

After 15 minutes of unresolved contact/dispatch outcome, persist RECONCILIATION_REQUIRED with action_owner OPERATOR, leaving the original UNKNOWN and charged allocation. Emit named packet pomar.placement-reconciliation/v1 with original intent/payload/epoch/allocation/manager/policy, retained budget, evidence digests, receiver times, read-only probes and the required disposition. This is an escalation deadline, not a death/retry deadline. If an unreachable host cannot be recovered or fenced, state that blocker and retain UNKNOWN. A stale predecessor reply can update historical evidence only, not become successor authority. Healthy hosts and unrelated jobs remain schedulable.

## P3: fairness under contention

Bind seats to authenticated fixed-caller/account policy, not a user-supplied display name or UID alone when seats share an account. Proposed equal weights are 1. On ENG 8/20, contention guarantees one eligible seat a normal 4-CPU/10-GiB slice, with each ci-* class capped at two. Scheduling chooses the eligible seat with least normalized dominant reserved share, age as tie-break, then strict FIFO within its class. An oversized class head waits explicitly and does not block unrelated classes/hosts; it is not silently bypassed within its own FIFO.

Unused shares may be borrowed only while no other eligible seat waits, within the host budget and a proposed hard seat ceiling of 6 CPU/15 GiB on ENG. Existing work is never pre-empted when contention appears; further borrowing stops and the waiting seat gets the next feasible slice. A job requiring more than that host's advertised admissible seat/job envelope goes to an eligible larger host or is split by its owner; it is not allowed to consume the whole host. For more than two seats, use weighted dominant-resource scheduling over the same budget, with bounded requests and ageing rather than promising simultaneous equal slices too small for a normal job.

Disk remains a hard host safety vector. A claimed memory/CPU slice does not promise an equal fraction of physical free disk; publish an explicit disk share derived from managed disk capacity, incumbent cache/retained claims and headroom before P3 installation. Proposed managed reserve is max(32 GiB, 15% total filesystem), retaining the stricter existing per-attempt 10-GiB headroom. Native/unknown disk and maximum job envelopes must be measured. Oversized disk jobs show SEAT_SHARE/DISK_BUDGET and eligible alternative hosts; they are not silently squeezed into the reserve. This disk share and oversized native jobs are explicit before-build policy decisions, not invented current facts.

## P4: visible waits and Runtime projection

Proposed owner export versions pomar.capacity/v2 and pomar.queue/v1 are new interfaces, not current APIs. Host rows carry node/manager/policy/snapshot/sequence, total/reserved/free CPU-memory-disk vectors, native/system reserve, pressure, sample age and coverage. Job rows carry stable intent/revision, authenticated seat, class, demand, lifecycle, eligible/selected host, allocation/epoch, per-class position and wait reasons. Every reason is {resource, host, since}; resource is one of CPU_BUDGET, MEMORY_BUDGET, DISK_BUDGET, DISK_FLOOR, PRESSURE, CLASS_LIMIT, SEAT_SHARE, HOST_UNAVAILABLE, CAPABILITY_MISMATCH, POLICY_CHANGED, NATIVE_COVERAGE_UNKNOWN or CUSTODY_UNRESOLVED. Preserve occurrence identity and receiver-timed since across polls/restarts; a cleared-and-recurring reason creates a new occurrence.

Initial proposed export limits: 1 MiB total, 32 host rows, 256 job rows per page, 128 ASCII characters per identifier. Versions, cursors and coverage bind one snapshot; incomplete pages mean UNKNOWN, not zero. Do not export command bodies, private arguments, inputs, raw logs, environment values or credentials. Public details stay scoped by caller/seat policy; the admitted org observer gets only authorized metadata. Display all considered hosts and exact failed vectors for a queued job. No opaque global “busy” or VM-count blocker is permitted.

RT owns receiver-clock freshness, validation, projection and org-chart links. Chart rows show resource waits per seat/host separately from actor WORKING/IDLE/STALE. Missing/stale host data remains UNKNOWN/UNREACHABLE with retained historical times; host timestamps cannot extend freshness, and one malformed row cannot erase other hosts. Chart polling never renews a lease or admits work. Both output formats reference the same snapshot. R5/R8 and automatic wake are separate qualifications; manual zmsg works but no persistent watcher exists, so Pomar reads inbox between work steps.

## Review and behavioral acceptance

Review this exact SOW with RT c24f6708 before scheduler/telemetry implementation. First source PR: local reserved/free accounting, typed refusal/queue facts and native reserve coverage, with Architect first review. Then bounded root class-ceiling packet after incumbents finish naturally. Then the placement journal/second host, followed by fairness and RT projection. Source publication, host installation, parallel native qualification and distributed acceptance are separate receipts.

Planned regressions: two distinct fitting jobs run concurrently; a third refuses the actual missing vector/class/share; racing requests cannot exceed any budget; starting/retained/unknown/native work is charged; pressure changes between prepare and dispatch; native gate begins during two jobs without overload or pre-emption; partial/stale data never means free; two hosts racing the same intent produce one current placement; lost reserve/dispatch reply retains original custody; durable crash/reopen at every boundary; definite no-effect refusal allows other-host placement; lost host escalates after 15 minutes without automatic replay; stale-manager responses cannot renew authority; per-seat contention and class FIFO avoid global head blocking; chart missing versus complete zero remains distinguishable; wait since never advances merely on polling.

Normal focused/race/full source gates and real signed mixed-load host measurements precede any release/installation claim. No “doubles throughput” claim follows merely from ceiling 2. Proposed 12/32 budget requires repeated simultaneous real gates and retained peaks/pressure/disk receipts while a bounded native gate runs. Preserve all incumbents and private recovery originals. No new production rendering, provider credential migration or unrelated actor admission is authorized. All decisions/ruling requests are filed in this SOW chain; canonical integration and commit-check remain pending, and frozen records PR 823 at 90634ae1 stays unchanged.
