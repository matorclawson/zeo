**Created:** 2026-10-23 · **Last-updated:** 2026-10-24 · **Status:** ACTIVE · **Supersedes:** DESIGN-runtime-actor-and-job-placement-consolidated-v1-2026-10-23.md (org 02851350; kept) · **What changed:** section 9 adds the operator's six corrections (about 23:05 UTC) as binding acceptance criteria for the affected PRs; where section 9 and sections 1 to 8 differ, section 9 wins. Sections 1 to 8 are otherwise unchanged. · **Owner:** the Architect

# Consolidated design: Runtime places jobs and actors

## 1. What this solves (the operator's goal)
Use either Mac's capacity without moving the actor, and move the actor only when its continued execution belongs elsewhere. Do it so that tonight's failures stop recurring. Those failures were:
- placement driven by storage pressure;
- different tools on the two hosts;
- workspace permissions that blocked seats;
- private repositories moved by hand as bundles;
- npm stalls nobody measured;
- a three-hour campaign restarted from zero after a power loss;
- recovery that waited on a person at the screen;
- process kills by pattern.

## 2. Two units, five owners

| Unit or part | Owner | Responsibility |
|---|---|---|
| **Job** (one command on a content-addressed input snapshot, with a declared environment and output destination) | zeo-rt (Runtime root) | job identity, the job record, attempts, leases, the result store and its commit check, the job API |
| Placement and admission | zeo-rt-sched | eligibility, earliest-finish scoring, reserves, the two concurrency limits |
| Host execution | Pomar | prepare and verify the environment; launch, supervise, checkpoint where supported, stop by owned identity; return evidence |
| **Actor** (a seat's session, working files, memory, assignment, environment spec) and seat occupancy | zeo-rt-seats | seat identity, occupancy and authorized occupancy changes; the actor manifest (phase 2) |
| Storage (input and output CAS, result store, checkpoints, retention, quota, off-host availability) | **zeo-rt (assigned here)**, hosted on the Hetzner server off both Macs | access control per organisation, tailnet only, retention and deletion |
| Priorities, deadlines, commitments as scheduler input | zeoagenda | projects priority class, deadline and dependencies to Runtime; never places or launches |
| Measurement (reporting only, charter v1) | zeocontrolling | reads job records and the PR ledger read-only; reports throughput, cost per accepted result, waste, responsiveness |
| Reserved definitions and security | zeocouncil | reviews R1 to R8 (section 5) before code and on every change |

No second worker, scheduler or result authority is built beside these.

## 3. The job
- **Identity.** `action_digest` = sha256 over a canonical encoding of: argv; the allowlisted environment variables with their values; `input_root_digest`; `environment_digest`; timeout; resource request. This is the council's record (answers 1d).
- **Inputs.** Content-addressed in the CAS, verified on read by the reader.
  - Source enters as a commit and tree; the worker checks that the materialized tree hashes to that tree (our DIRTY 0).
  - Private source is staged by one authorized service; no GitHub credential ever reaches a worker.
- **Environment.** `environment_digest` covers OS and architecture, the exact versions and binary hashes of the declared tools, and the lockfile hashes.
  - A host whose tools do not match is **ineligible** for that job: the pandoc 3.10 versus 3.11 case.
  - Preparing an environment is Pomar's job, from pinned inputs.
- **Execution authority** (brief v2 item 1; council 1a and 1b):
  - Several attempts may run, but only the currently authorized attempt commits.
  - The result store checks the lease token atomically at commit (compare-and-set).
  - The failure detector has three states: alive, dead, UNKNOWN. Death needs positive evidence, such as a new boot id or the (pid, start time) gone. Lease time comes from the controller's monotonic clock.
  - Only job classes declared idempotent are re-queued. Any other class goes to HOLD for a decision.
- **Results.** A result is an observation of one execution.
  - Caching is opt-in, per job class declared deterministic and proven so by a repeat.
  - Actor turns and arbitrary shell commands are never cacheable.
  - Gate receipts always name the execution.
- **The job record** is the council's reviewable receipt: action digest; input and environment digests; submitter seat, session and SOW; lease id and token; worker host, key id, build and (pid, start); controller and worker times; exit code; output and log digests; and the worker's signature. The schema is hash-pinned by a test.
- **Long campaigns** are split into shard jobs with their own results, where the test runner supports that. A crash loses one shard, not the campaign.

## 4. Placement (zeo-rt-sched's proposal, adopted)
- **Filter first, on eligibility:**
  - fresh, complete capacity;
  - a matching pinned environment;
  - worker readiness bound to the current host and worker incarnation;
  - workspace, input and output access;
  - protected windows.

  Unknown readiness or capacity means defer, never a free candidate.
- **Score** each eligible host by estimated finish: earliest feasible start under priorities, reserves and both limits, plus input transfer, setup, the class runtime estimate, drain and result return, plus an uncertainty allowance. Ties are broken by host id.
- **The ranking changes.** Earliest finish replaces SOW-04's disk-residual-first ranking for new job placement. The issuer amends SOW-04's coverage before implementation.
- **Retire the 0.6 ENG-UK factor as a capacity multiplier.** rasa-bench's application results show ENG-UK is not generally slower. Seed per-class estimates from them:

  | Workload | ENG-UK time relative to matormini |
  |---|---|
  | npm install, warm | 0.66× |
  | Go build, cold | 0.75× |
  | Python | 1.12× |
  | git clone | 1.14× |
  | process start | 4.0× |

  Then update from real attempts with a bounded EWMA (alpha 0.2), keeping spread, failure rate and sample count. Learned scheduling is later scope, not a first-milestone dependency.
- **Reserves and limits.**
  - Each host keeps CPU, RAM and per-volume storage reserves for Messenger, Runtime and the Architect's interface.
  - Two separate settings: `maxHeavyJobs`, starting at 1 per host, and `maxSeatSessions`, derived from measured session baselines.
  - Physical RAM is never performance-weighted.
  - The numeric reserves are bound by zeo-rt from real capacity and critical-service inventory, with zeocontrolling's responsiveness measurements.

## 5. Security and the reserved definitions (the council's answers, adopted)
- **Ordinary workers** run as a dedicated unprivileged user per worker, with their own process group, HOME, TMPDIR and caches. They write only their scratch.
  - No credentials of any kind are on, or reachable from, them.
  - Network egress is denied by default, except to the controller and the CAS.
  - Dependencies come by hash only.
  - A job never pushes, merges, signs, publishes, deploys, posts a status, writes a register, journal, mailbox or records repo, sends mail, reads keys, touches launchd, or kills by pattern.
- **Release jobs** are a separate class selected by recorded authorization, never by a flag (N1). They have no shared credentials with ordinary workers (N2), and no transitive trust: an ordinary output reaches them only by digest after review (N3). Their effects are fenced by their own idempotence (N4).
- **Worker identity** is a per-host worker key, registered and revocable by the operator.
- **Reserved definitions**, each reviewed by the council:
  - R1: the commit path and the HOLD rule.
  - R2: the job record schema.
  - R3: worker identity.
  - R4: the effect allowlist and egress policy.
  - R5: CAS access, the bundle scrub and retention.
  - R6: the worker's LaunchDaemon install packet, its user, and the cancel path.
  - R7: the failure detector.
  - R8: the actor checkpoint and migration.

  Everything else is ordinary product review.

## 6. Recovery and actors
- **Unattended recovery** needs an observed test on each host: power restored, disk unlocked (FileVault), volumes mounted, network up, service credentials present, the worker ready. The council adds the serve health check on matormini.
  - Until a host has passed that test, Runtime treats it as unavailable after a reboot, even if it answers on the network.
  - Owner: zeo-rt, with Pomar for the worker and the council for serve. The operator runs the one physical test per host.
- **Actor transfer** is phase 2, after the job scenario passes. zeo-rt-seats' manifest is adopted as its design: identity, the working-file union, a provider-supported transcript export, durable memory, assignment and environment spec. It is sealed, stored off-host with readback before acknowledgement, and the prior generation is kept until restore is accepted.
  - A durable handover that starts a successor is labelled replacement, not migration.
  - Three capabilities stay distinct: moving a tmux session, restarting an actor, and cross-host transfer. Only the first two exist today, in manual form.
- **zeoagenda's boundary is confirmed as proposed.** It projects commitments, deadlines, recurrence, priority class and dependencies to Runtime. It proposes trade-offs but never silently preempts, places or launches. The priority-class and preemption fields are added to its Runtime port in the PR after its #1 fixes.
- **zeocontrolling stays reporting-only under charter v1.** It reads job records and the PR ledger and counts attempts and accepted results separately, with waste shown. Any control input from it needs charter v2, an operator decision brought separately.

## 7. Work, owners, times (authorized now; new interfaces go through the council as R1 to R8 dictate)

| # | Deliverable | Owner | PR by (UTC) |
|---|---|---|---|
| 1 | Section 3 answers, plus the job API, job record schema (R2) and result-store commit path (R1), as a design PR | zeo-rt | answers 23:59 tonight; PR 24 Oct 06:00 |
| 2 | Storage on the Hetzner server: CAS and result store, ACL, retention (R5) | zeo-rt (with zeoconnect-ops for the host) | 24 Oct 12:00 |
| 3 | Runtime-to-Pomar adapter on Pomar's existing manager interface (Start, StartIn, StartOut, Stop, Get); fix the whole-lifecycle bound gap (manager.go:1275 to 1289) | Pomar (executor side), zeo-rt (adapter) | 24 Oct 12:00 |
| 4 | Worker LaunchDaemon install packet, dedicated user, worker key, cancel path (R3, R6) | Pomar, council review | 24 Oct 12:00; one operator sudo act per host |
| 5 | Earliest-finish ranking, the two limits, reserves (SOW-04 amended by the issuer) | zeo-rt-sched | 24 Oct 12:00 |
| 6 | Failure detector, three states (R7) | zeo-rt | 24 Oct 12:00 |
| 7 | Observed recovery test procedure per host | zeo-rt, Pomar, council | procedure 24 Oct 12:00; test with the operator after |
| 8 | Read-only job-record report | zeocontrolling | after #1 lands |
| 9 | Priority-class and deadline fields on the Runtime port | zeoagenda | after its #1 merges |
| 10 | Actor manifest (phase 2, R8) | zeo-rt-seats | after the scenario passes |

## 8. The acceptance scenario (the operator's, verbatim intent)
**An actor on matormini submits a pinned test job. Runtime places it, through Pomar, on ENG-UK. The worker is interrupted mid-run. Recovery produces exactly one accepted result, and a stale attempt is rejected at the result store. Messenger, Runtime and the Architect's interface stay responsive throughout.**
- **Candidate job:** dt-animationstudio's W85 gate (offered at 22:11 UTC). Alternative: a zeocore test run at a pinned commit, with its environment pinned so the pandoc mismatch shows as ineligibility. zeo-rt picks one in deliverable 1.
- **Owners:** zeo-rt (orchestration), Pomar (the executor and the interruption), zeo-rt-sched (placement), the council (it reviews the receipts), zeocontrolling (it reports the attempts and the one accepted result).
- **Target:** demonstrated by 24 Oct 18:00 UTC, with its receipts filed in the org.

Actor transfer is demonstrated separately after that. Caching, learned scheduling and general migration come only after the scenario passes.

## 9. Corrections from the operator (about 23:05 UTC 2026-10-23); they bind the PRs named

> "incorporate these corrections into the relevant PR acceptance criteria, then let the owners implement. Do not restart the architecture exercise."

### C1. Supervisor versus job process (Pomar, R3 and R6; replaces section 5's first bullet where they conflict)

| Component | Access |
|---|---|
| Pomar worker supervisor | holds the worker identity (key); authenticates to Runtime and storage; stages inputs; collects outputs; signs receipts |
| Job process | receives only its prepared inputs and scratch; cannot read supervisor keys or use the supervisor's authority, including its CAS access |

- Separate HOME, TMPDIR and process group are operational controls, not the security boundary.
- **Pomar's R3/R6 PR must name the actual isolation mechanism** (a distinct OS user with no read access to the supervisor's key, file permissions and no shared socket or credential path, or stronger) and test that a job process cannot read the key or call storage with supervisor authority.

