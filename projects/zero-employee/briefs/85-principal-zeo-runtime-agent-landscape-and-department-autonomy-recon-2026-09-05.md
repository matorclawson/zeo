---
genre: principal-recon-amendment
project: zero-employee
scope: "zeo-runtime:department-autonomy+scheduler+reconciliation+isolation+context+memory"
created: 2026-09-05
updated: 2026-09-05
status: SPARRING_REVIEW_REQUESTED
authority: "Operator request to independently inspect Hermes Agent, OpenClaw, NemoClaw, and NanoClaw against hard bytes and recommend what zeo-runtime should adopt so Lucy and David can delegate whole company functions while spending no more than four hours per week managing ZEO. This brief authorizes no implementation, dependency installation, credential enrollment, sandbox deployment, or production fleet change."
correlation_id: corr_zeo_runtime_agent_landscape_20260905
org_ground: ba7cad05689f349b529aecb6b19d200537c69e63
work_ground: ad546123f05d4ece9d7f54e2a7aa07c2e8fc3496
source_recon_integrated_head: fe072892adfdb21dd35c85cef5ad838dffb2dbcb
---

# Principal recon — agent landscape and department autonomy for zeo-runtime

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `SPARRING_REVIEW_REQUESTED`

## 1. Outcome

ZEO Runtime should adopt mechanisms from all four projects, but not their product shape
and not their code wholesale.

The immediate conclusion is sharper than the Sovereign Agent curriculum brief:

> ZEO already has a managed actor lifecycle. Its next autonomy frontier is a durable,
> outcome-bearing operating loop that can keep a department moving, safely schedule work,
> survive restarts and actor rotation, and spend a finite weekly Operator-attention budget.

The recommended adoption order is:

1. **Host and process incarnation fencing plus a keyed reconciliation queue** from the
   NanoClaw pattern. The current lifecycle fences binding, endpoint generation and provider
   session, but it does not yet bind callbacks to one daemon/process incarnation.
2. **A durable `OutcomeLoop` scheduler**, borrowing OpenClaw's separation of automations
   from heartbeat, its persistent run history, condition-state semantics, bounded failure
   policy and event-plus-resync recovery. This becomes Unit 5's scheduler; it does not mint
   a rival heartbeat or supervision loop.
3. **Four-plane execution isolation**—filesystem/process, network, credential custody and
   tool/effect authorization—using NemoClaw and OpenClaw as constraint sources. ZEO must
   preserve its existing rule that a sandbox never grants organizational authority.
4. **Source-preserving context compaction**, taking Hermes's raw-versus-derived distinction,
   protected source turns, resumable cursor and failure-safe admission. A generated summary
   is a cache, never the handover or authority record.
5. **Progressive tool discovery separated from capability authorization**, taking
   NemoClaw's explicit distinction and bounded catalog sizes while retaining ZEO's Unit 7
   capability leases.
6. **Hybrid, provenance-bearing memory retrieval**, taking OpenClaw's lexical plus semantic
   candidate generation, recency and diversity ideas, but applying organization/project
   access scope before ranking.
7. **A department-autonomy acceptance fixture**, which none of the four projects supplies:
   recurrent business obligations, desired outcomes, exception budgets and value evidence
   must converge into no more than 240 minutes of Operator attention per rolling seven days.

Items 1 and 2 are the next production control-plane work. Items 3–6 deepen the adopted
Units 5–7 rather than creating a new platform. Item 7 is the product verdict that prevents
technical autonomy from being mistaken for a delegated company function.

## 2. Hard-byte method and correction to the inherited report

The supplied Sovereign Agent summary named PR 463 at
`c36219e1f972704f39f8f869edccc29342472125`. The provider now records that PR as merged at
`fe072892adfdb21dd35c85cef5ad838dffb2dbcb`. A path-scoped diff between those heads for the
recon brief is empty, and the latter head is an ancestor of org `origin/main`. The content
survived; the delivery-state description moved. This brief cites the integrated head.

I independently inspected the four clean, detached source snapshots used by that recon,
verified each `HEAD`, ran `git fsck --no-dangling --no-progress`, and read implementation,
tests and documentation at those exact commits. I did not infer behavior from project
homepages or the predecessor summary.

