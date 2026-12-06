**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HANDOVER

# Independent hosted attempt correction and local producer review

This is an append-only follow-up to `ci-policy-caller-review-20260912-v2.md`.
Exact reviewed correction: `19309445deb0b84202be697fade77bd9c76ccf3e`, followed
by the actual-caller expiry correction
`620abf6ffbc279f7be36d98a2adfc76f277a8f1a`. The separately owned local producer
was read at imported commit `fcd68a7daa81d9936c7682f84f89e6416e000d64`, with its
report at `b71bd5141102d98a63002b5c57d07dba62c7f9e7`. These are product commits.
No candidate execution, build, test, credential access, signing, network provider
operation or installed mutation occurred during this source review.

Verdict: R3, R4 and R5 have concrete source corrections at these revisions. This
does not constitute an observed hosted deployment, a passing isolated receipt or
permission to install authority. The actual generated shell/root CLI boundary,
release artifact producer and provider bootstrap still require qualification.

## R3 — root staging and anchor publication corrected

`reusable_workflow.go` now invokes `install-hosted-anchor` under root, then decodes
envelope and original approval data through root-owned `/etc/zeo/incoming-*.json`
files and sets mode 0600 before the real CLI reader opens them. Root-owned mode
0700 `/etc/zeo` prevents the original runner-owned ancestor mismatch. The reader,
signature and original approval digest checks remain intact.

`InstallHostedAnchor` accepts only Linux UID0 at the fixed qualified executable
path, validates root-owned ancestry and the supplied base64 Ed25519 public key,
then uses held-directory create-only publication. Different existing bytes refuse;
the same canonical key is idempotent. It creates no private key and no longer
depends on an unprivileged existence probe beneath an inaccessible directory.
Protected bootstrap input must still carry the independently established anchor.

The new test `TestRootApprovalReaderRejectsRunnerCustodyAndAcceptsPrivateStaging`
in `internal/cipolicygate/envelope_test.go` explicitly skips unless effective UID
is zero. It chowns one temporary ancestor to UID12345 and proves reader refusal,
then accepts identical root-owned private data. It does not run the CLI or shell.
A suite running as nobody cannot count this test as executed. The Principal has
commissioned a separate throwaway Linux UID0 instrument for actual generated
shell/CLI installation, synthetic signed authority, different-anchor refusal and
runner-owned path refusal. Fixed system paths must exist only inside that venue;
no host authority, keys or sockets are required or implied.

## R4 — remotely recoverable markers now precede proof effects

`ReserveHostedProofs` validates the admitted current workflow/repository/blob and
immutable reusable identity, requires first attempt and exactly one in-progress
run, locks private custody, and writes attempt markers before producing a ticket.
The ticket binds run, repository, selected sources and exact exported snapshot
digest. An existing marker never becomes a freshly selected source.

The renderer now exports and uploads the immutable snapshot before invoking
`SubmitHostedProofs`. That operation independently revalidates the current sole
producer, requires exactly one matching non-expired artifact, verifies archive
size/digest and its single regular member, then compares both the ticket digest
and exact current canonical snapshot bytes. It durably records ticket consumption
before any staging call. A partial loop or unknown result cannot consume it again.

Snapshots contain original signed records and attempted-source markers, excluding
the private ticket and its consumed record. A fresh runner cannot recover first
submission capability: restoring an attempted record and reserving again selects
no new source. Subsequent observation remains read-only even for NOT_OBSERVED.
The caller refuses direct StagePendingProof when artifact custody is configured.
Restoration rejects a encountered rerun before falling back; reserve/submit also
require current run_attempt equal one. The reviewed counterexample in R4 is
therefore blocked independently at restoration and current submission admission.

This is conservative: a crash after reservation but before effect can leave a
never-submitted attempted record. It requires a new separately signed preparation
to obtain another attempt, rather than guessing whether the old request arrived.
Remote artifact retention and provider metadata availability remain operational
requirements; absence or ambiguity does not become fresh empty state.

## R5 — library and actual caller reconciliation corrected

`1930944` introduced `readPendingRecord`, which checks canonical original bytes,
source/repository/trust/digest and durable signature without granting current
publication authority. It corrected StagePendingProof but initially left both
CLI stage-pending and the hosted loop behind a current PendingApproval prefilter.
That residual was reported during this review and corrected in `620abf6`.

CLI stage-pending now invokes the durable operation directly. Hosted submission
reads durable records first; ticket-selected fresh submissions still require
current PendingApproval, whereas other sources must have an exact matching
attempt marker and can only reconcile. The added hosted regression restores an
attempt, advances expiry and changes the base, reserves zero fresh sources, then
asserts zero stage calls and one reconciliation through SubmitHostedProofs.
Non-STAGED observations remain unsuccessful outcomes, not publication success.

## Local exact-C receipt producer integration

`internal/delivery/ci_policy_pending.go` and `internal/service/local_ci.go` now
connect registered preparation discovery to actual daemon request execution and
receipt publication. Installed admission fixes the live root; matching fleet
enrollment takes precedence over delivery fallback, with ambiguity refused.
Artifact restoration must succeed before local discovery. The artifact-backed
path calls ReconcilePendingProof only; persistent local-only custody retains the
durable StagePendingProof path. Current preparation validity remains required
before producing new execution requests, which is separate from expired audit
observation.

Every local receipt contract in the old/new required union must match an admitted
and currently installed plan digest, repository, context and fixed publisher.
Missing plans refuse before source fetch/enqueue. FreezeFleetSource obtains exact
C and B; authority and complete plan selection are rechecked after acquisition.
Requests bind plan/source/base and generation policy1, deduplicate on later polls,
respect installed bounds and clean temporary acquisition data. Source-written
tests include actual local Git bundle head/base/content checks, union selection,
deduplication, stale authority during fetch, bounds and no artifact-backed stage.

The daemon runs these requests through the existing execution path and excludes
them from generic single-request publication. The permanent publisher verifies
signed live receipt inventory and emits all distinct union contexts. It uses
contents-read credentials for source acquisition and checks-write credentials for
publication; candidate plans do not select credentials or install executor plans.
An Actions-owned outer publisher remains with its hosted coordinator. Source tests
and these data-flow connections do not establish real credential/provider behavior.

The Principal owns exact integrated-source isolated receipts, concrete release
artifact production, root bootstrap qualification and eventual live activation.
No earlier passing receipt is transferred to these new revisions by this review.
