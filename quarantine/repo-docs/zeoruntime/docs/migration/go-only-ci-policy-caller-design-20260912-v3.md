> 2026-09-19: Historical design/evidence below. Its runtime Actions gate and automatic hosted-trigger instructions are superseded by [the Woodpecker CI policy](../ci-gate.md). Historical results and unrelated repository policies are unchanged.

**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HANDOVER

# Caller integration and explicit preparation custody

This additive revision records Principal directions after v2 and the resulting
implementation. SOW33 remains the charter. No credential, installed admission,
pending preparation, workflow publication or CI activation was performed.

Production callers and the administrative engine share
`runtimecutover.LoadCIPolicyAdmission`: fixed root-owned
`/etc/zeo/ci-policy-admission.json`, or the fixed Application Support path on
macOS. It admits the established Operator key, repository identity/genesis/outer
floors, bounded GitHub transport and private credential configuration, the caller
proof configuration pin, and private coordinator state directory. Gate proof
configuration cannot substitute another trust/key. Every provider request checks
the fixed registry, anchor, transport and configuration custody again. Runtime
publication retains App4796237; org publication retains Actions15368. The native
`macos-unit1` Actions15368 floor remains independent.

The registry currently admits one repository per installation. Principal accepted
that limit for runtime bootstrap. Separate qualified workflow installations can
admit another repository; this patch does not create a second trust root or
silently reinterpret the record as a fleet registry.

The installed `DeliveryPolicy` and `FleetCIPolicy` have an optional
`ci_policy_admission` pin. Omission preserves historical serialized bytes. When
present it must match the fixed registry's caller pin; neither missing admission
nor invalid source policy falls through to the old outer receipt publisher.
Runtime plans are selected against actual source policy before local Prepare or
fleet freeze. Separate native/unrelated historical plans retain their existing
path. Enrolled publication invokes the shared verifier. Hosted mode can be driven
without a local request by the coordinator CLI.

`ReceiptWithPublicKey` reuses existing receipt/recovery/log validation with an
external public key. It never initializes a store or reads/creates a private
signing key. The live request inventory selects the newest matching request;
failed or incomplete newer work prevents an older receipt from becoming proof.
The admitted App producer includes the actual signed receipt and its digest in
the exact-source check attestation. Remote Actions consumption verifies the
App/context/source/success and attestation linkage, then independently verifies
the receipt signature, plan and source. Candidate artifact subsets cannot claim
to be the complete live inventory.

The publisher reads back source/context/App/status/conclusion and the complete
binding. A refusal replaces an earlier success for the same source with failure;
an error alone is not allowed to leave stale green. Truncated check inventories,
conflicting publisher ownership and changed readback refuse. The default-branch
coordinator's own job result is never the candidate outer result.

## Pending preparation record

Principal explicitly approved a pending record keyed by repository and exact C
inside fixed admitted coordinator state custody. `register-preparation` consumes
the SHA-pinned original canonical signed approval, validates actual exact-target
preparation requirements, then writes a create-only canonical record. The record
carries the original approval plus digest, repository and C. It is never inferred
from an absent tag or a candidate-selected artifact inventory.

Publication/discovery polls choose a route from this explicit record before
verification. Missing record means acceptance only. Existing record requires
matching bytes/digest/source/trust; preparation rechecks signature, expiry,
current base, predecessor lineage, target/tree and absent approval tag through
the shared engine. Repeated registration of identical bytes is idempotent;
different bytes conflict. Expired/stale/malformed records refuse and cannot
resurrect preparation. After independent proof that its exact policy was
activated, acceptance proceeds and the immutable record remains audit evidence.

State IO uses a held directory descriptor, nonsymlink private regular files,
exclusive temporary creation, file sync, create-only link publication and
directory sync. The final pathname must still identify the held directory.
Unrelated files are never overwritten. Interrupted temporary files are inert.
The directory's stable root/publisher ownership comes from fixed admission;
same-UID hostile mutation is outside that stated custody boundary. Canonical
records and signatures still reject malformed or substituted content.

## Concrete CLI and workflow bootstrap contract

`zeo ci policy-gate resolve|verify|publish|publish-receipt|coordinate` uses fixed
admission. `register-preparation --file ... --sha256 ...` is the one explicit
pending-record submission route. `coordinate` discovers exact protected-head and
open same-repository PR source OIDs directly, independently of receipt existence,
and publishes each required result. No repository variable selects its provider.
An optional `--expect-admission-sha256` asserts the separately qualified caller
configuration digest; it cannot choose a replacement authority.

`render-workflow --file <reviewed deployment JSON>` emits a concrete coordinator
only after real repository, commit-pinned reusable workflow, admission digest,
trigger names and explicit secret references are supplied. There are no invented
qualified IDs. Generated workflow_run, scheduled and manual invocations always
run the coordinator and serialize it; candidate source is not checked out or
executed by that coordinator. The admitted reusable workflow must implement the
published input contract: assert repository and admission digest, register any
explicit base64 canonical approval after digest/signature validation through the
CLI, then run `coordinate` with the established publisher credential. Approval
inputs are data and must be passed via fixed files/environment, never interpolated
as shell code. Persistent coordinator state must be the same admitted custody
across invocations; an ephemeral runner directory is insufficient.

Bootstrap still requires independent qualification and actual artifact IDs for
that reusable workflow/verifier and hosted inner workflows, installation of fixed
admission/credential/state custody, and replacement/retirement of legacy outer
workflow aliases before policy activation. GitHub context/App alone cannot enforce
workflow identity: trusted workflow-blob publication admission remains essential.
Hosted inner qualification must prove it tests the declared exact source. Existing
active workflow files were not activated or replaced using fabricated pins.

Source-written tests cover shared trust/key refusal, missing enrollment refusal
before legacy reads, real publisher invocation/readback, stale-green replacement,
external receipt signer and recovery/log semantics, remote receipt linkage,
pending expiry/base/replay/forgery/symlink/directory replacement and fixed verifier
workflow rendering. Principal must run isolated package and full gates; no host
candidate execution occurred. H1 is not operationally closed until qualification,
installation and the real prepared-C activation rehearsal complete.