| Project | Exact inspected head | Primary hard-byte areas |
|---|---|---|
| Hermes Agent | [`79445a496c86a19332ad786494b8384d2167e2d0`](https://github.com/NousResearch/hermes-agent/commit/79445a496c86a19332ad786494b8384d2167e2d0) | micro-compaction, session persistence, cron contract |
| OpenClaw | [`89c1a09d5b2d2f9cfe1be126d809f4ced3025b3f`](https://github.com/openclaw/openclaw/commit/89c1a09d5b2d2f9cfe1be126d809f4ced3025b3f) | automations, task recovery, sandbox policy, gateway envelopes, memory search |
| NemoClaw | [`fa08360a2a873d3e3a797c67277fde6e93887513`](https://github.com/NVIDIA/NemoClaw/commit/fa08360a2a873d3e3a797c67277fde6e93887513) | blueprint lifecycle, host custody, isolation controls, tool disclosure |
| NanoClaw | [`b76fcb3db0236b36a4d50bed02e89eff472d0e67`](https://github.com/nanocoai/nanoclaw/commit/b76fcb3db0236b36a4d50bed02e89eff472d0e67) | host leases, session incarnation, delivery attempts, reconcile queue |
| zeo-runtime | [`ad546123f05d4ece9d7f54e2a7aa07c2e8fc3496`](https://github.com/rodriveracom/zero-employee/commit/ad546123f05d4ece9d7f54e2a7aa07c2e8fc3496) | managed lifecycle, supervision, rotation, APP-V0 |

The four repositories are moving targets. “Adopt” below means adopt the stated invariant
after independent review, not track an upstream default branch or import an implementation.

## 3. What zeo-runtime already has

The runtime baseline is no longer the empty design described by older planning packets.
At the inspected work head:

- `ActorEndpoint` distinguishes organization, project, seat, binding, lease epoch, provider
  session, controller and endpoint generation
  ([`types.go` lines 62–87](https://github.com/rodriveracom/zero-employee/blob/ad546123f05d4ece9d7f54e2a7aa07c2e8fc3496/internal/lifecycle/types.go#L62-L87)).
- Every lifecycle command is fenced to that exact endpoint identity and carries deadlines,
  bounded follow-ups and an idempotency key
  ([`types.go` lines 179–226](https://github.com/rodriveracom/zero-employee/blob/ad546123f05d4ece9d7f54e2a7aa07c2e8fc3496/internal/lifecycle/types.go#L179-L226)).
- The runtime has immutable rotation and supervision records, exact-session injection,
  context observation, actor-authored handover verification, provisional successor boot,
  atomic occupancy cutover and owned-process termination.
- Standing supervision already asks an exact Principal for a fixed five-section status,
  injects it only into named peers, observes context and refuses to invent a successor
  ([`supervision.go` lines 246–322](https://github.com/rodriveracom/zero-employee/blob/ad546123f05d4ece9d7f54e2a7aa07c2e8fc3496/internal/lifecycle/supervision.go#L246-L322)).
- The launchd daemon ticks lifecycle, rotation and supervision controllers
  ([`coordinator.go` lines 480–503](https://github.com/rodriveracom/zero-employee/blob/ad546123f05d4ece9d7f54e2a7aa07c2e8fc3496/internal/service/coordinator.go#L480-L503)).
- APP-V0 has exact-head check and merge effects with ambiguous-outcome reconciliation.

The current Go packages `internal/lifecycle`, `internal/service` and `internal/delivery`
pass together at the inspected head. The live tree has no `internal/policy`,
`internal/capabilities`, `internal/workspaces` or `internal/memory` package. The older unit
briefs describe those packages persuasively; file presence does not falsely upgrade them
to implementation.

The distinction matters:

- **Standing supervision** coordinates the currently seated Principal, Master and Sparring.
- **Heartbeat** proves liveness at a time.
- **Rotation** changes the actor endpoint occupying a seat.
- **An outcome loop** decides when a recurring business obligation is eligible for another
  governed occurrence.

They may share one daemon and reconciliation substrate. They are not the same state machine.

## 4. Findings by project

### 4.1 NanoClaw — adopt incarnation fencing and keyed reconciliation first

NanoClaw gives the closest analogue to the lifecycle gap in ZEO. Its durable schema
separates host-process leases, per-session incarnation claims, delivery attempts and wake
signals
([migration lines 13–69](https://github.com/nanocoai/nanoclaw/blob/b76fcb3db0236b36a4d50bed02e89eff472d0e67/src/db/migrations/024-host-coordination.ts#L13-L69)).
Claim is compare-and-set on the prior incarnation, and release requires the same holder and
incarnation
([coordination lines 136–196](https://github.com/nanocoai/nanoclaw/blob/b76fcb3db0236b36a4d50bed02e89eff472d0e67/src/db/coordination.ts#L136-L196)).

The important behavior occurs at completion: a callback from a superseded incarnation
cannot write status, release the new claim or run exit callbacks. If the fence store cannot
be read, finalization defers instead of proceeding unfenced
([runner lines 501–545](https://github.com/nanocoai/nanoclaw/blob/b76fcb3db0236b36a4d50bed02e89eff472d0e67/src/container-runner.ts#L501-L545)).

Its queue adds a second transferable pattern: keys coalesce while waiting, a change during
execution marks the key dirty for one more pass, failures back off per key, other keys keep
moving, and a periodic resync remains the floor
([`reconcile-queue.ts` lines 1–21](https://github.com/nanocoai/nanoclaw/blob/b76fcb3db0236b36a4d50bed02e89eff472d0e67/src/reconcile-queue.ts#L1-L21),
[`reconcile-queue.ts` lines 70–155](https://github.com/nanocoai/nanoclaw/blob/b76fcb3db0236b36a4d50bed02e89eff472d0e67/src/reconcile-queue.ts#L70-L155)).

**ZEO delta:** `ControllerID`, endpoint `Generation` and ownership expiry identify a
registered endpoint, but the launched Go daemon and child process have no separately
persisted incarnation. Restore reconstructs process state from endpoint and command history;
a callback already holding an old in-memory endpoint can still match the unchanged endpoint
generation after a daemon restart. ZEO needs a host-controller incarnation and a process-run
incarnation captured by every provider callback, injection observation, context observation
and termination receipt.

**Adopt:** the invariant and race probes. **Do not copy:** NanoClaw's tables, TypeScript or
container-centric identity model. ZEO's append-only file journal remains authority; a
projection may provide indexed claims only if it is rebuildable.

### 4.2 OpenClaw — adopt durable automation semantics, not its gateway product

OpenClaw explicitly separates automation from heartbeat. Job definitions, runtime state and
run history persist across restart; every run becomes a background task; one-shots are not
deleted merely because delivery was requested
([automation guide lines 43–68](https://github.com/openclaw/openclaw/blob/89c1a09d5b2d2f9cfe1be126d809f4ced3025b3f/docs/automation/cron-jobs.md#L43-L68)).
Its current schedule vocabulary covers time, interval, calendar and event sources, while its
heartbeat migration leaves heartbeat as monitor prose rather than a hidden scheduler
([lines 72–98](https://github.com/openclaw/openclaw/blob/89c1a09d5b2d2f9cfe1be126d809f4ced3025b3f/docs/automation/cron-jobs.md#L72-L98)).

The strongest condition-trigger rule is transactional: `fire: false` may persist observation
state without manufacturing a run; if a fired payload fails, proposed state does not commit,
so the prior observation remains retryable. Evaluation has explicit time, call-count and
state-size bounds
([lines 141–168](https://github.com/openclaw/openclaw/blob/89c1a09d5b2d2f9cfe1be126d809f4ced3025b3f/docs/automation/cron-jobs.md#L141-L168)).

**ZEO delta:** the supervision policy is one fixed periodic coordination loop. It has no
one-shot/calendar/event schedule, business observation state, occurrence history,
misfire/catch-up policy, concurrency policy, failure breaker or link to mandate/allowance/
value evidence. Extending `SupervisionPolicy` until it does all of this would turn seat
coordination into a generic scheduler and recreate the rival-mechanism failure.

**Adopt:** persistent job and run identity, transactional condition state, per-occurrence
idempotency, explicit overlap/misfire/catch-up policy, failure auto-disable, task reconciliation
and event-plus-resync. **Do not copy:** the single personal-assistant gateway, channel breadth,
unattended script execution under an agent's full tool policy, or prompt text as job authority.

### 4.3 NemoClaw and OpenClaw — adopt four independent isolation planes

NemoClaw separates host orchestration, agent integration and a digest-verified blueprint.
Credentials remain outside the sandbox, lifecycle progress is resumable, and only
manifest-declared state is restored
([how-it-works lines 72–116](https://github.com/NVIDIA/NemoClaw/blob/fa08360a2a873d3e3a797c67277fde6e93887513/docs/about/how-it-works.mdx#L72-L116)).
Onboarding uses a read-only host probe, then revalidates live facts and the blueprint digest
before managed effects
([lines 180–194](https://github.com/NVIDIA/NemoClaw/blob/fa08360a2a873d3e3a797c67277fde6e93887513/docs/about/how-it-works.mdx#L180-L194)).
Its own support matrix is honest that some capability drops remain best-effort unless a
fail-closed option is enabled; a named control is not proof the host enforced it
([platform support lines 133–148](https://github.com/NVIDIA/NemoClaw/blob/fa08360a2a873d3e3a797c67277fde6e93887513/docs/reference/platform-support.mdx#L133-L148)).

OpenClaw independently distinguishes sandbox location, tool allow/deny policy and elevated
escape. The effective policy must be rendered, because a permitted shell can still have broad
side effects and a bind mount can pierce an otherwise plausible sandbox
([sandbox/policy guide](https://github.com/openclaw/openclaw/blob/89c1a09d5b2d2f9cfe1be126d809f4ced3025b3f/docs/gateway/sandbox-vs-tool-policy-vs-elevated.md)).

**ZEO delta:** managed actor processes have an explicit working directory and process group,
and APP-V0 has a narrow credential path, but the general Unit 7 broker and workspace lease do
not exist. A `bypassPermissions` provider can still execute according to ambient filesystem,
network and environment boundaries. Prompt restrictions and organizational receipt admission
cannot contain raw side effects already made by a child process.

**Adopt:** four separately reported planes:

1. filesystem and process containment;
2. network egress policy;
3. host-held credential custody and one-use delivery; and
4. ZEO capability/effect authorization.

Each plane reports `ENFORCED`, `DEGRADED`, `UNSUPPORTED` or `UNKNOWN` with behavioral proof.
No green plane substitutes for another. On macOS, do not pretend Linux Landlock/seccomp
exists. Use a risk-selected substrate: owned worktree/process group for trusted code, App
Sandbox/XPC for the product boundary, and a dedicated VM/container for hostile or public-fork
execution. Never schedule ZEO work inside the existing Coolify production container context.

### 4.4 Hermes Agent — adopt source-preserving compaction as a cache

Hermes's micro-compactor is deliberately off by default because rewriting prompt prefixes
breaks provider prompt caching
([`micro_compaction.py` lines 1–5](https://github.com/NousResearch/hermes-agent/blob/79445a496c86a19332ad786494b8384d2167e2d0/agent/micro_compaction.py#L1-L5)).
It keeps user messages verbatim, protects head and recent tail, compacts completed
assistant/tool exchanges, and recovers its rolling cursor from a durable marker
([lines 39–90](https://github.com/NousResearch/hermes-agent/blob/79445a496c86a19332ad786494b8384d2167e2d0/agent/micro_compaction.py#L39-L90)).
A partial, empty or failed summary is not admitted; repeated failure advances the compaction
cursor while leaving the original exchange available to another compactor
([lines 134–156](https://github.com/NousResearch/hermes-agent/blob/79445a496c86a19332ad786494b8384d2167e2d0/agent/micro_compaction.py#L134-L156),
[lines 265–280](https://github.com/NousResearch/hermes-agent/blob/79445a496c86a19332ad786494b8384d2167e2d0/agent/micro_compaction.py#L265-L280)).

**ZEO delta:** rotation depends on a committed handover and provider session context, but
there is no runtime-owned transcript ledger or context manifest that can reproduce what was
given to a replacement provider. Provider-native compaction can silently change that context.

**Adopt:** immutable source messages, derived summary objects with covered source range and
digest, protected recent/head material, atomic cursor advancement, failure preservation and
measured token/cache cost. **Do not adopt:** a summary as authority, destructive transcript
replacement, or compaction merely because a threshold was crossed. Context construction must
remain reproducible from source bytes even after the provider session is gone.

### 4.5 NemoClaw — adopt progressive disclosure, keep authorization elsewhere

NemoClaw says the essential sentence directly: progressive tool disclosure changes model
context, not authorization; actual calls still traverse normal execution, policy, approval
and hooks
([tool disclosure lines 12–27](https://github.com/NVIDIA/NemoClaw/blob/fa08360a2a873d3e3a797c67277fde6e93887513/docs/configure-agents/progressive-tool-disclosure.mdx#L12-L27)).
It also bounds result counts, description size, tool name size, schema size and retained
discoveries
([lines 57–72](https://github.com/NVIDIA/NemoClaw/blob/fa08360a2a873d3e3a797c67277fde6e93887513/docs/configure-agents/progressive-tool-disclosure.mdx#L57-L72)).

**ZEO delta:** endpoint capabilities describe provider control features, not business tools.
Unit 7's `CapabilityDefinition`/`CapabilityLease` remains unimplemented. Loading every future
business capability into every turn would waste context and widen prompt-injection surface.

**Adopt:** a bounded searchable catalog of sanitized descriptors. Discovery returns names,
schemas and provenance only. Invocation still requires an independently valid lease bound to
organization, project, packet/attempt, operation, resource, effect count and expiry. A tool
may be discoverable and categorically unavailable; hiding it is not the security mechanism.

### 4.6 OpenClaw — adopt hybrid retrieval only behind access scope and provenance

OpenClaw's memory design combines lexical and vector candidates, then applies ranking,
recency and MMR-style diversity rather than letting semantic near-duplicates fill the result
window
([memory search guide](https://github.com/openclaw/openclaw/blob/89c1a09d5b2d2f9cfe1be126d809f4ced3025b3f/docs/concepts/memory-search.md)).
The useful idea is not a particular embedding model. It is that retrieval is an explicit
policy with multiple score components and failure behavior.

**ZEO delta:** the authoritative journals and governed corpus are durable, but there is no
runtime memory index. Actors either receive manually selected context or search files/tools
themselves. This does not scale to years of bookkeeping, quotes, supplier history and
department decisions.

**Adopt:** access-scope filtering before candidate generation, lexical plus semantic recall,
recency/importance/diversity reranking, source/digest/time in every result, explicit
contradictions and tombstones, and `DEGRADED_LEXICAL_ONLY` rather than silent fallback.
Retrieved memory is navigation/evidence, never authority. Cross-organization material is not
a candidate, even if it is the closest vector.

## 5. ZEO's missing layer: the delegated department

Hermes, OpenClaw, NemoClaw and NanoClaw improve agent execution. None proves that a small
business owner can delegate bookkeeping, quoting or content operations for a week. ZEO needs
one additional governed object above attempts:

```text
Organization
  └─ DepartmentMandate
       ├─ desired outcomes and must-NOTs
       ├─ recurring obligations and service levels
       ├─ authority and capability envelope
       ├─ resource and Operator-attention allowance
       └─ OutcomeLoop
            └─ Occurrence
                 └─ WorkPacket → Attempt → Effect/Artifact → Review → OutcomeEvidence
```

A **department** is not a seat and does not create a new actor role. It is a portfolio of
mandates, obligations, measures and exception policy. Principal, Master and Sparring remain
the canonical seats governing it.

An **OutcomeLoop** is not “run this prompt every day.” It records:

```yaml
loop_id: loop_<id>
organization_id: org_<id>
department_mandate_id: mandate_<id>
trigger:
  kind: at | interval | calendar | event | condition
  specification: <typed value>
observation_contract: <read-only capability + schema>
condition_state_ref: <immutable state version|null>
occurrence_policy:
  overlap: refuse | coalesce | queue_one
  misfire: skip | bounded_catch_up | require_review
  max_catch_up: <integer>
  timeout: <duration>
  failure_limit: <integer>
allowance_ref: allowance_<id>
attention_policy_ref: attention_<id>
authority_ref: <mandate/ruling receipt>
enabled: true
supersedes: <loop_id|null>
```

Every fire creates one immutable `Occurrence` before model work. The occurrence binds the
trigger observation, condition-state version, schedule decision, idempotency key, allowance
reservation and expected outcome contract. Condition state advances only after the governed
payload reaches its declared terminal boundary. Ambiguous effects reconcile before retry.

“The artifact permanently undergoes improvements” is therefore expressed as a controlled
loop:

```text
observe outcome/value gap
→ decide whether another occurrence is eligible
→ reserve bounded resources
→ execute a new packet
→ independently compare result with prior accepted state
→ accept, reject, hold or request material judgment
→ schedule the next observation
```

The model may propose the next interval within policy bounds. It cannot silently keep itself
alive, expand its allowance, change the success measure or manufacture value evidence.

## 6. The four-hours-per-week contract

The existing Unit 11 brief already states “total Operator attention no more than four
hours/week.” This becomes a measured resource allocation, not an aspiration and not an
automatic business judgment.

Each organization maintains an `OperatorAttentionLedger`:

- rolling seven-day budget: **240 minutes** by default for the Lucy/David fixture;
- every interruption records preparation time, decision time, reason, materiality,
  coalescing key, deadline and whether standing policy should have handled it;
- related questions coalesce into one purpose-bound briefing;
- routine status, retry, technical integration, seat coordination and provider cleanup
  consume **zero requested Operator minutes**;
- exhaustion does not auto-approve, hide or downgrade an unsafe decision—it holds lower
  priority work and presents one explicit budget exception;
- value evidence is separate: fewer interruptions do not prove useful work.

The primary weekly briefing should answer only:

1. What outcomes were achieved?
2. What is moving safely without me?
3. Which material decisions need me, by when, and with what consequence?
4. What failed or became uncertain?
5. How much of the 240-minute budget was used, and why?

Technical seat, SHA, provider and receipt detail remains available through evidence
disclosure in zeo-app. It is not the normal Lucy/David surface.

## 7. Adoption packets and sequence

These are proposed amendments to the existing unit program, not new units and not parallel
authorization for one Master.

| Order | Packet | Existing owner | Deliverable |
|---:|---|---|---|
| 1 | `LCA-I0` host/process incarnation | Unit 6 lifecycle adapter | daemon-instance lease, process-run incarnation, stale callback refusal, restart reconciliation |
| 2 | `LCA-Q0` keyed reconciler | shared service substrate | level-triggered keyed queue, dirty rerun, per-key backoff, periodic resync, bounded concurrency |
| 3 | `DL0` OutcomeLoop kernel | Unit 5 policy/scheduler | at/interval/calendar/condition trigger, occurrence ledger, overlap/misfire/catch-up/failure policy |
| 4 | `DL1` allowance and attention | Unit 5 | occurrence resource reservation, attention coalescing and 240-minute ledger |
| 5 | `CB0` four-plane execution report | Units 6–7 | effective isolation receipt and negative probes for each plane |
| 6 | `CB1` capability catalog and lease | Unit 7 | bounded discovery plus separately enforced invocation/effect lease |
| 7 | `CTX0` source/derived context ledger | Unit 6 | source message records, derived summaries, reproducible context manifest and compaction cursor |
| 8 | `MEM0` scoped hybrid retrieval | Unit 7/9 read model | scoped candidate generation, ranking evidence, provenance and degraded mode |
| 9 | `DEPT0` delegated-function dogfood | Units 3–11 vertical | one real department operates seven days within the attention and integrity contract |

`LCA-I0` and `LCA-Q0` harden the lifecycle vertical already on trunk; they should precede
unattended business scheduling. `DL0` is the next feature that directly changes Lucy and
David's experience. `CB0/CB1` must precede any real unattended external business effect.
`CTX0/MEM0` may not become a reason to delay the first narrow department loop if its context
fits in governed source artifacts.

The first `DEPT0` fixture should be the shared quote desk already selected in the Console
program:

- observe new quote demand and missing inputs;
- prepare a quote from governed prices and customer facts;
- route margin/taste exceptions only;
- render an artifact for Lucy or David;
- send only after the appropriate authority;
- schedule follow-up and reconcile delivery;
- produce the weekly outcome and attention report.

Bookkeeping follows as the first perpetual control loop because it naturally exercises
calendar obligations, missing-document conditions, exception coalescing and period close.
Media/content work is a valuable ZEO dogfood organization, but it must not redefine the
Lucy/David launch acceptance around taste-heavy production.

## 8. Acceptance probes

### `LCA-I0` and `LCA-Q0`

1. Daemon A launches a child, crashes, daemon B adopts/replaces it, then A's delayed callback
   arrives; the callback changes zero canonical rows and triggers no cleanup.
2. The incarnation store is unreadable at completion; finalization defers and no callback,
   release, retry or successor spawn occurs unfenced.
3. Two controllers race the same endpoint generation; one incarnation wins by compare-and-set.
4. A stale process PID is reused by an unrelated process; ownership proof refuses termination.
5. Ten wakeups for one key coalesce; one wakeup during execution causes exactly one dirty rerun.
6. One failing key backs off without blocking other organizations.
7. An event is dropped; periodic resync reconstructs the eligible key.
8. Daemon restart rebuilds queue eligibility from durable state, not a serialized in-memory heap.

### `DL0` and `DL1`

9. Heartbeat is fresh while a daily obligation is overdue; the obligation remains overdue.
10. A status supervision cycle completes and creates no business occurrence.
11. `fire: false` advances observation state and creates no packet or model turn.
12. `fire: true` followed by payload failure does not commit the proposed condition state.
13. Two simultaneous due signals produce one occurrence under `coalesce`.
14. A five-day outage with `max_catch_up: 1` produces at most one catch-up occurrence.
15. Repeated failure disables/holds the loop and creates one coalesced technical attention item.
16. A model proposes an interval outside bounds; runtime clamps or refuses deterministically.
17. An ambiguous customer-message effect blocks retry until provider reconciliation.
18. A loop revision supersedes its predecessor; both cannot fire.
19. The 240-minute budget is exhausted; unsafe work does not auto-approve and routine work
    does not create an attention storm.

### `CB0`, `CB1`, `CTX0` and `MEM0`

20. Filesystem containment passes while egress is open; the aggregate isolation result is not green.
21. A platform reports a named sandbox control but the negative probe succeeds; admission refuses.
22. A discoverable tool has no lease; invocation refuses before credentials or network access.
23. A valid lease is revoked between discovery and invocation; effect changes nothing.
24. A credential canary appears in child environment, prompt, log or receipt; the packet fails.
25. Compaction fails or truncates; source messages and the prior cursor remain intact.
26. A summary contradicts a source decision; retrieval exposes both and authority resolves from source.
27. A provider session disappears; the exact context manifest reconstructs from ZEO records.
28. Semantic near-duplicates crowd a memory window; diversity reranking restores distinct evidence.
29. The closest vector belongs to another organization; it never enters the candidate set.
30. Embeddings are unavailable; the result says `DEGRADED_LEXICAL_ONLY` with unchanged access scope.

### `DEPT0`

31. Seven days pass with zero Operator-carried seat messages, GitHub clicks, retries or cleanup.
32. The department completes at least one real accepted business outcome, not only status receipts.
33. Every irreversible effect has exact authority, intent, provider observation and reconciliation.
34. Every Operator interruption is material, coalesced and timed; the rolling total is at most
    240 minutes.
35. A week with zero interruptions but zero useful outcomes fails.
36. A week with useful outcomes but hidden non-delivery, cross-org memory or unaccounted workspace fails.

Every refusal probe must first demonstrate that the known-bad implementation would fail or
escape. A test that has never gone red has not proved the guard it names.

## 9. Explicit non-adoptions

ZEO should not adopt:

- a provider or model session as the organization, seat or memory authority;
- OpenClaw's broad messaging gateway or full-tool-policy scripts as the ZEO control plane;
- NemoClaw/OpenShell as a runtime dependency or Linux sandbox claims on macOS;
- NanoClaw's implementation language, container topology or mutable projection as canonical truth;
- Hermes summaries as handovers, decisions or evidence without their source range;
- vector similarity as authorization, truth, recency or value;
- “keep working forever” prompts, self-renewed budgets or model-owned scheduling;
- a new Scheduler, Integrator, Department Head or Memory seat;
- cloud fleet orchestration before the local seven-day department fixture passes; or
- a generic workflow builder before quote desk and bookkeeping prove the object model.

## 10. Requested Sparring review

Review this brief at its exact delivered head and attempt to falsify:

1. whether endpoint generation already supplies a sufficient daemon/process-incarnation fence;
2. whether `OutcomeLoop` is a necessary Unit 5 object or duplicates standing supervision;
3. whether condition state must commit after terminal payload admission rather than merely after fire;
4. whether the four isolation planes are exhaustive enough for the first macOS/local fixture;
5. whether context compaction belongs before or after the first department loop;
6. whether access scope must precede memory candidate generation;
7. whether 240 minutes is represented as an honest allowance rather than a fake success metric;
8. whether quote desk is the correct first delegated-function fixture; and
9. whether the packet sequence creates a hidden second executor or bypasses current runtime gates.

Requested verdict per item: `COSIGN`, `AMEND`, `DEFER`, or `REFUSE`, with exact-byte grounds.
Until that verdict is disposed, this is a recon and program amendment—not implementation
authority.

## 11. Sources

All external sources are canonical project repositories pinned above:

- Hermes Agent micro-compaction implementation and guide:
  [`micro_compaction.py`](https://github.com/NousResearch/hermes-agent/blob/79445a496c86a19332ad786494b8384d2167e2d0/agent/micro_compaction.py),
  [`micro-compaction.md`](https://github.com/NousResearch/hermes-agent/blob/79445a496c86a19332ad786494b8384d2167e2d0/docs/micro-compaction.md).
- OpenClaw automations, policy layering, protocol and memory:
  [`cron-jobs.md`](https://github.com/openclaw/openclaw/blob/89c1a09d5b2d2f9cfe1be126d809f4ced3025b3f/docs/automation/cron-jobs.md),
  [`sandbox-vs-tool-policy-vs-elevated.md`](https://github.com/openclaw/openclaw/blob/89c1a09d5b2d2f9cfe1be126d809f4ced3025b3f/docs/gateway/sandbox-vs-tool-policy-vs-elevated.md),
  [`architecture.md`](https://github.com/openclaw/openclaw/blob/89c1a09d5b2d2f9cfe1be126d809f4ced3025b3f/docs/concepts/architecture.md),
  [`memory-search.md`](https://github.com/openclaw/openclaw/blob/89c1a09d5b2d2f9cfe1be126d809f4ced3025b3f/docs/concepts/memory-search.md).
- NemoClaw lifecycle, support boundary and progressive disclosure:
  [`how-it-works.mdx`](https://github.com/NVIDIA/NemoClaw/blob/fa08360a2a873d3e3a797c67277fde6e93887513/docs/about/how-it-works.mdx),
  [`platform-support.mdx`](https://github.com/NVIDIA/NemoClaw/blob/fa08360a2a873d3e3a797c67277fde6e93887513/docs/reference/platform-support.mdx),
  [`progressive-tool-disclosure.mdx`](https://github.com/NVIDIA/NemoClaw/blob/fa08360a2a873d3e3a797c67277fde6e93887513/docs/configure-agents/progressive-tool-disclosure.mdx).
- NanoClaw host/session coordination and reconciliation:
  [`024-host-coordination.ts`](https://github.com/nanocoai/nanoclaw/blob/b76fcb3db0236b36a4d50bed02e89eff472d0e67/src/db/migrations/024-host-coordination.ts),
  [`coordination.ts`](https://github.com/nanocoai/nanoclaw/blob/b76fcb3db0236b36a4d50bed02e89eff472d0e67/src/db/coordination.ts),
  [`container-runner.ts`](https://github.com/nanocoai/nanoclaw/blob/b76fcb3db0236b36a4d50bed02e89eff472d0e67/src/container-runner.ts),
  [`reconcile-queue.ts`](https://github.com/nanocoai/nanoclaw/blob/b76fcb3db0236b36a4d50bed02e89eff472d0e67/src/reconcile-queue.ts).
