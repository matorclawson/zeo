---
sow: zeocore
n: 44
amendment: private-gold-event-key
amends: "zeocore-SOW-44 rev 2, change (b) (authenticating the release event), the private-gold case that M2 (GitHub attestation, zeocore 0.39.0) does not cover"
schema_rev: 17
genre: sow
project: zeocore
created: "2026-10-25"
updated: "2026-10-25"  # rev 2
requested_by: "the Architect, ans_eeca242fed376ab8 (2026-10-25 15:04Z): 'Decided: option 2, the pinned-key model, because private-repository attestations are not available on the current plan. Please write the SOW-44 amendment: the key purpose, the exact producer and consumer interface for the private Engine, key custody (a 0400 file in a role account, like zeomerger's), rotation and the Core paths. The council reviews it before anything is built. If the key itself needs the operator, it comes to me as one prepared step.' The asking seat is ducktyper (msg-ducktyper-ducktyper-private-gold-current-core-attestation-gap-20261025)"
status: DESIGN
lifecycle: DESIGN-MEMO
restaufwand: 3   # rev 2 answers the council's K44-1..9 (ADEQUATE WITH CONDITIONS, 15:29Z); then the council's re-clear, the finite file contract as a further amendment; then the implementation PR, the operator's one prepared key step, and the Engine's fail-closed consumer
next_three_acts: ["the council re-clears rev 2 (K44-1..9)", "the Architect names the signer owner and role account and gives the operator OK for cryptography on the verify path (K44-9)", "a further amendment files the finite file contract; the implementation PR follows"]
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
- Signed bytes: `b"zeo.release-event-signature/v1\nrelease_event_signing/v1\n" + payload` (K44-1: the purpose is in the domain string, so the domain string IS the binding, AND the trust file carries a `purpose` field that the verifier checks equals `release_event_signing/v1`; either alone would be enough to refuse a wrong-purpose key, both are required). `payload` is the exact `payload.json` bytes: the event's canonical bytes as `read_event` returns them (every field but `event_sha256`, sorted keys, no spaces; the codec of `.github/release/event.py`). The signer computes these bytes once, checks that their sha256 equals the event's `event_sha256`, and signs those very bytes; nobody re-serializes them (K44-2). A **cross-language vector** is committed with the implementation: one event, its `payload` in hex, the domain-prefixed message in hex and the signature from a PUBLIC test seed (a test constant, never a real key), checked by Core's tests and by the signer's own tests in whatever language it is written, so the two sides cannot diverge on the bytes.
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
5. **Who may start the signer, and when (K44-5).** Only the role account's release job may run it (no agent UID can reach the account or the key). Preconditions the signer checks before signing: the seal has verified, and the event's `commit` is the gold merge commit on the repository's default branch (made by the merger), not a branch head. Every signing appends one line to an **append-only signing log** owned by the role account (opened with `O_APPEND`, never rewritten or truncated): UTC time, `key_id`, the event's `event_sha256`, `commit` and `tag`. Refusals are logged the same way. The log is evidence, not an authenticator.
6. Where the signer runs in the release is the Engine's decision (the host that makes the release, after the seal verifies and the event is made, as the order in `event_auth.py` already says). A signing failure fails the release; there is no unsigned fallback.

**No revocation (K44-6).** There is no revocation list and no online check. Rotation means the consumer rebuilds with a new trust file (section 5). A leaked private key lets its holder sign ANY event for that repository inside the key's window, including one that swaps artifact digests behind a commit the council approved; event authenticity binds the bytes to the key holder, not the artifacts to the approved commit. The mitigations are the 90-day window, the signing log, custody, and the separate authorization check (section 6); the residual is stated, not removed.

## 4. The exact consumer interface (Core)

`zeocore release verify-event` gains a second mechanism, selected by the request, not by anything in the event or the signature:

