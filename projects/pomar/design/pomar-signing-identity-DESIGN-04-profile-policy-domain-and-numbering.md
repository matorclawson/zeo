---
design: pomar-signing-identity-profile-policy
project: pomar
genre: design
created: 2026-10-13
status: OPEN
supersedes: "signing DESIGN-03 identifier and policy-domain clarification only"
requested_by: "interim zeocouncil ans_30f1c01d57e77977 static LOWa/LOWb"
---

# DESIGN-04: profile policy domain and collision correction

The signing DESIGN-03 added on October13 collided numerically with the existing
DuckTyper job-class DESIGN-03. Keep both originals intact; refer to THIS DESIGN-04
as the current signing-policy successor. Its rotation/revocation/history contract
is signing DESIGN-03 and static-signers v2, with the following domain clarification.

Result-signer rotation/revocation policy binds schema`pomar.result-signer-policy/v1`,
purpose`result-signing-rotation-revocation`, site/profile/version and an independently
pinned owner verification key ID. Protected-window policy uses its DIFFERENT
key ID/schema/purpose; a correctly signed envelope of either domain cannot authorize
the other. Highest policy generation is persisted separately per purpose/site/host.
Owner pins are unfilled and custody choice is pending; no key is created or changed.

Historical original signature verification remains distinct from current acceptance.
No source, provisioning, stronger shared-custody claim or present producer capability
is authorized by this numbering correction. The records contain interim zeocouncil
static reviews, not elder/Council rulings. Existing ProfRod key and receipts remain.


## Schema completion appended 2026-10-13

The original draft body and timestamps above are retained. This comparison is
a proposal only; it changes no implementation, owner binding or adoption.

QUESTION: How should independent protected-window and signing-rotation authority envelopes reject cross-domain use?

APPROACHES:
- name: Separate pinned authority key IDs plus signed schema and purpose
  evidence: Interim review ans_f58fd947 accepts explicit distinct domains and per-purpose generation high-water marks in principle
  tradeoff: Requires independent owner key registration; preserves clearer role separation and rejects a valid signature in the wrong domain
- name: One authority key with strict signed schema/purpose and separate generation state
  evidence: Both policy types are proposed Architect-owned envelopes, so a single public authority is technically possible if domain checks are enforced
  tradeoff: Fewer owner keys but shared compromise boundary; the current reviewed proposal requires separate key IDs instead

NOT DECIDING HERE: privileged provisioning, actual source approval or receiving adoption, changes to existing keys/services/callers, paid or live jobs, and production deployment/rendering.
