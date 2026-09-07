**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** Implemented recovery unit; full restoration HELD

# Pending console cancellation and reservation recovery

The Operator reaffirmed Judge Dredd authority: Principal decides and executes
restoration work directly. Both prior reviews accepted the console increment at
0daebe35; those full reviews are retained below as the scope baseline, not as
acceptance of this NEW cancellation unit. PR89 merged at c5b649d. PR90 subsequently merged native console observation work
at 91da4f8; the pending-cancellation branch integrates that trunk in 94ee8896.
The patch below uses 91da4f8 as its base and isolates the ten-file cancellation
change. Complete current source also includes the newly landed observation code.

## Concrete operation

`zeo terminal cancel-pending --runtime-root /absolute/private/runtime --id launch-id`

The prior runtime reserved every target/workspace forever, including failed
unactivated launches. A timeout or lost challenge therefore could not be recovered
with a new launch ID. This unit introduces explicit pending cancellation. It
appends CANCELLED using the same cross-process journal lock as Redeem. Eligible
states are INTENDED, TARGET_RESERVED, CHILD_STARTED and RECOVERY_REQUIRED only
when activation verification and provider evidence have never been recorded.
Expiry does not prevent cancellation. If activation wins first, cancel refuses.

Cancelled IDs and nonce hashes remain permanently reserved. Only target/workspace
claims may be reused by a fresh ID/spec/nonce. Same-ID retries cannot respawn;
late old Advance and Redeem operations refuse. Generic Advance cannot bypass the
special cancellation method. Journal replay verifies the transition and empty
prior activation/provider evidence. Repeat cancellation returns the same event.
The API clears cached pending nonce/proof after a successful or replayed receipt.

This is revocation of pending permission, not physical cleanup. No process, pane,
session, checkout or organizational binding is signalled, deleted or adopted.
A late old tmux creation may finish, but its cancelled child cannot activate. An
occupied target still causes the normal new-session refusal and is preserved.
Post-activation histories, including stopped providers, retain reservations and
need the subsequent explicit stop/recovery unit. Cancellation grants no authority.

The API uses the existing authenticated same-UID operator-socket boundary, not
per-seat effect authority. It is explicitly operator-invoked. Unknown fields and
nonce/spec parameters refuse. A cancelled status is NOT_ACTIVATED, never a false
running or identity-verification claim.

## Behavioral evidence

- Cancellation of each pending state after expiry; fresh target/workspace reuse;
  permanent old-ID and nonce refusal; replay without another event.
- A specifically unexpired nonce with valid timestamps/proof still cannot redeem
  after cancellation, and a late old launcher cannot advance.
- Cancellation racing Redeem across separate Store instances: exactly one winner
  in each of 32 trials, with the final state CANCELLED or ACTIVATED.
- Activation and post-activation recovery/stopped states refuse cancellation and
  retain their reservations.
- Injected write/sync/link/directory-sync errors: before linking, the prior state
  and reservation remain; after linking, committed cancellation is reconciled,
  old redemption refuses and a fresh reservation succeeds. These are injected
  error returns, not a separate SIGKILL at every filesystem instruction or a
  power-loss durability proof. The broader crash matrix remains open.
- Real authenticated Unix socket cancellation, idempotent receipt, cache clearing,
  invalid-parameter and unauthenticated-call refusal, and unchanged caller process.
- Both live canaries seed a pending predecessor with the exact target/workspace,
  cancel through the actual clean binary CLI twice, verify one durable event, then
  successfully launch a fresh console. Cancellation of the active provider is
  refused and its exact record/process stays unchanged. Existing reconnect,
  coordinator SIGKILL, no-respawn and Principal-preservation checks still run.

The full local gate is rerun after integrating trunk, including the additional
unexpired-nonce regression. Final CI checks cover the complete submitted tree.
Both canaries use a clean binary at that same head. All logs are embedded;
source offsets/hashes are checked against the Git objects.

## Deployment and remaining work

Older runtime readers do not understand CANCELLED and fail closed. Do not mix
old and new binaries against a journal containing this state; the production
cutover/rollback gate must account for journal compatibility. Tests and canaries
use isolated journals; no production actor or journal was changed here.

Next work remains post-activation stop/recovery, complete crash/acknowledgement
coverage, actual provider and transport/authentication evidence, and controlled
cutover with rollback/bridge parity. The historical Claude login checkpoint is
still a credential fact to resolve, not an execution-permission request. Pending
cancellation makes the pre-activation reservation recoverable without pretending
those other gates are complete.

Review focus: cancellation versus redemption atomicity, replay/reuse fences and
preservation of active or unknown processes. The decision is already filed in
SOW-21 under the Operator's standing execution authority. GitHub's separate
required-review/check rules remain platform constraints on integration.

Automatic merge was attempted and GitHub refused because it is disabled for the
repository. The current account has WRITE permission; it cannot change that
setting or satisfy the one-separate-approval rule itself. This is a platform
constraint, not a renewed request to authorize implementation.
