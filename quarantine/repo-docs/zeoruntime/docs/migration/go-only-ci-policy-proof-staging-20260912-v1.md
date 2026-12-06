**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HANDOVER

# Publish approved preparation commits for hosted proof

Parent reported that isolated request `3723d341...` passed at `906b153`, with log
SHA256 `2dd932c9a5f5962248b38053a238b79025119657b8b7faf0c26724d3d377abaf`, and
integrated the engine through `749db50`. This is parent-reported qualification,
not an additional execution by this stream. The separate caller review then
identified a required producer gap: the prepared source C existed only as an
unreferenced Git object, so push-triggered hosted proof could not run on it.
Principal commissioned the bounded proof-staging operation recorded here.

`CIPolicyEngine.StageApprovedProof(ctx, plan, approval)` verifies the exact signed
plan/approval, current validity window, policy-only target tree, accepted prior
lineage, current protected base B and absent approval tag. It publishes only
`refs/heads/zeo-ci-policy-proof/<signed-nonce>` pointing to exact approved C, using
one `updateRefs` entry with zero `beforeOid` and `force:false`. The hardened
transport accepts that specific query/mutation shape and refuses protected/tag
updates, nonzero preimages, extra refs and mismatched repository/nonces.

Staging does not activate policy or establish accepted lineage. The protected
branch and approval tag remain untouched. The final activation retains its
independent exact-target outer proof checks and atomic branch-plus-tag CAS. A
base change racing the inert proof creation can leave that proof ref present;
readback reports `BASE_CHANGED`. This is not a claim that a preliminary GET can
fence changes to B. No protected state is overwritten, and stale preparation
cannot pass the final activation comparison.

The pure API consumes canonical signed values already verified by the admitted
caller. It does not open, recreate or remap the original host's signed
`Plan.Directory`. Its read-only companion `ReconcileApprovedProof` validates
signed authority and exact target, then reports the ref state. Read-only
reconciliation remains possible after the activation window expires. A caller
must store its attempt/outcome in fixed admitted pending custody and invoke
reconciliation after unknown responses, never automatically restage that attempt.
That pending-record protocol belongs to the separate permanent caller stream.

Local convenience APIs `StageProof(ctx,directory,approvalPin)` and `ReconcileProof`
load the exact local artifacts. Staging writes an immutable attempt before the
provider operation. An unresolved attempt with no observed proof ref cannot be
resubmitted. An already observed exact target returns `STAGED` and completes
bookkeeping without another write. A conflicting proof ref is never overwritten.
CLI commands are `ci stage-proof --backend git-policy` and `ci reconcile-proof
--backend git-policy`; the first requires the exact authority reference and both
use fixed installed admission, with no live trust-file selector.

The runner also admits only same-repository GET `actions/artifacts` and
`actions/artifacts/<positive-id>/zip` for the Principal-approved signed pending
record carrier. Archive output remains bounded by the existing 8 MiB transport
limit. This adds no upload/delete operation and no alternative provider host.
Signature/current-state checks belong to the caller; an Actions artifact is
transport, not authority.

Source-written model tests cover successful stage/replay without activation,
subsequent independent activation, existing/racing proof collision, stale and
racing base, approval-tag presence, response loss before and after effect,
read-only reconciliation, unresolved-intent refusal, copied approval without an
accessible original directory, expiry, tampering, and transport mutation/read
scope. The model explicitly distinguishes ref creation from activation. It is
not actual GitHub provider qualification.

Local checks: formatting, complete diff inspection, explicit-path commits and
`git diff --check`. No candidate execution or provider mutation occurred on the
host. Parent should run the existing isolated runtimecutover and zeo-cutover
package gate on this new exact source and integrate the separate caller wiring.
Actual scoped GitHub proof-ref creation and final branch/tag CAS, with permanent
caller bootstrap, remain required qualification steps.
