---
sow: zeocore
n: 35
rev: g
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-17
updated: 2026-10-17
supersedes: ZEOCORE-SOW-35 rev f (0d6b0ed2b); earlier revs e d9ccfe966, d 38b722063, c 7c6ca44dc, b 7e98caac5, a 61bdfd4e0
requested_by: "the Architect, msg-architect-20261017T020340Z-723bbc (DECISION-vps-messenger-runtime-v2-2026-10-17, sha256 79382d906c24d670749b88958311c99d6ab7aa075b4019a8cbec2d7eabeb4702, points 9 and the CLI-first standard); coordination ZEO-RT-SOW-709."
cites: "council early points zc-vps-decision-v2-early-v1 (E1 to E10); ZEOCORE-SOW-34 (zeo-cli/v1 kit: exit table, RESULT line, doctor); zeocore 0.21.0 (cli_protocol 1, ZEOCONNECT_URL, FileSecureSessionStore); council verdicts zc-zc35-7c6c-design-v1 (rev c), zc-zc35-38b7-design-v1 (rev d) and zc-zc35-d9cc-design-v1 (rev e) and zc-zc35-0d6b-design-v1 (rev f); zeo-rt's two receiving amendments (ans_8c74b5e02f56337e); the Architect's adoption of its four rulings (msg-architect-20261017T121206Z-60c0dd); zeo-rt's eight-point position (client709-revc-runtime-position-v1.md at d351bc42)"
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
restaufwand: 1   # council delta check of rev g; kit/client follows
next_three_acts: ["send rev g to the council as the delta of zc-zc35-0d6b-design-v1", "bring kit/client to rev g (GotConn definition of sent, reserved bytes, record locks, abandon audit fields, show)", "ask the Architect to name the reviewer for abandon and resolve per service"]
done_when: "the council has reviewed this design together with the messenger and runtime designs and every one of E1 to E10 that touches the client is answered here or named as another design's; no code exists until that review"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow35
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow35-client-contract
last_host: matormini
open_questions:
  - id: zeocore#35#language
    q: "Which languages must carry the client."
    status: RESOLVED   # council and zeo-rt: the Python twin is not needed now; Go kit/client is the implementation; the contract is language-neutral text plus vectors
  - id: zeocore#35#exit
    q: "Exit codes for unreachable, spooled and dispatch_unknown."
    status: RESOLVED   # Architect (msg-architect-20261017T121206Z-60c0dd) adopts the council: dispatch_unknown exit 1; spooled exit 0 with conditions; section 4
  - id: zeocore#35#caller
    q: "Caller identity and the typed authorization envelope."
    status: RESOLVED   # council ruling 4, adopted: the OWNING service defines and verifies its envelope; this contract defines only the transport slot (section 3.4)
---

# ZEOCORE-SOW-35: the shared client contract (design, rev g)

This revision is self-contained: it restates every rule, and nothing in an earlier revision applies unless it is repeated here. It answers the council's verdicts zc-zc35-7c6c-design-v1, zc-zc35-38b7-design-v1 and zc-zc35-d9cc-design-v1 and the four rulings the Architect adopted (ans_1f5d6849799fdbc2, msg-architect-20261017T121206Z-60c0dd). It is a design: no client code is frozen, and `kit/client` is a draft that follows it.

## 1. What this is

One contract that every zeo tool uses to reach a service that may run on the same host or on another. The seat runs the same command and gets the same output, `--json` and exit codes either way (DECISION v2, point 9). Where the service runs is configuration only. zeomessenger and the runtime build their clients on this, not on their own.

Not in scope: the services' own APIs, the council lane (E1), the ledger projection (E2), the journal pull (E3), act-back (E4), alerting (E8), store migration (E9), VPS secrets (E10), and the issuer key custody of any envelope. Those belong to other designs.

**What the client proves, and what it does not.** Tailnet identity and the per-host credential identify a HOST. Every seat on matormini runs as one UID, so nothing in this contract separates one seat from another, and a `0700` directory is not a boundary between same-UID seats. Anything that needs more (a ledger transition, a runtime mutation) carries the owning service's own authorization envelope (section 3.4).

## 2. Resolution and trust

### 2.1 The host file is authoritative

One JSON document, `zeo.endpoints/v1`, at a path compiled into the client per operating system and overridable by neither environment variable nor flag (tests use an injected hook only): Linux `/etc/zeo/endpoints-v1.json`; Darwin `/Library/Application Support/Zero Employee/managed-endpoints-v1.json` (not `/etc`, which is a symlink to `/private/etc` and fails the no-symlink rule below; `/private/etc/zeo/endpoints-v1.json` is acceptable only after every parent on matormini is confirmed uid 0 and not group-writable). Neither path is asserted to exist today; an operator install verb creates it, once, with no paste.

