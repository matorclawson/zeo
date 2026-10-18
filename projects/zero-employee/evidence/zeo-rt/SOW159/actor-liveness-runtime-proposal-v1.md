# Runtime actor-liveness proposal v1

2026-10-10. Source examined at zero-employee 51a0c83be30680b1a3684844fa0590b7a3159d49. Design response, not installed supervision or a restart grant.

## Existing ground

`internal/standingrecovery/detection.go:8-65` already separates receiver-timed responsiveness (`ReceivedAt`) from useful progress (`ProgressAt`). `Observe` fences the execution generation; `Detect` records RESPONSIVENESS_OVERDUE or PROGRESS_UNOBSERVED only. Neither timer proves termination or releases custody. `recovery.go:379-397` heartbeats renew the current execution lease without advancing progress or clearing external uncertainty. `internal/service/standing_recovery.go` exposes an authenticated recovery heartbeat, schedules admitted per-scope detection and publishes separate recovery facts to Architect observations. Existing `Supervisor` policies issue project-status lifecycle commands, gather exact peer receipts and hold unsafe outcomes; they are not an org-wide automatic mail restart service. `supervisor_isolation.go` retains each task until actual return. Existing native-start reservation/reconciliation and ownership fences remain the effect boundary.

## Smallest Runtime addition

Extend the existing per-admitted-scope observation with a bounded attention observation and policy, rather than a second heartbeat daemon or provider retry engine. Bind samples and decisions to organization/project/seat, actual endpoint and execution generation, current delivery/authority revision, source receipt identifier and controller reception time. Separate host/session responsiveness, wake/watch health, latest read, reply to an ask, useful task/checkpoint progress and bounded declared focus/task metadata. An actor statement is a declaration, never proof of useful progress. Mail reads or repetitive replies must not advance ProgressAt. Missing wake/watch is delivery-path degradation; it is not proof an actor is dead or deliberately ignoring mail.

Use attention/v1's owner-adopted deadline and eligibility, not guessed constants: only unresolved actionable asks can enter the ladder; FYI/final never do. Dedupe each durable nudge and escalation by the exact ask plus owner revision and stage. Recheck current authoritative attention state, focus expiry, binding and endpoint immediately before the effect; preserve original deadline/first overdue observation across restart. Batch p1/p2 at permitted breakpoints; p0 may interrupt only when its exact contract permits it. An old revision or withdrawn ask cancels eligibility without manufacturing a reply. Keep escalation pending until independently evidenced submission/receipt; uncertain submission cannot mint a new command or retry provider injection.

At one bound record/issue one governed attention nudge; at the adopted second bound send one structured STALE observation to the Architect, independently retaining delivery-health, actor responsiveness and work-progress facts. This uses existing lifecycle admission and command journal plus the Messenger delivery adapter. A stale label grants no resume authority. Resume/reseat requires the existing separately admitted recovery policy, exact ownership/commission checks, actual predecessor/process/descendant custody and current fence, resource admission and intensity budget. Missing wake on an otherwise live session should repair the owner delivery adapter first. Never resume this recovered seat's withdrawn predecessor, forcibly remove a holder, resend an uncertain turn, or infer process quiescence from an expired timer.

## Messenger input needed

Return an immutable attention/v1 contract/source pin, served-client pin and supported bounded observation/wake adapter: exact ask id, authoritative revision, priority, deadline, final/action-required flags, read/reply state, bounded focus expiry, delivery/session binding and last successful wake/watch receipt with host and adapter identity. Define withdrawn/rebound ask and unavailable-observation semantics. No message bodies, private transcripts or credentials are needed. RT needs a provider-supported nudge result that distinguishes provably not submitted from possibly submitted. Messenger owns wake installation/client serving and receipt export; Pomar owns host/session transport. RT owns the persisted decision, fences and recovery admission.

## Controlled verification before implementation release

Fake-clock/reopen sweeps: one nudge/one escalation only; unchanged first overdue time; FYI/final excluded; focus and p0 boundary; read-only/heartbeat floods show no useful progress; unanswered ask while useful work progresses stays an attention concern; missing wake stays distinct from dead process. Both orderings for reply/withdraw/reseat versus nudge decision and actual dispatch, including same-incarnation authority withdrawal. Crash before/after lifecycle admission and possible provider injection, fencing late predecessor results, failed inspection, clock step and unrelated-scope progress. A real host wake test is separately admitted with Messenger/Pomar, not inferred from these pure tests.

## Next step

Agree the bounded Messenger input/adapter pins, then implement the smallest per-scope durable observation/decision increment in Runtime using the existing store and lifecycle. No new service, user, credential read, deployment or live session resume is proposed in this step.
