# Model operations: request and typed receipt, DRAFT 11 (self-contained; not frozen)

From the ZEOCONNECT seat, 2026-10-14. **One self-contained document: it replaces every earlier draft (SCHEMA-draft-3 to SCHEMA-draft-10, the last being 74ea6056f5559e1f64c7a0fb7d32095a565c26a0faa16e7ca10282caa1c9d135), which are not to be read with it.** What draft 11 changes over draft 10: one sentence, the Broker-named-field rule in section 7 (one value-based rule). What draft 10 changed over draft 9: the integer rule is value-based and the Broker never emits an out-of-domain number (section 7); characters and whitespace are defined; section 7 no longer calls `usage_provider` "not verbatim"; `reason` is F on a confirmed receipt; the receipt fields zeocore holds are declared (`model_requested` 1..200, `budget.provider`, `provider_request_id` 1..128, `stop_reason_provider` 1..200, `replayed`); `usage_provider_omitted`; vectors-5 adds the alias and the edges. Earlier history: the idempotency record is kept for ever; `model_mismatch` is reported != requested; `request_in_progress` means while reserved; replays serialise on the ledger lock. DESIGN-NOTE-rev-f.md governs the mechanics (it supersedes rev e where they differ). The recording double stamps `draft_schema` = `model-ops-draft-11 sha256:<SHA-256 of this file>` (regex `^model-ops-draft-11 sha256:[0-9a-f]{64}$`) into every receipt. **Binding sentence for a consumer: "binds model-ops draft 11 <sha256 of this file>, not the contract."** Freezes only with the contract text that adopts it (1.3.0). Nothing is callable. Test vectors, both apply: request-vectors.json (sha256 0f4c199a873e0282779edb50669ce5f4470789c7d41349d75bc2d8a9a9a4a85a, the valid and the first refused cases) and request-vectors-5.json (sha256 1af60fe28860848bc5f24427face7ee749c5c7ba222ab4779e2053b7f6de1f98, which replaces request-vectors-2 to -4: everything vectors-4 had, plus the alias and the valid edges; `raw` is the exact body text, `hex:` means the body is those raw bytes).

## 1. Operations
`anthropic.messages.create`, `openai.responses.create`, `google.gemini.generate`. Effects with a cost; no per-call approval. Slice 1 is text completion only; every receipt carries `capability: "text_completion"`.

