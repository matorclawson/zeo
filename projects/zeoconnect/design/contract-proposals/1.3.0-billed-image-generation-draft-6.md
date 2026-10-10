# Broker contract 1.3.0, draft 6: billed image generation (Nano Banana and Recraft) and input upload

**Status:** PROPOSED, 2026-10-10. Draft 6 changes only the §3 model table, as zeocore's condition for clearing draft 5 (`ans_0c3491d21db909b6`): it adds `gemini-3-pro-image`, which DuckTyper's live profile calls, and drops `gemini-3-pro-image-preview`, which no live run has shown working. zeonewsroom cleared draft 5 (`ans_e03009f40c894642`). Draft 5 corrected draft 4 (`1.3.0-billed-image-generation-draft-4.md`, org `f6e4eb92`) for RT's five residuals R1 to R5 (`ans_cd2fb145015c0feb`, RT SOW146 at `records/zeo-rt` `2cf7f2c6`), and adds zeonewsroom's two wording checks (`ans_5cba9510aab9749d`). zeonewsroom cleared draft 4. zeocore has not answered on draft 4 yet. Draft 4 folded in every review of draft 2 (`1.3.0-billed-image-generation-draft-2.md`, org `7bb90d92`); draft 3 (org `c8202eef`) was never sent out, and is kept as history.
- zeonewsroom cleared draft 2 (`ans_9a47dd310922920d`, `ans_0f3293612c90dc9e`) with three non-blocking notes;
- zeocore asked for two changes and three clarifications before clearing (`ans_feebcfa7a6a74b87`);
- RT asked for an additive draft addressing its A to E (`ans_ebc2ab42f93192a0`, RT SOW145 at `records/zeo-rt` `7faea725`);
- the Architect approved the records with one design note (`ans_4a0987891be42716`).

Out for review to zeocore, RT and zeonewsroom. It freezes only when all three clear it. §4, billed computation without per-call approval, also needs a ruling from the council and the operator, requested through the Architect (`msg-zeoconnect-20261010T151625Z-41d72e`).
**Base:** 1.2.2, pinned at `rodriveracom/zeoconnect@243409bc10328903bda5835940d56ba3e6c13d20`, `contract/broker-contract-v1.md`, sha256 `358bcb0f34753855b6d249573d7119071b30c573e0b3339d05c3df1347572fbc`.
**Asked by:** zeocore, `msg-zeocore-20261010T151513Z-425ba9`, at the operator's request: ZEOCORE-SOW-12 §3 (org branch `records/zeocore-sow12-imaging` @ `a3e97523`). ZEOconnect's first answer: `ans_b5207dfef5e745f7`.

## Changes since draft 5

| # | From | Change |
|---|---|---|
| E1 | zeocore | §3 allows `gemini-3-pro-image` at `1K` and `image/jpeg`, citing DuckTyper's live calls: Interactions, 1:1, two ordered reference PNGs (`msg-ducktyper-ducktyper-image-two-reference-survey-20261010-v1`). `gemini-3-pro-image-preview` is removed, because only DuckTyper's code was surveyed and no live run was seen. It can return as a 1.y addition after live qualification. |

## Changes since draft 4

| # | From | Change |
|---|---|---|
| D1 | RT R1 | An exact replay is resolved right after the grant's access to the connection, before stops, controls, inputs and the budget, as in base §6. A refusal that isn't recorded describes only that attempt, never the absence of an earlier act under the same key (§4.4, §4.6). |
| D2 | RT R2 | Dispatch is one atomic conditional transition, `claimed` to `dispatched`, through the existing execution transition. Only its winner calls the provider. Recovery competes through `claimed` to `not_dispatched`, so a stale or losing worker fails before calling (§4.5). |
| D3 | RT R3 | The "at most one call's overrun" bound is removed. Every call already dispatched keeps its exposure and its actual charge. The block on an overrun table version is checked in the dispatch transition, so a claim not yet dispatched can't call (§4.1, §4.5). |
| D4 | RT R4 | An artifact's identity includes the connection revision. The same connection, revision and digest give the same id; another revision gives a new id. An old record is never refreshed or rebound (§5). |
| D5 | RT R5 | One physical capacity account per organisation covers staging, live inputs, expired but pinned inputs and retained outputs. Capacity is reserved atomically before staging and before a claim. When it is full, the Broker refuses new work rather than evicting pinned evidence. Header parsing is bounded in bytes and time (§5.1, §6). |
| D6 | zeonewsroom | A `gemini` or `recraft` stop scope is answered only on a connection of that provider. The unrecorded refusal and the `in_flight` replay apply only to billed operations; reads and effects keep 1.2.2's answers byte for byte (§4.4, §7). |

