---
design: seat-work-ledger-and-controlling
project: zero-employee
genre: design
created: 2026-10-13
updated: 2026-10-13
status: OPEN
---

QUESTION: Which shared runtime authority and read contract can enforce one active SOW per seat across hosts, preserve interrupted work, and support controlling without creating parallel ledgers?

APPROACHES:
- name: One logical Runtime authority, remote CLI clients, local transport outboxes
  evidence: The operator requires one active SOW across seats and hosts. Messenger already distinguishes node-admitted seats; its skill also states that seats sharing an OS user are conventions, not security boundaries. The ZeoWork outage proved that a store on the watched external volume cannot coordinate its own recovery. App explicitly requests a replaceable read projection, not an event writer.
  tradeoff: A single logical writer can serialize transitions and deduplicate retries, but its availability and recovery need explicit ownership. A lost connection must refuse a new active task rather than create an independent local authority. An outbox transports commands; it cannot become a second ledger.
- name: Per-host append-only journals with later event reconciliation
  evidence: RT already retains host-local continuation records and native receipts. Local writes could continue during a network outage without requiring a shared mount.
  tradeoff: Those records do not prove global single-active ownership. A seat running on two hosts could start two tasks before reconciliation. This approach needs a separate consensus/fencing protocol before it can satisfy the requirement; file merging and latest-wallclock-wins cannot do so.

Proposed direction: the first approach. This is a draft for Council, not an admitted backend, CLI, service or deployment. Messenger, Architect product and provider input requests are pending; missing contracts are explicit below.

NOT DECIDING HERE: operator accounts/keys/grants, deployment host/port, an unreviewed transport-authentication scheme, a paid runner, automatic production activation, or any token target. The separate mount-loss and RULING-474 source work remain separate tasks.

## Existing bytes to keep

Go corpus command.go:38-43 in qualified source 6155f54dd802379d18116275f912a05b1b0196eb exposes soll-ist/drift, restaufwand, progress, waste, kosten and priority. analytics.go:393 uses weights 0.30 urgency, 0.30 impact and 0.15 risk over the estimated remaining token denominator; estimates are labelled. analytics.go:473 currently looks for tools/stream-instruments/session-costs.jsonl inside the corpus. This is an existing reader, not evidence of actual cost capture. New operational logs must live in the admitted Runtime data store, not accumulate as working output in the canonical org Git tree; adapt the reader explicitly.

Existing work --json and STATE.md describe records, not a live actor or lifecycle authority. App reports installed help sow advertises authoring only. No admitted start/pause/resume implementation or cost/boot provider contract is claimed. The existing heartbeat, actual progress and wake contracts remain separate: ACTIVE is intent, not proof that an actor is responsive or progressing.

## Identity and authority

A SOW task key is repo/project/stream/n. Its current report_ref may advance to later append-only reports, but filing a new report or a supersedes link does not automatically mark another task done or switch the active task. A mandate is a separate stable cost-object reference, nullable when not yet declared. A worktree key is runtime-issued and names host, OS principal, physical root, repository and branch; a path on ENG-UK is never resolved as a local Mat path.

One Runtime-owned logical authority commits the lifecycle log on internal storage independent of ZeoWork. It serializes commands per seat and enforces at most one ACTIVE task globally, including concurrent clients on different hosts. Registered caller/node/seat authorization must be adopted before build; a body-supplied seat name or message paragraph is not authorization. Same-UID seats retain their operational-trust limitation and gain no private-key or process security boundary from this ledger.

Every command has a saved operation_id and expected seat revision. The authority generates event ids, strictly increasing order, UTC labels and the resulting state. Ack follows durable commit. Same id/same payload returns the original receipt; same id/different payload refuses. A stale revision conflicts. Pause-and-start or pause-and-resume commits as one transition transaction, preserving the single-active invariant even on crash. Readers ignore incomplete frames; a damaged authority log refuses new transitions until scoped recovery, never guesses that no task is active. Choice of journal framing/backend, fencing, custody and recovery remains an implementation decision for the approved note.

The client may keep a bounded internal command outbox for lost acknowledgements. It does not report success or start another active task while commit is uncertain. A network partition or authority outage produces unavailable, not a local second ACTIVE task. A future failover must preserve the writer epoch and fencing; v1 does not claim unproved high availability.

## Lifecycle and interruption contract

Proposed namespace: zeo sow start|pause|resume|done|block and zeo sow status --json. Preserve the current authoring verbs. Machine help and lifecycle/read schema pins ship with the admitted source; none are deployed now.

start and resume require no other ACTIVE task unless preceded by a committed pause transaction. pause requires a checkpoint: remaining steps, next command, worktree bindings, branch, observed uncommitted/stash/unpushed state or explicit unknown, and restaufwand with unit. Missing what-is-left refuses. block carries the same checkpoint plus a named blocker; sequencing holds project as HELD. done requires a delivery/completion evidence reference or an explicit phase-close reason. Stop hooks never infer DONE from a model turn ending.

Only p0 requests immediate attention; attention is not authority to bypass a lifecycle transaction. At the next safe breakpoint, p1/p2 are batched and the actor chooses keep-going (mail stays pending) or switch. A switch must preserve the checkpoint and receive its committed transition receipt before the new task starts. It never interrupts an indivisible tool call or fabricates an unknown tool result. If the authority is unavailable, a p0 can be read and a blocked status returned immediately, but a second active task or side-effecting switch is not silently authorized. Messenger must specify the owner-supported fallback for this case before approval.

Message priority and id come from Messenger metadata, not a body's Priority text. Record a verified interruption cause and message id without its body/transcript. Reading or answering an in-scope question does not itself force a task switch. The actor keeps a single work focus; unrelated work switches at a recorded breakpoint. Runtime owns event writing. Messenger gates delivery and calls the lifecycle interface; it never hand-edits events.

