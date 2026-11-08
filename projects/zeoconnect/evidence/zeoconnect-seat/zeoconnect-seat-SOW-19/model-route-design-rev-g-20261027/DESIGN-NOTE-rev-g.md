# Design note rev g (model route, 2026-10-27): transient model calls, a delta over model-ops draft 14

sow: zeoconnect-seat-SOW-19

DRAFT for the Architect's ruling and the council's review. Author: a research worker for the zeoconnect-maintainer seat. Read-only work: no network, no tests, no build, no `.env`, no credential. Nothing here is approved, built or activated.

**Name collision.** `/Volumes/ZeoWork/zeoconnect/design/model-ops-20261013/DESIGN-NOTE-rev-g.md` already exists (2026-10-14, "the council's LOWs on rev f"); the series there ends at rev h. This is a different document. The Architect may want another letter (open question Q12).

**Under:** `DECISION-zeoconnect-model-route-2026-10-27.md` (called "the ruling", items 1 to 8 as numbered there). **Delta over:** `SCHEMA-draft-14.md` (binding schema), `DESIGN-NOTE-rev-a..h`, `LEDGER-part2-design-v1.md`, all in `/Volumes/ZeoWork/zeoconnect/design/model-ops-20261013/`.

**Scope.** The first slice only: the non-streaming call through the Broker (ruling order, first step: items 1 to 5). Streaming (6, 7) and the OpenAI-compatible route (8) are only given hooks (section 6).

**Labels.** CODE = read at gold main `upstream/main` = `38e3193b038a2424b22ceab67ac4649a9b367d8b`, `file:line`. DESIGN = in a design document, nothing built. PROPOSAL = mine, for a ruling. UNKNOWN = I could not verify. Paths: `D14` = SCHEMA-draft-14.md, `LP2` = LEDGER-part2-design-v1.md, `RT` = the ruling, `INT` = routing-investigation-20261027/INTERNAL.md, `M1` = `supabase/migrations/20261016040000_model_ledger.sql`, `M2` = `..._050000_model_ledger_part2.sql`, `M3` = `..._060000_model_ledger_sweep_sees_every_organisation.sql`.

## 0. Findings that matter before the detail

1. Everything about model calls is still DESIGN. `app/model_ops/__init__.py:1-6` says NOT_ACTIVATED; there is no receiver, no route, no provider adapter (CODE).
2. **Moonshot is in neither the design nor the code.** The operations are `anthropic.messages.create`, `openai.responses.create`, `google.gemini.generate` (D14 section 1, line 6), `budget.provider` is `anthropic|openai|google` (D14 line 63), and four shipped tables check `provider in ('anthropic','openai','google')` (M1:61, 71, 86, 114). Grep of the design folder and of `app`, `supabase`, `contract` at gold finds no "moonshot"/"kimi". A Moonshot call needs a new migration and a draft 15 whatever else is decided (section 4).
3. **A lost reply is unrecoverable under the ruling.** The caller that times out after dispatch has paid and cannot read the reply: replay refuses by design (RT 1). The ruling's own item 4 (client timeout) is therefore not a tuning detail: the zeocore client's 30 s whole-call timeout (zeocore `transport.py:184-186`, second-hand via INT 2.6, not re-verified) is shorter than any slow Moonshot call (section 3.1).
4. **The kernel path cannot carry an inline reply as shipped** (section 2.3). It builds even the first answer from stored state.
5. **`estimated` has no home in the shipped SQL as a column** but fits in the `receipt` jsonb (section 3.3); either way it is a draft change, because the receipt table is closed.

## 1. What changes from draft 14 under the ruling

| # | Draft 14 / design said | Ruling | Delta (PROPOSAL where marked) |
|---|---|---|---|
| 1 | The completion is an artifact, `completion.txt`, "15 minutes to fetch, swept an hour later", readable by the calling application (D14 line 65; rev-a:27; rev-c:20). The artifact store keeps raw bytes in `observation_artifacts.content`, `expires_at = now + 15 min`, swept 1 h after expiry (`app/broker/artifacts.py:63-72, 118, 164-199`), so up to about 75 min of plaintext (INT 4.3). | RT 1: no reply text stored; replay refused; "executed, result not retained". RT 1 removes the 15 to 75 minutes. | **Remove the completion artifact and its fetch/sweep for model calls.** `GET /v1/artifacts/...` is not used by this operation. The reply is `result` in the first 200 response only (section 2). Draft 14 line 31 (`confirmed` replay after the window returns `{"expired": true, content_sha256, size_bytes}`) becomes the replay answer at once, with a new word (2.2). |
| 2 | Draft 14 section 3 (line 18): a confirmed answer has exactly one of `result` / `artifact`. | RT 1 | Confirmed first answer: `result` only; `artifact` is never present for model calls. The rule keeps its shape; no change to `HostedOperationResponse`. |
| 3 | `completion {artifact_id, content_sha256, size_bytes, media_type, filename, state: available\|expired}`, R when confirmed (D14 line 60; double: `app/model_double/receipts.py:81`, `:171-173`, `:277-293`). | RT 2 | Replace by a reduced `completion` object (2.1). Draft 15 is needed; consumers bound to "model-ops draft 14 <sha256>" (D14 line 3) must rebind. |
| 4 | Late-reply evidence: JSON object, 16 KiB, two levels, never deleted (LP2 line 16; `M2:398-437`). Whether it may contain reply text was open (INT 4.3c, ASK 2). | RT 2 | Evidence holds only hashes, sizes, model, timings, the usage frame and outcome words. The database only checks size and depth (`M2:412-427`), not content, so the rule is enforced by the builder, a canary test, and optionally a key-allowlist in a new migration (section 4, item 4). |
| 5 | Reply without usage: held and alerted, never settled at zero or at the reservation (rev-e:31). | RT 3, for a cut stream: usage from the frame, else an estimate labelled "estimated" | Unchanged for a complete non-streaming reply unless the ruling extends item 3 to it (Q3). |
| 6 | Cut/partial stream: no rule (INT 5, item 11). | RT 3: existing `unknown_outcome` (D14 line 29: `ambiguous`/`RESULT_AMBIGUOUS`, ledger `held`); no automatic retry; fixed error to the caller; cancel the provider request on disconnect; a dedicated state reconsidered with streaming. | Non-streaming slice: only the parts that apply (3.1). Nothing in the schema changes for the stream rule until streaming. |
| 7 | Request: HTTP body at most 512 KiB, canonical at most 256 KiB (D14 line 11). Transport: 64 KiB (`app/api/protocol.py:13`). | RT 5 | One change across contract, middleware, Caddy, client (2.4). |
| 8 | No per-model timeouts anywhere in the design (INT 7 ASK 4). | RT 4 | Names and places for them are given in 2.5; values are for zeoconnect-ops with zeocore. |