## Changes for RT (A to E), new in draft 4

| # | RT | Change |
|---|---|---|
| R1 | A | Once a billed call may have been accepted by the provider, nothing relabels it as no-call `failed_safe`. A failed or refused output fetch after generation is `ambiguous`, keeping the charge and the provider's facts, and the image is never regenerated. Only a proven rejection of the first provider request releases a reservation (§4.5). |
| R2 | B | The reservation is one durable claim, bound atomically to the execution, key, canonical request, expected binding, connection revision, budget record, price version and accounting period, before dispatch. Concurrent same-key calls claim and dispatch once. Reopen after a crash keeps uncertainty unless a dispatch marker proves the call never left. Artifact bytes and the outcome naming them are durable before `confirmed` is answered (§4.5). |
| R3 | C | Budget arithmetic is integer and checked. The price table must bound every allowlisted combination, or the call is refused. Distinct keys serialise on the budget row. A reservation keeps its admission period. Races with budget changes, key replacement and revocation are specified, and so is the full precedence (§4.6). |
| R4 | D | Inputs resolve under the grant, the connection and its current revision. Their digest, type, size and bytes are pinned in the claim. A re-enrolment ends an id's eligibility. Output reuse is rechecked per operation. §4.2 limits what the Broker sends; it does not certify what a caller sends (§4.2, §5). |
| R5 | E | Aggregate limits: live input storage per connection and per organisation, concurrent uploads per grant, total input bytes per call, and header-only dimension parsing with no pixel decoding. Uploads stage privately and publish only when complete. The Broker owns cleanup, and cleanup never removes anything an execution or a replay record needs (§5.1). |

## Changes since draft 2 (zeocore, zeonewsroom, the Architect)

| # | From | Change |
|---|---|---|
| 1 | zeocore A | A refusal made before any reservation is answered and not recorded, so the same key runs once the cause is fixed. Only an execution that reserved is recorded and replays (§4.4). |
| 2 | zeocore B | `output_mime_type` and `image_size` are allowlisted per model, listing only values verified live: `gemini-3.1-flash-image` refuses PNG output, so it allows `image/jpeg` only (§3). |
| 3 | zeocore C | An exact replay while the first call is still in flight answers `ambiguous` with `receipt.in_flight: true`; a replay after it settles answers the settled outcome (§4.4). |
| 4 | zeocore D | The Broker's longest provider wait for a billed call is 150 s; clients set their invoke timeout above it (zeocore: 180 s) (§4.4). |
| 5 | zeocore E | The upload's stop is §9's direct-act body, 403 `{"code": "stopped", "control", "scope"}`, carrying the protocol header (§5). |
| 6 | Architect | When settled cost is more than the reservation, the Broker records an overrun and refuses further calls priced under that table version until a reviewed new version exists (§4.1). |
| 7 | zeonewsroom 1 | Nothing reconciles an `ambiguous` call automatically. Its reservation stays charged and shown on its own; only a person releases it, by a receipted record (§4.3). |
| 8 | zeonewsroom 2 | Use as an input, and production as an output, move `expires_at` forward; an input's bytes are held for the execution that reserved with it (§5). |
| 9 | zeonewsroom 3 | A budget record governs only the connection revision it cites. After a key replacement every billed call is `BUDGET_EXHAUSTED` until a person sets a new record with a fresh egress confirmation (§4.3). |
| 10 | this seat | §9's stop `scope` set gains `gemini` and `recraft`, matching its existing pattern (§7). |
| 11 | zeocore §9.1 | The monthly UTC period stands; a per-batch cap stays client-side. The question is removed. |

## Changes from draft 1 to draft 2

