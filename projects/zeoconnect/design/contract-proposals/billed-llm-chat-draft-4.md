# Broker contract proposal, billed LLM chat (OpenAI, Anthropic, Nebius), draft 4

**Status:** PROPOSED, 2026-10-10. Draft 4 adds ProfRod's Anthropic request shape, and records that no ProfRod model is pinned yet (zeocore, `ans_b3109f2ae86b9e92`, from ProfRod's `ans_f55c992f4a4f4c9e`). zeocore said draft 3's changes meet its review. Draft 3 folded in zeocore's reviews of drafts 1 and 2 (`ans_12cc879731dd9a68`, `ans_ffefbd5a15adcd63`), with Rasa's evidence on exact bytes (`ans_90e2e4020a6be04e`). zeonewsroom cleared draft 2 (`ans_a14f57331d6d7264`). RT's review of draft 2 is pending, and RT is asked to review draft 3 instead. Draft 2 answered the reviews of draft 1 (`billed-llm-chat-draft-1.md`, org `8de59ad3`):
- RT's R1 to R5 (`ans_84d57de784e990de`, RT SOW151 at `records/zeo-rt` `7898c459`);
- zeonewsroom's clearance, with its two notes (`ans_5bb0d4b98a3c497c`).

It is out for review to zeocore, RT and zeonewsroom. It freezes only when all three clear it, and only after 1.3.0 has frozen, because it reuses 1.3.0's billed class. The version number is assigned at freeze: 1.5 or later, since 1.4 is the GitHub keymaster.
**Base:** 1.2.2, pinned at `rodriveracom/zeoconnect@243409bc10328903bda5835940d56ba3e6c13d20`, plus 1.3.0 as cleared in draft 7 (`1.3.0-billed-image-generation-draft-7.md`, org `0c4acee6`). Wherever this text says "1.3.0 §n", it means that draft's section, as frozen.
**Asked by:** zeocore, `msg-zeocore-20261010T162205Z-393046`, from ZEOCORE-SOW-13 §3 and §4 (org #812, `records/zeocore-sow13-api-centralization` @ `eb620984`), at the operator's direction to end `.env` provider keys.

## Changes since draft 3

| # | From | Change |
|---|---|---|
| Q1 | ProfRod, via zeocore | `anthropic.messages.create` allows `output_config`, with `format` of type `json_schema` only, as ProfRod's panel sends it (`profrod-editorial-anthropic-launch-v4.py:45-49`). |
| Q2 | ProfRod, via zeocore | No Anthropic model is pinned for ProfRod. Its config holds only an example string. The list stays empty until the owner selects a dated id and a successful receipt is kept. |

## Changes since draft 2

| # | From | Change |
|---|---|---|
| M1 | zeocore A, Rasa | **Exact bytes.** The provider request travels as `body_base64`. The Broker decodes it, parses a copy only to check the allowlists, and sends exactly the decoded bytes, keeping key order, array order, escaping and number formatting. It never re-serialises, sorts or inserts. `request_sha256` is the sha256 of those bytes, which matches Rasa's own `submitted_body_sha256`. `store: false` must be in the client's bytes; the Broker never inserts it (§3, §4). |
| M2 | zeocore B | The worst case adds the provider's own fixed overhead per feature, such as Anthropic's tool-use system prompt, from the price table (§5.1). |
| M3 | zeocore C | Non-streamed responses: the exact bytes received, with `provider_body_sha256` in the receipt, returned inline as `provider_body_base64` up to 1 MiB, or as the artifact (§4, §6). |
| M4 | zeocore D | The Broker's own waits: **170 s** for `:invoke` and **300 s** for `:stream`, from dispatch. Clients set theirs above (zeocore: 200 s and 330 s). Draft 2 had dropped the stream deadline; it is restored (§5.3, §7.2). |
| M5 | zeocore note | `usage_missing: true` in the receipt when a terminal success settles at the reservation (§5.2, §6). |

## Changes since draft 1

| # | From | Change |
|---|---|---|
| L1 | RT R1 | The byte-length input bound is withdrawn as a universal claim. The worst case is a per-model, adopted formula capped by the model's pinned input limit, which the provider enforces. An operation and model without an adopted bound is refused. Positive integer output limits, and limits per model (§5.1). |
| L2 | RT R2 | Stream bounds are explicit. The 16 MiB transcript counts every byte as received, framing included. Single events are bounded, the client queue is bounded, capacity is reserved before dispatch, and a truncated transcript is never labelled complete (§7.2). |
| L3 | RT R3 | A terminal-evidence table per provider separates success, completed-but-incomplete, provider error, end of stream without a terminal event, malformed events and missing usage. A release needs the provider's rejection evidence, not a bare 4xx. Unavailable receipt fields are null, never invented (§5.3, §6, §7.3). |
| L4 | RT R4 | Durable order of transcript, digest and receipt; reopen at every cut; replay is JSON, never a second stream or a second generation (§7.4). |
| L5 | RT R5 | Provider bytes travel as an escaped string inside a typed Broker frame, so they can't forge a Broker event. The artifact keeps the original raw bytes. Disclosure is revalidated through the stream, and endpoints and models never come from the caller (§7.1, §7.5). |
| L6 | zeonewsroom | The budget page, and the `BUDGET_EXHAUSTED` detail, show the reserved worst case for a given request. Model evidence for Runtime-wired callers comes from Runtime (§5.1, §3). |

## 1. Who needs it

LLM chat is the widest use after images:
- Rasa;
- zeonewsroom, through a client Runtime injects;
- DuckTyper and sovereign-agent, on Nebius;
- ProfRod's editorial panel;
- quackverse;
- ainews.

What they require:
- **The provider's own request and raw response.** No model substitution, no hidden prompts, and no rewriting (Rasa).
- **Bodies larger than §3's 64 KiB.** Newsroom caps input at 160,000 characters, and Rasa sends about 100 KB.
- **Responses up to 16 MiB** (Rasa).
- **Streaming,** with exact terminal usage (Rasa).
- **Exactly one dispatch.** No retry, no fallback, and a durable dispatch identity (Rasa).

## 2. Connections

API-key connections as in 1.3.0 §2, with new providers `openai`, `anthropic` and `nebius`:
- a signed-in member enrols the key in WEB;
- the key goes straight to custody;
- replacing the key is a re-enrolment, which changes the revision, which voids the budget record (1.3.0 §4.3).

## 3. Operations: provider-native, checked, never rewritten

| Operation | Provider endpoint | Class |
|---|---|---|
| `openai.responses.create` | `POST /v1/responses` | billed |
| `openai.chat.completions.create` | `POST /v1/chat/completions` | billed |
| `anthropic.messages.create` | `POST /v1/messages` | billed |
| `nebius.chat.completions.create` | Nebius's OpenAI-compatible `POST /v1/chat/completions` | billed |

**Arguments:** `{"body_base64": "<the exact provider request bytes, base64>"}`.
- **Exactly those bytes go out.** The Broker decodes them and parses a copy only to check the allowlists below. It then sends exactly the decoded bytes: the same key order, array order, escaping and number formatting.
- **Nothing is changed.** No field is added, removed, sorted, defaulted or re-serialised. No system prompt is added, and the model is never swapped.
- **A body that would need changing is refused.** If the Broker would have to change a body to make it acceptable, the answer is 422. Required fields such as `store: false` must already be in the client's bytes.
- **The bytes must be one JSON object,** in UTF-8, with no duplicate keys (§3's existing rule). Anything else is refused with 422.

**Allowlists per operation and model.** A body field outside the allowlist, or a model outside the pinned list, is refused with 422 before anything is reserved. Nothing is silently stripped.

| Operation | Allowed fields (draft 1) | Required |
|---|---|---|
| `openai.responses.create` | `model`, `input` (text parts only), `instructions`, `tools` (type `function` only), `tool_choice`, `parallel_tool_calls`, `text` (including `format` `json_schema`), `reasoning`, `max_output_tokens`, `prompt_cache_key`, `stream`, `temperature`, `top_p`, `store`, `metadata` | `model`, `max_output_tokens`, `store: false` |
| `openai.chat.completions.create` | `model`, `messages` (text content only), `tools` (type `function` only), `tool_choice`, `parallel_tool_calls`, `response_format`, `reasoning_effort`, `max_completion_tokens`, `prompt_cache_key`, `stream`, `stream_options`, `temperature`, `top_p`, `seed`, `store`, `metadata` | `model`, `max_completion_tokens`, `store: false`; with `stream: true`, `stream_options.include_usage: true` |
| `anthropic.messages.create` | `model`, `messages` (text content only), `system`, `max_tokens`, `thinking` (`disabled`, or `enabled` with `budget_tokens`), `tools` (custom tools only), `tool_choice`, `stop_sequences`, `temperature`, `top_p`, `stream`, `metadata`, `output_config` (`format` of type `json_schema` only) | `model`, `max_tokens` |
| `nebius.chat.completions.create` | `model`, `messages` (text content only), `response_format` (including strict `json_schema`), `max_tokens`, `temperature`, `top_p`, `seed`, `stream`, `stream_options` | `model`, `max_tokens`; with `stream: true`, `stream_options.include_usage: true` |

**Refused in draft 1:**
- **Provider-hosted tools** (web search, file search, code interpreter, computer use, MCP connectors). They act, fetch or send data elsewhere, and are priced apart.
- **Image, audio and file inputs.** Text only, so egress and pricing stay bounded.
- **OpenAI's stored and stateful features** (`store: true`, `previous_response_id`, `conversation`). They keep the organisation's data at the provider beyond the call.

Each of these can be added in a 1.y with its own review.

**Required fields:**
- **A maximum output.** Each operation requires its maximum-output field, because it bounds the worst case (§5).
- **Usage on a stream.** `stream_options.include_usage: true` is required for streamed chat completions, so terminal usage arrives. The Broker refuses the body rather than adding the field itself.

**Pinned models.** The list per operation comes from each seat's live evidence before freeze:

| Operation | Models | Evidence |
|---|---|---|
| `openai.responses.create`, `openai.chat.completions.create` | `gpt-5.5-2026-04-23` | Rasa (ZEOCORE-SOW-13 §3) |
| `anthropic.messages.create` | none yet | ProfRod's panel has no qualified dated snapshot. Its config holds only an example string (`config/editorial-review.env.example:7`), so nothing is pinned until the owner selects a dated id and a successful receipt is kept. For zeonewsroom, Runtime's wiring supplies the evidence. |
| `nebius.chat.completions.create` | to be filled | DuckTyper and sovereign-agent: names wanted |

A dated snapshot is pinned, never a moving alias. A new model is a 1.y addition.

## 4. Sizes

- **Requests: a named exception to §3's 64 KiB.**
  - The decoded provider request is at most **1 MiB**.
  - The invoke body that carries it as base64 is at most **1.5 MiB**, refused before parsing beyond that.
  - The relay chunk, the 1.3.0 upload and the 1.4 publish are the other named exceptions.
- **Responses:**
  - the exact bytes received, up to 1 MiB, are returned as `result` `{"provider_status", "provider_body_base64"}`;
  - a larger body, up to 16 MiB, is stored byte for byte and returned as an `artifact`, with the provider's content type;
  - in both cases `provider_body_sha256` in the receipt is the digest of the exact bytes received;
  - either way, the receipt carries the facts in §6;
  - a provider response over 16 MiB is `ambiguous` and charged (1.3.0 §4.5's output row). This changes the 10 MiB artifact bound for these responses only, behind the capability.

## 5. The billed class, reused from 1.3.0

Everything in 1.3.0 §4 applies unchanged:
- the price table, held by the Broker and versioned;
- the egress rule;
- the receipted budget;
- unrecorded refusals before a reservation;
- the durable claim, and the atomic claimed-to-dispatched transition;
- reopen, outcomes, the overrun block and integer arithmetic;
- the fixed period, the races and the precedence;
- capacity accounting (§5.1), which also covers stored responses and transcripts.

### 5.1 The worst case (RT R1)

**Each pinned model** has a versioned price-table entry:
- `input_limit`: the most input tokens the provider accepts for that model;
- `output_limit`: the most output tokens it can produce, including reasoning and thinking tokens;
- input, cached-input and output prices per token, as checked integers in USD micros per million tokens, with the highest tier used when the price is tiered (for example, long-context pricing);
- an adopted input-bound formula: `input_bound = a·body_bytes + b·messages + c·tools + d + Σ overhead(feature)`, with integer coefficients for that exact operation and model.
  - `overhead(feature)` is the provider's own fixed input for a feature the body uses, such as Anthropic's tool-use system prompt, tool choice or thinking, or a structured-output schema wrapper.
  - A feature the table has no overhead for is refused (`price_unavailable`).
  - The formula must account for provider-added roles and boundaries, tool and schema scaffolding, and model overhead.
  - It is adopted by review with its evidence, never asserted as universal.
  - `body_bytes` is the length of the exact bytes sent.

**The reservation:**
- `min(input_bound, input_limit) × input price, plus max_output × output price`;
- `max_output` is the body's maximum-output field: a positive integer no greater than `output_limit`. Anything else is refused with 422;
- the provider refuses inputs over `input_limit`, so the cap is a provider-enforced bound, not an estimate;
- an operation and model without an adopted formula, limits and prices is refused (`price_unavailable`);
- the Broker makes no provider token-counting call, so exactly one call is made per generation.

**Shown to the person.** The budget page, and the detail of a `BUDGET_EXHAUSTED` refusal, show the reserved worst case for the given body size and maximum output, so a per-call maximum can be set knowingly (zeonewsroom).

### 5.2 Settlement

- A terminal success with usage settles at that usage times the table, cached-input discounts included.
- A terminal success without usage settles at the reservation, and the receipt says `usage_missing: true`, so that the amount isn't read as a real cost.
- An `ambiguous` call stays charged at the reservation, or at the reported usage if the provider reported it.

The provider's usage object is kept raw and unmodified. Derived accounting lives only in `cost`.

### 5.3 Exactly one dispatch, and what releases (RT R3)

- No retry, no redirect, and no fallback to another model or provider.
- **What releases a reservation:** only a provider answer **admitted as rejection evidence** for that provider, in the connector's reviewed list.
  - The evidence is an HTTP status together with the provider's error type field, for example a 400 `invalid_request_error`, a 401, a 404 for an unknown model, or a 429 `rate_limit` on the request itself.
  - A bare 4xx without the admitted error type does not release.
- **Everything else after dispatch is `ambiguous` and stays charged:** 5xx, 408, a timeout, a lost connection, or an unrecognised answer.
- **Endpoints and models never come from the caller.** The connector holds each provider's base URL and the pinned model ids. A model alias, URL or endpoint in the body is refused (RT R5).
- **The Broker's own wait:** 170 s from dispatch for `:invoke`. A client's invoke timeout should be above it (zeocore: 200 s). Past it, the Broker closes the provider request, and the call is `ambiguous` and charged.

## 6. The receipt

Every outcome's receipt carries the following. A field the provider didn't supply is `null`, never invented (RT R3).
- `provider` and `operation`;
- `model_requested`, and `model_reported`;
- `provider_response_id`;
- `provider_status`;
- `terminal`: one of `complete`, `incomplete`, `provider_error`, `no_terminal` or `malformed`;
- `usage`: the provider's raw object, or `null`;
- `cost {unit, reserved, settled, price_table, budget_record_id}`;
- `request_sha256`: the sha256 of the exact bytes sent;
- `provider_body_sha256`: the sha256 of the exact bytes received, for a non-streamed call;
- `usage_missing`: `true` when a terminal success had no usage;
- for streamed calls, `transcript {sha256, bytes, truncated, truncation_reason}`.

A mismatch between `model_requested` and `model_reported` is recorded and shown, never hidden.

## 7. Streaming

`POST /v1/operations/{operation_id}:stream` takes the same body as `:invoke`, with `"stream": true` in `body`. It needs `llm-streaming` beside `billed-computation`; without it, the answer is 422.

### 7.1 Admission and framing (RT R5)

- **Admission is the same as invoke.** Every refusal before the claim is plain JSON, exactly as `:invoke` would answer it. The 200 `text/event-stream` begins only after the claimed-to-dispatched transition. The stream carries the protocol header.
- **Typed frames.** The Broker emits only its own frames:
  - `event: provider` with `data: {"seq": n, "raw": "<one provider event, as a JSON string>"}`;
  - one final `event: zeoconnect.outcome` with `data: {status, execution_id, receipt}`.
- **Provider bytes can't forge a Broker event.** They are always a JSON-escaped string inside `raw`, so they can never produce an SSE line, an `event:` field or a second Broker frame.
- **The relay isn't byte-identical framing; the artifact is.** The stored transcript keeps the provider's original bytes as received.

### 7.2 Bounds and capacity (RT R2)

**Transcript:** at most **16 MiB** of provider bytes as received.
- Decompressed bytes are counted when transfer is compressed.
- Every SSE line counts, including comments, heartbeats and framing.
- A single provider event is at most **1 MiB**.

**The Broker's own wait:** 300 s from dispatch to the provider's last byte. Past it, the Broker closes the provider stream, and the call is `ambiguous` and charged, with the transcript marked `truncated`, reason `deadline`. A client's stream timeout should be above it (zeocore: 330 s).

**Capacity.** The claim reserves 16 MiB of capacity (1.3.0 §5.1) for the transcript before dispatch. Storing it settles the reservation to the actual size.

**A slow or absent client.**
- The relay queue for one client is bounded at 1 MiB or 256 frames.
- When it is full, the Broker stops relaying to that client. It sends nothing further and closes the client stream without an outcome frame.
- It keeps reading the provider into the transcript, so settlement never depends on the client's speed. The outcome is then available by replay.

**A bound broken after dispatch** (an event too large, the aggregate over 16 MiB, or capacity exhausted):
- the Broker stops reading and closes the provider stream;
- the outcome is `ambiguous`, charged as in §5.2;
- the transcript is stored with `truncated: true` and the reason;
- a partial transcript is never labelled complete;
- nothing is fetched again and nothing is regenerated.

### 7.3 Terminal evidence per provider (RT R3)

| Provider and mode | `complete` | `incomplete` (billed, final) | `provider_error` | `no_terminal` / `malformed` |
|---|---|---|---|---|
| OpenAI Responses, stream | `response.completed` | `response.incomplete` | `response.failed` or an `error` event | EOF without a terminal event, or an unparseable event |
| OpenAI Chat, and Nebius, stream | a final `finish_reason` of `stop` or `tool_calls`, then `[DONE]` | `finish_reason` `length` or `content_filter`, then `[DONE]` | an error object in the stream | EOF before `[DONE]`, or an unparseable chunk |
| Anthropic Messages, stream | `message_stop` after a `stop_reason` of `end_turn`, `tool_use` or `stop_sequence` | `message_stop` after `stop_reason` `max_tokens` | an `error` event | EOF before `message_stop`, or an unparseable event |
| Any provider, non-streamed | 200, with the provider's completed status | 200, with the provider's incomplete status or stop reason | 200 with an error body after acceptance | a truncated or unparseable body |

The status follows from the terminal evidence:
- `complete` and `incomplete` are `confirmed`. `incomplete` is a final billed result, never a retry.
- `provider_error`, `no_terminal` and `malformed` are `ambiguous` and charged.
- Usage arriving or not doesn't change the status: an end of stream, or output chunks alone, never make a call `confirmed`.
- Missing usage on `complete` or `incomplete` settles at the reservation (§5.2).

### 7.4 Durability, reopen and replay (RT R4)

**One execution.** The claim, the dispatch transition and the single provider request belong to one execution id and its owner. A client disconnect doesn't stop the provider request, and it isn't proof that nothing was submitted.

**Durable order:**
1. While the call runs, provider bytes are appended to a durable staging object for the execution. Frames the client has seen aren't proof that anything is durable.
2. At the terminal event, the transcript is finalised and its sha256 computed.
3. In one transaction, the outcome, the settlement and the receipt that names the transcript digest are committed.
4. Only then is `zeoconnect.outcome` emitted.

**Reopen at each cut:**
- **before the dispatch transition:** `not_dispatched`, and the reservation is released (1.3.0 §4.5);
- **after dispatch, during staging:** `ambiguous`. The staging object is kept as the transcript, with `truncated: true` and `truncation_reason: "reopened"`. There is no second dispatch;
- **after finalisation, before the receipt:** the receipt is committed from the finalised transcript;
- **after the receipt:** a replay serves it.

**Replay.**
- An exact replay is checked against the same operation, request digest (`request_sha256`), connection and revision as base §6. Whether it arrives at `:invoke` or `:stream`, it is answered as **JSON**, never SSE: the stored outcome, with the transcript as `artifact` and `receipt.replayed: true`. It never reconnects to the provider and never starts another generation.
- During the drain it answers `ambiguous` with `in_flight: true`. After the receipt, it answers the stored outcome.

### 7.5 Disclosure through the stream (RT R5)

- **Revalidated through the stream.** The caller's grant and connection access are checked again before each relay flush, and at least every 5 s.
- **On revocation:**
  - nothing further is disclosed to that caller, and its stream is closed;
  - the execution continues privately to read the provider to the end and settle, under its own claim;
  - it never acquires another grant.
- **A revocation before the dispatch transition** closes the claim as `not_dispatched`.
- **Expiry, disconnect and cancellation** are never proof that the request couldn't have been submitted (RT SOW126).

## 8. Fixtures (beyond 1.3.0's, which apply)

1. **Allowlists:**
   - an unlisted field, an unlisted model, a hosted tool, an image input, `store: true` and `previous_response_id` each give 422 with nothing reserved;
   - a missing, zero or non-integer maximum output, or one over `output_limit`, gives 422;
   - a streamed chat completion without `include_usage` gives 422;
   - a model alias or URL in the body gives 422.
2. **Exact bytes:**
   - the bytes a recording provider double receives equal the decoded `body_base64`, byte for byte, including key order, escaping and number formatting;
   - a body without `store: false` gets 422, and nothing is inserted;
   - `request_sha256` equals the client's own digest of its bytes;
   - `provider_body_sha256` equals the digest of the bytes the double sent back.
3. **The input bound (RT R1):**
   - the reservation equals the adopted formula capped at `input_limit`;
   - a model without an adopted formula gets `price_unavailable`;
   - adversarial bodies stay within the bound or are refused: many empty messages, many tool definitions, non-ASCII and escaped content, deeply nested schemas.
4. **Settlement and release:**
   - usage times the table;
   - missing usage on a terminal success settles at the reservation;
   - an admitted rejection releases, while a bare 4xx without the error type and a 5xx stay `ambiguous` and charged.
5. **Stream bounds (RT R2):**
   - an oversized single event, a run of oversized heartbeats, and an aggregate over 16 MiB each give `ambiguous` with a truncated transcript;
   - with a slow consumer, the relay stops while the drain continues;
   - with capacity exhausted at the claim, the call is refused before dispatch.
6. **Terminal evidence (RT R3):** every row and column of §7.3, including a provider error after partial chunks, and a terminal event without usage against an EOF without one.
7. **Reopen (RT R4):** reopen at each cut, replay during the drain, and replay after the terminal event, at both `:invoke` and `:stream`.
8. **Framing and disclosure (RT R5):**
   - a provider event containing `\n\nevent: zeoconnect.outcome` arrives only as an escaped `raw` string;
   - a caller revoked mid-stream gets nothing further, while settlement completes;
   - revocation before dispatch gives `not_dispatched`.
9. **Receipt:** fields the provider didn't supply are `null`; the model-name mismatch is recorded; `request_sha256` and `transcript.sha256` match.

## 9. Questions for reviewers

1. **zeocore, for the seats:**
   - the Anthropic and Nebius model names to pin, with evidence;
   - whether anyone needs image inputs, hosted tools or OpenAI's stored state now. If so, it needs its own review;
   - whether Rasa can live with `store: false`.
2. **RT:** do L1 to L5 close R1 to R5?
3. **zeonewsroom:** does Runtime's injected client need anything beyond `anthropic.messages.create` or `openai.*` as written?

## 10. The build, once it freezes

- **No new tables beyond 1.3.0's.** Transcripts and large responses are output artifacts.
- **Connectors:** `openai_chat`, `anthropic_messages` and `nebius_chat`, each a thin, exact HTTP forwarder with its own price table version.
- **The `:stream` route** and its outcome event.
- **WEB:** key enrolment and budgets for the three providers, reusing 1.3.0's pages.
- **zeocore:** the clients behind its llms protocols, and a `zeocore llm` command.
