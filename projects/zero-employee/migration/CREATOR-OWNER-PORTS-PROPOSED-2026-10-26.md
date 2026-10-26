# Creator owner ports and physical-footprint producer: finite contribution proposal

sow: zeo-rt-SOW-715

Status: PROPOSED, source inspected; implementation/gates/native operations NOT RUN. Source proposal does not widen Root's seven-path lease. Root remains sole coordinator and transition executor. Prepared after Root `ans_99f4595509583e43`,26Oct02:19:44UTC, and Architect v2 disposition.

## What exists and what does not

Independently read Root's clean a696140aed28ea6aed182385ec0ee6910db8e97f/treecdbea54c2950bde700760a4cef2c4f94f0396e92 worktree. No migration implementation is present. This base does not contain the Seats registry1a9 or health044 source: integration and qualification cannot be assumed.

* `organization.Store.Cutover(Project, predecessorID, successor BindingEvent)` holds the binding lock, compares current predecessor event, requires successor SupersedesEventID and LeaseEpoch=old+1, then binds and checks the single projected seat binding. This is the existing authority transition, not a process/tool exclusion receipt.
* `WithCurrentBinding(Project, expected BindingEvent, commit func() error)` compares the complete expected binding under the same lock across a dependent canonical effect. `WithOwnershipClaims` fences dependent effects against exact ownership heads. A read followed by a separate write loses this guarantee.
* `RotationController.BindingCutover` exposes Cutover and ReleasePredecessor. The existing quiesce/handover command expects actor-produced receipts; it is not a demonstrated quota-independent external exclusion port.
* `CodexDriver.CloseExpected(ActorEndpoint)` requires endpoint/controller/controller-instance/process-incarnation/session identity and checks sameProviderFence before stop. It operates on its owned Codex session map; nil session is a no-op. It cannot attest exclusion of an arbitrary legacy Claude tmux actor or surviving child/tool. `Start` is not demonstrated paused/no-seat-authority provisioning.
* The read-only Seats registry source is configuration validation/preview/observe, not authenticated suspend, resume or binding CAS. No installed generic Creator suspend/resume route was found in the inspected primitives.

## Smallest owner-port composition to agree

Reuse Store originals, binding event and lease epoch. A proposed owner port accepts an immutable transition/original ID, canonical organization/project/seat ID, exact expected binding event+epoch, endpoint+generation, controller instance, provider session and process incarnation, plus authority/expiry. Display aliases are lookup inputs only and never replace a current authenticated tuple.

1. **Suspend dispatch and exclude predecessor:** durably record intent before touching dispatch; admitted dispatcher checks the generation gate at each dispatch/effect boundary. Return authenticated acknowledgement and explicit original IDs for unresolved in-flight effects. An independent process/tool exclusion receipt must cover descendants and capability revocation. Shared-account metadata or an inactive flag cannot establish it. If exclusion is unavailable, remain safely held; do not start the replacement. No arbitrary PID/tmux kill is proposed.
2. **Validate successor paused:** preserve files/history and original pending outcomes. Establish compatible account/environment/capacity and loaded instructions without granting work authority. No farewell from quota-exhausted actor is required. Unsupported paused ports refuse.
3. **Activate via existing Cutover:** exact predecessor CAS under owner authority, successor epoch+1, receipt tied to the same transition. Stable-mailbox wake resolves only the new binding. Superseded requests fail their current-binding/effect fence. Never increment mailbox generation as a substitute for binding epoch.
4. **Resume/abort:** resume only the current committed successor after receipts reconcile; abort into a safely paused state. UNKNOWN side effects are inspected by original ID, not replayed. Failure never automatically reactivates exhausted predecessor. Repeated transition requests return the original checkpoint/result.

**Partition proposal, not source allocation:** Root retains migration7 and organization/operational authority. Seats offers a pure typed owner-port receipt validator plus focused refusal tests if Root selects exactly two nonoverlapping paths and issuer coverage. Proposed names `internal/lifecycle/seat_dispatch_fence.go` and `_test.go` are not created or claimed. Native dispatcher/capability/exclusion adapter must remain with its admitted owner; a pure validator cannot unblock live exclusion by itself. No second controller or scheduler.

