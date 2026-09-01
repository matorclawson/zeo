# Sovereign Agent heartbeat: core feature and executable learning ladder

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** PROPOSED BRIEF — binds nobody until a Principal decision extracts and adopts it

**Owner:** Principal (sovereign-agent)

**Work repository observed:** `zeroemployeeorg/sovereign-agent`

**Implementation ground:** `origin/main` at `b392c427e0fd8dd900e357976fb473750768e611`

**Active curriculum ground:** PR #58 at `95ea214874ef7c86f0d84d473df3865555ee8b36`
**Zero Employee comparison ground:** org issue #222; `projects/zero-employee/sow/watchdog-t0-orgchart-stage-a/watchdog-t0-orgchart-stage-a-SOW-01-consolidated-charter-lease-and-fifty-probe-ledger.md` at org `origin/main` `e3fe0c436d80670df51aa68079dde022655c45f9`

This is an execution brief, not a ruling, SOW, implementation release, or exact-head acceptance. It translates the Zero Employee watchdog decisions into Sovereign Agent's deliberately smaller educational architecture. Where this brief and work-repository bytes disagree, the repository wins and the discrepancy returns for decision.

## 1. Recommendation

Heartbeat should become a first-class Sovereign Agent feature and a first-class learner exercise, but it must not be implemented as a timestamp called `last_seen`, folded into Pulse, or copied wholesale from Zero Employee's seat watchdog.

The recommended product contract is:

1. **Heartbeat is evidence about a runtime or execution attempt, not a trigger for business work.** Pulse remains the separate signal-to-work mechanism.
2. **Three clocks remain separate:** runtime liveness, accountable contact, and material progress. One timestamp cannot answer all three questions.
3. **A heartbeat never grants or renews authority.** It carries the current process/attempt fence so stale writers refuse. Any lease renewal is a separate compare-and-set operation with a separate receipt.
4. **The watcher is external to the thing it watches.** A dead process cannot report its own death. A deterministic `watchdog --once` operation evaluates durable records; optional foreground/service hosting only schedules that operation.
5. **Healthy observation is silent and modelless.** No LLM call is needed to compare timestamps, classify a due probe, or coalesce an incident.
6. **Sovereign Agent teaches the failures in versions.** Students build a naive timestamp, break it, add fencing, discover that `PONG` is not progress, add structured receipts, then move the clock outside the process.

The shortest honest learner sentence is:

> A heartbeat proves only what emitted it, under the fence it names, at the time the host accepted it.

## 2. Hard-byte diagnosis

### 2.1 The implementation has no heartbeat contract

At `sovereign-agent@b392c427e0fd8dd900e357976fb473750768e611`:

- `src/sovereign_agent/models.py` has `Actor`, `Signal`, `ActorReport`, `Receipt`, and `EventRecord`, but no `StatusProbe`, `StatusReceipt`, runtime-health record, presence projection, or heartbeat condition.
- `src/sovereign_agent/database.py` ends at migration 16. There is no probe/receipt/incident schema.
- `src/sovereign_agent/supervisor.py` performs exactly three substantive operations: report expired actor leases, sweep expired mailbox claims, and recover expired execution attempts. Its fourth enumerated step is “Nothing else.”
- `src/sovereign_agent/pulse.py` evaluates durable business signals and creates governed work. It is not actor or runtime liveness.
- `src/sovereign_agent/cli.py` says `supervisor` is foreground-only and does not install itself as an OS service. `pulse --once` likewise performs one deterministic pass with no scheduling.
- Repository search finds no production `heartbeat`, `StatusProbe`, or `StatusReceipt` symbol.

Therefore the feature is absent. Actor leases and attempt expiry are useful substrate; their presence is not heartbeat behavior.

### 2.2 The current book calls Pulse a heartbeat

The active PR #58 Chapter 7 correctly explains that it implements a durable business signal, wake decision, and one Pulse tick while **not** implementing a scheduler. But the learning-objective transition then says Chapter 0's missing heartbeat “stops being true” in Chapter 7.

