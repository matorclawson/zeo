# Standing recovery policy — staged single-host broker

Operator direction on 17 September supersedes the proposal to use seven-day
bindings and recurring Operator review as normal continuity. The exceptional
repair package remains an unchanged, separately reviewed historical artifact.
Nothing in this change repairs the expired live Principal binding.

## Implemented boundary

`internal/standingrecovery` is a working, isolated transactional work broker and
cancellable supervisor loop. It is not installed in the daemon. It has no native
provider launcher, no production admission adapter and no signing capability.
The isolated acceptance uses explicitly pinned synthetic admission; that is not
an admission of this candidate for live use.

| Concern | Representation and owner |
| --- | --- |
| Durable assignment | Canonical organizational subject, role and scope; policy contains an exact reference, not a new assignment. No supervisor election changes it. |
| Durable commission | Canonical admitted work references in the policy. Unfinished operations and their uncertainty survive every replacement. No fabricated handover or work completion. |
| Execution | Short renewable lease for a broker incarnation, with a monotonically increasing generation. Expired generations cannot heartbeat back into authority. |
| Recovery duty | Independent admitted controller instance and separate supervisor lease/generation. Failed execution supplies no replacement authorization. |
| Standing authority | Exact externally admitted policy, source, controller and root. Every mutation passes `Authority.WithPolicy`; absent or revoked authority refuses. |

Existing `organization.BindingEvent` couples subject, capsule, provider session
and expiry. `organization.ReclaimOwnership` also requires another declared seat;
this change neither bypasses that check nor pretends the supervisor is a seat.
The organization records remain canonical. Migrating that compound legacy binding
to durable assignment plus renewable execution is still a separate reviewed
integration requirement. This broker cannot renew an expired canonical binding,
open a canonical delivery session, or take an existing ownership claim.

## Scheduling and validity

`Claim` acquires supervisor duty atomically. `Serve` performs bounded periodic
`Tick` transitions until cancellation, loss of authority or durable escalation.
There are no model callbacks on this path. Each scope has a private journal and
nonblocking lock; inspection reads the last complete snapshot without that lock.
A failed scope does not hold a process-wide supervisor lock.

Allocation itself is the durable broker execution incarnation. It is not an
unrecorded process launch followed by an acknowledgement. A crash after allocation
leaves the same incarnation for reconstruction. Native process startup, return
and custody reconciliation must use the separately qualified native adapter;
this package supplies none and makes no process-termination claim.

Suggested initial policy for review: ten-minute execution lease, one-minute
heartbeat, two-minute supervisor lease, ten-second scheduling interval,
thirty-second backoff after execution lease expiry, and six replacements across
the lifetime of that exact policy/root. These are proposed parameters, not live
settings. The synthetic tests use shorter intervals. A heartbeat proves only
responsiveness, not task progress. A responsive but nonprogressing task needs a
separate observed-progress diagnosis; it is not automatically declared failed.

The proposed standing policy remains valid until explicitly revoked or its
canonical assignment/commission ceases to authorize the work. This is an explicit
policy proposal requiring admission, not removal of any existing expiry. Named
continuation is the admitted independent runtime supervisor: it renews live
incarnations and replaces expired ones within budget. No per-incident Operator
signature or predecessor approval is required. Policy revocation and canonical
changes must serialize with effects through the trusted `WithPolicy` adapter.
The production adapter is outstanding; tests pin exact bytes and simulate
revocation. Budget exhaustion requires review; success does not silently reset it.

Operator absence permits in-policy recovery. Exhaustion persists an actionable
escalation naming the Operator, retains the assigned work and refuses further
replacement. Restart retains attempts, next-attempt time, execution and supervisor
generations, operations and escalation. Backwards observed wall time is refused.
Expired controller instances cannot renew themselves. Cancellation detaches the
supervisor loop without releasing execution custody. A fresh directory cannot
replay a policy: its exact root is part of admission. A missing state file behind
an enrollment tombstone requires reconciliation rather than resetting budgets.

