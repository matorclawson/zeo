**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING
**Author:** team_native, bounded I1 preparation for zeoapp Principal and Master.
**Implementation status:** PROPOSED, NOT IMPLEMENTED. This evidence grants no writer activation, deployment or effect authority.
**Inspected source:** zero-employee@89ab636ee6b0442c4a24e15cb250a5afe879a863, worktree `/Users/rodbot/.local/share/zeo/staffing-execution-20260911/workspaces/master-zeoapp-staffing-k3-20260911`, branch `master/zeoapp-staffing-k3-20260911`. This is baseline 2bcc12f18f182a69b15cac6a2a24814565e58953 plus the scoped K3 rotation corrections; the admission, organization and authorization sources cited below are unchanged by K3.
**Design input:** `../../briefs/ZEO-STAFFING-IDENTITY-AND-ADMISSION-DESIGN-REV-3-2026-09-11.md`.
**Disposition:** Executable interface proposal for the shared decision. Root owns commitment and routing; final scope type naming and participating writer custody remain shared decisions.

# Composite commit and reader interfaces

Propose one `StaffingAdmissionCommit` in the existing `lifecycle.Store`, with no independently writable work or resource copy.

The commit should contain:

| Field | Required content |
|---|---|
| Identity | Schema, coordinator authority ID, sequence, previous commit digest, admission ID, committed time |
| Business command | Organization, command ID/revision, predecessor, canonical request digest, accepted outcome revision and material-intent digest |
| Ground | Scope mapping revision; accepted graph payload/digest; effective policy payload/digest; contributing grant, revocation and ownership head references |
| Work | Complete organization-owned packet and session payloads, assignment revisions, ownership reservations and expected predecessor claims |
| Fences | Assignment ID/revision, binding ID/lease epoch, endpoint ID/generation and applicable incarnation |
| Resources | Reservation IDs, checked integer quantities, units/currency, resource windows, pool/constraint IDs, grant references and postings |
| Outbox | Stable outbox/downstream request IDs, action kind, full known inputs, exact fences and explicitly typed prerequisite receipts |

Embed executable work payloads. Digest references are suitable for independently retained evidence, but missing referenced evidence must hold admission or dispatch. Historical policy snapshots permit reconstruction; they never substitute for current authorization.

Proposed lifecycle interfaces:

```go
func (s *Store) AdmitStaffing(
    ctx context.Context,
    request StaffingAdmissionRequest,
    deps StaffingAdmissionDeps,
) (StaffingAdmissionResult, error)

func (s *Store) StaffingAdmission(
    ctx context.Context, key BusinessCommandKey,
) (StaffingAdmissionCommit, bool, error)

func (s *Store) PendingStaffingOutbox(
    ctx context.Context, after OutboxCursor, limit int,
) (StaffingOutboxPage, error)

func (s *Store) PrepareStaffingDispatch(
    ctx context.Context, outboxID string,
    deps StaffingDispatchDeps,
) (PreparedStaffingDispatch, error)

func (s *Store) RecordStaffingDispatchReceipt(
    ctx context.Context, receipt StaffingDispatchReceipt,
) error

func (s *Store) RecordStaffingUsage(
    ctx context.Context, observation StaffingUsageObservation,
    deps StaffingUsageDeps,
) (StaffingResourceCommit, error)
```

`AdmitStaffing` owns validation and publication; do not export an unrestricted `PutCommit`. Its dependencies expose observational loaders/validators, never `Claim`, `StartExecution`, allowance consumption or ownership mutation. Same command key and identical request digest returns the original commit; changed payload conflicts.

Define `CommittedWorkReader` and its payload types in `organization`, using the shared validated scope type:

```go
type CommittedWorkReader interface {
    ReadCommittedWork(context.Context, Scope, AdmissionCursor, int) (CommittedWorkPage, error)
    CommittedPacket(context.Context, Scope, string) (CommittedPacket, bool, error)
    CommittedSession(context.Context, Scope, string) (CommittedSession, bool, error)
    CommittedOwnership(context.Context, Scope, string) ([]CommittedOwnershipClaim, error)
}
```

Pages pin a verified committed-through cursor. `organization.Store` merges these claims with existing ownership history before reporting availability. `LoadPacket`, session enumeration and ownership readers consume the overlay; rebuilding SQLite must not duplicate claims into another authority.