That sentence is false against both the chapter's own careful mechanism and production bytes. A low-stock signal is not a process heartbeat. `pulse.work_created` proves signal attribution, not that an actor is alive, accountable, progressing, available, or safe to re-seat.

Immediate curriculum correction, independent of feature implementation:

> Chapter 7 delivers Pulse, not heartbeat. The organization can create work from a business signal, but still cannot distinguish a healthy quiet actor from a dead, stalled, or stale one.

The correction belongs on PR #58 because it is diff-bound reader content. It does not authorize heartbeat implementation on that PR.

### 2.3 Existing leases expose why heartbeat matters

`src/sovereign_agent/fencing.py` already teaches two powerful boundaries:

- actor lease TTL: five minutes;
- execution-attempt TTL: fifteen minutes;
- every actor lease and attempt carries process identity and monotonic fencing tokens;
- a stale process cannot commit a terminal state after its attempt has been recovered.

But there is no attempt-renewal operation and `Organization.run_assignment()` blocks inside `invoke_actor()` until the provider returns. Current provider calls are bounded (typically 60 seconds; OpenAI-compatible up to 120 seconds), so the fifteen-minute attempt TTL is usually generous. The architecture still contains the general lesson: expiry alone cannot distinguish a killed worker from a legitimately long operation. A future longer-running provider would make that gap operational.

Heartbeat must not “solve” this by silently extending the fence. Otherwise a message that claims life becomes an authority-renewal path. Observation and authorization must remain two named operations.

### 2.4 Source budget is already exhausted for a real feature

`python scripts/verify_source_budget.py` at the observed tree reports:

```text
modules=28/40 nonblank_lines=6372/6400 root_exports=7/30
```

Only 28 nonblank production lines remain. A schema migration, typed records, deterministic evaluator, CLI, receipts, and tests cannot honestly fit. The implementation SOW must therefore include one of:

- a measured simplification/refactor that creates sufficient headroom without compressing readability; or
- an explicit Principal budget ruling tied to a concrete implementation estimate and the educational value bought by each added line.

This brief authorizes neither. Hiding the feature inside unrelated modules to evade the meter would defeat the textbook's module-budget purpose.

## 3. What transfers from Zero Employee—and what does not

Zero Employee Principal and Sparring converged on nine load-bearing holdings in org issue #222:

- three clocks;
- an external supervisor;
- typed probe/receipt;
- busy-safe queued/coalesced wakes;
- response-or-recorded-failure;
- dry-run first;
- silent health and coalesced incidents;
- no authority through heartbeat;
- deterministic/model-free evaluation, with any prose helper unable to decide state.

All nine principles transfer.

The runtime shape does **not** transfer unchanged:

| Zero Employee | Sovereign Agent |
| --- | --- |
| Seats are long-lived accountable human/agent sessions. | Actors are governed identities; provider invocations are normally short-lived subprocesses created per assignment. |
| GitHub issues are the bootstrap mailbox. | SQLite is canonical operational state; no GitHub dependency belongs in the learner core. |
| A user-level LaunchAgent is the immediate transition host. | The textbook must remain local, cross-platform, and Colab-friendly. A deterministic `--once` mechanism is core; OS service installation is optional hosting. |
| Seat occupancy, vacancy, availability, and re-seating are central. | Actor configuration, runtime instance, execution attempt, and assignment state are central. Actor `status="active"` is configuration, not proof a resident process exists. |
| Long-lived sessions can author accountable StatusReceipts while idle or working. | A provider process may emit only a terminal report today. Host-observed liveness and durable execution progress must be distinguished honestly. |

Copying the seat watchdog literally would invent resident actors Sovereign Agent does not have. The educational adaptation should monitor two concrete subjects:

1. **Organization runtime instance** — the host process running watchdog/supervisor/pulse operations.
2. **Execution attempt** — the fenced provider invocation already represented by `execution_attempts`.

An idle configured actor with no current execution attempt is not “dead.” It is simply not running. That distinction must be a test.

## 4. The learner ladder: build, break, repair