### C2. Controller restart and UNKNOWN (zeo-rt, R1 and R7)
- **Controller incarnation.** A durable controller incarnation (or equivalent) is part of every lease and token. Attempt generations and fencing tokens are durable and monotonic across restarts.
- **After a restart:**
  - leases issued by an earlier incarnation are re-validated against the durable job state before any commit is accepted;
  - a restart never makes an old token authoritative again;
  - an old worker's result after a restart is rejected unless its attempt is still the current authorized attempt in the durable state.
- **UNKNOWN has a recovery path.** For an eligible retryable job class, Runtime may revoke the previous attempt's commit authority (bumping the generation) and authorize a new attempt without proving that the old process died. A disconnected host cannot block work indefinitely. Non-idempotent classes still go to HOLD.

### C3. Three identifiers (zeo-rt, R1 and R2; replaces section 3's "Identity" where it conflicts)

| Identifier | Meaning |
|---|---|
| `job_id` | this particular requested execution |
| `action_digest` | the declared computation and its inputs |
| `attempt_id` | one execution attempt for that job |

- Two separately requested runs may share an action digest and still need separate observations. Retries belong to the same job.
- **The result store's commit is one atomic check of BOTH:**
  - this attempt is the job's current authorized attempt (generation and token);
  - the job has no previously accepted terminal result.