```
{"schema": "zeo.endpoints/v1",
 "ca_bundle": "<absolute path of a root-owned PEM file>" | null,
 "services": {
   "<service>": {"origin": "https://host[:port]" | null, "local": false,
                  "audience": "<service instance id>",
                  "credential_file": "<absolute path of a root-owned file>" | null,
                  "spki_sha256": "<hex>" | null,
                  "allow_env": false, "env_origins": ["https://..."], "env_local": false}}}
```

At read time, the client enforces, and a failure REFUSES (reason `host_config`); it never counts as "missing":

1. the file is a regular file, at most 64 KiB, with no symbolic link anywhere in its path;
2. the file and every parent directory are owned by uid 0 and have no group or other write bit;
3. unknown keys and duplicate keys are refused, at every level;
4. every `origin` is an origin (grammar in 2.3);
5. **each entry has exactly one of `origin` and `local`** (never both, never neither);
6. **`ca_bundle` and every `credential_file` get the same checks as the host file itself** (regular file, uid 0 for it and every parent, no group or other write, no symlink in the path, bounded size): if a seat could write either one or a parent, it could swap the trust root or the credential;
7. **an entry that carries a credential must have a `ca_bundle` or an `spki_sha256`**: a credentialed entry never falls back to the platform's system store. Where the platform's verifier reads `SSL_CERT_FILE` or `SSL_CERT_DIR` (Go's Unix verifier does, Darwin's does not), `ca_bundle` is required for every entry.

An entry that has an origin and no credential may be reached through the platform verifier on a platform that ignores `SSL_CERT_*`; that verifier reads the user's keychain trust settings, a low residual that is stated, not removed.

The per-host credential lives in the entry's root-owned `credential_file`. It proves the HOST: every seat on the host runs as one UID and can read it, by design; it is root-owned and not seat-writable so that no seat can replace it. Its content is never printed, logged or put in an error.

Only a file that is absent (`ENOENT`) means "no host configuration".

### 2.2 The environment, and the dev build

- **Production (the file exists and is valid):** the host entry decides. A variable `ZEO_<S>_ENDPOINT` is consulted ONLY IF the entry has `allow_env` true, and then its value must be an origin listed in `env_origins`, or the word `local` only if `env_local` is true. Anything else refuses (`origin`). The variable never beats the file by being set; it can only select among origins the root-owned file already lists. (A same-UID seat can plant a variable, so a variable must never choose where a credential or a write goes, or force a privileged `--local` run.)
- **A missing file is a refusal in a release build.** `ENOENT` means "no host configuration", and a host with no configuration is not a development host: nothing tells the two apart at run time, and a planted variable could otherwise send write bodies to an attacker's origin or have an attacker's answers taken as the service's. A release build therefore refuses (`not_configured`, exit 3; `doctor` reports `not_ready`, exit 7). No variable is consulted.
- **Development mode exists only in a binary built with the `zeodev` build tag.** Such a binary says so in `version` and in `doctor`, and the install verb refuses to install it. In it, with no host file, a variable is accepted (an origin or `local`), the source is `dev`, **no credential is ever attached**, and `local` selected this way never runs a privileged mutation: only the service's unprivileged local verbs.
- **What the build mode protects, and what it does not.** Nothing at run time can turn a release binary into a dev one (build tags and linker flags are fixed at build; no environment variable or `GOFLAGS` changes them), so the mode protects honest tools from a planted variable. It does not protect against a hostile seat: any same-UID seat can build and run its own dev binary, put a shadow binary earlier in `PATH`, and read the per-host credential, which the design accepts and states. `doctor` shows the binary's own path and its build mode. The host-path test hook lives in `_test.go` or behind `zeodev`, never as an exported variable that a release build could set.
- A service with no entry in a valid file is `not_configured`. There is no default and no fallback; a missing or malformed configuration never becomes `local`.

### 2.3 Origins, and where the credential goes

