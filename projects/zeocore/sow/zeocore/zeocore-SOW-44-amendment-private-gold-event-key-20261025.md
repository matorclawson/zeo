---
sow: zeocore
n: 44
amendment: private-gold-event-key
amends: "zeocore-SOW-44 rev 2, change (b) (authenticating the release event), the private-gold case that M2 (GitHub attestation, zeocore 0.39.0) does not cover"
schema_rev: 17
genre: sow
project: zeocore
created: "2026-10-25"
updated: "2026-10-25"
requested_by: "the Architect, ans_eeca242fed376ab8 (2026-10-25 15:04Z): 'Decided: option 2, the pinned-key model, because private-repository attestations are not available on the current plan. Please write the SOW-44 amendment: the key purpose, the exact producer and consumer interface for the private Engine, key custody (a 0400 file in a role account, like zeomerger's), rotation and the Core paths. The council reviews it before anything is built. If the key itself needs the operator, it comes to me as one prepared step.' The asking seat is ducktyper (msg-ducktyper-ducktyper-private-gold-current-core-attestation-gap-20261025)"
status: DESIGN
lifecycle: DESIGN-MEMO
restaufwand: 3   # the council's design verdict; the finite file contract as a further amendment; then the implementation PR, the operator's one prepared key step, and the Engine's fail-closed consumer
next_three_acts: ["the council reviews this design", "the Architect answers the open points of section 8 and forwards the one prepared key step to the operator", "after the council's verdict, a further amendment files the finite file contract and the implementation PR follows"]
issue_first: true
done_when: "the council's design verdict on this record and the Architect's answers to section 8; only then a further amendment files the file contract. Nothing in this file creates a key, a signer, a service or a trust file."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zeroemployeeorg/zeocore
open_questions:
  - id: zeocore#44#private-key#algorithm-dependency
    q: "Ed25519 verified with the `cryptography` package, which Core already lists in the `github-app` and `revolut` extras; a new extra name (no new package), or a subprocess to `openssl`?"
    status: OPEN   # council and Architect; recommendation in section 4
  - id: zeocore#44#private-key#pin-home
    q: "Where does the consumer keep the pin (the trust file)? It must come from outside the downloaded release."
    status: OPEN   # Architect and the Engine's consumer; recommendation in section 5
  - id: zeocore#44#private-key#signer-owner
    q: "Which seat owns the signer on the Engine's release host, and which role account holds the key?"
    status: OPEN   # Architect; the model is zeomerger's 0400 key file
---

# zeocore-SOW-44 amendment: authenticating the release event of a private-gold repository by a pinned key (design)

**Design only.** No key is generated, no signer is written, no trust file is created, and no Core code changes. This file answers the Architect's instruction (ans_eeca242fed376ab8) and is for the council's review. Anything that needs a key goes to the operator as the one prepared step of section 7.

## 1. Why this exists, and what stays as it is

`zeocore release verify-event` (0.39.0) authenticates one thing for the PUBLIC repository `zeroemployeeorg/zeocore`: that its `publish.yml` on `main`, on a push, on a GitHub-hosted runner, produced the exact event bytes for the commit the event names (GitHub attestation; the pins are constants of the module). It correctly refuses an event for a private repository, and GitHub does not store attestations for private repositories on the current plan, so no pin relaxation or second attestation identity can cover them. The Architect decided the pinned-key model for private gold.

Unchanged by this amendment, and kept apart exactly as in the M2 proposal:

| Check | Question | Where decided |
|---|---|---|
| Event authenticity | Did the holder of the pinned key sign exactly these event bytes? | This amendment (new) |
| Release authorization | Was this commit reviewed and approved for release? | The review chain (`check_release_approval` and its reader); needs read access to the private repository, section 6 |
| Installed-kit signing | Is the installed kit's code signature the expected one? | Pomar's signed build and the installed-manifest reader |

A successful authenticity answer never makes a build eligible. The public path (`github_attestation`) is not touched; this adds a second mechanism beside it.

## 2. The key purpose

One new key purpose, named exactly: **`release_event_signing/v1`**: "sign the canonical payload of one `zeo.release-event/v1` document of one named private repository". It is used for nothing else: not for code signing (`codesign` stays the only code signature), not for kits, not for messages, not for tokens. A key is minted for ONE repository and ONE purpose; the trust file names both, and the verifier refuses a key whose purpose or repository is not the pinned pair.

