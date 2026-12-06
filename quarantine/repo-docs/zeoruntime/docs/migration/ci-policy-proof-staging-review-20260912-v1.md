**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HANDOVER

# Independent exact-C proof staging review

Reviewed all six changed files at product
`e111491a04de3c04958a49011a431a56df4c0503`, plus the exact two-file expiry correction
`1882a2d8245b9ea07b961f8d2cc3a3f67f503a72`. Read the existing preparation,
signature/plan, target-tree, provider request and immutable-write dependencies.
This does not implicitly review the intervening credential-role change
`a632b58` or the permanent caller's pending-attempt implementation. No candidate
execution, build, test, provider call, signing or installed mutation occurred.

Verdict: the bounded proof operation preserves create-only scope and separates
proof publication from policy activation. One expiry gap found during review is
closed in source by `1882a2d`. No other blocking source defect was identified in
this reviewed operation. Actual provider and caller-custody qualification remain
necessary; authored model tests are not live GitHub receipts.

## Expiry finding and correction

At `e111491`, `stageApprovedProof` called `PreparationRequirements` twice, but
that routine checked time before its target, lineage and ref reads. A slow final
provider read could cross the approval expiry and still reach the mutation.
This is an ordinary elapsed-time counterexample, independent of hostile custody
mutation. Review reported it before qualification.

`1882a2d` adds fresh `ValidateCIPolicyPreparation` after all those provider reads
and immediately before dispatch. The new test advances the injected clock only
after the second/final preflight ref response and asserts exactly two reads and
zero mutation attempts. The expected result is independently determined by the
signed validity window. Existing read-only reconciliation after expiry remains
unchanged. This closes the identified client-side gap; it does not claim an
atomic server-clock expiry condition or prevent ordinary time passing in flight.

## Authority and exact write scope

`StageApprovedProof` consumes the signed plan and exact-target approval as values.
`PreparationRequirements` verifies their signatures, trust, validity window,
target's exact sole parent/tree, policy-only changed source and accepted prior
lineage. The protected branch must still equal B and the approval tag must be
absent. Neither API opens or recreates the signed original host `Plan.Directory`.

The operation derives only `refs/heads/zeo-ci-policy-proof/<signed nonce>` and
submits one GraphQL `updateRefs` entry: exact C, all-zero absent-ref preimage and
explicit `force:false`. The transport recognizes the exact query/mutation and
checks installed repository ID, lowercase 48-character nonce, matching proof/tag
nonce for reads, one update, nonzero full target OID and the reserved proof
namespace. Protected-branch or approval-tag updates, a nonzero preimage, extra
updates, missing force and forced writes refuse. The engine's independent signed
target validation supplies the authorization that the transport shape alone
cannot infer from an arbitrary OID.

An existing exact proof ref returns observed STAGED without another mutation;
a different target or type refuses. A racing proof creation is protected by the
absent-ref comparison. Preliminary observations do not fence unrelated changes
to B: if B changes during proof creation, the branch may remain as an inert proof
ref and readback reports BASE_CHANGED. No protected ref is overwritten. Presence
of this proof branch does not create an accepted policy tag or lineage; final
activation still requires its separate checks and atomic branch/tag transaction.

## Uncertainty, durable local intent and read-only recovery

| Situation | Reviewed behavior |
| --- | --- |
| Local first attempt | `StageProof` loads canonical local artifacts, takes the existing directory lock, rechecks plan/approval equality and writes immutable intent before submission. |
| Provider failure or lost/malformed response | Stage returns UNKNOWN/error; intent remains. It does not turn absence of response into success. |
| Unresolved local intent and no observed ref | A later StageProof attempt refuses before another provider mutation. NOT_OBSERVED is not retry permission. |
| Exact ref observed after a lost response | Reconciliation is read-only; a subsequent local bookkeeping call can observe it and write immutable completion without resubmission. |
| Conflicting ref, changed base or approval ref present | Explicit conflict/state is returned; no forced replacement, cleanup or activation is attempted. |
| Expired signed approval | New staging is refused; ReconcileApprovedProof still validates durable signatures and target then observes refs, without opening the original host directory. |

The pure value API deliberately does not own attempt storage. Its permanent
caller must first durably record the exact plan/approval attempt in admitted
private custody and route every unresolved attempt to reconciliation. Repeatedly
calling StageApprovedProof after an unknown-before-effect result would otherwise
submit another create-only request. This is an explicit integration dependency,
not a property supplied by its method name. No absence-based automatic retry or
candidate-selected artifact inventory is admitted by this review.

Completion and intent use the existing immutable artifact writer. An interruption
after writing local intent but before provider submission leaves an unresolved
attempt; it safely refuses automatic resubmission. No attempt counter or original
signed authority is rewritten to turn that state into a fresh operation. The
broader custody model remains the trusted, quiescent Operator/publisher boundary
from the preceding engine reviews.

## CLI and artifact transport

The new `ci stage-proof --backend git-policy` branch requires a pinned approval
and exact Operator authority reference, loads fixed installed admission and calls
the real local staging API. `ci reconcile-proof` calls the read-only companion.
Both participate in the existing live CLI refusal of caller-selected trust.
The added CLI test checks that refusal; it does not execute a successful installed
CLI/provider sequence. Existing per-provider requests retain a 30-second context
and bounded response decoding.

The same change admits GET-only same-repository Actions artifact listing and
positive-ID ZIP download routes. It adds no artifact upload/delete or alternative
API host. A downloaded artifact is transport data: its name, workflow result or
availability cannot replace signed authority and pending-custody validation.
Actual pinned `gh` download behavior, redirects/binary transfer and the permanent
carrier's bounded parsing must be qualified by their owning caller path.

## Evidence reviewed and remaining observations

Read tests for successful stage/replay without activation followed by independent
activation; existing/racing proof collisions; stale/racing base and tag presence;
unknown outcomes before and after effect; no retry after unresolved intent;
copied authority with deleted original directory; expired read-only reconciliation;
signature tampering; exact mutation and artifact read transport scope; and the
new final-preflight expiry control. The injected provider distinguishes attempts,
successful writes, protected branch, proof refs and activation transactions.
Those are meaningful source-written controls, not execution receipts.

Principal must bind isolated results to the integrated exact source, inspect the
permanent caller's durable attempt/reconcile route and qualify real scoped proof
creation followed by hosted exact-C checks. No proof-ref deletion is implemented
or authorized here; any later cleanup needs its own bounded authority. Workflow
installation, publisher/reader credential roles, preparation registration, old/new
union verification, activation and forward rollback remain separately observed
steps. This review does not mark H1 or the runtime migration operationally closed.
