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
