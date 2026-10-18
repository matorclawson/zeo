---
design: eng-native-signed-result-v3
project: zero-employee
genre: design
created: 2026-10-16
updated: 2026-10-16
status: OPEN
supersedes_design: eng-native-signed-result-v2
---

# Trusted inputs, tools and network provenance for native signatures

Created: 2026-10-16 · Last-updated: 2026-10-16 · Status: DRAFT; owner binding and implementation held.

sow: zeo-rt#663, design successor to662/661 / PROFROD-SOW-330. This amendment composes with v2's B1–B6 and v1's receipt fields and admission sequence. Council zc-rt662-9e0d-v1 confirms B1–B6; its R1/R2 requirements and R3/R4 recommendations are made explicit below. Earlier documents remain immutable and are not independently current specifications without this amendment.

QUESTION:
Can the designated service/host/release owners and consumer admit trusted source/input staging, privileged-owned tools and bound dependency/network provenance along with the already confirmed signer UID and observation boundary?

APPROACHES:
- name: Trusted service materializes and measures the entire declared input/tool boundary
  evidence: Council R1/R2 identify candidate-writable source and UID504-owned0555 helpers as forgeable despite pinned claims. V2's separate signer does not alone fix those inputs.
  tradeoff: Requires profiles that build from protected inputs with separately declared writable output/cache locations; this is the recommended signed-path admission boundary, not an existing V11 capability.
- name: Accept candidate-owned staging and tool measurements
  evidence: A file owner can chmod and replace0555 files; candidate-owned sources can differ from a claimed commit during execution even if restored before a post-check.
  tradeoff: Rejected as certification provenance. Existing ordinary development remains cooperative accounting and is not retroactively relabelled a signed trust root.

NOT DECIDING HERE:
No account/ownership change, source staging, tool replacement, key creation, service/network mutation, implementation, signature or deployment. This hardening remains separate from today's recovered ProfRod release route. Actual service username/UID, key identity/custody, AF_UNIX endpoint and consumer policy remain UNASSIGNED.

## R1: service-owned immutable source and inputs

The trusted service obtains the exact repository commit and verifies its object/tree identity, then materializes that exact tree with `git archive <commit>` under service-owned custody. It independently verifies archive membership, modes and bytes against the tree, including declared submodule/LFS content or explicit unsupported gaps. It stages and hashes declared inputs itself under their admitted classification. Candidate-supplied tree ids, manifests, source directories or post-run assertions are not evidence of the staged bytes.

The candidate/build UID may read but cannot modify those source/input files or any containing directory. Service hashes them before execution and rechecks them afterwards. It also verifies effective ownership/access and that no admitted writable path aliases, hardlinks, symlinks or mounts into the protected input tree. The build cannot substitute transient source mutations and restore them for a post-check.

Each profile specifies separate writable build outputs, caches and working state. A profile whose commands require writing into the protected source tree is UNSUPPORTED until an exact out-of-tree build mapping or equally strong reviewed filesystem separation is supplied. A writable copy of the source plus pre/post checks is not a silent fallback. Required generated inputs must have their own trusted production/provenance step; undeclared generation or missing objects holds admission.

## R2: toolchain/profile ownership and runtime measurement

Every interpreter, executable, helper, profile/config and transitive tool file bound by the receipt must be root- or signer-owned, with an equally protected directory chain, and not writable by the build UID through mode bits, ownership, ACL or writable aliases. Merely setting0555 on a UID504-owned helper is insufficient because that UID can chmod it. The service measures the exact executable/tool/profile bytes at run time and checks ownership/access before and after. Unsupported transitive resolution, mutable PATH/tool selection or an unbound dynamically loaded component holds admission.

No existing UID504-owned shared helper is promoted into this trusted signed path by a checksum alone. Ordinary existing source qualification receipts retain their narrower historical scope. Any privileged tool ownership migration requires a separately reviewed exact installation/adoption operation; this draft performs none.

## R3: dependencies and egress

The receipt states the admitted egress/dependency policy. An OFFLINE build uses service-staged dependencies whose lockfile/package/object digests are bound under R1, with an independently admitted egress restriction. An online profile must record and verify the actual fetched dependency/content digests and origin/policy under trusted observation, not solely candidate-owned npm output. Unbound live fetches cannot produce a successful signed release. V11 resource accounting is not an egress boundary, and this draft supplies none. Missing network/dependency observation is an explicit unsupported profile, not an assumed offline claim.

## R4: operational bounds and key handling

The key is excluded from backup and indexing (including Time Machine and Spotlight) under the host owner's measured policy, or lives in an owner-supported credential store with equivalent documented custody. Only the admission service's explicit native peer-identity allowlist may request finalization; a seat name or arbitrary local role is insufficient. AF_UNIX requests have an admitted maximum encoded size and rate/concurrency bounds, with bounded durable replay state and fail-closed malformed/flood handling. Actual limits, peer UID/parent binding and endpoint ownership are owner facts to pin, not invented defaults granted by this paper.

Extend v2 fixtures with build-UID modification of a tool, source bytes differing from the claimed commit, transient source substitution, writable parent/ACL/alias, unrecorded fetched dependency, and oversized/flooded/unauthorized finalization requests. Successful signing remains impossible on any unresolved case.

The owner fact request now includes exact source materialization/protected directory policy, out-of-tree profile mapping, full tool ownership/measurement chain, network/dependency policy, key backup/index exclusion, caller allowlist and request bounds. Council reviews those actual bindings and cross-language byte fixtures before source implementation/adoption. This amendment adds no new signing component, manager, authority, key or build exemption.
