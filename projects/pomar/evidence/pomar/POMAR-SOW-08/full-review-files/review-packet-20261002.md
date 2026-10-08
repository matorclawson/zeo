# POMAR's review packet for the adviser, 2026-10-02

This packet holds the full scripts, not summaries (the council's note of 2026-10-02 05:57Z). It's built at Rod's request for the adviser. Every file's sha256 is in `SHA256SUMS`; check it with `shasum -a 256 -c SHA256SUMS`.

## 1. The upgrade, `opP-v11.sh` (target `72f4b4fe`, unchanged)
- **The script:** `opP-v11.sh`, 722 lines, sha256 `af7a2e1c30d4eef7605f993cf4b722d88905b63b915d2b5e640a224249ff0c83`.
- **What v11 adds:** before the stop, `settle` requires that the control socket's path appears exactly once in `lsof -a -p MANAGER -U` (the listener only). That means no connection made before the chmod is still open to carry a request after the last idle check. **This is the gap in the council's 23:11Z §1.**
- **The diffs:** `opP-v10-to-v11.diff`, and `opP-v7-to-v11.diff` for a reader who holds v7.
- **The finding-to-test table:** `opP-v11-finding-to-test.md`.
- **Tests:**
  - `p11-sandbox-test.out`: 81 of 81;
  - `p11-sandbox-vs-v10.out`: the same sandbox against v10, where exactly the 3 new cases fail. With a connection held open, v10 completes the upgrade.
  - `p11-keys-sandbox-test.out`: 19 of 19.

## 2. CI-4, `opCI4.sh` v4 (zeo-ci joins pomarctl; after v11 and CI-1)
- **The script:** `opCI4.sh`, 183 lines, sha256 `5c2e98c0f45f500545f7274712a4579d1ecef732606a2fe9fd49f72fdc63b373`. v4 replaces v3 (`b010a8ed…`), which was never reviewed.
- **Why v4:** the council's finding 2 on CI-1 (a failed probe read as absence or denial) also held for CI-4 v3. So in v4:
  - **membership** is read from `dsmemberutil`'s words, and a lookup that fails is a FAIL;
  - **each "cannot" readback** first checks that its target exists and that commands run as zeo-ci, and counts only an exact "Permission denied".
  - **The signing key** is opened for 0 bytes and never read.
- **The diff:** `opCI4-v3-to-v4.diff`.
- **Tests:**
  - `ci4-sandbox-test.out`: 28 of 28, with 5 new fault cases;
  - `ci4-sandbox-vs-v3.out`: the same sandbox against v3, where 12 fail, including all 5 new cases.

## 3. The gateway drafts (no run line; key generation and binding are Rod's acts)
- **`opGK.sh`:** 127 lines, sha256 `bb0d4c03e7792f91ba1e0021204d9d551c4541cbac1206d91144626d0814a826`. It makes the key, pins the host key, and shows both.
- **`pomar-inbox`:** 173 lines, sha256 `b76d9024106f8075197642883db0436b9a046d8ea77b971754b0192b2b5ff61b`. It's the five-verb client.
- **`gateway-contract.md`:** the input and reply contract. It marks what ZEO-RT's code confirms, what's recorded, and what's assumed and goes to ZEO-RT now. It also lists the binding checks and the revocation the council made conditions of the passphrase-less key.
- **Tests, with synthetic canaries only:**
  - `inbox-sandbox-output.txt`: 33 of 33, including a `ps` sweep on every call and a static check against `secret-uses.reviewed`;
  - `gk-sandbox-output.txt`: 21 of 21;
  - `mutants-output.txt`: 6 of 6 caught.

## What's asked
- **Clear v11 and CI-4 v4,** in the order v11 → CI-1 (ZEO-RT's) → CI-4.
- **Clear the gateway drafts,** subject to the contract with ZEO-RT.

## SHA256SUMS

```
1fc5cb833f3a9a27ecab1f15a798b2f9cf4b09a3512c63d1ed2de2af2d6ede19  00-README.md
0a1b7e32e1ebe314fa832375256c57d0f0b92991b3d4336c411ad86db9296d5c  ci4-sandbox-test.out
2083251ac1fb99031d20bae0dd4b7b1c21e40cf7bd3420d3fa601a53943361c8  ci4-sandbox-vs-v3.out
5779af46fc112057987e615266cfe680f156ac34defa72fd64e0ddc973b458cd  gateway-contract.md
07c96c0615fa0d05bd17c324061c92938d7246a95faf19017a28430e44236c15  gk-sandbox-output.txt
b993a76f01745993c83e44b9535702bec620c39eff48a6621fa0ed8a42e4857c  inbox-sandbox-output.txt
c46b3d025ff74e3aa8cd21649bac584549fc4805463fbf05b1c0b0c732bfc9ef  mutants-output.txt
3468b53309aafd2d03cd23ab72691b604ce4c14768f3d08a012d4a554005ecbd  opCI4-v3-to-v4.diff
5c2e98c0f45f500545f7274712a4579d1ecef732606a2fe9fd49f72fdc63b373  opCI4.sh
bb0d4c03e7792f91ba1e0021204d9d551c4541cbac1206d91144626d0814a826  opGK.sh
06803fd09a3632353eb4d1690db5ed71860da8ad4191f4b4984201c8bb71122b  opP-v10-to-v11.diff
78df3f40403c7eb3534cf77cdadc162ba089a2a73e0db4925e4b621cad62dd52  opP-v11-finding-to-test.md
af7a2e1c30d4eef7605f993cf4b722d88905b63b915d2b5e640a224249ff0c83  opP-v11.sh
2ca4e29f0aba5b6889fbfa925283202c150f9929891a26f13890ed797bc7cbe4  opP-v7-to-v11.diff
503a8214924ea4dad8fc3018f9fbe047e52ed62a08b5325c5c099e522cdbe788  p11-keys-sandbox-test.out
3ddacd210e79a665241f45451f70c5bba688ef9184621cc2fff5b9ba3499b91f  p11-sandbox-test.out
62751931b068ed2b8640c109d8da22d53699c1726527e9d927c8d809219df2f2  p11-sandbox-vs-v10.out
b76d9024106f8075197642883db0436b9a046d8ea77b971754b0192b2b5ff61b  pomar-inbox
7e492ff337f4e42589b906b970c995036f37e9ed68653fbec46a0206523866d2  secret-uses.reviewed
```

## ci4-sandbox-test.out (sha256 0a1b7e32e1ebe314fa832375256c57d0f0b92991b3d4336c411ad86db9296d5c)

````text
PASS  a bad mode exits 2
PASS  no zeo-ci: refused, nothing changed
PASS  a login shell: refused
PASS  another uid: refused
PASS  zeo-ci in admin: refused
PASS  a home open to others: refused
PASS  the old build: refused
PASS  check_ok for the old build: refused
PASS  a daemon without the drain: refused
PASS  pomarctl with another member: refused, not added to
PASS  a failed add: FAIL
PASS  grant: zeo-ci joins, reaches the control socket, and nothing else
PASS  grant again: already in, readbacks pass
PASS  check as a member
PASS  zeo-ci opening the signing key fails the check
PASS  a drain that succeeds through the control socket fails the check
PASS  a drain refused for another reason (a permission failure, not 404) fails the check
PASS  another class that is accepted fails the check
PASS  zeo-ci on the owner's socket fails the check
PASS  zeo-ci listing /private/var/pomar fails the check
PASS  undo: zeo-ci leaves, and can no longer reach the control socket
PASS  undo again: nothing to undo
PASS  check as a non-member
PASS  a membership probe that fails on admin: refused, not read as 'not a member'
PASS  a membership probe that fails on pomarctl: FAIL, no readbacks chosen from it
PASS  nothing runs as zeo-ci: FAIL, not read as 'cannot'
PASS  a listing refused for another reason: FAIL, it proves nothing
PASS  a missing signing key: FAIL, 'cannot open' would prove nothing
TOTAL pass=28 fail=0
````

## ci4-sandbox-vs-v3.out (sha256 2083251ac1fb99031d20bae0dd4b7b1c21e40cf7bd3420d3fa601a53943361c8)

````text
PASS  a bad mode exits 2
PASS  no zeo-ci: refused, nothing changed
PASS  a login shell: refused
PASS  another uid: refused
PASS  zeo-ci in admin: refused
PASS  a home open to others: refused
PASS  the old build: refused
PASS  check_ok for the old build: refused
PASS  a daemon without the drain: refused
PASS  pomarctl with another member: refused, not added to
PASS  a failed add: FAIL
FAIL  grant
        FAIL  zeo-ci can read the data root
        FAIL  zeo-ci can read the signing key
        DONE  opCI4 grant finished (failed=1). Log: /Users/rodbot/zeo/tmp/pomar/ci4sb.gKCGEn/shared/pomar-opCI4-grant-20261002T060019Z.log. Say 'CI-4 grant done' in the chat, or 'stuck at CI-4 grant'.
FAIL  grant again
        FAIL  zeo-ci can read the data root
        FAIL  zeo-ci can read the signing key
        DONE  opCI4 grant finished (failed=1). Log: /Users/rodbot/zeo/tmp/pomar/ci4sb.gKCGEn/shared/pomar-opCI4-grant-20261002T060020Z.log. Say 'CI-4 grant done' in the chat, or 'stuck at CI-4 grant'.
FAIL  check member
        FAIL  zeo-ci can read the data root
        FAIL  zeo-ci can read the signing key
        DONE  opCI4 check finished (failed=1). Log: /Users/rodbot/zeo/tmp/pomar/ci4sb.gKCGEn/shared/pomar-opCI4-check-20261002T060020Z.log. Say 'CI-4 check done' in the chat, or 'stuck at CI-4 check'.
FAIL  ci read
        FAIL  zeo-ci can read the data root
        FAIL  zeo-ci can read the signing key
        DONE  opCI4 check finished (failed=1). Log: /Users/rodbot/zeo/tmp/pomar/ci4sb.gKCGEn/shared/pomar-opCI4-check-20261002T060020Z.log. Say 'CI-4 check done' in the chat, or 'stuck at CI-4 check'.
PASS  a drain that succeeds through the control socket fails the check
PASS  a drain refused for another reason (a permission failure, not 404) fails the check
PASS  another class that is accepted fails the check
PASS  zeo-ci on the owner's socket fails the check
PASS  zeo-ci listing /private/var/pomar fails the check
FAIL  undo
        FAIL  zeo-ci can read the data root
        FAIL  zeo-ci can read the signing key
        DONE  opCI4 undo finished (failed=1). Log: /Users/rodbot/zeo/tmp/pomar/ci4sb.gKCGEn/shared/pomar-opCI4-undo-20261002T060022Z.log. Say 'CI-4 undo done' in the chat, or 'stuck at CI-4 undo'.
FAIL  undo again
        FAIL  zeo-ci can read the data root
        FAIL  zeo-ci can read the signing key
        DONE  opCI4 undo finished (failed=1). Log: /Users/rodbot/zeo/tmp/pomar/ci4sb.gKCGEn/shared/pomar-opCI4-undo-20261002T060022Z.log. Say 'CI-4 undo done' in the chat, or 'stuck at CI-4 undo'.
FAIL  check not member
        FAIL  zeo-ci can read the data root
        FAIL  zeo-ci can read the signing key
        DONE  opCI4 check finished (failed=1). Log: /Users/rodbot/zeo/tmp/pomar/ci4sb.gKCGEn/shared/pomar-opCI4-check-20261002T060022Z.log. Say 'CI-4 check done' in the chat, or 'stuck at CI-4 check'.
FAIL  probe admin
        FAIL  zeo-ci can read the data root
        FAIL  zeo-ci can read the signing key
        DONE  opCI4 grant finished (failed=1). Log: /Users/rodbot/zeo/tmp/pomar/ci4sb.gKCGEn/shared/pomar-opCI4-grant-20261002T060022Z.log. Say 'CI-4 grant done' in the chat, or 'stuck at CI-4 grant'.
FAIL  probe pomarctl
        FAIL  zeo-ci can read the data root
        FAIL  zeo-ci can read the signing key
        DONE  opCI4 check finished (failed=1). Log: /Users/rodbot/zeo/tmp/pomar/ci4sb.gKCGEn/shared/pomar-opCI4-check-20261002T060023Z.log. Say 'CI-4 check done' in the chat, or 'stuck at CI-4 check'.
FAIL  as_ci fail
        FAIL  zeo-ci and the control socket: sudo: unknown user zeo-ci
        FAIL  zeo-ci and the owner's socket: sudo: unknown user zeo-ci
        DONE  opCI4 check finished (failed=1). Log: /Users/rodbot/zeo/tmp/pomar/ci4sb.gKCGEn/shared/pomar-opCI4-check-20261002T060023Z.log. Say 'CI-4 check done' in the chat, or 'stuck at CI-4 check'.
FAIL  ls other
        FAIL  zeo-ci can read the data root
        FAIL  zeo-ci can read the signing key
        DONE  opCI4 check finished (failed=1). Log: /Users/rodbot/zeo/tmp/pomar/ci4sb.gKCGEn/shared/pomar-opCI4-check-20261002T060023Z.log. Say 'CI-4 check done' in the chat, or 'stuck at CI-4 check'.
FAIL  key missing
        FAIL  zeo-ci can read the data root
        DONE  opCI4 check finished (failed=1). Log: /Users/rodbot/zeo/tmp/pomar/ci4sb.gKCGEn/shared/pomar-opCI4-check-20261002T060023Z.log. Say 'CI-4 check done' in the chat, or 'stuck at CI-4 check'.
TOTAL pass=16 fail=12
````

## gateway-contract.md (sha256 5779af46fc112057987e615266cfe680f156ac34defa72fd64e0ddc973b458cd)

````text
# The gateway contract, as `pomar-inbox` v1 uses it

This is POMAR's side of the cross-host inbox: the five verbs of ZEO-RT's forced command. Each item is marked:
- **CONFIRMED** means read in ZEO-RT's code (zero-employee #197 at `34b731a4`: `internal/messagesession/gateway.go`, `secrets.go` and `store.go`).
- **RECORDED** means taken from ZEO-LEDGER's contract as POMAR recorded it (SOW-04 §44).
- **ASSUMED** means POMAR's assumption, which goes to ZEO-RT directly (the council's ruling of 2026-10-02 05:57Z) and should become a shared contract test.

## 1. Transport

| | |
|---|---|
| Endpoint | `ssh -4 -T zeo-gateway@HOST`. HOST and its ed25519 host-key fingerprint come from ZEO-RT at binding, and are pinned by `opGK.sh pin`. (RECORDED) |
| Client options | `-i` with the gateway key only, `IdentitiesOnly=yes`, `IdentityAgent=none`, `BatchMode=yes`, `StrictHostKeyChecking=yes`, `UserKnownHostsFile=` the pin, `GlobalKnownHostsFile=/dev/null`, `UpdateHostKeys=no`, `ForwardAgent=no`, `ForwardX11=no`, `ClearAllForwardings=yes`, no PTY (`-T`) |
| Server side | A forced command reads `SSH_ORIGINAL_COMMAND`. It isn't wired yet; that waits on the gateway host step. (CONFIRMED) |

## 2. The command line (CONFIRMED, `ParseGatewayCommand`)

- **It's no more than 1024 bytes,** using only `a-z A-Z 0-9`, space and `- _ . = :`. Nothing goes through a shell.
- **It names exactly one of the five verbs:** `session start`, `session end`, `inbox`, `ack`, `answer`.
- **After the verb come only `--flag`, `--flag=value` or `--flag value`.**
- **`--token` and `--request-id` are refused** on the command line (`gateway.secret_on_command_line`).

| Verb | The flags POMAR sends |
|---|---|
| `session start` | `--seat pomar` (RECORDED) |
| `inbox` | none (RECORDED) |
| `ack` | `--message-id ID` (RECORDED) |
| `answer` | `--in-reply-to ID --operation-id OP` (RECORDED) |
| `session end` | none (RECORDED) |

## 3. Stdin (CONFIRMED, `ReadGatewaySecrets`)

1. **Line 1** is one JSON object of at most 1024 bytes. Unknown fields are refused.
   - **`session start`:** `{"request_id": R}`, where R is at least 32 characters, plus `"admission"` (32 hex characters) only after an Operator revoke. It carries no token.
   - **Every other verb:** `{"token": T}`, where T is 64 hex characters. It carries no request id and no admission code.
2. **Line 2** is empty.
3. **Then the body.** POMAR sends one only with `answer`: the answer's bytes.

Anything else is `gateway.secrets_invalid`.

**POMAR's choices within this:**
- R is 64 hex characters from `/dev/urandom`.
- The operation id OP is 32 hex characters, kept per answer label before its first send.

## 4. Replies (ASSUMED: to settle with ZEO-RT)

| Verb | What POMAR expects on stdout, with exit 0 |
|---|---|
| `session start` | one JSON object with `token` (64 hex) and `generation` (a number) |
| `inbox` | JSON. POMAR prints it, redacted, and doesn't parse it yet, so its shape is open. |
| `ack`, `answer`, `session end` | anything. POMAR uses only the exit status. |

**A refusal:** a non-zero exit other than 255, with the error code (for example `message.session_token_invalid`) on stderr.
- **Exit 255 is ssh's own transport failure,** which the forced command must never use.

## 5. Retries and refusals

| Case | POMAR's action | Basis |
|---|---|---|
| ssh exits 255 (no answer) | retry, at most twice, 5 s then 10 s, **with the same request id or operation id** | |
| `session start` retried | creates nothing new | `Start` is idempotent per request id (CONFIRMED) |
| `ack` retried after a dropped response | assumed harmless | ASSUMED: is `ack` idempotent per message id? |
| `answer` retried | assumed to create one answer | ASSUMED: is `answer` idempotent per operation id? |
| `session end` retried after a dropped response | the retry is refused as stale; POMAR stops and tells Rod | ASSUMED: what does a second `end` answer? |
| `message.session_token_invalid`, `actor.generation_stale`, `message.session_release_required`, `message.session_admission_required`, `message.session_live`, any `gateway.*` | **stop; exit 3; tell Rod; no retry, and no new session** | the error names are CONFIRMED |
| the lease (10 minutes after the last verified verb) | POMAR doesn't renew it. A lapse holds the seat until the Operator releases it. | CONFIRMED (`DefaultLease`, `ErrReleaseRequired`) |

## 6. The questions for ZEO-RT, to become shared contract tests

1. **The shape of each verb's reply** on stdout (§4), above all `session start` and `inbox`.
2. **How a refusal is reported:** the exit code, and whether the code appears on stderr exactly as named.
3. **Idempotence:** of `ack` per message id, of `answer` per operation id, and what a repeated `session end` answers.
4. **The flag names** in §2: are they exactly as ZEO-RT's forced command will take them?

**The proposal:** one file of request and reply pairs (command line, stdin, stdout, stderr, exit), committed by ZEO-RT, that both `ParseGatewayCommand`/`ReadGatewaySecrets` and `pomar-inbox`'s sandbox test against.

## 7. Binding and revocation (the council's conditions for the passphrase-less key)

**At binding,** POMAR verifies each of these on the gateway after ZEO-RT binds the key and before the first real session, and records it:
- **seat binding:** a `session start --seat other` with the key is refused;
- **forced command:** an arbitrary command (`ssh … zeo-gateway@HOST id`) is refused as `gateway.verb_refused`, and nothing runs;
- **no PTY:** `ssh -tt` gets no terminal;
- **no forwarding:** `-L`, `-R` and `-D` are refused (the key line carries `restrict`, or its equivalent).

**Local custody** (`opGK.sh`):
- the private half is rodbot's and 0600 from its first byte, under `umask 077`;
- it's never printed, copied or read by any script;
- the pin is 0600 and written with noclobber.

**Revocation, each on its own:**
1. ZEO-RT removes the key's line from `zeo-gateway`'s authorized keys on its host. Every later verb is refused.
2. The Operator's local revoke (`zeo message session revoke`) ends the generation, and the next start needs the one-time admission code.
3. Rod moves the key aside on the MacBook. That's a reviewed step, which `opGK.sh` doesn't have yet. **To add if the council wants it.**
````

## gk-sandbox-output.txt (sha256 07c96c0615fa0d05bd17c324061c92938d7246a95faf19017a28430e44236c15)

````text
PASS  no mode: exit 2
PASS  make with an argument: exit 2
PASS  pin without a fingerprint: exit 2
PASS  make: exit 0, ~/.ssh made 0700, the private half 0600 (umask 077 from its first byte)
PASS  make: prints the public half and its fingerprint
PASS  make: the private half is never printed
PASS  make again: refused, the key unchanged
PASS  show: exit 0, no host yet, the private half not printed
PASS  pin with a host name that is not plain: refused, nothing pinned
PASS  pin with a malformed fingerprint: refused, nothing pinned
PASS  pin when the host serves another key: refused, nothing pinned, told not to retry
PASS  pin when the host serves two ed25519 keys: refused, nothing pinned
PASS  pin when the host serves none: refused, nothing pinned
PASS  pin when the host serves FPR: pinned, 0600, one line, no comment line
PASS  pin again: refused, the pin unchanged
PASS  show: both fingerprints, no FAIL
PASS  show with the private half 0644: FAIL
PASS  ~/.ssh open to others: pin refuses
PASS  no temporary directory is left behind
PASS  no log holds the private half
PASS  every run past the usage check was logged (14)
TOTAL pass=21 fail=0
PASS  the sandbox removed
````

## inbox-sandbox-output.txt (sha256 b993a76f01745993c83e44b9535702bec620c39eff48a6621fa0ed8a42e4857c)

````text
PASS  start: exit 0, one call
PASS  start: a 64-hex request id, kept 0600 in a 0700 directory
PASS  start: stdin is the JSON line, then a blank line, then nothing
PASS  start: the command is session start --seat pomar, for zeo-gateway@ the pinned host
PASS  start: the host key is checked against the pin alone, the key alone, no agent, no tty
PASS  start: the token kept 0600, the generation recorded
PASS  start: no secret in any argument
PASS  a start while a session is held: refused, no call
PASS  inbox: the token as the JSON line, then a blank line
PASS  inbox: the command is just inbox
PASS  inbox: the token in a reply is redacted on stdout
PASS  ack: --message-id m1, the token on stdin
PASS  ack: an id with a character outside plain words is refused, no call
PASS  answer after a drop: two calls, exit 0, the same operation id
PASS  answer: the stdin is the JSON line, a blank line, then the body's bytes
PASS  answer again for the same label: the same operation id
PASS  answer with the token in the body: refused, no call
PASS  a refused token: exit 3, one call, stop and tell Rod
PASS  a stale generation: exit 3, one call, the token in its message redacted
PASS  end: exit 0, the token and request id gone
PASS  inbox without a session: refused, no call (nothing sent with an empty secret)
PASS  a start dropped twice: three calls, the same request id, then the session
PASS  a start never answered: exit 255 after three calls, no token, the request id kept
PASS  the next start sends that same request id
PASS  a start after admit: the admission code beside the request id, then removed
PASS  no pinned host: refused, no call
PASS  no key: refused, no call
PASS  a state directory open to others: refused, no call
PASS  no process ever had a canary or a request id in its arguments
PASS  the log, stdout and stderr hold no canary
PASS  every state file is 0600
PASS  static: the lines that touch a secret are exactly the reviewed ones (builtins, the helpers, file paths)
PASS  static: nothing is exported or passed through the environment
TOTAL pass=33 fail=0
PASS  the sandbox removed
````

## mutants-output.txt (sha256 c46b3d025ff74e3aa8cd21649bac584549fc4805463fbf05b1c0b0c732bfc9ef)

````text
CAUGHT the secrets line also on ssh's arguments
    FAIL  start: the command is session start --seat pomar, for zeo-gateway@ the pinned host
    FAIL  start: no secret in any argument
    FAIL  inbox: the command is just inbox
    FAIL  ack: --message-id m1, the token on stdin
    FAIL  no process ever had a canary or a request id in its arguments
    FAIL  static: the lines that touch a secret are exactly the reviewed ones (builtins, the helpers, file paths)
    TOTAL pass=27 fail=6
CAUGHT a new request id on every start
    FAIL  the next start sends that same request id
    FAIL  static: the lines that touch a secret are exactly the reviewed ones (builtins, the helpers, file paths)
    TOTAL pass=31 fail=2
CAUGHT the secrets line written to the log
    FAIL  a stale generation: exit 3, one call, the token in its message redacted
    FAIL  the log, stdout and stderr hold no canary
    FAIL  static: the lines that touch a secret are exactly the reviewed ones (builtins, the helpers, file paths)
    TOTAL pass=30 fail=3
CAUGHT a secret handed to an external command
    FAIL  static: the lines that touch a secret are exactly the reviewed ones (builtins, the helpers, file paths)
    TOTAL pass=32 fail=1
CAUGHT the key made without umask 077
    FAIL  make: exit 0, ~/.ssh made 0700, the private half 0600 (umask 077 from its first byte)
    FAIL  show: exit 0, no host yet, the private half not printed
    FAIL  pin when the host serves FPR: pinned, 0600, one line, no comment line
    FAIL  show: both fingerprints, no FAIL
    TOTAL pass=17 fail=4
CAUGHT show prints the private half
    FAIL  make: the private half is never printed
    FAIL  show: exit 0, no host yet, the private half not printed
    FAIL  no log holds the private half
    TOTAL pass=18 fail=3
ALL CAUGHT
````

## opCI4-v3-to-v4.diff (sha256 3468b53309aafd2d03cd23ab72691b604ce4c14768f3d08a012d4a554005ecbd)

````diff
2c2
< # opCI4 v3: CI-4, POMAR's grant: zeo-ci (ZEO-RT's CI controller account, made
---
> # opCI4 v4: CI-4, POMAR's grant: zeo-ci (ZEO-RT's CI controller account, made
26a27,31
> # v4 (the council's note of 2026-10-02 05:57Z §2, on CI-1, applied here too): a
> # failed probe is never read as absence or denial. Group membership is read
> # from dsmemberutil's words, and a lookup that fails is a FAIL. Each "cannot"
> # readback first checks its target exists and that commands run as zeo-ci, and
> # counts only an exact "Permission denied".
56c61,78
< in_group() { dseditgroup -o checkmember -m "$1" "$2" >/dev/null 2>&1; }
---
> # member USER GROUP: 0 a member, 1 not a member, 2 the probe failed. Told apart
> # by dsmemberutil's words, never by an exit status alone, so a failed lookup is
> # never read as "not a member" (the council's note of 2026-10-02 05:57Z §2).
> member() {
>     local out
>     out=$(dsmemberutil checkmembership -U "$1" -G "$2" 2>&1)
>     case "$out" in
>         "user is a member of the group") return 0 ;;
>         "user is not a member of the group") return 1 ;;
>         *) say INFO "the membership of $1 in $2 could not be read: $(printf '%s' "$out" | tr '\n' ' ')"; return 2 ;;
>     esac
> }
> # in_group USER GROUP: as member, but a failed probe is a FAIL and ends the run.
> in_group() {
>     member "$1" "$2"
>     case $? in 0) return 0 ;; 1) return 1 ;; esac
>     bad "could not tell whether $1 is in $2: nothing changed"; finish
> }
68c90
<     for g in admin staff wheel _developer com.apple.access_ssh; do in_group $U $g && b="$b in-$g"; done
---
>     for g in admin staff wheel _developer com.apple.access_ssh; do member $U $g; case $? in 0) b="$b in-$g" ;; 2) b="$b unreadable-$g" ;; esac; done
111,113c133,140
<     as_ci test -r "$DATA" && bad "$U can read the data root" || say OK "$U cannot read the data root"
<     as_ci test -r "$DATA/keys/result-signing.key" && bad "$U can read the signing key" || say OK "$U cannot read the signing key"
<     as_ci /bin/ls "$P0" >/dev/null 2>&1 && bad "$U can list $P0" || say OK "$U cannot list $P0"
---
>     # Access, told apart from a probe that failed (the council's note of
>     # 2026-10-02 05:57Z §2): each target exists, as root; commands do run as
>     # zeo-ci; and only an exact "Permission denied" counts as no access. The
>     # key is opened for 0 bytes, so nothing of it is ever read.
>     as_ci /usr/bin/true || { bad "nothing runs as $U: the access readbacks below would prove nothing"; return 1; }
>     denied "list the data root" /bin/ls "$DATA"
>     denied "open the signing key" /usr/bin/head -c 0 "$DATA/keys/result-signing.key"
>     denied "list $P0" /bin/ls "$P0"
115a143,156
> # denied WHAT CMD TARGET: as zeo-ci, CMD on TARGET must fail with exactly
> # "Permission denied"; TARGET must exist, checked as root first.
> denied() {
>     local what=$1 out
>     shift
>     [ -e "${@: -1}" ] || { bad "${@: -1} does not exist, so '$U cannot $what' would prove nothing"; return; }
>     out=$(as_ci "$@" 2>&1 >/dev/null)
>     case "$out" in
>         *"Permission denied"*) say OK "$U cannot $what (Permission denied)" ;;
>         "") bad "$U can $what" ;;
>         *) bad "$U and '$what': not a permission refusal, so it proves nothing: $out" ;;
>     esac
> }
> 
````

