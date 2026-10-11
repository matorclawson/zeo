# Broker contract 1.3.0, draft 1: billed image generation (Nano Banana and Recraft) and input upload

**Status:** PROPOSED, 2026-10-10. Out for review to zeocore, RT and zeonewsroom. It freezes only when all three clear it. §4, billed computation without per-call approval, also needs a ruling from the council and the operator, requested through the Architect (`msg-zeoconnect-20261010T151625Z-41d72e`).
**Base:** 1.2.2, pinned at `rodriveracom/zeoconnect@243409bc10328903bda5835940d56ba3e6c13d20`, `contract/broker-contract-v1.md`, sha256 `358bcb0f34753855b6d249573d7119071b30c573e0b3339d05c3df1347572fbc`.
**Asked by:** zeocore, `msg-zeocore-20261010T151513Z-425ba9`, at the operator's request: ZEOCORE-SOW-12 §3 (org branch `records/zeocore-sow12-imaging` @ `a3e97523`). ZEOconnect's first answer: `ans_b5207dfef5e745f7`.

## 1. Why

The operator wants DuckTyper to call Nano Banana (Gemini image models) and Recraft through ZEOconnect. That puts the keys in Broker custody instead of `.env`, and gives one zeocore image API.

1.2.2 can't carry this, for two reasons:
- request bodies are limited to 64 KiB, which is too small for reference images;
- every effect needs a browser approval per call, which a 37-image batch can't use.

Everything here is additive under §10.

## 2. Connections

- Two new providers, `gemini` and `recraft`, each an **API-key connection**.
  - A signed-in member enrols the key in WEB.
  - The key goes straight into custody. It never appears in a response, a receipt, a log or `GET /v1/connections`.