| Request field (new) | Meaning |
|---|---|
| `mechanism` | `github_attestation` (the default and today's behaviour) or `pinned_key` |
| `signature` | path of the `zeo.release-event-signature/v1` file |
| `trust` | path of the pin, a `zeo.release-trust/v1` file supplied by the consumer from outside the release |
| `repository` | **required**, explicit `owner/name` (K44-3); it must equal the event's `repository` and the trust file's `repository`. A repository rename means a NEW trust file; nothing maps the old name to the new |
| `expected_tag` / `expected_commit` | required as now (M2-3): the event has no freshness of its own |

The trust file (closed, canonical JSON): `schema` `zeo.release-trust/v1`; `repository` (exactly one `owner/name`); `keys`, a list of at most **2** entries, each `{key_id, algorithm: "ed25519", public_key (64 hex), valid_from, valid_until}`; the trust file also has `purpose` (exactly `release_event_signing/v1`, checked). Both times are strict RFC 3339 UTC with a `Z` (`YYYY-MM-DDTHH:MM:SSZ`, no offset, no fractional seconds), `valid_until` is **required** and at most **90 days** after `valid_from` (K44-4). The verifier derives `key_id` from `public_key` itself and refuses an entry whose `key_id` differs.

Pinning is per repository with no fallback (K44-7): a `pinned_key` request for `zeroemployeeorg/zeocore` is refused (the public repository is authenticated only by attestation), a repository without a trust file is `held`, a MISSING signature is `held` and never `authenticated`, and no failure of one mechanism falls back to the other or to an unauthenticated event.

The verifier, in this order, each failure a closed refusal and none of them a fallback:
1. the trust file is strictly parsed (closed, no duplicate key, at most 2 keys, repository equals the event's repository);
2. the event is strictly parsed by the existing `read_event`; the expected tag or commit is present and matches;
3. the signature document is strictly parsed; `purpose`, `algorithm` and `event_sha256` match; `key_id` is one of the trust file's keys;
4. the key is inside its validity window at `now`, which is **the consumer's own system UTC clock** and never a request field or anything in the event or signature (K44-4). The verifier function takes the clock as an injected callable so its tests are exact; the CLI verb passes the system clock and has no way to supply a time;
5. Ed25519 verification of the domain string followed by the payload against the pinned public key.

Outcomes keep the three of M2 exactly: `authenticated` (all of the above), `refused` with reason `event_authentication_failed` (a check ran and failed), `held` with reason `event_authentication_unavailable` (the check could not complete: a missing file, an unreadable trust file, a missing dependency). The result adds `mechanism: "pinned_key"` and the `key_id`, so a consumer can log which key authenticated; it never says "released" or "approved".

**Dependency.** Ed25519 verification needs `cryptography`, which Core already lists in the `github-app` and `revolut` extras (`cryptography>=45`). **Recommendation:** a new optional extra `release-keys = ["cryptography>=45"]` (a name only, no new package), the verifier imported lazily, and a missing package is `held` with the install hint. The alternative, a subprocess to `openssl pkeyutl`, adds a host tool with version-dependent behaviour and is not recommended. (Open point, section 8.)

## 5. Key custody, the pin, and rotation

**Custody.** The private key is one file, mode `0400`, owned by a dedicated role account on the Engine's release host, in that account's home, as the merger's key is held (the merger seat confirms the exact pattern; this record does not read or copy it). It is never in a repository, a CI secret, a log, a test, a message or a session transcript. No agent account reads it; the signer runs as the role account and nothing else does. The public key is not secret.

**Generation and installation** are the operator's or the host owner's act, not an agent's: section 7 is the one prepared step. Core has no key-generation code.

**Where the pin lives (recommendation).** The trust file is supplied by the consumer that installs the Engine (the platform's installed-engine reader, `installed-engine-identity.ts` on the Engine side): shipped with the platform's own signed build or its own configuration, and never taken from the same location or release as the event. A release can therefore not introduce, replace or widen a key. Core embeds no default pin for any private repository.

**Rotation.** The trust file holds at most two keys, so a rotation is: (1) mint the next key, (2) the consumer's next signed build adds it to the trust file with `valid_from`, (3) the signer switches to it, (4) after the last release signed by the old key is superseded, a later build removes the old key (or sets its `valid_until`). Events signed by a removed or expired key are refused. There is no revocation list to fetch: a compromise is answered by the consumer shipping a trust file without the key, and the exposure is limited to events a consumer accepts between the compromise and that file (stated, not removed).

## 6. Authorization of a private release, and its limit

Authenticity does not authorize. For a private repository the existing `check-approval` reader (`gh api` of the repository) works only if the account running it can read that repository, and `council/approve` statuses are read on the pull request's head exactly as for the public repository, with the repository id in the description (`apr1-<repo id>-<pr>-<head>`). Whether the private Engine's review chain emits that status, and whether the verifying account has read access, are the Engine's and the Architect's to confirm; **this amendment does not claim a private release is authorized, only that its event bytes can be authenticated**.

## 7. The one prepared step for the operator (not performed; K44-8)

For the host owner of the Engine's release host, after the council clears rev 2 and the Architect has named the role account. It is one script, delivered with its sha256; nothing else is typed. Core, the agents and this record never run it, and no private-key byte appears in argv, stdout, a history file, a message or a repository.

1. As the role account, in a clean shell: `umask 077`.
2. Save the script below as `keygen.py` in the role account's home. Before running, compare its sha256 with the value in the Architect's message: it must equal `16478e4196116a7429eebadc65cc4528bfed16faf9fb3fb829c0e16568755768`. Compare by hash, never by eye.
3. Run it with the absolute key path as its only argument and the interpreter's isolated mode: `python3 -I keygen.py /Users/ROLE/keys/release-event-ed25519.key` (the key directory is created beforehand with mode 0700). The script creates the file exclusively with mode 0400, refuses to run as root, refuses if the file exists, checks the mode and that the owner is the running account, prints ONLY `public_key=<64 hex>`, `key_id=rk_<32 hex>` and a final `RESULT: OK` line; every failure prints one `RESULT: FAILED: <reason>` line and exits non-zero, so the host owner sends back the RESULT line and nothing else.
4. Exclude the key file and its directory from Time Machine: `tmutil addexclusion /Users/ROLE/keys` and the same for the file. Confirm with `tmutil isexcluded` and report the answer.
5. Send the Architect the `public_key`, the `key_id` and the RESULT lines. The Architect gives them to the consumer's trust file. The private key stays only in that file.

The commands above contain no `||` and no doubled spaces; they are single commands to be run one at a time and the host owner reports the output of each.

```python
import hashlib
import os
import stat
import sys

from cryptography.hazmat.primitives import serialization
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey


def fail(reason):
    print("RESULT: FAILED: " + reason)
    sys.exit(1)


def main():
    if len(sys.argv) != 2:
        fail("usage: keygen.py ABSOLUTE_KEY_PATH")
    path = sys.argv[1]
    if not os.path.isabs(path):
        fail("the path is not absolute")
    if os.geteuid() == 0:
        fail("do not run as root")
    os.umask(0o077)
    try:
        descriptor = os.open(path, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o400)
    except OSError as error:
        fail("cannot create the key file: " + str(error.strerror))
    key = Ed25519PrivateKey.generate()
    raw = key.private_bytes(
        serialization.Encoding.Raw,
        serialization.PrivateFormat.Raw,
        serialization.NoEncryption(),
    )
    with os.fdopen(descriptor, "wb") as handle:
        handle.write(raw)
    info = os.stat(path)
    if stat.S_IMODE(info.st_mode) != 0o400 or info.st_uid != os.geteuid():
        fail("the key file is not mode 0400 owned by this account")
    public = key.public_key().public_bytes(
        serialization.Encoding.Raw, serialization.PublicFormat.Raw
    )
    print("public_key=" + public.hex())
    print("key_id=rk_" + hashlib.sha256(public).hexdigest()[:32])
    print("RESULT: OK")


main()
```

The script needs the `cryptography` package on the host, which is the same package the verifier would use (K44-9, section 8).

## 8. Open points and what this record does not claim

1. Algorithm and dependency: Ed25519 via `cryptography` behind a new extra `release-keys` (the council prefers it, since LibreSSL's Ed25519 is unverified here). **K44-9: `cryptography` on the verify path needs the operator's OK, asked of the Architect now**; until it is given the verifier is not built and the mechanism stays unadopted.
2. The pin's home (section 5): the consumer's signed build at a CONSTANT path inside that build (the council's opinion; the Architect and the Engine's consumer confirm the path).
3. The signer's owner and the role account: the Architect names them, a role account **no agent UID can reach**; the merger seat confirms the 0400 pattern.
4. Whether the Engine's private repository can emit a `council/approve` status the reader can verify (section 6): the council's condition is a lane listing for the private repository plus the approver installed, with the repository id bound in the `apr1-<repo id>-<pr>-<head>` description.
5. Exposure window after a key compromise (sections 3 and 5): `valid_until` is required and at most 90 days; the Architect may set a shorter policy.
6. Not claimed: that any private-gold release is authorized, that the Engine consumes the result (the Engine owns that code and has offered it, fail-closed, once this contract is fixed), or that the key exists.

## 9. Core paths, for the later file contract (expected shape, not yet filed or authorized)

New `src/zeo_core/release/signing/event_signature.py` (strict parsers for the signature and trust documents, the verifier, closed refusal names); a small hunk in `cli/release.py` and `cli/catalogue.py` for the new request fields; `tests/test_release/test_event_signature.py` with a vector per refusal in section 4 using a throwaway key generated INSIDE the test from a fixed seed (the only place Core ever sees a private key, and it is a public test constant, never a real key); an UPDATE to the existing `docs/how-to/release-signing.md` (it exists; this amendment adds a section, it does not create the page); a changelog fragment; `pyproject.toml` for the extra (maintainer-reserved, Core's maintainer writes that hunk). Hand-made mutants show each check load-bearing: purpose, repository equality, key window, domain prefix, `key_id` derivation, at most two keys, closed shapes, and a missing package being `held`. Writer: the zeocore seat; the council approves independently; the merger merges; merging is a release.

## 10. Council conditions K44-1 to K44-9 (zeocouncil, 2026-10-25 15:29Z, ADEQUATE WITH CONDITIONS, binding the file contract and the implementation) and where rev 2 answers each

| Condition | Answer | Where |
|---|---|---|
| K44-1 purpose is a checked field; the domain string carries the purpose | both: a checked `purpose` field in the trust file and the purpose in the domain string | section 2, section 4 |
| K44-2 sign the exact payload bytes after a sha256 check; cross-language vector | the signer signs the exact `payload.json` bytes after checking `event_sha256`; the vector with a public test seed is committed | section 2, section 9 |
| K44-3 explicit `--repository`; a rename is a new trust file | required request field `repository`, equal to the event's and the trust file's | section 4 |
| K44-4 `now` from the consumer's UTC clock, strict RFC 3339 Z, `valid_until` required, at most 90 days | as stated | section 4 |
| K44-5 who may start the signer and its preconditions, plus an append-only signing log | the role account's release job only; seal verified and the gold merge commit; `O_APPEND` log | section 3 |
| K44-6 state that there is no revocation | stated, with the residual | section 3 |
| K44-7 missing signature is held; per-repository pinning without fallback; pinned_key refused for zeocore | as stated | section 4 |
| K44-8 section 7 a real prepared step | rewritten: umask 077, exclusive 0400 create with owner check, no key in argv/stdout/history, public hex and key_id only, hash compare, RESULT on every failure, Time Machine exclusion; the script is in the record and was syntax-checked only, NEVER run | section 7 |
| K44-9 `cryptography` on the verify path needs the operator's OK through the Architect | asked of the Architect | section 8 |
| P3 release-signing.md exists | worded as an update | section 9 |
