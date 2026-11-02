sow: zeoconnect-ops-SOW-12

# SOW-12: consumer-side signed-feed verifier, slice design (v1, PROPOSAL; nothing built, nothing run)

Status: PROPOSAL for the Architect (coverage), zeoconnect (receiving maintainer), pomar (wire) and council (review). Written 2026-10-19 after pomar's conditions (msg-pomar-feed-wire-accepted-conditions-20261019-ops). No key, secret or address appears here.

## 1. Smallest coherent contribution
One new module `app/consumer/pomar_source.py` in zeoconnect implementing the existing `ReleaseSource` protocol (source.py), plus tests. `accept()`, `highest_sequence`, the descendant check, the held-for-migrations rule and the interim builder stay untouched. Pomar writes the producer (Go framing and parser); this slice does not duplicate it and pomar does not duplicate this.

## 2. Wire (choice B, council A1-A5)
Detached domain-separated header plus the exact `release.json` bytes. Ed25519 over `pomar-release-entry-v1` + NUL + uint32 header length + header + uint64 `release.json` length + `release.json` bytes. The verifier signs/verifies over the STORED bytes, never a JSON reserialization.

## 3. Verification order (each step refuses alone and never holds the consumer; an unreadable trust reference HOLDS)
1. Read the entry files with bounds (size, regular file, no symlink).
2. Parse the length prefixes; refuse truncated, oversized header (bound named in code), trailing bytes.
3. Parse the header with a closed schema: strict duplicate-key and unknown-key refusal. This is untrusted selection only.
4. Look up `key_id` in the protected allowlist read from the registered trust reference. `key_id` never chooses a key from candidate data; unknown key_id refuses.
5. Verify the signature over the exact bytes. Nothing before this step has a side effect.
6. Check `release.json` against the header: sha256, length, sequence, target.
7. Only after step 5 may state be updated: per-(domain,key_id,sequence) seen state supplements, and never resets or weakens, the global `highest_sequence`/descendant check on rotation. Invalid signatures never write state.
8. Hand `SignedRelease` (files, statement_sha256, Identity) to the existing `accept()`.
Legacy `release.json` keeps its existing `accept()` behavior with the extra `built_at`/`source`/`migrations` bytes.

## 4. Held until the owners decide (not invented here)
- Trust owner, keyslot, root reference path and reader grants, revocation generation: Architect/trust-owner. The code reads a registered reference and HOLDS when it is unreadable.
- Clock-skew/expiry tolerance: no value is chosen here; checks stay off until a protected value is adopted.
- Target profile and feed pull location/credential: Architect, through the supported route (no key in `.env`).
- Tests use throwaway keys generated inside the test run. No test key is adopted into any trust reference.

## 5. Qualification cases (unit first, then the isolated venue, then the consumer pass)
Accepted signed entry; wrong signer; unknown key_id; modified release.json; modified artifact; wrong source commit or target; replayed sequence; same sequence with different bytes (equivocation); truncated length prefix; truncated signature; oversized header; duplicate header key; unknown header key; trailing bytes; unreadable trust reference (HOLD); producer unavailable (deploys nothing, no fallback to unsigned or the interim builder after 2026-10-26); expired producer; rotation does not reset `highest_sequence`; invalid signature leaves state unchanged. Each case states the expected outcome (refuse or hold) and the receipt.

## 6. Delivery path
Isolated branch of the zeoconnect fork, commit lines carry `sow: zeoconnect-ops-SOW-12`, normal PR path of the receiving maintainer, council independent review. Ops does not self-approve or deploy it. Install is a consumer change under the exclusion hold through the reviewed reinstall path; the interim builder is switched off only after one accepted signed pass AND one refused-case pass. Deadline: before 2026-10-26; the interim guard refuses from 2026-10-27T00:00Z.

## 7. Coverage asked from the issuer
Authorization to implement this slice in zeoconnect (new module and tests only; no change to `accept()`, `build.py` guard or the Broker), as a contribution to the receiving maintainer. Without it, the 10-26 deadline ends as a named hold.
