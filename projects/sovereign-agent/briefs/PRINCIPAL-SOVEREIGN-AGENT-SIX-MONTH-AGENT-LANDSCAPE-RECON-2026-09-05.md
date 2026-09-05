**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `DONE`

# Principal recon: six months of Hermes Agent, OpenClaw, NemoClaw, and NanoClaw

## Disposition

Sovereign Agent should absorb six ideas from the four projects, but it should
not imitate any of them wholesale. The reference implementation is an
executable textbook, not a personal-assistant gateway or a production sandbox
orchestrator. The useful move is therefore to build small, falsifiable teaching
mechanisms that reveal the same hard engineering constraints.

Priority order:

1. **Isolation is four separate controls:** filesystem/process containment,
   network egress, credential custody, and tool authorization.
2. **Unattended work is a durable state machine:** a scheduler is neither a
   heartbeat nor a signal-driven Pulse.
3. **Context is a governed cache:** compact derived material while preserving
   source messages and a recoverable cursor.
4. **A running session needs an incarnation:** actor identity alone does not
   fence two hosts or a stale completion callback.
5. **Tool discovery is not tool authority:** disclose a bounded catalog, then
   apply policy independently.
6. **Memory retrieval is policy, not just similarity:** combine lexical and
   semantic evidence with provenance, diversity, recency, and access scope.

Items 1–4 are appropriate for the next curriculum edition. Items 5–6 are
valuable successor chapters or companion labs after the first four land.
Gateway breadth, dozens of messaging adapters, managed-cloud deployment, and
provider-specific migration assistants are deliberately deferred.

This brief authorizes no implementation, dependency, release, or reopening of
Unit 12. It is a grounded curriculum and successor-scope recommendation.

## Method and evidence boundary

The observation window is **2026-03-05 through 2026-09-05**. I cloned each
canonical public repository, checked out the current default-branch head, read
the implementation and tests behind relevant documentation, and inspected the
history of the selected files. The comparison is pinned so later upstream
changes cannot silently alter this record.