## 2. The first non-streaming call: shape, sizes, places

### 2.1 Receipt and result shape (PROPOSAL, built from draft 14 columns A to E)

**Request:** unchanged from draft 14 section 2, except the size numbers (2.4). `request_sha256` and `request_size_bytes` stay (D14 line 12). The prompt is never stored: only the digest and byte count (D14 line 65, "There is no request artifact").

**First response, confirmed (column E), HTTP 200:**
- `status: "confirmed"`, `execution_id`.
- `result: {"text": "<final-answer text parts concatenated>"}`. UTF-8, same content rule as the old `completion.txt` (D14 line 65; rev-d L8: thought parts excluded, counted in `excluded_blocks`). `result` is a JSON object in the response model (`member.py:1651`, `dict[str, JsonValue]`, CODE). The key name `text` is my choice (the ruling is silent).
- `artifact`: absent.
- `receipt` as draft 14 column E, with `completion` replaced by:
  `completion: {"content_sha256": "sha256:<of the UTF-8 bytes of result.text>", "size_bytes": <int>, "media_type": "text/plain", "retention": "none"}`.
  Removed keys: `artifact_id`, `filename`, `state` (nothing to fetch, nothing to expire). Still R when confirmed, F otherwise (as D14 line 60). The digest lets the caller verify its own copy, as the old digest did.
- Unchanged from D14: `usage`, `usage_provider` (and `usage_provider_omitted`), `cost.*`, `stop_reason`, `stop_reason_provider`, `truncated`, `model_reported`, `model_mismatch`, `excluded_blocks`, `provider_request_id`, `budget`, `binding`, `replayed: false`.

**Stored record (the ledger row).** `model_executions.receipt` is what the receiver passes to `reserve/settle/hold/release_unbilled` (M2:135-222, 255-353; LP2 line 17: "`replayed` is never stored"). It has `completion` (hash and size) but never `result`. The reply text exists in the Broker only in process memory between the provider reply and the HTTP write (2.3).

**Replay of a settled call (PROPOSAL):** HTTP 200, `status: "confirmed"`, `result: {"retained": false, "content_sha256", "size_bytes"}` (the shape of the draft's `expired` descriptor, D14 line 31; double `engine.py:321-332`), `receipt` = the stored receipt with `replayed: true` (the replay path stamps it: `member.py:1298-1300`). No provider call, no ledger write.
**Why `confirmed` and not the `transient_results.py` answer:** the precedent returns `failed_safe` with `REQUEST_REFUSED` and message `"result not retained; issue a new read"` (`member.py:1695-1705`, `1690`). For a free read that is harmless. Here money was spent; `failed_safe` means "nothing happened" in the kernel vocabulary (`member.py:1624-1625`: only a terminal state can establish it), and a client that retries a `failed_safe` under a new key would pay twice. The ruling says the answer is "executed, result not retained", which is closer to `confirmed` + marker. This is Q2.

**Replay of other states** (unchanged from D14 and LP2): `reserved` same key and digest: `request_in_progress` refused; `held`: stored receipt, `ambiguous` / `unknown_outcome`; `released` and `refused`: stored receipt; different digest or `expect`: `idempotency_key_reused` (`M2:94-118`, `ledger_find`).

### 2.2 `transient_results.py` as the pattern, and what it does not cover
- CODE: the module is for observations (reads). `TRANSIENT_RESULT_OPERATIONS` holds one id (`transient_results.py:16-18`); `redacted()` keeps counts, cursor, byte length (`:27-37`); the store applies it at `execution_store.py:728-735`; the replay refusal is `member.py:1267-1270`.
- CODE: effects do not go through any of this. An effect's execution receipt holds ids, states, `normalized_error`, evidence digests, no response body (`receipt.py:119-151` and `orchestration.py:53-100`, via INT 2.3, zeocore 0.12.0 as installed in the checkout's `.venv`; not byte-compared to the pinned wheel: UNKNOWN). A confirmed effect's replay is `{"confirmation": "recorded"}` unless the dispatcher implements `ConfirmedEffectResultReader` (`member.py:1650-1661`).
- So "the transient_results.py pattern" is a pattern of behaviour (first caller gets the data; storage keeps count, size and digest; replay is refused), not code that can be reused by adding an id to the set. The model receiver implements the behaviour on its own ledger path. PROPOSAL: do not add model operation ids to `TRANSIENT_RESULT_OPERATIONS`; it is the observation list and `redacted()` expects a dict result with the `_KEPT` page fields.