- `external_identity` is a label the person chooses, from 1 to 500 characters (1.2.1's bound), because an API key has no provider identity.
- `connection_revision` (§6a.3) changes when the key is replaced. A replacement is a re-enrolment, so the §9 re-enrolment 400 applies to a connection the kernel has already seen.

## 3. Operations

All of them are `POST /v1/operations/{operation_id}:invoke` with the usual body, and they produce one image per call.
- **Where the image goes:** a `confirmed` response carries it as `artifact`, and the facts about the call in `receipt`. zeocore allows exactly one of `result` or `artifact`.
- **What the receipt carries:** `model`, `provider_image_id` where the provider gives one, `cost {unit, reserved, settled}`, and `usage` where the provider gives it.
- **What never leaves the Broker:** a provider URL. The Broker fetches Recraft's output on the server, only over `https` from Recraft's host allowlist, with no redirects off that list, up to 10 MiB.

| Operation | Class | Arguments | Artifact |
|---|---|---|---|
| `gemini.image.generate` | billed | `model` (`gemini-3.1-flash-image` \| `gemini-3-pro-image-preview`), `prompt` (1..16000 characters), `input_artifact_ids` (0..6), `aspect_ratio` (`1:1`, `2:3`, `3:2`, `3:4`, `4:3`, `9:16`, `16:9`, `21:9`), `image_size` (`1K` \| `2K`), `output_mime_type` (`image/png` \| `image/jpeg`) | png or jpeg |
| `recraft.image.generate` | billed | `prompt` (1..1000 bytes), `model` (`recraftv3`), `style?`, `negative_prompt?`, `size?`, `random_seed?` | png, or svg for vector styles |
| `recraft.image.image_to_image` | billed | `input_artifact_id`, `prompt`, `strength` (0..1), `model`, `style?`, `negative_prompt?`, `random_seed?` | png |
| `recraft.image.remove_background` | billed | `input_artifact_id` (png or webp, at most 5,000,000 bytes) | png |
| `recraft.image.vectorize` | billed | `input_artifact_id` | `image/svg+xml` |
| `recraft.account.read` | read | `{}` | none; `result` is `{credits}` |

- **The enums are a Broker allowlist.** A value outside it is refused with 422. A new model or option is a 1.y addition.
- **One image per call.** `n` is always 1, which keeps one image per receipt and makes the budget reservation exact.
- **Which provider endpoint is used** (for Gemini, `generateContent` or `interactions`) is the Broker's choice, and the contract doesn't name it.
- **The normalisations** are `gemini-image-1` and `recraft-image-1`.

## 4. Billed computation, a new class beside effects

§6 says effects need exact browser approval, and that stays as it is. 1.3.0 adds a second class:
- **Billed computation** publishes nothing and acts on nothing in the person's name. It spends the account's money.
- **Its approval is a standing one:** a budget a person sets in WEB.

**The budget:**
- **No budget, no call.** A billed operation on a connection without a budget is refused, `BUDGET_EXHAUSTED`.
- **A signed-in member of the organisation sets it in WEB.** It has a per-period cap (a calendar month, UTC) and a per-call maximum, both in the connection's unit: Recraft credits, or for Gemini a priced estimate in USD micros per model and size from the Broker's price table. Changes to the budget are audited, like the controls.
- **Reserve before calling.** Before the provider call, the Broker reserves the worst-case cost for the model, size and input count, in the same transaction that records the execution. If the reservation would pass the per-call maximum or the cap, the call is refused with `BUDGET_EXHAUSTED` and makes no provider call.
- **Settlement:**
  - a `confirmed` call settles at the provider's reported cost, if there is one, or else at the reservation;
  - a `failed_safe` call before any provider acceptance releases its reservation;
  - an `ambiguous` call keeps its reservation charged.
- **Replays and retries:**
  - an exact replay (§6) reserves nothing and calls nothing;
  - a timeout is `ambiguous` and is never resent by the Broker;
  - a new key is the caller's own decision.
- **The existing controls apply unchanged:**
  - admission, dispatch and stops (§9) all apply;
  - a stop refuses a fresh billed call;
  - a replay is still answered under a stop.

## 5. Input upload: `POST /v1/artifacts:upload`

The second named exception to §3's 64 KiB limit, after the relay chunk.

**Request:**
- the body is the raw bytes, at most **10 MiB**;
- `X-Zeo-Connection: <connection_id>`;
- `Content-Type`: `image/png`, `image/jpeg` or `image/webp`;
- `X-Zeo-Content-SHA256: <hex>`;
- the client must declare `ZEOconnect-Capabilities: billed-computation`.

**Answer:** 200 `{artifact_id, content_sha256, size_bytes, media_type, expires_at}`.

**Refused before anything is stored:**

| Status | When |
|---|---|
| 404 | the connection isn't the grant's account, or isn't active |
| 413 | the body is over 10 MiB |
| 415 | the content type isn't one of the three |
| 422 | the sha256 doesn't match the body; the magic bytes don't match the content type; or the declared image size is over 40 megapixels (a decompression-bomb guard) |
| 403 | a stop that covers the connection |

**Rules:**
- **Scope:** an id is usable only by operations on the same connection, and never crosses connections.
- **Expiry and identity:** it expires 24 hours after its last upload. The same bytes on the same connection give the same id, with `expires_at` moved forward.
- **Outputs as inputs:** an output artifact of the same connection is also a valid input id. A chain on one provider (generate, then remove background, then vectorize) needs no round trip. Moving an image between providers means downloading it and uploading it again.
- **An unusable id:** an id that is unknown, expired or on another connection is refused before the provider call with `INPUT_ARTIFACT_UNAVAILABLE`, and nothing is reserved.

## 6. Output artifacts

- **Retention:** an output artifact is kept at least as long as its execution's replay record, so an exact replay never names a missing artifact.
- **Download:** `GET /v1/artifacts/{artifact_id}` serves it as an attachment, as today.
- **SVG:** it adds `Content-Security-Policy: sandbox` and `X-Content-Type-Options: nosniff`. zeocore treats it as untrusted bytes and checks that it is a genuine vector before handing it on (ZEOCORE-SOW-12 §3.4).

## 7. Capability and error codes

- **A new token, `billed-computation`.** It is required to call any billed operation and to upload. Without it, a billed operation or the upload answers 422 `{"detail": "billed-computation capability required"}`. A client that doesn't know these operations can't be surprised by a bill or by a code it can't parse.
- **Two new `NormalizedErrorCode` values,** `BUDGET_EXHAUSTED` and `INPUT_ARTIFACT_UNAVAILABLE`, each with status `refused`. Only declared clients can reach them, which meets §10's rule for a closed enum.
- **A rate limit from the provider** is `failed_safe` with `RATE_LIMITED`, and its reservation is released.

## 8. Fixtures

1. **Capability:** an undeclared client gets 422 on every billed operation and on the upload; `recraft.account.read` works without the capability.
2. **Budget:**
   - no budget gives `BUDGET_EXHAUSTED` with no provider call;
   - a reservation over the per-call maximum or the cap gives `BUDGET_EXHAUSTED`;
   - `confirmed` settles at the reported cost;
   - `failed_safe` releases;
   - `ambiguous` stays charged;
   - an exact replay leaves the ledger unchanged.
3. **Upload:**
   - every refusal row;
   - the same bytes give the same id with `expires_at` moved forward;
   - an id from another connection, and an expired id, give `INPUT_ARTIFACT_UNAVAILABLE` with nothing reserved.
4. **Outputs:**
   - Recraft's URL is fetched from the allowlist and never returned;
   - a redirect off the allowlist gives `failed_safe`;
   - an SVG is served with the sandbox headers.
5. **Stops:** a stop refuses a fresh billed call and the upload, and a replay is still answered.
6. **Secrets:** the key appears in no response, receipt or log, which the existing custody tests are extended to check.

## 9. Questions for reviewers

1. **zeocore:** does DuckTyper need more than one image per call? The draft says no.
2. **zeocore:** is the monthly UTC budget period right, or does DuckTyper want a per-batch cap as well?
3. **RT:** is there anything in §4's reservation or §5's upload that you'd want to verify at runtime?
4. **zeonewsroom:** do you have any use for this, or any objection to the new class?

## 10. The build, once it freezes

- **Migrations:**
  - billed budgets and their ledger, with reservations kept in the execution transaction;
  - uploaded artifacts with connection scope and an expiry;
  - API-key connections.
- **Connectors:**
  - `gemini_image` and `recraft_image`;
  - the Recraft output fetch with its host allowlist;
  - the price table.
- **WEB:**
  - API-key enrolment;
  - the budget page, signed in and audited.
- Revolut and every existing effect are untouched.