## 2. Request (a closed set)
`model` string matching `^[A-Za-z0-9][A-Za-z0-9._:-]{0,199}$` (an exact catalogued id; `latest`, `default` and ids ending `-latest` are never catalogued); `messages` 1..64 of `{role: "user"|"assistant", text: string}` (no other key; **`text` is 1..262144 code points and not only whitespace**); `system` string, 0..262144 code points, **optional**; `max_output_tokens` integer, 1..min(catalogue ceiling, the connection's own ceiling, 2^53-1); `temperature` number, **optional**, 0..1, **at most two digits after the decimal point and no exponent, checked lexically on the number token** (0.07 is valid; 0.123 and 5e-1 are not), accepted only where the model's catalogue entry says it is.
**Definitions:** a "character" is a Unicode code point (not a UTF-16 unit, not a byte); "whitespace" is exactly U+0009..U+000D, U+0020, U+0085, U+00A0, U+1680, U+2000..U+200A, U+2028, U+2029, U+202F, U+205F and U+3000 (the Unicode White_Space set; **U+001C..U+001F are not whitespace**); a text is refused when every code point is in that set. The 262144 maxima are dominated by the 256 KiB canonical cap below.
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
| `reason` | R | R | R | R | R unless `confirmed`, then **F** |
| `detail` | F | F | R | R | F |
| `draft_schema` (the double only) | R | R | R | R | R |
| `model_requested` (string 1..200) | O (only if a string of 1..200) | R for `model_not_allowed`, `request_in_progress` and `idempotency_key_reused`; O for the three lifecycle words | R | R | R |
| `request_sha256`, `request_size_bytes` | **F** | R when the request validated, else F (lifecycle words: O) | R | R | R |
| `cost.rates_source` `{revision, read_on, pages[]}` | F | F | F | R | R |
| `cost.reservation_micro_usd` | F | F | F | R (the refused worst case) | R |
| `cost.held` bool | F | F | F | R (`false`) | R |
| `cost.tariff_estimate_micro_usd` | F | F | F | F | R when usage is known and complete, else F |
| `cost.incomplete` [component] | F | F | F | F | O (present means held, alerted) |
| `cost.overshoot_micro_usd` | F | F | F | F | O |
| `usage` (`input_uncached_tokens`, `cache_read_tokens`, `cache_write_tokens`, `output_tokens`, `reasoning_tokens` ints, `other` {name: int}) | F | F | F | F | O |
| `usage_provider` (verbatim except as section 7 says; at most 2 levels and 32 keys; `null` inside it is provider data and allowed) | F | F | F | F | O |
| `usage_provider_omitted` bool (only ever `true`) | F | F | F | F | O (present exactly when the Broker left `usage_provider` out under section 7) |
| `replayed` bool (`true` exactly when the answer is from the stored record of an earlier call, else `false`) | F | F | F | F | R |
| `stop_reason` (`end`/`max_tokens`/`stop_sequence`/`content_filter`/`other`), `stop_reason_provider` | F | F | F | F | R when confirmed, else F |
| `truncated` bool | F | F | F | F | R when confirmed, else F |
| `model_reported`, `model_mismatch` | F | F | F | F | R when a reply came back, else F |
| `excluded_blocks` {type: int} | F | F | F | F | O |
| `completion` `{artifact_id, content_sha256, size_bytes, media_type, filename, state: available\|expired}` | F | F | F | F | R when confirmed, else F |
| `provider_request_id` (1..128) | F | F | F | F | O |
| `budget` `{provider (`anthropic`\|`openai`\|`google`), day, scope: "broker_total"\|"with_external_entries", authority_remaining_micro_usd, day_calls_remaining, day_spend_remaining_micro_usd}` (all required where present) | F | F | F | R | R |

`completion` bytes: the final-answer text parts concatenated, UTF-8 `text/plain`, `completion.txt`, descriptor formats of the existing `HostedArtifactDescriptor`; readable only by the application that made the call; 15 minutes to fetch, swept an hour later; `state` follows the fetch deadline. There is no request artifact. A stored record exists **exactly when a reservation committed**; refusals before the reservation leave none and burn no key. An execution in state `held` says `cost.held: true`. A late provider reply never writes the ledger (evidence; after a release a proposed `external_spend`).

## 5. Ledger entries (not in a receipt)
Operator-authored through the Architect, append-only, positive-where-money, with a source: `external_spend`, `release` (one held execution, once; releases or settles at an estimate), `set_caps`, `set_authority_cap`. Only an admin role or tool can author one (DESIGN-NOTE-rev-f.md); the runtime cannot.

## 6. Types, vocabularies and the stored record (added in draft 6)
- **Types** (R/F/O as the table): `model_reported` string (what the provider named); `model_mismatch` bool (true exactly when `model_reported` != `model_requested`, catalogued or not; `cost.incomplete` includes `model` only when the reported id is not catalogued); `stop_reason_provider` string verbatim; `provider_request_id` string, at most 128 characters, verbatim; `budget.authority_remaining_micro_usd`, `budget.day_calls_remaining`, `budget.day_spend_remaining_micro_usd` integers >= 0 (`authority_remaining_micro_usd` and `day_spend_remaining_micro_usd` are money in micro_usd; `day_calls_remaining` is a count); `cost.rates_source` `{revision: string, read_on: day, pages: [string URL, 1..8]}`.
- **`cost.incomplete`** is a list drawn from the closed vocabulary `usage`, `cache_write`, `reasoning`, `model`, `price`, `blocks`; each means the tariff estimate lacks that component; a non-empty list means held and alerted.
- **`request_in_progress`**: the same key and the same request digest arrived while the first is **reserved** (a held or released first call is answered from its stored record, never "in progress"); the provider is not called and no new reservation is made. **`idempotency_key_reused`**: the same key with a different request digest, **in any state of the first call** (reserved, held, settled, released): refused, no provider call.
- **The idempotency record is never swept**: it outlives the completion artifact and it is kept **for ever and not deleted with the connection** (the key has no connection in it), so a replay never spends again. **Replays serialise on the same per-organisation ledger lock as reservations.**

## 7. Bounds on receipt fields (added in draft 8, corrected in draft 10)
The Broker names and normalises most receipt fields; `usage_provider` carries the provider's own usage object, kept as received **except** where this section says otherwise. A consumer that finds a receipt breaking a bound treats it as `unknown_outcome` handling (replay with the same key; never a new key).
- **Integral numbers are judged by value, not spelling** (so `1.0`, `1e2` and `100` are the same number to every parser): **a number whose value is integral and outside -(2^53-1)..(2^53-1) is out of domain, wherever it appears in `usage_provider`.** **The Broker never emits one:** if the provider's usage object holds an out-of-domain number, the Broker leaves `usage_provider` out of the receipt altogether and sets `usage_provider_omitted: true`; a consumer receiving a receipt that holds one refuses it. Every other finite number (a fraction such as `0.5`, an integral one inside the domain) is kept as a value; booleans stay booleans, `null` is allowed; NaN and infinities are refused; the limits of two container levels and 32 keys in total, and the secret-name screen, apply.
- **Broker-named fields** (`usage` components, `cost`, sizes, counts): **the Broker writes integers only** (no fraction, no exponent), counts and money 0..2^53-1. **A consumer judges by value:** it refuses a non-integral value and accepts an integral one however it is spelled (`1.0` and `1` are the same number); no raw-token parser is needed. **A normalised usage component outside the domain makes the estimate incomplete (`cost.incomplete` includes `usage`) and the execution held.**
- **Names**: every key of `usage.other` and `excluded_blocks` is 1..128 code points; each of those two maps has **at most 32 entries**.
- **Strings**: `model_requested`, `model_reported`, `stop_reason_provider` and `cost.rates_source.revision` are 1..200 code points; each `cost.rates_source.pages` item is 1..2048; `provider_request_id` 1..128.
- **Explicit null**: for every optional receipt **key** (a usage component, `model_reported`, `provider_request_id`, and the rest marked O), absent or valid, **never null** (as for the request); null **inside** `usage_provider` is provider data and allowed.
- **`model` in `cost.incomplete`**: exactly when `model_reported` != `model_requested` and the reported id is **not** catalogued; a catalogued reported id never adds it, and an absent `model_reported` on a reply that came back is a refusal of the receipt. Both directions are enforced by a consumer.
- Refused request vectors for the request bounds are in request-vectors-5.json; the receipt bounds are table-tested at build.