### 2.3 Where the inline reply travels (the kernel question)
- CODE: if a model operation were run through the kernel's effect path, `execute()` returns only a state (`member.py:1560-1577`), and the response is rebuilt from storage by `_effect_response` (`member.py:1615-1661`); the dispatch result carries only a `confirmation_digest` or a `normalized_error` (INT 2.3, `orchestration.py:257-275`). There is no channel for the reply text in the first answer.
- DESIGN: the receiver is described as its own sequence with ledger lookups at steps 2 and 6, a reservation committed before the dispatch, and a dispatcher transaction at step 9 (D14 lines 14-15; LP2 section 2, 5). It does not say whether it sits inside the kernel's `execute`. UNKNOWN. The note cannot decide this; the receiver design (PR 3 onward of the earlier plan) must.
- PROPOSAL, either way: a one-shot in-memory hand-off from the dispatcher to the response builder (keyed by execution id, same process and thread, consumed on first read, cleared in `finally`), never written to any table, log or exception message. If the receiver is outside the kernel it is simply a local variable. A test must prove the buffer is empty after the response.

### 2.4 Size bounds: how the 1 MiB response cap and the request cap interact

**Facts (CODE).**
- Request: the middleware reads the whole body, refuses above `MAX_REQUEST_BYTES = 64 KiB` (4 MiB for the YouTube relay path only) with 413 `request_too_large` (`protocol.py:12-16, 79-95`). The exception is keyed on one exact path (`RELAY_PATH`, `:15, 79`); every operation shares `POST /v1/operations/{id}:invoke`, so a per-operation limit would have to read the operation id out of the path.
- Contract: request at most 64 KiB; JSON responses at most 1 MiB (client limit); artifacts at most 10 MiB; zeocore sends at most 64 KiB (`contract/broker-contract-v1.md:239-244`).
- Caddy backstop for the Broker site: `request_body { max_size 5MB }`, "above both application limits" (`deploy/hetzner/Caddyfile:38-43`). It does not constrain responses.
- Connector revisions carry `request_size_limit_bytes` and `response_size_limit_bytes` as data (`zeo_core/contracts/connections/connector.py:100-108`, via INT 2.5; existing revisions use 64 KiB, e.g. `youtube.py:988`, `newsroom_registry.py:530`, `revolut_read.py:238`).
- Design: HTTP body 512 KiB, canonical request 256 KiB (D14 line 11, the invariant "below long-context price tiers"); `model_executions.request_size_bytes` is checked `between 1 and 262144` (M1:89). The 256 KiB canonical number is therefore already in the database.
- zeocore client caps: request 64 KiB (`transport.py:540`), response 1 MiB, call timeout 30 s (second-hand from `/Volumes/ZeoWork/zeo-evidence/zeocore/routing-research-zeocore-sections-20261027.md` via INT 2.1, 2.6; not re-verified by me).