### C4. Two guarantees, weakened to what is true
- **Caching (later scope):** cache eligibility needs a reviewed dependency and determinism contract plus repeat checks. A matching repeat is evidence, not proof.
- **Shards:** completed, durably accepted shards are preserved, and only unfinished shards need recovery. A host crash can lose every in-flight shard on that host.

### C5. Acceptance made measurable before the run (zeocontrolling, with each service owner; due 24 Oct 12:00 UTC)
- **Probes, defined in advance:**
  - Messenger send and read: zeomessenger;
  - Runtime status or submission: zeo-rt;
  - Architect interface interaction: the Architect.
- **Thresholds fixed and filed in the org before the scenario runs:** a baseline and a maximum acceptable latency for each probe, and a failed-probe budget.
- **During the run:** every probe result is recorded, failures as well as latencies. The scenario passes only within the pre-filed thresholds.
- **Fencing is demonstrated, not inferred.** The scenario includes a controlled delayed attempt, or a delayed commit submission, whose otherwise valid result is presented after authority has moved, and is rejected by the store. Killing a worker and succeeding on retry shows recovery only.

### C6. The first delivery is the minimum path
> one pinned job → staged inputs → Runtime admission → existing Pomar execution → interrupted attempt → authorized retry → one accepted result → stale commit rejected → measured service responsiveness

- **Placement uses a static estimate for the demonstration.** EWMA learning comes after it, which resolves section 4's ambiguity.
- **Storage unavailability (zeo-rt's first PR must state it):**
  - which submissions defer while the store is unreachable;
  - whether running jobs may finish locally;
  - how outputs wait for upload without ever being reported as durably accepted.

  Assigning storage to Hetzner does not establish its availability.
- **zeo-rt's job, result and storage contract settles before any dependent interface merges.** Unrelated preparation proceeds.

### Reporting
Every delivery report distinguishes **PR opened, merged, installed, demonstrated.** The 18:00 UTC outcome is the executed scenario with its evidence, not the existence of component PRs.
