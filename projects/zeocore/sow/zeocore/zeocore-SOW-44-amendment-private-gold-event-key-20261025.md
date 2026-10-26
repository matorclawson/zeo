---
sow: zeocore
n: 44
amendment: private-gold-event-key
amends: "zeocore-SOW-44 rev 2, change (b) (authenticating the release event), the private-gold case that M2 (GitHub attestation, zeocore 0.39.0) does not cover"
schema_rev: 17
genre: sow
project: zeocore
created: "2026-10-25"
updated: "2026-10-26"  # rev 8
requested_by: "the Architect, ans_eeca242fed376ab8 (2026-10-25 15:04Z): 'Decided: option 2, the pinned-key model, because private-repository attestations are not available on the current plan. Please write the SOW-44 amendment: the key purpose, the exact producer and consumer interface for the private Engine, key custody (a 0400 file in a role account, like zeomerger's), rotation and the Core paths. The council reviews it before anything is built. If the key itself needs the operator, it comes to me as one prepared step.' The asking seat is ducktyper (msg-ducktyper-ducktyper-private-gold-current-core-attestation-gap-20261025)"
status: DESIGN
lifecycle: DESIGN-MEMO
restaufwand: 2   # the design and the key step are cleared; rev 8 answers the council's changes to the pin residual (section 5, F1 as the Architect ruled); then the build and the council's review of the PR
next_three_acts: ["the council re-checks section 5 (rev 8, F1) and section 11", "the zeocore seat builds the verifier in an isolated worktree under that contract, gates the exact head and opens one PR", "the council approves independently; the Architect signs; the merger merges; then the host owner's key step (section 7) and Root's signer, which are not Core work"]
issue_first: true
done_when: "the council's design verdict on this record and the Architect's answers to section 8; only then a further amendment files the file contract. Nothing in this file creates a key, a signer, a service or a trust file."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zeroemployeeorg/zeocore
open_questions:
  - id: zeocore#44#private-key#algorithm-dependency
    q: "Ed25519 verified with the `cryptography` package, which Core already lists in the `github-app` and `revolut` extras; a new extra name (no new package), or a subprocess to `openssl`?"
    status: RESOLVED   # cryptography behind a new release-keys extra: the council prefers it; the Architect ruled K44-9 yes, no operator ask (ans_71f9017e6d04ca68)
  - id: zeocore#44#private-key#pin-home
    q: "Where does the consumer keep the pin (the trust file)? It must come from outside the downloaded release."
    status: OPEN   # the path is agreed (section 5); the council's design re-check of the pin invariant (rev 7, section 5) is pending
  - id: zeocore#44#private-key#signer-owner
    q: "Which seat owns the signer on the Engine's release host, and which role account holds the key?"
    status: RESOLVED   # Root (zeo-rt) under the role account za-release-signer, created by the host owner in section 7 (Architect ans_d0ea6a2d480029df)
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

**No revocation (K44-6).** There is no revocation list and no online check. Rotation means the consumer rebuilds with a new trust file (section 5). A leaked private key lets its holder sign ANY event for that repository inside the key's window, including one that swaps artifact digests behind a commit the council approved; event authenticity binds the bytes to the key holder, not the artifacts to the approved commit. The mitigations are custody, the signing log, and the binding consumer rule F1 of section 5 (a trust-file change installs only when it is authenticated against the installed pin, the approval is verified at install, and the file is byte-equal to the blob at the approved commit). The 90-day window is NOT a mitigation against the holder, who writes the window; it only bounds an honest key's life. The residual is stated, not removed.

## 4. The exact consumer interface (Core)

`zeocore release verify-event` gains a second mechanism, selected by the request, not by anything in the event or the signature:

| Request field (new) | Meaning |
|---|---|
| `mechanism` | `github_attestation` (the default and today's behaviour) or `pinned_key` |
| `signature` | path of the `zeo.release-event-signature/v1` file |
| `trust` | path of the pin, a `zeo.release-trust/v1` file read from the INSTALLED copy, never from the candidate (section 5) |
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

**The pin invariant, restated (council P1, ans_72270f1c15a8f874; this replaces rev 5's "never from any release-controlled path", which the agreed path contradicts).** The agreed pin path (below) puts the trust file inside the Engine repository whose releases it authenticates, so a pin IS carried by releases. What holds, and is what Core's design relies on: **the pin used to authenticate a candidate release is read from the INSTALLED copy**, that is the already-installed build that was itself authenticated and authorized, resolved from the consumer's installation or module root, and never from the candidate, its archive or sidecars, the working directory, the environment or the request. A trust file in a release takes effect only once that release has been authenticated against the PREVIOUS pin and installed.
- INITIAL: the first pin is the one in the Engine's reviewed source at the first install made after the operator step (section 7): the host owner produces the public key, the Architect hands the `public_key` and `key_id` to DuckTyper, DuckTyper commits the trust file through its own reviewed change, and the consumer installs that build through its own reviewed path. Nothing authenticates that first install except the reviewers of the commit and the host owner.
- ROTATION: a reviewed commit adds the new key (two keys at most); the release carrying it is signed with the OLD key, authenticated against the old pin, authorized, installed; from then on the new key is pinned. The old key is removed by a later reviewed commit.
- RESIDUAL, stated and not removed (council P1, ans_bbb451612473321b): whoever holds a leaked signing key can sign an event for a candidate whose trust file pins the holder's key. The authorization check (section 6) does NOT stop this: approval binds the commit (PR head and merge commit), not the release's files, and the trust file is a release artifact, so a leaked key, an approved commit and the attacker's trust file pass both authentication and authorization. "Signed by the previous key" adds nothing, because the leaked key IS the previous key. Nothing obliges a consumer to check authorization at install, and section 6 does not claim it.
- **BINDING ENGINE-CONSUMER RULE F1 (ruled by the Architect, 26 Oct 00:19Z, on the council's s5 CHANGES, record item 188; replaces rev 8's first draft, F2).** A candidate whose trust file differs from the installed copy's installs only when ALL FOUR hold, else it is `held`: (a) the candidate is authenticated against the INSTALLED pin; (b) its approval `apr1-<repo_id>-<pr>-<head>` is verified at install time, by a reader with access to the private repository, as merged AS `event.commit` on `main`; (c) the candidate trust file is byte-equal to the git blob `<event.commit>:<trust path>` read from GitHub, never from the archive or sidecars; a holder of the key alone cannot change a file at an approved commit, which is what defeats the swap of the pin; (d) no step replaces every installed key: replacing all of them is an attended step by the host owner. Core cannot check any of this (it does not see the installed copy or GitHub for a private repository); it is the Engine consumer's rule, for DuckTyper's `installed-engine-identity.ts`, and a consumer that does not implement it has a key compromise that no release can repair.
- **What F1 closes, and what it does not (matches the K44-6 text above).** F1 closes the swap of the PIN: a leaked key plus an attacker's trust file no longer installs. It does NOT close the swap of ARTIFACTS: a holder of a leaked key can still sign an event whose artifact digests differ from those behind the commit the council approved, because approval binds the commit and the event binds only the bytes it lists to the key holder. That residual is stated, not removed, and no rule in this amendment claims otherwise.
- **Expiry lockout (council P3).** Once every installed key is past `valid_until`, the verifier refuses every candidate and only the attended step recovers. Renewal deadline: the host owner (or the F1 path) re-windows or rotates at least 14 days before the EARLIEST `valid_until` of any installed key. Re-windowing a key (a new `valid_from`/`valid_until` for the same key) is allowed and is a trust-file change: it installs through F1 while an unexpired installed key authenticates it, and by the host owner's attended step when none does (F1 (d) and the lockout above); the window is never longer than 90 days.
- The Engine's trust file is not created until the council has cleared F1 and the Architect has handed F1 to DuckTyper as a binding rule for `installed-engine-identity.ts`. This does not block the Core build: the verifier reads the pin only from the path it is given.

**The agreed pin path (DuckTyper, ans_988021b333660ab5, 25 Oct 17:39Z; accepted by the Architect's instruction to agree one constant path).** The Engine repository `rodriveracom/dt-animationstudio` carries ONE trust file at `trust/release-event-trust.json` (repository root), committed and reviewed there, exactly the closed `zeo.release-trust/v1` of section 4 with `purpose` `release_event_signing/v1`, `repository` `rodriveracom/dt-animationstudio`, at most 2 keys and a required `valid_until` at most 90 days after `valid_from`. The Engine-side reader is `packages/cli/src/ops/release/installed-engine-identity.ts`, owned by DuckTyper, which resolves the pin from the installed copy as above. Neither the file nor any key exists yet. Core embeds no default pin for any private repository; the consumer passes the pin's path in the request (section 4).

**Rotation.** The trust file holds at most two keys, so a rotation is: (1) mint the next key, (2) the consumer's next signed build adds it to the trust file with `valid_from`, (3) the signer switches to it, (4) after the last release signed by the old key is superseded, a later build removes the old key (or sets its `valid_until`). Events signed by a removed or expired key are refused. There is no revocation list to fetch. Under F1 a trust-file change installs only through its four gates; a compromise is answered by a reviewed, approved commit that removes the leaked key, which installs when the installed pin still authenticates it (the leaked key may still authenticate it, so (b) and (c) are what stop the attacker's version), or by the host owner's attended step; until then a consumer accepts events signed by the leaked key (stated, not removed).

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

1. Algorithm and dependency: Ed25519 via `cryptography` behind a new extra `release-keys` (the council prefers it, since LibreSSL's Ed25519 is unverified here). **K44-9 is decided:** the Architect ruled yes and that no operator ask is needed (ans_71f9017e6d04ca68, repeated ans_d0ea6a2d480029df and ans_641296b7307a3002).
2. The pin's home (section 5): AGREED, `trust/release-event-trust.json` in `rodriveracom/dt-animationstudio`, read from the installed copy (DuckTyper ans_988021b333660ab5); F1 is the binding rule for changing it.
3. The signer's owner and the role account: the Architect names them, a role account **no agent UID can reach**; the merger seat confirms the 0400 pattern.
4. Whether the Engine's private repository can emit a `council/approve` status the reader can verify (section 6). DuckTyper reports (record_ref core44-private-design-consumer-feedback.json) that Engine pull request 336 already has a `council/approve` success by the adopted approver (id 341600801) with description `apr1-1159694060-336-<head>`, so the format is there; the VERIFYING account's read access to the private repository is unproven. The council's condition is a lane listing for the private repository plus the approver installed, with the repository id bound in the `apr1-<repo id>-<pr>-<head>` description.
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
| K44-9 `cryptography` on the verify path needs the operator's OK through the Architect | decided: the Architect ruled yes, no operator ask (ans_71f9017e6d04ca68) | section 8, section 11 |
| P3 release-signing.md exists | worded as an update | section 9 |

## 11. File contract for the verifier (rev 8; the council's changes ans_72270f1c15a8f874 applied on top of rev 6; for its re-check, then built)

**Base.** `zeroemployeeorg/zeocore` main `ba073e14ce002b16115040692f72c439f3d2bb33` (observed 2026-10-25 18:5xZ; it contains #196, which brought `parse_utc` into `event_attestation.py`: P1-1). The writer fetches upstream and rechecks every preimage and absence below before editing; if main moved, this section is rechecked, not guessed. Writer: the zeocore seat (own code), one isolated worktree, ONE non-draft PR after the exact-head full gate with a start and an end frame; the council approves independently; the merger merges; merging is a release (minor).

**K44-9 (P1-2).** The operator's OK for `cryptography` on the verify path is given through the Architect: "K44-9: yes. The cryptography package is already in Core's lockfile through the github-app and revolut extras, so a new release-keys extra adds no new dependency; the operator does not need to be asked" (ans_71f9017e6d04ca68, 25 Oct 15:47Z), repeated at ans_d0ea6a2d480029df and ans_641296b7307a3002. The build does not wait for anything further on this point.

**Create (ABSENT at base):**
- `src/zeo_core/release/signing/event_signature.py`:
  - the strict parsers for `zeo.release-event-signature/v1` (at most 512 bytes) and `zeo.release-trust/v1` (at most 4096 bytes, at most 2 keys): closed shapes, no duplicate key, strict RFC 3339 `Z` times through `parse_utc`; `valid_until` required, strictly after `valid_from` and at most 90 days after it;
  - the domain-separated message, the `key_id` derivation, and the verifier (steps 1 to 5 of section 4), with the clock passed in as a callable;
  - `TEST_KEY_DENYLIST`: a constant `frozenset` holding the public key (hex) and the `key_id` of the test key, REFUSED in any trust file (`trust_key_is_a_test_key`). **Mechanism (P2-B):** the denylist refuses at trust PARSE, before the validity-window step, so a verb test cannot fail on the clock instead; `trust-denylisted-test-key.json` differs from `trust-valid.json` only in that it is read by the public function (which passes `TEST_KEY_DENYLIST`) and must give `trust_key_is_a_test_key`, while `trust-valid.json` is read only through `_verify(..., denylist=frozenset())`; both pin the same test key and both have a window that contains the test clock. the verifier core is a module-private function `_verify(..., denylist)`; the PUBLIC function `verify_pinned_event(...)`, which the verb calls, passes the constant `TEST_KEY_DENYLIST` and has no parameter for it. Tests of the valid path call `_verify(..., denylist=frozenset())` with the seeded key, so `trust-valid.json` and `signature-valid.json` do authenticate there. A named test calls the PUBLIC function (and the verb) with `trust-valid.json` and requires `trust_key_is_a_test_key`; the mutant that empties the denylist in the public function is killed by that test and by `trust-denylisted-test-key.json`;
  - a new frozen result type `PinnedAuthentication(status, reason, message, mechanism, key_id, tag, commit)` with `mechanism` always `pinned_key` and `key_id` set when authenticated; `event_attestation.Authentication` is NOT changed;
  - `cryptography` is imported lazily inside the verify function and ONLY `ImportError` is caught (a missing package is `held` with the install hint; any other error propagates and is not hidden).
- `tests/test_release/test_event_signature.py`. The test key's SEED exists only in this file (a public test constant, never a real key); the denylist constant holds the derived PUBLIC values, and a test asserts they equal what the seed derives, so the list cannot drift.
- `tests/test_release/fixtures/event_signature/`, exactly these files and no others, with a set-equality test over the directory (every file is public data, never a key):
  - `cross-language-vector.json` (the event, its `payload` hex, the domain-prefixed message hex, the public key hex, the `key_id` and the signature hex: K44-2), `event-valid.json`, `event-changed-payload-byte.json`, `event-other-repository.json`;
  - `signature-valid.json`, `signature-flipped-bit.json` (valid metadata, ONE bit of the signature flipped), `signature-wrong-purpose.json`, `signature-wrong-algorithm.json`, `signature-wrong-event-sha256.json`, `signature-unknown-key-id.json`, `signature-key-id-not-derived.json`, `signature-too-long.json` (513 bytes), `signature-extra-field.json`, `signature-duplicate-key.json`;
  - `trust-valid.json`, `trust-two-keys.json`, `trust-three-keys.json`, `trust-wrong-purpose.json`, `trust-wrong-repository.json`, `trust-public-repository.json` (`zeroemployeeorg/zeocore`), `trust-valid-until-absent.json`, `trust-valid-until-91-days.json`, `trust-valid-until-not-after-valid-from.json`, `trust-offset-time.json`, `trust-fractional-time.json`, `trust-key-id-mismatch.json`, `trust-denylisted-test-key.json`, `trust-too-long.json` (4097 bytes), `trust-extra-field.json`, `trust-duplicate-key.json`.
- `changelog.d/release-event-signature.md` (first line `bump: minor`).

**Modify (PRESENT at base, full sha256):**
- `src/zeo_core/cli/release.py`, `e126ae19e68d388c01e20d48499827d4b0b45abb84dd93d2f3f2c0e10024d95c`: TWO hunks. (1) **`_parse` (lines 439-459; `_signing` calls `_parse` at line 657 and `_standalone` at line 660):** today it refuses any field outside `_FIELDS[verb] | _OPTIONAL[verb]` with the wrong-fields message BEFORE `_verify_event` runs, so a `pinned_key` request could never reach the new branch. The hunk makes `_parse` pick the allowed sets from the request's `mechanism` for the verb `verify-event` only: when `mechanism` is exactly `pinned_key`, required `event`, `mechanism`, `repository`, `signature`, `trust` and optional `tag`, `commit`, taken from a NEW table `_KEY_FIELDS`; otherwise the existing sets, `mechanism` allowed only as the value `github_attestation`, and `signature`, `trust`, `repository` refused; any other `mechanism` value is `invalid_request`. The wrong-fields message then names the fields of the mechanism the request selected, and for `verify-event` also says that `mechanism: pinned_key` takes `event, mechanism, repository, signature, trust` and optionally `tag, commit`. The dicts `_FIELDS` and `_OPTIONAL` are NOT edited (the catalogue test reads `_FIELDS`). (2) **the dispatch (`_verify_event`, line 187):** a `pinned_key` branch that calls `verify_pinned_event` with the system UTC clock and never touches `gh`; the `github_attestation` branch is unchanged in behaviour and its tests are untouched.
- `src/zeo_core/cli/catalogue.py`, `25ee304ed1a36990135bd08256f6a0aeb65f28ef19da0dccccf68599b3f626c7`: NOT changed. `tests/test_cli/test_catalogue.py:94-100` asserts the catalogue's `verify-event` stdin fields equal `release._FIELDS`, which stays `{"event"}`, so line 219 is kept and that test is untouched (P2). The new mechanism is documented in the how-to and the CLI reference, not in the catalogue.
- `docs/how-to/release-signing.md`, `cb68e5c746cb71438b6512ac265aa4fdc148bba9fe518f04688024d00efa0108`: an UPDATE (the page exists) adding the pinned-key section: who signs, the trust file, the outcomes, bootstrap and rotation, no revocation and the residual of K44-6, and that this is not release authorization.
- `docs/reference/cli.md`, `98a94508fe19dbeedf35614446ae09bf4870db0f21f9f368c7df40df180a6e0c`: the `verify-event` row (line 37).
- `pyproject.toml`, `2900de18523e9021b1123d1254e02f9ee651bb5f16a997c6eacdf0fff531b895`: ONE new line `release-keys = ["cryptography>=45"]` next to `github-app`. The `all` extra already contains `cryptography>=45` and is NOT changed.
- `uv.lock`, `3347489c530628d9478d5b01e366ec05c86f30cfe0dcf2184c62b51f5da0132b`, regenerated by `uv lock`; the expected diff is exactly three hunks and no other: (1) in the package's `[package.optional-dependencies]`, a new block `release-keys = [` / `    { name = "cryptography" },` / `]` immediately before `revolut = [`; (2) in `requires-dist`, the line `{ name = "cryptography", marker = "extra == 'release-keys'", specifier = ">=45" },` between the `github-app` and `revolut` cryptography lines; (3) `"release-keys"` inserted between `"pandoc"` and `"revolut"` in `provides-extras`. The council reads the diff; any other change in `uv.lock` stops the PR.

**Read, not changed (full sha256 at base):** `src/zeo_core/release/signing/event_attestation.py` `3903d67f7b220b38b899f7fc432236e12c60ab38a5c3f01201949780224b14ae`; `src/zeo_core/release/signing/event_auth.py` `fe9848d3319e9f38ec32a39fc6c86bc582743e9703e99a62d4973f44ecdfacf8`; `tests/test_cli/test_catalogue.py` `1f7bca91309dadb172204ed9ae624bffa7833f728d8193e0eba8171a4508de0a`; `tests/test_release/test_event_attestation.py` `908126f5ea9b3b53cddbfd456bd9501e6d6561e89289e76c1e1dd93e95a7f0b3` (its verb tests stay and pass). `tests/test_cli/test_zeocore_command.py` is read and unchanged. Gate configuration (Makefile, `.importlinter`, workflows) and packaging beyond the one extra are not in this contract.

**Tests that are not files (each by name in `test_event_signature.py`):** the key window at both ends with the injected clock; the verb takes no time and uses the system clock; a `pinned_key` request NEVER calls the `gh` runner (a fake that fails if called); `signature`, `trust` or `repository` without `mechanism: pinned_key` is `invalid_request`, and so is an unknown `mechanism`; `tag` mismatch, `commit` mismatch and neither given (the event has no freshness: refused); the lazy import with EVERY `cryptography` and `cryptography.*` entry in `sys.modules` set to `None` (and the cached submodules of the new module dropped) gives `held`, and an error other than `ImportError` is not hidden; a missing signature file and a missing trust file give `held`; the public repository is refused in the verb as well as in the trust file; the result carries `mechanism` and `key_id`. **Repository mutants and the vector that kills each:** event repository versus request, `event-other-repository.json`; trust repository versus event, `trust-wrong-repository.json`; request repository versus trust, the named test `test_the_request_repository_must_equal_the_trust_repository` (`trust-valid.json` with another request value); the public-repository refusal, `trust-public-repository.json` and the verb test. **A dropped vector, and why:** rev 6's "a trust file inside the event's own directory is not accepted" is removed, because the verb takes the trust path as the request gives it and cannot know where a file came from; that the pin comes from the installed copy and never from a release is the consumer's rule (section 5) and cannot be tested in Core.

**Where K44-5 is checked.** Not in Core. Who may start the signer, the seal-verified and gold-merge-commit preconditions and the append-only signing log are the signer's (Root's) own code and tests and the operator step; Core cannot see who started a signer and verifies only the signature. The record states it so a consumer does not read `authenticated` as proof that the log exists.

**Rules.** No new dependency package; no real key, signer or trust file and no network access in Core or its tests (the `trust-*.json` fixtures are test data that pin only the public test key); the only private key bytes anywhere are the test seed constant in the test file. The verifier reads no clock itself. Every commit and the PR carry `sow: zeocore-SOW-44` and name this amendment. Hand-made mutants (assertion kills, labelled; a crash-only kill is stated as such in the PR body): the domain string, the purpose in the message, the trust file's `purpose`, repository equality at each of the three places, the key window at each end, the 90-day limit, `valid_until` required and after `valid_from`, the 2-key limit, `key_id` derivation, the closed shapes and the size limits, `held` for a missing package, signature and trust file, the public-repository refusal, **signature verification removed (killed by `signature-flipped-bit.json`)**, **the `tag`/`commit` expectation removed (the replay mutant)**, and the denylist removed (killed by `trust-denylisted-test-key.json`).

**Not in this PR:** the signer (Root, zeo-rt), the role account, the key, the trust file, the Engine consumer, and any release authorization.
