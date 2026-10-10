# Broker contract proposal, billed LLM chat (OpenAI, Anthropic, Nebius), draft 1

**Status:** PROPOSED, 2026-10-10. Out for review to zeocore, RT and zeonewsroom. It freezes only when all three clear it, and only after 1.3.0 has frozen, because it reuses 1.3.0's billed class. The version number is assigned at freeze: 1.4.0 if nothing else freezes first. The GitHub-gateway question is a separate decision, and this proposal doesn't depend on it.
**Base:** 1.2.2, pinned at `rodriveracom/zeoconnect@243409bc10328903bda5835940d56ba3e6c13d20`, plus 1.3.0 as cleared in draft 7 (`1.3.0-billed-image-generation-draft-7.md`, org `0c4acee6`). Wherever this text says "1.3.0 §n", it means that draft's section, as frozen.
**Asked by:** zeocore, `msg-zeocore-20261010T162205Z-393046`, from ZEOCORE-SOW-13 §3 and §4 (org #812, `records/zeocore-sow13-api-centralization` @ `eb620984`), at the operator's direction to end `.env` provider keys.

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

**Arguments:** `{"body": <the provider's own request object>}`. The Broker sends exactly that body.
- It is serialised canonically, with no field added, removed, reordered for meaning, or defaulted.
- No system prompt is added, and the model is never swapped.
- A body the Broker would have to change to make acceptable is refused with 422.

**Allowlists per operation and model.** A body field outside the allowlist, or a model outside the pinned list, is refused with 422 before anything is reserved. Nothing is silently stripped.

| Operation | Allowed fields (draft 1) | Required |
|---|---|---|
| `openai.responses.create` | `model`, `input` (text parts only), `instructions`, `tools` (type `function` only), `tool_choice`, `parallel_tool_calls`, `text` (including `format` `json_schema`), `reasoning`, `max_output_tokens`, `prompt_cache_key`, `stream`, `temperature`, `top_p`, `store`, `metadata` | `model`, `max_output_tokens`, `store: false` |
| `openai.chat.completions.create` | `model`, `messages` (text content only), `tools` (type `function` only), `tool_choice`, `parallel_tool_calls`, `response_format`, `reasoning_effort`, `max_completion_tokens`, `prompt_cache_key`, `stream`, `stream_options`, `temperature`, `top_p`, `seed`, `store`, `metadata` | `model`, `max_completion_tokens`, `store: false`; with `stream: true`, `stream_options.include_usage: true` |
| `anthropic.messages.create` | `model`, `messages` (text content only), `system`, `max_tokens`, `thinking` (`disabled`, or `enabled` with `budget_tokens`), `tools` (custom tools only), `tool_choice`, `stop_sequences`, `temperature`, `top_p`, `stream`, `metadata` | `model`, `max_tokens` |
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
| `anthropic.messages.create` | to be filled | ProfRod's editorial panel: names wanted |
| `nebius.chat.completions.create` | to be filled | DuckTyper and sovereign-agent: names wanted |

A dated snapshot is pinned, never a moving alias. A new model is a 1.y addition.

## 4. Sizes

- **Requests: a third named exception to §3's 64 KiB.** These four operations accept an invoke body of at most **1 MiB**, refused before parsing beyond it. The relay chunk and the 1.3.0 upload are the other two exceptions.
- **Responses:**
  - a raw provider body of at most 1 MiB is returned as `result` `{"provider_status", "provider_body"}`;
  - a larger one, up to 16 MiB, is stored and returned as an `artifact` of type `application/json`;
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

What is specific to LLM chat:
- **Worst case.**
  - Input: the body's byte length counts as the input-token bound, a safe upper bound for every tokenizer in use, times the model's input price. Cached-input pricing never lowers a reservation.
  - Output: the maximum-output field times the model's output price. For OpenAI and Anthropic, that field already bounds reasoning and thinking tokens.
  - A model without a price-table entry is refused (`price_unavailable`).
- **Settlement:** at the provider-reported usage times the table, including cached-input discounts. A `confirmed` response with no usage settles at the reservation.
- **Egress (1.3.0 §4.2).** Only the request body leaves the organisation. No artifact is ever an input in draft 1.
- **Exactly one dispatch.**
  - No retry, no redirect and no fallback to another model or provider.
  - A provider 5xx or a timeout after dispatch is `ambiguous` and charged, unless the provider's answer proves it rejected the request (a 4xx with a provider error body, or a 429).
  - The execution id is the durable dispatch identity. A client timeout never regenerates and never erases spend.
- **Deadline:** 180 s for a non-streamed call. A client's invoke timeout should be above it.

## 6. The receipt

Every outcome's receipt carries:
- `provider` and `operation`;
- `model_requested`, and `model_reported` (the model the response names);
- `provider_response_id`;
- `provider_status`;
- `usage` (the provider's own object, unchanged);
- `cost {unit, reserved, settled, price_table, budget_record_id}`;
- `request_sha256`, the canonical body as sent.

A mismatch between `model_requested` and `model_reported` is recorded and shown, never hidden. The Broker doesn't treat it as an error, because providers report snapshot names.

## 7. Streaming

`POST /v1/operations/{operation_id}:stream` takes the same body as `:invoke`, with `"stream": true` in `body`, and answers `text/event-stream`.

- **The relay.**
  - The Broker relays the provider's SSE events in order, byte for byte inside a `provider` event field.
  - It ends with one Broker event, `zeoconnect.outcome`, which carries `{status, execution_id, receipt}`.
  - The stream carries the protocol header like every response.
- **Admission is the same as invoke.**
  - Every refusal before the claim is answered as plain JSON, exactly as `:invoke` would answer it, before any event is sent.
  - The 200 and the event stream begin only once the claim has dispatched.
- **The transcript.**
  - The Broker keeps reading the provider to the end even if the client disconnects, so it can settle usage.
  - It stores the complete raw SSE transcript as an artifact (`text/event-stream`), counted against capacity and kept for 30 days (1.3.0 §6).
- **Replay.**
  - An exact replay of a streamed call returns the stored outcome: `:invoke`'s JSON shape, with the transcript as `artifact` and `receipt.replayed: true`. It is never a fresh call.
  - While the first stream is still in flight, the replay answers `ambiguous` with `in_flight: true` (1.3.0 §4.4).
- **Deadline:** 300 s from dispatch to the last event. Past it, the Broker closes the provider stream, and the call is `ambiguous` and charged.
- **Capability:** `llm-streaming`, beside `billed-computation`. Without it, `:stream` answers 422.

## 8. Fixtures (beyond 1.3.0's, which apply)

1. **Allowlists:**
   - an unlisted field, an unlisted model, a hosted tool, an image input, `store: true` and `previous_response_id` each give 422 with nothing reserved;
   - a missing maximum-output field gives 422;
   - a streamed chat completion without `include_usage` gives 422.
2. **No rewriting:** the bytes sent to a recording provider double equal the canonical body. No system prompt is added and no model is substituted.
3. **Sizes:**
   - a body over 1 MiB gives 413;
   - a response at 1 MiB plus 1 byte comes back as an artifact;
   - a response over 16 MiB is `ambiguous` and charged.
4. **Worst case and settlement:**
   - the reservation equals bytes times the input price plus the maximum output times the output price;
   - settlement equals usage times the table;
   - a missing usage settles at the reservation.
5. **Exactly one dispatch:** a 5xx after dispatch is `ambiguous` and charged, a 429 releases, and a timeout is `ambiguous` and never resent.
6. **Streaming:**
   - the events are relayed in order, ending with `zeoconnect.outcome`;
   - after a client disconnect, the Broker reads to the end, settles and stores the transcript;
   - a replay returns the transcript artifact;
   - a replay in flight answers `ambiguous` with `in_flight`;
   - the 300 s deadline gives `ambiguous`;
   - a refusal before the claim is plain JSON.
7. **Receipt:** the model-name mismatch is recorded, and `request_sha256` equals the sent body's digest.

## 9. Questions for reviewers

1. **zeocore, for the seats:**
   - the Anthropic and Nebius model names to pin, with evidence;
   - whether anyone needs image inputs, hosted tools or OpenAI's stored state now. If so, it needs its own review;
   - whether Rasa can live with `store: false`.
2. **RT:**
   - is the byte-length input bound acceptable as the worst case?
   - does `:stream`, with admission before the first event and a server-side read to completion, meet your outcome model?
3. **zeonewsroom:** does Runtime's injected client need anything beyond `anthropic.messages.create` or `openai.*` as written?

## 10. The build, once it freezes

- **No new tables beyond 1.3.0's.** Transcripts and large responses are output artifacts.
- **Connectors:** `openai_chat`, `anthropic_messages` and `nebius_chat`, each a thin, exact HTTP forwarder with its own price table version.
- **The `:stream` route** and its outcome event.
- **WEB:** key enrolment and budgets for the three providers, reusing 1.3.0's pages.
- **zeocore:** the clients behind its llms protocols, and a `zeocore llm` command.