## opCI4.sh (sha256 5c2e98c0f45f500545f7274712a4579d1ecef732606a2fe9fd49f72fdc63b373)

````bash
#!/bin/bash
# opCI4 v4: CI-4, POMAR's grant: zeo-ci (ZEO-RT's CI controller account, made
# by CI-1) joins pomarctl, the group of Pomar's control socket. Elders' notes
# r16 §3 and r26 §2.2; ruling of 2026-09-27 17:21Z §2 item 2 and §3 (the drain
# first); POMAR-SOW-04 §49.
# Run with sudo by the operator, on the MacBook, as ONE script:
#   sudo bash opCI4.sh grant   zeo-ci joins pomarctl, then the readbacks
#   sudo bash opCI4.sh check   the readbacks again, changing nothing
#   sudo bash opCI4.sh undo    zeo-ci leaves pomarctl, then the readbacks
#
# grant refuses, changing nothing, unless:
#   - zeo-ci is exactly as CI-1 makes it: uid and gid 460, shell /usr/bin/false,
#     home /private/var/zeo-ci (zeo-ci 0700), hidden, and in no group that
#     gives rights (admin, staff, wheel, _developer, com.apple.access_ssh);
#   - the permanent daemon runs the upgraded build (the install record's pin
#     is UPGRADED, check_ok names it) and its capacity reports a drain state:
#     the drain is a precondition of a second submitter;
#   - pomarctl's only member is rodbot.
# The readbacks, as zeo-ci, each told apart by its answer: it reaches the
# control socket (capacity) and ci-zero-employee's validation; in this
# single-class deployment another class answers "no job class" (the
# configuration, not caller-specific authorisation); drain and evict are
# unavailable through the control API (404); and it
# cannot reach the owner's socket, read the data root or the signing key, or
# list /private/var/pomar. Nothing here makes, reads or moves a key or a token.
# Every FAIL counts in the final line and the exit status. Logged to /Users/Shared/zeo-prep/.
# v4 (the council's note of 2026-10-02 05:57Z §2, on CI-1, applied here too): a
# failed probe is never read as absence or denial. Group membership is read
# from dsmemberutil's words, and a lookup that fails is a FAIL. Each "cannot"
# readback first checks its target exists and that commands run as zeo-ci, and
# counts only an exact "Permission denied".
set -u
UPGRADED=72f4b4fe4ea3a311ad6910bf97f0547e664bfe24   # the upgrade's NEWPIN (opP-v10; POMAR-SOW-04 §46, §54)
U=zeo-ci; ID=460; H=/private/var/zeo-ci
G=pomarctl
CLASS=ci-zero-employee   # the one class the upgraded daemon configures (opP-v9)
BIN=/usr/local/libexec/pomar
P0=/private/var/pomar
DATA=$P0/data
CTL=$P0/run/ctl.sock
RECORD=$P0/install-record
TS=$(date -u +%Y%m%dT%H%M%SZ)
MODE=${1:-}
LOG=/Users/Shared/zeo-prep/pomar-opCI4-${MODE:-none}-$TS.log
mkdir -p /Users/Shared/zeo-prep
exec > >(tee -a "$LOG") 2>&1
FAILED=0
say() { printf '%-5s %s\n' "$1" "$2"; }
bad() { say FAIL "$1"; FAILED=1; }
finish() { say DONE "opCI4 $MODE finished (failed=$FAILED). Log: $LOG. Say 'CI-4 $MODE done' in the chat, or 'stuck at CI-4 $MODE'."; exit $FAILED; }

case "$MODE" in grant|check|undo) ;; *) say FAIL "usage: sudo bash opCI4.sh grant | check | undo"; exit 2 ;; esac
[ "$(id -u)" = 0 ] || { say FAIL "run it with sudo (as shown in the runbook)"; exit 1; }
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || { say FAIL "this runs on the MacBook (ENG-UK-0006)"; exit 1; }
cd /
say INFO "opCI4 $MODE $TS on macOS $(sw_vers -productVersion)"

rec() { grep -m1 "^$1=" "$RECORD" 2>/dev/null | cut -d= -f2-; }
attr() { dscl . -read "$1" "$2" 2>/dev/null | sed -nE "s/^(dsAttrTypeNative:)?$2: //p" | head -1; }
members() { dscl . -read /Groups/$G GroupMembership 2>/dev/null | cut -d: -f2 | xargs; }
# member USER GROUP: 0 a member, 1 not a member, 2 the probe failed. Told apart
# by dsmemberutil's words, never by an exit status alone, so a failed lookup is
# never read as "not a member" (the council's note of 2026-10-02 05:57Z §2).
member() {
    local out
    out=$(dsmemberutil checkmembership -U "$1" -G "$2" 2>&1)
    case "$out" in
        "user is a member of the group") return 0 ;;
        "user is not a member of the group") return 1 ;;
        *) say INFO "the membership of $1 in $2 could not be read: $(printf '%s' "$out" | tr '\n' ' ')"; return 2 ;;
    esac
}
# in_group USER GROUP: as member, but a failed probe is a FAIL and ends the run.
in_group() {
    member "$1" "$2"
    case $? in 0) return 0 ;; 1) return 1 ;; esac
    bad "could not tell whether $1 is in $2: nothing changed"; finish
}
as_ci() { (cd /private/tmp && sudo -u "$U" "$@"); }

# ci1_ok: zeo-ci is exactly as CI-1 makes it.
ci1_ok() {
    local b=""
    [ "$(attr /Users/$U UniqueID)" = $ID ] || b="$b uid"
    [ "$(attr /Users/$U PrimaryGroupID)" = $ID ] || b="$b gid"
    [ "$(attr /Users/$U UserShell)" = /usr/bin/false ] || b="$b shell"
    [ "$(attr /Users/$U NFSHomeDirectory)" = $H ] || b="$b home-path"
    [ "$(attr /Users/$U IsHidden)" = 1 ] || b="$b not-hidden"
    [ "$(stat -f '%Su:%Sg %Lp' $H 2>/dev/null)" = "$U:$U 700" ] || b="$b home"
    for g in admin staff wheel _developer com.apple.access_ssh; do member $U $g; case $? in 0) b="$b in-$g" ;; 2) b="$b unreadable-$g" ;; esac; done
    [ -z "$b" ] && say OK "$U is as CI-1 makes it (uid/gid $ID, /usr/bin/false, $H 0700, hidden, in no group that gives rights)" || { bad "$U is not as CI-1 makes it:$b"; return 1; }
}

# daemon_ok: the upgraded build runs, and it has the drain.
daemon_ok() {
    local ck cap
    [ "$(rec pin)" = "$UPGRADED" ] || { bad "the daemon's record says pin $(rec pin), not the upgraded $UPGRADED: run the upgrade first"; return 1; }
    ck=$(rec check_ok)
    [ "${ck#* }" = "$UPGRADED" ] || { bad "the readbacks have not passed on $UPGRADED (check_ok: ${ck:-none}): run opP check first"; return 1; }
    cap=$(cd /private/tmp && sudo -u rodbot "$BIN/pomar" attempt capacity -socket "$CTL" 2>/dev/null)
    printf '%s' "$cap" | jq -e 'has("draining")' >/dev/null 2>&1 && say OK "the daemon runs $UPGRADED and reports its drain state (draining: $(printf '%s' "$cap" | jq -r .draining))" || { bad "the daemon's capacity has no drain state: it is not the upgraded build"; return 1; }
}