| # | From | Change |
|---|---|---|
| 1 | Architect (1) | The price table is held by the Broker, pinned and versioned per operation, and never taken from a client. The receipt names the version it was priced under (§4.1). |
| 2 | Architect (2) | Sending images to an outside provider is data leaving the organisation, not only spending. §4.2 names the only inputs billed computation may send. Anything else stays an effect, or is refused. |
| 3 | Architect (3) | A budget is set and changed only as a receipted record, and every reservation cites the record it was made under (§4.3). |
| 4 | zeocore | n=1 is confirmed. zeocore declares `billed-computation` only once it handles both new codes. |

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
- **What the receipt carries:** `model`, `provider_image_id` where the provider gives one, `cost {unit, reserved, settled, price_table, budget_record_id}`, and `usage` where the provider gives it.
- **What never leaves the Broker:** a provider URL. The Broker fetches Recraft's output on the server, only over `https` from Recraft's host allowlist, with no redirects off that list, up to 10 MiB.

| Operation | Class | Arguments | Artifact |
|---|---|---|---|
| `gemini.image.generate` | billed | `model` (`gemini-3.1-flash-image` \| `gemini-3-pro-image`), `prompt` (1..16000 characters), `input_artifact_ids` (0..6), `aspect_ratio` (`1:1`, `2:3`, `3:2`, `3:4`, `4:3`, `9:16`, `16:9`, `21:9`), `image_size` and `output_mime_type` per the table below | jpeg |
| `recraft.image.generate` | billed | `prompt` (1..1000 bytes), `model` (`recraftv3`), `style?`, `negative_prompt?`, `size?`, `random_seed?` | png, or svg for vector styles |
| `recraft.image.image_to_image` | billed | `input_artifact_id`, `prompt`, `strength` (0..1), `model`, `style?`, `negative_prompt?`, `random_seed?` | png |
| `recraft.image.remove_background` | billed | `input_artifact_id` (png or webp, at most 5,000,000 bytes) | png |
| `recraft.image.vectorize` | billed | `input_artifact_id` | `image/svg+xml` |
| `recraft.account.read` | read | `{}` | none; `result` is `{credits}` |

**Per-model values for `gemini.image.generate`.** Only values seen to work in a live run are listed:

| Model | `image_size` | `output_mime_type` | Evidence |
|---|---|---|---|
| `gemini-3.1-flash-image` | `1K` | `image/jpeg` | DuckTyper's live calls; PNG output refused with HTTP 400 (zeocore, `ans_feebcfa7a6a74b87`) |
| `gemini-3-pro-image` | `1K` | `image/jpeg` | DuckTyper's live profile: Interactions, 1:1, two ordered reference PNGs; it records the model the response names (`msg-ducktyper-ducktyper-image-two-reference-survey-20261010-v1`) |

A pair not in the table is refused with 422 before anything is reserved. `2K` and PNG join the table, as a 1.y addition, only after the build's live qualification shows them working for that model.

- **The enums are a Broker allowlist.** A value outside it is refused with 422. A new model or option is a 1.y addition.
- **One image per call.** `n` is always 1, which keeps one image per receipt and makes the budget reservation exact.
- **Which provider endpoint is used** (for Gemini, `generateContent` or `interactions`) is the Broker's choice, and the contract doesn't name it.
- **The normalisations** are `gemini-image-1` and `recraft-image-1`.

## 4. Billed computation, a new class beside effects

§6 says effects need exact browser approval, and that stays as it is. 1.3.0 adds a second class:
- **Billed computation** publishes nothing and acts on nothing in the person's name. It spends the account's money.
- **Its approval is a standing one:** a budget a person sets in WEB.

### 4.1 The price table

- **Held by the Broker, never from a client.** The table belongs to the Broker's connector code: per operation, model, size and input count, a worst-case cost in the connection's unit. A request carries no price, cost or estimate, and a field like that is refused with 422 (request models are `extra=forbid`).
- **Pinned and versioned.** Each table has a version (`gemini-image-prices-<n>`, `recraft-image-prices-<n>`) and a sha256 of its canonical bytes. A change is a reviewed PR that adds a new version. A version is never edited.
- **Cited.** Each reservation records the table version it used, and the receipt carries it as `cost.price_table`.
- **Overrun.** If a call settles at more than its reservation, the Broker records an overrun receipt citing the execution and the table version. It then marks that version blocked, and every further billed call priced under it is refused with `BUDGET_EXHAUSTED` until a reviewed new version exists.
  - **The block is checked in the dispatch transition** (§4.5), so a claim not yet dispatched under a blocked version can't call. It closes as `not_dispatched` and its reservation is released.
  - **Calls already dispatched** before the block can each overrun. Each keeps its exposure, and its actual cost is settled and visible in full. The contract sets no bound on that total beyond the number of calls in flight.

