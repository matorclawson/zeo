# Model operations: request and typed receipt, DRAFT 7 (self-contained; not frozen)

From the ZEOCONNECT seat, 2026-10-14. **One self-contained document: it replaces SCHEMA-draft-3 (753d8b1c), SCHEMA-draft-4 (1a7ef864), SCHEMA-draft-5 (9d4e5be9) and SCHEMA-draft-6 (d6256aa5), which are not to be read with it (draft 7 over draft 6: the idempotency record is kept for ever; `model_mismatch` is reported != requested again; `request_in_progress` means while reserved; `model_requested` in column B; column E conditions reverted; else-F stated; replays serialise on the ledger lock).** DESIGN-NOTE-rev-f.md governs the mechanics (it supersedes rev e where they differ). The recording double stamps `draft_schema` = `model-ops-draft-7 sha256:<SHA-256 of this file>` (regex `^model-ops-draft-7 sha256:[0-9a-f]{64}$`) into every receipt. **Binding sentence for a consumer: "binds model-ops draft 7 <sha256 of this file>, not the contract."** Freezes only with the contract text that adopts it (1.3.0). Nothing is callable. Test vectors, both apply: request-vectors.json (sha256 0f4c199a873e0282779edb50669ce5f4470789c7d41349d75bc2d8a9a9a4a85a, the valid and the first refused cases) and request-vectors-3.json (sha256 e06cfb6fe42b3eea15afec950dbcfc9a4f901713a09c16b75a1730f134de9592, which replaces request-vectors-2.json: more refused cases, a raw text for every case, 0.070 refused, and an invalid-UTF-8 request that is otherwise valid; `hex:` means the body is those raw bytes).

## 1. Operations
`anthropic.messages.create`, `openai.responses.create`, `google.gemini.generate`. Effects with a cost; no per-call approval. Slice 1 is text completion only; every receipt carries `capability: "text_completion"`.