The heartbeat companion should be an executable lab with five versions. Every version leaves the previous failure visible rather than presenting the final design as magic.

### Version 0 — one mutable `last_seen` timestamp

Students create:

```text
actor_health(actor_id PRIMARY KEY, last_seen_at)
```

and update it from two simulated processes.

Break it:

- process A pauses;
- its lease expires and process B takes over;
- process A resumes and writes a newer timestamp;
- the board calls A/B “healthy” without knowing which process owns authority.

Lesson: freshness without identity is a lie. A mutable timestamp also destroys history.

### Version 1 — append-only, fenced liveness observations

Add immutable observations bound to:

```text
subject_kind
subject_id
process_identity
fencing_token
observed_at_by_host
```

Accept an observation only if its process identity and token match the current runtime/attempt fence. Preserve a late stale observation as rejected evidence; it cannot change the current projection.

Break it:

- emit `PONG` forever while the assignment produces no evidence;
- show the system calling the run healthy if it has only one clock.

Lesson: liveness is not progress.

### Version 2 — three clocks and typed receipts

Introduce three derived conditions:

| Clock | Advances on | Does not advance on |
| --- | --- | --- |
| Runtime liveness | accepted host observation from the current fenced runtime/attempt | prose, old-token messages, progress evidence from a dead runtime |
| Accountable contact | accepted `StatusReceipt` answering a current probe | bare PONG, provider process existence |
| Material progress | durable evidence/event/receipt linked to the assignment | PONG, `NO_MATERIAL_CHANGE`, a promised next update |

The receipt is typed, not free prose:

```yaml
receipt_id: hbr_...
probe_id: hbp_...
subject_kind: runtime|execution_attempt
subject_id: ...
process_identity: proc_...
fencing_token: 42
state: PONG|NO_MATERIAL_CHANGE|PROGRESS|BLOCKED
evidence_refs: []
blocker: null
blocker_owner: null
next_update_due_at: null
accepted_at: <host time>
```

Rules:

- `PONG` advances liveness only.
- `NO_MATERIAL_CHANGE` advances contact only and requires a reason plus next wake/update when appropriate.
- `PROGRESS` advances progress only when every cited evidence reference exists and belongs to the monitored assignment/outcome.
- `BLOCKED` requires blocker, owner or external dependency, evidence, and next wake condition. Missing fields refuse.
- sender time is advisory; host-accepted time drives clocks.

Break it:

- forge a progress receipt citing nonexistent evidence;
- reply from an old token after takeover;
- send `BLOCKED` with no owner/next wake;
- prove all refuse without erasing the submitted bytes.

Lesson: a report is a proposal until the host validates its bindings.

### Version 3 — move the clock outside the process

Implement a deterministic `watchdog --once` evaluator:

1. read current runtime and execution-attempt fences;
2. read accepted observations and receipts;
3. compute due probes and three clock ages;
4. defer while an explicitly observed in-flight provider/tool operation is inside policy;
5. coalesce multiple due causes into one probe occurrence;
6. record response, delivery failure, `AT_RISK`, `STALLED`, or `UNRESPONSIVE` transition;
7. emit nothing on a healthy unchanged pass.

Break it:

- kill the watched process before it can report death;
- run two watchdogs concurrently;
- crash after probe creation but before delivery;
- restart after five missed ticks;
- prove the external evaluator records one canonical probe/incident and never guesses success.

Lesson: the watched thing cannot be the only judge of whether it is alive.

### Version 4 — observation and authority stay separate

Add an explicit, separately named renewal operation for the current attempt, if the implementation SOW decides long-running invocations require it:

```text
observe_attempt_liveness(...) -> HeartbeatObservation
renew_execution_attempt(...)  -> LeaseRenewalReceipt
```

The first can never call the second implicitly. Renewal rechecks the current attempt and actor-lease tokens inside one transaction. A stale observation may be stored, but renewal refuses.

Break it:

- mutate the implementation so every PONG extends expiry;
- show a stale process keeping authority alive;
- restore separation and make the mutation test fail.

