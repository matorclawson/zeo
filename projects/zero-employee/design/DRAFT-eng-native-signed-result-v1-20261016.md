---
design: eng-native-signed-result-v1
project: zero-employee
genre: design
created: 2026-10-16
updated: 2026-10-16
status: OPEN
---

# ENG-native result admission proposal

Created: 2026-10-16 · Last-updated: 2026-10-16 · Status: DRAFT, design only; no signer or consumer admitted.

sow: zeo-rt#661 / PROFROD-SOW-330. Architect ans_9b4e0b90df62242f requests design, not implementation. Consumer owner profrod-ops ans_0c96f7bd03efa15a states that it holds NO admitted signed producer, profile, public key or output policy, including no adopted pomar-proof-v1. A native source gate or recovered Pomar does not change that fact.

QUESTION:
Should the existing ENG admission service own a separately authorized native-result finalization/signing capability, with an operator-designated key owner and an independently admitted Ops verifier? Confirm the owner and custody facts before building; the current cooperative V11 accounting helper is not a hostile-code sandbox or an authenticated release producer.

APPROACHES:
- name: Extend the existing admission service with a trusted native-result finalizer
  evidence: V11 verify-held identifies an actual RUNNING claim, UID, job and resource bounds; existing finite custody records command exit and quiescence. Neither currently signs a release. This is a proposed extension, not an existing port.
  tradeoff: Reuses claim identity and lifecycle; requires a trusted ownership boundary, output validation and a new narrowly admitted receipt type. Recommended for design review only.
- name: Admit an already qualified Pomar VM producer and consumer
  evidence: Pomar's permanent daemon is running at the 13:06Z observation, but the consumer owner explicitly disclaims adopting its source proof contract.
  tradeoff: May reuse a VM isolation/signing design if its actual pins and consumer admission are supplied; cannot claim current delivery readiness from source paperwork or daemon liveness.

NOT DECIDING HERE:
No key generation, export, staging, signing, service install, candidate execution, deployment, receipt acceptance or change to Ops admission policy. No reuse of GitHub App keys, the Runtime code-signing certificate, a seat SSH key, or a candidate-controlled signing process. No claim that native execution meets a VM receipt's guest or isolation assertions.

## Component, identity and actual custody

Proposed signer component: a trusted finalization operation in the existing ENG admission service, invoked only for its original claim after actual terminal reconciliation. Candidate code cannot choose payload fields, access the key or mint a terminal receipt. A helper executable running under the same unrestricted candidate UID is insufficient: candidate access to its key or mutable output invalidates the trust claim.

Actual signer binary/hash, key identity/public-key hash, key owner UID, credential-store location and signing port: UNASSIGNED / NOT OBSERVED. Runtime owns no admitted ENG-native result key. No plausible filesystem path is substituted for a measured location. Architect must name the responsible host/key owner, who returns public identity, custody location metadata, access policy and supported sign/verify interface without sending private material. If an existing Pomar key is proposed, its owner must explicitly admit a separate native-result signature domain and explain separation; its existence alone grants no reuse.

## Proposed receipt and verification

Proposed distinct type: zeo.native-release-result/v1, not pomar-proof-v1. A canonical signed envelope binds receipt/domain version, signer public identity and admitted policy revision, original claim/job/SOW/seat, host identity and actual UID, source repo/commit/tree, exact class/profile/tool hashes, commands, input digests/classification, output manifest digest and sizes, observed start/end, actual terminal exit, quiescence or retention disposition, and immutable release digest. Missing, unreadable, cancelled, retained or uncertain observations cannot yield a successful release signature. Validation requires safe owned regular output files, no traversal/symlink substitution, a stable post-run snapshot and a defined policy for private input/output; claimed source cleanliness is not enough.

Ops' verifier must independently pin the admitted signer/public key, signature domain, policy and profile; verify canonical bytes and the complete output/release digest before accepting. Reject unknown keys, changed heads, wrong job/host/profile/type, invalid signatures, retention, incomplete manifests and an inadmissible replay/downgrade. Explicit target/release identity and the consumer's own replay policy are admission inputs. Neither a signature nor a V11 resource reservation proves product correctness or sandbox isolation.

## Review and release sequence

1. Architect names actual signer/key/host owner and target/release owner; those owners return the missing public facts and threat boundary.
2. profrod-ops agrees or amends the distinct receipt and exact admission policy; it remains the consumer authority.
3. Council reviews exact producer/verifier design and fixtures including forgery, mutation, replay, unknown custody and failed cleanup.
4. Only after approval does the requester implement source through the contributor route. Runtime qualifies exact source on ENG. Release owner signs the verifier release, Ops verifies its hash and records adoption, then one explicit end-to-end trial proves actual consumption.

This draft is blocked for implementation on owner/key facts and consumer policy. No source PASS, release, deployed consumer or signed receipt is delivered by this design.
