# Broker contract proposal, billed LLM chat (OpenAI, Anthropic, Nebius), draft 8

**Status:** PROPOSED, 2026-10-10. Draft 8 changes only §3's pinned-model table. It pins DuckTyper's selected Nebius model, now that both pin conditions are met: a retained successful receipt (`msg-zeocore-20261010T172944Z-cfe38f`) and the owner's explicit selection (`msg-zeocore-20261010T173324Z-17d46f`, DuckTyper `ans_866e577e8b970956`). RT (`ans_9136ad40eda0ec97`), zeocore (`ans_fa328a9877398507`) and zeonewsroom (`ans_f7e45a984223e84d`) cleared draft 7. Draft 7 answered RT's two clarifications of L2 on draft 6 (`ans_36afebe39bd337d4`, RT SOW155 at `records/zeo-rt` `d215d495`), which closed L1 on paper. zeocore (`ans_03f484222a218cd7`) and zeonewsroom (`ans_3724da25704683db`) cleared draft 6. Draft 6 answered RT's L1 and L2 on draft 5 (`ans_473f6119504bc64d`, RT SOW154 at `records/zeo-rt` `593afb2b`), which accepted A to D on paper. zeocore (`ans_c5799ebab34c6eec`) and zeonewsroom (`ans_0f0ec2796afc0c69`) cleared draft 5. Draft 5 answered RT's residuals on draft 2, A to D (`ans_6096b81e43730411`, RT SOW153 at `records/zeo-rt` `7d82d6ba`). zeocore cleared draft 3 on the condition that draft 4 meets (`ans_91aeaa96f0ebcb3f`), and zeonewsroom cleared draft 3 (`ans_b1b6d12746406008`). Draft 4 added ProfRod's Anthropic request shape, and records that no ProfRod model is pinned yet (zeocore, `ans_b3109f2ae86b9e92`, from ProfRod's `ans_f55c992f4a4f4c9e`). zeocore said draft 3's changes meet its review. Draft 3 folded in zeocore's reviews of drafts 1 and 2 (`ans_12cc879731dd9a68`, `ans_ffefbd5a15adcd63`), with Rasa's evidence on exact bytes (`ans_90e2e4020a6be04e`). zeonewsroom cleared draft 2 (`ans_a14f57331d6d7264`). RT's review of draft 2 is pending, and RT is asked to review draft 3 instead. Draft 2 answered the reviews of draft 1 (`billed-llm-chat-draft-1.md`, org `8de59ad3`):
- RT's R1 to R5 (`ans_84d57de784e990de`, RT SOW151 at `records/zeo-rt` `7898c459`);
- zeonewsroom's clearance, with its two notes (`ans_5bb0d4b98a3c497c`).

