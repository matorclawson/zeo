# ZEOconnect Broker contract, version 1

**Version:** `1.2.2`. **Status:** FROZEN on 2026-10-10. Build against it.
`1.0.0` (FROZEN 2026-10-08), `1.1.0` (pinned at `40fd33ff`), `1.2.0` (pinned
at `31da8bda`) and `1.2.1` (pinned at `707bb91b`) remain valid. `1.2.2` adds a
stable code to one §9 refusal, for clients that declare `expected-binding`
only, and names one precedence rule (§6a.2.6).
**Path:** from 1.2.1 this file is `contract/broker-contract-v1.md`. Earlier pins
name `docs/contract/broker-contract-v1.md`, its path at their commits (the
operator's ruling, 2026-10-09).
**Owner:** the zeoconnect seat, the single authoritative contract under
zeocore's Z5 ruling on org #787.

- **Freeze record:** v1 freezes on RT's confirmation alone (the #722 adviser,
  note 9 Q1).
  - RT confirmed §8.1 and §8.2 against draft 7 (#682 6064858954).
  - RT then compared §8 of draft 8 (`1901f8dc`, sha256 `43eb551d…`) against
    draft 7 byte for byte, found it identical, and applied that confirmation to
    draft 8 (#682 6065326749).
  - The zeocore seat acknowledged draft 8 (#787 6064865069), and ZEOAPP read it
    (#722 6065088617).
  - `1.0.0` is draft 8 with this header and adviser note 10's two transport
    rulings (#722 6070001997): §3 requires the protocol header and states which
    responses carry it (Q1, Q2), the §9 table's 426 row and §10 follow. **§8 is
    draft 8's text, byte for byte**, so RT's confirmation stands unchanged.
- **`1.1.0`** (adviser note 11 Q2, #722 6073620384). Additive only:
  - §6: an exact replay is served from the stored record before the §9
    pre-check, under a stop too, and is marked `receipt.replayed: true`;
  - §6: a stored effect that never reached a terminal state is `ambiguous`;
  - §9: the 503 rows name every 503 body the Broker produces, and say none of
    them is a stop.

  - §9: the stop's `control` and `scope` value sets, `STOPPED` keeping its
    message, and that `controls_unavailable` is always recorded before any
    provider effect (the zeocore seat's three questions, #722 6074217573).

  The zeocore seat acknowledged the additive text of #40 (#722 6074132992;
  merge `7a62288a`, sha256 `a596761e…`). This header and the §9 clarifications
  change the hash, so the zeocore seat re-acknowledges this version. The pin is
  announced only from the merge commit, as a (commit, sha256) pair that
  `scripts/check_pin.py` recomputes (note 11 Q3).
- **`1.2.0`**: the expected-binding fence (§6a), requested by RT. Additive, and
  only for clients that declare `ZEOconnect-Capabilities: expected-binding`.
  - §3 states the `ZEOconnect-Capabilities` grammar.
  - §5 carries `connection_revision` under the capability.
  - §6a is new.
  - §9 adds the binding rows and precedence.
  - §10 corrects the unknown-field rule for older zeocore clients (wording
    tightened at zeocore's request, `ans_ed37364854e65be2`).

  The proposal went through six drafts over mailbox review. Each reviewer
  answered "no objection" to the exact draft 6, `9aea2067`, sha256
  `07bae76eace0426a51a19fe437b989bc629cef0c6ceefd0b2c0659e5e5790b05`:
  - RT: `ans_20853471ad1b36e0`;
  - zeonewsroom: `ans_9e32645466cc3943`;
  - the zeocore seat: `ans_8186a1f7d257c887`.

  The pin is announced only from this text's merge commit.
- **`1.2.1`**: what building and reviewing 1.2.0 established (zeoconnect #59,
  #63, #64). The proposal is the org record
  `projects/zeoconnect/design/contract-proposals/1.2.1-editorial-and-markers-draft-3.md`
  (zeoconnect `3cc20568`, sha256 `00458cfc…`).
  - **Editorial, no behaviour change:**
    - §6a.5: the two digests;
    - §6a.5: the 1.1 shapes of a changed request;
    - §9: every orchestrated stop carries its marker. This is a conformance fix
      that also reaches undeclared clients: zeocore 0.12 and 0.13 now receive
      `normalized_error` on effect `failed_safe`, which they accept, never with
      `provider_detail` (the zeocore seat, `ans_7c581aaedd8f08fb`);
    - §3: capability tokens are exact;
    - §6a.3: Revolut's first activation, and stale writes;
    - §6a.4: reconciliation;
    - §9: the `kernel connection binding changed` row.
  - **Behaviour, for declared clients only:**
    - §6a.5: the `request_changed_under_key` marker;
    - §6a.2.2: the 1-500 bound on `expect.external_identity`.
  - §6a and the §3 capability parsing are now [BUILT] (#59).

  Each reviewer answered "no objection" to draft 3:
  - RT: `ans_75962a74bf75b40f`, after clearing #59's repair and #64;
  - the zeocore seat: `ans_070a89252ff5c2a5`;
  - zeonewsroom: `ans_c0b0372a67dceaf6`.

  The pin is announced only from this text's merge commit.
- **`1.2.2`**: a stable code for §9's re-enrolment refusal, asked by the
  zeocore seat (`msg-zeocore-20261010T043748Z-988027`). The proposal is the org
  record
  `projects/zeoconnect/design/contract-proposals/1.2.2-connection-binding-changed-code-draft-3.md`
  (org `7747e01c`, sha256 `d36865c6…`).
  - **Behaviour, for declared clients only:** §9's `kernel connection binding
    changed` 400 also carries `"code": "connection_binding_changed"`. The detail
    string is unchanged for every client.
  - **Precedence, for every client:** a used key with a changed request gets the
    §6a.5 answer before the re-enrolment 400 (§6a.2.6). 1.2.1 already did this
    for fenced requests; unfenced ones now do too.
  - Built in the same change.

  Each reviewer answered "no objection" to draft 3:
  - the zeocore seat: `ans_4203368e385cf617`;
  - zeonewsroom: `ans_fd3258559c78fff5`;
  - RT: `ans_704f702dffdc2480`.

  The pin is announced only from this text's merge commit.
- **Changes from here:** only under the compatibility rules at the end of this
  document. A change is posted on org #722 and org #787 and acknowledged on both.
  [PROPOSED] text below is v1's agreed design, not yet built. [OPEN] text waits
  on a ruling, which is made under those same rules.
- **Who conforms:**
  - zeocore's `ZEOconnectHTTPTransport` (the hosted binding);
  - RT's existing-issuer callback (§8);
  - ZEOAPP's HTTPS mode, once composed.

The text is marked in three ways:
- **[BUILT]** describes zeoconnect `main` as it is.
- **[PROPOSED]** is design that is not yet implemented.
- **[OPEN]** waits on a ruling.

## 1. Roles and custody

- **WEB** (`RuntimeProfile.WEB`) serves people in a browser: sign-in, account,
  setup pages, later the control panel and the enrollment callbacks. It never holds
  a provider credential or the Broker's database identity.
- **BROKER** (`RuntimeProfile.BROKER`) serves paired devices and holds custody.
  - Provider credentials are AES-256-GCM envelopes whose key is wrapped
    separately.
  - A credential leaves custody only inside one provider call, and **never** in a
    response.
- **zeocore's hosted binding** is a device client of the BROKER. It never stores a
  hosted credential (Z5). An unavailable or unauthorised hosted origin **fails
  explicitly and never falls back to local credentials**.

## 2. Origins and environment selection

| Environment | Surface | Origin | Status |
|---|---|---|---|
| production | WEB | `https://connect.zeo.ac` | ruled on #763; DNS exists |
| production | BROKER | `https://broker.connect.zeo.ac` | **tailnet-only**, cleared by the #722 adviser (note 8 §1) |
| development | either | `http://127.0.0.1:<port>`, `http://localhost:<port>`, `http://[::1]:<port>` | explicit opt-in only |

- **The client accepts exactly these production origins.** It validates the
  origin before any request: an origin with credentials, a path, a query or a
  fragment is refused. A development origin needs an explicit opt-in flag, and is
  never chosen automatically.
- zeocore 0.12.0 pins `https://connect.zeroemployee.org`, which nothing serves. That
  pin is retired by the zeocore release that conforms to this contract.
- **A device that is not on the operator's tailnet** cannot reach a
  tailnet-only Broker. The client must say so plainly, never retry indefinitely, and
  never substitute a local profile. This contract owns the behaviour; zeocore owns
  the wording, acknowledged on #787:

  > ZEOconnect Broker `<origin>` cannot be reached from this device. This hosted
  > profile is available only on its organisation's private network. zeocore will
  > not use local credentials in its place. To use your own Revolut account
  > directly, select the local profile explicitly.

### 2a. Reachability and trust (adviser note 8 §1, C8–C11)

- **C8, bound and proven.** The Broker listens only on the tailnet interface or
  loopback, never `0.0.0.0`. The host firewall stays default-deny on its port. The
  deployment's acceptance evidence is a connection attempt from **off** the tailnet
  that fails. A firewall rule read back to itself does not count.
- **C9, ACL by tag, default-deny.** The host is tagged `tag:zeoconnect-broker`. Only
  the tagged devices that need the device API, the paste route or RT introspection
  may reach its port. Being on the tailnet grants nothing by itself.
- **C10, node-key expiry decided in the deploy template.** Either expiry is disabled
  for the Broker node, or renewal runs in the same automation as reboots, so an
  expiry can't silently take the Broker offline.
- **C11, a trust dependency, stated.** Control of the tailnet (the Tailscale account
  and its ACLs) carries network **reach** to the Broker. It carries **no authority**:
  every route still requires P2 identity or a device grant. Compromise of the tailnet
  administrative account moves an attacker from "cannot reach the Broker" to "can
  reach it and must then defeat P2".
- **The scope this implies.** Every client is on the tailnet: the zeocore device,
  the browser posting a pasted secret, and RT. For the alpha that is the operator's
  estate, by construction. **Admitting a member who is not on the tailnet requires
  exposing a narrow Broker route, which is a design decision still to be made.**
  Admission is a database control seeded OFF, and turning it on for such a member is
  the point at which that exposure must be designed. A second host is the other
  precondition.

## 3. Transport rules [BUILT]

- **Protocol version.**
  - Every request to `/v1/*` **must** carry `ZEOconnect-Protocol-Version: 1`,
    exactly once. There is no headerless compatibility path (adviser note 10 Q1).
  - A request without the header, with it twice, or with any other value is
    refused with **426** before parsing:
    `{"code": "protocol_incompatible", "reason": "header_missing" |
    "header_duplicated" | "version_unsupported", "required":
    "ZEOconnect-Protocol-Version: 1"}`.
  - **Which responses carry the header:** every response the Broker produces,
    success or error, carries `ZEOconnect-Protocol-Version: 1`. A response that
    lacks it was not produced by the Broker: it came from the edge or the network
    (a TLS failure, a bad host, a proxy error). A client treats it as a transport
    failure: never a protocol mismatch and never a stop. The contract does not
    require a client to retry it.
  - A client must refuse a response that carries the header with a value other
    than `1`; that is a mismatch.
- **No redirects.** A client refuses any redirect.
- **Cache-Control:** every `/v1/*` response is `no-store`.
- **Request bodies:** at most **64 KiB**, refused before parsing. The single
  exception is the relay chunk (§7), at most **4 MiB**.
- **Responses:**
  - JSON responses are at most **1 MiB** (client limit);
  - artifacts are at most **10 MiB** (server and client);
  - zeocore's transport sends request bodies of at most 64 KiB.
- **TLS** is required for every production origin.
- **Capabilities [BUILT, 1.2.0].** A client may declare optional behaviours
  with `ZEOconnect-Capabilities`. Its value is a comma-separated list of tokens:
  - order does not matter, and whitespace around commas is ignored;
  - an unknown token is ignored;
  - a repeated header is read as one list.

  The known tokens are `stopped-code` (§9) and `expected-binding` (§6a). A
  client may declare a capability statically, on every request, only if it
  fully implements it.

  **Tokens are exact and case-sensitive (1.2.1).** A body carrying `expect`
  without a recognised `expected-binding` token is refused with 422. Unknown
  tokens with no `expect` invoke as unfenced 1.1, which is not a fenced refusal.

## 4. Device authorization [BUILT]

Pairing is OAuth device-style.

| Token | Lifetime | Storage |
|---|---|---|
| Pairing | 10 minutes | hashed |
| Access token | 15 minutes | opaque, SHA-256 hashed at rest |
| Refresh token | 30 days | opaque, SHA-256 hashed at rest |

Both access and refresh tokens **rotate on refresh**. A grant binds `device_id`,
`organization_id`, `account_id` and `device_name`, and carries a revocation time.

| Method and path | Body | Success | Notes |
|---|---|---|---|
| `POST /v1/device/authorizations` | `{"device_name": str(1..200)}` | 200 `{pairing_id, device_code, user_code, verification_url, expires_at, interval_seconds}` | |
| `POST /v1/device/token` | `{"device_code": str}` | 200 `{device_id, access_token, refresh_token, access_expires_at, refresh_expires_at}` | **428** `{"code": "authorization_pending"}` until a person approves |
| `POST /v1/device/token/refresh` | `{"refresh_token": str}` | 200, same shape as above | the old pair is invalid once rotated |
| `POST /v1/device/revoke` | — (Bearer) | 204 | |

- **`interval_seconds` is an integer from 1 to 60**, and the client polls exactly
  that often. zeocore refuses a value outside that range, so the Broker must never
  send one. The Broker returns 5 today and bounds itself to 1–30.
- Every other route takes `Authorization: Bearer <access_token>`.
- The tenant and account always come from the grant, **never from a request
  body**.
- **[BUILT]** A person approves a pairing in WEB (signed in, a member of the
  organisation) at `/device` (zeoconnect #53, W1 S1). The account comes from
  that person's membership.

## 5. Connections and availability [BUILT]

- **`GET /v1/connections`** returns 200, a list of
  `{connection_id, provider, external_identity, status, operations[], resources[]}`.
  It never carries a tenant, a connector revision or a secret locator.
  - **[BUILT, 1.2.0]** With `ZEOconnect-Capabilities: expected-binding`,
    each entry adds `connection_revision` (§6a). Without the capability, the
    response is byte-for-byte as in 1.1.
- **`POST /v1/connections/{connection_id}/availability`**:
  - body `{requirement: ServiceRequirement, profile: "hosted"|"governed", resource_id?}`;
  - returns 200 with zeocore's `AvailabilitySnapshot`;
  - a connection outside the grant's account returns 404.
- Availability *reports* the operational controls; it never enforces them.

## 6. Operations [BUILT]

**`POST /v1/operations/{operation_id}:invoke`**
- Body: zeocore's `HostedOperationRequest`,
  `{connection_id, connector_revision?, operation_id, arguments{}, idempotency_key}`.
  The path's `operation_id` must equal the body's, or the request is refused with
  400.
- Response: 200 with zeocore's `HostedOperationResponse`,
  `{status, execution_id, result?, artifact?, approval_url?, normalized_error?, receipt?}`.
  `status` is one of `confirmed`, `refused`, `failed_safe`, `ambiguous` or
  `approval_required`.
- **Effects need exact browser approval.** The first invocation returns
  `approval_required` with an `approval_url`. A person approves the exact preview in
  WEB, and a repeat invocation with the **same** `idempotency_key` confirms.
- **Exact replays [BUILT, 1.1.0].** A repeat of a recorded invocation (the same
  connection, revision, operation and `idempotency_key`, with arguments whose
  canonical digest is equal) is a **read of the stored outcome**, not an act.
  - It is served **before** the §9 pre-check, so it is answered under a stop
    too: an operator or a client can still learn that an act completed, or that
    it is `ambiguous`. Stopping acts never stops knowing.
  - It makes no provider call and changes no state.
  - The response is the stored one with **`receipt.replayed: true`**, so it is
    never read as a fresh success. Clients that do not know the field ignore it
    (§10); zeocore 0.12 does.
  - A stored effect that never reached a terminal state is `ambiguous`, never
    `failed_safe`: an unfinished record cannot establish that nothing happened.
  - Anything that is not an exact replay (a new key, or changed arguments under
    a used key) meets the pre-check first.

**`GET /v1/artifacts/{artifact_id}`:** the bytes, at most 10 MiB, as an attachment.
Returns 404 unless the artifact's connection is the grant's account and is active.

**Curated operations:**
- **Built:** Google Docs read and Drive download, Gmail reads, Kit/HubSpot draft
  creation and observation, Bluesky post, and YouTube (5 reads and 5 approved
  effects).
- **[BUILT] Revolut Business, read-only, never a payment** (zeoconnect #42, behind its own controls). Models come from
  `zeo_core.integrations.revolut` at 0.12.0, normalization `revolut-business-read-1`:

  | Operation | Arguments | Result |
  |---|---|---|
  | `revolut.business.accounts.list` | `{}` | array of `Account` |
  | `revolut.business.transactions.read_page` | `TransactionQuery` | `TransactionPage` |

  Two wire rules bind both sides:
  - **The query's start field is `from` on the wire.** zeocore 0.12's model field is
    `from_`; zeocore adds the alias.
  - **Every monetary amount is a JSON string** holding an exact decimal (for example
    `"0.30"`), never a JSON number. A number would lose exactness through
    float parsing on the client.

## 6a. The expected-binding fence [BUILT, 1.2.0; clarified in 1.2.1]

**Status:** built (zeoconnect #59, repaired after RT's review, with #63 and #64); clarified in 1.2.1. Historical basis: the proposal's draft 6 (`9aea2067`, sha256 `07bae76e…`). It was then at `docs/contract/proposals/1.2-expected-binding.md` and is now the org record `projects/zeoconnect/design/contract-proposals/1.2-expected-binding.md`.

**What it adds:**
- A client that declares the capability `expected-binding` sees a **connection revision** on each connection.
- It may then send, with an invocation, the **external identity and connection revision it expects**.
- The Broker compares both against the connection as currently enrolled: before custody, and again immediately before each provider call. It refuses a mismatch with no further provider call and no effect.
- The expectation is part of the request's identity, so changing it needs a new idempotency key.
- The receipt reports the values the Broker verified.

This is a comparison with the **enrolled record**, not a live check of the provider account's identity. It is not P2: the Broker verifying Runtime's authority is separate, and Messenger transport identity never stands in for either.

### 6a.1 Negotiation (fails closed on both sides)

- **The client declares** `ZEOconnect-Capabilities: expected-binding` on the request. This is the mechanism §9 names for `stopped-code`. The Broker parses the header for both tokens (§3, built in #59); `stopped-code` is parsed, but the `STOPPED` code itself is still [PROPOSED] (§9).
  - **The header's grammar:** a comma-separated list of tokens. Order doesn't matter, whitespace around commas is ignored, and an unknown token is ignored. A repeated header is read as one list.
  - **Declaring it statically is fine,** and is zeocore's plan: a client that fully implements the fence may send `stopped-code, expected-binding` on every request. Then:
    - every listing carries `connection_revision`;
    - `receipt.binding` appears only when `expect` was sent (§6a.2.4).
- **Without that declaration, nothing changes:** no new response field, and an `expect` object in a request body is refused with 422, as today.
- **A 1.1 Broker** refuses an `expect` object with 422 `request is invalid`, because the body model forbids unknown fields. A fenced request therefore never runs unfenced against an old Broker.
- **A client that requires the fence** treats either of these as "not supported", and holds:
  - a connection listing without `connection_revision`, when it declared the capability;
  - a 422 on a fenced invocation.

  It never retries without `expect`.

### 6a.2 Wire

#### 6a.2.1 `GET /v1/connections`, with the capability

Each entry adds one field:

| Field | Type | Meaning |
|---|---|---|
| `connection_revision` | string matching `^[1-9][0-9]{0,18}$` (`"1"`, `"2"`, …) | the enrolment's revision; see §6a.3 |

Every other field is unchanged, and `external_identity` stays the field the expectation is compared with. Without the capability, the response is byte-for-byte 1.1.

#### 6a.2.2 `POST /v1/operations/{operation_id}:invoke`, with the capability

The body adds one optional object:

```json
{
  "connection_id": "con_…",
  "connector_revision": null,
  "operation_id": "google.gmail.messages.read_page",
  "arguments": {},
  "idempotency_key": "…",
  "expect": {
    "external_identity": "rod@aip.engineer",
    "connection_revision": "3"
  }
}
```

- When `expect` is present, both members are required and nothing else is allowed in it. `connection_revision` must match `^[1-9][0-9]{0,18}$`.
- **`external_identity` is 1 to 500 characters (1.2.1),** counted in code points. Out-of-bound values are 422. This is an explicit wire restriction; the known clients are within it.
- **`"expect": null` is refused with 422,** never read as absent, so a null can never silently mean "unfenced". An absent `expect` means unfenced. zeocore never sends a null, because it dumps the body with `exclude_none`.
- `external_identity` is compared byte for byte with the enrolled value as `/v1/connections` shows it. There is no case folding and no normalisation.
- `connection_revision` is compared as a string.

#### 6a.2.3 The answers

- **A match** behaves exactly as 1.1.
- **A mismatch** is answered **200 `failed_safe`**, with `normalized_error.code` `REQUEST_REFUSED` and the stable message **`binding_mismatch:<field>`**:
  - `<field>` is `external_identity` or `connection_revision`;
  - when both differ, it names `external_identity`.

  That is the same shape as a stop inside an orchestrated invocation (§9). zeocore already reads `failed_safe` as terminal, so no new status or error code is needed (RT confirmed this for question 1).
- **What a mismatch proves about effects, exactly:**
  - At the pre-check, or at a dispatcher check before the occurrence's first provider call, **no provider call was made**.
  - At a check that follows a read the same occurrence already made, for example YouTube's presence read before a playlist add, **no further provider call and no effect** were made. The earlier read did happen.
  - Every second check in 1.2 follows a read, never an effect. If a future path checks again after a call that could itself have been an effect, a mismatch there **keeps the outcome that call established**: `confirmed`, or `ambiguous` when it isn't known. It is never relabelled `failed_safe`.
- **A pre-check mismatch is durable.** It is recorded as the occurrence's terminal outcome, through the same idempotent path as any other outcome. The record holds:
  - the original `expect` and the request digest;
  - the actual `receipt.binding`.

  It is never an unrecorded response that a later request could recompute. The same key with the same `expect`, after a re-enrolment that would now match, gets the stored refusal back as an exact replay (§6a.5).
- **A revoked or unknown connection** is answered as in 1.1, and that takes precedence over the fence. The fence never makes a revoked connection look merely "changed".

#### 6a.2.4 The receipt, with the capability

`receipt.binding` reports what the Broker verified:

```json
"binding": {
  "connection_id": "con_…",
  "external_identity": "rod@aip.engineer",
  "connection_revision": "3",
  "connector_revision": "google-gmail-read@1"
}
```

It is present on every invocation made with `expect` that reaches the comparison, whether it matched or not. On a mismatch it reports the **actual** values, so the client learns what changed without another call.

#### 6a.2.5 When the comparison cannot be made

Not knowing the current binding is **not a mismatch**. Examples: the connection row cannot be read, or the transaction fails or times out.
- **It fails closed:** no custody is opened, and no further provider call is made.
- **It is reported as unavailable, never as a mismatch:**
  - **at the pre-check:** 503 `{"detail": "binding is unavailable"}`, carrying the protocol header. It is an outage like the other §9 503 rows, and neither a stop nor a refusal.
  - **inside the dispatcher:** `failed_safe`, with code `PROVIDER_UNAVAILABLE` and the message `binding_unavailable`, the same pattern as `controls_unavailable:<control>`. The no-effect claim is limited exactly as in §6a.2.3: before the first call, no call was made; after a read, no further call was made.
- **No values are invented:** `receipt.binding` is omitted. A timeout or a missing record is never presented as proof that the request was not accepted.
- **What is recorded:**
  - **The pre-check 503 is not recorded.** Like the pre-check's 403 stop and its 503 `controls are unavailable`, it comes before orchestration, so **this attempt** claims nothing and records nothing against the key. That differs from a pre-check *mismatch*, which is a proved fact and is recorded (§6a.2.3).
  - **The dispatcher's `binding_unavailable` is recorded,** as the occurrence's `failed_safe` outcome, as any orchestrated outcome is. The same key then returns that stored outcome as an exact replay.
- **What that does and does not establish:**
  - **Only a fully received, validated pre-check 503 `binding is unavailable`, carrying the protocol header, describes this attempt.** A generic 503, a lost response, a timeout or an absent record establishes nothing, and **never** that an effect was not accepted.
  - **This attempt not claiming the key says nothing key-wide.** An earlier or concurrent attempt under the same key may exist and may have been admitted. The atomic same-key path (the exact replay and the original operation's reconciliation) stays the only way to learn that key's outcome. A client never infers that the key was never accepted.
- **What it does not grant:**
  - **It grants no retry authority and is no automatic retry policy.** Sending the same key again is a fresh admission. It requires the caller's (and Runtime's) authority to still be valid, and the same `expect`. Whether to send it is the caller's decision under its own authority. If an earlier attempt under that key was admitted, the exact-replay rules (§6a.5) answer it.
  - **A new key after a recorded `binding_unavailable`** is a separately admitted new occurrence. It is never an automatic refresh or retry of the old one.

#### 6a.2.6 Precedence

Exactly one fact is reported, and the stronger fact wins, in this order:
1. **Unknown or revoked connection:** the 1.1 answers.
2. **An operational stop** (§9): the stop's shape, `stopped:<control>:<scope>` or 403. Likewise `controls_unavailable`, when the controls cannot be read.
3. **The binding:** `binding_unavailable` (§6a.2.5), or `binding_mismatch:<field>` (§6a.2.3).

The dispatcher follows the same order inside its transaction: it reads the controls first, then the binding, then opens the credential.

**A changed request before the re-enrolment 400 (1.2.2).** The order above is unchanged. A request may meet both the §6a.5 changed-request answer (a used key with another request) and §9's `kernel connection binding changed` (a re-enrolled connection). It gets the changed-request answer, for every client, fenced or not: a key's own answer depends only on the key's records and does not change because the connection was re-enrolled. 1.2.1 already gave fenced requests this order; an unfenced request reusing a key with changed arguments got the 400. With `expect`, a stale expectation still meets `binding_mismatch` before the 400. An exact replay is served from its stored record as before.

### 6a.3 The connection revision

- It is a per-connection counter, starting at `"1"` at enrolment.
- **The Broker increments it in the same transaction as any change to what the enrolment admits:**
  - the external subject or identity;
  - the granted scopes;
  - the exposed operations;
  - the resource grants: added, removed, or their operations changed;
  - the connector revision;
  - a re-enrolment or repair that replaces the credential, including the repair-not-duplicate path in `docs/design/multi-account.md`;
  - a return to `active` from any other status.
- **It does not change for:**
  - a token refresh;
  - a label change (W1 S3);
  - reads, effects and availability checks.
- It is never reused or decreased. A revoked connection keeps its last revision.
- It is distinct from `connector_revision`, which is the connector code's version. §5's rule that the listing never carries a connector revision stands, and `receipt.binding` reports the connector revision only to a client that declared the capability.

**Revolut's first activation (1.2.1).** Pending → active, with the admitted fields set, is a change to what the enrolment admits, so it moves the revision 1 → 2. A pending connection lists `"1"`.

**Stale writes (1.2.1).** An enrolment write is refused unless the stored `connection_revision` equals the revision the writer read (compare-and-swap), so stale data can never overwrite a newer enrolment. Status-only transitions don't move the revision; two rules order them:
- **Revocation is one-way on every write path.** A revoked connection accepts only a record that is still revoked, so no stale write can make it usable again.
- **Other status races** are decided only where the writer states the stored status it expects. The plain write states none, and its only production use writes a revocation, which the first rule makes safe.

### 6a.4 When the comparison happens

1. **At admission,** in the §9 pre-check, before orchestration.
2. **Again inside the dispatcher,** in the same transaction that opens the credential, immediately before each provider call. This is the transaction where controls are read today (§9, 1.1.0). A change between admission and dispatch is therefore still caught.

A path that makes a second provider call after a read compares again before that call, as it re-reads the control today: YouTube's playlist add, and Revolut's token refresh. §6a.2.3 states what a mismatch at that point proves: no further call and no effect, not "no call at all".

**Reconciling an ambiguous effect (1.2.1)** opens custody, so it is compared too. A mismatch or an outage there leaves the effect `ambiguous`, never `failed_safe`, and the Broker never answers in a way that invites a new key.
- The fenced reconcile paths are YouTube's status-update and playlist-add reconcilers.
- YouTube upload sessions and Bluesky return unresolved, and the newsletter drafts (Kit, HubSpot) read only the Broker's own results. These make no provider call.

### 6a.5 Identity of the request (new occurrence, never a retry)

- **`expect` is part of the request's canonical digest,** together with the arguments.
  - The same `idempotency_key` with a different `expect` is not an exact replay, so it is refused as a changed request under a used key, as changed arguments are today. This holds even when the stored outcome is a `binding_mismatch`.
  - A changed binding needs a new key: a new occurrence. It never refreshes or retries the original.
- **An exact replay** (same key, same arguments, same `expect`) is still a read of the stored outcome (1.1.0 §6). It is served before the pre-check. It opens no custody, makes no dispatch and no comparison, and does not renew authority against the current record: the stored receipt's `binding` says what was verified when the act happened. That includes a stored `binding_mismatch`: a replay returns it, even after a re-enrolment that would now match. A client that needs today's state reads `/v1/connections`.
- **Browser approval of an effect** binds the digest, `expect` included. The approval page (W1 S2) shows the expected identity, so the person approves this binding and no other.
- **Two digests, one identity (1.2.1).** The kernel's request digest covers the arguments only, because the dispatchers parse exactly those bytes. The full identity (arguments, `expect`, and the mode, fenced or unfenced) is bound atomically with the kernel claim: one key has one immutable mode and identity, and a claim of another mode or identity is refused before anything is dispatched. An exact replay requires both digests to match.
- **A changed request, as answered (1.2.1).** It is never recorded under the key; the key's original outcome stands.

  | Case | Undeclared client (the 1.1 bytes) | Client declaring `expected-binding` |
  |---|---|---|
  | A read changed under a used key | 200 `failed_safe`, `execution_id: "observation-refused"`, no `normalized_error` | the same, with `normalized_error` {`REQUEST_REFUSED`, `request_changed_under_key`} |
  | An effect changed under a used key | 400 `{"detail": "idempotency key conflicts with prior request"}` | 400 `{"detail": "idempotency key conflicts with prior request", "code": "request_changed_under_key"}` |
  | An effect changed under a key that already holds an approval | 400 `{"detail": "approval is unavailable"}` | the marked conflict above |

  A `binding_mismatch` is different: it is a recorded, proved fact (§6a.2.3).

### 6a.6 Fixtures the implementation must carry

Each is a test that runs offline against a mock provider, and each asserts the provider calls that were made.
1. **Match:** the call proceeds, and `receipt.binding` holds the verified values.
2. **Mismatch at the pre-check:** `failed_safe` `binding_mismatch:<field>`, no provider call, and the outcome recorded with the original `expect`, the digest and the actual binding.
3. **A read succeeds, then the binding changes before the effect** (the playlist add): exactly one provider call (the read), `binding_mismatch`, and no effect.
4. **Stable replay after a re-enrolment:** a mismatch is stored, the connection is then re-enrolled so it would now match, and the same key with the same `expect` returns the stored refusal with `receipt.replayed: true` and no custody.
5. **Same key, different `expect`:** refused as a changed request under a used key, with no provider call.
6. **The binding cannot be read,** at the pre-check and inside the dispatcher: 503 `binding is unavailable`, or `failed_safe` `binding_unavailable`, with no `receipt.binding` and no further call.
   - After the pre-check 503, the same key and `expect` succeed once the binding is readable, so nothing was recorded.
   - After the dispatcher's `binding_unavailable`, the same key returns the stored `failed_safe` with `receipt.replayed: true`.
7. **Revoked and unknown connections** keep their 1.1 answers when `expect` is present.
8. **Negotiation:**
   - `expect` without the capability: 422;
   - `"expect": null`: 422, with or without the capability;
   - the capability header in any token order, with spaces, with an unknown token, or repeated, is parsed the same;
   - the listing without the capability is byte-identical to 1.1;
   - a 1.1-style Broker answers `expect` with 422, and the client raises "fence unsupported" without resending.
9. **Precedence:** with a revoked connection, a stop and a mismatch all present at once, the revoked answer is reported. With a stop and a mismatch, the stop is reported.
10. **Same key, earlier or in flight:** a first attempt is admitted and its response is lost (or it is still in flight), then a second attempt with the same key and the same `expect` meets a pre-check 503 `binding is unavailable`. The 503 neither records nor erases anything for that key. Once the binding is readable, the same key returns the first attempt's stored outcome as an exact replay. While that attempt has not finished, the replay is `ambiguous` (1.1.0 §6). It is never a second dispatch.

## 7. YouTube relay [BUILT, off by default]

- **`POST /v1/youtube/uploads:relay`**, with headers `X-Zeo-Connection`,
  `X-Zeo-Upload-Link`, `X-Zeo-Relay-Seal`, `X-Zeo-Content-Range` and optionally
  `X-Zeo-Content-Type`.
- The body is one chunk of at most **4 MiB**.
- It answers **404** unless the deployment has turned the relay on, which is a
  reviewed configuration change.
- The bound stays 4 MiB in v1. It no longer comes from Vercel's limit, and may rise
  in a later minor version.

## 8. Runtime verification for RT [PROPOSED; review conditions from #722 note 7 §7]

`POST /v1/runtime/introspect`, on the BROKER.

**Caller proof:**
- RT authenticates as a registered confidential client with **its own asymmetric
  key** (Ed25519, or ES256 if RT prefers), using a signed client assertion
  (RFC 7523 `private_key_jwt`).
- The assertion carries `iss` = `sub` = RT's client id, `aud` = this endpoint's URL,
  `iat`, an `exp` of at most 60 s, and a single-use `jti`.
- RT holds the private key; the Broker holds RT's public keys by `kid`.
- Rotation has an overlap window. An unknown `kid` is refused and never fetched.

**Request:** the device access token App presented to RT, sent with the caller
proof in one form-encoded body (§8.1).

### 8.1 Wire bytes (draft 6, for RT's confirmation)

The endpoint follows RFC 7662 (token introspection) with RFC 7523 client
authentication. It is the one `/v1/*` endpoint whose request is not JSON.

```http
POST /v1/runtime/introspect HTTP/1.1
Host: broker.connect.zeo.ac
Content-Type: application/x-www-form-urlencoded
ZEOconnect-Protocol-Version: 1

token=<access token>&client_id=<RT client id>&client_assertion_type=urn%3Aietf%3Aparams%3Aoauth%3Aclient-assertion-type%3Ajwt-bearer&client_assertion=<compact JWS>
```

- **Body fields,** exactly these four, each exactly once:
  - `token`: the device access token;
  - `client_id`: RT's registered client id, equal to the assertion's `iss` and `sub`;
  - `client_assertion_type`: exactly
    `urn:ietf:params:oauth:client-assertion-type:jwt-bearer`;
  - `client_assertion`: the compact JWS described under **Caller proof**, its
    header carrying `alg` (`EdDSA` or `ES256`) and `kid`.
- **No header carries proof.** There is no `Authorization` header on this endpoint,
  and one that is present is refused as an invalid client.
- **§3 applies** (protocol header, 64 KiB, no redirects, `Cache-Control: no-store`).
  The response is `application/json`.

**Order of checks, and what each failure returns:**

| Step | Failure | Status | Body |
|---|---|---|---|
| 1. §3 transport (protocol header, size) | as §3 | 426 / 413 | as §3 |
| 2. Content type, field set, duplicates, `client_assertion_type` | malformed request | **400** | `{"error": "invalid_request"}` |
| 3. Caller proof: known `client_id`, known `kid`, signature, `iss` = `sub` = `client_id`, `aud`, `iat`/`exp` (≤ 60 s), unused `jti`, no `Authorization` header | invalid runtime proof | **401** | `{"error": "invalid_client"}` |
| 4. Rate limit for that authenticated client (§8.2) | over the limit | **429** | `{"error": "rate_limited"}`, with `Retry-After: 30` |
| 5. Token and binding lookup | (none: every outcome is an answer) | **200** | the active answer, or exactly `{"active": false}` |

- **Steps 2–4 perform no token or binding lookup.** A 400, 401 or 429 never depends
  on the token's value, so it reveals nothing about tokens, devices or tenants.
- **Step 2 never reads the token,** and step 3 rejects before step 5 runs. The
  `jti` is spent only by a proof that passes step 3.
- **An authenticated caller with an inactive grant gets exactly 200
  `{"active": false}`,** for every reason listed under **Negative answer**.
- RT treats 400, 401 and 429 as "not verified": it never admits on them, and never
  extends an earlier active answer because of them (see **Freshness**).

### 8.2 Throttling, and what RT must do with it (draft 7; adviser note 9 Q2)

A throttled call gets **429, never `{"active": false}`.** "Inactive" is an
authoritative statement that a grant is revoked or invalid. A rate limit is the
absence of an answer, and must never be reported as a revocation.

**The Broker:**
- **Counts per authenticated client,** keyed on the `client_id` its proof
  established. The count never depends on the token, so throttling cannot show
  which tokens exist.
- **Sends a fixed `Retry-After: 30`.** It is never computed from how many tokens,
  how many distinct tokens or how much work a caller has sent.
- **Refuses before any lookup.** Step 4 runs after the proof (step 3) and before
  any token or binding lookup (step 5), with the same discipline as the 401.

**RT, as required consumer behaviour (part of the contract):**
- A 429 is **not verified**. RT never admits on it, and never acts on it as a
  revocation: it does not tear down a binding, mark a device revoked or notify
  anyone because of a 429.
- RT waits at least `Retry-After` before calling again for that client.
- **Under sustained 429, RT refuses.** Every admission that needs a verification
  it cannot get is refused for as long as the 429s last. RT never falls back to an
  earlier active answer, at any duration.
- The same applies to 400, 401, a timeout, a 5xx or an unreachable Broker: none of
  them is a revocation, and none of them is an active answer.

**Response, when active:**

```json
{
  "active": true,
  "device_id": "dev_…",
  "organization_id": "…",
  "account_id": "…",
  "access_expires_at": "…",
  "binding": {
    "rt_device_id": "…",
    "rt_operator_id": "…",
    "revision": 3,
    "approved_at": "…",
    "approved_by_account_id": "…"
  }
}
```

- The `binding` is the **owner-approved** device↔RT record (WEB control panel,
  audited, revocable).
- With no current binding, the answer is not active. Sign-in, pairing or network
  reachability never creates a binding.

**Negative answer:** always exactly `{"active": false}`, with the same status and
shape whatever the reason:
- unknown, expired, rotated or revoked token;
- revoked device;
- missing or revoked binding;
- **quarantine** (draft 2 §8.2);
- an **emergency stop** of dispatch.

So the endpoint cannot be used to learn which tokens, devices or tenants exist. It
is rate-limited per RT client.

**Scope of the lookup.** The binding is looked up for the **authenticated,
registered RT client** that sent the assertion, together with the grant's device,
account and organisation. It never returns a binding that belongs to another
runtime, even one with coincidentally equal local identifiers.

**`binding.revision`** is RT's **enrolled-device revision**, as recorded when the
owner approved the binding. It is never inferred from pairing or token rotation. RT
checks the returned device, Operator, organisation and revision against its own
enrolled store, and refuses anything missing, revoked, expired or mismatched.

**Freshness.**
- Every answer is read per call.
- 60 s is only an **outer ceiling**. Reuse is also bounded by the shortest
  applicable revocation or control deadline.
- **Where no such deadline is explicitly established, an active answer is not
  reused at all.**
- A verification failure, timeout or unavailable reply never extends an earlier
  active answer.

The interval between RT's verification and its own admission is not atomic
across two services. RT states that interval for what it is, and it never permits
acting on after a stop.

**Never returned:** a token, a credential or a scope. **Scopes and capabilities are
RT's**, decided by RT's own transaction.

## 9. Errors [BUILT unless marked]

| Status | Body | Meaning | Client retries? |
|---|---|---|---|
| 400 | `{"detail": …}` | request refused by the broker (binding mismatch, unavailable operation) | no |
| 401 | `{"detail": "device authorization is unavailable"}` | missing, expired or revoked bearer | **requirement [PROPOSED for zeocore]:** refresh once, else re-pair. zeocore 0.12 refreshes by clock and does not react to a 401 |
| 403 | `{"code": "stopped", "control", "scope"}` | **operational stop** (admission, dispatch or refresh) | **no**; a deliberate stop, not an outage. **[PROPOSED for zeocore]:** surface `control` and `scope`; 0.12 reports every status ≥ 400 as a generic refusal |
| 403 | `{"detail": "relay is unavailable"}` | relay refused | no |
| 404 | `{"detail": …}` | connection, artifact or relay unavailable to this grant | no |
| 422 | `{"detail": "request is invalid"}` | body failed validation | no |
| 426 | `{"code": "protocol_incompatible", "reason", "required"}` | missing, duplicated or wrong protocol version (§3) | no; upgrade. **[PROPOSED for zeocore]:** say "upgrade"; 0.12 reports it as a generic refusal |
| 428 | `{"code": "authorization_pending"}` | pairing not yet approved | poll at `interval_seconds` |
| 503 | `{"detail": "provider is unavailable"}` | custody or provider unavailable | no automatic retry by status (see below) |
| 503 | `{"detail": "controls are unavailable"}` | the §9 pre-check could not read the controls, so **no stop is established** | as above |
| 503 | `{"detail": "runtime identity refused"}` | production only: the database does not confirm the Broker's restricted identity | as above |
| 400 | `{"detail": "kernel connection binding changed"}`; **1.2.2:** a client declaring `expected-binding` gets `{"detail": "kernel connection binding changed", "code": "connection_binding_changed"}` | **1.2.1.** A fresh invocation on a `connection_id` whose subject, scopes, resource ids or credential changed through re-enrolment after the kernel first saw it. It is headered, comes before custody or any provider call, and is not recorded. The detail string is part of the contract, byte for byte in both bodies: a client that matches it, or ignores the body as zeocore up to 0.13 does, behaves exactly as under 1.2.1. Declared means the header alone; `expect` plays no part. With `expect`, a stale expectation meets `binding_mismatch` first, and a used key's changed request gets the §6a.5 answer first (§6a.2.6). Never an answer to reconciling an ambiguous effect or to observing a used key | no; the connection needs W1's repair path |
| 503 | `{"detail": "binding is unavailable"}` | **[BUILT, 1.2.0]**, only with `expected-binding` and `expect`: the pre-check could not read the binding, so nothing is recorded for this attempt (§6a.2.5) | as above; not a grant to retry |

- **Every 503 above carries the protocol header (1.1.0) and means an outage.**
  None of them is a stop, and none proves that an effect was never accepted
  (zeocore's E7 ruling, #787 6073312875). Inside an act, a control that cannot
  be read is recorded as `failed_safe` with code `PROVIDER_UNAVAILABLE` and the
  message `controls_unavailable:<control>`, apart from a stop's
  `stopped:<control>:<scope>`.

- **A stop is never a 5xx, on any endpoint** (draft 8, at the zeocore seat's
  request). An operational stop is answered as one of two shapes, and never
  anything else:
  - **403 `{"code": "stopped", "control", "scope"}`** for a direct act: the relay,
    and any endpoint that refuses before orchestration;
  - **200 `failed_safe`** with `stopped:<control>:<scope>` for an orchestrated
    invocation (below).

  The reason is that 502, 503 and 504 mean "transient" to zeocore. Its resumable
  YouTube transfer backs off and retries a relay 5xx up to 20 times, and a 403
  ends it after one request (zeoconnect #34 proves this through zeocore 0.12's
  transfer). A server that cannot tell whether a stop applies (for example, the
  controls row cannot be read) answers 503 as an outage, and does not report a
  stop it has not established.
- **Retries, as zeocore 0.12 behaves.** zeocore retries **no HTTP status**. Its only
  extra attempt is for `google.drive.file.download`, and only after a
  connection-level failure, never after a response. The relay raises on 502–504, and
  the resumable transfer above it continues from YouTube's recorded offset. A stop is
  403 because it is a deliberate refusal that a client must report as such, not a
  transient outage.
- **An orchestrated invocation stopped by a control** is answered **200** with
  `status: "failed_safe"`. Its `normalized_error` has code `REQUEST_REFUSED` and the
  stable message **`stopped:<control>:<scope>`** (zeoconnect #28). The provider is
  never reached, and an effect is never left ambiguous.
- **Every orchestrated stop carries its marker, fenced or not (1.2.1).** Before 1.2.1 the Broker omitted `normalized_error` on effect `failed_safe` responses. It now sends the recorded error to every client: `stopped:<control>:<scope>`, `controls_unavailable:<control>`, and every other recorded error. It never sends `provider_detail`, which zeocore refuses.
- **The expected-binding answers [BUILT, 1.2.0]**, only with `expect` (§6a):
  - a mismatch is 200 `failed_safe`, `REQUEST_REFUSED`, `binding_mismatch:<field>`, and is recorded;
  - inside the dispatcher, an unreadable binding is `failed_safe`, `PROVIDER_UNAVAILABLE`, `binding_unavailable`, and is recorded;
  - precedence: an unknown or revoked connection, then a stop (or `controls_unavailable`), then the binding (§6a.2.6).
- **The stop's tokens are closed sets** (1.1.0). `control` is one of
  `admission`, `dispatch` or `refresh`. `scope` is `global` or a provider:
  `google_workspace`, `bluesky`, `hubspot`, `kit`, `revolut_business` or
  `youtube`. Every value matches `^[a-z][a-z0-9_.:-]{0,63}$`, and a new value
  will too.
- **`controls_unavailable:<control>` is always recorded before any provider
  effect** (1.1.0). Every dispatcher reads the control in the same transaction
  that opens the credential, immediately before each provider call. The only
  paths that read a control a second time follow a *read*, never an effect:
  - YouTube's playlist add checks presence before it adds;
  - Revolut refreshes a token after a rejected read.

  So `failed_safe` is the honest status there: no effect was made.
- **[PROPOSED] A `STOPPED` code**, in zeocore's conforming release, replaces the
  message marker, but **only for clients that declare support for it**:
  - zeocore's `NormalizedErrorCode` is a closed enum, so 0.12 would reject a
    response carrying an unknown code as invalid;
  - the Broker therefore emits `STOPPED` only to a client that declares the
    capability on the request (`ZEOconnect-Capabilities: stopped-code`);
  - every other client keeps receiving `REQUEST_REFUSED` with `stopped:<control>:<scope>`;
  - **with `STOPPED`, the message stays `stopped:<control>:<scope>`** (1.1.0), so
    a client reads `control` and `scope` the same way from either code.
- **[BUILT]** A Broker pre-check answers **403 `stopped`** before
  orchestration (the composition root, zeoconnect #41). That closed the interim
  shape above, which remains the answer inside orchestration.

## 10. Compatibility

- **`ZEOconnect-Protocol-Version: 1`** covers this document's 1.x line.
  - A **minor** version (1.y) may only add: new optional request fields, new
    response fields that clients must ignore if unknown, new operations, new error
    codes in already-listed statuses.
  - **Unknown response fields (1.2.0).** zeocore 0.12 and 0.13 refuse them
    (`extra="forbid"`). The Broker cannot tell client releases apart, so a 1.y
    Broker sends a new response field only inside `receipt`, an open object, or
    behind a capability the client declares. zeocore 0.14.0 and later also
    ignore unknown fields, but the Broker does not rely on that. Request models
    stay `extra="forbid"`: an unknown request field is refused with 422.
  - **Exception: values of a closed client-side enum.** zeocore's
    `NormalizedErrorCode` is closed, so a new value would break existing clients.
    It is sent **only** to clients that declare the matching capability in
    `ZEOconnect-Capabilities`. Clients are not asked to accept unknown codes.
  - Anything else (a removed field, a changed meaning, a new required field, a
    tightened bound) is **2.0** with a new protocol version. It is announced on
    #722 and #787, and both versions are served for an agreed overlap.
- **Headerless requests are refused** (§3, adviser note 10 Q1). Releases of
  zeocore before 0.10.0 send no header, and they cannot reach this origin anyway.
  zeocore's floor for this contract is 0.14.0, as the zeocore seat stated.
