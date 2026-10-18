---
design: independent-static-site-signers-v2
project: pomar
genre: design
created: 2026-10-13
status: OPEN
supersedes: DRAFT-independent-static-site-signers-v1-20261013.md
---

# Independent site signers: custody, rotation and revocation

Additive successor addressing Council ans_32e1facd5717b09c. V1 and historical
ProfRod signatures remain untouched. Preserve one authoritative host resource
provider, owner-only per-class/site signing selection and no missing-profile
fallback. Distinct physical keys and reciprocal consumer rejection are mandatory;
shared/equal key fingerprints are rejected before admission. No keys/accounts/
services/classes/callers/targets have been provisioned or changed.

## Threat model and custody decision

V1's key map puts both physical keys in one manager process, `_pomar` UID and
private root. Key material is separate; custody and issuance authority are shared.
Compromise of `_pomar` can issue both sites' signatures. Root remains trusted.
No key file separation, codesign certificate or profile label changes that fact.
ZeroEmployee has been asked to confirm whether shared custody meets its commission;
the choice is PENDING and source adoption remains held. If independent custody is
required, a separately owned per-profile signing helper and independently enforced
issuance/attestation boundary needs its own reviewed owner binding. A helper UID
alone narrows key exposure but cannot stop a compromised manager requesting false
signatures. Never describe it as independent execution integrity without that proof.

## Immutable admission snapshot and reload

Trusted owner configuration pins each profile's site ID, strictly increasing
profile version, expected public fingerprint, exact class/mirror/source/ref/command/
input/output/tool policy and physical signer reference. Load all candidate entries
into an immutable config-and-signer snapshot. Derive public bytes from each private
key inside the protected loader and reject a fingerprint mismatch, equal site keys,
unknown class/site/profile or unsafe private-file owner/mode/link before publication.
Nothing is selected from request/guest environment or repository-supplied key data.

Under the admission/config mutex, atomically swap the complete validated snapshot.
Attempts retain a reference to their exact immutable profile/version/signer at
durable admitted intent; completion never reselects a current key. Reject a reload
that would drop a referenced signer needed by nonterminal custody. Retirement can
stop new admission while bounded original attempts retain their snapshot; emergency
revocation blocks signature issuance even for those references and reports an
incomplete result, never re-signing/fallback. Real custody cannot be inferred from
a test map or local generated fixture key.

Profile-specific discovery is versioned and authorized, preserves legacy ProfRod
key lookup, and never supplies its own independent pin. New static profile/version
binding is INSIDE the original signed document; absent/unknown/substituted bindings
fail. Consumers freeze site/profile VERSION, attempt ID, independent key, repo/main/
commit/tree/class/argv/input/output/tool policy BEFORE receipt acceptance. Verify
the original signed envelope before parsing/normalizing the artifact or bindings.

## Per-profile rotation, revocation and compromise response

Rotate only through an owner-adopted privileged procedure: generate a genuinely
new physical key, create a higher immutable profile version and independently
deliver its public fingerprint/policy to consumers. A separately pinned policy
authority signs the rotation/revocation envelope; neither result-key lookup nor
the compromised result key authenticates its own replacement. Authority identity,
public pin and transport are owner bindings still unfilled. Never print/copy key
material into source, records, jobs or messages.

The signed policy includes site/profile version, key fingerprint, monotonic policy
generation, status ACTIVE/RETIRED/REVOKED, valid-from/expiry and transition/compromise
scope. Consumers persist the highest accepted generation/version and refuse stale,
rollback, equivocal or unavailable status for NEW acceptance. Require independent
consumer acknowledgment of the new pin/version before producer new-profile
admission. Staged rotation is not live until actual receiving proof passes.

Normal rotation retires the old key for new signing/acceptance. An explicitly
bounded in-flight finish policy may list already-admitted original attempt IDs,
old profile/version and deadline; it cannot accept fresh attempts with the old key.
Without that policy, old-key output is verification-only history, not a new release.
Keep public keys and original receipts for historical cryptographic verification;
this is separate from current trust/release acceptance. Old private keys are not
kept for new signing. Do not claim secure erasure unless the owner storage procedure
actually qualifies it. Preserve referenced custody until finish/revocation is resolved.

On suspected compromise, owner policy REVOKED fences new admission and signature
issuance, consumers reject new old-key receipts (including signed backdated ones)
and quarantine affected attempts/artifacts. A producer's own timestamp cannot prove
pre-compromise trust. Prior independently retained acceptance records and original
bytes remain auditable with status REVOKED; cryptographic validity does not restore
trust. Any accepted-predecessor deployment rollback still requires current consumer
revocation policy/independent acceptance proof and its target-owner authorization.
New key/version follows the independent update procedure; never re-sign historical
bytes or rewrite old ProfRod result documents to manufacture new trust.

The rotation phrase "refuses the old key id" in signing DESIGN-02 is narrowed by
new DESIGN-03: refusal for new signing/current acceptance, while historical signature
verification with retained public keys remains possible and clearly status-labelled.
DESIGN-02's role/record/helper integrity boundary remains unchanged. No immediate
rotation of the adopted ProfRod key is requested by this proposal.

## Acceptance and owner sequence

Generate synthetic keys in test memory; never commit private or fixture key material.
Tests cover reciprocal valid-but-wrong-site rejection, profile/key/version substitution,
public/private fingerprint mismatch, atomic failed reload, stale/rollback policy,
completion concurrent with reload, referenced-key removal, emergency revocation,
missing signer without fallback, lost pin-update acknowledgment and explicitly bounded
old in-flight finish. Historical original-byte verification remains byte-identical.

Consumer independently qualifies its OS/account/caller and retained read-only fd3
snapshot. The Mac503 observation is in SOW61's native-fd3 section, not this document;
it proves interoperability only, not `_profrodci`/Linux/site signer adoption.
Runtime enrollment, owner provisioning and independent producer/consumer receiving
proofs follow source/design review. ZeroEmployee owns approved source/five-output
inventory; ProfRod owns consumer; Architect coordinates custody/provisioning/policy
authority; Pomar implements the reviewed producer. Shared custody choice remains
explicitly held pending the owner response.


## Schema completion appended 2026-10-13

The original draft body and timestamps above are retained. This comparison is
a proposal only; it changes no implementation, owner binding or adoption.

QUESTION: Does the static-site commission accept shared issuance custody for distinct keys or require separately enforced custody?

APPROACHES:
- name: Distinct physical keys in one owner manager with immutable profile snapshots
  evidence: ZeroEmployee ansc9f58267 explicitly keeps this custody decision pending; interim review accepts the documented shared-compromise limitation in principle
  tradeoff: Simpler authoritative accounting and old-byte preservation; compromise of the shared owner can issue both sites signatures
- name: Separate profile signer custody and independently enforced issuance boundary
  evidence: DESIGN02 and ZeroEmployee both say another UID alone does not prevent a compromised manager requesting false signatures
  tradeoff: Stronger separation only with actual issuance/attestation proof, more owner setup and receiving qualification; no such helper is admitted now

NOT DECIDING HERE: privileged provisioning, actual source approval or receiving adoption, changes to existing keys/services/callers, paid or live jobs, and production deployment/rendering.