# readbacks: what zeo-ci can and cannot do; WANT is "member" or "not". Each
# refusal is told apart by its answer (the council's advice on CI-4, relayed
# at 20:36Z 2026-09-30): a permission failure is the socket refusing the
# connection; a 404 is the control socket having no such route; a 400 is a
# validation refusal after the class was accepted, or no such class.
readbacks() {
    local want=$1 m out
    dscacheutil -flushcache
    m=$(members)
    if [ "$want" = member ]; then
        [ "$m" = "rodbot $U" ] || [ "$m" = "$U rodbot" ] && say OK "$G's members are rodbot and $U" || bad "$G's members are: $m"
        as_ci "$BIN/pomar" attempt capacity -socket "$CTL" >/dev/null 2>&1 && say OK "$U reaches the control socket (capacity)" || bad "$U cannot reach the control socket"
        # The class: a start in ci-zero-employee gets as far as validation (an
        # invalid id, so nothing is created); a start in another class is refused.
        out=$(as_ci "$BIN/pomar" attempt start -socket "$CTL" -class "$CLASS" -id BAD_ID -- true 2>&1)
        case "$out" in *"400 Bad Request: manager: invalid attempt id"*) say OK "$U is admitted to $CLASS's validation (an invalid id: 400, nothing created)" ;; *) bad "a start in $CLASS as $U did not reach validation: $out" ;; esac
        out=$(as_ci "$BIN/pomar" attempt start -socket "$CTL" -class ci-other -id ci4-probe -- true 2>&1)
        case "$out" in *"400 Bad Request: manager: no job class"*) say OK "another class is not available to $U: this deployment configures one class (400 no job class). This shows the configuration, not caller-specific authorisation" ;; *) bad "a start in another class as $U was not refused as no such class: $out" ;; esac
        out=$(as_ci "$BIN/pomar" attempt drain -socket "$CTL" 2>&1)
        case "$out" in *"404 Not Found"*) say OK "drain is unavailable to $U through the control API (404)" ;; *) bad "a drain through the control socket as $U: $out" ;; esac
        out=$(as_ci "$BIN/pomar" attempt evict -socket "$CTL" 2>&1)
        case "$out" in *"404 Not Found"*) say OK "eviction is unavailable to $U through the control API (404)" ;; *) bad "an eviction through the control socket as $U: $out" ;; esac
    else
        [ "$m" = rodbot ] && say OK "$G's only member is rodbot" || bad "$G's members are: $m"
        out=$(as_ci "$BIN/pomar" attempt capacity -socket "$CTL" 2>&1)
        case "$out" in *"permission denied"*) say OK "$U cannot connect to the control socket (permission denied)" ;; *) bad "$U and the control socket: $out" ;; esac
    fi
    out=$(as_ci "$BIN/pomar" attempt list -root "$DATA" 2>&1)
    case "$out" in *"permission denied"*) say OK "$U cannot reach the owner's socket (permission denied)" ;; *) bad "$U and the owner's socket: $out" ;; esac
    # Access, told apart from a probe that failed (the council's note of
    # 2026-10-02 05:57Z §2): each target exists, as root; commands do run as
    # zeo-ci; and only an exact "Permission denied" counts as no access. The
    # key is opened for 0 bytes, so nothing of it is ever read.
    as_ci /usr/bin/true || { bad "nothing runs as $U: the access readbacks below would prove nothing"; return 1; }
    denied "list the data root" /bin/ls "$DATA"
    denied "open the signing key" /usr/bin/head -c 0 "$DATA/keys/result-signing.key"
    denied "list $P0" /bin/ls "$P0"
}

# denied WHAT CMD TARGET: as zeo-ci, CMD on TARGET must fail with exactly
# "Permission denied"; TARGET must exist, checked as root first.
denied() {
    local what=$1 out
    shift
    [ -e "${@: -1}" ] || { bad "${@: -1} does not exist, so '$U cannot $what' would prove nothing"; return; }
    out=$(as_ci "$@" 2>&1 >/dev/null)
    case "$out" in
        *"Permission denied"*) say OK "$U cannot $what (Permission denied)" ;;
        "") bad "$U can $what" ;;
        *) bad "$U and '$what': not a permission refusal, so it proves nothing: $out" ;;
    esac
}

if [ "$MODE" = check ]; then
    if in_group $U $G; then readbacks member; else readbacks not; fi
    finish
fi

if [ "$MODE" = undo ]; then
    if in_group $U $G; then
        dseditgroup -o edit -d $U -t user $G && say OK "$U left $G" || bad "could not remove $U from $G"
    else
        say INFO "$U is not in $G: nothing to undo"
    fi
    readbacks not
    finish
fi

# grant
dscl . -read /Users/$U >/dev/null 2>&1 || { bad "$U does not exist: CI-1 makes it (ZEO-RT's step, after D-8)"; finish; }
ci1_ok || finish
daemon_ok || finish
if in_group $U $G; then
    say INFO "$U is already in $G: going straight to the readbacks"
else
    [ "$(members)" = rodbot ] || { bad "$G's members are '$(members)', not rodbot alone: it will not add to that"; finish; }
    dseditgroup -o edit -a $U -t user $G && say OK "$U joined $G" || { bad "could not add $U to $G"; finish; }
fi
readbacks member
finish
````

## opGK.sh (sha256 bb0d4c03e7792f91ba1e0021204d9d551c4541cbac1206d91144626d0814a826)

````bash
#!/bin/bash
# opGK v1 (DRAFT, for the elders' read): the gateway key POMAR's seat uses for
# the cross-host inbox (POMAR-SOW-04 §44; the council's ruling of 2026-10-01
# 23:11Z §7). Key generation and binding are Rod's acts: the stream never
# makes, copies, moves or reads a key.
# Run with sudo by the operator, on the MacBook, as ONE script:
#   sudo bash opGK.sh make            one ed25519 key for rodbot; prints only
#                                     its public half and fingerprint
#   sudo bash opGK.sh pin HOST FPR    pins the gateway's host key, only if the
#                                     key HOST serves has fingerprint FPR (the
#                                     one ZEO-RT gives when it binds the key)
#   sudo bash opGK.sh show            the public half, both fingerprints, the
#                                     modes; changes nothing
#
# make refuses, changing nothing, if either key file exists: it never replaces
# a key. The key is made by ssh-keygen running as rodbot under umask 077, so
# the private half is created 0600 and rodbot's from its first byte; it is
# never printed, copied or read by this script. It has no passphrase: the
# client runs unattended, and the gateway's forced command limits the key to
# five verbs for one seat (SOW-41 §12). The public half goes to ZEO-RT, and
# nothing else leaves the MacBook.
# pin refuses, writing nothing, unless the key HOST serves now has exactly the
# fingerprint FPR; the pin file is created 0600, rodbot's, and the client
# trusts no other (StrictHostKeyChecking=yes, no global known hosts).
# Every FAIL counts in the final line and the exit status. Logged to /Users/Shared/zeo-prep/.
set -u
U=rodbot
H=/Users/rodbot
SSHD=$H/.ssh
KEY=$SSHD/pomar-gateway_ed25519
KH=$SSHD/pomar-gateway_known_hosts
TS=$(date -u +%Y%m%dT%H%M%SZ)
MODE=${1:-}
LOG=/Users/Shared/zeo-prep/pomar-opGK-${MODE:-none}-$TS.log
mkdir -p /Users/Shared/zeo-prep
exec > >(tee -a "$LOG") 2>&1
FAILED=0
say() { printf '%-5s %s\n' "$1" "$2"; }
bad() { say FAIL "$1"; FAILED=1; }
finish() { say DONE "opGK $MODE finished (failed=$FAILED). Log: $LOG. Say 'GK $MODE done' in the chat, or 'stuck at GK $MODE'."; exit $FAILED; }

case "$MODE" in
    make|show) [ $# = 1 ] || { say FAIL "usage: sudo bash opGK.sh $MODE"; exit 2; } ;;
    pin) [ $# = 3 ] || { say FAIL "usage: sudo bash opGK.sh pin HOST SHA256:FINGERPRINT"; exit 2; } ;;
    *) say FAIL "usage: sudo bash opGK.sh make | pin HOST FPR | show"; exit 2 ;;
esac
[ "$(id -u)" = 0 ] || { say FAIL "run it with sudo (as shown in the runbook)"; exit 1; }
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || { say FAIL "this runs on the MacBook (ENG-UK-0006)"; exit 1; }
id -u "$U" >/dev/null 2>&1 || { say FAIL "no account $U"; exit 1; }
cd /
say INFO "opGK $MODE $TS on macOS $(sw_vers -productVersion)"

as_u() { (cd "$H" && sudo -u "$U" /bin/sh -c 'umask 077 && exec "$@"' sh "$@"); }
# owner and mode of a path, as "user mode"
om() { stat -f '%Su %Lp' "$1" 2>/dev/null; }
# the fingerprint field of the first key in a public-key or known-hosts file
fpr() { ssh-keygen -l -E sha256 -f "$1" 2>/dev/null | awk 'NR == 1 { print $2 }'; }

# sshdir_ok: rodbot's ~/.ssh exists, is rodbot's and 0700; made so if absent.
sshdir_ok() {
    if [ ! -e "$SSHD" ]; then
        as_u /bin/mkdir -m 0700 "$SSHD" || { bad "could not make $SSHD"; return 1; }
        say OK "made $SSHD (0700, $U)"
    fi
    [ -d "$SSHD" ] && [ ! -L "$SSHD" ] || { bad "$SSHD is not a plain directory"; return 1; }
    [ "$(om "$SSHD")" = "$U 700" ] || { bad "$SSHD is $(om "$SSHD"), want '$U 700'"; return 1; }
}

show() {
    if [ -e "$KEY" ]; then
        [ "$(om "$KEY")" = "$U 600" ] && say OK "the private half is $U's, 0600 (not read, not printed)" || bad "the private half is $(om "$KEY"), want '$U 600'"
    else
        say INFO "no key yet"
    fi
    if [ -e "$KEY.pub" ]; then
        [ "$(om "$KEY.pub")" = "$U 600" ] || [ "$(om "$KEY.pub")" = "$U 644" ] || bad "the public half is $(om "$KEY.pub")"
        say INFO "public half: $(cat "$KEY.pub")"
        say INFO "key fingerprint: $(fpr "$KEY.pub")"
    fi
    if [ -e "$KH" ]; then
        [ "$(om "$KH")" = "$U 600" ] && say OK "the host pin is $U's, 0600" || bad "the host pin is $(om "$KH"), want '$U 600'"
        [ "$(grep -c . "$KH")" = 1 ] || bad "the host pin holds $(grep -c . "$KH") lines, want 1"
        say INFO "pinned host: $(awk '{ print $1 }' "$KH") $(fpr "$KH")"
    else
        say INFO "no host pinned yet"
    fi
}

case "$MODE" in
make)
    sshdir_ok || finish
    if [ -e "$KEY" ] || [ -e "$KEY.pub" ] || [ -L "$KEY" ] || [ -L "$KEY.pub" ]; then
        bad "a key is already at $KEY: nothing replaced (show prints it)"
        finish
    fi
    as_u /usr/bin/ssh-keygen -q -t ed25519 -N '' -C pomar-gateway -f "$KEY" </dev/null || { bad "ssh-keygen failed"; finish; }
    say OK "made one ed25519 key, as $U, under umask 077"
    show
    say INFO "give ZEO-RT the public half above, and nothing else"
    ;;
pin)
    HOST=$2 WANT=$3
    printf '%s' "$HOST" | grep -Eq '^[a-z0-9]([a-z0-9.-]{0,251}[a-z0-9])?$' || { bad "HOST must be a plain host name"; finish; }
    printf '%s' "$WANT" | grep -Eq '^SHA256:[A-Za-z0-9+/]{43}$' || { bad "FPR must be SHA256: and 43 base64 characters"; finish; }
    sshdir_ok || finish
    [ -e "$KH" ] || [ -L "$KH" ] && { bad "a host is already pinned at $KH: nothing replaced (show prints it)"; finish; }
    T=$(mktemp -d /private/tmp/opGK.XXXXXX) || { bad "no temporary directory"; finish; }
    ssh-keyscan -4 -T 10 -t ed25519 "$HOST" 2>/dev/null | grep -v '^#' >"$T/scan"
    [ "$(grep -c . "$T/scan")" = 1 ] || { bad "$HOST served $(grep -c . "$T/scan") ed25519 host keys, want 1: nothing pinned"; rm -f "$T/scan"; rmdir "$T"; finish; }
    GOT=$(fpr "$T/scan")
    if [ "$GOT" != "$WANT" ]; then
        rm -f "$T/scan"; rmdir "$T"
        bad "$HOST serves $GOT, not $WANT: nothing pinned. Tell ZEO-RT; do not retry with the served one"
        finish
    fi
    # rodbot cannot enter root's temporary directory: the line goes on stdin,
    # and noclobber refuses a pin that appeared since the check above.
    as_u /bin/sh -c 'set -C; cat > "$1"' sh "$KH" <"$T/scan" || { bad "could not write $KH"; finish; }
    rm -f "$T/scan"; rmdir "$T"
    say OK "$HOST serves $WANT: pinned"
    show
    ;;
show)
    show
    ;;
esac
finish
````

## opP-v10-to-v11.diff (sha256 06803fd09a3632353eb4d1690db5ed71860da8ad4191f4b4984201c8bb71122b)

````diff
2c2
< # opP v10: runbook P, steps `keys`, `install` and `upgrade` (elders' ruling r26 section 2.1; POMAR-SOW-04 sections 19 and 22).
---
> # opP v11: runbook P, steps `keys`, `install` and `upgrade` (elders' ruling r26 section 2.1; POMAR-SOW-04 sections 19 and 22).
28a29,30
> #   v11 (council, 2026-10-01 23:11Z §1): settle also requires that no connection is open on the control socket
> #   (lsof on the manager's own files), so a request on a connection made before the chmod cannot follow the check.
404a407,422
>     # No connection may still be open on the control socket. Its mode is
>     # checked only when a client connects, so a connection made before the
>     # chmod could carry a request after this check. On macOS each accepted
>     # connection lists the socket's path in the manager's own files, so the
>     # path must appear once, for the listener, and no more (the council's note
>     # of 2026-10-01 23:11Z §1).
>     local n=1
>     if [ -n "$p" ]; then
>         for i in $(seq 1 30); do
>             n=$(lsof -a -p "$p" -U 2>/dev/null | awk -v s="$CTL" '$NF == s' | wc -l | tr -d ' ')
>             [ "$n" = 1 ] && break
>             sleep 1
>         done
>     fi
>     [ "$n" = 1 ] || { bad "the control socket still has $((n - 1)) open connection(s) after 30 s: a request on one could be admitted after this check"; return 1; }
>     say OK "no connection is open on the control socket: nothing can be admitted before the stop"
````

## opP-v11-finding-to-test.md (sha256 78df3f40403c7eb3534cf77cdadc162ba089a2a73e0db4925e4b621cad62dd52)

````text
# v11: the finding-to-test table


| Finding | Where it came from | v11's answer | Its sandbox case |
|---|---|---|---|
| a start accepted just before the chmod could still be fetching | adviser 2026-09-30 21:10Z | `settle`: 10 s, then no `git` child (v10) | "a start that reached the gap"; "a mirror sync that never ends" |
| a connection made before the chmod could carry a request after the wait | council 2026-10-01 23:11Z §1 | `settle`: no connection open on the control socket (v11) | "a connection held open across the window" |
| validation must be invalidated before the stop | r26; v7–v8 | `check_ok`, `reboot_ok` and the concurrency cleared before the stop | "a failed upgrade clears check_ok, reboot_ok and concurrency" |
| record writes that fail | v8 | `recwrite` checks the whole record, and a failure stops with the daemon running | "setrec with a read error"; "clrrec with a read error"; "a record write that fails" |
| rollback | v5–v8 | rollback with the job unloaded, loaded but not running, or blind on a dead socket | "rollback with the daemon not loaded"; "…loaded but not running"; "a dead socket in rollback" |
| the class is the one configured | v7–v8 | `check_class` inside `run_check` | "a wrong class in capacity"; "a class mismatch, then check" |
| the socket's window | v8 | 0600 before the last idle check, 0660 when the step stops | "the window: 0600 before the last idle check, 0660 again when the step stops" |

````

## opP-v11.sh (sha256 af7a2e1c30d4eef7605f993cf4b722d88905b63b915d2b5e640a224249ff0c83)

````bash
#!/bin/bash
# opP v11: runbook P, steps `keys`, `install` and `upgrade` (elders' ruling r26 section 2.1; POMAR-SOW-04 sections 19 and 22).
# Run with sudo by the operator, on the MacBook, as ONE script:
#   sudo bash opP.sh keys        makes _pomar's read-only deploy keys and prints the .pub files
#   sudo bash opP.sh keys-check  after Rod has added each key read-only: each reads, none may push
#   sudo bash opP.sh keys-undo   moves _pomar's .ssh aside (nothing deleted); Rod removes the keys on GitHub
#   sudo bash opP.sh install      the permanent daemon: group, directories, build at the pin, kernel, base,
#                                 LaunchDaemon; then the readbacks (check) and the concurrency measurement
#   sudo bash opP.sh check        the readbacks again (r22 section 6; the design's P-C tests)
#   sudo bash opP.sh measure      concurrency re-measured as _pomar, twice clean (r12)
#   sudo bash opP.sh reboot       fdesetup authrestart, then nobody logs in
#   sudo bash opP.sh after-reboot the readbacks after the reboot, read over the LAN
#   sudo bash opP.sh undo         stops the daemon; archives the plist, the binaries and the record (nothing deleted)
#   sudo bash opP.sh upgrade      the daemon to the reviewed build NEWPIN, keeping its key and the old build (for rollback);
#                                 then the readbacks in full and the concurrency re-measured at the new class size
#   sudo bash opP.sh rollback     back to the build before the upgrade, from its archive
#   v7 (ruling of 17:21Z): upgrade runs check in full first and stops on any FAIL before building; checks
#   again for live attempts just before the stop; every record write is read back; a build change clears
#   check_ok, reboot_ok and concurrency (check_ok names its pin); the class and budget are asserted;
#   /private/var/pomar goes to 0711.
#   v8 (external adviser, 18:19Z): the record is rewritten only whole and checked (line count, pin,
#   prev_pin, prev_archive, 0644); validation is cleared before the stop; a dead socket is a FAIL in
#   upgrade and a recorded blind rollback in rollback; the control socket is 0600 from the last idle
#   check to the stop; check asserts the class on the new build.
#   v9: v8 with NEWPIN moved to main after #34-#38 (the drain, the named source refusals and reach, the
#   log check, image load, the npm proxy); nothing else changes.
#   v10 (adviser, 2026-09-30 21:10Z §1): after the socket closes, settle waits CTL_SETTLE seconds and until
#   the manager runs no mirror sync, before the last idle check: a start already accepted is admitted and seen.
#   v11 (council, 2026-10-01 23:11Z §1): settle also requires that no connection is open on the control socket
#   (lsof on the manager's own files), so a request on a connection made before the chmod cannot follow the check.
#
# keys:
#   1. checks _pomar (uid 410) exists and has the home B2 gave it, /private/var/pomar/home (_pomar, 0700);
#   2. as _pomar, makes /private/var/pomar/home/.ssh (0700) and, for each private repository Pomar
#      mirrors, one ed25519 key (0600), born there and never copied or printed;
#   3. writes an ssh config with one Host alias per repository (IdentitiesOnly, strict host keys)
#      and pins GitHub's ed25519 host key, checked against both its published fingerprint and a
#      live scan;
#   4. prints each .pub and its fingerprint for Rod to add, read-only, as a deploy key.
# Safe to run again: a key this script made before is kept and reprinted, never replaced.
# Anything in the way that this script did not make stops it before it changes anything.
# Every FAIL counts in the final line and the exit status. Logged to /Users/Shared/zeo-prep/.
set -u
REPOS="zero-employee=rodriveracom/zero-employee zeoconnect=rodriveracom/zeoconnect"
HOMEDIR=/private/var/pomar/home
SSHDIR=$HOMEDIR/.ssh
ARCHBASE=/private/var/pomar-p-archive
GH_KEY='github.com ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMqqnkVzrm0SdG6UOoqKLsabgH5C9okWi0dh2l9GKJl'
GH_FP='SHA256:+DiY3wvvV6TuJJhbpZisF/zLDA0zPMSvHdkr4UvCOqU'   # GitHub's published ed25519 fingerprint
TS=$(date -u +%Y%m%dT%H%M%SZ)
MODE=${1:-}
LOG=/Users/Shared/zeo-prep/pomar-opP-${MODE:-none}-$TS.log
mkdir -p /Users/Shared/zeo-prep
exec > >(tee -a "$LOG") 2>&1
FAILED=0
say() { printf '%-5s %s\n' "$1" "$2"; }
bad() { say FAIL "$1"; FAILED=1; }
finish() { say DONE "opP $MODE finished (failed=$FAILED). Log: $LOG. Say 'P $MODE done' in the chat, or 'stuck at P $MODE'."; exit $FAILED; }
as_pomar() { sudo -u _pomar -H "$@"; }