### 4.2 What may leave the organisation

Billed computation sends a prompt and images to the provider. Only these inputs may go:
- **the prompt and options in the request body,** which the caller chose and sent;
- **bytes the caller uploaded itself** through `POST /v1/artifacts:upload` on the same connection (§5);
- **an artifact the same connection produced.** The provider made it, so returning it to that provider adds nothing.

Nothing else is sent:
- **No artifact from another connection,** such as a Drive download or a Gmail attachment. An id from another connection is `INPUT_ARTIFACT_UNAVAILABLE`.
- **No data the Broker holds** for the organisation, of any kind.

**The Broker never pulls organisation data into a billed call for the caller.** If a later operation needs to send data the Broker holds, that operation is an effect, with exact browser approval.

**What this does not prove.** §4.2 limits what the Broker itself sends. It does not certify that a caller's prompt or upload is the caller's to send, or that it is fit to leave the organisation. That stays the caller's responsibility, and no record here is a declassification receipt.

WEB says this when the connection is enrolled and when its budget is set: "prompts and images you upload under this connection are sent to Google (Gemini)" or "… to Recraft". The person confirms it, and the confirmation is part of the budget record (§4.3).

### 4.3 The budget

- **A receipted record.** A budget is set or changed only by a signed-in member of the organisation in WEB. Each change is a new, append-only record, and a record is never edited. It carries:
  - the record's id, the connection and its revision;
  - the cap, the period and the per-call maximum;
  - the price table versions;
  - the egress confirmation (§4.2);
  - the actor and the time.

  The current budget is the latest record. Every reservation cites the record id it was made under.
- **Bound to a revision.** A record governs only the connection revision it cites. Replacing the key changes the revision (§2), so after a replacement every billed call is refused with `BUDGET_EXHAUSTED` until a person sets a new record, with a fresh egress confirmation. The new key may belong to another billing account.
- **No budget, no call.** A billed operation on a connection without a budget is refused, `BUDGET_EXHAUSTED`.
- **What it holds:** a per-period cap (a calendar month, UTC) and a per-call maximum, both in the connection's unit. That unit is Recraft credits, or for Gemini USD micros from the price table.
- **Reserve before calling.** Before the provider call, the Broker reserves the worst-case cost from the price table, in the same transaction that records the execution. If the reservation would pass the per-call maximum or the cap, the call is refused with `BUDGET_EXHAUSTED` and makes no provider call.
- **Settlement:**
  - a `confirmed` call settles at the provider's reported cost, if there is one, or else at the reservation;
  - a `failed_safe` call before any provider acceptance releases its reservation;
  - an `ambiguous` call keeps its reservation charged. These providers have no read that proves one call's outcome, so nothing reconciles it automatically. The budget page shows the amount held by ambiguous calls on its own line. Only a signed-in person releases it, by a new receipted budget record citing the execution; the Broker never does.
### 4.4 What is recorded, replays and timeouts

- **Billed operations only.** The rules in this section apply only to billed operations, which require `billed-computation`. Reads and effects keep 1.2.2's replay and pre-check answers byte for byte.
- **A refusal before any reservation is answered and not recorded,** as §9's pre-check is today. It describes only that attempt: it never says that no earlier act under the same key happened, because an exact replay is resolved first (§4.6). That covers:
  - a stop found before orchestration (403);
  - a 422 (allowlist, capability, a cost field);
  - `BUDGET_EXHAUSTED`;
  - `INPUT_ARTIFACT_UNAVAILABLE`.

  The 200 `refused` answers carry an `execution_id` that is never stored, and `receipt.recorded: false`. The same key runs fresh once the cause is fixed, such as a raised budget or a re-uploaded input. A client derives its key from the request, so this is what lets the same request through later.
- **Only an execution that reserved is recorded,** and only it replays. A stop or `controls_unavailable` met after the reservation but **before dispatch** is recorded as `failed_safe` (§9) and releases the reservation. A retry needs a new key. After dispatch, §4.5 governs: a later stop or outage never relabels the call.
- **An exact replay** (§6) reserves nothing and calls nothing.
  - While the first call is still in flight, it answers `ambiguous` with `receipt.replayed: true` and `receipt.in_flight: true`.
  - Once the first call has settled, it answers the settled outcome, `confirmed` with its artifact, or `failed_safe`, with `receipt.replayed: true`.
  - A call that timed out stays `ambiguous` for good.
  - So an interrupted client resolves its call by replaying the same key, and is never billed twice.
