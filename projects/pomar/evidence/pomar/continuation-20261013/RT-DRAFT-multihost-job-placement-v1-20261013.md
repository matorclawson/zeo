---
design: multihost-job-placement-v1
project: zero-employee
genre: design
created: 2026-10-13
status: OPEN
---

QUESTION: Which boundary provides parallel host capacity claims and durable attempt reconciliation for Runtime's built-in job verb, while Pomar owns runners?

APPROACHES:
- name: Runtime places with provider-owned atomic resource reservations
  evidence: Runtime already has a signed Pomar CI attempt client at zero-employee9febdc3b internal/pomarci/client.go; its job validates immutable head/base and retrieves bounded signed outputs. localci/worker_admission.go explicitly distinguishes admission from a scheduler. The fresh ENG installed exclusive-queue no-op waited eight minutes despite a zero-work command and returned normal0 in SOW391.
  tradeoff: A Runtime journal plus Pomar reserve/start/reconcile contracts are needed; keeps operator-requested placement ownership in Runtime and resource contention decisions with the authoritative runner provider.
- name: Pomar chooses the host and Runtime wraps a single submission
  evidence: Pomar already owns job classes, capacity and signed attempt results consumed by internal/pomarci. The operator explicitly assigns runners and capacity to Pomar and job placement to Runtime in msg-architect-20261013T111412Z-c42385.
  tradeoff: Smaller Runtime implementation, but would relocate placement policy to Pomar and obscure Runtime's protected operations-host fallback unless jointly adopted. Requires an owner-confirmed multi-host placement API that has not been obtained.

NOT DECIDING HERE: New host or credential enrollment, production runner/service activation, golden repository rules, automatic replay of unknown executions, a replacement for provider token-capacity policies, raw private transcript costing, or bypassing protected windows and existing signed publication gates.

# Recommended first slice

Created: 2026-10-13. Review status: OPEN. Workplan: zeo-rt#392. Operator requirements are binding; proposed protocol details below await Pomar adoption and council review. Recommend approach one. Built-in command sketch: zeo job run --sow zeoapp#224 -- make verify. Seat identity derives from the configured caller; the request carries job key, SOW reference, argv as an array, immutable source repository/commit/base and resource class. Users supply no host flag. Required CPU, memory, scratch and platform compatibility come from explicit job/class policy, never optimistic zero defaults.

Runtime persists the request before placement. Enumerate only admitted providers and fresh capacity; prefer eligible development capacity on ENG or Pomar VMs. Mat is the operations host and last resort only if no eligible other host has room and explicit fallback policy permits it. Refuse missing/unknown capacity or identity. Today use the conservative protected interval [2026-10-13T12:45:00Z,2026-10-13T14:45:00Z), encompassing the live class. Check policy and its generation before reserve and before dispatch; a protection starting before dispatch invalidates the claim. Jobs with an execution interval overlapping a protected window need an owner-adopted drain/deadline rule; until then deny Mat fallback if completion-before-window cannot be guaranteed by its admitted timeout.

Capacity is resource headroom with fresh observation and reservations, not five-minute load alone. Claims are atomic across all submitters and provider generation, per job; a short claim mutex may serialize the update, but must not serialize execution. CPU, memory and scratch limits bound actual concurrency. Fit permits two jobs on the same host when both resource envelopes fit. No host-exclusive execution lock or single fleet FIFO. Provider invalidates stale or changed observations at claim time. Atomic rejection may cause a bounded alternate-host search before execution starts.

Proposed provider operations (names are proposals, not deployed endpoints): list eligible capacity with host identity/generation/observed time/class/free resource vector; claim a job key and source/resource binding atomically; start its exact immutable attempt; follow bounded sequenced logs; get signed terminal result, named artifact digests and process wall/CPU accounting; reconcile the same key and release only the exact owned reservation. Pomar must return an actual code pin and admitted transport for each operation, and say which are missing. Existing pomarci.Job.Command fixes make verify and cannot silently become general argv support. If arbitrary argv/class is absent, retain a typed unsupported-command refusal until the owner adds it.

Durable lifecycle: REQUESTED, RESERVED, STARTING, RUNNING, SUCCEEDED or FAILED or CANCELLED; REFUSED before execution; UNKNOWN for an ambiguous start or host loss. A lost response to start is never permission to dispatch the same work elsewhere. Reconcile the original idempotency key and original host; only provider proof that execution never started, or owned termination/quiescence, permits a new attempt. Stable job and attempt identities remain in the journal. A timeout in polling is observation loss, not CPU0 or execution failure. Cancellation targets only the owned attempt, with its terminal result observed before reservation reuse.

Output contract: command streams job-scoped log frames as they arrive with sequence/retry deduplication, preserving actual command exit separately from transport failure. The seat receives named artifacts verified against terminal digests into its own job output root, with path/size bounds and no traversal overwrite. JSON mode emits structured state/reason/result; human mode streams progress and final paths. Nonzero command exit passes through when valid. A missing or invalid signed result is an explicit incomplete outcome, never a green exit. Provider stdout/stderr is data, never a new command.

Accounting records SOW, seat, job, attempt, immutable source, provider and host identity, placement rationale, request/start/finish times, monotonic wall duration, process-tree CPU user/system seconds, requested and reserved resources, exit/signal and artifact/log digests. Wall minutes and CPU minutes are separate fields; do not multiply observed wall time by arbitrary CPU load. Missing native CPU observation is unavailable with a reason, never zero cost. Settlement is once per actual attempt keyed to the job, preserving failed/unknown attempts; the ledger consumes a read-only metadata projection. Currency charging rules and provider identity adoption remain separate from this first accounting record.

# First slice and acceptance

First slice today targets one built-in verb, ENG-UK runner plus policy-controlled Mat fallback, logged immutable attempt and result return. It is usable only after the exact provider operations are adopted and actual receiving gates pass. No promised time is inferred while the protocol is missing. Pomar VM adapters extend the same boundary later. Existing CLI discovery must list the new verb with structured help; job status must remain resumable after the submitting session exits.

Acceptance includes two independent jobs fitting and running concurrently on ENG; atomic oversubscription refusal; unknown/stale capacity; insufficient scratch; wrong platform; ENG refusal/unreachable before start selecting an eligible alternative or named refusal; protected-window Mat denial, including boundary/start races and predicted overlap; no silent local fallback; response lost after actual start causing reconciliation without duplicate effects; controller restart recovering the original attempt; streamed logs with duplicate frames; valid/nonzero exit and invalid/missing result; named artifact traversal/size/hash refusal; measured CPU versus unavailable accounting; once-per-attempt ledger join with correct SOW and seat. Own offline fixtures may run on admitted ENG, but no live runner activation or host capacity extension is inferred from them.

At most one Runtime product PR is open: PR2499feb schema compatibility still awaiting ordinary merge/pin work. Prepare scheduler source independently without altering that reviewed candidate or opening a second product PR. Provider agreement and review precede the effectful adapter. Shared program358's single-writer work ledger remains the eventual accounting consumer; source preparation does not claim Rev19 lifecycle adoption or a new installed work-ledger writer.

# Review asks

Architect/council: review approach one, protected fallback and ambiguous-start reconciliation; identify any required correction before first effectful adapter. Pomar: supply exact supported runner/capacity/claim/start/follow/result/accounting contract and code pins, with missing operations explicit. Runtime owns planner, journal, built-in verb and metadata projection. No other seat is asked to choose a host or operate the legacy queue as the new scheduler.