## Worktrees and cleanup

Runtime worktree creation requires the SOW binding before provisioning. Reuse an existing owned tree when appropriate; a message does not require a new tree. Attach additional task bindings explicitly. DONE removes that task's active ownership, not its data: a shared worktree remains retained while any other task/lease/holder uses it.

Cleanup eligibility follows all bindings closed plus existing lease/expiry rules and a fresh local safety proof: clean tracked/untracked state, no stashes, no unpublished commits, required remote preservation, no active holder and declared owner scope. Unknown safety refuses cleanup. No paused, held or blocked work is deleted merely for age. An unregistered legacy tree is reported for owner reconciliation, never assigned/deleted by inference.

## Controlling and actual cost

Seat is Kostenstelle. Mandate/SOW/delivery are Kostenträger. Capture cost types separately: cached and uncached model input, output tokens, compute/CI minutes, disk byte-time, review time and operator minutes. Different units are not summed as money. Optional monetary values require a declared rate/currency/date source; unknown is null, not zero or a model estimate presented as actual.

At start/resume retain a plan snapshot: next_three_acts, done_when, restaufwand and unit, plus report hash. At pause/block/done bind actual outcomes and variance. New allowed codes: AS-PLANNED, SCOPE-CHANGED, ESTIMATE-WRONG, BLOCKED-EXTERNAL, DISCOVERED-WORK, INTERRUPTED, REWORK, RECOVERY-REPLAY, IDLE-STALL, FIXED-CONTEXT-TAX, QUALITY-BAR-ESCALATION. Materiality remains the approved controlling rule, not a UI heuristic. Incomparable remaining-work units are labelled, not plotted as a falling trend.

Runtime's cost recorder receives owner-supported usage metadata only. Stop calls it once with provider session/turn identifiers and cumulative-versus-delta semantics; repeated Stop or replay is deduplicated. Cache misses are not context cold boots. Count a cold boot only from a trusted context-rebuild/boot signal, or leave it unknown. Never parse private terminal transcripts or invent usage absent from the provider. Hook failure stays nonblocking with a bounded internal outbox; it cannot recreate the missing-volume retry loop.

session-costs.jsonl is a runtime-written normalized cost stream/projection, not another lifecycle writer. Review and rework cost go to the author's causative mandate; interruption cost goes to the sender's verified mandate. Keep the receiving seat as the measured cost centre. If attribution is absent, mark unallocated and request the missing reference; never guess the sender's mandate or charge everything to the current task. Cost capture and allocation revisions are auditable and do not double count a replay.

No token target or punitive cost gate is set. Self-correction is not waste. Economy and contribution margin are questions, never targets. Interruptions are measured to remove their causes, not to blame the interrupted seat. Existing estimates remain labelled and cannot substitute for actual session cost.

## Shared read projection and board

Draft read schema: zeo.seat-work-ledger.read/v1. It carries authority id/epoch, revision, cursor, observed_at, data age and ok/stale/unavailable. Per seat expose one active_sow_id, tasks with state/since/age/report/mandate, checkpoint and blocker, worktree ids and remaining amount/unit, plus measured/unknown cost summaries. An unavailable authority cannot become an empty healthy board. Bounded history uses an opaque cursor with a pinned epoch; an epoch reset invalidates caches. Default page100, maximum1000; payload limits and cursor expiry are source-defined and included in machine help.

Architect owns the chase policy and its source revision. Initial stale-paused threshold is24h. Chase includes FLAT/RISING across3 comparable reports, idle>24h, missing legacy checkpoint, undeclared variance and uncertain observations. Board KPIs: open SOWs/at most1 ACTIVE per seat, stale paused, unstated variances, actual cold boots/day, cost per delivery. Nutzwert uses the existing labelled priority instrument; unknown or estimated denominators remain visible.

App consumes exactly this projection and Architect's chase result. A versioned SQLite cache is replaceable read storage, never an event writer or a second threshold. Rows reveal what remains. Source stale/unavailable and null measurement values remain visible. Generic receipts carry no private transcript, key or credential.

## Ownership, qualification and sequence

Runtime owns command validation, single-active transactions, append-only events, cost capture, worktree binding, cleanup tie-in and the read schema. Messenger owns delivery at breakpoints and switch gating. Architect product owns chase/policy and its board. App owns the read-only operator view. No parallel ledger is built.

Before approval settle: Runtime authority/custody/recovery and node-seat authentication; Messenger deployed checkpoint/switch/priority and unavailable-p0 contracts; Architect board/read-policy pin; provider usage/boot fields. Requests are rt-seat-ledger-attention-contribution, rt-seat-ledger-board-contribution and rt-seat-ledger-cost-input-metadata, dated2026-10-13. App contribution is accepted from msg-zeoapp-zeoapp-seat-ledger-read-consumer-input-20261013-v1. Proposed schema is documentary only until approved and published with source.

After approval use one open PR per product: first Runtime lifecycle/transaction/read/binding increment, coordinated Messenger and board/App consumers; then small Runtime cost and controlling/merge-lint enforcement changes. New working SOWs require done_when and restaufwand; enforce the approved variance enum at the merge gate without rewriting historical immutable records. Build stays held until this shared note is approved.

Qualification uses the original admitted ordinary ENG-UK route: two hosts racing one seat, lost ack/duplicate id, crash between transaction steps, stale epoch, unavailable authority, pause missing checkpoint, p0/p1/p2 breakpoint ordering, cost cumulative/delta replay and unknowns, no automatic DONE on Stop, shared-tree retention and unsafe cleanup refusal, bounded read/cache reset and identical Architect/App policy. Source/native/documentary/installed qualifications remain separate.
