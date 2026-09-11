**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Authority writer inventory — revision 1

**Author:** team_api, bounded support to zeoapp Principal and Master.
**Exact inspected product source:** `zero-employee@64714cd969101d5c8ab1d8ad9d8bcdc16096b1b4`.
**Inspected source worktree:** `/Users/rodbot/.local/share/zeo/staffing-execution-20260911/workspaces/master-zeoapp-staffing-k1-20260911`.
**Design reviewed:** `../../briefs/ZEO-STAFFING-IDENTITY-AND-ADMISSION-DESIGN-REV-3-2026-09-11.md`.
**Disposition:** Proposed mutation participation, interfaces and lock order pending Master's shared-contract decision. Discussion with the proposed lifecycle owner is coordination, not approval.
**Evidence boundary:** Read-only inspection limited to `authorization`, `outcomes`, `organization`, `lifecycle` and their direct dependency interfaces. No implementation, activation, synthetic test PASS or runtime qualification is claimed. The tests below are proposed obligations, not executed results. Root owns committing and routing this evidence.

The gate must protect **exported store writers as well as service/controller routes**. Otherwise callers can bypass it through existing public methods.

| Owner | Public entry points requiring participation | Existing synchronization / correction |
| --- | --- | --- |
| Authorization grants | `Store.Mint` (`store.go:165`), `Store.Revoke` (`230`) | Neither currently uses the admission gate. Acquire it before resolving current authority and publishing the grant/revocation. |
| Authorization execution ownership | `Claim` (`controller.go:54`), `StartExecution` (`176`), `TransferOwnership` (`316`) | Currently use the per-attempt `.attempt.lock`. Acquire the shared gate first; retain current-authority and generation checks inside it. |
| Authorization result/reconciliation state | `RecordResult` (`380`), `MarkUnknownReconciliation` (`423`), `ReconcileKnownOutcome` (`457`) | Also change the attempt state consumed by reconciliation. Gate their commits, retaining evidence-only semantics: factual results do not grant renewed authority. |
| Staffing policy | Proposed `ActivateStaffingPolicy` and policy supersession/narrowing/deactivation writer | **No concrete policy activation writer exists yet.** Activation must compare its expected predecessor and resolve grants under the shared gate. Staging a proposal remains non-authoritative. |
| Accepted outcomes | `AdmitInterpretationClaim` (`admission.go:99`), `Store.OpenOutcome` (`store.go:57`), `Store.Commit` (`123`) | No shared mutex/flock currently. `Commit` is the direct amendment/cancellation bypass; guard it independently of the ingestion wrapper. Nested calls need guarded helpers. |
| Outcome release linkage | `Store.LinkRelease` (`store.go:190`) | Changes authoritative release linkage used by current-head checks. Participate when publishing the link; do not confuse this with accepting an outcome. |
| Organization bindings | `Store.Bind` (`organization.go:120`), `Store.Cutover` (`204`) | Current root-wide `.binding.lock` becomes subordinate to the shared gate. Cutover must retain its existing single-successor checks. |
| Organization work/ownership | `AdmitPacket`, `OpenSession` (`work.go:105,115`); `CloseSession`, `HandoverSession`, `ReclaimOwnership` (`ownership.go:434,465,508`) | Gate before authority checks and `.ownership.lock`. Existing calls can otherwise independently publish packets or claim/release work outside staffing admission. |
| Organization attempt state | `BeginAttempt`, `RecordOccupancy`, `Checkpoint` (`work.go:144,150,173`) | For staffing-managed assignments, require the committed admission and current assignment/ownership fence. Terminal occupancy/checkpoints cannot independently release resources. |
| Lifecycle admission | `ReserveProductionAdmission` (`admission_reservation.go:178`), `PutGenericEndpoint` (`store.go:51`), **raw `PutEndpoint`** (`40`), `RecordProductionAdmission`, `AppendProductionAdmissionEvent` (`admission_effect.go:56,71`) | Preserve the existing admission lock identity; direct store writers must not bypass it. A guarded call still needs its admission proof. |
| Lifecycle eligibility/incarnation | `AppendEndpointEvent`, `TransitionEndpoint`; `PutEndpointOwnershipRenewal`; `ClaimEndpointRun`, `ReleaseEndpointRun` | These change endpoint eligibility or incarnation facts consumed by admission/dispatch. Their commits join the gate; provider calls stay outside it. |