## Effects and uncertainty

The **only supported effect** is a bounded durable broker result. Generation check,
permission/dependency checks, result and receipt event are in the same atomic
snapshot replacement with file and directory synchronization. An acknowledged
result is never recomputed as an effect after a lost acknowledgement: an identical
retry reads it back; a changed result refuses. Old generations refuse even if the
same result was previously accepted. Concurrent commit contenders cannot append
two results. A caller receiving an I/O error after rename must inspect; it must
not infer nondelivery.

Policy-owned operation/resource/dependency manifests classify safe work. Workers
cannot label a conflicting operation safe. Imported unknown external outcomes
remain `HELD_UNKNOWN`; operations on the same resource or dependent commissions
refuse with `operation_held`. The snapshot exposes the unresolved operation,
resource and dependency graph. Unrelated replies and independent broker work may
continue under the same authority. There is deliberately no API for guessing an
outcome, clearing a hold, signing, publishing or executing an arbitrary callback.
Actual canonical effects or external services need their own atomic fence at the
point of mutation. A check followed by an unfenced external call is insufficient.

Native Claude/Codex tools and detached descendants do not use this broker.
Incrementing a generation does **not** stop them or prevent their external writes.
If containment/reconciliation cannot establish safe disjointness, affected work
stays held. Provider termination, descendant termination and external-effect
reconciliation remain three separate claims. The prior native negative-containment
evidence still applies; no new Darwin execution was performed here.

## Single-host limits and required integration

Atomic rename/flock and private directories assume a trusted host, same-UID/root
integrity and a filesystem that honors these primitives. This is not survival of
host/storage loss, filesystem rollback or malicious deletion of the entire root.
Filesystem calls and a faulty injected authority adapter are not hard-cancellable.
Nonblocking locks and bounded snapshot sizes avoid a shared callback blockage;
they do not prove availability when the shared storage itself stalls. Native
storage qualification remains separate. A journal is limited to 4 MiB, 128 jobs
and 4,096 events; exhaustion refuses writes and needs explicit evidence-preserving
maintenance, not silent truncation. There is no automatic budget reset, log GC,
policy replacement or root migration. A crash during initial enrollment can
leave a tombstone without state; that fails closed for inspection/reconciliation.

Before production integration, a reviewed controller must implement canonical
assignment/commission validation and revocation serialization, map real effect
paths to enforceable fences, expose journal health/holds/escalation through the
runtime observation model, and qualify startup/custody for its actual provider.
A broker result is not proof of canonical task completion or a native response.
The existing organization/project topology remains one Architect and project
Principal/Steward/Sparring/M Masters. No staffing, rotation, native settings,
legacy work dispatch, live binding, or publication route changes in this patch.

## Smallest Operator-controlled bootstrap

The existing Operator trust anchor can authorize a reviewed controller independently
of the expired Principal. However `runtimecutover.Approval` currently accepts only
`apply`, `restore-old`, and `resume-candidate`. It is not an installed standing-policy
admission route; those actions must not be repurposed as one.

The smallest outstanding bootstrap is **one independently reviewed admission of
an exact standing policy and its protected controller/authority adapter**, using
the existing Operator-controlled trust mechanism. Its reviewed integration must
add a narrow policy-admission disposition or equivalent protected installation
step; it must not require the failed seat to approve, change the trust anchor,
or introduce another approver for every routine failure. This candidate supplies
no installer, signer or self-admission operation. Qualify the canonical adapter
and actual effect/provider boundary before presenting executable live inputs.
The decision now is whether to admit that bounded integration scope after review,
not permission to run this staged candidate today.

Exceptional live repair, native venue admission and publication remain distinct
prerequisites. The held custodian coordination request was not resent; no signing
keys or live authority were used. The frozen publication proposal is unchanged.