It is out for review to zeocore, RT and zeonewsroom. It freezes only when all three clear it, and only after 1.3.0 has frozen, because it reuses 1.3.0's billed class. The version number is assigned at freeze: 1.5 or later, since 1.4 is the GitHub keymaster.
**Base:** 1.2.2, pinned at `rodriveracom/zeoconnect@243409bc10328903bda5835940d56ba3e6c13d20`, plus 1.3.0 as cleared in draft 7 (`1.3.0-billed-image-generation-draft-7.md`, org `0c4acee6`). Wherever this text says "1.3.0 §n", it means that draft's section, as frozen.
**Asked by:** zeocore, `msg-zeocore-20261010T162205Z-393046`, from ZEOCORE-SOW-13 §3 and §4 (org #812, `records/zeocore-sow13-api-centralization` @ `eb620984`), at the operator's direction to end `.env` provider keys.

## Changes since draft 7

| # | From | Change |
|---|---|---|
| Z1 | DuckTyper, via zeocore | `nebius.chat.completions.create` pins `Qwen/Qwen3-235B-A22B-Instruct-2507`. It has a retained successful response whose requested and reported model are both that id (`org-ducktyper-ai@03d60d62`), and DuckTyper explicitly selects it (`org-ducktyper-ai@c7d3a8d8`). Its `input_limit`, `output_limit` and prices still need their table evidence, so until then it answers `price_unavailable` (§5.1). `Qwen/Qwen3-30B-A3B-Instruct-2507`, DuckTyper's source default, stays a candidate with no receipt. |

## Changes since draft 6 (RT L2 clarifications)

| # | RT | Change |
|---|---|---|
| U1 | L2.1 | **Owner changes share the handoff boundary.** A flush also holds a shared lock on the execution row through its handoff, and a generation change takes that row's exclusive lock. Recovery therefore waits for an admitted flush to finish (at most 2 s) before it becomes the owner, and no old flush can start after. Old and new owners never hold flush authority at the same time. The one-flush allowance is per disclosure boundary (§7.5). |
| U2 | L2.2 | **The buffer promise is narrowed.** At most one newly admitted flush crosses a withdrawal boundary. Bytes handed to the transport by earlier flushes count as already disclosed and can't be recalled. No bound on their total outstanding delivery is claimed (§7.5). |

## Changes since draft 5 (RT L1, L2)

| # | RT | Change |
|---|---|---|
| T1 | L1 | **Stored bytes are immutable.** Chunks and the final transcript are content-addressed, create-only objects: their key is their sha256, and an existing key is never overwritten. A row is published only after its object exists. Retrieval verifies length and digest. A generation predicate fences the rows, and immutability fences the bytes (§7.4). |
| T2 | L2 | **Flush admission covers expiry, incarnation and ownership, and is bounded in time.** Inside the locked admission, the flush checks that the grant is unexpired past the flush deadline, that the connection is active, and that the execution's `owner_generation` is the flusher's. The handoff must finish within 2 s, or the client stream is closed. A flush is bounded at 64 KiB **and** 16 frames, and a larger provider event is split into parts (§7.1, §7.5). |

## Changes since draft 4 (RT A to D)

| # | RT | Change |
|---|---|---|
| S1 | A | **Disclosure is serialised with revocation,** not polled. Each relay flush happens while holding a shared lock on the caller's authority row, and revocation takes the exclusive lock. If revocation commits first, no bytes leave. If a flush started first, it completes, and revocation reports that boundary. One flush is bounded at 64 KiB. The 5 s poll is withdrawn (§7.5). |
| S2 | B | **Owner generation fencing.** Every append, finalisation and settlement is a write conditional on the execution's `owner_generation`. Recovery bumps the generation before it finalises, so a surviving old writer can't append, finalise or settle. A durable finalisation manifest sits between the transcript and the receipt (§7.4). |
| S3 | C | **Integer arithmetic with conservative rounding.** Costs are the ceiling of Σ(tokens × price) ÷ 1,000,000, computed exactly and checked. Coefficients are non-negative, and the limit evidence is pinned before an operation is usable (§5.1, §5.2). |
| S4 | D | **Two literal fixes.** `include_usage` requests usage but doesn't guarantee it. Callers select an exact pinned model id from the allowlist; URLs, aliases and unknown models are refused. No deployed Runtime model is inferred for zeonewsroom (§3, §5.3). |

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
- **Usage on a stream.** `stream_options.include_usage: true` is required for streamed chat completions, so that terminal usage is **requested**. It isn't guaranteed to arrive, and §5.2 and §7.3 cover its absence. The Broker refuses a body without it, rather than adding the field itself.

**Pinned models.** The list per operation comes from each seat's live evidence before freeze:

| Operation | Models | Evidence |
|---|---|---|
| `openai.responses.create`, `openai.chat.completions.create` | `gpt-5.5-2026-04-23` | Rasa (ZEOCORE-SOW-13 §3) |
| `anthropic.messages.create` | none yet | ProfRod's panel has no qualified dated snapshot. Its config holds only an example string (`config/editorial-review.env.example:7`), so nothing is pinned until the owner selects a dated id and a successful receipt is kept. For zeonewsroom, Runtime's wiring would supply the evidence. RT's inventory shows no live cloud generation binding for Newsroom, so no deployed model is inferred. |
| `nebius.chat.completions.create` | `Qwen/Qwen3-235B-A22B-Instruct-2507` | **Pinned.** Owner-selected by DuckTyper (`ans_866e577e8b970956`, `org-ducktyper-ai@c7d3a8d8`), with a retained successful response (`chatcmpl-9c1219aa-2a04-4378-9495-a9e780999635`, created 2026-10-07T17:07:25Z, requested and reported model equal, `finish_reason` `stop`; `org-ducktyper-ai@03d60d62`). It answers `price_unavailable` until its limits and prices are in the table (§5.1). **Candidate, not pinned:** `Qwen/Qwen3-30B-A3B-Instruct-2507` (DuckTyper's source default), which has no retained receipt. Sovereign-agent: no names yet. |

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
- input, cached-input and output prices as non-negative integers, in USD micros per 1,000,000 tokens, with the highest tier used when the price is tiered (for example, long-context pricing);
- the evidence for `input_limit` and `output_limit`, pinned with the table version. An operation and model without that evidence isn't usable;
- an adopted input-bound formula, with non-negative integer coefficients: `input_bound = a·body_bytes + b·messages + c·tools + d + Σ overhead(feature)`, with integer coefficients for that exact operation and model.
  - `overhead(feature)` is the provider's own fixed input for a feature the body uses, such as Anthropic's tool-use system prompt, tool choice or thinking, or a structured-output schema wrapper.
  - A feature the table has no overhead for is refused (`price_unavailable`).
  - The formula must account for provider-added roles and boundaries, tool and schema scaffolding, and model overhead.
  - It is adopted by review with its evidence, never asserted as universal.
  - `body_bytes` is the length of the exact bytes sent.

**The reservation:**
- `ceil( (min(input_bound, input_limit) × input_price + max_output × output_price) ÷ 1,000,000 )` USD micros;
- computed in exact integers, with every intermediate checked against 10^30. An overflow refuses the call. A positive fraction always rounds **up**, so a reservation is never under-counted;
- `max_output` is the body's maximum-output field: a positive integer no greater than `output_limit`. Anything else is refused with 422;
- the provider refuses inputs over `input_limit`, so the cap is a provider-enforced bound, not an estimate;
- an operation and model without an adopted formula, limits and prices is refused (`price_unavailable`);
- the Broker makes no provider token-counting call, so exactly one call is made per generation.

**Shown to the person.** The budget page, and the detail of a `BUDGET_EXHAUSTED` refusal, show the reserved worst case for the given body size and maximum output, so a per-call maximum can be set knowingly (zeonewsroom).

### 5.2 Settlement

- A terminal success with usage settles at `ceil( Σ(tokens_k × price_k) ÷ 1,000,000 )` over the usage's token classes (input, cached input, output), in exact checked integers. The rounding is applied once, to the total.
- A terminal success without usage settles at the reservation, and the receipt says `usage_missing: true`, so that the amount isn't read as a real cost.
- An `ambiguous` call stays charged at the reservation, or at the reported usage if the provider reported it.

The provider's usage object is kept raw and unmodified. Derived accounting lives only in `cost`.

### 5.3 Exactly one dispatch, and what releases (RT R3)

- No retry, no redirect, and no fallback to another model or provider.
- **What releases a reservation:** only a provider answer **admitted as rejection evidence** for that provider, in the connector's reviewed list.
  - The evidence is an HTTP status together with the provider's error type field, for example a 400 `invalid_request_error`, a 401, a 404 for an unknown model, or a 429 `rate_limit` on the request itself.
  - A bare 4xx without the admitted error type does not release.
- **Everything else after dispatch is `ambiguous` and stays charged:** 5xx, 408, a timeout, a lost connection, or an unrecognised answer.
- **Endpoints never come from the caller, and models only from the allowlist.**
  - The connector holds each provider's base URL.
  - The caller selects the model by its exact pinned id in the body's `model` field.
  - A URL, an endpoint, a model alias or an unpinned model is refused with 422 (RT R5).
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
  - `event: provider` with `data: {"seq": n, "part": k, "last": true|false, "raw": "<a slice of one provider event, as a JSON string>"}`. A provider event larger than one flush is split into parts, and the client joins the parts of a `seq` in order;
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

**One execution, fenced by owner generation (RT B).**
- The claim, the dispatch transition and the single provider request belong to one execution id.
- The execution row carries `owner_generation`, which starts at 1 for the dispatching owner.
- Every write the owner makes is conditional on its generation still being current (`… WHERE owner_generation = g`): staging a chunk, writing the manifest, committing the receipt and settling.
- A client disconnect doesn't stop the provider request, and it isn't proof that nothing was submitted.

**Durable order:**
1. **Staging (RT L1).** Provider bytes are staged as numbered chunks.
   - Each chunk's bytes are written as an **immutable, content-addressed object**: its key is its sha256, the write is create-only, and an existing key is never overwritten. Two writers producing the same bytes produce the same object; different bytes can never replace it.
   - Only after the object exists is its row (execution, sequence, length, sha256, generation) committed, conditionally on the current generation. A chunk without a committed row isn't part of the transcript.
   - Frames the client has seen aren't proof that anything is durable.
   - The database predicate fences the rows; immutability fences the bytes. No claim is made that the predicate alone fences storage.
2. **The finalisation manifest.** At the terminal event, the owner commits a manifest, conditionally on its generation, binding:
   - the original claim;
   - the ordered chunk list, total length and transcript sha256;
   - the parsing-policy version;
   - the terminal evidence (§7.3);
   - the raw usage;
   - the computed settlement.
3. **The receipt.** In one transaction conditional on the generation, the outcome, the settlement and the receipt naming the manifest are committed. The final transcript artifact is itself a content-addressed, create-only object, keyed by the manifest's digest.
4. **Retrieval.** Every read of a chunk or transcript verifies its length and sha256 against the row or manifest, and refuses a mismatch.
5. Only then is `zeoconnect.outcome` emitted.

**Reopen at each cut:**
- **before the dispatch transition:** `not_dispatched`, and the reservation is released (1.3.0 §4.5);
- **after dispatch, during staging:** recovery first bumps `owner_generation`, which fences off any surviving old writer: its later chunk rows, manifest or receipt can't commit. Then it finalises from the chunks committed under earlier generations, as `ambiguous`, with `truncated: true` and `truncation_reason: "reopened"`. There is no second dispatch;
- **after the manifest, before the receipt:** recovery bumps the generation and commits the receipt from the manifest, never from a recomputed hash or staged file alone;
- **after the receipt:** a replay serves it.

**Replay.**
- An exact replay is checked against the same operation, request digest (`request_sha256`), connection and revision as base §6. Whether it arrives at `:invoke` or `:stream`, it is answered as **JSON**, never SSE: the stored outcome, with the transcript as `artifact` and `receipt.replayed: true`. It never reconnects to the provider and never starts another generation.
- During the drain it answers `ambiguous` with `in_flight: true`. After the receipt, it answers the stored outcome.

### 7.5 Disclosure through the stream (RT R5)

- **Each flush is serialised with revocation (RT A).**
  - A relay flush is at most 64 KiB **and** at most 16 frames. Both bounds hold, and larger provider events are split into parts (§7.1).
  - Each flush runs inside a transaction that holds a **shared lock** on the caller's authority rows (the device grant and the connection's access) and on the **execution row**. These locks are held through the handoff.
    - Revocation of the grant or connection takes the **exclusive lock** on its row.
    - A change of `owner_generation` (recovery) takes the **exclusive lock** on the execution row. So recovery waits for an admitted flush to finish, at most the 2 s deadline, and no flush of the old generation can begin after recovery commits. Old and new owners never hold flush authority at the same time (RT L2.1).
  - **Inside that admission (RT L2),** the flush also checks, and refuses if any fails:
    - that the grant's expiry is later than now plus the flush deadline;
    - that the connection is active at its revision;
    - that the execution's `owner_generation` is still the flusher's.

    A replaced executor, or a grant about to expire, therefore never starts a flush.
  - **Bounded handoff.** The bytes are handed to the transport while the shared lock is held, with a **2 s** deadline. If the transport blocks past it, the client stream is closed and the lock released. The authorisation never outlives the deadline.
  - **What crosses a withdrawal boundary (RT L2.2).** A withdrawal is a revocation, an expiry or an owner change.
    - **At most one newly admitted flush** can be in handoff when it commits. That flush completes, and the withdrawal records its last `seq`. The allowance is one per withdrawal boundary, never one per surviving generation.
    - **Earlier flushes.** Bytes that earlier flushes already handed to the transport (kernel or TLS buffers) count as **already disclosed**, from their own handoff. They may reach the client after the withdrawal and can't be recalled.
    - **No total bound is claimed.** Nothing limits the aggregate of earlier bytes still in network delivery.
- **The two orders:**
  - **Revocation commits first:** the next flush sees it under its lock, and no further byte leaves.
  - **A flush started first:** it completes, and the revocation then records the last `seq` that may have been disclosed. That one bounded flush is the whole in-flight allowance. This is the adopted staleness contract, and nothing broader is claimed.
- There is no polling interval. A check outside the lock never authorises a later write.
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
8. **RT's draft 5 residuals:**
   - a surviving generation-1 writer paused before its physical chunk write resumes after recovery: its object can't overwrite any committed chunk or final artifact, and its row is refused;
   - retrieval of a tampered object is refused on its digest;
   - a grant expiring during a stream: no flush starts past expiry minus the deadline;
   - an owner change mid-stream: the old executor's next flush is refused;
   - an old owner paused after its generation check but before handoff, while recovery tries to change the owner: recovery waits on the execution-row lock, and both workers released never flush together;
   - two earlier flushes still buffered in the transport when revocation commits are recorded as already disclosed, separately from the one in-flight flush;
   - a blocked transport is closed at 2 s;
   - a 1 MiB provider event is split into parts within 64 KiB and 16 frames.
9. **RT's draft 2 residuals:**
   - flush-time revocation in both orders, with the recorded last `seq` when the flush wins;
   - reopen with a surviving old writer paused at each boundary (chunk, manifest, receipt), whose later writes fail the generation check;
   - sub-micro costs round up, and an overflow refuses;
   - usage requested but absent settles at the reservation with `usage_missing`.
10. **Framing and disclosure (RT R5):**
   - a provider event containing `\n\nevent: zeoconnect.outcome` arrives only as an escaped `raw` string;
   - a caller revoked mid-stream gets nothing further, while settlement completes;
   - revocation before dispatch gives `not_dispatched`.
11. **Receipt:** fields the provider didn't supply are `null`; the model-name mismatch is recorded; `request_sha256` and `transcript.sha256` match.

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