`Controller.RegisterEndpoint`, `RegisterProductionEndpoint`, `Issue`, `RenewEndpointOwnership` and the relevant rotation transitions must reach those guarded writers without reversing lock order. The public `OrganizationCutover.Cutover` adapter must pass the existing guard into organization's cutover rather than constructing an unguarded writer.

`outcomes.Propose`, projection rebuilds, observations and diagnostics are not acceptance/grant activation. They must not become an alternate authority source. Admission validation should use observational readers and never invoke `Claim`, `StartExecution`, `Mint`, ownership claims or quota-consuming helpers.

A notable scope limit: `authorization.MandateLoader` and `ReceiptResolver` are interfaces (`resolve.go:421,236`), not persisted writer implementations. Their underlying mandate/receipt writers must be identified and enlisted before activation. `ResolveAuthority` also depends on operator authority. This four-package inventory is not proof that every external trust-root writer is already fenced.

The proposed shared API, also discussed with the lifecycle owner, is:

```go
authoritygate.New(runtimeRoot) (*Gate, error)
(*Gate).WithExclusive(ctx, func(*Guard) error) error
(*Guard).AssertHeld(expectedGateIdentity) error
```

The leaf package owns no grants, scopes or business records. Keep the physical lock at the existing `<runtimeRoot>/lifecycle/production-admission.lock`; do not introduce a second lock beside it. Resolve and validate canonical physical identity, and reject ambiguous roots. A guard is root-bound, unforgeable through public fields, and invalid after its callback returns.

Existing package dependencies require a leaf primitive:

- `authorization` imports `organization`, `outcomes` and `operator`.
- `lifecycle` imports `organization`.
- `organization` must not import `authorization` or `lifecycle` to obtain the gate.
- Keep `CommittedWorkReader` defined in organization and implemented by lifecycle.

Proposed acquisition order:

1. Shared gate: keyed in-process serialization, then its existing admission flock.
2. Relevant controller mutexes—rotation before lifecycle controller when both are needed.
3. Any retained lifecycle admission-local mutex.
4. Organization binding lock.
5. Organization ownership lock.
6. Authorization attempt locks, sorted by canonical root and attempt ID.
7. Lifecycle store mutex for short journal transitions.

Acquire only needed locks; never reacquire the shared flock through a nested public wrapper. Use guarded internal methods, with exported guard-aware methods only where crossing package boundaries is necessary. Every guard-aware method must validate the guard.

There are two concrete inversions to correct:

- `Controller.RegisterEndpoint` currently takes `c.mu` before `PutGenericEndpoint` reaches the admission lock.
- `RotationController.Tick` currently takes `r.mu` before subordinate mutations.

Do not wrap whole supervisor ticks in the shared gate: they can call providers. Split them into observational/provider work outside the gate and short, freshly validated durable transitions inside it. No path holding a subordinate mutex may subsequently wait for the shared gate.

Legacy public methods must either acquire the correct gate themselves or refuse mutations into an activated staffing-managed store. A nil optional gate cannot mean permission. Gate participation alone also cannot authorize a standalone legacy packet/session write that bypasses the composite admission commit. Unsupported old binaries require actual writer-custody transfer; an unread marker cannot fence them.

Required tests:

- Two processes: pause admission after reading authority; race `Revoke`, policy narrowing, outcome cancellation and ownership transfer. Whichever commits first determines the other's fresh check.
- Call each raw exported writer directly, bypassing controllers; prove it blocks on the same gate or refuses the managed write.
- Cancellation first: no admission commit. Admission first: retain its historical commitments, but refuse subsequent dispatch against the cancelled outcome.
- Race `OpenSession`/`HandoverSession`/`ReclaimOwnership` against staffing ownership reservation; exactly one valid owner, no vacancy inferred from the new journal.
- Reproduce registration and rotation lock inversions with deterministic barriers and bounded completion.
- Reject missing, wrong-root, zero-value and expired guards without business writes.
- Compare durable grant, quota, ownership, resource and work bytes before/after every refusal; reopen stores before asserting. Success publishes exactly one commit; replay consumes nothing again.
- Kill a gate holder before publication and after durable publication; release the OS lock without inventing or losing business ownership.
- Confirm proposed policy and outcome records never authorize work; late results remain evidence rather than renewed permission.

These are proposed shared-contract requirements, pending Master's decision.