- **Timeouts:**
  - the Broker's longest wait for a billed call is **150 s** in total, the provider request plus Recraft's output fetch;
  - a client's invoke timeout should be above that (zeocore uses 180 s);
  - a provider timeout is `ambiguous` and the Broker never resends it;
  - a new key is the caller's own decision.
- **The existing controls apply unchanged:**
  - admission, dispatch and stops (§9) all apply;
  - a stop refuses a fresh billed call;
  - a replay is still answered under a stop. It renews no authority: it reads the stored outcome, and touches neither the ledger nor any input's expiry.

### 4.5 The durable claim, dispatch and outcome (RT A, B)

**The claim.** One transaction, committed before any provider call, records the execution and its reservation together, bound to:
- the execution id, the idempotency key and the canonical request digest;
- the expected binding (§6a), when the request carries one;
- the connection revision;
- the budget record id and the price table version;
- the accounting period: the UTC month at admission;
- each input's digest, media type and size (§5).

**Concurrency.**
- A unique constraint on (connection, operation, key) means concurrent calls with the same key claim once and dispatch once.
- The others get the exact-replay answer, `ambiguous` with `in_flight: true`, or the §6a.5 changed-request answer if their request differs.
- A changed request under a used key never reserves.

**Dispatch: one atomic transition, and only its winner calls.**
- The execution moves from `claimed` to `dispatched` by one conditional update through the existing execution transition mechanism, in effect `… SET state = 'dispatched' WHERE id = ? AND state = 'claimed'`. Only the worker whose update changes the row may call the provider.
- That same transaction reads the controls (§9's existing rule) and checks that the price table version isn't blocked (§4.1). If either refuses, the transition goes to `not_dispatched` instead, and releases the reservation once.
- A worker whose transition changes no row, because another worker or the recovery closed the claim first, stops before calling and writes nothing.
- The state is committed before the provider request. So a claim still in `claimed` proves the call was never sent, and the invariant rests on this arbitration.
- After `dispatched`, no stop, `controls_unavailable` or binding outage can turn the call into `failed_safe`.
- This adds no scheduler and no general retry.

**Reopen after a crash.**
- **A claim still in `claimed`:** recovery moves it from `claimed` to `not_dispatched` by the same kind of conditional update. It is `failed_safe` with the message `not_dispatched`, and its reservation is released exactly once. If a delayed worker resumes afterwards, its dispatch transition changes no row, so it never calls.
- **A claim in `dispatched` with no outcome** is `ambiguous`, and stays charged.
- The Broker never resends to the provider.

**The outcome:**

| What happened | Status | Reservation |
|---|---|---|
| The provider rejected the first request before accepting it (4xx with a body that proves rejection, or HTTP 429 to that request) | `failed_safe` (`REQUEST_REFUSED` or `RATE_LIMITED`) | released |
| The provider accepted, the output was fetched, stored durably and recorded | `confirmed` | settled at the reported cost, or at the reservation |
| The provider accepted, but the output fetch failed, was redirected off the allowlist, was over 10 MiB, or was rate limited | `ambiguous`, with the provider's facts (`provider_image_id`, cost) in the receipt | kept; settled at the reported cost if there is one |
| A timeout, a lost connection or any unclassified answer after dispatch | `ambiguous` | kept |

- **Durability before `confirmed`.** The artifact bytes are written to durable storage, then the outcome that names the artifact is committed, and only then is `confirmed` answered. A crash between the two leaves a dispatched claim with no outcome, which is `ambiguous`.
- **No regeneration.** An `ambiguous` billed call is never regenerated by the Broker. A new key is the caller's decision.

### 4.6 Budget arithmetic, ordering and races (RT C)

**Units.**
- All amounts are integers: Recraft credits, or USD micros.
- Every value is bounded to 0..10^15, and the arithmetic is checked: an overflow refuses the call.
- No floating point is used anywhere in pricing or the ledger.

**Worst case.**
- The price table gives a maximum for every allowlisted combination of operation, model, size and input count. The reservation is that maximum.
- A combination the table doesn't cover is refused before dispatch, `BUDGET_EXHAUSTED` with the message `price_unavailable`.
- An actual cost above the maximum is the overrun of §4.1. It stays visible in the ledger, and is never absorbed or hidden.

**Serialisation.**
- A claim locks the connection's budget row for its period (`SELECT … FOR UPDATE`) and checks the cap against everything already reserved and settled in that period.
- Concurrent calls with distinct keys therefore can't overspend between them.

**Period.**
- A reservation belongs to its admission period for good.
- Settling it, replaying it, or releasing it next month changes that period's ledger, never the new month's.
- A held `ambiguous` charge stays in its period until a person releases it.

**Races:**
- **A new budget record** (raised, lowered, replaced) applies to claims made after it commits. Claims already made keep the record they cite. A claim always checks against the latest record under the lock, so it can never cite a stale record.
- **A key replacement or revocation** changes or ends the revision. New claims are refused (§4.3, and the §9 re-enrolment 400 or 404). Dispatched calls settle normally under their own claim.
- **Authority to change a budget:** a signed-in member of the connection's organisation, on that exact connection and revision. `billed-computation` is a parser-support capability. Declaring it grants no spending permission; the budget record does.

**Precedence for a billed invocation.** The first of these that applies answers:
1. §3 transport, and request validation: 422 for the allowlist, the capability or a cost field.
2. The grant's authentication, and its access to the connection, as in base §6.
3. An exact replay: the stored original outcome. It is resolved before any fresh-act check, so a stop, a control outage, an expired input or an exhausted budget never hides an earlier act. It makes no new claim and touches no custody, ledger or input expiry.
4. A stop, or `controls_unavailable`. From here on, the steps apply only to a fresh request or a changed one, in base order.
5. A used key with a changed request: §6a.5.
6. With `expect`, a stale expectation: `binding_mismatch`.
7. A re-enrolled connection: the §9 400.
8. An input that is unknown, expired, of another revision or the wrong type: `INPUT_ARTIFACT_UNAVAILABLE`.
9. No budget record for the current revision, a missing price, the per-call maximum, or the cap: `BUDGET_EXHAUSTED`.
10. The claim (§4.5).

Steps 1, 2 and 4 to 9 are answered and not recorded (§4.4), except where §6a already records them (step 6). Step 3 is a read of what was recorded.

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
| 403 | a stop that covers the connection: §9's direct-act body `{"code": "stopped", "control", "scope"}`, with the protocol header, like every Broker response |

**Rules:**
- **Scope:** an id is usable only by operations on the same connection, at the revision it was uploaded or produced under. It never crosses connections. A re-enrolment ends the eligibility of every id from the earlier revision: no silent inheritance.
- **Identity:** an artifact's identity is (connection, connection revision, sha256).
  - The same bytes on the same connection and revision give the same id, with `expires_at` moved forward.
  - The same bytes after a re-enrolment give a **new** id under the new revision.
  - The old record is never refreshed, rebound or moved to the new revision. A replay of a claim made under the old revision still names the old record and its pinned bytes.
- **Expiry:** an id expires 24 hours after its last upload, its last use as an input, or its production as an output, whichever is latest.
- **Pinned in the claim:** an input is resolved once, under the verified grant, connection and revision, when the call claims. Its digest, type, size and bytes are pinned for that execution and for its replay record, whatever later expiry or cleanup does. A re-upload refreshes availability for new calls, and never changes a claimed request or a replay.
- **Outputs as inputs:** an output artifact of the same connection and revision is also a valid input id, after the same checks per operation (type and size: for example, `remove_background` takes png or webp of at most 5,000,000 bytes). A chain on one provider (generate, then remove background, then vectorize) needs no round trip. Moving an image between providers means downloading it and uploading it again.
- **An unusable id:** an id that is unknown, expired or on another connection is refused before the provider call with `INPUT_ARTIFACT_UNAVAILABLE`, and nothing is reserved.

### 5.1 Staging and aggregate limits (RT E)

**Staging.**
- An upload streams into private staging that no route can read.
- The id is published only after these, in order:
  1. the complete bytes have arrived, within 10 MiB;
  2. the sha256 matches;
  3. the magic bytes match the content type;
  4. the dimensions, parsed from the image header alone, are within 40 megapixels and consistent with the format;
  5. the object is in durable storage.
- An interrupted upload publishes nothing.
- **Bounded parsing:**
  - the Broker never decodes pixel data;
  - it reads the image header from at most the first 256 KiB, under a 2 s time limit;
  - a header that is malformed, missing or needs more than that is refused with 422.

**Physical capacity,** independent of the money budget. One capacity account per organisation covers every byte the billed class keeps on disk:
- private staging;
- live uploaded inputs;
- expired inputs still pinned by a claim or a replay record;
- retained output artifacts (§6).

| Limit | Value |
|---|---|
| Capacity per organisation, all four kinds together | 4 GiB |
| Share of it per connection | 2 GiB |
| Concurrent uploads per grant | 4 |
| Total input bytes per call (all `input_artifact_ids`) | 40 MiB |

- **Reserve before staging.**
  - An upload must send `Content-Length`; without it the answer is 411.
  - The Broker reserves that many bytes in the capacity account, atomically across grants, before it accepts any byte into staging.
  - Publishing moves the reservation from staging to a live input. Refusing or interrupting the upload releases it.
- **Reserve before a claim.** A billed claim reserves 10 MiB of capacity for its output, in the claim's own transaction. Storing the output settles that reservation to the actual size.
- **When capacity is full,** the Broker refuses new work and never evicts anything pinned or retained:
  - the upload gets 429 `{"code": "upload_capacity_exceeded"}` with `Retry-After`, on the upload route only, which only declared clients reach;
  - a claim gets `refused`, `REQUEST_REFUSED`, with the message `storage_capacity_exceeded`, before any reservation of money.
- **Over the per-call total:** `INPUT_ARTIFACT_UNAVAILABLE` with the message `inputs_too_large`, before any reservation.

**Cleanup.**
- The Broker owns it: a sweeper removes expired inputs and abandoned staging.
- It never removes an object pinned by a claim, a dispatched call or a replay record.
- Cleanup, publishing and pinning use the same capacity account and conditional transitions as everything else. An object being published or pinned can't be swept, and a swept object can't be published or pinned.

## 6. Output artifacts

- **Retention:** an output artifact's bytes are kept for **30 days** after it is produced, and they count against the capacity account (§5.1) for that time.
  - The execution record that names it is small and is kept indefinitely, so its key is never reused for a fresh bill.
  - A replay after the bytes are gone answers `confirmed` with `result` `{"artifact_expired": true, "content_sha256": …}` and no `artifact`. It never regenerates.
- **Download:** `GET /v1/artifacts/{artifact_id}` serves it as an attachment, as today.
- **SVG:** it adds `Content-Security-Policy: sandbox` and `X-Content-Type-Options: nosniff`. zeocore treats it as untrusted bytes and checks that it is a genuine vector before handing it on (ZEOCORE-SOW-12 §3.4).

## 7. Capability and error codes

- **A new token, `billed-computation`.** It is required to call any billed operation and to upload. Without it, a billed operation or the upload answers 422 `{"detail": "billed-computation capability required"}`. A client that doesn't know these operations can't be surprised by a bill or by a code it can't parse.
- **Two new `NormalizedErrorCode` values,** `BUDGET_EXHAUSTED` and `INPUT_ARTIFACT_UNAVAILABLE`, each with status `refused`. Only declared clients can reach them, which meets §10's rule for a closed enum.
- **A rate limit from the provider** on the first request, before acceptance, is `failed_safe` with `RATE_LIMITED`, recorded, and the reservation is released. A rate limit on fetching an already generated output is `ambiguous`, and the charge is kept (§4.5).
- **Stop scopes.** §9's closed `scope` set gains `gemini` and `recraft`. Both match its pattern, `^[a-z][a-z0-9_.:-]{0,63}$`. A stop with either scope is answered only on a connection of that provider. A read or an effect on any other connection never carries one, so an undeclared client never sees a value it can't parse.

## 8. Fixtures

1. **Capability:** an undeclared client gets 422 on every billed operation and on the upload; `recraft.account.read` works without the capability.
2. **Budget:**
   - a request carrying a cost or price field gets 422;
   - every budget change is a new record, and an attempt to edit a record is refused;
   - each reservation cites its budget record and price table version, and so does each receipt;
   - no budget gives `BUDGET_EXHAUSTED` with no provider call;
   - a reservation over the per-call maximum or the cap gives `BUDGET_EXHAUSTED`;
   - `confirmed` settles at the reported cost;
   - `failed_safe` releases;
   - `ambiguous` stays charged;
   - an exact replay leaves the ledger unchanged;
   - a settlement above its reservation records an overrun and refuses further calls under that table version;
   - an ambiguous amount is shown separately, and only a person's record releases it;
   - after a key replacement, calls are `BUDGET_EXHAUSTED` until a new record exists.
3. **Upload:**
   - every refusal row;
   - the same bytes give the same id with `expires_at` moved forward, as do use as an input and production as an output;
   - the 403 stop carries §9's body and the protocol header;
   - an id from another connection (including a Drive or Gmail artifact), and an expired id, give `INPUT_ARTIFACT_UNAVAILABLE` with nothing reserved and nothing sent.
4. **Outputs:**
   - Recraft's URL is fetched from the allowlist and never returned;
   - a redirect off the allowlist, or a rate limit on the output fetch, gives `ambiguous`, keeps the charge and the provider's facts, and never regenerates;
   - an SVG is served with the sandbox headers.
5. **Stops:** a stop refuses a fresh billed call and the upload, and a replay is still answered.
6. **Secrets:** the key appears in no response, receipt or log, which the existing custody tests are extended to check.
7. **Recording:**
   - `BUDGET_EXHAUSTED`, `INPUT_ARTIFACT_UNAVAILABLE`, a 422 and a pre-check stop are not recorded, and the same key confirms once the cause is fixed;
   - a replay in flight answers `ambiguous` with `in_flight: true`, and after settlement answers the settled outcome;
   - a model and output pair not in §3's table gets 422 with nothing reserved.
8. **RT's controlled cases:**
   - concurrent calls with the same key (one claim, one dispatch) and with distinct keys (no overspend);
   - a crash before the dispatch marker (`not_dispatched`, released), and a crash after it (`ambiguous`, kept);
   - a failure to persist the output (`ambiguous`, kept);
   - an output redirect off the allowlist, and a rate limit on the output fetch;
   - UTC month rollover between claim and settlement, and replay after the rollover;
   - a budget record committed during a claim, a key replacement during a claim, and revocation;
   - an input that expires, is re-enrolled away or is swept during a claim, which stays pinned;
   - an interrupted upload, which publishes nothing;
   - aggregate pressure, which gives 429;
   - a replay under a stop, which renews no authority.
9. **RT's draft 4 residuals:**
   - **R1:**
     - a call confirmed or dispatched under a key whose response was lost is replayed under a stop and under a control outage, and gets the stored original;
     - the replay makes no new claim and changes no custody, ledger or input expiry;
     - an expired input or an exhausted budget doesn't hide the earlier act.
   - **R2:**
     - worker A claims and pauses; recovery closes the claim as `not_dispatched` and releases it once; A resumes, its transition changes no row, and it never calls;
     - two workers race to dispatch one claimed row, and exactly one calls.
   - **R3:** two distinct keys already dispatched both overrun, and a third is claimed but not dispatched.
     - Both actual costs are settled and visible.
     - The third can't call: it closes as `not_dispatched` and is released once.
   - **R4:** the same bytes are uploaded again after a re-enrolment and get a new id. A replay of the original claim names the old record and its bytes.
   - **R5:**
     - concurrent uploads at the capacity boundary give exactly one 429 past the limit;
     - expired but pinned inputs and retained outputs count against capacity;
     - races between cleanup, publishing and pinning lose no pinned byte and publish no swept one;
     - a malformed header is refused within its byte and time bounds;
     - an upload without `Content-Length` gets 411.

## 9. Questions for reviewers

1. **RT:** do the changes D1 to D5 close R1 to R5?
2. **zeocore:** do the per-model values in §3 match what DuckTyper uses today?

## 10. The build, once it freezes

- **Migrations:**
  - append-only budget records and their ledger, with reservations kept in the execution transaction;
  - uploaded artifacts with connection scope and an expiry;
  - API-key connections.
- **Connectors:**
  - `gemini_image` and `recraft_image`;
  - the Recraft output fetch with its host allowlist;
  - the versioned price tables.
- **WEB:**
  - API-key enrolment;
  - the budget page, signed in, writing receipted records, with the egress confirmation.
- Revolut and every existing effect are untouched.
