---
sow: zeocore
n: 44
amendment: private-gold-event-key
amends: "zeocore-SOW-44 rev 2, change (b) (authenticating the release event), the private-gold case that M2 (GitHub attestation, zeocore 0.39.0) does not cover"
schema_rev: 17
genre: sow
project: zeocore
created: "2026-10-25"
updated: "2026-10-25"  # rev 5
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
- Signed bytes: `b"zeo.release-event-signature/v1\nrelease_event_signing/v1\n" + payload` (K44-1: the purpose is in the domain string, so the domain string IS the binding, AND the trust file carries a `purpose` field that the verifier checks equals `release_event_signing/v1`; either alone would be enough to refuse a wrong-purpose key, both are required). `payload` is the exact `payload.json` bytes: the event's canonical bytes as `read_event` returns them (every field but `event_sha256`, sorted keys, no spaces; the codec of `.github/release/event.py`). The signer RECOMPUTES these bytes from the event with the codec, checks that their sha256 equals the event's `event_sha256` (so a recomputation that differed by a byte would refuse, and cannot be signed by mistake), and signs those very bytes; nobody re-serializes them afterwards (K44-2). A **cross-language vector** is committed with the implementation: one event, its `payload` in hex, the domain-prefixed message in hex and the signature from a PUBLIC test seed (a test constant, never a real key), checked by Core's tests and by the signer's own tests in whatever language it is written, so the two sides cannot diverge on the bytes.
- The event already binds `repository`, `tag`, `tag_object`, `commit`, `tree`, every artifact digest and the notes digest, so one signature over it covers them; nothing is re-encoded.

## 3. The exact producer interface (the private Engine's release host)

The producer is a small signer on the Engine's release host, run by the role account that holds the key (section 5). **Assignment (the Architect, ans_71f9017e6d04ca68 and ans_d0ea6a2d480029df):** the signer is owned by Root (zeo-rt), under the macOS role account `za-release-signer`, which no agent user can reach and which the host owner creates in the section 7 step; the Engine owns only the later consumer. It is NOT part of Core: Core ships the verifier only, and never holds, generates or touches a signing key. Contract of the signer, which the Engine owns:

