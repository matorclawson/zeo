**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Independent hosted caller and attempt custody review

Frozen source: `e6e5a24512ed108decd34f89fbe4c3d0920f1e56` in the product
repository. This supplements `ci-policy-caller-review-20260912-v1.md` and
`ci-policy-proof-staging-review-20260912-v1.md`. The review includes the caller
integration of the `22bf745` evidence corrections, `e297552` credential-role
separation, `c0def08` proof staging and `5496852` final expiry check. Later dirty
worker edits are excluded. No candidate execution, build, tests, credential
access, signing, provider calls or installed mutations occurred in this review.

Verdict: the previously missing reusable implementation now exists and invokes
real installation, restoration, registration, proof staging and publication.
Three concrete caller defects prevent acceptance of this frozen source. The
owner has acknowledged corrections; this document does not grade unwritten or
unqualified fixes. It grants no host, workflow, credential or activation authority.

## R3 — generated runner inputs cannot cross the root custody boundary

`internal/cipolicygate/reusable_workflow.go:106` decodes the envelope into
`$RUNNER_TEMP/caller-envelope.json`, then invokes the CLI as root with that path.
`cmd/zeo/ci_policy_gate.go:61` calls `runtimecutover.ReadRegular`, whose anchored
directory validation admits root or effective-UID ownership. Under sudo, the
runner-owned ancestor is outside that contract. Original approval registration
has the same error at renderer lines 131–132: its root CLI consumes a pinned file
through the same custody machinery. Hash correctness does not fix ownership.

The bootstrap's unprivileged `test ! -e` at renderer line 103 also runs after
`/etc/zeo` becomes root-owned mode 0700. It cannot distinguish absence from denied
traversal; it does not establish the claimed absence before `sudo tee` writes the
key. Perform the guard and create-only publication in the root operation.

Required correction: decode incoming data into root-owned private staging and
retain strict path/ownership validation. Exercise the actual runner-to-root
boundary and existing-key refusal; do not weaken custody checks. The frozen
`envelope_test.go` validates signature/bindings and a private installation seam,
while its renderer test searches strings. None executes this boundary.

## R4 — attempt state can be lost before artifact upload and replayed on rerun

The renderer stages proof refs at line 137, then exports and uploads attempt
custody at lines 148–157. `StagePendingProof` syncs a local intent before its
effect, but a fresh hosted runner cannot recover that local intent after a crash
before export/upload. `RestoreArtifactState` skips every non-completed run and
does not inspect `run_attempt`.

Concrete counterexample: completed producer N−1 contains a signed preparation
without an attempt. Run N restores it, submits with an unknown outcome and loses
its runner before uploading the new snapshot. Rerunning N makes N in-progress;
restoration skips it and accepts N−1. The original approval still validates, so
the newly empty local intent namespace permits submission again. The proof
engine's create-only ref prevents forced replacement, but does not turn this
second submission into read-only reconciliation. An explicit genesis seed has
the same incomplete-run blind spot if the protected branch has not moved.

Required correction: establish remotely recoverable attempted state before any
submission; qualify and read back that exact producer artifact, then consume a
private non-exported single-use submission capability. A restored snapshot must
never recreate that capability. Refuse unsupported reruns and incomplete/latest
producer cases rather than restoring an older authority state. A local producer
rehydrated from the hosted artifact must reconcile only. The owner reports this
design is Principal-approved; its implementation requires separate review.

The frozen transfer test exports only after StagePendingProof returns. It proves
that a successfully transported intent suppresses submission, not that an intent
survives the pre-upload crash. Add the missing crash, rerun, barrier, consumed
capability and restoration controls against the real caller operations.

## R5 — expired attempts cannot reach read-only reconciliation

`StagePendingProof` invokes `PendingApproval` before reading an existing intent.
That function invokes current `PreparationRequirements`, including expiry and
base conditions. CLI `stage-pending` independently applies the same prefilter at
`cmd/zeo/ci_policy_gate.go:116`. An expired attempted preparation therefore fails
before reaching `ReconcileApprovedProof`, although the engine deliberately allows
that read-only operation after expiry.

This is a recovery/observation failure, not extra mutation authority. Read an
existing attempted record using its original canonical signature and binding,
then permit only reconciliation. Fresh reservation and submission must continue
to require current approval/base conditions. Test an expired restored attempt
with a stager that records zero submissions and an actual reconciliation call.

## Properties established by source descent

| Boundary | Concrete implementation | Remaining limit |
| --- | --- | --- |
| Previous hosted-definition finding | Provider inner proofs now require push events and a mandatory immutable reusable reference; wrong-event controls accompany `22bf745`. | Actual provider/run qualification remains required. |
| Local receipt authority | Installed configuration fixes `LiveReceiptRoot`; CLI overrides and mismatched inventory stores refuse. | Source/root pin does not establish an actual live receipt. |
| Signed installer | Canonical envelope binds repository, installed trust/key, verifier and gh hashes, validity window and established-key signature. Private installation keeps existing differing registry authority immutable. | Protected environment, established anchor, release IDs and credential scopes require actual bootstrap qualification. R3 remains. |
| Credential roles | Observation and proof loaders require explicit separate profiles. Observation transport permits only admitted reads; proof adds the scoped stage mutation; neither receives administrative activation/object-creation operations. | Separate credential configuration is not evidence of provider-side scopes. |
| Artifact content | Exact admitted workflow/repository/blob/reusable identity, unique named unexpired artifact, archive SHA and size, one regular ZIP member, canonical snapshot and original signed approval validation precede use. Attempt markers restore before their records. | Latest completed selection is insufficient under R4. |
| Expired audit evidence | Restoration retains signed stale/expired records and reports refused sources; current preparation validation remains separate. | Retention alone does not close R5. |
| Interrupted private publication | Recovery removes only the recognized private two-link same-inode temporary, rechecks both names and held descriptor, fsyncs and requires the surviving single link. Unrelated or additional hardlinks refuse. | This is bounded recovery within principal-owned custody, not protection against unrestricted same-UID mutation. |

Source tests read include envelope substitution/refusal, installation idempotence,
artifact producer/reusable/blob/expiry/content substitutions, retained expired
records, missing latest artifact, attempted-record transfer and recognized versus
unrelated orphan links. These are authored tests, not observed receipts here.
The Principal owns isolated qualification and subsequent concrete deployment
admission. Archive acceptance and installed Python retirement remain separate.