An origin is `https://` + a DNS name or an IP literal + an optional port, with no userinfo, no path (other than none), no query, no fragment, no space or control character, and printable ASCII only. Hosts are compared case-insensitively after parsing; nothing else is trimmed or case-folded. The per-host credential is attached **only when the resolved origin (scheme, host, port) equals the entry's pinned `origin` or one of its listed `env_origins` (the root-owned file is what pins them) and the request audience equals the entry's `audience`** (the audience comes from the verb's own contract, compiled into the tool); otherwise the call refuses (`origin`) before any byte is sent.

### 2.4 Service names

A closed grammar: `^[a-z][a-z0-9]*(-[a-z0-9]+)*$`, at most 32 characters; underscore and dot are not allowed, so `zeo_messenger` and `zeo.messenger` are invalid names, not aliases of `zeo-messenger`. The variable name is `ZEO_` + the name upper-cased with each hyphen written as an underscore + `_ENDPOINT`. Because the grammar admits neither underscore nor dot, two valid names can never give one variable name; the host file's names are checked against the grammar and an invalid one refuses the file.

## 3. Transport rules

3.1 **No automatic redirect.** A 3xx answer is not followed (a 307 or 308 would re-send the body, and Go forwards a custom credential header across domains). It is a typed response: for a write, `dispatch_unknown` (reason `redirect`).
3.2 **No proxy from the environment.** `HTTP_PROXY`, `HTTPS_PROXY`, `ALL_PROXY` and `NO_PROXY` are not read.
3.3 **Trust roots come from the root-owned `ca_bundle`, or from the platform verifier only where that ignores `SSL_CERT_FILE` and `SSL_CERT_DIR` and the entry carries no credential; never from those variables.** An optional `spki_sha256` pin is checked against the server's key; it also covers tailnet `*.ts.net` names. **A TLS verification failure (certificate, name or pin mismatch) is a refusal, not an outage:** outcome `refused`, reason `tls`, exit 3, nothing sent, never retried. A handshake that fails for I/O reasons (reset, timeout) is `unavailable`, exit 6.
3.4 **The authorization envelope** is the owning service's. The client carries one opaque slot: a schema id, an audience, at most 8 KiB, carried unchanged, never logged, never signed by the client. Council requirement on every owner's envelope (reviewed with each owner's design): it binds the audience (service plus instance), the operation id, the payload digest, an expiry and a nonce, so it cannot be replayed against another endpoint or with another payload. Runtime708 owns runtime mutations, the ledger design owns ledger transitions, the messenger owns its own.
3.5 **Every request the library emits is counted against the retry table.** HTTP/1.1 only (an empty `TLSNextProto`, ALPN `http/1.1`, HTTP/2 not attempted), keep-alive off, and the request body has no `GetBody` (net/http sets one automatically for a `bytes.Reader`, `strings.Reader` or `bytes.Buffer`; the client wraps the reader so it cannot). Either of the last two alone stops net/http replaying a write transparently; both are kept. A test counts the requests that reach the server.
3.6 **Sizes:** request body at most 1 MiB, response at most 1 MiB, an error text at most 256 bytes. A wrapped URL error or a server body is never printed.
3.7 **Timeouts and retries (the table).** Connect timeout 3 s for a read and a write, 2 s for a doctor probe. A read retries at most twice (after about 200 ms then 600 ms, each with jitter of up to half), only on a failure before any request byte was sent (not on TLS refusal, not on 401, 403 or a stop); a write and a probe are never retried inside a call. A read answered with an unmapped 4xx is `unavailable` (`server_error`); a read answered 3xx is `unavailable` (`response_invalid`). A config can lower any value and never raise it.
3.8 **One deadline per call:** the total (read 10 s, write 15 s, probe 3 s) covers name resolution, connect, TLS, every attempt, every backoff wait and the body read. Three 10 s read attempts are therefore not allowed.

## 4. Calls, outcomes, exit codes and the result document

### 4.0 What "sent" means

`sent` is **false only when the failure came before the request was handed to an established connection.** In the Go client that is: an error before `httptrace.GotConn` fires for this request (the connection is always fresh, keep-alive being off; the TLS handshake finishes before `GotConn`, and handshake bytes are not request bytes). The complete pre-send list is: a configuration or client-side refusal, a size or envelope limit, an outbox error, DNS, connect refused, unreachable or timed out, a TLS handshake I/O failure, a TLS verification refusal, and a deadline that expires before `GotConn`. **Any error at or after `GotConn`, including a write error on the request line or the headers, is `sent: true`**, and for a write it is `dispatch_unknown`. A client in another language states the same rule in its own terms and passes the same vectors. Everything below that says "nothing was sent" or "proves nothing was sent" means exactly this.

### 4.1 Mapping (closed; the zeo-cli/v1 table is not changed)

| situation | outcome | exit | reason | sent |
|---|---|---|---|---|
| 2xx, response valid | ok | 0 | | true |
| write queued durably (4.3) | spooled | 0 | | false |
| bad flags, a bad request or operation id, a 400/422 answer | invalid | 2 | usage, request, operation_id | per case |
| policy refusal: bad or missing configuration, origin, credential, TLS verification, 401, 403 stop, key conflict, not spoolable, outbox full, a drain already running, records ahead that block this write | refused | 3 | endpoint, host_config, not_configured, origin, credential, tls, auth, stopped, key_conflict, not_spoolable, outbox_full, outbox, no_outbox, busy, blocked | false, except auth and stopped (true) |
| 404 answer | not_found | 4 | not_found | true |
| deadline before any byte, or a read deadline after send | timeout | 5 | timeout | false / true |
| nothing sent: connect, DNS, a handshake I/O failure, or offline | unavailable | 6 | unavailable, offline, require_delivery | false |
| a read that got a 5xx, or an invalid, truncated, oversized or mismatched response after send | unavailable | 6 | server_error, response_invalid | true |
| **a write that may have reached the service**: lost answer, write deadline after send, 5xx or any non-typed non-2xx after send, a redirect, an invalid or truncated response | dispatch_unknown | 1 | dispatch_unknown, timeout_after_send, server_error, redirect, response_invalid | true |
| doctor found a failing prerequisite | not_ready | 7 | per check | |

Exit 1 is reserved for after-send ambiguity; every pre-send failure is 3, 5 or 6. `dispatch_unknown` is never 6 or 5, because scripts read those as "try again" and 6 claims "nothing done", which this case cannot claim. Legacy code 13 had the same meaning.

### 4.2 The result document

`zeo.client-result/v1`, one JSON object, strict: unknown fields and duplicate keys are refused wherever the client reads one. Fields: `schema`, `service`, `verb`, `outcome`, `reason` (from the closed set in 4.1, null on ok and spooled), `sent`, `transport` (`remote` | `local`), `endpoint_source` (`host` | `env` | `dev`), `operation_id`, `spool_id` (required on `spooled` and on `dispatch_unknown`), and `result` on ok (a 2xx answer must be a JSON object with a `schema` string and no duplicate key, at most 1 MiB, and the schema the caller expects if it named one): `{"schema": "<the service's own document schema id>", "value": <the service's document>}`, so the verb's own zeo-cli/v1 document is carried, not replaced. The RESULT line carries the same outcome and reason (`spooled` and `dispatch_unknown` included, a ruling for the SOW-34 outcome set recorded in the kit change that adds them), `operation_id` and `spool_id`.

No document prints a credential, a URL, a path, an input value or a server body. `doctor` prints the **origin** (scheme, host, port) and nothing after it.

### 4.3 Writes, spooling and ordering

**Two kinds of write.** The owner's versioned contract declares, per verb, whether it **de-duplicates by key with a stored result** (a `dedup` contract id) and whether it is **ordered**.

- **A dedup verb** may be spooled. **A non-dedup verb** (the runtime's start, stop, nudge, assignment, and ledger transitions) is never spooled, never drained and never resent: it cannot be made safe by a stored key.
- **An ordered verb** leaves in sequence order behind earlier records of the same service and sender. **An unordered verb** (at least `stop`; the owner declares the rest) is still written ahead, but is never held behind other records and never blocked by a hold, and the outbox keeps **reserved room** (16 records) for it, so a safety verb can always be recorded.

**Every write is stored before it is sent** (write-ahead), so an unknown outcome can always be retained. A write without an outbox is refused (`no_outbox`); a write that cannot be stored durably is refused and not sent.

**The record goes `queued` to `unknown`, durably, BEFORE any byte is emitted.** After the answer: `ok` removes the record; a refusal or a definitive answer ends it; a failure that **proves nothing was sent** ends or requeues it, by kind:
- a **dedup** verb that asked to spool goes back to `queued` and the caller gets `spooled`; one that did not ask to spool is **deleted, with an fsync of the file's directory**;
- a **non-dedup** verb is **always deleted, with an fsync of the directory** (`unavailable offline`, exit 6); it can never remain `queued`. At open, any `queued` record of a non-dedup verb that a crash left behind is set aside as `.stale`, a terminal file that is never drained and never holds the order, and `doctor` lists it;
- anything else leaves the record `unknown`.
A crash before the `unknown` sync proves no emission; a crash after it leaves the record `unknown`.

**States:** `queued`, `unknown`, `refused`, `abandoned`.
- An `unknown` record is **never resent by a drain**. For a dedup verb it is resent only by an explicit `reconcile` with the SAME key (the service's stored result makes one effect).
- For a **non-dedup** verb, an `unknown` record is resolved only by `outbox abandon <spool_id>`: a terminal state `abandoned`, set after the owner's status port or a named reviewer has checked the outcome. The record keeps the ambiguity and is never resent. Until then it blocks later ordered writes of that service and sender; an unordered verb is not blocked.
- `refused` and `abandoned` are terminal and do not block.

**Ordering.** Per service and sender, ordered records leave in sequence order. A queued or unknown ordered record ahead blocks every later ordered write, and a new ordered write is never allowed to overtake: before it is sent, the client tries to drain what is ahead; if anything non-terminal is still ahead, the new write is queued behind it (a dedup verb that asked to spool) or refused (`blocked`, exit 3). `--require-delivery` is refused (`blocked`) in the same case. **A `.bad` file holds the order** (see 4.4): later ordered writes of that sender wait for explicit resolution, never skipping the missing ordinal. `.tmp-` and `.suspect` files do not hold the order: no caller ever saw exit 0 for them.

**Who runs what.** `reconcile`, `purge`, `abandon` and `resolve` are verbs of the seat's own tool; each writes an append-only line to `audit.log` in the outbox directory: time, **actor as claimed** (not authenticated), service, the record's verb, operation id, the **evidence** (a status-port answer, or the reviewer's name) and **what was observed** (`applied`, `not_applied` or `unknown`); the abandoned or resolved record keeps the same fields. `outbox show <spool_id>` is a read verb that prints a record's state and those fields, so a seat can see that its exit-1 write ended `abandoned`, and how. `abandon` refuses a dedup record or a record that is not `unknown`. **No reviewer is named yet**: the Architect must name one per service; until then nobody may run `abandon` or `resolve`, and an unknown non-dedup record stays visibly unresolved (stated residual, section 9). Nothing in a same-UID host stops another seat from running them; this is stated, not solved. The owner names who may decide: `reconcile` is the tool's owner; `abandon` and `resolve` need the owner's status port or a named reviewer (the Architect names one per service).

- Spooling success is **durable local enqueue**: the record AND its directory are fsynced before the process exits 0. Output: `spooled`, `sent` false, `spool_id`. `--require-delivery` turns an offline write into a visible failure (`unavailable`, `require_delivery`, exit 6, nothing queued).
- A drain is started by the explicit `outbox drain` verb, and best effort after a later successful call to the same service from the same sender; that implicit drain runs after the triggering call's result is fixed, under its own write deadline, and changes neither that call's result nor its exit. Only one drain runs at a time; a second refuses (`busy`, exit 3). A drain sends only dedup records. `outbox purge` removes `refused` and `abandoned` records after review. All states count toward the bounds, except that the reserved room is for unordered verbs only.
- **Derived keys.** A reply is single-use: its operation id is derived from the id of the message it answers (`reply-<message id>`), the same every time, so spooling it twice is one record and one effect at the service.

### 4.4 The outbox (council P2-4)

- Location: a directory on the host's internal disk, absolute, clean, no symlink in the path, mode 0700, files 0600, chosen by the tool's own compiled configuration (a per-user state directory), not by an environment variable (and if a tool did take one, it would not be a boundary: the same UID owns it). One outbox per sender per host user.
- A record file: `<20-digit seq>-<operation_id>.json`, canonical JSON (RFC 8785): `schema` `zeo.outbox-record/v1`, `sender`, `incarnation`, `seq`, `service`, `verb`, `operation_id`, `payload_digest`, `request`, `created`, `state`. The `incarnation` is a random id written once when the directory is created.
- The operation id is generated (at least 128 random bits) or derived by a formula the owning service states, and is restricted to `[A-Za-z0-9_-]{1,64}`, since it is a filename; a caller-supplied `--id` outside that set is refused (`operation_id`).
- De-duplication scope at the client: `(service, sender, operation_id)`; the service de-duplicates by the same key. The `incarnation` scopes the local sequence and file validation only, never the key, so an outbox that is recreated cannot turn a derived key into a second effect. The same key with a different `payload_digest` is a conflict, refused (`key_conflict`), never silently the first payload.
- A locked allocator hands out sequence numbers; concurrent writers never share one. Writes use a temporary name, fsync the file, rename, fsync the directory (F_FULLFSYNC on Darwin in any non-Go twin). A failed fsync is **durability unknown**, not "nothing written": deleting the temporary file would not prove that no durable intent exists. The file is therefore kept aside as `.suspect` and the write refuses visibly (`outbox`). Because the write-ahead record is made before anything is sent, a `.suspect` or unfinished `.tmp-` file was never sent and its caller never saw exit 0: it is a terminal file, shown by doctor, never read, and **does not hold the order**; `resolve` may only discard it, never requeue it. **Each writer holds an advisory lock on its own record file for as long as the record is in flight**, and the open-time sweep runs under the outbox lock and moves aside only a record whose lock it can take without waiting: a second invocation of the same sender cannot sweep a live writer's queued record or `.tmp-` file into `.stale` while that writer goes on to mark it `unknown` and send it. A record file that fails to parse is moved aside as `.bad`; it may stand for an emitted write, so it is shown by doctor, never read, and **holds the order** of ordered writes until `resolve`.
- Bounds: 1000 records and 8 MiB in total per outbox. **Sixteen records and 64 KiB are reserved for unordered verbs, and the body of an unordered verb is capped at 4 KiB**, so the reserve in bytes is 16 times the cap. An ordinary write is refused (`outbox_full`) when it would eat the reserve, by count or by bytes; an unordered verb may use it. Set-aside files (`.stale`, `.suspect`, `.bad`) and `audit.log` count toward the ordinary bounds (so disk use is bounded), never the reserve; `audit.log` is rotated once at 256 KiB, the previous file being kept as `audit.log.1`. Nothing is evicted.
- `audit.log`: an append-only line per `reconcile`, `purge`, `abandon` and `resolve`.
- `doctor` shows count, bytes, oldest age, queued, unknown and refused counts, and near-full.

## 5. Requirements on the other designs

- every service that declares a dedup verb: the dedup **retention is at least the age of the oldest record the outbox may hold** (otherwise a reconcile re-applies the write); the dedup key and payload digest are checked **before the envelope's expiry** is enforced (otherwise a late reconcile is refused for a write that already took effect); and the dedup scope is **(service, sender, key)**, so two recipients of one broadcast who both send `reply-<message id>` do not collide;
- messenger: dedup by idempotency key with a stored result, declared in its versioned contract; per-sender ordering; an acknowledgement that names the key; its own authorization envelope (3.4).
- runtime: say which verbs are reads and which are writes, declare dedup for any spoolable write, and define its envelope; start, stop, nudge, assignment and transitions are non-spoolable.
- ledger: its transitions carry its own envelope; the client only transports it.

## 6. How the council's points land

| Point | Here |
|---|---|
| E1, E2, E3, E4, E8, E9, E10 | another design's; nothing in the council's write path calls this client |
| E5 | 1 and 3.4: host identity only, stated; owners' envelopes |
| E6 | 4.3 and 4.4 |
| E7 | 4.1: a read that cannot be answered refuses; there is no cache |

## 7. Vectors (each is input, then one expected result)

R: resolution. T: transport. C: call. O: outbox. X: exit and document. D: development build.

R1. File valid, entry pins `https://a.zeo.ac`, `allow_env` false, `ZEO_A_ENDPOINT=https://evil.example` set: the variable is ignored; the entry's origin is used, source `host`. R2. `allow_env` true, `env_origins` lists only `https://b.zeo.ac`, variable `https://evil.example`: refusal `origin`, nothing sent. R3. Variable `https://b.zeo.ac`: accepted, source `env`, the credential attached because the file lists that origin; the same call with an audience other than the entry's refuses `origin` before any byte. R4. Variable `local` with `env_local` false: refusal `origin`; with true: local. R6. **Release build, no file, any variable set (an origin, `local`, empty):** refusal `not_configured`, exit 3, nothing consulted, never local. R7. File owner not uid 0: `host_config`. R8. File group- or other-writable: `host_config`. R9. A parent not uid 0, or group-writable: `host_config`. R10. A symlink anywhere in the path: `host_config`. R11. The file is a directory, or a parent is a file: `host_config`. R12. File over 64 KiB: `host_config`. R13. Unknown key at any level: `host_config`. R14. Duplicate key at any level: `host_config`. R15. Malformed JSON, wrong schema, trailing data: `host_config`; a valid variable is not consulted. R16. A service name outside the grammar in the file: `host_config`. R17. Names `zeo_messenger`, `zeo.messenger`, `Zeo-messenger`, `a--b`, `-a`, `a-`, empty, 33 characters: invalid. R18. Origins `http://h`, `https://u:p@h`, `https://h/p`, `https://h/`, `https://h?q`, `https://h#f`, `https://h x`, `https://héllo`, `HTTPS://h`, `https://h:`, `https://h:0`, `https://h:65536`: malformed; `https://H.zeo.ac` equals `https://h.zeo.ac`. R19. A refusal names the variable or the key and never the value. **R20. `ca_bundle` owned by a seat, group-writable, under a seat-writable parent, a symlink, or oversize: `host_config`; the same for a `credential_file`.** **R21. A credentialed entry with neither `ca_bundle` nor `spki_sha256`: `host_config`. R22. On a platform whose verifier reads `SSL_CERT_*`, an entry with no `ca_bundle`: `host_config`.**
D1. Dev build, no file, variable `https://x.zeo.ac`: accepted, source `dev`, no credential sent. D2. Dev build, variable `local`: accepted; a privileged mutation through it is refused. D3. `version` and `doctor` of a dev build say `dev`, and `doctor` shows the binary's own path and mode; the install verb refuses a dev build. D4. A release build never accepts D1 or D2.
T0. A peer that resets the connection while the request headers are written: `sent` true, a write is `dispatch_unknown` (a non-dedup record stays `unknown`, exit 1, not deleted); a deadline that expires after `GotConn` and before any response: `dispatch_unknown` for a write. T1. 307 to another origin: not followed; a write is `dispatch_unknown` (`redirect`); the second origin receives nothing; a read answered 3xx is `unavailable` (`response_invalid`). T2. `HTTPS_PROXY`/`ALL_PROXY` set: the transport has no proxy function and no connection is made to it (checked on the transport itself, since net/http never proxies loopback). T3. `SSL_CERT_FILE` and `SSL_CERT_DIR` set to a CA that signed the server: ignored; with only the host file's bundle trusted the call succeeds, with an empty pool it is refused `tls`. T4. Pin mismatch: refused `tls`, exit 3, nothing sent, no retry. **T4b. A handshake reset by the peer: `unavailable`, exit 6, nothing sent.** T5. A POST carrying a key, the server reads the headers and drops the connection: exactly one request reaches the server, outcome `dispatch_unknown`. **T11. A server offering HTTP/2: the client negotiates HTTP/1.1.** T6. The credential is never sent to an origin that is neither the pinned `origin` nor listed in `env_origins`. T7. A request of 1 MiB + 1 is `invalid`; a response of exactly 1 MiB + 1 is `response_invalid`, of exactly 1 MiB is accepted; an envelope over 8 KiB is `invalid`; an error text over 256 bytes is cut. T8. A backoff longer than the time left is not waited; three read attempts never exceed the one deadline; jitter stays within [d, 1.5d] and varies. T9. A config cannot raise a connect or total timeout. T10. The credential, the origin, the path and a server body appear in no stdout, stderr, RESULT line or JSON of any case.
C1. Read 200: ok, exit 0, `result` carries the service's schema id and value. C2. Read, connection refused: `unavailable`, sent false, 6, no cache, two retries. C3. Read, lost answer after send: `unavailable`, sent true, not retried. C4. Read deadline before any byte: timeout, 5, sent false; after send: 5, sent true. C5. Write, nothing sent, tool does not spool: `unavailable` `offline`, 6, no record left. C6. Write, nothing sent, spoolable: `spooled`, 0, record and directory fsynced. C7. `--require-delivery`: `unavailable` `require_delivery`, 6, no record. C8. Write, lost answer: `dispatch_unknown`, 1, sent true, operation id and spool id present, record `unknown`; the same key again returns `dispatch_unknown`, exit 1, and sends nothing. C9. Write deadline after send: `dispatch_unknown` `timeout_after_send`. C10. Write answered 502 or any non-typed non-2xx: `dispatch_unknown` reason `server_error`. C11. Write with a truncated, malformed, oversized, duplicate-key or schema-mismatched answer, or one cut short by the connection: `dispatch_unknown` `response_invalid`; the same for a read gives `unavailable`. C12. 401: `refused` `auth`; 403: `refused` `stopped`; neither is retried. C13. 404: `not_found`, 4. C14. 400 or 422: `invalid`, 2. C15. DNS failure: `unavailable`, nothing sent. C17. Spool asked for a verb with no dedup contract: `not_spoolable`, 3. C18. A write without an outbox: `no_outbox`. C19. An operation id outside `[A-Za-z0-9_-]{1,64}`: `invalid` `operation_id`. **C20. A new ordered write while queued dedup records for the same service are ahead: the client drains them first; if any remain, a dedup write that asked to spool is queued behind, and any other write is refused `blocked`. C20b. The same for a non-dedup ordered write: refused `blocked`, no record. C21. The same with `--require-delivery`: refused `blocked`. C22. An unknown ordered record ahead: a later non-dedup ordered write is refused `blocked`. C22b. The same ahead, a later dedup write that asked to spool: queued behind, `spooled`, never sent first. C23. An unordered verb (stop) with an unknown record ahead, a `.bad` file, or a full ordinary outbox: still recorded (reserved room) and sent. C24. A non-dedup write whose send fails with nothing sent: its record is deleted with a directory fsync; exit 6; no record is left. C25. A leftover `queued` record of a non-dedup verb at open: set aside as `.stale`, never drained, not holding the order. C26. A non-dedup record left `unknown`: never resent by any drain or reconcile; `abandon` ends it as `abandoned`, keeping the record; it then no longer blocks later ordered writes.**
O1. Same key, same payload: one record; the second call returns the same spool id, exit 0. O2. Same key, different payload: refused `key_conflict`. O3. Concurrent writers: distinct sequence numbers, no lost record. O4. Two concurrent drains: the second is refused `busy`, exit 3. **O5. A drain or call interrupted after the service accepted and before removal: the record is `unknown`, so no drain resends it; `reconcile` resends the same key for a key-idempotent verb; the service's stored result returns; one effect.** O6. An unknown ORDERED record is never drained, blocks the same sender's later records, and is resent only by `reconcile`, with the same key, for a verb that declares dedup; a verb that does not is refused `not_spoolable` and nothing is sent; a queued record is refused by `reconcile`. O7. A refused or abandoned record is terminal, does not block later records, and `purge` removes exactly those (refused and abandoned), never a queued or unknown one. O8. A full outbox refuses an ordinary write by count or by bytes, and evicts nothing; every state counts toward the ordinary bound, and the reserve is for unordered verbs only. O8b. An ordered byte flood (eight 1 MiB records), then a stop with a body of at most 4 KiB: the stop is recorded and sent; a stop over 4 KiB is refused `invalid`. O9. A failed file or directory fsync: the write refuses visibly (`outbox`), the file is kept aside as `.suspect`, it is terminal, and the order is NOT held; `resolve` discards it and never requeues it. O10. A torn or unparsable file is moved aside as `.bad`, shown by doctor, never read, and **holds the sender's order for ordered writes**: they wait for `outbox resolve`; the missing ordinal is never skipped. O11. A path-injecting id is refused. O12. The outbox directory with a symlink in its path, mode 0755, or relative: refused. O13. A record file is mode 0600, canonical, and carries the payload digest. **O14. Crash before the `unknown` state is synced, for a dedup record: the record is `queued`, nothing was emitted, the next drain sends it (a drain sends dedup records only). O15. Crash after the `unknown` sync and before emission: the record is `unknown`, it is not drained, it needs `reconcile`. O16. Crash after emission, before the answer: `unknown`, the same. O17. A leftover `.tmp-` file at open is kept aside as terminal and does not hold the order. O18. A reply key `reply-<id>` spooled twice, with the outbox recreated between: one effect at the service. O19. The implicit drain after a successful call changes neither that call's result nor its exit. O20. `reconcile`, `purge`, `abandon` and `resolve` each append a line to `audit.log` with time, claimed actor, service, verb, operation id, evidence and observation; `outbox show` prints them. O22. Two invocations of the same sender: one opens while the other holds a queued record in flight: the record is not swept into `.stale`. O23. `abandon` of a dedup record or of a queued record is refused. O21. The dedup retention, expiry-ordering and scope requirements are checked against each service's contract by the council, not by the client.**
X1. Exit 0 for ok and spooled, told apart by the outcome. X2. Exit 2. X3. Exit 3 (each refusal reason, including `tls`, `busy`, `blocked`). X4. Exit 4. X5. Exit 5. X6. Exit 6. X7. Exit 7: `doctor` run on a release build with no host file. X8. Exit 1 only after-send ambiguity; no pre-send failure exits 1. X9. The result document refuses unknown fields, duplicate keys and a reason outside its closed set when the client reads one back. X10. `doctor` prints the origin and no path.

## 8. Proof plan

The vectors run offline against a local fake service (loopback TLS), as tests with data. Mutation gate as in SOW-34: every guard above has a mutation that a test kills. The Go `kit/client` draft is brought to this rev (a draft until the council rules); the vector count is not claimed; the Python twin is not built (agreed).

## 9. Residual

Who may run `abandon`, `resolve` and `reconcile` for each service (the Architect names a reviewer; none is named yet); The operator install verb for the host file and the choice between the two Darwin paths (after confirming parent ownership on matormini); the SOW-34 kit change that adds `spooled` and `dispatch_unknown` to the RESULT line's outcomes; each owner's envelope and dedup declaration; who runs `reconcile` and `purge` in practice.