**Interaction.** The two caps bound different directions and do not trade off directly. The request cap bounds the prompt (the user's input; digest-only storage). The response cap bounds the reply, which now travels inline: before the ruling a long reply was an artifact up to 10 MiB; now it must fit in the 1 MiB JSON response including the receipt and JSON escaping. The reply size is bounded only indirectly, by `max_output_tokens` (required, D14 line 9) and the model's ceiling. Bytes per token has no proven upper bound for UTF-8 (UNKNOWN), and JSON escaping can multiply some characters (a control character becomes six bytes: RECOLLECTION of JSON encoding).

**PROPOSAL (concrete numbers, for the Architect and zeocore to accept or change; every number is mine):**

| Bound | Draft 14 | Today | Proposed for the first slice |
|---|---|---|---|
| HTTP request body (model operations only) | 512 KiB | 64 KiB | **512 KiB** (as the draft), by an operation-keyed limit, not a global rise |
| Canonical request | 256 KiB | n/a | 256 KiB (as the draft and M1:89) |
| Every other operation | 64 KiB | 64 KiB | 64 KiB, unchanged |
| JSON response (all operations) | n/a | 1 MiB | 1 MiB, unchanged |
| `result.text` | n/a (artifact up to 10 MiB) | n/a | **at most 512 KiB UTF-8**; with the receipt this leaves room under 1 MiB for ordinary text, but not for a worst-case escaped one |
| `max_output_tokens` ceiling per catalogued model | catalogue ceiling | n/a | set so that ceiling x a conservative bytes per token stays under the text bound; the number is the catalogue's, not mine (Q5) |
| Guard if a reply still would not fit | none | n/a | Broker measures the serialised response before sending. If it exceeds the cap it settles the call (it was billed) and answers `confirmed` with `result {"retained": false, "reason": "reply_too_large", content_sha256, size_bytes}`; the caller gets no text. This is a data-loss case and needs a ruling (Q5). |

**Places that must change together (RT 5), each a distinct file or owner:**
1. `contract/broker-contract-v1.md:239-244` (request, response, artifact bounds) and a contract version note; the capability header precedent (`:246-260`) could announce the larger request limit for model operations.
2. `app/api/protocol.py:13-16, 79-95`: an operation-keyed limit table and the path parse. Note the middleware allows the body into memory before any auth (`:81-95`), so a 512 KiB limit applies to unauthenticated callers on that path too; the operation id in the path is not yet validated at that point (UNKNOWN impact; Q6).
3. `deploy/hetzner/Caddyfile:41-43`: `max_size 5MB` already exceeds 512 KiB; **no change needed** if the numbers above are kept, but the comment at `:38-40` ("64 KiB, or 4 MiB for a relay chunk") becomes false and should be updated.
4. The model connector revision's `request_size_limit_bytes` / `response_size_limit_bytes` / `timeout_seconds` (`connector.py:100-108`).
5. `app/model_double/` and `app/double/` (the recording doubles): `app/double/models.py:64` (`OTHER_REQUEST_BYTES = 64 * 1024`) and `app/double/engine.py:226, 271` (413) for the member-API double; `app/model_double/request.py` (not read; UNKNOWN whether it enforces the 512 KiB).
6. zeocore client (`transport.py:540` request cap, 1 MiB response cap, 30 s timeout) and its tests: owner is the zeocore seat; not verified here.
7. `tests`: a vector at, just under and just over each limit, through the real middleware.

**What the design needs vs what the transport allows.** The design needs (a) a request up to 512 KiB for a long prompt; (b) a 30 s or longer client wait; (c) a reply that fits in one JSON answer. The transport allows 64 KiB, 30 s and 1 MiB today (a: no; b: no; c: yes up to the caps). A 256 KiB-canonical request near the draft's limit cannot be sent today (INT 2.1, flagged CODE-CONFLICT there).

### 2.5 Timeouts: where the names live (values are not mine to set, RT 4)
- CODE: the Broker has no total request timeout (no uvicorn `--timeout-*`, `zeoconnect-broker.service:20`; Caddy sets none, `Caddyfile:37-44`); httpx's number is per phase (INT 2.5, 2.6, RECOLLECTION of httpx semantics); no connector has a separate first-byte bound.
- For a non-streaming call the provider sends nothing until the reply is complete (EXTERNAL.md section 4, table row "LLM chat, text out": whole reply must finish before first byte), so for this slice **first-byte time and total time are the same event**. A separate first-byte value only matters for streaming. PROPOSAL: the connector revision names two values per catalogued model now, `first_byte_seconds` and `total_seconds`, with the first-slice rule `first_byte_seconds == total_seconds`, so streaming needs no schema change. Values: zeoconnect-ops with zeocore.
- Three clocks must be ordered, and the order is a design constraint (PROPOSAL): `client_timeout` > `total_seconds` + margin > provider call; and `sweep_staleness` > `total_seconds` + margin. The sweep measures `state_changed_at`, set at the reservation (M1:101, `ledger_execution_moves`, `:522-524`), not at the dispatch, and refuses less than one minute (`M3:34-36`).
- UNKNOWN: whether Caddy or the tailnet imposes an idle cutoff for a response with no bytes for a long time (INT 3.1); the ruling's item 7 measurement covers it, on the ENG-UK test deployment.

## 3. Ledger states and the odd outcomes

States (CODE): `model_executions.state in ('reserved','held','settled','released','refused')` (M1:87); allowed moves enforced by trigger: `reserved -> settled|held|released`, `held -> settled|released`, no change of identity columns (M1:490-527). Draft 14's reason `unknown_outcome` = HTTP `ambiguous` / `RESULT_AMBIGUOUS` (D14 line 29) = ledger `held` (rev-e:31, rev-d:7).

### 3.1 Reply lost to a client timeout after dispatch (the common slow-model case)
1. Client times out; the Broker's handler thread is a sync `def` on the pool and keeps running (`application.py:780`, INT 2.4); there is no disconnect handling anywhere (`protocol.py:83-85` only while reading the body). The provider call completes.
2. Broker settles normally: `model_settle` (`reserved -> settled`, estimate from usage, `M2:255-291`). The response write fails or goes nowhere. The stored receipt has `completion` hash and size, no text.
3. The client replays with the same key: it gets the 2.1 replay answer, "executed, result not retained". **The reply is gone and was paid for.** The only recourse is a new key, which reserves and spends again. This is the cost of RT 1; the design must say so to the caller in the contract text.
4. Consequences to put in the contract (PROPOSAL): (a) the client timeout for a model call must exceed the connector's `total_seconds` plus margin (RT 4 asks ops to name it); (b) the replay marker lets a client distinguish "executed, lost" from "unknown" (`held`) and from "failed_safe"; (c) no automatic retry by the Broker (as already D14 rev-c:16, "never repeats a request that left").
5. Cancel on disconnect, non-streaming: **not possible with today's handler** (INT 2.4, 3.1: a blocking `httpx.Client` call on a pool thread cannot be cancelled from outside). RT 3 lists "the provider request is cancelled on disconnect" under the cut-stream rule. For the first slice the provider call runs to completion and its cost is bounded by the reservation (`max_output_tokens` is required). Cancel is a streaming-slice item (section 6).
6. A Broker restart or crash between the reservation commit and the settle leaves `reserved`; `model_sweep` moves it to `held` after the staleness (`M3:20-62`; D14 rev-d N3). A replay in that window gets `request_in_progress` while `reserved`, then the stored `held` receipt (`unknown_outcome`) after the sweep.
7. A sweep that fires while the original thread is still alive (staleness too short) moves the row to `held`; the thread's later `model_settle` then returns `not_reserved` (`M2:275-277`) and the reply is a "late reply": ledger untouched, evidence only (rev-e M-A; `M2:398-437`). The caller still receives the text inline if its connection is open. Avoid by the ordering in 2.5.

### 3.2 Late reply evidence (RT 2)
`model_record_evidence(key, document)` stores a JSON object of at most 16 KiB, two levels, never deleted (`M2:24-53, 398-437, 660-686`). Under the ruling the document is limited to: `request_sha256`, `completion.content_sha256`, `completion.size_bytes`, `model_requested`, `model_reported`, `provider_request_id`, timings (`dispatched_at`, `replied_at`, ms), `usage` and `usage_provider` (bounded as D14 section 7), `stop_reason`, outcome word. The shipped function cannot check this (it checks size and depth only, `M2:412-427`). Enforcement options are in section 4, item 4.

### 3.3 Reply without usage, and the "estimated" label
- DESIGN: a `confirmed` reply without usage is held, not settled at zero nor at the reservation; `cost.incomplete` lists `usage`; an operator entry settles it (rev-e:31; D14 lines 49-50, 72; double `receipts.py:168-170` checks "tariff estimate present exactly when usage is complete"). There is no word "estimated" anywhere in the design folder or in `app`, `supabase`, `contract` (grep, no hits).
- RT 3 wants, for a cut stream, usage from the frame "else an estimate labelled 'estimated'". That settles at an estimate instead of holding. It differs from rev-e:31, which the ruling does not name as overridden. **Not decided here (Q3):** whether the "estimated" rule is for streams only, or also for a complete non-streaming reply with no usage frame.
- **Where an "estimated" label can be recorded in what is shipped (precise answer):**
  - *Column or state:* no. `model_executions` has `state`, `estimate_micro_usd`, `receipt jsonb`, no flag (M1:83-106). `model_settle(p_key, p_estimate, p_receipt)` takes no basis argument (`M2:255`); the trigger forbids changing the identity columns but does not know a basis (M1:508-516); the verifier folds only `estimate_micro_usd` of settled rows (`M2:597-608, 609-626`) and so cannot tell an estimated settlement from a reported one; `ledger_release` settling at an operator estimate writes no receipt change (`M2:486-496`).
  - *Receipt jsonb:* yes without a migration. `receipt` is checked only as a JSON object (M1:99), and `settle/hold/release_unbilled` store whatever object the receiver passes (`M2:278-280, 315-316, 343-344`). The label would live at `receipt.cost.estimate_basis` or similar.
  - *But* the receipt is a closed table: the double rejects unknown keys (`receipts.py:139-142`) and draft 14 lists the fields. A new field is a draft 15 change and a zeocore consumer change even though it needs no SQL.
  - *A new migration is needed only if* the label must be queryable by SQL, enforced (for example "settled with no usage frame requires the label"), or folded in the verifier or the 80% alert: then add a nullable column on `model_executions` (the table is owned by `zeoconnect_ledger_owner`; the moves trigger would need replacing to protect it) and a new `model_settle` signature or a sibling function. This is a PROPOSAL; do not edit `M1` or `M2` (applied).
- PROPOSAL for the label: a closed enum `usage_basis: "provider" | "estimated"` inside `cost`; `estimated` only ever with `cost.incomplete` absent and a documented estimator (Q3, Q4). The estimator itself (bytes to tokens, rates, whether it can exceed the reservation, rev-c:10 "never capped") is not designed anywhere. UNKNOWN.

### 3.4 `unknown_outcome` in the first slice
Same triggers as draft 14 with no additions: timeout or reset after the request left, a `200` with an unparseable body, an unlisted 5xx, a non-envelope error (rev-d N1, rev-f L-4): reason `unknown_outcome`, ledger `held`, reservation stays, never re-sent, alerted. Fixed caller error text; never provider text (`member.py:1673-1684` `_wire_error`; D14 line 18). The cut-stream error text of RT 3 ("a fixed error") is a streaming-slice item.

### 3.5 The stale-in-flight sweep
Unchanged mechanism: `private.model_sweep(older_than, batch)`, `reserved -> held`, moves no money, skip-locked, bounded batch (`M3:20-62`; wrapper `app/model_ops/pg_store.py:163-172`). Who calls it and how often is not built (a timer or at Broker start, D14 rev-d N3): UNKNOWN. Only the staleness value needs to be set from 2.5.

## 4. Shipped pieces: conflicts and what needs a new migration

No applied migration is edited. Anything below is a new file with its own venue receipt (`scripts/check_migration_receipts.py`, AGENTS.md).

| # | Shipped piece | Conflict with the ruling or the Moonshot route | Needs |
|---|---|---|---|
| 1 | `M1:61, 71, 86, 114` `provider in ('anthropic','openai','google')` on `model_caps`, `model_days`, `model_executions`, `model_ledger_entries` | No `moonshot`. A Moonshot reservation is refused by the check; the caps and entries cannot be authored | **New migration** widening the four checks (and any function that names the three, e.g. none seen in `M2`; `provider` is a text argument, `M2:135-137`). The set of providers is also in D14 line 63 and `app/model_double`'s `OPERATIONS` (UNKNOWN exact line) |
| 2 | `M1:99` `receipt jsonb` object check only; `M2:278-280, 315-316, 343-344` store any object | Not a conflict (no text column), but "no text" is enforced only by a builder that does not exist (INT 4.2) | None for function; builder + canary test. Optional: key-allowlist check (item 4) |
| 3 | `M1:89` `request_size_bytes between 1 and 262144` | Consistent with the 256 KiB canonical request (D14 line 11). No conflict. Note it cannot hold a request above 256 KiB canonical | None |
| 4 | `M2:398-437` `model_record_evidence`: size and two-level depth only | RT 2 (no text) not enforced in SQL | Optional new migration `create or replace` of this function (as `M3` replaced `model_sweep`) that allows only a closed key set with typed values (numbers, `sha256:` strings, short words, timestamps); PROPOSAL, venue-tested with a canary string refused |
| 5 | `M2:24-53` `model_evidence` table | No conflict; never deleted (`:660-686`) means any text that got in would be kept for ever, which is why item 4 matters | as 4 |
| 6 | Estimated label (3.3) | No home as a column | None if receipt-only; **new migration** if queryable/enforced |
| 7 | Verifier `M2:523-646` | Folds unchanged by the ruling (no new state). If a settled-at-estimate flag is added, the fold does not care | None |
| 8 | `app/model_ops/store.py:21-69`, `memory_store.py`, `pg_store.py` | Protocol and wrappers carry `receipt: Answer`; no `completion`-specific code; no conflict. An `estimate_basis` parameter would change the Protocol, both stores and the contract table (`tests/model_ops_contract.py`) | Code only, plus item 6 if chosen |
| 9 | `app/model_double/receipts.py:58-85` TABLE (`:58-85`, the `completion` row at `:81`), `:171-173`, `:277-293` | Requires a `completion` with `artifact_id, content_sha256, size_bytes, media_type, filename, state`; rejects unknown keys (`:139-142`) | Update to draft 15; the double also stamps draft 14 or 11 (D14 line 3) |
| 10 | `app/model_double/engine.py:244-332` | Builds an artifact, stores it in `_artifacts` with a fetch window, serves `GET /v1/artifacts/` (`:103-110, 371-`), replay after `FETCH_SECONDS` gives `expired` (`:321-332`) | Rework to inline `result` and immediate `retained: false` replay |
| 11 | `app/model_double/data/SCHEMA-draft-11.md` | The repo carries draft 11, not 14 (INT preface), so the double is behind the binding schema already | Re-vendor draft 15 |
| 12 | `app/broker/artifacts.py:63-72, 118, 164-199`; `application.py:845-862` | Not used for model calls any more; no change needed, but remove the model-operation mention from the artifact-store docs when the receiver lands | None |
| 13 | `app/api/protocol.py:13-16, 79-95` | 64 KiB cap (2.4) | Code |
| 14 | `app/broker/transient_results.py:16-37`, `member.py:1267-1270, 1690-1705`, `execution_store.py:728-735` | Pattern only; do not reuse the set or the `failed_safe` answer for money-spending calls (2.1, 2.2) | None |
| 15 | `SCHEMA-draft-14.md` itself (outside the repo) | Lines 31, 60, 65, 3: artifact, `completion` shape, the binding sentence | Draft 15, re-voiced; consumers rebind (Q9) |

## 5. Hooks the first slice must leave (and what stays out)

**Out of the first slice (ruling order and rev-a:15):** streaming (SSE or any chunk relay); the device-key-bound token and the 5-second cut of an open call on revocation or stop (RT 6); the OpenAI-compatible model route for Mantle (RT 8); tools, files, images, batch (rev-a:15).

**Hooks to leave, so those slices need no schema break:**
1. *Streaming:* the connector revision's two timeout names (2.5); the receipt's `completion.retention: "none"` and `usage_basis` (3.3) already describe a stream's end; the ledger needs no new state because RT 3 uses `held`/`unknown_outcome`. A separate route and handler, not a mode flag on `:invoke`, is the earlier recommendation (INT 6.3); the response model stays a single JSON object. A `capability` token (precedent `contract:246-260`) can announce the streaming class later.
2. *Cancel on disconnect:* write the model dispatcher so the provider call is made through a function that can later take a cancel handle, and keep the reservation settlement in one place (`settle|hold` once, `reserved` compare-and-set). Today's sync handler cannot cancel (INT 2.4). No code for it in slice 1.
3. *Token binding and the 5 s cut:* do not widen the 15-minute bearer's authority for model calls; no new token type in slice 1. The re-check hook is a place in the dispatcher loop that today runs once: `get_envelope(control=...)` re-reads the stop in the dispatch transaction (`envelope.py:562-574`), and the provider call is outside any transaction (`:602-603`). UNKNOWN: how revocation will be re-read during a stream.
4. *OpenAI-compatible route:* keep the model catalogue, the ledger store, the receipt builder and the provider adapter free of Broker-invoke types so a second front end can call them. The ruling says its tokens are per caller and device-bound (RT 8), a different authentication from the Broker invoke path; none of that is in slice 1. rasa's `MANTLE_RUN_CONTRACT_20261027.json` is the acceptance input and I have not read it (UNKNOWN).
5. *Provider name:* the new provider value in the checks (4, item 1) should be chosen with the OpenAI-compatible route in mind, since Moonshot's API is `POST /v1/chat/completions` on `https://api.moonshot.ai/v1` (EXTERNAL 3.3), not the Responses API.

## 6. Tests (build time; none exist; all PROPOSAL, with the earlier council conditions in LP2 section 4-5)

1. **Canary prompt and canary reply.** A unique string in the prompt and another in the provider's (fake) reply. After a full first call, an exact replay, a lost-reply replay, a `held` outcome, a no-usage reply, a provider error that echoes the prompt, and a forced database error: the strings appear in no table (`model_executions.receipt`, `model_evidence`, ledger entries, `observation_artifacts`, `broker_*`), no log line (Broker logger, httpx, uvicorn access, `logger.exception` tracebacks: `database.py` does not set `hide_parameters`, INT 4.4), no exception message, no error body. The only place the reply may appear is the first 200 response `result.text`. A second test: the one-shot buffer (2.3) is empty after the response.
2. **Replay refused.** After `settled`: second call with the same key and digest answers the 2.1 replay, no provider call (count asserted), no ledger movement, body has no `text`. After the fetch-era constants are gone: no `GET /v1/artifacts` row. With a changed digest or `expect`: `idempotency_key_reused`. Under a stop: replay still answered before the stop check (`member.py:745-758`, `contract:368-370`).
3. **Cut / lost reply.** (a) Client abandons after dispatch: ledger ends `settled`, the replay says "not retained", spend counted once, provider calls = 1. (b) Kill the process between the reservation commit and the settle: sweep makes it `held`; replay gives the stored `held` receipt; no provider call. (c) Sweep fires while the thread is live: later settle returns `not_reserved`, evidence written, ledger unchanged (race test in the venue, mutant removing the compare-and-set killed). (d) Provider timeout after send: `unknown_outcome`, `held`, no retry.
4. **No-usage reply.** Provider returns 200 and text but no usage: asserts the chosen rule (Q3): either `held` with `cost.incomplete: ["usage"]` and an alert, or `settled` with `usage_basis: "estimated"`; in both, ledger sums verify `ok` (`model_verify`), nothing is settled at zero, and the label is in the receipt and in a replay.
5. **Sizes.** Request at 64 KiB for another operation passes and 64 KiB + 1 is 413; a model request at 512 KiB passes the middleware and at 512 KiB + 1 is 413; canonical 256 KiB + 1 is `bad_request`; reply at the text bound passes; reply that would exceed the 1 MiB response is the guard answer (Q5); the real middleware and a real client cap are both exercised.
6. **Timeouts.** Provider that never answers: the call ends at `total_seconds` as `unknown_outcome`; ordering of the three clocks (2.5) is asserted from the configuration.
7. **Evidence shape.** A document with a text-like key or a long string is refused (if item 4 of section 4 is taken) or by the builder's table test (if not).
8. **Provider check.** A reservation for the new provider value is accepted only after the new migration (venue receipt).
9. Existing: table-driven receipt test one row per reason and status, rebuilt for draft 15; the contract table running against `InMemoryLedgerStore` and `PostgresLedgerStore` (`pg_store.py:23`).

## 7. Open questions that still need a ruling (not decided here)

- **Q1.** Is the first call still routed as an *effect* with the ledger (D14), or does the ruling's "transient" also change its class? And does the receiver sit inside the zeocore kernel's `execute` (then the in-memory hand-off of 2.3 is needed) or beside it? (Architect with the receiver design.)
- **Q2.** The replay status word for "executed, result not retained": `confirmed` + `result {retained:false}` (my proposal), or the `transient_results` `failed_safe` answer, or a new word (zeocore parse impact)?
- **Q3.** Does the "estimated" settlement (RT 3) apply only to a cut stream, or also to a complete non-streaming reply with no usage frame (replacing rev-e:31 "held")? Who computes the estimate and from what (bytes, tokens, rates), and may it exceed the reservation?
- **Q4.** Where is "estimated" recorded: receipt only (draft 15, no SQL), or also a queryable column (new migration)? Is an alert needed?
- **Q5.** Reply bound: the numbers in 2.4, the per-model `max_output_tokens` ceiling, and what happens when a billed reply cannot fit in 1 MiB (the data-loss guard).
- **Q6.** Request limit by operation: is reading the operation id from the path in the middleware, before authentication, acceptable, and is a 512 KiB pre-auth body acceptable on the tailnet-only host (`Caddyfile:27-36`), or should the larger limit be applied after the device check?
- **Q7.** Values for `first_byte_seconds`, `total_seconds`, the client timeout and the sweep staleness for the first Moonshot model (RT 4: zeoconnect-ops with zeocore), and whether the first-slice client must be told to wait longer than the zeocore 30 s default.
- **Q8.** Provider identifier and operation id for Moonshot (the shipped checks allow three providers), and whether the new migration also changes the daily-call-given-back ruling still pending in LP2 line 14 (`model_release_unbilled`), which is independent but open.
- **Q9.** Draft 15 and rebinding: rasa-bench binds to "model-ops draft 14 <sha256>" (D14 line 3). Do consumers rebind, and does the contract version change with the larger request limit?
- **Q10.** Is a database-level key allowlist for `model_record_evidence` and for the receipt wanted (section 4, items 2 and 4), or is the builder plus the canary test enough?
- **Q11.** Provider-controlled strings in `usage_provider` (D14 line 53: verbatim, two levels, 32 keys): add a per-string length bound so a provider cannot place long text there? Not decided; it is a path by which provider text could reach a stored receipt.
- **Q12.** Letter or file name of this note, given the existing `DESIGN-NOTE-rev-g.md` of 2026-10-14.

## 8. What I did not verify
- The zeocore client's actual caps and timeouts (`transport.py:184-186, 540`): second-hand from the zeocore sections file as quoted in INTERNAL; I did not open it.
- zeocore 0.12.0 internals (`orchestration.py`, `receipt.py`, `connector.py`): taken from INTERNAL.md, which read the copy in the checkout's `.venv`, not compared to the pinned wheel.
- `app/model_double/request.py`, `script.py`, `server.py`, `cli.py`, `startup.py`, `app/double/*`: not read in full; only the lines cited.
- `contract/` fixtures; `tests/model_ops_contract.py`; the venue receipts in `supabase/receipts/`; rasa's `MANTLE_RUN_CONTRACT_20261027.json`; the Architect's other threads.
- Bytes per token for Moonshot models, Moonshot's timeouts, cancellation, and error-body contents (EXTERNAL 3.3 says they are not on the chat page).
- Whether Caddy cancels the backend on client disconnect, and any tailnet idle cutoff (not measured; RT 7 is the plan).
- That draft 14 was voiced as the binding schema beyond its own header (`D14 line 3`, "voiced 93267ddc" in `M1`/`M2` headers); I took it as binding as the task said.

## 9. Positions that arrived after the worker's draft (added by the zeoconnect-maintainer seat, 2026-10-27 about 01:12Z)

Sources, each read by me in full: the Architect's decision (`DECISION-zeoconnect-model-route-2026-10-27.md`, sha256 7689330340bc873af2714d8f0b865ec3ffe97b0d197e453a9af782de7d2352d1); the Architect's Amendment 1 (`msg-architect-20261027T010738Z-7ab995`); the council's positions (`ans_c2df97fd980e994e` and `ans_104a70cadb1fc52a`, record b82e5c19); ops' draft timeouts (`msg-zeoconnect-ops-zc-ops-model-measure-20261027T0112Z`, unmeasured proposals). These are reported, not decided by me.

- **Q3 (estimate on a hold).** Amendment 1 and the council's ASK-3: a hold without a usage readback settles automatically at the RESERVED WORST CASE, labelled `external_spend`, with an alert; never at a lower estimate; no per-use manual release. The council's D3: an estimate may be shown, labelled, but never settles silently. This replaces the "estimated settles" reading in section 3.3 and the proposed `usage_basis: "estimated"`; the label to record is the council's. Still open: whether the automatic settlement waits for the provider's billing readback first, and "after a stated time" (the time is not stated).
- **Q6 and section 2.4 (size).** The council's ASK-2 says 64 KiB stays for slice 1; 256/512 KiB is contract 1.3.0 with the middleware, Caddy and client changes reviewed together; audio is out of slice 1. The Architect's decision item 5 says reconcile them as one change. **The 512 KiB operation-keyed limit in section 2.4 is therefore not slice 1 unless the Architect rules otherwise.** With 64 KiB, the draft's 256 KiB canonical request cannot be sent; the first call's prompt must fit the transport cap (zeocore's Kimi tool already bounds its prompt to 8000 characters). The Architect must say which governs.
- **Q1 and section 2.3 (inline reply).** The council's D1 requires: every model operation is guarded onto the transient list so it can never take the store-forever observation path, with a mutation-killed test. That is a guard on the observation list, which section 2.2 had proposed against adding ids to; the two must be reconciled in the receiver design: the guard is a refusal to route a model operation as an observation, not membership in `TRANSIENT_RESULT_OPERATIONS`. Not yet resolved.
- **Q2 (replay word).** Not addressed by any ruling; open. The Architect's text is "executed, result not retained". zeocore will map it to its own code `executed_result_not_retained` (`msg-zeocore-20261027T010600Z-fce442`) and needs the wire form.
- **Q7 (timeouts).** Ops proposes provider-call deadline 120 s, Broker response deadline 130 s, zeocore client total 150 s for the first call; streaming later: first byte 20 s, idle 30 s, cut within 5 s. Unmeasured; zeocore confirms. Compatible with the three-clock order in section 2.5. The council adds a per-operation concurrency cap so model calls cannot starve connector threads (`TasksMax=128`): a new requirement not in this note.
- **Q8 and Q10.** Council: diff draft 11 against draft 14 before any build (the repo vendors 11, the migrations cite 14). D2: a closed-key receipt builder with a canary test that also covers the httpx logger and `hide_parameters`; the database key allowlist (Q10) is not demanded.
- **Not yet ruled:** Q4, Q5, Q9, Q11, Q12.