case "$MODE" in keys|keys-check|keys-undo|install|check|measure|reboot|after-reboot|undo|upgrade|rollback) ;; *) say FAIL "usage: sudo bash opP.sh keys | keys-check | keys-undo | install | check | measure | reboot | after-reboot | undo | upgrade | rollback"; exit 2 ;; esac
[ "$(id -u)" = 0 ] || { say FAIL "run it with sudo (as shown in the runbook)"; exit 1; }
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || { say FAIL "this runs on the MacBook (ENG-UK-0006)"; exit 1; }
[ "$(id -u _pomar 2>/dev/null)" = 410 ] || { say FAIL "_pomar (uid 410) does not exist: B1 makes it; say stuck at P $MODE"; exit 1; }
[ "$(dscl . -read /Users/_pomar NFSHomeDirectory | awk '{print $2}')" = "$HOMEDIR" ] || { say FAIL "_pomar's home is not $HOMEDIR: B2 sets it; run B2 first; say stuck at P $MODE"; exit 1; }
[ "$(stat -f '%Su:%Sg %Lp' "$HOMEDIR" 2>/dev/null)" = "_pomar:_pomar 700" ] || { say FAIL "$HOMEDIR is not _pomar:_pomar 0700; say stuck at P $MODE"; exit 1; }
say INFO "opP $MODE $TS on macOS $(sw_vers -productVersion); $(id _pomar | cut -d' ' -f1-2)"

cfg() {
    for r in $REPOS; do
        n=${r%%=*}
        printf 'Host github-%s\n  HostName github.com\n  User git\n  IdentityFile %s/pomar_%s\n  IdentitiesOnly yes\n  StrictHostKeyChecking yes\n  UserKnownHostsFile %s/known_hosts\n  PasswordAuthentication no\n\n' "$n" "$SSHDIR" "$n" "$SSHDIR"
    done
}

# ---------------------------------------------------------------- keys-undo
if [ "$MODE" = keys-undo ]; then
    [ -d "$SSHDIR" ] || { say INFO "no $SSHDIR: nothing to undo"; finish; }
    A=$ARCHBASE/keys-undo-$TS
    mkdir -p "$A" && chown root:wheel "$ARCHBASE" && chmod 700 "$ARCHBASE" "$A" || { bad "cannot make $A"; finish; }
    mv "$SSHDIR" "$A/ssh" && say OK "moved $SSHDIR to $A/ssh (root-only, nothing deleted)" || bad "could not move $SSHDIR"
    say INFO "Rod: remove each Pomar deploy key on GitHub (Settings, Deploy keys) of: $(for r in $REPOS; do printf '%s ' "${r#*=}"; done)"
    finish
fi

# ---------------------------------------------------------------- keys-check
if [ "$MODE" = keys-check ]; then
    [ -f "$SSHDIR/config" ] || { bad "no $SSHDIR/config: run keys first"; finish; }
    T=$(as_pomar mktemp -d "$HOMEDIR/tmp.pcheck.XXXXXX") || { bad "no temp dir for _pomar"; finish; }
    as_pomar git -C "$T" init -q && as_pomar git -C "$T" -c user.name=pomar-probe -c user.email=probe@invalid commit -q --allow-empty -m probe || bad "cannot make the probe repository"
    for r in $REPOS; do
        n=${r%%=*}; slug=${r#*=}
        # From the probe directory: _pomar cannot read the cwd sudo leaves it in.
        head=$(as_pomar git -C "$T" ls-remote "git@github-$n:$slug.git" HEAD 2>&1)
        if printf '%s' "$head" | grep -qE '^[0-9a-f]{40}[[:space:]]+HEAD$'; then say OK "$slug: _pomar's key reads (HEAD ${head:0:12})"; else bad "$slug: _pomar's key cannot read: $(printf '%s' "$head" | tail -1)"; fi
        # A dry run negotiates with the server, which checks write access, and pushes nothing.
        push=$(as_pomar git -C "$T" push --dry-run "git@github-$n:$slug.git" HEAD:refs/heads/pomar-readonly-probe 2>&1); rc=$?
        if [ $rc -ne 0 ] && printf '%s' "$push" | grep -q 'marked as read only'; then say OK "$slug: a push is refused: the key is read-only ($(printf '%s' "$push" | grep -m1 'marked as read only' | sed 's/^ERROR: //'))"
        elif [ $rc -eq 0 ]; then bad "$slug: the key may WRITE (a dry-run push was accepted): Rod, untick 'Allow write access' on this deploy key"
        else bad "$slug: the dry-run push failed for another reason: $(printf '%s' "$push" | tail -1)"; fi
    done
    rm -rf "$T"
    finish
fi


# ================================================================ v3: the permanent daemon
# install, check, measure, reboot, after-reboot, undo (r26 section 2.2; POMAR-SOW-04 sections 19, 22, 27).
PIN=968e38314590ab6aeba08c640eeb1a45853071ae   # zeroemployeeorg/pomar main, merge of #26 (approved by Rod); make verify GREEN
REPO=https://github.com/zeroemployeeorg/pomar.git
KERNEL_SHA=fb2cfb79eb1ae19447a85d75682d7fa5cfec97e24beb2609a492b806e8072c8d
LABEL=org.zeroemployee.pomar.manager
PLIST=/Library/LaunchDaemons/$LABEL.plist
BIN=/usr/local/libexec/pomar
DATA=/private/var/pomar/data
RUN=/private/var/pomar/run
CTL=$RUN/ctl.sock
RECORD=/private/var/pomar/install-record
MLOG=$HOMEDIR/manager.log
CONC=7
MIRROR_ARGS="-mirror-url zero-employee=git@github-zero-employee:rodriveracom/zero-employee.git -mirror-url zeoconnect=git@github-zeoconnect:rodriveracom/zeoconnect.git"
W=/private/var/tmp/pomar-p-$TS          # this run's scratch (root-only), removed at the end
pe() { sudo -u _pomar -H env HOME="$HOMEDIR" TMPDIR="$HOMEDIR/tmp/" "$@"; }
as_p() { (cd "$HOMEDIR" && pe "$@"); }                  # as _pomar, from a directory it owns
as_r() { (cd /private/tmp && sudo -u rodbot -H "$@"); } # as rodbot, from a directory it can read
rec() { grep -m1 "^$1=" "$RECORD" 2>/dev/null | cut -d= -f2-; }
# recwrite KEY [VALUE]: rewrite the install record without KEY, then with
# KEY=VALUE if a value is given. The record is left exactly as it was unless
# the copy was read without error, has exactly the lines expected, keeps pin,
# prev_pin and prev_archive (other than KEY) as they were, and lands at 0644
# (external adviser's note of 18:19Z §1.1).
recwrite() {
    local k=$1 n0 had n1 want kk
    n0=$(wc -l < "$RECORD" 2>/dev/null | tr -d ' ') && [ -n "$n0" ] || return 1
    had=$(grep -c "^$k=" "$RECORD" 2>/dev/null)
    rm -f "$RECORD.new"
    grep -v "^$k=" "$RECORD" > "$RECORD.new" 2>/dev/null; [ $? -le 1 ] && [ -f "$RECORD.new" ] || { rm -f "$RECORD.new"; return 1; }
    if [ $# = 2 ]; then echo "$k=$2" >> "$RECORD.new" || { rm -f "$RECORD.new"; return 1; }; want=$((n0 - had + 1)); else want=$((n0 - had)); fi
    n1=$(wc -l < "$RECORD.new" 2>/dev/null | tr -d ' ')
    [ "$n1" = "$want" ] || { rm -f "$RECORD.new"; return 1; }
    for kk in pin prev_pin prev_archive; do
        [ "$kk" = "$k" ] && continue
        [ "$(grep -m1 "^$kk=" "$RECORD.new" | cut -d= -f2-)" = "$(rec "$kk")" ] || { rm -f "$RECORD.new"; return 1; }
    done
    mv "$RECORD.new" "$RECORD" && chmod 644 "$RECORD" && [ "$(stat -f '%Lp' "$RECORD")" = 644 ]
}
# setrec KEY VALUE, clrrec KEY: a write that did not take is a FAIL, the record
# is left as it was, and the caller stops (ruling of 17:21Z §2 item 3).
setrec() {
    recwrite "$1" "$2" 2>/dev/null && [ "$(grep -c "^$1=" "$RECORD")" = 1 ] && [ "$(rec "$1")" = "$2" ] || { bad "the install record did not take $1 (it is left as it was)"; return 1; }
}
clrrec() {
    recwrite "$1" 2>/dev/null && ! grep -q "^$1=" "$RECORD" || { bad "the install record did not drop $1 (it is left as it was)"; return 1; }
}
cdhash() { codesign -dvvv "$1" 2>&1 | awk -F= '/^CDHash=/{print $2}'; }
list() { as_r "$BIN/pomar" attempt list -socket "$CTL" 2>/dev/null; }
state_of() { list | jq -r --arg id "$1" '.[] | select(.attempt == $id) | "\(.state) \(.exit_code // "none") \(.host_condition // "")"'; }
wait_end() { # id deadline_s: waits for a terminal state; prints it
    local t0=$SECONDS s
    while [ $((SECONDS - t0)) -lt "$2" ]; do
        s=$(state_of "$1")
        case "$s" in exited*|stopped*|failed*|lost*|timed-out*) echo "$s"; return 0 ;; esac
        sleep 5
    done
    echo "timeout"; return 1
}

daemon_pid() { launchctl print "system/$LABEL" 2>/dev/null | awk '/^[[:space:]]*pid = /{print $3; exit}'; }

# r22 section 6 rules 1-3 for _pomar (SOW-05 section 6): the tools run as _pomar,
# their identity matches the record, and no quarantine tag is on them.
identity() {
    for b in pomar pomar-host; do
        out=$(as_p "$BIN/$b" version 2>&1) && say OK "$b runs as _pomar: $out" || bad "$b does not run as _pomar: $out"
    done
    for b in pomar pomar-host pomar-shim-linux-arm64; do
        s=$(shasum -a 256 "$BIN/$b" | cut -d' ' -f1)
        [ "$s" = "$(rec "sha256_$b")" ] && say OK "$b sha256 matches the install record ($s)" || bad "$b sha256 $s is not the recorded $(rec "sha256_$b")"
        xattr -p com.apple.quarantine "$BIN/$b" >/dev/null 2>&1 && bad "$b carries a quarantine tag" || say OK "$b has no quarantine tag (read, not assumed)"
    done
    for b in pomar pomar-host; do
        c=$(cdhash "$BIN/$b")
        [ -n "$c" ] && [ "$c" = "$(rec "cdhash_$b")" ] && say OK "$b CDHash matches the install record ($c)" || bad "$b CDHash $c is not the recorded $(rec "cdhash_$b")"
    done
}

# The daemon is alive as _pomar, twice a few seconds apart, and its control socket answers.
alive() {
    local p1 p2
    p1=$(daemon_pid); sleep 5; p2=$(daemon_pid)
    if [ -n "$p1" ] && [ "$p1" = "$p2" ] && [ "$(ps -o user= -p "$p2" | tr -d ' ')" = _pomar ]; then
        say OK "the manager runs as _pomar (pid $p2, the same pid 5 s apart)"
    else
        bad "the manager is not alive as _pomar (pids '$p1' '$p2'); last log lines: $(tail -3 "$MLOG" 2>/dev/null | tr '\n' '|')"; return 1
    fi
    as_r "$BIN/pomar" attempt capacity -socket "$CTL" >/dev/null 2>&1 && say OK "the control socket answers rodbot" || { bad "the control socket does not answer rodbot"; return 1; }
}

keyinfo() { # sets PUB and KID from the manager, through the control socket
    k=$(as_r "$BIN/pomar" attempt signing-key -socket "$CTL" 2>&1)
    PUB=$(printf '%s' "$k" | jq -r .public_key 2>/dev/null); KID=$(printf '%s' "$k" | jq -r .key_id 2>/dev/null)
    [ -n "$PUB" ] && [ "$PUB" != null ] && say OK "the manager's public key: id $KID" || { bad "no signing key from the manager: $k"; return 1; }
}

# The gate through the control socket, with its signed result verified and a
# hand-edited copy refused (the design's P-C tests). Used by check and after-reboot.
run_gate() {
    say INFO "--- a start through the control socket: zero-employee's gate (make verify), about 6 minutes"
    id=p-gate-$(date -u +%H%M%S)
    as_r "$BIN/pomar" attempt start -socket "$CTL" -id "$id" -mirror zero-employee -ref main -git -- make verify >/dev/null 2>"$W/start.err" \
        && say OK "started $id as rodbot (the manager synced zero-employee as _pomar over its deploy key)" || { bad "start refused: $(tail -1 "$W/start.err")"; return; }
    owners=""
    t0=$SECONDS
    while [ $((SECONDS - t0)) -lt 1500 ]; do
        o=$(ps -axo user=,args= | awk '/[p]omar-host helper|[c]om.apple.Virtualization.VirtualMachine/ {print $1}' | sort -u | tr '\n' ' ')
        [ -n "$o" ] && case " $owners " in *" $o "*) ;; *) owners="$owners $o" ;; esac
        s=$(state_of "$id"); case "$s" in exited*|stopped*|failed*|lost*|timed-out*) break ;; esac
        sleep 5
    done
    say INFO "$id ended: $s"
    [ "$s" = "exited 0 " ] && say OK "the gate passed (exited 0, no host condition)" || bad "the gate did not pass: $s"
    case "$owners" in *[a-z]*) case "$owners" in *root*|*rodbot*|*riverar*) bad "a helper or VM service ran as:$owners" ;; *) say OK "the helper and the VM service ran as:$owners" ;; esac ;; *) bad "no helper or VM service was seen" ;; esac

    say INFO "--- the signed result"
    as_r curl -sf --unix-socket "$CTL" "http://manager/v1/attempts/$id/result" > "$W/reply.json" && say OK "fetched the result through the control socket" || { bad "no result for $id"; return; }
    [ "$(jq -r .key_id "$W/reply.json")" = "$KID" ] && say OK "the result names the manager's key" || bad "the result names key $(jq -r .key_id "$W/reply.json")"
    v=$("$BIN/pomar" result verify -reply "$W/reply.json" -public-key "$PUB" 2>&1) && say OK "the result verifies: $v" || bad "the result does not verify: $v"
    sed 's/"exit_code":0/"exit_code":1/' "$W/reply.json" > "$W/edited.json"
    cmp -s "$W/reply.json" "$W/edited.json" && bad "the hand edit changed nothing" || {
        "$BIN/pomar" result verify -reply "$W/edited.json" -public-key "$PUB" >/dev/null 2>&1 && bad "a hand-edited result VERIFIED" || say OK "a hand-edited copy (exit_code 0 to 1) fails to verify"; }
    as_r "$BIN/pomar" attempt rm -socket "$CTL" -id "$id" >/dev/null 2>&1 && bad "rodbot deleted a record through the control socket" || say OK "the control socket refuses a delete"
    as_r curl -sf --unix-socket "$CTL" "http://manager/v1/attempts/$id/result" >/dev/null && say OK "the record is still there" || bad "the record is gone"
}

run_check() {
    say INFO "--- readbacks (the design's P-C tests; r22 section 6)"
    identity
    alive || return
    [ "$(stat -f '%Su:%Sg %Lp' "$RUN")" = "_pomar:pomarctl 750" ] && say OK "$RUN is _pomar:pomarctl 0750" || bad "$RUN is $(stat -f '%Su:%Sg %Lp' "$RUN")"
    [ "$(stat -f '%Su:%Sg %Lp' "$CTL")" = "_pomar:pomarctl 660" ] && say OK "$CTL is _pomar:pomarctl 0660" || bad "$CTL is $(stat -f '%Su:%Sg %Lp' "$CTL")"
    [ "$(stat -f '%Su:%Sg %Lp' "$DATA")" = "_pomar:_pomar 700" ] && say OK "$DATA is _pomar:_pomar 0700" || bad "$DATA is $(stat -f '%Su:%Sg %Lp' "$DATA")"
    [ "$(stat -f '%Su %Lp' "$DATA/keys/result-signing.key" 2>/dev/null)" = "_pomar 600" ] && say OK "the signing key is _pomar 0600" || bad "the signing key is not _pomar 0600"
    as_r test -r "$DATA" && bad "rodbot can read the data root" || say OK "rodbot cannot read the data root"
    as_r test -r "$DATA/keys/result-signing.key" && bad "rodbot can read the signing key" || say OK "rodbot cannot read the signing key"
    as_r "$BIN/pomar" attempt list -root "$DATA" >/dev/null 2>&1 && bad "rodbot reached the owner's socket" || say OK "rodbot cannot reach the owner's socket"
    as_r "$BIN/pomar" attempt evict -socket "$CTL" >/dev/null 2>&1 && bad "rodbot evicted caches through the control socket" || say OK "the control socket refuses eviction"
    keyinfo || return
    [ -z "$(rec key_id)" ] && setrec key_id "$KID"
    [ "$KID" = "$(rec key_id)" ] && say OK "the key is the one recorded at install ($KID)" || bad "the key changed: $KID, recorded $(rec key_id)"

    if [ "$(rec pin)" = "$NEWPIN" ]; then check_class; else say INFO "no class assertion for the build $(rec pin): its class is the one install wrote"; fi
    run_gate || return
    [ $FAILED = 0 ] && setrec check_ok "$TS $(rec pin)"   # the build the readbacks passed on
}

