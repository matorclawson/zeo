---
design: independent-static-site-signers-v1
project: pomar
genre: design
created: 2026-10-13
status: OPEN
---

# Independent static-site result signers

2026-10-13. POMAR proposal for ZeroEmployee/ProfRod/Runtime/Architect review.
Requested by ZeroEmployee SOW22 at1d15dbea and ProfRod Council design181.
Current source8077806d and installed2195 use one Config.Signer for all terminal results;
physically distinct site signatures are UNSUPPORTED today. No implementation/provisioning
or production adoption is claimed by this design.

## Recommended source increment

Keep one manager and one authoritative host resource accounting boundary. Add an
owner-configured result-signing profile map, with per-class selection bound to the fixed
site/mirror/source reachability policy/command/output inventory. Configure ProfRod's
existing class explicitly to the preserved existing physical key. ZeroEmployee's proposed
class selects a separately generated physical Ed25519 key with independent retained public
recipient binding. No default fallback from an unknown ZeroEmployee profile to ProfRod.
Reject missing/mismatched profiles and equal public-key fingerprints before admission.

Only trusted owner configuration selects a signing profile; request JSON/guest environment,
repository code, class name alone or claimed public-key ID cannot select/read a key.
Keys stay under the existing owner's private custody with strict regular-file/mode/UID
checks and atomic loader validation. Public records contain only independently retained
public key/ID/policy bindings. No new private key is created, read or copied in this work.
Runtime code-signing certificate093e02c5 is unrelated to result Ed25519 custody.

At admitted intent, snapshot the selected profile version/ID/public-key fingerprint and
immutable repo/commit/tree/class/command/input/output/tool bindings. The terminal path signs
ORIGINAL canonical document bytes with that selected signer; it must not reselect from a
changed current class configuration. Persist signer/profile custody identity before launch.
If the old signer is unavailable at completion, report incomplete result rather than
silently signing with another key. Retain keys needed by nonterminal admitted custody;
old terminal results require only their independently retained public keys.

Existing ProfRod signed document bytes/signatures/key ID and validation remain unchanged.
Historical GET/result replies use stored original bytes and their retained signer ID,
not whichever global signer happens to be current. Existing GET/signing-key remains the
explicit legacy manager/ProfRod key for compatibility, never a discovery alias for all sites.
New profile-specific public-key lookup needs versioned responses and class/principal-scoped
authorization; callers supply an independent expected key, never trust lookup as its own pin.
An explicit additive result signing-profile binding can be versioned for new static profiles;
do not rewrite prior result documents or silently change the existing result schema.

## Resource and static-profile boundary

All site classes share manager aggregate CPU/memory/disk claims and their configured
per-class ceilings. A new signer is not a second host budget. Native/retained workloads
must join the provider's authoritative claims under the Runtime scheduler contract before
claims become host-wide. No extra manager assumes the same available budget independently.
Runtime owns placement, authenticated seat/SOW provenance, provider enrollment and fairness;
Pomar owns per-host claim/start/reconcile/log/result/custody and schema implementation.

ZeroEmployee source remains unmerged PR2 at9f48c40f7092c5ec0f09cddb226aed2f4c6cefe4,
five-file built-ins-only static export, no production readiness inferred. Owner preparation
must name eventual approved golden main, exact gate/export argv, five-output paths and
inventory/artifact digests, source/input policy, local tool/helper/kernel/image/rootfs pins
and immutable environment. Unknown pin values remain missing, not borrowed from ProfRod's
SSR class. No target/VPS/controller/issuer/actuator capability follows from a static receipt.

## Acceptance before provisioning/adoption

- Synthetic keys A/B: every site accepts only its independently pinned signer and exact
  profile, even when every other valid source/output binding agrees; cross-site signatures
  fail in both directions. Shared physical keys are rejected during configuration load.
- Unknown profile/caller/retired class, profile substitution, source/argv/output mismatch,
  key symlink/mode/owner error and missing signer refuse without launch or credential output.
- Original-byte verification survives result retrieval, read-only fd3 consumer snapshot and
  stored old ProfRod receipts; edited/re-encoded bytes cannot be substituted after verification.
- Restart/config change preserves nonterminal signer binding and terminal original bytes;
  missing custody is explicit incomplete, never new-key re-signing or duplicate execution.
- Two independent fitting classes coexist and competing resource claims cannot oversubscribe.
  New static output is copied out with bounded names/size/hash, not deployed from a checkout.
- Real receiver test adopts the actual new independent public binding and cross-rejects the
  preserved ProfRod key after source review, owned provisioning and immutable tool qualification.

Sequence: POMAR source/profile proposal review → isolated source implementation and gate →
Architect's concrete privileged provisioning plan with Runtime enrollment → independent
public-key retention and qualified producer/consumer receiving proofs → one justified static
release attempt. This is a new producer capability, not a reason to rotate the ProfRod key
or use its fixed65020 caller for another site. ProfRod owns shared consumer implementation;
ZeroEmployee owns source/inventory; source review alone does not admit either target.

## Consumer feedback carried forward before source implementation

ProfRod SOW294 ans439ea0e84d086c7b supports the direction as a proposal only.
The new static signing-profile/version binding must be INSIDE the signed original
document; absent, unknown and substituted bindings fail. Retain old ProfRod schema
and bytes unchanged. Freeze exact site/profile, independent public key, repo/main/
commit/tree/class/argv/input/output/tool policy before receipt acceptance.
Atomic owner configuration loading, stale config, terminal completion concurrent
with reload and missing-key completion without fallback require explicit tests.
The Mac503 fd3 pass below does not substitute for receiver account/caller adoption.
Static public acceptance, first-install public-pending and accepted-predecessor
rollback remain target consumer obligations; no target permission is created here.


## Schema completion appended 2026-10-13

The original draft body and timestamps above are retained. This comparison is
a proposal only; it changes no implementation, owner binding or adoption.

QUESTION: How should physically distinct site result keys share authoritative host accounting?

APPROACHES:
- name: One manager with owner-only per-profile physical signer selection
  evidence: Config.Signer is currently global; the requested static consumer must cross-reject distinct physical site keys
  tradeoff: Requires producer source and custody approval, but preserves one host resource authority and historical ProfRod bytes
- name: Separately qualified signer or manager custody per profile with joint capacity enrollment
  evidence: Signing DESIGN02 notes that separating a signer UID narrows key exposure but does not itself prove honest execution or issuance
  tradeoff: Can separate custody if the commission requires it; needs explicit issuance boundary, receiving proof and shared resource claims

NOT DECIDING HERE: privileged provisioning, actual source approval or receiving adoption, changes to existing keys/services/callers, paid or live jobs, and production deployment/rendering.