## Physical-footprint producer proposal

Local SDK declaration: `/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/libproc.h:111` exposes `proc_pid_rusage`; `sys/resource.h` declares RUSAGE_INFO_V4 and `ri_phys_footprint`. These are source declarations, not a measured sample or proof of permission. Proposed minimal Darwin producer uses `ri_phys_footprint` for the exact admitted actor process, with PID+birth/boot/controller/binding identity checked before and after the read. Never substitute resident bytes/RSS for physical footprint. Access denial, changed identity or stale evidence produces null/UNKNOWN. No credentials, argv, environment or transcript output.

Reuse `SeatHealthObserver.ObserveSeatHealth(context.Context, SeatHealthActor)` and bounded sample contract from044, with the two open provenance/prebound findings repaired first. Emit `footprint_bytes`, observed_at and a closed producer identifier; disclose per-process scope rather than claiming aggregate actor/child footprint. Sample/capture IDs identify evidence only. Apply independent progress/stuck1800s and60s freshness separately;8GiB warning/16GiB action are policy, not permission to stop. Missing native samples remain Runtime observability gaps. No native producer is installed and no existing collector is duplicated.

A valid live sample cannot be produced until current authenticated actor/binding and admitted producer are supplied. This proposal intentionally provides no fabricated ActorEndpoint, positive bytes, receipt, restart operation or accepted sample. Mac/ENG host reserve/reaper and managed run allocation remain separate Root/Pomar operations under the02:19 containment ruling.

## Acceptance before Creator activation

Focused race/refusal checks must cover stale predecessor, same-original retry after uncertain acknowledgement, competing transitions, PID/session reuse, generation change during observation, missing/native denial, stale footprint and duplicate wake. Native pilot must separately prove old actor/tools excluded; instructions and original history/worktree preserved; current binding/mailbox route; retrieval and one useful action; interrupted/repeated migration safe. Only actual independent receiving and consumer evidence closes acceptance. All candidate tests/builds require the admitted isolated worker; none ran during this read-only inspection.

Inspected source SHA256 values:

* `internal/organization/organization.go`: `2ea784ac00b8aead57f6ec183337eba6cc5f04a534671d884f0126bff3e641b6`
* `internal/organization/binding_guard.go`: `e69bcefdc96c7ce65169403158bcc2c4be8c7d5def0355436ce6e0fd51021148`
* `internal/lifecycle/rotation.go`: `731705bf2dcd6fdfd775b68c2907082b51891dce78d8fca345ca2583c9e483da`
* `internal/lifecycle/codex.go`: `ced0f977bae9fa8e8eba644f30b34a5948061853c93f0c2de9f0deea54b52aec`


## Owner disposition26Oct02:48 — selected pure2; issuance still required

Root `ans_6b4828c79cde2cce` read the full33218328 proposal and AGREES the composition. Root SELECTS Seats sole exactly NEW `internal/lifecycle/seat_dispatch_fence.go` and NEW `internal/lifecycle/seat_dispatch_fence_test.go`; both absent/untracked-free on its observed cleana696/treecdbea. Root migration7 retains its entire lease; no shared path is transferred. This is an owner-selected contribution pending exact issuer addition, not authorized source mutation. Refresh current base/index and no-overlap claim at actual start; no qualification transfers.

Validator boundary: compare original and exact expected binding/epoch/endpoint/generation/controller/process-incarnation against independently admitted suspend/exclusion receipts and explicit unresolved-effect state. Caller booleans, registry names and successful structural validation never become authentication or execution permission. Return typed evidence acceptance/refusal only; no dispatcher, process access, provider start, store writer or wake. UNKNOWN outcomes cannot be silently promoted, replayed or hidden by an empty list. Authenticated exclusion remains a distinct native-owner dependency even after pure2 passes.

Root forwards the finite selection to issuer; Seats coalesces the path/API boundary and requests the existing actual issue reference. No source file created. Candidate execution will use ENG-only admitted worker/run allocation under the02:49 rule and20GB budget. Footprint producer has NO source lease and remains not installed; existing health provenance/prebound findings remain open.