run_measure() { # r12: the largest N that runs the class's real gate clean twice; start at 7 as measured by rodbot
    local conc=${MEASURE_CONC:-$(rec class_concurrency)}; conc=${conc:-$CONC}
    say INFO "--- concurrency, re-measured as _pomar: $conc gates at once, twice (r12 section 2); about 15 minutes"
    local clean=0 r i ids s bad_run
    for r in 1 2; do
        ids=""; bad_run=0
        for i in $(seq 1 $conc); do
            id=p-c$r-$i-$(date -u +%H%M%S)
            as_r "$BIN/pomar" attempt start -socket "$CTL" -id "$id" -mirror zero-employee -ref main -git -- make verify >/dev/null 2>"$W/start.err" \
                && ids="$ids $id" || { bad "run $r: start $i refused: $(tail -1 "$W/start.err")"; bad_run=1; }
            sleep 1.2
        done
        e=$(as_r "$BIN/pomar" attempt start -socket "$CTL" -id "p-c$r-extra-$(date -u +%H%M%S)" -mirror zero-employee -ref main -git -- make verify 2>&1 >/dev/null)
        case "$e" in *503*) say OK "run $r: the $((conc + 1))th start is refused: ${e##*refused }" ;; *) bad "run $r: the $((conc + 1))th start was not refused: $e"; bad_run=1 ;; esac
        for id in $ids; do
            s=$(wait_end "$id" 1800)
            [ "$s" = "exited 0 " ] || { bad "run $r: $id ended $s"; bad_run=1; }
        done
        [ $bad_run = 0 ] && { clean=$((clean + 1)); say OK "run $r: all $conc gates exited 0"; }
    done
    if [ $clean = 2 ]; then say OK "concurrency $conc is clean twice as _pomar"; setrec concurrency "$conc clean twice as _pomar, $TS"
    else bad "concurrency $conc was not clean twice as _pomar: the elders set the step down (r12)"; fi
}

# ================================================================ v5: upgrade and rollback
# The elders' ruling of 2026-09-27 §3 item 6 and note r31 §4's three conditions:
# the signing key is kept; the record keeps the old build and rollback returns
# to it; check passes in full after, and concurrency is re-measured because the
# class's resources change.
NEWPIN=72f4b4fe4ea3a311ad6910bf97f0547e664bfe24   # zeroemployeeorg/pomar main after #29-#38 (approved); make verify GREEN
UPGRADE_CLASS_ARGS="-class-name ci-zero-employee -class-vcpu 4 -class-memory-mib 6144 -class-concurrency 3 -class-time-limit 30m -budget-vcpu 12 -budget-memory-gib 24"
UPGRADE_CONC=3   # measured clean twice at 4 vCPU x 6 GiB (POMAR-SOW-04 §34)

# build_pin PIN: a clean clone at PIN, built and signed as install does, into $W/build.
build_pin() {
    B=$W/build; mkdir -p "$B/home" && cd "$B" || { bad "no build dir"; return 1; }
    git clone -q "$REPO" src && git -C src checkout -q "$1" && [ "$(git -C src rev-parse HEAD)" = "$1" ] && [ -z "$(git -C src status --porcelain)" ] && say OK "clean checkout at $1" || { bad "clone or checkout failed"; return 1; }
    export HOME="$B/home" GOCACHE="$B/gocache" GOPATH="$B/gopath" GOTOOLCHAIN=local GOFLAGS=-mod=readonly
    ( cd src && /opt/homebrew/bin/go build -trimpath -o "$B/pomar" ./cmd/pomar ) || { bad "go build failed"; return 1; }
    ( cd src && CGO_ENABLED=0 GOOS=linux GOARCH=arm64 /opt/homebrew/bin/go build -trimpath -ldflags=-s -o "$B/pomar-shim-linux-arm64" ./cmd/pomar-shim ) || { bad "shim build failed"; return 1; }
    file "$B/pomar-shim-linux-arm64" | grep -q "ARM aarch64.*statically linked" && say OK "the shim is a static linux/arm64 binary" || { bad "the shim is not static linux/arm64"; return 1; }
    ( cd src && set -o pipefail && swift build --package-path host --force-resolved-versions 2>&1 | tail -3 ) || { bad "swift build failed"; return 1; }
    HB="$(cd src && swift build --package-path host --show-bin-path)/pomar-host"
    codesign --force --sign - --entitlements src/host/pomar-host.entitlements "$HB" && codesign -d --entitlements - "$HB" 2>/dev/null | grep -q com.apple.security.virtualization && say OK "pomar-host is signed with the Virtualization entitlement" || { bad "signing failed"; return 1; }
    cp "$HB" "$B/pomar-host"
    cd /
}

# write_plist ARGS...: the daemon's plist, as install writes it, with ARGS
# after the fixed ones.
write_plist() {
    local args="" a
    for a in "$BIN/pomar" manager -root "$DATA" -host-bin "$BIN/pomar-host" -kernel-sha256 "$KERNEL_SHA" -shim-bin "$BIN/pomar-shim-linux-arm64" \
        -ctl-socket "$CTL" -sign-results $MIRROR_ARGS "$@"; do args="$args<string>$a</string>"; done
    cat > "$PLIST" <<PL
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>Label</key><string>$LABEL</string>
<key>UserName</key><string>_pomar</string>
<key>GroupName</key><string>_pomar</string>
<key>ProgramArguments</key><array>$args</array>
<key>EnvironmentVariables</key><dict>
<key>HOME</key><string>$HOMEDIR</string>
<key>TMPDIR</key><string>$HOMEDIR/tmp/</string>
<key>PATH</key><string>/usr/bin:/bin:/usr/sbin:/sbin</string>
</dict>
<key>WorkingDirectory</key><string>$HOMEDIR</string>
<key>StandardOutPath</key><string>$MLOG</string>
<key>StandardErrorPath</key><string>$MLOG</string>
<key>RunAtLoad</key><true/>
<key>KeepAlive</key><true/>
</dict></plist>
PL
    chown root:wheel "$PLIST" && chmod 0644 "$PLIST" && plutil -lint "$PLIST" >/dev/null && say OK "plist written and valid" || { bad "plist invalid"; return 1; }
}

# stop_daemon, start_daemon: bootout (or, if launchd no longer has the job
# loaded, nothing to boot out) and wait until no manager from $BIN is left;
# bootstrap and wait for the control socket.
stop_daemon() {
    local p left; p=$(daemon_pid)
    if launchctl print "system/$LABEL" >/dev/null 2>&1; then
        launchctl bootout "system/$LABEL" && say OK "daemon stopped" || { bad "bootout failed"; return 1; }
    else
        say OK "the daemon is not loaded: already stopped"
    fi
    for i in $(seq 1 60); do
        left=$(pgrep -f "^$BIN/pomar manager" | tr '\n' ' ')
        { [ -n "$p" ] && ps -p "$p" >/dev/null 2>&1; } || [ -n "$left" ] || break
        sleep 1
    done
    [ -n "$p" ] && ps -p "$p" >/dev/null 2>&1 && { bad "the manager (pid $p) is still running"; return 1; }
    [ -n "$left" ] && { bad "a manager from $BIN is still running (pid $left)"; return 1; }
    rm -f "$CTL"
    return 0
}
start_daemon() {
    launchctl bootstrap system "$PLIST" && say OK "daemon loaded" || { bad "launchctl bootstrap failed"; return 1; }
    for i in $(seq 1 90); do [ -S "$CTL" ] && break; sleep 1; done
    [ -S "$CTL" ] && say OK "the control socket is up" || { bad "no control socket after 90 s: $(tail -3 "$MLOG" | tr '\n' '|')"; return 1; }
}

# install_bins DIR: the three binaries from DIR, root-owned, and their hashes in the record.
install_bins() {
    install -d -o root -g wheel -m 0755 "$BIN" && install -o root -g wheel -m 0755 "$1/pomar" "$1/pomar-host" "$1/pomar-shim-linux-arm64" "$BIN/" || { bad "install failed"; return 1; }
    for b in pomar pomar-host pomar-shim-linux-arm64; do setrec "sha256_$b" "$(shasum -a 256 "$BIN/$b" | cut -d' ' -f1)" || return 1; done
    for b in pomar pomar-host; do setrec "cdhash_$b" "$(cdhash "$BIN/$b")" || return 1; done
}

RECKEYS="pin sha256_pomar sha256_pomar-host sha256_pomar-shim-linux-arm64 cdhash_pomar cdhash_pomar-host"
TERMINAL='["exited","stopped","failed","lost","timed-out"]'   # an attempt is live unless its state is one of these (ruling of 15:54Z §2.2)

# idle WHEN [pomar]: OK if no attempt is live. Returns 1 if any is, 2 if the
# control socket does not answer. With "pomar", it lists as _pomar, the only
# user that can connect while the socket is closed to pomarctl.
idle() {
    local out live
    if [ "${2:-}" = pomar ]; then out=$(as_p "$BIN/pomar" attempt list -socket "$CTL" 2>/dev/null); else out=$(list); fi
    [ -n "$out" ] || { say INFO "the control socket does not answer ($1)"; return 2; }
    live=$(printf '%s' "$out" | jq --argjson t "$TERMINAL" '[.[] | select(.state as $s | $t | index($s) | not)] | length')
    [ "$live" = 0 ] && say OK "no attempt is live ($1)" || { bad "$live attempt(s) live ($1): wait until none are, then run this again"; return 1; }
}

# close_ctl, open_ctl: for the window from the last idle check to the stop,
# the control socket is 0600, so no pomarctl member can connect and nothing new
# is admitted (a Unix socket needs write permission to connect). The new
# manager makes its socket afresh at 0660; open_ctl puts 0660 back when a step
# stops before the daemon does (external adviser's note of 18:19Z §1.4).
close_ctl() {
    chmod 600 "$CTL" && [ "$(stat -f '%Lp' "$CTL")" = 600 ] || { bad "cannot close the control socket to pomarctl"; open_ctl; return 1; }
    as_r "$BIN/pomar" attempt list -socket "$CTL" >/dev/null 2>&1 && { bad "rodbot still reaches the control socket at 0600"; open_ctl; return 1; }
    say OK "the control socket is 0600 for the window: pomarctl members cannot connect, so nothing new is admitted"
}
open_ctl() {
    [ -S "$CTL" ] && chmod 660 "$CTL" && [ "$(stat -f '%Lp' "$CTL")" = 660 ] && say INFO "the control socket is 0660 again: this step stopped before the daemon did"
}

# settle: after the socket closes, let a start already accepted on a connection
# finish being admitted before the last idle check (the adviser's note of
# 2026-09-30 21:10Z §1). The old manager syncs a start's mirror before it takes
# the admission lock, so a flat wait is not enough: it waits at least
# CTL_SETTLE seconds, and until the manager has no git process (a sync) running,
# for at most 10 minutes.
CTL_SETTLE=10
settle() {
    local p i
    p=$(daemon_pid)
    sleep "$CTL_SETTLE"
    for i in $(seq 1 120); do [ -z "$p" ] || [ -z "$(pgrep -P "$p" git)" ] && break; sleep 5; done
    if [ -n "$p" ] && [ -n "$(pgrep -P "$p" git)" ]; then bad "the manager is still syncing a mirror 10 minutes after the socket closed"; return 1; fi
    # No connection may still be open on the control socket. Its mode is
    # checked only when a client connects, so a connection made before the
    # chmod could carry a request after this check. On macOS each accepted
    # connection lists the socket's path in the manager's own files, so the
    # path must appear once, for the listener, and no more (the council's note
    # of 2026-10-01 23:11Z §1).
    local n=1
    if [ -n "$p" ]; then
        for i in $(seq 1 30); do
            n=$(lsof -a -p "$p" -U 2>/dev/null | awk -v s="$CTL" '$NF == s' | wc -l | tr -d ' ')
            [ "$n" = 1 ] && break
            sleep 1
        done
    fi
    [ "$n" = 1 ] || { bad "the control socket still has $((n - 1)) open connection(s) after 30 s: a request on one could be admitted after this check"; return 1; }
    say OK "no connection is open on the control socket: nothing can be admitted before the stop"
    say OK "no start is mid-admission: ${CTL_SETTLE} s passed, and no mirror sync is running"
}

# clear_validation: the binaries are about to change, so no earlier readback,
# reboot or measurement speaks for them (ruling of 17:21Z §2 item 4). It runs
# before the first binary is replaced (external adviser's note §1.2).
clear_validation() {
    for k in check_ok reboot_ok concurrency; do clrrec "$k" || return 1; done
    say OK "check_ok, reboot_ok and concurrency cleared: the build is about to change"
}

# check_class: the class and budget the manager reports must be the ones this
# step installs (ruling of 17:21Z §2 item 5). run_check calls it on NEWPIN.
check_class() {
    local cap got
    cap=$(as_r "$BIN/pomar" attempt capacity -socket "$CTL" 2>/dev/null)
    got=$(printf '%s' "$cap" | jq -c '{class:.class.name,vcpu:.class.vcpu,memory_bytes:.class.memory_bytes,concurrency:.class.concurrency,time_limit_s:.class.time_limit_s,budget_vcpu:.host.cpu_slots,budget_memory_bytes:.host.memory_bytes,budget:.host.budget}' 2>/dev/null)
    [ "$got" = "$UPGRADE_CLASS_WANT" ] && say OK "the class and budget are as installed: $got" || bad "the class or budget is not as installed: got ${got:-nothing}, want $UPGRADE_CLASS_WANT"
}
UPGRADE_CLASS_WANT='{"class":"ci-zero-employee","vcpu":4,"memory_bytes":6442450944,"concurrency":3,"time_limit_s":1800,"budget_vcpu":12,"budget_memory_bytes":25769803776,"budget":true}'

run_upgrade() {
    [ "$(rec pin)" = "$PIN" ] || { bad "upgrade expects the installed build $PIN; the record says $(rec pin)"; return; }
    say INFO "--- 0. the installed build, before anything changes: the readbacks in full"
    run_check
    [ $FAILED = 0 ] || { say INFO "the installed build did not pass its readbacks: nothing was built or changed"; return; }
    KID0=$KID
    idle "before the build"; case $? in 0) ;; 2) bad "the control socket does not answer: the upgrade stops, nothing changed"; return ;; *) return ;; esac
    say INFO "--- 1. build from a clean clone at $NEWPIN"
    build_pin "$NEWPIN" || return
    say INFO "--- 2. keep the old build: archived, and kept in the record (condition 2)"
    A=$ARCHBASE/build-$PIN
    if [ ! -d "$A" ]; then
        mkdir -p "$A" && chown root:wheel "$ARCHBASE" && chmod 700 "$ARCHBASE" "$A" && cp -p "$BIN/pomar" "$BIN/pomar-host" "$BIN/pomar-shim-linux-arm64" "$A/" && cp -p "$PLIST" "$A/plist" || { bad "cannot archive the old build in $A"; return; }
    fi
    for b in pomar pomar-host pomar-shim-linux-arm64; do [ "$(shasum -a 256 "$A/$b" | cut -d' ' -f1)" = "$(rec "sha256_$b")" ] || { bad "the archived $b is not the recorded build"; return; }; done
    say OK "the old build ($PIN) is archived in $A, its hashes checked"
    for k in $RECKEYS; do setrec "prev_$k" "$(rec "$k")" || return; done
    setrec prev_archive "$A" || return
    say OK "the record keeps the old build: prev_pin=$(rec prev_pin), each key read back"
    say INFO "--- 3. replace: close the socket, stop the daemon, install the new build, write the plist, start it"
    close_ctl || return
    settle || { open_ctl; return; }
    idle "just before the daemon stops" pomar; case $? in 0) ;; 2) bad "the control socket does not answer: the upgrade stops before the daemon does"; open_ctl; return ;; *) open_ctl; return ;; esac
    clear_validation || { open_ctl; return; }
    UP_T=$(date -u +%Y-%m-%dT%H:%M:%S)
    stop_daemon || { open_ctl; return; }
    install_bins "$W/build" || { say INFO "the record is not what was installed: run rollback"; return; }
    { setrec pin "$NEWPIN" && setrec upgraded "$TS" && setrec class_concurrency "$UPGRADE_CONC"; } || { say INFO "the record is not what was installed: run rollback"; return; }
    P0=$(dirname "$DATA")
    chmod 711 "$P0" && [ "$(stat -f '%Lp' "$P0")" = 711 ] && say OK "$P0 is 0711: others pass through to run/, and cannot list it" || bad "$P0 is $(stat -f '%Lp' "$P0"), not 0711"
    write_plist $UPGRADE_CLASS_ARGS || return
    start_daemon || { say INFO "the new build did not start: the old build is archived and recorded; run rollback"; return; }
    say INFO "--- 4. the base re-verify at the manager's start (#27)"
    bv=$(grep '"event":"base-verified"' "$DATA/manager/events.jsonl" 2>/dev/null | tail -1)
    if [ -n "$bv" ] && [ ! "$(printf '%s' "$bv" | jq -r .time | cut -c1-19)" \< "$UP_T" ]; then
        say OK "the base was re-verified at the manager's start: $(printf '%s' "$bv" | jq -c '{time,detail}')"
    else
        bad "no base-verified event since the upgrade's start ($UP_T): $(grep '"event":"base-verify-failed"' "$DATA/manager/events.jsonl" 2>/dev/null | tail -1 | jq -c '{time,detail}' 2>/dev/null)"
    fi
    say INFO "--- 5. the readbacks in full, with the class and budget asserted (condition 3), and the key kept (condition 1)"
    run_check
    [ "$KID" = "$KID0" ] && say OK "the key is unchanged across the upgrade ($KID0) (condition 1)" || bad "the key changed across the upgrade: $KID, before $KID0"
    [ $FAILED = 0 ] && { MEASURE_CONC=$UPGRADE_CONC; run_measure; } || say INFO "the measurement is skipped until the readbacks pass; rollback returns to $PIN"
}

run_rollback() {
    A=$(rec prev_archive)
    [ -n "$(rec prev_pin)" ] && [ -d "$A" ] || { bad "nothing to roll back to: the record has no earlier build"; return; }
    say INFO "--- rollback to $(rec prev_pin), from $A"
    for b in pomar pomar-host pomar-shim-linux-arm64; do [ "$(shasum -a 256 "$A/$b" | cut -d' ' -f1)" = "$(rec "prev_sha256_$b")" ] || { bad "the archived $b does not match the recorded earlier build"; return; }; done
    [ $FAILED = 0 ] || return
    if [ -n "$(daemon_pid)" ] && [ -S "$CTL" ]; then
        close_ctl || return
        settle || { open_ctl; return; }
        idle "before the rollback stops the daemon" pomar
        case $? in
            1) open_ctl; return ;;
            2) say INFO "the manager runs but its socket does not answer: nothing can be submitted or listed, and the rollback goes ahead (rolled_back_blind)"
               setrec rolled_back_blind "$TS" || { open_ctl; return; } ;;
        esac
    fi
    clear_validation || { open_ctl; return; }
    stop_daemon || { open_ctl; return; }
    install -o root -g wheel -m 0755 "$A/pomar" "$A/pomar-host" "$A/pomar-shim-linux-arm64" "$BIN/" || { bad "install failed"; return; }
    cp -p "$A/plist" "$PLIST" && chown root:wheel "$PLIST" && chmod 0644 "$PLIST" || { bad "cannot restore the plist"; return; }
    for k in $RECKEYS; do setrec "$k" "$(rec "prev_$k")" || return; done
    { setrec class_concurrency "$CONC" && setrec rolled_back "$TS"; } || return
    start_daemon || { say INFO "the earlier build did not start: its log is $MLOG; tell the elders"; return; }
    identity; alive; keyinfo && { [ "$KID" = "$(rec key_id)" ] && say OK "the key is unchanged ($KID)" || bad "the key changed"; }
    say INFO "--- the readbacks in full on the earlier build"
    run_check
}