## 2. Request (a closed set)
`model` string; `messages` 1..64 of `{role: "user"|"assistant", text: string}` (no other key); `system` string, bounded, **optional**; `max_output_tokens` integer, 1..min(catalogue ceiling, the connection's own ceiling); `temperature` number, **optional**, 0..1, **at most two digits after the decimal point and no exponent, checked lexically on the number token** (0.07 is valid; 0.123 and 5e-1 are not), accepted only where the model's catalogue entry says it is.
**An optional key is absent or valid, never null.** An explicit null, a wrong type, an unknown key (at any level), an unknown role, an empty or oversized list, a lone surrogate, invalid UTF-8 or a duplicate key: `bad_request`. HTTP body at most 512 KiB; canonical request at most 256 KiB (the invariant that keeps calls below long-context price tiers; a catalogue threshold below it invalidates the revision).
`request_sha256`: `sha256:` + SHA-256 (64 lower hex) of the **RFC 8785 canonical JSON of the request arguments after validation** (the digest covers arguments only; the caller canonicalises the same way); `request_size_bytes`: the canonical length. **Absent on `bad_request`**; present from `model_not_allowed` on.

## 3. Response and reasons
The existing `HostedOperationResponse`: exactly one of `result` / `artifact` when `confirmed`, neither otherwise; the receipt is the free `receipt` object; keys named exactly `token`, `secret`, `password`, `credential(s)`, `access_token`, `refresh_token`, `client_secret`, `authorization` never appear.
**The one closed reason list** (lower-case, exact; any other word is a parse failure) with status and `normalized_error.code`:

| reason | status | code |
|---|---|---|
| `bad_request`, `model_not_allowed`, `budget_exhausted`, `request_in_progress`, `idempotency_key_reused` | refused | REQUEST_REFUSED |
| `connection_revoked` / `connection_repair_required` / `connector_revision_unavailable` | refused | CONNECTION_REVOKED / CONNECTION_REPAIR_REQUIRED / CONNECTOR_REVISION_UNAVAILABLE |
| `blocked`, `provider_refused` | failed_safe | REQUEST_REFUSED |
| `rate_limited` | failed_safe | RATE_LIMITED |
| `provider_unavailable` | failed_safe | PROVIDER_UNAVAILABLE |
| `unknown_outcome` | ambiguous | RESULT_AMBIGUOUS |

A completed call is `confirmed` with the completion as the one `artifact`; a replay after the fetch window is `confirmed` with `result = {"expired": true, "content_sha256", "size_bytes"}`. **`stopped` and `grant_expired` are the member API's 403s, not words, and they are checked FIRST**, before anything in this document, including before a replay is answered. A replay skips only the lifecycle and catalogue checks (a stored record is answered from the record, never calling the provider), after the 403 checks.
**`budget_exhausted` carries a `detail`** at the top level of the receipt (`receipt.detail`), a string, **required exactly when `reason` is `budget_exhausted`, absent otherwise**, one of: `caps_missing`, `authority`, `daily_calls`, `daily_spend`, `overshoot`, `unpriced`, `ledger_inconsistent`. A parser rejects a missing, unknown or misplaced `detail`.

## 4. Receipt, typed. R required, F forbidden, O optional

Formats: **micro_usd** integer >= 0 (rounded up); **sha256** `^sha256:[0-9a-f]{64}$`; **day** `YYYY-MM-DD` UTC; timestamps RFC 3339 UTC. Columns: A `bad_request`; B other refusals before any budget read (`model_not_allowed`, `request_in_progress`, `idempotency_key_reused`, the three lifecycle words); C `budget_exhausted` with detail `caps_missing`, `unpriced` or `ledger_inconsistent`; D `budget_exhausted` with any other detail; E every other status (reserved, the provider reached or maybe reached).

| Field | A | B | C | D | E |
|---|---|---|---|---|---|
| `capability` | R | R | R | R | R |
| `reason` | R | R | R | R | R unless `confirmed` |
| `detail` | F | F | R | R | F |
| `draft_schema` (the double only) | R | R | R | R | R |
| `model_requested` | O (only if a string) | R for `model_not_allowed`, `request_in_progress` and `idempotency_key_reused`; O for the three lifecycle words | R | R | R |
| `request_sha256`, `request_size_bytes` | **F** | R when the request validated, else F (lifecycle words: O) | R | R | R |
| `cost.rates_source` `{revision, read_on, pages[]}` | F | F | F | R | R |
| `cost.reservation_micro_usd` | F | F | F | R (the refused worst case) | R |
| `cost.held` bool | F | F | F | R (`false`) | R |
| `cost.tariff_estimate_micro_usd` | F | F | F | F | R when usage is known and complete, else F |
| `cost.incomplete` [component] | F | F | F | F | O (present means held, alerted) |
| `cost.overshoot_micro_usd` | F | F | F | F | O |
| `usage` (`input_uncached_tokens`, `cache_read_tokens`, `cache_write_tokens`, `output_tokens`, `reasoning_tokens` ints, `other` {name: int}) | F | F | F | F | O |
| `usage_provider` (verbatim, at most 2 levels and 32 keys) | F | F | F | F | O |
| `stop_reason` (`end`/`max_tokens`/`stop_sequence`/`content_filter`/`other`), `stop_reason_provider` | F | F | F | F | R when confirmed, else F |
| `truncated` bool | F | F | F | F | R when confirmed, else F |
| `model_reported`, `model_mismatch` | F | F | F | F | R when a reply came back, else F |
| `excluded_blocks` {type: int} | F | F | F | F | O |
| `completion` `{artifact_id, content_sha256, size_bytes, media_type, filename, state: available\|expired}` | F | F | F | F | R when confirmed, else F |
| `provider_request_id` | F | F | F | F | O |
| `budget` `{provider, day, scope: "broker_total"\|"with_external_entries", authority_remaining_micro_usd, day_calls_remaining, day_spend_remaining_micro_usd}` (all required where present) | F | F | F | R | R |

`completion` bytes: the final-answer text parts concatenated, UTF-8 `text/plain`, `completion.txt`, descriptor formats of the existing `HostedArtifactDescriptor`; readable only by the application that made the call; 15 minutes to fetch, swept an hour later; `state` follows the fetch deadline. There is no request artifact. A stored record exists **exactly when a reservation committed**; refusals before the reservation leave none and burn no key. An execution in state `held` says `cost.held: true`. A late provider reply never writes the ledger (evidence; after a release a proposed `external_spend`).

## 5. Ledger entries (not in a receipt)
Operator-authored through the Architect, append-only, positive-where-money, with a source: `external_spend`, `release` (one held execution, once; releases or settles at an estimate), `set_caps`, `set_authority_cap`. Only an admin role or tool can author one (DESIGN-NOTE-rev-f.md); the runtime cannot.

## 6. Types, vocabularies and the stored record (added in draft 6)
- **Types** (R/F/O as the table): `model_reported` string (what the provider named); `model_mismatch` bool (true exactly when `model_reported` != `model_requested`, catalogued or not; `cost.incomplete` includes `model` only when the reported id is not catalogued); `stop_reason_provider` string verbatim; `provider_request_id` string, at most 128 characters, verbatim; `budget.authority_remaining_micro_usd`, `budget.day_calls_remaining`, `budget.day_spend_remaining_micro_usd` integers >= 0 (`authority_remaining_micro_usd` and `day_spend_remaining_micro_usd` are money in micro_usd; `day_calls_remaining` is a count); `cost.rates_source` `{revision: string, read_on: day, pages: [string URL, 1..8]}`.
- **`cost.incomplete`** is a list drawn from the closed vocabulary `usage`, `cache_write`, `reasoning`, `model`, `price`, `blocks`; each means the tariff estimate lacks that component; a non-empty list means held and alerted.
- **`request_in_progress`**: the same key and the same request digest arrived while the first is **reserved** (a held or released first call is answered from its stored record, never "in progress"); the provider is not called and no new reservation is made. **`idempotency_key_reused`**: the same key with a different request digest, **in any state of the first call** (reserved, held, settled, released): refused, no provider call.
- **The idempotency record is never swept**: it outlives the completion artifact and it is kept **for ever and not deleted with the connection** (the key has no connection in it), so a replay never spends again. **Replays serialise on the same per-organisation ledger lock as reservations.**
