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

**Retirement and revocation.** Under the council's note of 2026-10-02 17:55Z §3, both sides are recorded and the refusal is verified.
1. **Local retirement, Rod's act:** `opGK.sh retire` (v2) moves both halves aside to `pomar-gateway_ed25519.retired-TS`, kept, rodbot's and 0600, and prints the retired fingerprint. **On its own, this is not revocation:** a copy of the key, if one existed, would still work.
2. **Server side, ZEO-RT's act:** ZEO-RT removes or disables that fingerprint's line in `zeo-gateway`'s authorized keys, and records it.
3. **The live session, the Operator's act:** `zeo message session revoke` ends the generation. The next start needs the one-time admission code.
4. **Verification, POMAR's act, recorded:** after 2 and 3, one connection with the retired key (`ssh -i …retired-TS … zeo-gateway@HOST inbox`, with the pinned host and the same options as the client) must end in ssh's `Permission denied (publickey)`, with nothing reaching the forced command. **A refusal with any other text doesn't count:** the retirement is recorded as unverified, and ZEO-RT is told.

## 8. Before the connected proof (the council's note of 2026-10-02 17:55Z §3)
- **Test against the committed contract file,** not this description. `pomar-inbox` v2's sandbox replays ZEO-RT's committed request and reply pairs, including a lost-response retry for each verb.
- **The deployed behaviour of a repeated `session end` is what counts,** not a promised change. Until ZEO-RT's forced command is deployed with an idempotent `end`, the client treats a stale answer to a repeated `end` as "stop and tell Rod" (v1's behaviour). It changes only once the committed contract file and a test against the deployed gateway show exit 0.
- **ZEO-RT's answers of 2026-10-02 06:05Z** (#728 5946483826) supersede §4–§6's ASSUMED items:
  - `session start` returns `{seat, generation, token, expires_at}`;
  - `ack`, `answer` and `end` print nothing on success;
  - a refusal exits 3, with the code on stderr's first line, and never 255;
  - `ack` is idempotent per message id;
  - `answer` is idempotent per operation id, and different bytes are `message.operation_conflict`;
  - the flags are as in §2.
