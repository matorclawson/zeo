**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HANDOVER

# Permanent CI policy caller implementation checkpoint

Supersedes the caller deployment choices in v1, following Principal direction.
SOW33 remains the charter. This checkpoint is implementation, not activation or
qualification of an installed verifier. No candidate build or test ran on host.

The production shape is an independently admitted, commit-pinned reusable
verifier workflow called by a default-branch trusted coordinator. The coordinator
handles candidate commits and artifacts as data. Its own default-branch job
status does not prove candidate success: publication explicitly names and reads
back the candidate source SHA, required context, and established App publisher.
No self-hosted runner installation or fabricated qualified digest is introduced.

The qualified caller pins admission bytes containing repository node ID/name,
protected ref, genesis, permanent outer identities, hosted workflow identities,
local plan digests and receipt public keys, and the established Operator public
key. The candidate cannot choose either admission digest or verifier revision.
Missing policy/approval never falls back to a repository variable. Admission and
verifier changes require the existing independent source-publication review of
their workflow blobs; Actions context/App identity alone cannot prove the trusted
workflow ran. That publication admission is a concrete bootstrap prerequisite.

`internal/cipolicygate` now implements acceptance and explicit exact-target
preparation routes using the real `runtimecutover.CIPolicyEngine` interface.
Preparation verifies every returned old/new inner requirement; it cannot be
selected automatically by an acceptance failure. A successful binding includes
repository identity, exact source, policy digest/generation/provider, phase,
permanent context/publisher and every verified proof.

Hosted proof reads the check inventory, joins its check-suite ID to the workflow
run, fetches that run independently, checks repository node ID and source,
checks workflow ID/path and the workflow blob at that exact source, and checks
the pinned reusable-workflow reference and SHA. Truncated inventories, ambiguous
checks/runs, skipped/neutral/cancelled/pending outcomes and identity mismatches
refuse. API details were checked against the official
[workflow-runs API](https://docs.github.com/en/rest/actions/workflow-runs).
Provider transport is repository scoped, bounded, and refuses redirects; the
policy reader adapter cannot execute shell commands or administrative API calls.

Local proof verifies the independently pinned Ed25519 receipt signer, exact plan,
source, repository, successful exit and receipt identity. Before reading a receipt
it selects the newest matching request from the trusted live inventory. A newer
unfinished or failed attempt cannot fall back to an older successful receipt;
equal-time ambiguity refuses. Candidate-selected artifact bundles cannot establish
inventory completeness. Remote Actions consumption must instead verify the
exact-source inner result and immutable receipt linkage published by the already
admitted App4796237 producer, whose qualified path enforced latest-request and
policy/plan binding. It must not invent a second arbitrary inventory authority.

The direct live-inventory adapter accepts the existing `ReceiptWithDigest` read
surface; it also independently checks the externally pinned receipt signature.
No key generation is part of this package. The concrete production store's
credential-free read behavior remains a caller integration obligation.

Tests cover substituted source/publisher/workflow/blob/reusable identity, missing
or duplicate proofs, incomplete preparation union, no variable fallback, malformed
authority, signature/outcome/plan refusal and newer unfinished request dominance.
Tests are source only until the Principal runs the isolated venue.

Remaining H1 work: qualified caller CLI and templates, production App publication
admission/enforcement, remote admitted receipt-attestation consumption, independent
hosted coordinator wake-up, and isolated behavioral qualification. Existing live
workflows and installed authority are unchanged. This checkpoint does not close H1.

An independent engine finding was sent to the engine owner: restoring an old
policy blob after a newer generation could pass an introduction-only ancestry
test. The owner is adding ancestry-path preservation checks and constructed
history controls. The caller cannot repair that issue with a largest-generation
heuristic because legitimate historical builds must remain valid.