v3_main() {
if [ "$MODE" = undo ]; then
    A=$ARCHBASE/undo-$TS
    mkdir -p "$A" && chown root:wheel "$ARCHBASE" && chmod 700 "$ARCHBASE" "$A" || { bad "cannot make $A"; finish; }
    if launchctl print "system/$LABEL" >/dev/null 2>&1; then launchctl bootout "system/$LABEL" && say OK "daemon stopped" || bad "bootout failed"; fi
    [ -e "$PLIST" ] && { mv "$PLIST" "$A/" && say OK "plist moved to $A" || bad "could not move the plist"; }
    [ -e "$BIN" ] && { mv "$BIN" "$A/bin" && say OK "binaries moved to $A/bin" || bad "could not move $BIN"; }
    [ -e "$RECORD" ] && { mv "$RECORD" "$A/" && say OK "install record moved to $A" || bad "could not move the record"; }
    say INFO "kept, for the elders to rule on (nothing deleted): $DATA (with the signing key), $RUN, the group pomarctl, _pomar's keys"
    finish
fi

[ -d "$SSHDIR" ] && [ -f "$SSHDIR/config" ] || { bad "_pomar has no deploy keys: run keys and keys-check first"; finish; }
command -v jq >/dev/null || { bad "jq is missing (/usr/bin/jq)"; finish; }
mkdir -p "$W" && chmod 700 "$W" || { bad "no scratch dir"; finish; }
trap 'rm -rf "$W"' EXIT

if [ "$MODE" = upgrade ]; then run_upgrade; finish; fi
if [ "$MODE" = rollback ]; then run_rollback; finish; fi

if [ "$MODE" = check ] || [ "$MODE" = measure ]; then
    case "$(rec pin)" in "$PIN"|"$NEWPIN") ;; *) bad "nothing installed at $PIN or $NEWPIN: run install"; finish ;; esac
    if [ "$MODE" = check ]; then run_check; else run_measure; fi
    finish
fi

if [ "$MODE" = reboot ]; then
    ck=$(rec check_ok); [ -n "$ck" ] && [ "${ck#* }" = "$(rec pin)" ] || { bad "the readbacks have not passed on the installed build $(rec pin) (check_ok: ${ck:-none}): run check first"; finish; }
    setrec reboot_requested "$(date -u +%s)"
    say INFO "the MacBook restarts now without asking for the FileVault password at boot (fdesetup authrestart)."
    say INFO "nobody logs in. Wait 3 minutes, then paste the after-reboot line on your iMac."
    fdesetup authrestart && say OK "restarting" || bad "fdesetup authrestart failed (FileVault must be on; the password asked is riverar's)"
    finish
fi

if [ "$MODE" = after-reboot ]; then
    req=$(rec reboot_requested); boot=$(sysctl -n kern.boottime | sed 's/^{ sec = \([0-9]*\),.*/\1/')
    [ -n "$req" ] && [ "$boot" -gt "$req" ] && say OK "the Mac rebooted after the request ($(date -r "$boot"))" || { bad "no reboot since the request (boot $boot, request $req)"; finish; }
    [ "$(stat -f %Su /dev/console)" = root ] && say OK "nobody is logged in at the console" || say INFO "someone is logged in at the console: $(stat -f %Su /dev/console) (the test wants nobody)"
    identity; alive; keyinfo && { [ "$KID" = "$(rec key_id)" ] && say OK "the key is unchanged across the reboot ($KID)" || bad "the key changed across the reboot"; }
    say INFO "the daemon's launchd run count: $(launchctl print "system/$LABEL" 2>/dev/null | awk '/^[[:space:]]*runs = /{print $3; exit}') (1 means it started once, at boot, and never restarted)"
    bv=$(grep '"event":"base-verified"' "$DATA/manager/events.jsonl" 2>/dev/null | tail -1)
    if [ -n "$bv" ] && [ "$(printf '%s' "$bv" | jq -r '.time' | cut -c1-19 | tr 'T' ' ')" \> "$(date -u -r "$boot" '+%Y-%m-%d %H:%M:%S')" ]; then
        say OK "the base was re-verified at the manager's start after the boot: $(printf '%s' "$bv" | jq -c '{time,detail}')"
    else
        say INFO "no base re-verify at the manager's start: that is #27, merged on main after the installed build ($PIN); the installed build verifies a base on its first use after a boot"
    fi
    say INFO "--- a gate through the control socket after the reboot, with nobody logged in"
    run_gate
    say INFO "R-39 section 5, the SSH line after the cold boot (sshd's effective settings):"
    for u in rodbot riverar; do say SSH "$u: $(sshd -T -C "user=$u,host=eng-uk-0006.local,addr=127.0.0.1" 2>/dev/null | grep -E '^(passwordauthentication|kbdinteractiveauthentication|authenticationmethods) ' | tr '\n' ' ')"; done
    say INFO "the tailnet comes back only after someone logs in (r24 section 3.3): this was read over the LAN"
    [ $FAILED = 0 ] && setrec reboot_ok "$TS"
    finish
fi

# ---------------------------------------------------------------- install
if [ -n "$(rec pin)" ]; then
    [ "$(rec pin)" = "$PIN" ] || { bad "a different build ($(rec pin)) is installed: upgrading is not in this version"; finish; }
    say OK "already installed at $PIN: going straight to the readbacks and the measurement"
else
    for p in "$BIN" "$PLIST"; do [ -e "$p" ] && { bad "$p exists but this script did not install it: it will not touch it"; finish; }; done
    case "$PIN" in [0-9a-f]*) [ ${#PIN} = 40 ] || { bad "the pin is not a full commit"; finish; } ;; *) bad "no pin"; finish ;; esac
    [ -x /opt/homebrew/bin/go ] || { bad "Go is not at /opt/homebrew/bin/go"; finish; }
    say INFO "--- 1. the group pomarctl (gid in 410-419), with rodbot its only member"
    gid=$(dscl . -read /Groups/pomarctl PrimaryGroupID 2>/dev/null | awk '{print $2}')
    if [ -z "$gid" ]; then
        for g in 411 412 413 414 415 416 417 418 419; do
            [ -z "$(dscl . -search /Groups PrimaryGroupID $g 2>/dev/null)" ] && [ -z "$(dscl . -search /Users UniqueID $g 2>/dev/null)" ] && { gid=$g; break; }
        done
        [ -n "$gid" ] || { bad "no free id in 411-419"; finish; }
        dseditgroup -o create -i "$gid" -r "Pomar control socket" pomarctl && say OK "made the group pomarctl, gid $gid" || { bad "could not make pomarctl"; finish; }
    fi
    [ "$gid" -ge 410 ] && [ "$gid" -le 419 ] || { bad "pomarctl has gid $gid, outside 410-419"; finish; }
    dseditgroup -o checkmember -m rodbot pomarctl >/dev/null 2>&1 || { dseditgroup -o edit -a rodbot -t user pomarctl && say OK "rodbot added to pomarctl" || { bad "could not add rodbot"; finish; }; }
    members=$(dscl . -read /Groups/pomarctl GroupMembership 2>/dev/null | cut -d: -f2 | xargs)
    [ "$members" = rodbot ] && say OK "pomarctl's only member is rodbot" || { bad "pomarctl's members are: $members"; finish; }
    dscacheutil -flushcache
    say INFO "--- 2. the data root and the socket directory"
    for d in "$DATA:_pomar:_pomar:700" "$RUN:_pomar:pomarctl:750" "$HOMEDIR/tmp:_pomar:_pomar:700"; do
        p=${d%%:*}; want=$(echo "${d#*:}" | awk -F: '{print $1":"$2" "$3}')
        if [ -e "$p" ]; then [ "$(stat -f '%Su:%Sg %Lp' "$p")" = "$want" ] || { bad "$p exists as $(stat -f '%Su:%Sg %Lp' "$p"), not $want"; finish; }
        else install -d -o "$(echo "$want" | cut -d: -f1)" -g "$(echo "$want" | cut -d: -f2 | cut -d' ' -f1)" -m "${want##* }" "$p" || { bad "cannot make $p"; finish; }; fi
        say OK "$p is $want"
    done
    say INFO "--- 3. build from a clean clone at $PIN, install root-owned"
    B=$W/build; mkdir -p "$B/home" && cd "$B" || { bad "no build dir"; finish; }
    git clone -q "$REPO" src && git -C src checkout -q "$PIN" && [ "$(git -C src rev-parse HEAD)" = "$PIN" ] && [ -z "$(git -C src status --porcelain)" ] && say OK "clean checkout at $PIN" || { bad "clone or checkout failed"; finish; }
    export HOME="$B/home" GOCACHE="$B/gocache" GOPATH="$B/gopath" GOTOOLCHAIN=local GOFLAGS=-mod=readonly
    ( cd src && /opt/homebrew/bin/go build -trimpath -o "$B/pomar" ./cmd/pomar ) || { bad "go build failed"; finish; }
    ( cd src && CGO_ENABLED=0 GOOS=linux GOARCH=arm64 /opt/homebrew/bin/go build -trimpath -ldflags=-s -o "$B/pomar-shim-linux-arm64" ./cmd/pomar-shim ) || { bad "shim build failed"; finish; }
    file "$B/pomar-shim-linux-arm64" | grep -q "ARM aarch64.*statically linked" && say OK "the shim is a static linux/arm64 binary" || { bad "the shim is not static linux/arm64"; finish; }
    ( cd src && set -o pipefail && swift build --package-path host --force-resolved-versions 2>&1 | tail -3 ) || { bad "swift build failed"; finish; }
    HB="$(cd src && swift build --package-path host --show-bin-path)/pomar-host"
    codesign --force --sign - --entitlements src/host/pomar-host.entitlements "$HB" && codesign -d --entitlements - "$HB" 2>/dev/null | grep -q com.apple.security.virtualization && say OK "pomar-host is signed with the Virtualization entitlement" || { bad "signing failed"; finish; }
    install -d -o root -g wheel -m 0755 "$BIN" && install -o root -g wheel -m 0755 "$B/pomar" "$HB" "$B/pomar-shim-linux-arm64" "$BIN/" || { bad "install failed"; finish; }
    : > "$RECORD" && chmod 644 "$RECORD"
    setrec pin "$PIN"; setrec installed "$TS"
    for b in pomar pomar-host pomar-shim-linux-arm64; do setrec "sha256_$b" "$(shasum -a 256 "$BIN/$b" | cut -d' ' -f1)" || finish; done
    for b in pomar pomar-host; do setrec "cdhash_$b" "$(cdhash "$BIN/$b")" || finish; done
    say INFO "install record: $(tr '\n' ' ' < "$RECORD")"
    cd /
    say INFO "--- 4. as _pomar: the data root, the pinned kernel, the base (the base takes a few minutes)"
    as_p "$BIN/pomar" venue init -root "$DATA" >/dev/null && say OK "venue init" || { bad "venue init failed"; finish; }
    k=$(as_p "$BIN/pomar" smoke fetch-kernel -root "$DATA" -host-bin "$BIN/pomar-host" 2>&1)
    printf '%s\n' "$k" | grep -q "kernel_sha256=$KERNEL_SHA" && say OK "the kernel matches its pin" || { bad "the kernel does not match its pin: $(printf '%s' "$k" | tail -2)"; finish; }
    as_p "$BIN/pomar" base build -root "$DATA" -host-bin "$BIN/pomar-host" > "$W/base.log" 2>&1 && say OK "the base is built: $(tail -1 "$W/base.log")" || { bad "base build failed: $(tail -2 "$W/base.log")"; finish; }
    say INFO "--- 5. the LaunchDaemon $LABEL as _pomar"
    args=""
    for a in "$BIN/pomar" manager -root "$DATA" -host-bin "$BIN/pomar-host" -kernel-sha256 "$KERNEL_SHA" -shim-bin "$BIN/pomar-shim-linux-arm64" \
        -class-concurrency "$CONC" -ctl-socket "$CTL" -sign-results $MIRROR_ARGS; do args="$args<string>$a</string>"; done
    cat > "$PLIST" <<PL
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>Label</key><string>$LABEL</string>
<key>UserName</key><string>_pomar</string>
<key>GroupName</key><string>_pomar</string>
<key>ProgramArguments</key><array>$args</array>
<key>EnvironmentVariables</key><dict>
<key>HOME</key><string>$HOMEDIR</string>
<key>TMPDIR</key><string>$HOMEDIR/tmp/</string>
<key>PATH</key><string>/usr/bin:/bin:/usr/sbin:/sbin</string>
</dict>
<key>WorkingDirectory</key><string>$HOMEDIR</string>
<key>StandardOutPath</key><string>$MLOG</string>
<key>StandardErrorPath</key><string>$MLOG</string>
<key>RunAtLoad</key><true/>
<key>KeepAlive</key><true/>
</dict></plist>
PL
    chown root:wheel "$PLIST" && chmod 0644 "$PLIST" && plutil -lint "$PLIST" >/dev/null && say OK "plist written and valid" || { bad "plist invalid"; finish; }
    launchctl bootstrap system "$PLIST" && say OK "daemon loaded" || { bad "launchctl bootstrap failed"; finish; }
    for i in $(seq 1 60); do [ -S "$CTL" ] && break; sleep 1; done
    [ -S "$CTL" ] && say OK "the control socket is up" || { bad "no control socket after 60 s: $(tail -3 "$MLOG" | tr '\n' '|')"; finish; }
fi
run_check
[ $FAILED = 0 ] && run_measure || say INFO "the measurement is skipped until the readbacks pass"
finish
}

[ "$MODE" = keys ] || v3_main

# ---------------------------------------------------------------- keys
# GitHub's host key, pinned: the literal above must carry the published
# fingerprint, and a live scan must show the same key.
pinfp=$(printf '%s\n' "$GH_KEY" | ssh-keygen -lf - 2>/dev/null | awk '{print $2}')
[ "$pinfp" = "$GH_FP" ] && say OK "the pinned GitHub host key has the published fingerprint $GH_FP" || { bad "the pinned GitHub host key's fingerprint is $pinfp, not $GH_FP"; finish; }
live=$(ssh-keyscan -t ed25519 github.com 2>/dev/null | grep -v '^#' | head -1)
[ "$live" = "$GH_KEY" ] && say OK "a live scan of github.com shows the pinned key" || { bad "a live scan of github.com does not show the pinned key: [$live]"; finish; }

# Anything already in .ssh must be what this script makes; otherwise stop before changing anything.
if [ -e "$SSHDIR" ]; then
    [ "$(stat -f '%Su:%Sg %Lp' "$SSHDIR")" = "_pomar:_pomar 700" ] || { bad "$SSHDIR exists and is not _pomar:_pomar 0700; this run will not touch it"; finish; }
    for f in "$SSHDIR"/* "$SSHDIR"/.[!.]*; do
        [ -e "$f" ] || continue
        b=${f##*/}; ok=no
        [ "$b" = config ] || [ "$b" = known_hosts ] && ok=yes
        for r in $REPOS; do n=${r%%=*}; [ "$b" = "pomar_$n" ] || [ "$b" = "pomar_$n.pub" ] && ok=yes; done
        [ $ok = yes ] || { bad "$f is not one of this script's files; this run will not touch $SSHDIR"; finish; }
    done
    if [ -e "$SSHDIR/config" ] && [ "$(cat "$SSHDIR/config")" != "$(cfg)" ]; then bad "$SSHDIR/config differs from what this script writes; this run will not touch it"; finish; fi
    if [ -e "$SSHDIR/known_hosts" ] && [ "$(cat "$SSHDIR/known_hosts")" != "$GH_KEY" ]; then bad "$SSHDIR/known_hosts differs from the pinned key; this run will not touch it"; finish; fi
    say OK "$SSHDIR holds only this script's files"
else
    as_pomar mkdir -m 700 "$SSHDIR" && say OK "made $SSHDIR (_pomar, 0700)" || { bad "cannot make $SSHDIR"; finish; }
fi

if [ ! -e "$SSHDIR/known_hosts" ]; then
    printf '%s\n' "$GH_KEY" | as_pomar tee "$SSHDIR/known_hosts" >/dev/null && chmod 644 "$SSHDIR/known_hosts" && say OK "pinned GitHub's host key in known_hosts" || bad "cannot write known_hosts"
fi
if [ ! -e "$SSHDIR/config" ]; then
    cfg | as_pomar tee "$SSHDIR/config" >/dev/null && chmod 600 "$SSHDIR/config" && say OK "wrote the ssh config: one Host alias per repository" || bad "cannot write the ssh config"
fi