Lesson: evidence about authority is not authority.

### Version 5 — honest presence, optional hosting

Render a small diagnostic projection:

```text
CONFIGURED_IDLE
RUNNING_ACTIVE
RUNNING_QUIET
RUNNING_AT_RISK
RUNNING_STALLED
RUNNING_UNRESPONSIVE
UNKNOWN
```

These are execution/runtime states, not Zero Employee seat occupancy states. `CONFIGURED_IDLE` is the normal state of an actor with no attempt. `UNKNOWN` is visible and fail-closed. The projection carries cutoff and evidence references and grants nothing.

Then demonstrate hosting:

- manual `watchdog --once` — deterministic mechanism exists;
- foreground loop — scheduling while a terminal remains open;
- optional `service install|status|uninstall` on supported laptops — unattended hosting;
- Colab/manual environment — no false daemon claim; the learner or notebook scheduler invokes ticks.

Lesson: mechanism, schedule, and service hosting are three different claims.

## 5. Production architecture recommendation

Names are proposed for a SOW to challenge, not pre-authorized API.

### 5.1 New module boundary

Prefer one clear `heartbeat.py` domain module initially, with pure operations for:

- accepting fenced observations;
- issuing/coalescing probes;
- accepting typed receipts;
- deriving three-clock status;
- generating an immutable report.

Keep scheduling/looping at the CLI/service boundary. Do not add heartbeat as a fourth `supervisor.tick()` action: Unit 8's accepted “Nothing else” and “never reads Pulse” boundaries should stay true. A future foreground service may compose:

```text
supervisor tick receipt
heartbeat/watchdog tick receipt
pulse tick receipt
```

as three calls and three receipts, exactly as the Unit 9 ruling permits composition without collapsing mechanisms.

### 5.2 Persistence

The implementation SOW should test whether these normalized tables are the smallest honest shape:

- `runtime_instances` — one launched host incarnation, never a PID-only identity;
- `heartbeat_observations` — append-only fenced liveness facts;
- `status_probes` — canonical occurrence, due causes, delivery state, due time;
- `status_receipts` — append-only typed replies;
- `watchdog_transitions` — append-only classifications/incidents.

Use SQLite uniqueness/CAS, not read-then-write:

- unique probe occurrence/coalesce key;
- unique accepted receipt per probe and current fence;
- stale fence cannot update the current projection;
- replay of same ID and same canonical bytes is idempotent;
- same ID with changed bytes refuses;
- source rows are append-only; Markdown/status output is derived.

### 5.3 No model on the healthy path

Classification is ordinary Python over typed rows. The implementation must make zero provider calls to:

- compare timestamps;
- decide a probe is due;
- classify liveness/contact/progress;
- coalesce duplicate ticks;
- decide `UNKNOWN`;
- render status.

Sovereign Agent does not need Zero Employee's Ollama prose parser for the core lesson. If a later exercise lets a model draft a human explanation, the typed record must already exist and deterministic validation must remain the decision boundary.

### 5.4 Initial policy defaults

Do not copy Zero Employee's 60/90/120-minute seat policy into a fast learner lab. Make thresholds injected policy and use two profiles:

| Profile | Sweep | Probe | AT_RISK | STALLED | Receipt due |
| --- | ---: | ---: | ---: | ---: | ---: |
| deterministic lab | virtual clock | +30s | +60s | +90s | +15s after idle-safe delivery |
| local runtime default | measured by implementation SOW | measured | measured | measured | measured |

Tests use a fake clock and never sleep. The production default must be justified against actual provider timeout/attempt TTL behavior before it is set. No number in this brief is a release authorization.

## 6. Curriculum placement

### 6.1 Immediate PR #58 correction

Correct Chapter 7's heartbeat claim now. Do not imply Pulse supplies liveness.

Add an active-recall question:

> A `pulse.work_created` event exists. Which of runtime liveness, accountable contact, and material progress does it prove about the worker assigned afterward?

Expected answer: none by itself; it proves the origin of work creation.

