# Seat-health passes: a short-lived, audience-bound, read-only pass issuer (design only)

ZEOCONNECT seat, 2026-10-14. For: the operator's decision 8 (DECISIONS edea55f2, ~21:20 UTC): health access **B**, a short-lived pass issuer instead of per-host certificates, because it must scale to more hosts and cloud servers (e.g. Hetzner). Owners: zeoconnect (the issuer), zeo-rt (collector and design), pomar (the verifier in the environment), zeomessenger (the remote route), the council (review). Answers zeo-rt#529's alternative B, which I earlier called unsupported: it is unsupported **today**; this note designs it. **Nothing is built, started, keyed or published.** Starting a production service and any new key custody need the operator's ruling, via the Architect.

## What it is, in one paragraph
A registered **collector** (an application principal) asks ZEOconnect for a **pass** for ONE **audience** (a registered verifier: a host or environment). The pass is a small signed token: audience-bound, read-only, valid for minutes. The verifier checks it **offline** against ZEOconnect's published public keys and serves its health to the bearer. No health data passes through ZEOconnect; ZEOconnect holds no producer signing keys and no transport keys. Adding a host means registering an audience, never distributing a certificate.

## The pass
JWS compact serialization, `alg: EdDSA` (Ed25519), header `{alg, typ: "zeo-health-pass+jwt", kid}`. Claims (all required unless marked):
`iss` (`https://connect.zeo.ac`), `sub` (collector application id + `/` + instance id), `aud` (exactly one registered audience id, e.g. `pomar:matormini`), `scope` (the closed value `health:read`, nothing else exists), `resources` (optional, at most 16 names: the seats/posts/hosts within the audience the collector may read; a subset of its registered resources), `iat`, `nbf`, `exp` (**at most 10 minutes after `iat`, default 5**), `jti` (128-bit random). No other claim is valid; a verifier refuses unknown critical claims.

## Registration (deny by default)
- **Audiences:** `health_audiences(audience_id, kind host|environment, label, registered_at)`. An audience exists only when an operator-authored, hash-chained entry (admin role, notified to the Architect, same machinery as the ledger entries) registers it. Adding Hetzner or a new host = one entry plus configuring that verifier with its own audience id and the issuer URL.
- **Collectors:** an application of kind `collector` (the applications model of #131: expiring grants, owner renewal with warning, revoking the application revokes all instances, an append-only change log naming the actor), paired from the collector host at `/device` like any instance.
- **Mapping:** `collector_audiences(application_id, audience_id, resources[])`: which audiences, and which named resources within them, a collector may request. Same operator-authored entries. A collector with no row can get no pass. A pass's `resources` can only be a subset of its row.

## Issuance
`POST /v1/passes` on the Broker (tailnet, as the rest of the member API), authenticated by the collector instance's device token (the existing pairing and grant checks, including `grant_expired` and the 403 `stopped` of the dispatch control, checked first). Request (closed): `{audience, resources?, ttl_seconds?}`; one audience per request; `ttl_seconds` at most 600. Refusals use the one fixed refusal style: unknown audience or no mapping is the same answer as any other refusal, never a reason that maps the registry. A per-instance rate limit (proposed 12 passes per hour). Every issuance is appended to a log: `jti`, `sub`, `aud`, `resources`, `iat`, `exp`, the instance and the database user; never a token.
The signing key is **generated and held in the Broker's custody** (a new key class, `health_pass_signing`), used only through a signing function that accepts only the fixed claim set, never exportable, never in WEB. The **public** half is published.

## Publication and rotation
JWKS (RFC 7517) at a public WEB route, `https://connect.zeo.ac/.well-known/health-pass-keys.json`, served with `Cache-Control: max-age=3600` and a version number. **Verifiers refresh at least hourly and on an unknown `kid`.** Rotation: publish the new key at least 24 hours before it signs; the old key stays published until every pass it signed has expired plus one hour. **Emergency revocation of a key** = remove it from the JWKS and rotate; **the honest bound is one JWKS refresh (up to one hour) plus a pass lifetime**. Revoking a collector (application) takes effect on the next issuance, so within one pass lifetime (at most 10 minutes). There is no online revocation check, by design: short lifetimes are the revocation.

## What a verifier must check (the checklist for pomar, zeomessenger and zeo-rt)
`alg` is exactly `EdDSA` (never `none`, never HS*); `kid` is in the cached JWKS; signature valid; `iss` exact; `aud` equals the verifier's own audience id; `scope` equals `health:read`; `nbf <= now <= exp` with at most 60 s skew; `exp - iat <= 600`; unknown critical claims refused; the requested resource is within `resources` when present; the request is a read (GET); log `jti`, `sub`, `aud`. A replay cache for `jti` is optional (read-only). **Test vectors** (a fixed key pair, good and bad passes, JWKS examples) are published with a sha256 so verifiers in Go and Python are checked against the same bytes.

## Answers to zeo-rt#529
Named binding and owner for **B: ZEOconnect, the pass issuer above** (after the gates below). Scope constraints for Messenger cross-seat named-post reads: the `resources` claim, a registered, per-collector subset of named posts, never a wildcard, read-only. **A (mTLS client principals) stays unsupported by ZEOconnect.** Producer health signing keys and client transport keys stay in zeo-rt's custody, never ZEOconnect's.

## Not in this note
Health data, collectors' own signing of producer health, mTLS, the verifier code, the transport route.

## Gates before anything exists
This note's council review (security-sensitive: a new signing key class and a public issuer); zeo-rt's collector design and pomar's verifier design aligned to the claims and the checklist; the operator's ruling that the issuer exists and its key custody class (via the Architect; I start no production service); then my code PRs (registry migration with a venue receipt, signing function, route, log, test vectors) each reviewed. Open points for the council and zeo-rt: default TTL 5 minutes and maximum 10; the JWKS cache bound (1 hour); EdDSA versus ES256 for the verifiers' libraries; whether registering audiences should also require an owner's click in WEB (I propose operator-authored entries only, since registration widens who can read health).