for r in $REPOS; do
    n=${r%%=*}; slug=${r#*=}; k=$SSHDIR/pomar_$n
    if [ -e "$k" ]; then
        [ -e "$k.pub" ] && [ "$(stat -f '%Su %Lp' "$k")" = "_pomar 600" ] || { bad "$k exists without its .pub, or is not _pomar 0600"; continue; }
        [ "$(as_pomar ssh-keygen -y -f "$k" | cut -d' ' -f1-2)" = "$(cut -d' ' -f1-2 "$k.pub")" ] || { bad "$k.pub does not match $k"; continue; }
        say OK "$slug: kept the key made by an earlier run"
    else
        as_pomar ssh-keygen -q -t ed25519 -N '' -C "pomar _pomar read-only mirror of $slug" -f "$k" && say OK "$slug: made its key as _pomar" || { bad "$slug: ssh-keygen failed"; continue; }
    fi
done

say INFO "--- readback"
[ "$(stat -f '%Su:%Sg %Lp' "$SSHDIR")" = "_pomar:_pomar 700" ] && say OK "$SSHDIR is _pomar:_pomar 0700" || bad "$SSHDIR mode or owner is wrong"
for r in $REPOS; do
    n=${r%%=*}; k=$SSHDIR/pomar_$n
    [ "$(stat -f '%Su %Lp' "$k" 2>/dev/null)" = "_pomar 600" ] && say OK "pomar_$n is _pomar 0600" || bad "pomar_$n is not _pomar 0600"
done
sudo -u rodbot test -r "$SSHDIR/pomar_zero-employee" 2>/dev/null && bad "rodbot can read a private key" || say OK "rodbot cannot read the private keys"

say INFO "--- Rod's act: add each key below on GitHub, READ-ONLY"
say INFO "For each: the repository's Settings, Deploy keys, Add deploy key. Title 'pomar _pomar'. Paste the key line. Leave 'Allow write access' UNTICKED."
for r in $REPOS; do
    n=${r%%=*}; slug=${r#*=}
    echo
    say KEY "https://github.com/$slug/settings/keys/new"
    say FP "$(ssh-keygen -lf "$SSHDIR/pomar_$n.pub" | awk '{print $2}')"
    cat "$SSHDIR/pomar_$n.pub"
done
echo
say INFO "Then run: sudo bash opP.sh keys-check"
finish
````

## opP-v7-to-v11.diff (sha256 2ca4e29f0aba5b6889fbfa925283202c150f9929891a26f13890ed797bc7cbe4)

````diff
2c2
< # opP v7: runbook P, steps `keys`, `install` and `upgrade` (elders' ruling r26 section 2.1; POMAR-SOW-04 sections 19 and 22).
---
> # opP v11: runbook P, steps `keys`, `install` and `upgrade` (elders' ruling r26 section 2.1; POMAR-SOW-04 sections 19 and 22).
20a21,30
> #   v8 (external adviser, 18:19Z): the record is rewritten only whole and checked (line count, pin,
> #   prev_pin, prev_archive, 0644); validation is cleared before the stop; a dead socket is a FAIL in
> #   upgrade and a recorded blind rollback in rollback; the control socket is 0600 from the last idle
> #   check to the stop; check asserts the class on the new build.
> #   v9: v8 with NEWPIN moved to main after #34-#38 (the drain, the named source refusals and reach, the
> #   log check, image load, the npm proxy); nothing else changes.
> #   v10 (adviser, 2026-09-30 21:10Z §1): after the socket closes, settle waits CTL_SETTLE seconds and until
> #   the manager runs no mirror sync, before the last idle check: a start already accepted is admitted and seen.
> #   v11 (council, 2026-10-01 23:11Z §1): settle also requires that no connection is open on the control socket
> #   (lsof on the manager's own files), so a request on a connection made before the chmod cannot follow the check.
117,118c127,148
< # setrec KEY VALUE, clrrec KEY: write the install record and read it back; a
< # write that did not take is a FAIL, and the caller stops (ruling of 17:21Z §2 item 3).
---
> # recwrite KEY [VALUE]: rewrite the install record without KEY, then with
> # KEY=VALUE if a value is given. The record is left exactly as it was unless
> # the copy was read without error, has exactly the lines expected, keeps pin,
> # prev_pin and prev_archive (other than KEY) as they were, and lands at 0644
> # (external adviser's note of 18:19Z §1.1).
> recwrite() {
>     local k=$1 n0 had n1 want kk
>     n0=$(wc -l < "$RECORD" 2>/dev/null | tr -d ' ') && [ -n "$n0" ] || return 1
>     had=$(grep -c "^$k=" "$RECORD" 2>/dev/null)
>     rm -f "$RECORD.new"
>     grep -v "^$k=" "$RECORD" > "$RECORD.new" 2>/dev/null; [ $? -le 1 ] && [ -f "$RECORD.new" ] || { rm -f "$RECORD.new"; return 1; }
>     if [ $# = 2 ]; then echo "$k=$2" >> "$RECORD.new" || { rm -f "$RECORD.new"; return 1; }; want=$((n0 - had + 1)); else want=$((n0 - had)); fi
>     n1=$(wc -l < "$RECORD.new" 2>/dev/null | tr -d ' ')
>     [ "$n1" = "$want" ] || { rm -f "$RECORD.new"; return 1; }
>     for kk in pin prev_pin prev_archive; do
>         [ "$kk" = "$k" ] && continue
>         [ "$(grep -m1 "^$kk=" "$RECORD.new" | cut -d= -f2-)" = "$(rec "$kk")" ] || { rm -f "$RECORD.new"; return 1; }
>     done
>     mv "$RECORD.new" "$RECORD" && chmod 644 "$RECORD" && [ "$(stat -f '%Lp' "$RECORD")" = 644 ]
> }
> # setrec KEY VALUE, clrrec KEY: a write that did not take is a FAIL, the record
> # is left as it was, and the caller stops (ruling of 17:21Z §2 item 3).
120,121c150
<     { { grep -v "^$1=" "$RECORD" 2>/dev/null; echo "$1=$2"; } > "$RECORD.new" && mv "$RECORD.new" "$RECORD" && chmod 644 "$RECORD"; } 2>/dev/null
<     [ "$(grep -c "^$1=" "$RECORD" 2>/dev/null)" = 1 ] && [ "$(rec "$1")" = "$2" ] || { bad "the install record did not take $1"; return 1; }
---
>     recwrite "$1" "$2" 2>/dev/null && [ "$(grep -c "^$1=" "$RECORD")" = 1 ] && [ "$(rec "$1")" = "$2" ] || { bad "the install record did not take $1 (it is left as it was)"; return 1; }
124,125c153
<     { grep -v "^$1=" "$RECORD" > "$RECORD.new"; mv "$RECORD.new" "$RECORD" && chmod 644 "$RECORD"; } 2>/dev/null
<     ! grep -q "^$1=" "$RECORD" 2>/dev/null || { bad "the install record still has $1"; return 1; }
---
>     recwrite "$1" 2>/dev/null && ! grep -q "^$1=" "$RECORD" || { bad "the install record did not drop $1 (it is left as it was)"; return 1; }
222a251
>     if [ "$(rec pin)" = "$NEWPIN" ]; then check_class; else say INFO "no class assertion for the build $(rec pin): its class is the one install wrote"; fi
256c285
< NEWPIN=8d78d2b6c54b8b210f3b2bd2437e02d6cc90ab0a   # zeroemployeeorg/pomar main after #29-#33 (approved); make verify GREEN
---
> NEWPIN=72f4b4fe4ea3a311ad6910bf97f0547e664bfe24   # zeroemployeeorg/pomar main after #29-#38 (approved); make verify GREEN
340,341c369,371
< # idle WHEN: OK if no attempt is live. Returns 1 if any is, 2 if the control
< # socket does not answer (nothing can be admitted then either).
---
> # idle WHEN [pomar]: OK if no attempt is live. Returns 1 if any is, 2 if the
> # control socket does not answer. With "pomar", it lists as _pomar, the only
> # user that can connect while the socket is closed to pomarctl.
344c374,375
<     out=$(list) && [ -n "$out" ] || { say INFO "the control socket does not answer ($1)"; return 2; }
---
>     if [ "${2:-}" = pomar ]; then out=$(as_p "$BIN/pomar" attempt list -socket "$CTL" 2>/dev/null); else out=$(list); fi
>     [ -n "$out" ] || { say INFO "the control socket does not answer ($1)"; return 2; }
349,350c380,428
< # clear_validation: the binaries changed, so no earlier readback, reboot or
< # measurement speaks for them (ruling of 17:21Z §2 item 4).
---
> # close_ctl, open_ctl: for the window from the last idle check to the stop,
> # the control socket is 0600, so no pomarctl member can connect and nothing new
> # is admitted (a Unix socket needs write permission to connect). The new
> # manager makes its socket afresh at 0660; open_ctl puts 0660 back when a step
> # stops before the daemon does (external adviser's note of 18:19Z §1.4).
> close_ctl() {
>     chmod 600 "$CTL" && [ "$(stat -f '%Lp' "$CTL")" = 600 ] || { bad "cannot close the control socket to pomarctl"; open_ctl; return 1; }
>     as_r "$BIN/pomar" attempt list -socket "$CTL" >/dev/null 2>&1 && { bad "rodbot still reaches the control socket at 0600"; open_ctl; return 1; }
>     say OK "the control socket is 0600 for the window: pomarctl members cannot connect, so nothing new is admitted"
> }
> open_ctl() {
>     [ -S "$CTL" ] && chmod 660 "$CTL" && [ "$(stat -f '%Lp' "$CTL")" = 660 ] && say INFO "the control socket is 0660 again: this step stopped before the daemon did"
> }
> 
> # settle: after the socket closes, let a start already accepted on a connection
> # finish being admitted before the last idle check (the adviser's note of
> # 2026-09-30 21:10Z §1). The old manager syncs a start's mirror before it takes
> # the admission lock, so a flat wait is not enough: it waits at least
> # CTL_SETTLE seconds, and until the manager has no git process (a sync) running,
> # for at most 10 minutes.
> CTL_SETTLE=10
> settle() {
>     local p i
>     p=$(daemon_pid)
>     sleep "$CTL_SETTLE"
>     for i in $(seq 1 120); do [ -z "$p" ] || [ -z "$(pgrep -P "$p" git)" ] && break; sleep 5; done
>     if [ -n "$p" ] && [ -n "$(pgrep -P "$p" git)" ]; then bad "the manager is still syncing a mirror 10 minutes after the socket closed"; return 1; fi
>     # No connection may still be open on the control socket. Its mode is
>     # checked only when a client connects, so a connection made before the
>     # chmod could carry a request after this check. On macOS each accepted
>     # connection lists the socket's path in the manager's own files, so the
>     # path must appear once, for the listener, and no more (the council's note
>     # of 2026-10-01 23:11Z §1).
>     local n=1
>     if [ -n "$p" ]; then
>         for i in $(seq 1 30); do
>             n=$(lsof -a -p "$p" -U 2>/dev/null | awk -v s="$CTL" '$NF == s' | wc -l | tr -d ' ')
>             [ "$n" = 1 ] && break
>             sleep 1
>         done
>     fi
>     [ "$n" = 1 ] || { bad "the control socket still has $((n - 1)) open connection(s) after 30 s: a request on one could be admitted after this check"; return 1; }
>     say OK "no connection is open on the control socket: nothing can be admitted before the stop"
>     say OK "no start is mid-admission: ${CTL_SETTLE} s passed, and no mirror sync is running"
> }
> 
> # clear_validation: the binaries are about to change, so no earlier readback,
> # reboot or measurement speaks for them (ruling of 17:21Z §2 item 4). It runs
> # before the first binary is replaced (external adviser's note §1.2).
353c431
<     say OK "check_ok, reboot_ok and concurrency cleared: the build changed"
---
>     say OK "check_ok, reboot_ok and concurrency cleared: the build is about to change"
357c435
< # step installs (ruling of 17:21Z §2 item 5).
---
> # step installs (ruling of 17:21Z §2 item 5). run_check calls it on NEWPIN.
372c450
<     idle "before the build" || return
---
>     idle "before the build"; case $? in 0) ;; 2) bad "the control socket does not answer: the upgrade stops, nothing changed"; return ;; *) return ;; esac
385,386c463,467
<     say INFO "--- 3. replace: stop the daemon, install the new build, write the plist, start it"
<     idle "just before the daemon stops" || return
---
>     say INFO "--- 3. replace: close the socket, stop the daemon, install the new build, write the plist, start it"
>     close_ctl || return
>     settle || { open_ctl; return; }
>     idle "just before the daemon stops" pomar; case $? in 0) ;; 2) bad "the control socket does not answer: the upgrade stops before the daemon does"; open_ctl; return ;; *) open_ctl; return ;; esac
>     clear_validation || { open_ctl; return; }
388c469
<     stop_daemon || return
---
>     stop_daemon || { open_ctl; return; }
390c471
<     { setrec pin "$NEWPIN" && setrec upgraded "$TS" && setrec class_concurrency "$UPGRADE_CONC" && clear_validation; } || { say INFO "the record is not what was installed: run rollback"; return; }
---
>     { setrec pin "$NEWPIN" && setrec upgraded "$TS" && setrec class_concurrency "$UPGRADE_CONC"; } || { say INFO "the record is not what was installed: run rollback"; return; }
402,403c483
<     say INFO "--- 5. the class and budget, the readbacks in full (condition 3), with the key kept (condition 1)"
<     check_class
---
>     say INFO "--- 5. the readbacks in full, with the class and budget asserted (condition 3), and the key kept (condition 1)"
415,416c495,503
<     if [ -n "$(daemon_pid)" ]; then
<         idle "before the rollback stops the daemon"; case $? in 1) return ;; esac
---
>     if [ -n "$(daemon_pid)" ] && [ -S "$CTL" ]; then
>         close_ctl || return
>         settle || { open_ctl; return; }
>         idle "before the rollback stops the daemon" pomar
>         case $? in
>             1) open_ctl; return ;;
>             2) say INFO "the manager runs but its socket does not answer: nothing can be submitted or listed, and the rollback goes ahead (rolled_back_blind)"
>                setrec rolled_back_blind "$TS" || { open_ctl; return; } ;;
>         esac
418c505,506
<     stop_daemon || return
---
>     clear_validation || { open_ctl; return; }
>     stop_daemon || { open_ctl; return; }
422c510
<     { setrec class_concurrency "$CONC" && setrec rolled_back "$TS" && clear_validation; } || return
---
>     { setrec class_concurrency "$CONC" && setrec rolled_back "$TS"; } || return
````

## p11-keys-sandbox-test.out (sha256 503a8214924ea4dad8fc3018f9fbe047e52ed62a08b5325c5c099e522cdbe788)

````text
PASS  a bad mode exits 2
PASS  not root: refused, nothing made
PASS  wrong host: refused
PASS  home not B2's: refused, nothing made
PASS  a host key mismatch stops it before anything is made
PASS  keys: two keys made (0600 in 0700), both .pub printed, no private key in the output
PASS  config has a Host alias per repository; known_hosts holds the pinned key
PASS  run again: keys kept and reprinted, not replaced
PASS  a foreign file in .ssh stops it; nothing changed
PASS  an edited config stops it
PASS  a mismatched .pub is a failure
PASS  keys-check: reads, and pushes are refused
PASS  keys-check: a writable key is a failure
PASS  keys-check: a key that cannot read is a failure
PASS  keys-check: a network error is not read as read-only
PASS  keys-check: publickey denied is not read as read-only
PASS  keys-undo: .ssh moved to the archive, nothing deleted
PASS  keys-undo again: nothing to undo
PASS  each run logged to the log directory
TOTAL pass=19 fail=0
````

## p11-sandbox-test.out (sha256 3ddacd210e79a665241f45451f70c5bba688ef9184621cc2fff5b9ba3499b91f)

````text
PASS  install without keys: refused, nothing made
PASS  check before install: refused
PASS  a foreign install in the way: refused, untouched
PASS  pomarctl with another member: refused
PASS  a wrong kernel stops before the daemon
PASS  undo after a failed install: binaries and record archived
PASS  install: exit 0
PASS  pomarctl made at the first free gid (412), rodbot its only member
PASS  the record: pin, sha256, CDHash, key id, check_ok, concurrency
PASS  plist: _pomar, -sign-results, both mirror URLs, concurrency 7
PASS  install ran the readbacks and the measurement
PASS  install again: already installed, readbacks pass
PASS  a failing gate fails the check
PASS  rodbot reading the data root fails the check
PASS  an edited result that verifies fails the check
PASS  control-socket writes fail the check
PASS  a quarantine tag fails the check
PASS  a helper as rodbot fails the check
PASS  a changed key fails the check
PASS  a changed binary fails the check
PASS  a daemon not running as _pomar fails the check
PASS  measure: an accepted 8th start fails
PASS  measure: failing gates are not clean
PASS  reboot: authrestart called, request recorded
PASS  after-reboot before a reboot: refused
PASS  after-reboot: identity, daemon, key unchanged, an attempt, the SSH line
PASS  after-reboot: a changed key fails
PASS  after-reboot: a base-verified event after the boot is reported
PASS  upgrade with a live attempt: refused, nothing changed
PASS  rollback before any upgrade: refused
PASS  upgrade: exit 0
PASS  the record: the new pin, the old pin, hashes and CDHashes kept, the key id unchanged
PASS  the installed binaries are the new build, and the record's hashes are theirs
PASS  the old build and its plist are archived, its hash the recorded one
PASS  plist: the named class, the budget, the time limit, still signing, both mirrors
PASS  upgrade ran the readbacks and re-measured at 3
PASS  check passes after the upgrade
PASS  upgrade twice: refused
PASS  rollback: the old pin, binaries, hashes and plist back, key kept, readbacks pass
PASS  check passes after the rollback
PASS  a changed archive: rollback refused, the new build left running
PASS  no base re-verify after the upgrade: it fails
PASS  rollback after a failed upgrade
PASS  a timed-out gate fails the check at once, by its name
PASS  upgrade with an attempt in a state not yet named: counted live, refused
PASS  a timed-out attempt is terminal, not live
PASS  the new build refused by launchd: the upgrade stops, the daemon down, rollback named
PASS  check fails while the daemon is down
PASS  rollback with the daemon not loaded: the old build back, readbacks pass
PASS  check passes after that rollback
PASS  the new manager never starts: the upgrade stops, launchd still has the job
PASS  rollback with the job loaded but not running: the old build back, readbacks pass
PASS  a CDHash mismatch: the upgrade stops at step 0, nothing built, the daemon untouched
PASS  a start during the build: refused before the daemon stops, the old build still running
PASS  a record write that fails: stopped, the daemon running, the old build in place
PASS  a failed upgrade clears check_ok, reboot_ok and concurrency
PASS  reboot after a failed upgrade: refused, no restart
PASS  rollback: check_ok set again, for 968e38314590ab6aeba08c640eeb1a45853071ae
PASS  a wrong class in capacity: FAIL, and no measurement
PASS  upgrade: the data root's parent 0711, the class asserted, check_ok for 72f4b4fe4ea3a311ad6910bf97f0547e664bfe24
PASS  reboot after a passed upgrade: allowed
PASS  setrec with a read error: the record left whole (20 lines), the daemon running
PASS  clrrec with a read error: the record left whole, the daemon running, the socket 0660 again
PASS  an install that fails halfway: check_ok already cleared, reboot refused
PASS  rollback after the half install: the old build back, checked
PASS  a dead socket in upgrade: FAIL, the daemon still running, the socket 0660 again
PASS  the window: 0600 before the last idle check, 0660 again when the step stops
PASS  a class mismatch, then check: check fails, no check_ok for 72f4b4fe4ea3a311ad6910bf97f0547e664bfe24
PASS  a dead socket in rollback: it goes ahead, recorded as rolled_back_blind, and its readbacks pass
PASS  a whole upgrade under v8: the window, the class, check_ok for 72f4b4fe4ea3a311ad6910bf97f0547e664bfe24
PASS  a start that reached the gap: seen by the last idle check, the upgrade stops, the socket 0660 again, the old build running
PASS  a mirror sync that never ends: the upgrade stops before the daemon does, the socket 0660 again
PASS  a whole upgrade settles before the last idle check
PASS  rollback settles too, while a manager runs
PASS  a connection held open across the window: the upgrade stops before the daemon does, the socket 0660 again
PASS  a whole upgrade checks that no connection is open
PASS  rollback checks it too
PASS  undo: daemon stopped, plist, binaries and record archived; data kept
PASS  keys mode is untouched by v3's guards
PASS  a bad mode exits 2
PASS  every run removed its scratch dir
TOTAL pass=81 fail=0
````