### 6.2 Companion lab before Pulse

Place the versioned heartbeat lab with Chapter 6's recovery material, because the learner has just seen:

- actor/process identity;
- leases and fencing;
- hard-kill recovery by an external supervisor;
- why the dead process cannot write its own failure.

That is the exact prerequisite chain. Suggested path:

```text
book/ch06_the_organization_recovers/heartbeat_lab/
  README.md
  v0_mutable_timestamp.py
  v1_fenced_liveness.py
  v2_three_clocks.py
  v3_external_watchdog.py
  v4_authority_separation.py
  check.py
  solution.py
```

This avoids renumbering all 13 chapters during the active Raschka-depth PR while still treating heartbeat as core substance. A later edition may promote it to its own chapter between Recovery and Pulse through a separate curriculum ruling.

The lab must import the production heartbeat module at the final version. Earlier broken versions are intentionally learner-owned toy code and must be labeled as such. They may not be cited as production behavior.

### 6.3 What students should be able to explain

After the lab, a student should answer, from a runnable ledger:

1. Why can a dead process never be the only source of its own death record?
2. Why does PONG prove liveness but not progress?
3. Why does `NO_MATERIAL_CHANGE` count as contact without resetting progress?
4. Why must a heartbeat carry process identity and fencing token?
5. Why can a stale heartbeat be preserved as evidence but not change current state?
6. Why must heartbeat observation and lease renewal be different operations?
7. Why is a configured idle actor not unresponsive?
8. Why does `watchdog --once` prove a mechanism but not unattended hosting?
9. Why should a healthy day consume zero model tokens and emit no notifications?
10. Why is a projection navigation rather than authority?

## 7. Acceptance and mutation floor

The implementation SOW should adapt the Zero Employee probes to Sovereign Agent rather than copy all fifty. This is the minimum product-and-curriculum set:

1. Configured actor with no assignment -> `CONFIGURED_IDLE`, not dead or unresponsive.
2. Current attempt emits PONG for 120 virtual minutes with no evidence -> liveness healthy, progress STALLED.
3. Valid `NO_MATERIAL_CHANGE` -> contact advances, progress does not.
4. Durable assignment-bound evidence -> progress advances, liveness does not.
5. Old process identity or token after takeover -> observation retained/rejected; current projection unchanged.
6. Response after UNRESPONSIVE from the old fence -> cannot reactivate or renew.
7. Missing/nonexistent/cross-assignment evidence in `PROGRESS` -> refuse.
8. `BLOCKED` without blocker, owner/dependency, evidence, or next wake -> refuse.
9. Declared bounded provider operation at probe time -> one deferred/coalesced probe, no interruption.
10. Five missed ticks -> one occurrence, not five.
11. Crash after probe creation before delivery -> replay same probe ID.
12. Two watchdog processes race -> one canonical transition/incident.
13. Watchdog dies -> watched process cannot self-certify healthy; status becomes Unknown at cutoff.
14. Healthy virtual day -> zero provider/model calls, zero notifications, bounded row growth.
15. Heartbeat attempts to accept an outcome, approve an effect, create Pulse work, renew a lease implicitly, or alter a fence -> zero authority effect.
16. Explicit renewal with current tokens -> succeeds and receipts; stale token -> refuses.
17. Supervisor recovery and late worker terminal write still preserve Unit 8's existing one-winner behavior.
18. Pulse tests prove supervisor/heartbeat mechanisms create no business work and Pulse remains separately attributed.
19. Migration from a populated migration-16 database preserves every row and rolls back wholly on injected failure.
20. Every lab version runs under a fake clock twice from a fresh root with byte-matched expected observations.
21. Mutating PONG to reset progress makes the test fail.
22. Mutating observation acceptance to ignore the fence makes the test fail.
23. Mutating heartbeat acceptance to renew authority makes the test fail.
24. Removing `UNKNOWN`/corrupt-state handling makes the test fail closed rather than green.

At least one test must use two real processes and a real SQLite database. A pure mock of process identity cannot prove the stale-resume lesson.