| Project | Repository | Pinned head | Window note |
| --- | --- | --- | --- |
| Hermes Agent | `NousResearch/hermes-agent` | [`79445a496c86a19332ad786494b8384d2167e2d0`](https://github.com/NousResearch/hermes-agent/commit/79445a496c86a19332ad786494b8384d2167e2d0) | compared after `4c7232941210586cf9ea4e5f473b06ae0901a883` |
| OpenClaw | `openclaw/openclaw` | [`89c1a09d5b2d2f9cfe1be126d809f4ced3025b3f`](https://github.com/openclaw/openclaw/commit/89c1a09d5b2d2f9cfe1be126d809f4ced3025b3f) | compared after `809f9513acf0c4d8670164a1485834f959f484d9` |
| NemoClaw | `NVIDIA/NemoClaw` | [`fa08360a2a873d3e3a797c67277fde6e93887513`](https://github.com/NVIDIA/NemoClaw/commit/fa08360a2a873d3e3a797c67277fde6e93887513) | repository begins 2026-03-14, so its entire history is in-window |
| NanoClaw | `nanocoai/nanoclaw` | [`b76fcb3db0236b36a4d50bed02e89eff472d0e67`](https://github.com/nanocoai/nanoclaw/commit/b76fcb3db0236b36a4d50bed02e89eff472d0e67) | compared after `298c3eade4a8497264844aa29e71bee7dadf3a89` |
| Sovereign Agent baseline | `profrodai/sovereign-agent` | [`6eaf3256f5437c74c20eb018c72f835be993f4ff`](https://github.com/profrodai/sovereign-agent/commit/6eaf3256f5437c74c20eb018c72f835be993f4ff) | current `main` at recon time |

The six-month qualifier is supported by history, not file-presence alone.
Representative implementation commits inside the window are:

| Date | Project | In-window change relevant to this brief |
| --- | --- | --- |
| 2026-07-29 | Hermes Agent | [`cd9d9d03`](https://github.com/NousResearch/hermes-agent/commit/cd9d9d03b31f98a68f2e20a02a65d8ca9e842aae) introduced the micro-compaction guide and mechanism series; [`d19c1828`](https://github.com/NousResearch/hermes-agent/commit/d19c18287935cbb009d44478a54304122f29efaa) made it opt-in after measuring the tradeoff. |
| 2026-07-31 | Hermes Agent | [`b8bfd68a`](https://github.com/NousResearch/hermes-agent/commit/b8bfd68af137db300951fc4db1161846a712114f) repaired role alternation and preserved user turns across compaction. |
| 2026-08-02 | OpenClaw | [`08d0952d`](https://github.com/openclaw/openclaw/commit/08d0952df24a1e1bb715a2727fa0534438cb6f4a) added automatic disabling for repeatedly failing recurring jobs. |
| 2026-08-09 | OpenClaw | [`c37b5386`](https://github.com/openclaw/openclaw/commit/c37b53868d1e0d30b70ecc309ce9c917b70a82ac) enabled MMR diversity in memory retrieval; [`f1c1771a`](https://github.com/openclaw/openclaw/commit/f1c1771a077c4db47b68fe83988d4476ad96ea73) then corrected ranking order before MMR. |
| 2026-08-20 | OpenClaw | [`267ffc47`](https://github.com/openclaw/openclaw/commit/267ffc4754a08181f1a15ff7cfbd0f4d817ca25a) exposed condition-trigger automations; follow-up commits validated and rejected malformed trigger programs. |
| 2026-08-26 | OpenClaw | [`7f7448e9`](https://github.com/openclaw/openclaw/commit/7f7448e96dbbc8b3da02e230f03e88e97070bd37) added identity-conditional forced sandboxing for operator roles. |
| 2026-08-25 | NanoClaw | [`3c2fd4f8`](https://github.com/nanocoai/nanoclaw/commit/3c2fd4f82eb566c50f468799dc5a36d02fc4ce41), [`6b0411c4`](https://github.com/nanocoai/nanoclaw/commit/6b0411c47e7fc98d21ae824541260cb1f0f2aa6c), and [`928ca044`](https://github.com/nanocoai/nanoclaw/commit/928ca04498cf6142a7759bfa794e95ac96279230) added durable host state, session-incarnation fencing, and keyed reconciliation with a resync floor. |
| 2026-08-25–09-03 | NemoClaw | The repository itself began in-window; recent hardening includes external policy authority ([`3cb2ff48`](https://github.com/NVIDIA/NemoClaw/commit/3cb2ff482ef52321479d0508e0e6660e1be9cb9b)), typed readiness observations ([`d5ff0203`](https://github.com/NVIDIA/NemoClaw/commit/d5ff0203c1c806e5d3b0b45c969c275120f1dda6)), and rebuild-recovery authority ([`5e9a0781`](https://github.com/NVIDIA/NemoClaw/commit/5e9a0781cf795be19200565d02a072f48edb7869)). |

“Implemented” below means a code path or executable policy exists at the pinned
head. A documentation-only claim is identified as such. NanoClaw explicitly
labels its architecture document a draft, so its coordination findings are
grounded in `src/`, not accepted from that narrative. No benchmark in this
brief compares product quality, security, or adoption.

## What Sovereign Agent already gets right

The baseline is not empty. It already implements and teaches:

- a SQLite canonical record and one-writer transaction discipline;
- no-self-approval and governed work transitions;
- provider boundaries and capability probing;
- mailbox, actor-lease, and execution-attempt fencing;
- supervisor reconciliation after abandoned work;
- Pulse as signal-driven proactive work;
- an append-only heartbeat that proves liveness at a timestamp and explicitly
  does not prove progress or health;
- path and symlink boundary detection, idempotency, and release proof packs.

The most important honest limitation is already in the source. A clean
`BoundaryReport` means no observed change in its measured scope; it does not
prove containment, and the database and workspace are excluded from that
scope ([`workspace.py` lines 164–177](https://github.com/profrodai/sovereign-agent/blob/6eaf3256f5437c74c20eb018c72f835be993f4ff/src/sovereign_agent/workspace.py#L164-L177)).
The fencing module is equally precise: stale work can still write filesystem
bytes; fencing only prevents those writes from becoming canonical
([`fencing.py` lines 29–36](https://github.com/profrodai/sovereign-agent/blob/6eaf3256f5437c74c20eb018c72f835be993f4ff/src/sovereign_agent/fencing.py#L29-L36)).

That honesty creates the natural next lessons. The project currently has no
general OS sandbox, credential broker, durable scheduler, context compactor,
hybrid memory index, or bounded tool-discovery layer. Pulse also deliberately
does not invent retry policy for terminal assignments
([`pulse.py` lines 219–231](https://github.com/profrodai/sovereign-agent/blob/6eaf3256f5437c74c20eb018c72f835be993f4ff/src/sovereign_agent/pulse.py#L219-L231)).

## Findings by project

### Hermes Agent: context has source bytes and derived bytes

Hermes added rolling micro-compaction in the window. The implementation is
off by default because every rewrite breaks the provider prompt-cache prefix
([`micro_compaction.py` lines 1–5](https://github.com/NousResearch/hermes-agent/blob/79445a496c86a19332ad786494b8384d2167e2d0/agent/micro_compaction.py#L1-L5)).
Its useful design is not “summarize often”; it is the explicit asymmetry:

- user messages are never absorbed, preserving the source request and valid
  role alternation;
- head and recent tail remain verbatim;
- assistant/tool exchanges in the middle are derived material and may be
  folded into a rolling summary;
- a transcript marker recovers the cursor and summary after restart;
- partial, empty, or failed summaries leave the exchange unabsorbed;
- repeated failure advances past a stuck exchange without deleting it, so the
  batch compactor can still handle the original bytes;
- content-free telemetry reports occupancy, latency, and token deltas without
  leaking transcript data.

Those behaviors are visible in the exchange boundary and resume logic
([lines 39–90](https://github.com/NousResearch/hermes-agent/blob/79445a496c86a19332ad786494b8384d2167e2d0/agent/micro_compaction.py#L39-L90)),
failure handling ([lines 134–156](https://github.com/NousResearch/hermes-agent/blob/79445a496c86a19332ad786494b8384d2167e2d0/agent/micro_compaction.py#L134-L156)),
and atomic transcript synchronization ([lines 199–280](https://github.com/NousResearch/hermes-agent/blob/79445a496c86a19332ad786494b8384d2167e2d0/agent/micro_compaction.py#L199-L280)).
The upstream guide also states the prompt-cache tradeoff instead of calling
compaction a free saving ([micro-compaction guide](https://github.com/NousResearch/hermes-agent/blob/79445a496c86a19332ad786494b8384d2167e2d0/docs/micro-compaction.md)).

**Absorb:** source-versus-derived context, resumable cursors, failure-safe
compaction, and measured cost. **Do not absorb:** an LLM compactor as an
unexamined dependency or the assumption that a generated summary is truth.

### OpenClaw: separate control planes and make unattended work observable

OpenClaw’s strongest teaching contribution is the separation of three controls:
where execution runs, which tools exist, and when an explicitly elevated escape
path is allowed. Deny rules dominate allow rules; an allowlist does not inspect
the side effects of a permitted shell; and bind mounts can pierce a sandbox.
Its `sandbox explain` command renders the effective policy rather than asking an
operator to mentally merge configuration layers
([sandbox-policy guide](https://github.com/openclaw/openclaw/blob/89c1a09d5b2d2f9cfe1be126d809f4ced3025b3f/docs/gateway/sandbox-vs-tool-policy-vs-elevated.md)).

The gateway protocol supplies a second useful mechanism: typed request,
response, and event envelopes; idempotency keys on side-effecting calls; signed
device identity; and an explicit refresh requirement after an event gap rather
than pretending events are replayed
([architecture lines 55–113](https://github.com/openclaw/openclaw/blob/89c1a09d5b2d2f9cfe1be126d809f4ced3025b3f/docs/concepts/architecture.md#L55-L113)).

Its automation design goes beyond time-based cron. A condition trigger receives
previous state and returns `{fire, message, state}`. A non-firing evaluation can
persist its state without manufacturing a run; a fired payload that fails does
not commit the returned state, which makes retry meaningful. Scripts are bounded
by time, call count, and state size. Repeated automations are promoted only after
a visible real run, and failures can auto-disable the job
([automation guide](https://github.com/openclaw/openclaw/blob/89c1a09d5b2d2f9cfe1be126d809f4ced3025b3f/docs/automation/cron-jobs.md)).

Finally, memory retrieval combines vector and BM25 candidates, then applies
recency, importance, and MMR-style diversity. It keeps failure semantics and
cross-agent visibility explicit rather than silently changing retrieval modes
([memory-search guide](https://github.com/openclaw/openclaw/blob/89c1a09d5b2d2f9cfe1be126d809f4ced3025b3f/docs/concepts/memory-search.md)).

**Absorb:** explainable effective policy, condition-state scheduling,
idempotent envelopes, event-gap resync, and retrieval provenance. **Defer:** the
single-gateway control plane, messaging-channel breadth, device mesh, and UI.

### NemoClaw: a policy claim needs a behavioral probe

NemoClaw is the strongest source for teaching isolation as an end-to-end
lifecycle. Its blueprint is versioned and digest-managed; host-held credentials
remain outside the sandbox; onboarding begins with a read-only probe; the
digest is verified before effects; and lifecycle progress is recorded so a
failed configure/rebuild can resume
([how-it-works lines 72–116](https://github.com/NVIDIA/NemoClaw/blob/fa08360a2a873d3e3a797c67277fde6e93887513/docs/about/how-it-works.mdx#L72-L116),
[lines 180–244](https://github.com/NVIDIA/NemoClaw/blob/fa08360a2a873d3e3a797c67277fde6e93887513/docs/about/how-it-works.mdx#L180-L244)).

The hardening guide distinguishes image-time and runtime controls: removing
compilers from an image does not impose runtime capabilities; `no-new-privs`,
capability dropping, read-only roots, resource limits, Landlock, and DAC cover
different edges. Crucially, `best_effort` Landlock can silently skip on an
unsupported kernel, so the intended protection needs a live positive and
negative probe
([sandbox-hardening guide](https://github.com/NVIDIA/NemoClaw/blob/fa08360a2a873d3e3a797c67277fde6e93887513/docs/deployment/sandbox-hardening.mdx)).

NemoClaw also implements progressive tool disclosure for multiple agent
runtimes. Its transferable invariant is explicit: discovery reduces prompt
surface; it does not grant authority. Search result counts, state, and result
sizes are bounded, and direct full-catalog mode remains explicit
([progressive-disclosure guide](https://github.com/NVIDIA/NemoClaw/blob/fa08360a2a873d3e3a797c67277fde6e93887513/docs/configure-agents/progressive-tool-disclosure.mdx)).

**Absorb:** digest-before-effect, resumable lifecycle steps, host credential
custody, layered sandbox probes, and discovery-versus-authorization. **Do not
absorb:** NemoClaw as a runtime dependency or its deployment complexity.

### NanoClaw: fence the session incarnation, not just the actor name

NanoClaw’s recent multi-host coordination work is directly adjacent to
Sovereign Agent’s existing actor fencing. Its migration adds three different
records: host-instance leases, session claims with incarnation numbers, and
durable delivery attempts
([migration lines 13–55](https://github.com/nanocoai/nanoclaw/blob/b76fcb3db0236b36a4d50bed02e89eff472d0e67/src/db/migrations/024-host-coordination.ts#L13-L55)).
The claim operation increments the incarnation through compare-and-set, and
release requires both holder and incarnation
([coordination lines 130–194](https://github.com/nanocoai/nanoclaw/blob/b76fcb3db0236b36a4d50bed02e89eff472d0e67/src/db/coordination.ts#L130-L194)).

The container runner claims before spawn and refuses live peer ownership. On
finish it checks the captured incarnation before bookkeeping, callbacks, or
release, so a process that completed after takeover cannot erase or report the
new owner’s state
([runner lines 120–170](https://github.com/nanocoai/nanoclaw/blob/b76fcb3db0236b36a4d50bed02e89eff472d0e67/src/container-runner.ts#L120-L170),
[lines 499–574](https://github.com/nanocoai/nanoclaw/blob/b76fcb3db0236b36a4d50bed02e89eff472d0e67/src/container-runner.ts#L499-L574)).
Its keyed reconciliation queue coalesces duplicate wakeups while retaining a
periodic resync path, a useful answer to event feeds that can drop notifications
([`reconcile-queue.ts`](https://github.com/nanocoai/nanoclaw/blob/b76fcb3db0236b36a4d50bed02e89eff472d0e67/src/reconcile-queue.ts)).

NanoClaw’s two-database IPC is also pedagogically useful: the host writes the
inbound database and the container writes the outbound database, maintaining
one writer per file across the isolation boundary. Because the architecture
document is explicitly a draft, this claim should be taught from code and a
race lab, not from prose alone.

**Absorb:** host identity, session incarnation, stale-callback refusal, durable
delivery attempts, and event-plus-resync reconciliation. **Do not absorb:** the
view that customization should generally require editing core application
code; Sovereign Agent’s stable provider boundary remains preferable.

## Proposed curriculum program

Do not reopen Chapters 0–12 as “unfinished Units.” RULING-418 closed that unit
chain. Treat these as a successor edition whose examples first deepen existing
chapters and then add a bounded Part IV.

| Destination | Mechanism students build | Break-it lab | Production-byte anchor |
| --- | --- | --- | --- |
| Ch03 companion | bounded tool catalog plus a separate authorization policy | discover a denied tool; prove it remains unusable | NemoClaw progressive disclosure; OpenClaw policy layering |
| Ch04 deepening | four-plane isolation matrix and `isolation explain` receipt | permit a harmless write, refuse parent write and unapproved egress; run once where the kernel control is unavailable | NemoClaw hardening; OpenClaw sandbox explanation; SA boundary limitation |
| Ch05–06 deepening | host instance plus session incarnation above existing actor/attempt tokens | process A pauses, B takes over, A returns; A’s callback must change zero canonical rows | NanoClaw session claims and stale-finish check |
| Ch07 deepening | heartbeat, Pulse, interval schedule, and condition watcher as four distinct state machines | show a fresh heartbeat with no work; a non-firing watcher with updated state but no run; failed payload with retryable state | SA heartbeat/Pulse; OpenClaw automation state |
| New Part IV, chapter A | source/derived transcript with protected head/tail, marker, cursor, and atomic resume | crash between summary creation and durable splice; partial summary must preserve original exchange | Hermes micro-compaction |
| New Part IV, chapter B | hybrid retrieval ledger with score components and access scope in every result | semantic near-duplicate crowds out diversity; then MMR fixes it; unauthorized memory never enters candidates | OpenClaw memory search |
| New Part IV, chapter C | typed side-effect envelope with idempotency key and resync cursor | lose an event and replay a request; exactly one effect, explicit refresh | OpenClaw gateway; NanoClaw reconcile queue |

Every mechanism should be small enough to run locally with Python and SQLite.
No new production dependency is implied. For example, the memory lab can use
SQLite FTS5 plus a supplied deterministic vector fixture; the point is ranking
and provenance, not installing an embedding stack. The isolation lab may probe
an optional local container backend, but it must report `UNAVAILABLE` rather
than counterfeit a sandbox on unsupported machines.

## Success criteria for any successor SOW

A successor scope should not be accepted merely because a class or command
exists. It needs the following behavioral evidence:

1. **Isolation:** one allowed positive control and one forbidden negative
   control for every claimed plane; unsupported controls fail closed or report
   a precise non-claim. An `explain` receipt shows the effective merged policy.
2. **Scheduling:** restart preserves definition and trigger state; `fire=false`
   creates no run; a failed fired payload does not advance success state;
   first enablement performs a visible real run; repeated failure has a bounded
   terminal policy.
3. **Compaction:** source user messages, founding instructions, and recent tail
   remain byte-identical; a crash at each write boundary resumes without
   duplication or loss; empty/partial summarizer output cannot replace source.
4. **Incarnation:** two hosts racing for one session yield one holder; takeover
   increments the incarnation; stale completion changes no canonical state;
   delivery attempt count survives process restart.
5. **Tool disclosure:** search omission, result caps, and catalog loading are
   tested independently from allow/deny authorization; discovering a denied
   tool never authorizes it.
6. **Memory:** every result exposes lexical/semantic/rerank components,
   provenance, and visibility scope; provider failure is visible; inaccessible
   rows are filtered before ranking, not after display.

Each chapter needs a naive implementation that genuinely fails, a repair, an
edge-case table, a runnable exercise, byte-matched expected output, and an
answer key. Figures must show a mechanism that can be falsified against the
reference code rather than decorate an anecdote.

## Explicit non-adoptions

- **No full messaging gateway now.** It would dominate the curriculum with
  adapter and authentication breadth before the kernel lessons are complete.
- **No cloud sandbox platform dependency.** Teach the contract and probes with
  an optional backend; retain a laptop/Colab path with honest `UNAVAILABLE`.
- **No “memory equals vector database” lesson.** Retrieval policy, provenance,
  and access filtering are the substance.
- **No self-modifying scheduler without operator-visible promotion.** Creating
  an enabled unattended job is a security-relevant state transition.
- **No claim that sandboxing makes prompts trusted.** It reduces blast radius;
  it does not repair prompt injection or authorize tools.
- **No copied upstream code or prose.** These repositories are comparative
  evidence. Sovereign Agent should implement compact, independently authored
  teaching examples under its own contracts and license.

## Recommended next decision

Charter one successor SOW for the **four-plane isolation chapter deepening and
lab** first. It closes the clearest mismatch between what the current book can
detect and what a student may mistakenly believe it prevents. In parallel only
after that contract is stable, charter the **unattended scheduling state
machine** as the completion of Chapter 7’s heartbeat/Pulse distinction.

Sequence compaction and session-incarnation work next. Hold tool disclosure and
hybrid memory until those four foundations are gate-green. This ordering grows
technical depth without turning Sovereign Agent into a clone of a larger
assistant product.