## p11-sandbox-vs-v10.out (sha256 62751931b068ed2b8640c109d8da22d53699c1726527e9d927c8d809219df2f2)

````text
PASS  install without keys: refused, nothing made
PASS  check before install: refused
PASS  a foreign install in the way: refused, untouched
PASS  pomarctl with another member: refused
PASS  a wrong kernel stops before the daemon
PASS  undo after a failed install: binaries and record archived
PASS  install: exit 0
PASS  pomarctl made at the first free gid (412), rodbot its only member
PASS  the record: pin, sha256, CDHash, key id, check_ok, concurrency
PASS  plist: _pomar, -sign-results, both mirror URLs, concurrency 7
PASS  install ran the readbacks and the measurement
PASS  install again: already installed, readbacks pass
PASS  a failing gate fails the check
PASS  rodbot reading the data root fails the check
PASS  an edited result that verifies fails the check
PASS  control-socket writes fail the check
PASS  a quarantine tag fails the check
PASS  a helper as rodbot fails the check
PASS  a changed key fails the check
PASS  a changed binary fails the check
PASS  a daemon not running as _pomar fails the check
PASS  measure: an accepted 8th start fails
PASS  measure: failing gates are not clean
PASS  reboot: authrestart called, request recorded
PASS  after-reboot before a reboot: refused
PASS  after-reboot: identity, daemon, key unchanged, an attempt, the SSH line
PASS  after-reboot: a changed key fails
PASS  after-reboot: a base-verified event after the boot is reported
PASS  upgrade with a live attempt: refused, nothing changed
PASS  rollback before any upgrade: refused
PASS  upgrade: exit 0
PASS  the record: the new pin, the old pin, hashes and CDHashes kept, the key id unchanged
PASS  the installed binaries are the new build, and the record's hashes are theirs
PASS  the old build and its plist are archived, its hash the recorded one
PASS  plist: the named class, the budget, the time limit, still signing, both mirrors
PASS  upgrade ran the readbacks and re-measured at 3
PASS  check passes after the upgrade
PASS  upgrade twice: refused
PASS  rollback: the old pin, binaries, hashes and plist back, key kept, readbacks pass
PASS  check passes after the rollback
PASS  a changed archive: rollback refused, the new build left running
PASS  no base re-verify after the upgrade: it fails
PASS  rollback after a failed upgrade
PASS  a timed-out gate fails the check at once, by its name
PASS  upgrade with an attempt in a state not yet named: counted live, refused
PASS  a timed-out attempt is terminal, not live
PASS  the new build refused by launchd: the upgrade stops, the daemon down, rollback named
PASS  check fails while the daemon is down
PASS  rollback with the daemon not loaded: the old build back, readbacks pass
PASS  check passes after that rollback
PASS  the new manager never starts: the upgrade stops, launchd still has the job
PASS  rollback with the job loaded but not running: the old build back, readbacks pass
PASS  a CDHash mismatch: the upgrade stops at step 0, nothing built, the daemon untouched
PASS  a start during the build: refused before the daemon stops, the old build still running
PASS  a record write that fails: stopped, the daemon running, the old build in place
PASS  a failed upgrade clears check_ok, reboot_ok and concurrency
PASS  reboot after a failed upgrade: refused, no restart
PASS  rollback: check_ok set again, for 968e38314590ab6aeba08c640eeb1a45853071ae
PASS  a wrong class in capacity: FAIL, and no measurement
PASS  upgrade: the data root's parent 0711, the class asserted, check_ok for 72f4b4fe4ea3a311ad6910bf97f0547e664bfe24
PASS  reboot after a passed upgrade: allowed
PASS  setrec with a read error: the record left whole (20 lines), the daemon running
PASS  clrrec with a read error: the record left whole, the daemon running, the socket 0660 again
PASS  an install that fails halfway: check_ok already cleared, reboot refused
PASS  rollback after the half install: the old build back, checked
PASS  a dead socket in upgrade: FAIL, the daemon still running, the socket 0660 again
PASS  the window: 0600 before the last idle check, 0660 again when the step stops
PASS  a class mismatch, then check: check fails, no check_ok for 72f4b4fe4ea3a311ad6910bf97f0547e664bfe24
PASS  a dead socket in rollback: it goes ahead, recorded as rolled_back_blind, and its readbacks pass
PASS  a whole upgrade under v8: the window, the class, check_ok for 72f4b4fe4ea3a311ad6910bf97f0547e664bfe24
PASS  a start that reached the gap: seen by the last idle check, the upgrade stops, the socket 0660 again, the old build running
PASS  a mirror sync that never ends: the upgrade stops before the daemon does, the socket 0660 again
PASS  a whole upgrade settles before the last idle check
PASS  rollback settles too, while a manager runs
FAIL  held connection
        DONE  opP upgrade finished (failed=0). Log: /Users/rodbot/zeo/tmp/pomar/p3sb.U3dTqK/shared/pomar-opP-upgrade-20261001T234514Z.log. Say 'P upgrade done' in the chat, or 'stuck at P upgrade'.
FAIL  conn check in upgrade
        FAIL  pomar sha256 17f27bb9e2f681233e96399f6eaf540b35d6f6d5cd3b1616222575f62a46b0c0 is not the recorded 8dd23f5f9da5e3794a942b6bb9a8de6b3d359707743d3e7c665f04edb673752a
        FAIL  pomar-host sha256 d77ba0c9c2d07c6b37b6a93767ea75d31a7761333b55cb337d18d7bb2df12527 is not the recorded b30f6c65cff6e912c267af879f160c6adb6a0f003587c4b9d4cc465002278d56
        FAIL  pomar-shim-linux-arm64 sha256 17f27bb9e2f681233e96399f6eaf540b35d6f6d5cd3b1616222575f62a46b0c0 is not the recorded 8dd23f5f9da5e3794a942b6bb9a8de6b3d359707743d3e7c665f04edb673752a
        FAIL  pomar CDHash cd17f27bb9 is not the recorded cd8dd23f5f
FAIL  pomar sha256 17f27bb9e2f681233e96399f6eaf540b35d6f6d5cd3b1616222575f62a46b0c0 is not the recorded 8dd23f5f9da5e3794a942b6bb9a8de6b3d359707743d3e7c665f04edb673752a
FAIL  pomar-host sha256 d77ba0c9c2d07c6b37b6a93767ea75d31a7761333b55cb337d18d7bb2df12527 is not the recorded b30f6c65cff6e912c267af879f160c6adb6a0f003587c4b9d4cc465002278d56
FAIL  pomar-shim-linux-arm64 sha256 17f27bb9e2f681233e96399f6eaf540b35d6f6d5cd3b1616222575f62a46b0c0 is not the recorded 8dd23f5f9da5e3794a942b6bb9a8de6b3d359707743d3e7c665f04edb673752a
FAIL  conn check in rollback
        DONE  opP rollback finished (failed=0). Log: /Users/rodbot/zeo/tmp/pomar/p3sb.U3dTqK/shared/pomar-opP-rollback-20261001T234547Z.log. Say 'P rollback done' in the chat, or 'stuck at P rollback'.
PASS  undo: daemon stopped, plist, binaries and record archived; data kept
PASS  keys mode is untouched by v3's guards
PASS  a bad mode exits 2
PASS  every run removed its scratch dir
TOTAL pass=78 fail=3
````

## pomar-inbox (sha256 b76d9024106f8075197642883db0436b9a046d8ea77b971754b0192b2b5ff61b)

````bash
#!/bin/bash
# pomar-inbox v1 (DRAFT, for the elders' read): POMAR's side of the cross-host
# inbox, the five gateway verbs of ZEO-RT's forced command (#197 at 34b731a4;
# ZEO-LEDGER-SOW-41 §12 and rev d; POMAR-SOW-04 §44; the council's ruling of
# 2026-10-01 23:11Z §7). It runs as rodbot, for the pomar seat only:
#   pomar-inbox start              session start (a new request id, or the
#                                  unfinished one again)
#   pomar-inbox inbox              the seat's waiting messages, to stdout
#   pomar-inbox ack MESSAGE_ID     acknowledge one message
#   pomar-inbox answer IN_REPLY_TO OPERATION_LABEL BODY_FILE
#                                  answer one message with the file's bytes
#   pomar-inbox end                session end
#   pomar-inbox admit              Rod's act after an Operator revoke: keeps
#                                  the one-time admission code, typed unechoed
#
# Secrets. The request id, the token and an admission code travel only as the
# first line of ssh's stdin: one JSON object, then a blank line, then the body
# (#197's ReadGatewaySecrets). They are never an argument of any process
# (printf is a shell builtin), never logged, and kept only in 0600 files in a
# 0700 directory made under umask 077. A body that holds the token or the
# request id is refused before anything is sent.
# Retries. Only a transport failure (ssh's own exit 255) is retried, at most
# twice, with the same request id or operation id, so a retry after a dropped
# response creates nothing new (#197: Start is idempotent per request id). Any
# answer from the gateway is final. A refused token, a stale generation, a
# lapsed lease or a required admission means: stop and tell Rod (exit 3). It
# is never retried and no new session is started to get round it.
# The host. ssh trusts only the key opGK pinned: StrictHostKeyChecking=yes,
# that one known-hosts file, no global one, the gateway key alone, no agent,
# no forwarding, no tty.
set -u
umask 077
S=${POMAR_INBOX_STATE:-$HOME/zeo/tmp/pomar/inbox}
KEY=${POMAR_INBOX_KEY:-$HOME/.ssh/pomar-gateway_ed25519}
KH=${POMAR_INBOX_KNOWN_HOSTS:-$HOME/.ssh/pomar-gateway_known_hosts}
SEAT=pomar
BACKOFF=${POMAR_INBOX_BACKOFF:-5}
LOG=$S/log
say() { printf '%s\n' "pomar-inbox: $*" >&2; }
log() { printf '%s %s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$*" >>"$LOG"; }
die() { say "$1"; log "FAIL $1"; exit "${2:-1}"; }

hex() { od -An -tx1 -N "$1" /dev/urandom | tr -d ' \n'; }
is_hex() { [ "${#1}" = "$2" ] && [ -z "${1//[0-9a-f]/}" ]; }
is_word() { [ -n "$1" ] && [ "${#1}" -le 128 ] && [ -z "${1//[A-Za-z0-9._:-]/}" ]; }
# put NAME VALUE: a 0600 file, written whole or not at all
put() { printf '%s' "$2" >"$S/.$1.new" && mv "$S/.$1.new" "$S/$1"; }
get() { [ -f "$S/$1" ] && cat "$S/$1"; }

# The state directory: 0700 and ours, made so if absent.
[ -d "$S" ] || mkdir -p -m 0700 "$S" || die "cannot make $S"
[ "$(stat -f '%u %Lp' "$S")" = "$(id -u) 700" ] || die "$S is not 0700 and ours: refusing"
[ -f "$KEY" ] || die "no gateway key at $KEY: it is Rod's act (opGK make)"
[ -s "$KH" ] || die "no pinned gateway host at $KH: it is Rod's act (opGK pin)"
HOST=$(awk 'NR == 1 { print $1 }' "$KH")
is_word "$HOST" || die "the pinned host name is not plain"

# redact TEXT: the text with any secret we hold replaced, by the shell alone.
redact() {
    local t=$1 v
    for v in "$(get token)" "$(get request_id)" "$(get admission)"; do
        [ -n "$v" ] && t=${t//"$v"/[redacted]}
    done
    printf '%s' "$t"
}

# send VERB SECRETS_JSON BODY_FILE FLAG...: one ssh call, retried only on a
# transport failure. The reply is left in $S/reply (0600); exit 0, or the
# gateway's status, or 3 for "stop and tell Rod".
send() {
    local verb=$1 secrets=$2 body=$3 rc=255 try err
    shift 3
    for try in 1 2 3; do
        {
            printf '%s\n\n' "$secrets"
            [ -z "$body" ] || cat -- "$body"
        } | ssh -4 -T -i "$KEY" \
            -o IdentitiesOnly=yes -o IdentityAgent=none -o BatchMode=yes \
            -o StrictHostKeyChecking=yes -o UserKnownHostsFile="$KH" -o GlobalKnownHostsFile=/dev/null \
            -o UpdateHostKeys=no -o CheckHostIP=no -o ForwardAgent=no -o ForwardX11=no -o ClearAllForwardings=yes \
            -o ConnectTimeout=10 -o ServerAliveInterval=10 -o ServerAliveCountMax=3 -o LogLevel=ERROR \
            "zeo-gateway@$HOST" $verb "$@" >"$S/reply" 2>"$S/reply.err"
        rc=$?
        err=$(redact "$(head -c 400 "$S/reply.err")")
        log "$verb ${*:-} try=$try rc=$rc ${err:+err=$err}"
        [ "$rc" = 255 ] || break
        [ "$try" = 3 ] || sleep $((try * BACKOFF))
    done
    case "$err" in
        *message.session_token_invalid*|*actor.generation_stale*|*message.session_release_required*|*message.session_admission_required*|*message.session_live*|*gateway.*)
            say "the gateway refused $verb: $err. Stop and tell Rod; nothing is retried"
            return 3 ;;
    esac
    [ "$rc" = 255 ] && say "$verb: no answer from the gateway after 3 tries (the same ids each time)"
    [ "$rc" = 0 ] || say "$verb failed (exit $rc): $err"
    return "$rc"
}

token_json() {
    local t
    t=$(get token) || die "no session: run pomar-inbox start"
    is_hex "$t" 64 || die "the stored token is not 64 hex characters: refusing"
    printf '{"token":"%s"}' "$t"
}

VERB=${1:-}
case "$VERB" in
admit)
    # Rod's act, at his own terminal as rodbot: the one-time code an Operator
    # revoke printed (#197, condition E) goes from his keyboard to a 0600
    # file, unechoed, and never through the chat. The next start sends it.
    [ $# = 1 ] && [ -r /dev/tty ] || die "usage: pomar-inbox admit (at a terminal)" 2
    IFS= read -rs -p "admission code (not shown): " adm </dev/tty; echo >&2
    is_hex "$adm" 32 || die "an admission code is 32 hex characters: nothing kept"
    put admission "$adm"
    log "admission code kept for the next start"
    ;;
start)
    [ $# = 1 ] || die "usage: pomar-inbox start" 2
    [ -f "$S/token" ] && die "a session is already held here: pomar-inbox end first"
    # An unfinished start keeps its request id, so its retry creates nothing new.
    rid=$(get request_id) || { rid=$(hex 32); put request_id "$rid"; }
    is_hex "$rid" 64 || die "the stored request id is not 64 hex characters: refusing"
    secrets=$(printf '{"request_id":"%s"}' "$rid")
    if adm=$(get admission); then
        is_hex "$adm" 32 || die "the stored admission code is not 32 hex characters: refusing"
        secrets=$(printf '{"request_id":"%s","admission":"%s"}' "$rid" "$adm")
    fi
    send "session start" "$secrets" "" --seat "$SEAT" || exit $?
    tok=$(jq -er '.token' "$S/reply" 2>/dev/null) && is_hex "$tok" 64 || die "session start answered without a 64-hex token"
    gen=$(jq -er '.generation' "$S/reply" 2>/dev/null) || gen=?
    put token "$tok"; put generation "$gen"
    : >"$S/reply"
    [ -f "$S/admission" ] && rm -f "$S/admission"
    log "session start ok generation=$gen"
    say "session generation $gen"
    ;;
inbox)
    [ $# = 1 ] || die "usage: pomar-inbox inbox" 2
    tj=$(token_json) || exit $?
    send inbox "$tj" "" || exit $?
    redact "$(cat "$S/reply")"; echo
    ;;
ack)
    [ $# = 2 ] && is_word "$2" || die "usage: pomar-inbox ack MESSAGE_ID" 2
    tj=$(token_json) || exit $?
    send ack "$tj" "" --message-id "$2" || exit $?
    log "ack $2 ok"
    ;;
answer)
    [ $# = 4 ] && is_word "$2" && is_word "$3" && [ -f "$4" ] || die "usage: pomar-inbox answer IN_REPLY_TO OPERATION_LABEL BODY_FILE" 2
    for v in "$(get token)" "$(get request_id)"; do
        [ -n "$v" ] && grep -qF -f <(printf '%s\n' "$v") -- "$4" && die "the body holds a secret: nothing sent"
    done
    # The operation id is kept per label before the first send, so a retry or
    # a second run for the same answer reuses it.
    op=$(get "op.$3") || { op=$(hex 16); put "op.$3" "$op"; }
    tj=$(token_json) || exit $?
    send answer "$tj" "$4" --in-reply-to "$2" --operation-id "$op" || exit $?
    log "answer $2 op=$op ok"
    ;;
end)
    [ $# = 1 ] || die "usage: pomar-inbox end" 2
    tj=$(token_json) || exit $?
    send "session end" "$tj" "" || exit $?
    rm -f "$S/token" "$S/request_id" "$S/generation"
    : >"$S/reply"
    log "session end ok"
    ;;
*)
    die "usage: pomar-inbox start | inbox | ack ID | answer ID LABEL FILE | end | admit" 2
    ;;
esac
````

## secret-uses.reviewed (sha256 7e492ff337f4e42589b906b970c995036f37e9ed68653fbec46a0206523866d2)

````text
[ -n "$v" ] && t=${t//"$v"/[redacted]}
printf '%s' "$t"
printf '%s\n\n' "$secrets"
is_hex "$t" 64 || die "the stored token is not 64 hex characters: refusing"
printf '{"token":"%s"}' "$t"
is_hex "$adm" 32 || die "an admission code is 32 hex characters: nothing kept"
put admission "$adm"
rid=$(get request_id) || { rid=$(hex 32); put request_id "$rid"; }
is_hex "$rid" 64 || die "the stored request id is not 64 hex characters: refusing"
secrets=$(printf '{"request_id":"%s"}' "$rid")
is_hex "$adm" 32 || die "the stored admission code is not 32 hex characters: refusing"
secrets=$(printf '{"request_id":"%s","admission":"%s"}' "$rid" "$adm")
send "session start" "$secrets" "" --seat "$SEAT" || exit $?
tok=$(jq -er '.token' "$S/reply" 2>/dev/null) && is_hex "$tok" 64 || die "session start answered without a 64-hex token"
put token "$tok"; put generation "$gen"
send inbox "$tj" "" || exit $?
send ack "$tj" "" --message-id "$2" || exit $?
[ -n "$v" ] && grep -qF -f <(printf '%s\n' "$v") -- "$4" && die "the body holds a secret: nothing sent"
send answer "$tj" "$4" --in-reply-to "$2" --operation-id "$op" || exit $?
send "session end" "$tj" "" || exit $?
is_hex() { [ "${#1}" = "$2" ] && [ -z "${1//[0-9a-f]/}" ]; }
put() { printf '%s' "$2" >"$S/.$1.new" && mv "$S/.$1.new" "$S/$1"; }
get() { [ -f "$S/$1" ] && cat "$S/$1"; }
````