This dependency direction is necessary: lifecycle already imports organization. Organization importing lifecycle would create a cycle. The shared scope type's final package/name remains with the identity owner. The signatures above are proposed interfaces, not declarations already present in the inspected source.

# Outbox replay and effect boundaries

For outbox replay, persist the complete resolved downstream request before its first delivery. If a request depends on a newly allocated endpoint, retain typed prerequisite references until its verified receipt exists; then durably prepare the exact payload once. Preparation is not an execution permit. Existing dispatch/effect boundaries recheck current authority and fences. Unknown launch results remain held for reconciliation. Drain through `runLifecycleSupervisor`, not another controller.

# Resource postings and independent fixture

Resource postings use checked `int64` quantities and closed operations such as `RESERVE`, `OBSERVE_COVERED`, `EXPOSE`, `CORRECT_USAGE`, and `RELEASE`; callers cannot submit arbitrary balance deltas. Keep resource units and currencies distinct. The independent fixture remains:

- `1000 - 200 - 100 - 300 - 100 = 300`.
- Covered usage `80` changes consumption to `280`, reservation to `220`; availability stays `300`.
- Concurrent reservations `250` and `100` cannot both commit.
- Committing `250` leaves `50`.

These expected values come from Rev 3 section 6, not allocator-generated output. Usage and release entries extend the same lifecycle resource history. Cancellation records no automatic refund; only proven reclaimable capacity releases.

# Shared gate and durability constraints

Shared gate agreement with team_api:

```go
authoritygate.New(runtimeRoot)
gate.WithExclusive(ctx, func(*authoritygate.Guard) error)
guard.AssertHeld(expectedCanonicalGateID)
```

Retain the existing `production-admission.lock`. Acquire the gate before controller/store/subordinate locks; guard-aware helpers must not reacquire it. Authorization, outcome and ownership writers must participate before activation. The proposed leaf gate package owns no business state and must not import lifecycle, organization or authorization.

Two implementation constraints need explicit coverage:

- Current production reservation writes several files and assumes three seats; it cannot serve as the composite staffing commit unchanged.
- `writeImmutable` returns immediately for identical existing bytes. Admission replay must establish the durability barrier even after an earlier publication/sync failure before returning `ADMITTED`.

# Inspected source anchors and proof limits

All source anchors refer to zero-employee@89ab636ee6b0442c4a24e15cb250a5afe879a863:

- `internal/lifecycle/store.go:67`: existing admission mutex/flock and retained lock pathname.
- `internal/lifecycle/store.go:586`: immutable publication helper; identical-byte early return precedes the publication directory sync path.
- `internal/lifecycle/admission_reservation.go:102`: current reservation validation assumes a three-seat team.
- `internal/lifecycle/admission_reservation.go:178`: reservation acquires the admission lock; later request/capsule/receipt/index writes are separate durable records.
- `internal/organization/work.go:105`: current packet admission; session opening at line 115 claims ownership before separately publishing a session.
- `internal/organization/work.go:220`: existing exported packet/session/attempt readers and subsequent work-status projection.
- `internal/organization/ownership.go:138`: existing organization-owned ownership claim payload.
- `internal/organization/ownership.go:190`: existing ownership lock; legacy ownership interpretation begins at line 211, and `OwnershipStatusFor` at line 423 reads the combined existing formats.
- `internal/lifecycle/organization_binding.go:9` and `internal/lifecycle/organization_cutover.go:8`: existing lifecycle-to-organization dependency.
- `internal/authorization/store.go:230`: revocation writer requiring common-gate participation.
- `internal/authorization/resolve.go:363`: current authorization dependencies; `ResolveAuthority` at line 432 is the observational resolution seam identified with team_api.
- `internal/lifecycle/controller.go:97`: `RegisterEndpoint` currently acquires its controller mutex before reaching admission locking; joining the new outer gate requires correcting this inversion.
- `internal/service/coordinator.go:1146`: existing lifecycle supervisor reconciliation loop to extend with committed-outbox draining.

This is source inspection and interface design. No implementation, crash experiment, concurrent-process admission proof, deployed writer qualification or new operating-day evidence was produced in this preparation. No files or live state were changed during the design inspection; this separately authorized evidence file is its sole filing mutation.