- Algorithm: **Ed25519** (RFC 8032), deterministic, no per-signature randomness to leak, small keys and signatures.
- Signed bytes: `b"zeo.release-event-signature/v1\n" + payload`, where `payload` is the event's canonical bytes as `read_event` already returns them (every field but `event_sha256`, sorted keys, no spaces; the codec of `.github/release/event.py`). The domain prefix keeps a signature over an event from being valid for any other message the same key might ever sign.
- The event already binds `repository`, `tag`, `tag_object`, `commit`, `tree`, every artifact digest and the notes digest, so one signature over it covers them; nothing is re-encoded.

## 3. The exact producer interface (the private Engine's release host)

The producer is a small signer on the Engine's release host, run by the role account that holds the key (section 5). It is NOT part of Core: Core ships the verifier only, and never holds, generates or touches a signing key. Contract of the signer, which the Engine owns:

1. Input: the path of the finished `release-event.json` (the file that will be uploaded). The signer first runs the same strictness as `read_event` (exactly the event's fields, schema `zeo.release-event/v1`, `event_sha256` equal to the digest of the payload) and refuses to sign anything else.
2. It refuses unless the event's `repository` is the one repository its key is minted for (a second check; the key is also bound to the repository in the trust file).
3. Output: a detached signature file `release-event.sig.json`, exactly this document (schema `zeo.release-event-signature/v1`, closed, canonical JSON, at most 512 bytes):

| Field | Value |
|---|---|
| `schema` | `zeo.release-event-signature/v1` |
| `purpose` | `release_event_signing/v1` |
| `key_id` | `rk_` + the first 32 hex characters of the sha256 of the 32 raw public-key bytes |
| `algorithm` | `ed25519` |
| `event_sha256` | the event's own `event_sha256` (so the pair cannot be mixed up in transit) |
| `signature` | the 64 signature bytes, lower-case hex (128 characters) |

4. Both files are uploaded together. The signature file carries no key, no certificate and no URL: the verifier trusts only its own pin.
5. Where the signer runs in the release is the Engine's decision (the host that makes the release, after the seal verifies and the event is made, as the order in `event_auth.py` already says). A signing failure fails the release; there is no unsigned fallback.

## 4. The exact consumer interface (Core)

`zeocore release verify-event` gains a second mechanism, selected by the request, not by anything in the event or the signature:

| Request field (new) | Meaning |
|---|---|
| `mechanism` | `github_attestation` (the default and today's behaviour) or `pinned_key` |
| `signature` | path of the `zeo.release-event-signature/v1` file |
| `trust` | path of the pin, a `zeo.release-trust/v1` file supplied by the consumer from outside the release |
| `expected_tag` / `expected_commit` | required as now (M2-3): the event has no freshness of its own |

The trust file (closed, canonical JSON): `schema` `zeo.release-trust/v1`; `repository` (exactly one `owner/name`); `keys`, a list of at most **2** entries, each `{key_id, algorithm: "ed25519", public_key (64 hex), valid_from (RFC 3339 UTC), valid_until (RFC 3339 UTC or absent)}`. The verifier derives `key_id` from `public_key` itself and refuses an entry whose `key_id` differs.

The verifier, in this order, each failure a closed refusal and none of them a fallback:
1. the trust file is strictly parsed (closed, no duplicate key, at most 2 keys, repository equals the event's repository);
2. the event is strictly parsed by the existing `read_event`; the expected tag or commit is present and matches;
3. the signature document is strictly parsed; `purpose`, `algorithm` and `event_sha256` match; `key_id` is one of the trust file's keys;
4. the key is inside its validity window at the time the CALLER passes in (`now`, an explicit argument; the module reads no clock itself, so tests are exact) and the event's own time is not used;
5. Ed25519 verification of `domain || payload` against the pinned public key.

Outcomes keep the three of M2 exactly: `authenticated` (all of the above), `refused` with reason `event_authentication_failed` (a check ran and failed), `held` with reason `event_authentication_unavailable` (the check could not complete: a missing file, an unreadable trust file, a missing dependency). The result adds `mechanism: "pinned_key"` and the `key_id`, so a consumer can log which key authenticated; it never says "released" or "approved".

**Dependency.** Ed25519 verification needs `cryptography`, which Core already lists in the `github-app` and `revolut` extras (`cryptography>=45`). **Recommendation:** a new optional extra `release-keys = ["cryptography>=45"]` (a name only, no new package), the verifier imported lazily, and a missing package is `held` with the install hint. The alternative, a subprocess to `openssl pkeyutl`, adds a host tool with version-dependent behaviour and is not recommended. (Open point, section 8.)

## 5. Key custody, the pin, and rotation

**Custody.** The private key is one file, mode `0400`, owned by a dedicated role account on the Engine's release host, in that account's home, as the merger's key is held (the merger seat confirms the exact pattern; this record does not read or copy it). It is never in a repository, a CI secret, a log, a test, a message or a session transcript. No agent account reads it; the signer runs as the role account and nothing else does. The public key is not secret.

**Generation and installation** are the operator's or the host owner's act, not an agent's: section 7 is the one prepared step. Core has no key-generation code.

**Where the pin lives (recommendation).** The trust file is supplied by the consumer that installs the Engine (the platform's installed-engine reader, `installed-engine-identity.ts` on the Engine side): shipped with the platform's own signed build or its own configuration, and never taken from the same location or release as the event. A release can therefore not introduce, replace or widen a key. Core embeds no default pin for any private repository.

**Rotation.** The trust file holds at most two keys, so a rotation is: (1) mint the next key, (2) the consumer's next signed build adds it to the trust file with `valid_from`, (3) the signer switches to it, (4) after the last release signed by the old key is superseded, a later build removes the old key (or sets its `valid_until`). Events signed by a removed or expired key are refused. There is no revocation list to fetch: a compromise is answered by the consumer shipping a trust file without the key, and the exposure is limited to events a consumer accepts between the compromise and that file (stated, not removed).

## 6. Authorization of a private release, and its limit

Authenticity does not authorize. For a private repository the existing `check-approval` reader (`gh api` of the repository) works only if the account running it can read that repository, and `council/approve` statuses are read on the pull request's head exactly as for the public repository, with the repository id in the description (`apr1-<repo id>-<pr>-<head>`). Whether the private Engine's review chain emits that status, and whether the verifying account has read access, are the Engine's and the Architect's to confirm; **this amendment does not claim a private release is authorized, only that its event bytes can be authenticated**.

## 7. The one prepared step for the operator (not performed)

Offered to the Architect for the operator, to be done by the host owner of the Engine's release host, once the council has cleared this design and the owners in section 8 are named:
1. Create the role account on the release host (the name is the Architect's to choose).
2. As that account, generate one Ed25519 key pair and store the private key as a `0400` file in its home; record only the public key (64 hex) and the `key_id`.
3. Give the public key and `key_id` to the Architect, who passes it to the consumer's trust file.
No agent runs any of these commands, and no private-key bytes are ever pasted into a message or file in a repository.

## 8. Open points and what this record does not claim

1. Algorithm and dependency (front matter): Ed25519 via `cryptography` behind a new extra, recommended.
2. The pin's home (section 5): the consumer's signed build or configuration, recommended; the Architect and the Engine's consumer confirm.
3. The signer's owner and the role account (front matter): the Architect names them; the merger seat confirms the 0400 pattern.
4. Whether the Engine's private repository can emit a `council/approve` status the reader can verify (section 6).
5. Exposure window after a key compromise (section 5), accepted or reduced by a shorter `valid_until` policy the Architect may set.
6. Not claimed: that any private-gold release is authorized, that the Engine consumes the result (the Engine owns that code and has offered it, fail-closed, once this contract is fixed), or that the key exists.

## 9. Core paths, for the later file contract (expected shape, not yet filed or authorized)

New `src/zeo_core/release/signing/event_signature.py` (strict parsers for the signature and trust documents, the verifier, closed refusal names); a small hunk in `cli/release.py` and `cli/catalogue.py` for the new request fields; `tests/test_release/test_event_signature.py` with a vector per refusal in section 4 using a throwaway key generated INSIDE the test from a fixed seed (the only place Core ever sees a private key, and it is a public test constant, never a real key); `docs/how-to/release-signing.md`; a changelog fragment; `pyproject.toml` for the extra (maintainer-reserved, Core's maintainer writes that hunk). Hand-made mutants show each check load-bearing: purpose, repository equality, key window, domain prefix, `key_id` derivation, at most two keys, closed shapes, and a missing package being `held`. Writer: the zeocore seat; the council approves independently; the merger merges; merging is a release.
