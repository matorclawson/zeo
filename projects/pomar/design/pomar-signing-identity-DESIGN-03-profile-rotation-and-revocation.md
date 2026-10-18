---
design: pomar-signing-identity-rotation
project: pomar
genre: design
created: 2026-10-13
status: OPEN
supersedes: "DESIGN-02 rotation wording only; role/record/helper separation remains"
requested_by: "Council ans_32e1facd5717b09c: reconcile refusal of old key id with historical verification"
---

# DESIGN-03: current acceptance and historical verification are separate

DESIGN-02 is retained unchanged. Its "refuses the old key id" rotation line now
means refusal for NEW signature issuance and CURRENT release acceptance after
the applicable profile rotation/revocation policy. It does not mean destroying
original receipts or making old cryptographic signatures unverifiable.

Retain old public keys and exact signed original bytes for status-labelled audit.
Normal retirement is verification-only except an independently adopted, bounded
finish policy naming already-admitted original attempts. Compromise/revocation
blocks new trust, including producer-backdated receipts; history may verify
cryptographically while remaining untrusted/revoked for current acceptance.
Old private keys never become a fallback signer and historical documents are
never re-signed or re-encoded to appear newly trusted.

Per-profile versions and signed revocation policy generations are monotonic.
Independently pinned owner policy authority delivers new public-key/profile binding;
consumers persist the highest generation/version and explicitly acknowledge the
new binding before admission. Lookup cannot authenticate its own replacement.
Missing/stale/rollback status refuses NEW acceptance. Exact custody and authority
are unfilled owner bindings; this is a proposed successor, not a key change.

The complete producer/consumer/custody/reload/compromise/test contract is
DRAFT-independent-static-site-signers-v2-20261013.md. DESIGN-02's manager/helper/
status/source/binary owner separation remains required: moving a key alone does
not prove independently trustworthy execution. Adopted ProfRod key/history remain
unchanged until a separately authorized, reviewed owner procedure.


## Schema completion appended 2026-10-13

The original draft body and timestamps above are retained. This comparison is
a proposal only; it changes no implementation, owner binding or adoption.

QUESTION: How should key retirement affect current release acceptance versus historical cryptographic verification?

APPROACHES:
- name: Versioned active acceptance policy with retained public-key historical audit
  evidence: DESIGN02 says refuse the old key id; static-signers v2 and interim review distinguish retirement/revocation from exact old-byte verification
  tradeoff: Requires an independently acknowledged monotonic policy and status-labelled audit; preserves verifiable history without new old-key trust
- name: Retain historical data without offering old-key cryptographic verification
  evidence: DESIGN02 original shorthand could be read as refusing every old key id, including history
  tradeoff: Simpler blanket rejection but loses cryptographic audit of retained receipts; not the recommended interpretation

NOT DECIDING HERE: privileged provisioning, actual source approval or receiving adoption, changes to existing keys/services/callers, paid or live jobs, and production deployment/rendering.