1. Input: the path of the finished `release-event.json` (the file that will be uploaded). The signer first runs the same strictness as `read_event` (exactly the event's fields, schema `zeo.release-event/v1`, `event_sha256` equal to the digest of the payload) and refuses to sign anything else.
2. The signer is run with an explicit `--repository owner/name` (the producer's counterpart of the consumer's request field) and refuses unless the event's `repository` equals it AND is the one repository its key is minted for (a second check; the key is also bound to the repository in the trust file).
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
| `tag` / `commit` | the existing `verify-event` request spellings (no new names); at least one is required, as now (M2-3): the event has no freshness of its own. The same `tag`/`commit` values the public path takes |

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

**Bootstrap, initial and rotation (DuckTyper's point 1).** The pin never comes from the release it authenticates: not from the Engine archive, a sidecar, a release asset or any release-controlled path. INITIAL: the host owner's step (section 7) produces the public key; the Architect hands the `public_key` and `key_id` to the consumer; the consumer adds them to the trust file in its OWN reviewed change and its own signed build. ROTATION: a new consumer build with the new key added (and later the old one removed), never a release that carries a key. Until a consumer build carries the pin, the answer is `held`.

**The agreed pin path (DuckTyper, ans_988021b333660ab5, 25 Oct 17:39Z; accepted by the Architect's instruction to agree one constant path).** The Engine repository `rodriveracom/dt-animationstudio` carries ONE trust file at `trust/release-event-trust.json` (repository root), committed and reviewed there, exactly the closed `zeo.release-trust/v1` of section 4 with `purpose` `release_event_signing/v1`, `repository` `rodriveracom/dt-animationstudio`, at most 2 keys and a required `valid_until` at most 90 days after `valid_from`. The Engine-side reader is `packages/cli/src/ops/release/installed-engine-identity.ts`, owned by DuckTyper, which resolves the pin from the already-trusted consumer installation or module root and never from the working directory, the environment, the request, the incoming candidate, the archive or a sidecar. Neither the file nor any key exists yet.

**Where the pin lives (recommendation).** The trust file is supplied by the consumer that installs the Engine (the platform's installed-engine reader, `installed-engine-identity.ts` on the Engine side): shipped with the platform's own signed build or its own configuration, and never taken from the same location or release as the event. A release can therefore not introduce, replace or widen a key. Core embeds no default pin for any private repository.

**Rotation.** The trust file holds at most two keys, so a rotation is: (1) mint the next key, (2) the consumer's next signed build adds it to the trust file with `valid_from`, (3) the signer switches to it, (4) after the last release signed by the old key is superseded, a later build removes the old key (or sets its `valid_until`). Events signed by a removed or expired key are refused. There is no revocation list to fetch: a compromise is answered by the consumer shipping a trust file without the key, and the exposure is limited to events a consumer accepts between the compromise and that file (stated, not removed).

## 6. Authorization of a private release, and its limit

Authenticity does not authorize. For a private repository the existing `check-approval` reader (`gh api` of the repository) works only if the account running it can read that repository, and `council/approve` statuses are read on the pull request's head exactly as for the public repository, with the repository id in the description (`apr1-<repo id>-<pr>-<head>`). Whether the private Engine's review chain emits that status, and whether the verifying account has read access, are the Engine's and the Architect's to confirm; **this amendment does not claim a private release is authorized, only that its event bytes can be authenticated**.

## 7. The one prepared step for the operator (not performed; K44-8, rev 5)

For the host owner of the Engine's release host (an administrator of that host, not an agent), after the council clears this revision. The signer is owned by Root (zeo-rt) under the role account `za-release-signer`, which the host owner creates in this step (the Architect's ruling, ans_d0ea6a2d480029df). Core, the agents and this record never run it, and no private-key byte appears in argv, stdout, a history file, a message or a repository.

| File | sha256 (full 64) |
|---|---|
| `keygen.py` | `e06c8765a93d5232f64a992162a8ecf5d1613152faa687a0dca5a794ef1a7084` |
| `keytool-requirements.txt` | `11eb177f01f2eeed6f590b25f2be91be85202ed500dde39fe4cf36807afff477` |

**The DROP (K8-3).** The Architect named the evidence directory `/Volumes/ZeoWork/zeo-evidence/zeocore/private-key-step/` as the source. That directory is owned by an agent user, so it is the SOURCE only, never the DROP: the council's rule is that the DROP is a directory NO agent UID can write. The DROP is `/opt/zeo-release-step` on the release host, created by the host owner as `root:wheel`, mode 0755, its files 0444; the host owner copies the two files into it from a copy of the source that the Architect delivers by a channel the host owner trusts (the source path is `SRC` below). `sudo install` follows symlinks and reads whatever `SRC` is, so trust comes from the full-64 hash check that follows every copy, not from the copy. The Architect confirms the DROP path with the host owner.

Every command uses absolute paths and none changes directory (the one shell opened in step 4 is a login-free shell used only so `umask` applies). Run them one at a time and send back the full output of each; each prints a RESULT line, and any RESULT: FAILED stops the step. The account-creation syntax in step 2 is the macOS tool's usual form and has NOT been run by an agent; the host owner confirms it against the host's macOS version.

1. DROP, as the host owner: `if sudo install -d -o root -g wheel -m 0755 /opt/zeo-release-step; then echo "RESULT: OK drop directory"; else echo "RESULT: FAILED drop directory"; fi`; then `if sudo install -o root -g wheel -m 0444 SRC/keygen.py /opt/zeo-release-step/keygen.py; then echo "RESULT: OK drop keygen.py"; else echo "RESULT: FAILED drop keygen.py"; fi` and the same for `keytool-requirements.txt`. Then the two hash checks on the DROP copies:
   `if [ "$(shasum -a 256 /opt/zeo-release-step/keygen.py | awk '{print $1}')" = "e06c8765a93d5232f64a992162a8ecf5d1613152faa687a0dca5a794ef1a7084" ]; then echo "RESULT: OK drop keygen.py hash matches"; else echo "RESULT: FAILED drop keygen.py hash differs"; fi`
   `if [ "$(shasum -a 256 /opt/zeo-release-step/keytool-requirements.txt | awk '{print $1}')" = "11eb177f01f2eeed6f590b25f2be91be85202ed500dde39fe4cf36807afff477" ]; then echo "RESULT: OK drop requirements hash matches"; else echo "RESULT: FAILED drop requirements hash differs"; fi`
2. The role account and its home, as the host owner: `if sudo sysadminctl -addUser za-release-signer -fullName "ZEO release signer" -shell /bin/zsh; then echo "RESULT: OK account"; else echo "RESULT: FAILED account"; fi`, then `if sudo createhomedir -c -u za-release-signer; then echo "RESULT: OK home"; else echo "RESULT: FAILED home"; fi`. The account has no administrator right and is not added to any group an agent user is in.
3. The work directory and the files, from the DROP, as the host owner: `sudo install -d -o za-release-signer -m 0700 /Users/za-release-signer/keystep`, then `sudo install -o za-release-signer -m 0400 /opt/zeo-release-step/keygen.py /Users/za-release-signer/keystep/keygen.py` and `sudo install -o za-release-signer -m 0400 /opt/zeo-release-step/keytool-requirements.txt /Users/za-release-signer/keystep/keytool-requirements.txt` (each wrapped in the same if/else RESULT form as step 1).
4. Become the role account in a shell that reads no startup file, and apply the umask: `sudo -u za-release-signer -H /bin/zsh -f`, then `umask 077`. Steps 5 to 11 run in that shell.
5. The two hash checks, in full, on the role account's copies:
   `if [ "$(shasum -a 256 /Users/za-release-signer/keystep/keygen.py | awk '{print $1}')" = "e06c8765a93d5232f64a992162a8ecf5d1613152faa687a0dca5a794ef1a7084" ]; then echo "RESULT: OK keygen.py hash matches"; else echo "RESULT: FAILED keygen.py hash differs"; fi`
   `if [ "$(shasum -a 256 /Users/za-release-signer/keystep/keytool-requirements.txt | awk '{print $1}')" = "11eb177f01f2eeed6f590b25f2be91be85202ed500dde39fe4cf36807afff477" ]; then echo "RESULT: OK requirements hash matches"; else echo "RESULT: FAILED requirements hash differs"; fi`
6. The interpreter: a Python 3.11 or newer that the host owner names by absolute path as `PY` (Command Line Tools `/usr/bin/python3` is 3.9 and is refused; Homebrew's Python refuses `pip install` outside a virtual environment, PEP 668, so a venv is used). Check it: `PY -I -c "import sys; print('RESULT: OK python ' + sys.version.split()[0] + ' at ' + sys.executable) if sys.version_info >= (3, 11) else print('RESULT: FAILED python is older than 3.11')"`.
7. The venv and install, a RESULT after each: `if PY -m venv /Users/za-release-signer/keytool-venv; then echo "RESULT: OK venv"; else echo "RESULT: FAILED venv"; fi`, then `if /Users/za-release-signer/keytool-venv/bin/python -m pip install --require-hashes --only-binary :all: -r /Users/za-release-signer/keystep/keytool-requirements.txt; then echo "RESULT: OK install"; else echo "RESULT: FAILED install"; fi`. The requirements file carries 148 hashes of the wheels and source distribution of `cryptography`, `cffi` and `pycparser` (generated by `uv pip compile --generate-hashes` for `cryptography==50.0.0`); which wheel pip uses depends on the interpreter, and the Python 3.11 floor is this record's rule, enforced inside `keygen.py`.
8. The import pre-check, which creates nothing: `/Users/za-release-signer/keytool-venv/bin/python -I /Users/za-release-signer/keystep/keygen.py --check`, printing `RESULT: OK check: cryptography <version> python <version> at <path>`.
9. The key directory and its Time Machine exclusion, BEFORE any key exists, a RESULT after each: `if mkdir -m 0700 /Users/za-release-signer/keys; then echo "RESULT: OK key directory"; else echo "RESULT: FAILED key directory"; fi`, then `if tmutil addexclusion /Users/za-release-signer/keys; then echo "RESULT: OK exclusion added"; else echo "RESULT: FAILED exclusion"; fi`, then `tmutil isexcluded /Users/za-release-signer/keys`, which must print `[Excluded]` and the directory on one line. The script enforces this too (K8-1): `keygen.py` runs `tmutil isexcluded` itself, requires exit 0 and a line that is exactly `[Excluded]` and the directory, and refuses otherwise; it also refuses unless the directory is a real directory (a link is refused: `lstat`), mode 0700 and owned by the running account.
10. The key: `/Users/za-release-signer/keytool-venv/bin/python -I /Users/za-release-signer/keystep/keygen.py /Users/za-release-signer/keys/release-event-ed25519.key`. The script refuses root; refuses unless Python is 3.11 or newer; creates the file exclusively with mode 0400 and checks the OPEN descriptor (a plain file, one link, mode 0400, owned by the running account) before writing; writes the 32 raw bytes, `fsync`s the file and, on macOS, `F_FULLFSYNC`s it, checks the length on the same descriptor, and `fsync`s (and `F_FULLFSYNC`s) the directory; only then prints ONLY `public_key=<64 hex>`, `key_id=rk_<32 hex>` and `RESULT: OK`. On ANY failure after the file exists, including Ctrl-C (which is then re-raised), it removes its own partial file only if the file at the path is still the one it created (same device and inode), and prints one `RESULT: FAILED: <cause with its reason>: <remedy>` line; if this run created no file it could verify, it removes nothing and says to inspect the path. The key bytes never appear in argv, stdout or the environment.
11. Send the Architect the `public_key` and `key_id` lines and every RESULT line. The `public_key` is public; the `key_id` is derived from the raw 32 public bytes, so no SPKI wrapper check applies (the format is raw on both sides). The Architect gives the public key and `key_id` to the consumer (section 5, bootstrap). The private key stays only in that file.

Shell hygiene: no command above contains a doubled space, and none contains two vertical bars in a row. The Python file's own leading indentation is in the FILE, which is why it ships as a file and is hash-compared, never pasted. `keygen.py` was syntax-checked; its `--check`, usage and absolute-path refusals and its directory check (refusing a directory that is not excluded from Time Machine, a missing one and a wrong-mode one) were exercised on throwaway directories, and its exact-line parse of `tmutil isexcluded` on sample output; **the key-creating path has never been run by an agent**, and none will.

```python
import fcntl
import hashlib
import os
import stat
import subprocess
import sys


def fail(reason):
    print("RESULT: FAILED: " + reason)
    sys.exit(1)


if sys.version_info < (3, 11):
    fail("python 3.11 or newer is required, this is " + sys.version.split()[0])
try:
    from cryptography.hazmat.primitives import serialization
    from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
except Exception as error:
    fail("cryptography is not importable by " + sys.executable + ": " + type(error).__name__)


def check_directory(directory):
    try:
        info = os.lstat(directory)
    except OSError as error:
        fail("the key directory is not readable: " + str(error.strerror))
    if not stat.S_ISDIR(info.st_mode):
        fail("the key directory is not a real directory (a link is refused)")
    if stat.S_IMODE(info.st_mode) != 0o700 or info.st_uid != os.geteuid():
        fail("the key directory is not mode 0700 owned by this account")
    if sys.platform == "darwin":
        try:
            answer = subprocess.run(
                ["/usr/bin/tmutil", "isexcluded", directory],
                capture_output=True,
                text=True,
                timeout=30,
                check=False,
            )
        except Exception as error:
            fail("tmutil isexcluded did not run: " + type(error).__name__)
        listed = [line.split(None, 1) for line in answer.stdout.splitlines()]
        excluded = answer.returncode == 0 and ["[Excluded]", directory] in [
            [part.strip() for part in pair] for pair in listed
        ]
        if not excluded:
            fail("the key directory is not excluded from Time Machine: run tmutil addexclusion on it first")


def main():
    if len(sys.argv) == 2 and sys.argv[1] == "--check":
        import cryptography

        print(
            "RESULT: OK check: cryptography "
            + cryptography.__version__
            + " python "
            + sys.version.split()[0]
            + " at "
            + sys.executable
        )
        sys.exit(0)
    if len(sys.argv) != 2:
        fail("usage: keygen.py --check or keygen.py ABSOLUTE_KEY_PATH")
    path = sys.argv[1]
    if not os.path.isabs(path):
        fail("the path is not absolute")
    if os.geteuid() == 0:
        fail("do not run as root")
    check_directory(os.path.dirname(path))
    os.umask(0o077)
    descriptor = None
    created = None
    try:
        descriptor = os.open(path, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o400)
        created = os.fstat(descriptor)
        if not stat.S_ISREG(created.st_mode) or created.st_nlink != 1:
            raise ValueError("the open key file is not a plain single-link file")
        if stat.S_IMODE(created.st_mode) != 0o400 or created.st_uid != os.geteuid():
            raise ValueError("the open key file is not mode 0400 owned by this account")
        key = Ed25519PrivateKey.generate()
        raw = key.private_bytes(
            serialization.Encoding.Raw,
            serialization.PrivateFormat.Raw,
            serialization.NoEncryption(),
        )
        with os.fdopen(descriptor, "wb") as handle:
            handle.write(raw)
            handle.flush()
            os.fsync(handle.fileno())
            if sys.platform == "darwin":
                fcntl.fcntl(handle.fileno(), fcntl.F_FULLFSYNC)
            if os.fstat(handle.fileno()).st_size != 32:
                raise ValueError("the key file has the wrong length")
        folder = os.open(os.path.dirname(path), os.O_RDONLY)
        try:
            os.fsync(folder)
            if sys.platform == "darwin":
                fcntl.fcntl(folder, fcntl.F_FULLFSYNC)
        finally:
            os.close(folder)
        public = key.public_key().public_bytes(
            serialization.Encoding.Raw, serialization.PublicFormat.Raw
        )
        if len(public) != 32:
            raise ValueError("the public key has the wrong length")
    except BaseException as error:
        reason = type(error).__name__
        if isinstance(error, (ValueError, OSError)):
            reason += ": " + str(error)
        if created is None:
            remedy = "this run created no file it could verify; inspect " + path + " before running again"
        else:
            try:
                now = os.lstat(path)
                if (now.st_dev, now.st_ino) == (created.st_dev, created.st_ino):
                    os.unlink(path)
                    remedy = "the partial key file was removed; fix the cause and run again"
                else:
                    remedy = "the file at " + path + " is not the one this run created; inspect it, do not trust it"
            except OSError:
                remedy = "remove " + path + " by hand as this account, then run again"
        print("RESULT: FAILED: " + reason + ": " + remedy)
        if isinstance(error, KeyboardInterrupt):
            raise
        sys.exit(1)
    print("public_key=" + public.hex())
    print("key_id=rk_" + hashlib.sha256(public).hexdigest()[:32])
    print("RESULT: OK")


main()
```

(Rev 5, 25 Oct 16:5xZ: the council's rev-4 record (ans_f7d5b3f114ad1891, item 86) K8-3 P2 (the DROP is a root-owned directory no agent UID can write; the evidence directory is only the source) and its P3s (the ValueError reason printed, exact-line `tmutil` parsing with its exit code, KeyboardInterrupt re-raised and the open inside the guarded block, `F_FULLFSYNC` and a directory fsync, RESULT on the account and directory steps, and the commands to create and become the role account), plus DuckTyper's four points (the pin's bootstrap, the `tag`/`commit` spellings, the checked `purpose` which rev 2 already carries, and the named signer owner) and the Architect's naming of the role account and the signer owner. Rev 4, 25 Oct 16:3xZ: K8-1 (script refuses a directory not excluded from Time Machine), K8-2 (fsync, fstat on the descriptor), K8-3 (the host owner places the files; absolute paths) and the P3s (identity-checked unlink, BaseException, regular single-link file, lstat of the directory, in-script Python 3.11 floor, RESULT on steps 3-4, the second hash line written out, the wheel-tag wording) answer the council's ans_04ab1edf99dec868. Rev 3, 25 Oct 15:5xZ: K44-8 answered per the council's re-clear ans_a06855b9c078c0df: interpreter and venv with hash-pinned requirements and an import pre-check; files with a one-line full-hash compare; Time Machine exclusion before the key; failure paths print RESULT and remove the partial file; fstat before write; directory created and checked by command; output instructions reconciled; SPKI check moot. P3s: payload recomputation, the producer's `--repository`, and who creates the role account.)

## 8. Open points and what this record does not claim

1. Algorithm and dependency: Ed25519 via `cryptography` behind a new extra `release-keys` (the council prefers it, since LibreSSL's Ed25519 is unverified here). **K44-9: `cryptography` on the verify path needs the operator's OK, asked of the Architect now**; until it is given the verifier is not built and the mechanism stays unadopted.
2. The pin's home (section 5): the consumer's signed build at a CONSTANT path inside that build (the council's opinion; the Architect and the Engine's consumer confirm the path).
3. The signer's owner and the role account: the Architect names them, a role account **no agent UID can reach**; the merger seat confirms the 0400 pattern.
4. Whether the Engine's private repository can emit a `council/approve` status the reader can verify (section 6). DuckTyper reports (record_ref core44-private-design-consumer-feedback.json) that Engine pull request 336 already has a `council/approve` success by the adopted approver (id 341600801) with description `apr1-1159694060-336-<head>`, so the format is there; the VERIFYING account's read access to the private repository is unproven. The council's condition: the council's condition is a lane listing for the private repository plus the approver installed, with the repository id bound in the `apr1-<repo id>-<pr>-<head>` description.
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

## 11. File contract for the verifier (proposed after the council's clear of the design and the key step, ans_a6bf84070186631a; for the council's check, then built)

**Base.** `zeroemployeeorg/zeocore` main `f9892700bc1381d69ae8e4cea0410dfdb347905a` (observed 2026-10-25 17:3xZ, after #195 and 0.42.1). The writer fetches upstream and rechecks every preimage and absence below before editing; if main moved, this section is rechecked, not guessed. Writer: the zeocore seat (own code), one isolated worktree, ONE non-draft PR after the exact-head full gate with a start and an end frame; the council approves independently; the merger merges; merging is a release (minor).

**Create (ABSENT at base):**
- `src/zeo_core/release/signing/event_signature.py`: the strict parsers for `zeo.release-event-signature/v1` and `zeo.release-trust/v1` (closed, canonical, no duplicate key, at most 512 bytes for the signature document and 4096 for the trust file, at most 2 keys), the domain-separated message, the verifier (steps 1 to 5 of section 4), the `key_id` derivation, a strict RFC 3339 `Z` parser (reusing `parse_utc` of `event_attestation.py`), closed refusal names. Imports: the standard library, `zeo_core.release.signing.event_auth` (`read_event`) and `event_attestation` (`Authentication`, `Expected`, `parse_utc`); `cryptography` is imported lazily inside the verify function and a missing package is `held` with the install hint (K44-9).
- `tests/test_release/test_event_signature.py`, and `tests/test_release/fixtures/event_signature/` with exactly one file per vector, a set-equality test over the directory: the cross-language vector (K44-2: one event, its `payload` hex, the domain-prefixed message hex, the signature from a PUBLIC test seed written in the test as a constant, never a real key), valid signature, wrong purpose in the trust file, wrong `purpose` or `algorithm` in the signature, unknown or third key, `key_id` that is not the derived one, key before `valid_from`, key after `valid_until`, `valid_until` absent or more than 90 days after `valid_from`, an offset or fractional time, repository mismatch (event, trust file and request each), the public repository refused, a missing signature (held), a missing trust file (held), a missing `cryptography` (held), a signature over a different event (`event_sha256` mismatch), a signature over the right event with one byte of the payload changed, a trust file inside the event's own directory is NOT accepted by name (the path comes from the request, and the record states the consumer must supply it from outside the release), the Python clock is the system clock (the verb has no time argument).
- `changelog.d/release-event-signature.md` (first line `bump: minor`).

**Modify (PRESENT at base):**
- `src/zeo_core/cli/release.py`, sha256 `e126ae19e68d388c01e20d48499827d4b0b45abb84dd93d2f3f2c0e10024d95c`: the request-field tables for `verify-event` (lines 156 and 167: allow `mechanism`, `repository`, `signature`, `trust` only when `mechanism` is `pinned_key`; `event` and at least one of `tag` or `commit` as today), and the `_verify_event` dispatch (line 187): a `pinned_key` branch that calls the new module with the system UTC clock; the default `github_attestation` branch is byte-for-byte unchanged in behaviour (its tests are untouched). The module docstring gains two sentences.
- `src/zeo_core/cli/catalogue.py`, sha256 `25ee304ed1a36990135bd08256f6a0aeb65f28ef19da0dccccf68599b3f626c7`: the `verify-event` entry (lines 207 and 219) names the new optional fields.
- `docs/how-to/release-signing.md`, sha256 `cb68e5c746cb71438b6512ac265aa4fdc148bba9fe518f04688024d00efa0108`: an UPDATE adding the pinned-key section (who signs, the trust file, the outcomes, bootstrap and rotation, no revocation, the residual of K44-6); it states that this mechanism is not release authorization.
- `docs/reference/cli.md`, sha256 `98a94508fe19dbeedf35614446ae09bf4870db0f21f9f368c7df40df180a6e0c`: the `verify-event` row (line 37).
- `pyproject.toml`, sha256 `2900de18523e9021b1123d1254e02f9ee651bb5f16a997c6eacdf0fff531b895`: one new optional extra `release-keys = ["cryptography>=45"]` next to `github-app` (line 186), and the same package in the aggregate extra if the file has one for the test environment (the writer states which). `uv.lock`, sha256 `3347489c530628d9478d5b01e366ec05c86f30cfe0dcf2184c62b51f5da0132b`, is regenerated by `uv lock` and the diff must be only the new extra (cryptography is already locked at 50.0.0); the council reads that diff.

**Read, not changed:** `src/zeo_core/release/signing/event_attestation.py` (`7bc84f9a…`) and `event_auth.py`; `tests/test_release/test_event_attestation.py` (the existing verb tests stay and pass); `tests/test_cli/test_catalogue.py` and `tests/test_cli/test_zeocore_command.py` (if the catalogue change makes one fail, that file is a further amendment filed first). Gate configuration (Makefile, `.importlinter`, workflows) and packaging beyond the one extra are not in this contract.

**Rules.** No new dependency package (the extra names `cryptography`, already locked); no key, signer, trust file or network access in Core or its tests; the only private key bytes anywhere are the public test seed constant. The verifier reads no clock itself: the verb passes the system UTC clock into the function. Every commit and the PR carry `sow: zeocore-SOW-44` and name this amendment. Hand-made mutants (assertion kills, labelled) show each check load-bearing: the domain string and the purpose in it, the trust file's `purpose`, repository equality (three places), the key window both ends, the 90-day limit, `valid_until` required, the 2-key limit, `key_id` derivation, the closed shapes, `held` for a missing package, signature, trust file, and the public-repository refusal. The PR body states plainly any mutant killed only by a crash.

**Not in this PR:** the signer (Root, zeo-rt), the role account, the key, the trust file, the Engine consumer, and any release authorization.
