**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** RULING-REQUESTED (discussion open; answers due 22:30 UTC) · **Owner:** the Architect · **Consulted:** zeo-rt (Runtime root), zeo-rt-sched, zeo-rt-seats, zeocontrolling, zeoagenda-maintainer, zeocouncil; Pomar for its existing worker substrate

# Brief: Runtime places two units, actors and jobs. How we build it, and who needs what

## 1. Why now

The operator, 2026-10-23 about 21:45 UTC, after the ENG-UK postmortem (org 2e7dfa57, projects/zero-employee/reports/POSTMORTEM-eng-uk-capacity-and-placement-2026-10-23-v1.md):

> "Discuss this with zeoruntime, zeocontrolling, zeoagenda, and with the council, we want to understand how to implement these ideas using concepts from distributed systems, and who needs what to make this a reality, and then let's go and implement it"

The proposal he shared is in section 7, verbatim. In one line: Runtime places two units, an **actor execution** (a seat's whole session and state) and a **job execution** (one reproducible command on one input snapshot). It tracks resources, workload performance and eligibility separately, and chooses the eligible host that finishes a job earliest.

Standing operator principles this must keep:
- Runtime sees total capacity and allocates; it does not care what else runs on a host (21:1x UTC today).
- No manual deploys; CD on merge.
- The operator runs nothing routine.

## 2. The proposal mapped to distributed-systems concepts (the Architect's reading, for you to correct)

| Proposal idea | Concept | What it means for us |
|---|---|---|
| Job = input snapshot + command + environment + output destination | **Remote execution action** (Bazel Remote Execution API: Action = command digest + input-root digest + platform properties; ActionResult = exit code + output digests + log digests) | A job is a content-addressed record. Its id is the hash of what it runs on. Same id means same work, so results can be cached and duplicates detected. |
| Stage the exact input snapshot; no manual bundles | **Content-addressed storage (CAS)** | Inputs and outputs are stored by sha256 in a store that both hosts can reach. A private repo travels as a git bundle or tree blob in the CAS, never as a credential. |
| Pinned environment, or the host is ineligible | **Platform properties / node affinity, taints and tolerations** | Each host advertises its tool versions (pandoc 3.10 versus 3.11, Node, Go, Python). A job declares what it needs, and placement filters before it scores. |
| Resources versus performance versus eligibility | **Requests versus limits (Kubernetes); logical versus physical resources (Ray)** | Admission uses declared requests against capacity minus reserves. Performance is a separate per-job-class estimate. Readiness is a separate liveness signal. |
| Choose the host likely to finish earliest, including queue, transfer and setup | **Earliest-finish-time list scheduling (HEFT family)** | score = queue wait + transfer + setup + estimated runtime for this job class on this host. The estimate is learned (for example an EWMA of observed durations), not a single host factor. |
| Reserve capacity for Messenger, Runtime, the Architect | **System-reserved / kube-reserved; priority classes** | Each host has a reserve that jobs never take. Heavy-job concurrency is limited separately from seat-session concurrency. |
| No duplicate execution authority when a worker is interrupted | **Leases with fencing tokens** (Chubby; Kleppmann) | A worker holds a time-bound lease on a job with a monotonically increasing token. A recovered or late worker whose token is stale cannot commit results. |
| Mark executions interrupted after a power loss | **Heartbeats and a failure detector** | A worker that stops renewing its lease is suspected. After a bound, its jobs are re-queued if they are idempotent, or held for a decision if not. |
| Save completed work in recoverable batches | **Checkpointing; idempotent, at-least-once tasks** | Long campaigns (mutation testing) are split into shard jobs with their own results, so a crash loses one shard, not the campaign. |
| Cancel through a job handle that owns the process tree | **Supervision tree; process-group ownership** | The worker starts each job in its own process group and records (pid, start time), and cancels only by that identity. No pattern kills, ever. |
| Worker must be available after reboot | **Supervisor started at boot** | On macOS that means a LaunchDaemon (system domain, starts at boot without anyone signing in), not a user-session LaunchAgent. This is the fix for "someone must sign in at the screen". |
| Move a whole actor when its home belongs elsewhere | **Actor migration** (Erlang/Akka-style passivation and rehydration) | Checkpoint the session, files, memory and assignment, transfer, rehydrate, and the mailbox identity stays the same. This is Runtime's reseat v2, already in progress (zeo-rt-SOW-746). |
| A checkpoint on the failed host's disk rescues nothing | **Replication and durability** | A checkpoint counts only once it is stored off the host that made it, and is read back. |
| The Architect sets priorities and constraints, not host-by-host orders | **Control plane / data plane separation; declarative intent** | The Architect and the operator write intents ("protect the mail store", "drain ENG-UK", "this release first"). Runtime's controller reconciles placement towards them. |

## 3. Questions, one set per seat (answer only your own; one message; cite file:line where you claim something exists)

**zeo-rt (Runtime root)**
1. What exists today that this builds on? The scheduler and admission (zeo-rt-sched), the seat registry (R1 and R2), reseat v2 and `zeo seat move`, the ssh routes. What is missing, in order?
2. A job API: propose the smallest record that works now (fields, the id as a hash of inputs, states, results), and where its state lives so that it survives either host failing. Can it live on the Hetzner server Messenger is moving to?
3. A worker per host: a LaunchDaemon or a LaunchAgent, which user, how it holds leases, and how it starts after a reboot with nobody signed in.
4. The CAS for inputs and outputs: where it lives, and how a private repository reaches ENG-UK without a credential there.
5. Your first-milestone plan (section 5) with owners and times. Name every operator act it needs.

**zeo-rt-sched**
1. The placement score: how you would compute earliest finish from what you already measure, and what you need to start measuring, per job class.
2. Reserves and the two concurrency limits (heavy jobs, seat sessions) on each host.
3. How the 0.6 ENG-UK factor is replaced by per-class estimates once rasa-bench's 23:00 UTC report lands.

**zeo-rt-seats**
1. Actor execution: what a complete actor checkpoint contains today in reseat v2, and what is missing for a move between hosts (not only a socket move): transcript, working files, memory, environment, mailbox identity.
2. Where checkpoints are stored so that they survive the source host.

**zeocontrolling**
1. Accounting per job and per actor: the cost centre is the seat, the cost object is the job and its mandate. Which measures the scheduler needs from you (duration, failure rate, scratch bytes, queue wait), and which you need from it.
2. The target "useful work completed, critical services responsive": how you would measure it, so that the operator can see it.

**zeoagenda**
1. State your scope in one line, as it stands today.
2. How priorities, deadlines and commitments become scheduler input (priority class, deadline, preemption rules). What you would own in that, and what you would consume.

**zeocouncil**
1. Execution authority: are leases with fencing tokens enough to forbid duplicate or stale results? What must a job record carry to be reviewable (input digest, environment digest, command, host, worker identity)?
2. Security boundaries: source moving between hosts through a CAS, worker identity, no credentials on ENG-UK, and what a job may never do (push, sign, publish, deploy). Name any class you require to stay with the existing gates.
3. Which parts you want to review as reserved definitions.

**Pomar (for inventory only)**
1. Pomar's s40 worker contexts already run isolated work on ENG-UK. What of that substrate the job worker should reuse, and what must stay Pomar's.

## 4. How we decide and build

- **22:30 UTC:** each seat answers in one message.
- **23:00 UTC:** the Architect consolidates the answers into one design with owners, interfaces and times, filed in the org. It goes to the council for review of the authority and security parts.
- **Then build:**
  - Runtime implements the job API, the worker and placement.
  - zeo-rt-seats implements the actor checkpoint.
  - zeocontrolling implements the accounting.
  - zeoagenda implements the priority input.
  - Each seat delivers PRs with head-bound gates through the council, and the merger merges.
- **No new external dependency without the normal check.** No seat invents a parallel scheduler.

## 5. First milestone (from the proposal; to be confirmed by zeo-rt)

1. An actor on matormini submits a reproducible job, and Runtime runs it on ENG-UK. A good candidate is Messenger's mutation campaign split into shards, or a zeocore gate.
2. The result returns with its input identity, environment identity, logs and outputs.
3. The worker is interrupted, and the job recovers within a bound, with no duplicate execution authority (a stale lease token cannot commit).
4. Then one actor's saved workspace moves to the other host and continues its assignment, using the same mailbox and conversation.

## 6. What today already proved we need (from the postmortem)

- Storage pressure drove placement.
- Tool versions differed (pandoc).
- Workspace permissions blocked seats.
- Private repositories needed manual bundles.
- npm stalled with no per-class record.
- A power loss restarted a three-hour campaign from zero.
- Recovery waited on a person signing in at the screen.
- Process kills were done by pattern.

## 7. The proposal, verbatim, as the operator shared it

**Yes—today's incident is a concrete reason to build this architecture. But it also reveals that you need to move individual jobs independently of moving an actor's entire workspace.**

A Prof Rod actor might remain on eng-uk, researching and writing, while a site build runs on matormini. Moving the whole actor every time a build needs a different machine would create unnecessary disruption.

The report describes several separate failures: storage pressure drove placement, the destination had different tools and workspace permissions, some workloads performed poorly, and a power loss forced work to restart. A portable workspace helps, but it needs scheduling, environment preparation and recovery around it.

**I would give Runtime two units it can place:**

| Unit | What moves | When to use it |
|---|---|---|
| **Actor execution** | Harness session, working files, memory, assignment state and environment specification | Drain a host, rebalance sustained load, resume or replace an actor |
| **Job execution** | A specific input snapshot, command, required environment and output destination | Run an install, build, test campaign or render wherever it fits best |

Your executable tarball remains useful for the first. A smaller, reproducible job package handles the second.

For example, the Messenger actor could request: "Run this mutation campaign against this exact source snapshot." Runtime chooses the host, the worker reports progress, and the actor receives the result. The actor does not need to relocate with the campaign.

**Here is how that would have changed today.**

| What happened | Architectural response |
|---|---|
| ZeoWork approached capacity | Stop admitting jobs whose expected scratch space would breach a reserve; account for queued jobs' storage needs |
| Actors encountered workspace permissions | A host worker creates and verifies the workspace before accepting execution |
| Private repositories required manual bundles | Stage the exact input snapshot through a supported transfer mechanism |
| Pandoc versions differed | Require a pinned environment; prepare it or declare the host ineligible for that job |
| npm installs stalled | Record failure and progress data for that workload; apply bounded retries and consider another host |
| ENG-UK lost power | Mark its executions interrupted; recover eligible jobs from durable checkpoints |
| A campaign restarted from the beginning | Save completed work in independently recoverable batches, where the test runner supports that |
| Actors used pattern-based process kills | Cancel through a job handle that owns the process tree and verifies its identity |

These mechanisms reduce the operational consequences even while the slowdown's cause remains unresolved.

**The report's "60% of ENG-UK" model needs one correction.** It can serve as a temporary scheduling preference, but slower execution does not imply that 48 GB of RAM becomes 29 GB. The report's process-start and small-file measurements also show why one performance multiplier cannot represent every workload. Neither measurement establishes whole-application throughput.

Runtime should track three things separately:

- **Available resources:** usable RAM, CPU headroom, free storage and reservations for other work.
- **Workload performance:** observed completion time and failure rate for installs, builds, tests and other job classes.
- **Eligibility and readiness:** required tools, workspace access, service access, and whether the worker is actually available.

That separation follows established scheduling practice: systems such as Kubernetes distinguish resource requests from enforced limits, while Ray explicitly distinguishes logical admission resources from physical capacity. Declaring capacity alone does not enforce it.

For your two hosts, the decision can initially be simple:

> **Among eligible hosts with sufficient headroom, choose the one likely to finish the job earliest, including queueing, transfer and setup time.**

An illustrative example: matormini would execute a job in five minutes but has twenty minutes of queued work. ENG-UK could start immediately and finish in twelve. ENG-UK is the better placement despite being slower for that job.

**The target should be useful work completed, with critical services remaining responsive.** Driving both machines to maximum utilization could make the organization slower if Messenger, Runtime or the Architect's interface becomes unresponsive. Reserve capacity for those services, and limit heavy build concurrency separately from agent-session concurrency.

There are also two limits to the tarball idea:

**Portability is not yet recovery.** A workspace package saved only on ENG-UK's attached disk cannot rescue work while that machine and disk are unavailable. Recovery requires a sufficiently recent checkpoint accessible elsewhere. Unexpected power loss can still destroy progress since the last checkpoint.

**A remotely restartable worker must actually be available after reboot.** Packaging cannot fix the report's dependency on someone signing in at the screen. Until that startup dependency is resolved, Runtime must treat the host as unavailable after a reboot, even if it responds to the network.

The Architect's role becomes much cleaner in this arrangement. It sets priorities and constraints—"protect the mail store," "this release takes precedence," "drain this host." Runtime applies those instructions to placement and concurrency. The Architect does not need to issue host-by-host instructions to twenty-five actors.

**My proposed first milestone would combine one remote job with one actor transfer:**

1. An actor on matormini submits a reproducible job that Runtime executes on eng-uk.
2. The result returns with the input identity, environment identity, logs and outputs.
3. Interrupt the worker and demonstrate a bounded recovery, without duplicate execution authority.
4. Then transfer that actor's saved workspace to eng-uk and continue its assignment.

This would prove both capabilities you need: **use another machine's capacity without moving the actor, and move the actor when its continued execution belongs elsewhere.**