## 8. Sequencing proposal

### Packet H0 — terminology correction and scope ruling

- Correct PR #58's Pulse/heartbeat sentence and add the recall question.
- Rule that heartbeat is a separate mechanism from supervisor and Pulse.
- Rule the source-budget treatment before implementation.
- Decide whether attempt renewal belongs in the same implementation packet or a separately reviewed follow-up.

### Packet H1 — persistence and pure evaluator

- migration and typed records;
- fenced observations;
- probes/receipts;
- three-clock derivation;
- deterministic `--once` report;
- acceptance probes 1–8, 10–15, 19, 21–24.

No OS service, no provider protocol expansion, no automatic effects.

### Packet H2 — execution integration

- bind current execution attempts to liveness observations;
- busy-safe policy based on real current attempts;
- explicit lease-renewal receipt if separately ruled;
- real two-process and recovery races;
- acceptance probes 9, 16–18.

### Packet H3 — executable companion lab

- versions 0–4, check, solution, expected output;
- final version imports H1/H2 production code;
- curriculum/depth/snippet gates updated without creating a new false-green denominator;
- acceptance probe 20.

### Packet H4 — optional hosting

- foreground recurring runner first;
- optional `service install|status|uninstall` only if separately ruled and proven on supported platforms;
- Colab/manual mode stays honest and supported;
- service presence, loaded state, running state, last successful sweep, and next tick remain separate fields.

H4 is not required to claim that the heartbeat mechanism exists. It is required to claim unattended local operation.

## 9. Explicit non-goals

- No GitHub issue mailbox or org-seat registry inside Sovereign Agent.
- No Zero Employee Console or fleet presence schema.
- No auto-reseat, auto-merge, auto-approval, worktree cleanup, or scope change.
- No heartbeat-driven business SOW creation; that is Pulse and remains separately gated.
- No model call to classify timestamps or decide health.
- No claim that a PONG proves useful work.
- No claim that an expired attempt proves a worker died.
- No hidden daemon claim on Colab or unsupported operating systems.
- No silent source-budget increase.
- No implementation work folded into the active PR #58 curriculum-deepening diff beyond the narrow terminology correction and recall question.

## 10. Decisions requested from Sovereign Agent Sparring and Master

**Sparring:** adversarially review these proposed holdings:

- SA-HB1: Heartbeat is separate from Pulse and from `Supervisor.tick()`.
- SA-HB2: runtime liveness, accountable contact, and material progress are non-collapsible.
- SA-HB3: configured actor, runtime instance, and execution attempt are distinct subjects.
- SA-HB4: observations are fenced, append-only, and never grant/renew authority.
- SA-HB5: watchdog evaluation is external, deterministic, modelless, silent when healthy, and coalescing.
- SA-HB6: the five-version companion lab is the teaching form; the final version uses production code.
- SA-HB7: mechanism, scheduling, and service hosting are three separately evidenced claims.
- SA-HB8: PR #58 must correct the present Pulse-as-heartbeat overclaim before acceptance.

Attack especially: whether separate receipt/contact is meaningful with today's terminal-only provider protocol; whether H1 can remain useful before H2; whether explicit attempt renewal belongs in heartbeat scope; whether `RUNNING_QUIET` can be distinguished without trusting provider prose; and whether the companion lab should become a full fourteenth chapter in a later edition.

**Master:** after Sparring review and Principal disposition, file an implementation SOW rather than code. The SOW must include a concrete source-budget plan, exact paths, migration shape, command/API names, packet boundaries H1–H4, and the 24-probe floor. Do not extend `supervisor.tick()`, change Pulse, or add a daemon before those decisions land.

## 11. Definition of success

The feature is successful when a learner can run two processes against one SQLite organization, watch a stale process emit a superficially fresh heartbeat, see the host refuse it because its fence is old, and then explain—using three separately advancing clocks—why a living process may still be stalled and why none of those facts grants authority.

That is both a core Sovereign Agent capability and the lesson the production estate has already paid to learn.
