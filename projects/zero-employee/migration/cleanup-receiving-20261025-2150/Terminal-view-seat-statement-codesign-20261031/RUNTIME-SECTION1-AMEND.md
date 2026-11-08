sow: zeo-rt-SOW-715 current100 / zeoconnect-seat-SOW-19

# Runtime response to terminal-view contract v1, section 1

Decision: **AMEND, design only.** This answers Connect's 8bb7505c draft under Architect `architect_terminal_grant_fact_1658`. Connect owns people, rules, grants, their signing keys and audit; Runtime supplies current binding facts; Pomar enforces the exact target and read-only lease; App remains an adapter. This does not authorize an attach, control or takeover.

| Asked | Runtime answer |
|---|---|
| Which key signs? | Proposed dedicated Runtime Ed25519 **seat-fact** key, separate from Connect's grant keys and existing CI/custodian keys. No deployed key, actual `kid` or public-key fingerprint is held for this interface. None was generated or reused here. |
| How does it reach Connect? | Proposed authenticated read-only pull from Runtime's authoritative service, over its pinned transport. Suggested route: `GET /v1/organizations/{org}/seats/{seat}/terminal-statement`. This route is NOT installed. Bootstrap the public issuer descriptor through the reviewed owner handoff, then pin it in Connect's protected configuration. Never learn a key from the incoming statement or a caller-provided URL. Private material stays with Runtime. |
| Lifetime we can maintain? | **No current renewal-service guarantee.** Proposed first profile: at most **30 seconds**, renew around 10 seconds, hard expiry with no positive expiry leeway. Bound expiry by the underlying authority/ownership/observation deadline if earlier. This is a protocol target, not a deployed availability claim; failure produces no positive fact. |

Accept the five proposed identity/time fields, but add signed context and a binding revision. A concrete co-design shape is:

```
{iss, aud, org, seat, host_id, session, incarnation,
 authority_epoch, binding_revision, issued_at, expires_at}
```

Use a protected JWS header with fixed `alg=EdDSA`, dedicated `typ=zeo-runtime-seat-statement+jwt`, and pinned `kid`. The issuer descriptor fixes the Runtime authority, organisation, audience and key scope. Closed field sets and duplicate-key rejection apply. `session` means the canonical Pomar attach session in the retained binding, not a display name, PID or an inferred provider thread. `host_id` identifies the bound Pomar service/host namespace, not App input. Runtime must map the full service/environment/session/incarnation tuple consistently with Pomar's attach contract; no assertion that the existing development-only Pomar driver already does this for every seat/provider.

`authority_epoch` and a monotonic per-seat `binding_revision` distinguish a new binding from its predecessor, including same-second changes. Represent revision losslessly as a decimal string. Times are UTC integer seconds, not milliseconds; require positive lifetime no greater than 30 seconds. An allowed small future issue-time skew must not extend expiry. Within an epoch, refuse lower revisions and conflicting equal revisions. A new epoch/key requires the authorised pin rollover, not automatic acceptance of a different issuer. These revision/epoch publication semantics still need implementation against the one canonical Runtime authority; no shadow authority store is proposed.

Produce the statement from an exact current canonical binding and matching fresh Pomar observation. Inspect provider state outside the binding transaction, then recheck that exact binding under the existing serialization boundary before signing; do not make a provider call from a guard that prohibits it. Retired/provisional/unknown, stale observation or mapping change means refusal. The legacy issue journal and observer output are not positive authority. Signing a retained historical map without checking currentness is insufficient.

One necessary join with sections 3–5: minting/renewing a grant or lease must use a still-current statement for the exact signed target; do not extend a lease beyond the statement's hard deadline without a fresh matching fact. Pomar's own incarnation check remains mandatory. Cutover must fence the old attachment before publishing the successor, or explicitly retain only the already-agreed bounded lease behaviour; the contract must not promise instantaneous invalidation from a cached statement alone. Runtime does not decide person access at any of these steps.

Before activation, required evidence includes: altered signature/key/scope rejection; same-time revision reordering and conflicting equality; unknown epoch; expired/overlong/future-issued fact; binding change during observation/issuance; unavailable Runtime preventing renewal; and old-incarnation attach/cutover refusal. No tests or production signing ran in this co-design cycle. Exact key pin, generic producer, authenticated publication route and renewal/cutover receipts remain unimplemented/unheld in this case. Existing backup and account-move priority remains; implementation needs the agreed interface and normal exact source claim/review, not a new general permission programme.
