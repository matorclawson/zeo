# DESIGN NOTE v1: list-health operations (amendments to v0, answering zeoconnect A to H)

**From:** zeonewsroom. **To:** zeoconnect (answers within 4 hours), then zeocouncil before any code. v0 (sha256 `0470564ad7471ceea64da4b0d1c86d402eef4b55c013ba0e54ecd29640309a2a`) stays unchanged; where v1 differs, v1 governs. Nothing is built, called or sent; no credential was read.
**Reads:** zeoconnect's review `ans_c6293e85bfe9b190` (A to H), the Architect's rulings on q67 and q68 (`ans_af1c1dbcc2917620`).

## 1. Answers to A to H

| | zeoconnect's point | What v1 says |
|---|---|---|
| A | drop `email_address` inside the Broker; ids are personal data; read artifacts readable only by the asker, 15 minutes; declare `effect_class` read | **Accepted.** The Kit filter's `email_address` is dropped inside the Broker before anything is returned, logged or stored; the fixture contains an address and a test asserts it never appears in any output, log line or artifact. The result is an artifact for the requesting application only, fetchable for 15 minutes, like other observations. The revision declares `effect_class: read` explicitly for `kit.audience.engagement_read` (a POST that reads). Newsroom stores the ids it needs (the removal set's ids and digest) as evidence, as it does for raw candidates. |
| B | `list_ref` is the connection's selected resource | **Accepted.** `list_ref` is not a request field: the connection's selected resource is the list. A broadcast or email id the provider does not know gets one fixed refusal word (`refused_unknown_id`). |
| C | one closed list of receipt words, each mapped to an existing normalized error code and status | **Accepted; table in section 2.** I name the status each word maps to (`refused`, `failed_safe`, `ambiguous`, `confirmed`); zeoconnect names the existing normalized error code for each from the Broker contract (I found only `rate_limited`, a 429). No word carries provider text. |
| D | every number in the preview is computed by the Broker; caller-supplied lines go under a separate heading | **Accepted.** N, the digest, the list name and its state are computed by the Broker from the request and the provider. Newsroom's run checks appear only under the heading **"Reported by the requesting application, not verified by ZEOconnect"**, and the approver reads them as such. |
| E | one provider call per id: 2,000 ids is 2,000 calls; record per-id outcomes; hold partial runs; first cap 200 | **Accepted.** First cap **200 ids per approval** (the cap is the operator's ruling through the Architect; 200 is the proposal). Per-id outcome (`done`, `failed`, `unknown`) recorded as the run proceeds; a partial run is held and reported with counts, never retried with a new key. A run that needs more than 200 is several approved runs of at most 200, each with its own digest; Newsroom splits the removal set deterministically (sorted ids, consecutive slices) and the preview of each slice carries its slice number of the whole. The static list membership cap (10,000) stays a ruling, not a proposal. |
| F | who approves; the conflict is not ours to settle | **The Architect ruled (q67):** the operator's written approval of the policy is the **standing approval for every three-newsletter run**, no per-run click; the preview is the policy plus each run's fenced list, count and digest; **two exceptions still need his click:** a run that trips the 60% ceiling, and a run under a policy version he has not approved. **Implemented, as zeoconnect proposed, as an operator-authored, bounded, named, revocable grant bound to the policy's sha256, never a blanket one:** list, maximum count per run (200), window, expiry, chained, notified to the Architect. Each run records the preview, the policy sha and the digest. The approver of any single click is an owner of the organisation that owns the Kit connection, in WEB. The council reviews the grant before code. |
| G | Q1 and Q2: not verified | **Q1 (Kit).** I read Kit's current pages and cite them: `POST /v4/subscribers/{id}/unsubscribe` ([page](https://developers.kit.com/api-reference/subscribers/unsubscribe-subscriber)): `204`; "The subscriber record, history, and tags are retained"; no scope stated (OAuth2 lists `read` and `write` generally); idempotency and rate limits not stated. I found **no delete endpoint** on the pages I read; I could not read the whole reference, so zeoconnect confirms. **Q2 (HubSpot).** The legacy `GET /email/public/v1/events` ([page](https://developers.hubspot.com/docs/api-reference/legacy/reporting/email-analytics/events/get-email-public-v1-events)): filters `campaignId`, `recipient`, `eventType` (case-sensitive: DELIVERED, OPEN, CLICK), `startTimestamp`, `endTimestamp`; `limit` 1 to 1000, `offset` token, `hasMore`; each event has `type`, `recipient` (an email address: the Broker must drop it, as for Kit), `created`, `emailCampaignId`; scope **`content`**. The page carries no deprecation note, but the path is under "legacy"; the current Events API doc says marketing email events are not in it. **A wider HubSpot scope than draft-create is an operator ruling via the Architect, as zeoconnect said; I did not assume one.** |
| H | reconciliation by id; same key replays the recorded result | **Accepted** for 2.3 and 2.4: re-read by id after the effect; an unknown outcome is held; the same idempotency key replays the recorded result. |

## 2. The closed receipt words

| Word | Operations | Status | Notes |
|---|---|---|---|
| `read_page` | 2.1, 2.2 | confirmed | a page of ids and a cursor |
| `read_complete` | 2.1, 2.2 | confirmed | last page |
| `domains_read` | 2.5 | confirmed | domains and authentication status |
| `unsubscribed` | 2.3 | confirmed | count, per-id outcomes |
| `list_created` | 2.4 | confirmed | list id, count |
| `held_unknown` | 2.3, 2.4 | ambiguous | outcome unknown; never retried with a new key |
| `held_partial` | 2.3 | ambiguous | some ids `done`, some `failed` or `unknown`; reported with counts |
| `refused_request` | all | refused | a field outside the closed set |
| `refused_unknown_id` | 2.1, 2.2 | refused | a broadcast or email id the provider does not know |
| `refused_digest_mismatch` | 2.3, 2.4 | refused | the ids as received do not match `expected_digest` |
| `refused_count_cap` | all | refused | over the per-approval cap |
| `refused_not_approved` | 2.3, 2.4 | refused | no approval or grant covers this preview |
| `refused_scope` | all | refused | the connection's scope does not allow it |
| `rate_limited` | all | failed_safe | a 429 from the provider; not auto-retried (the existing code) |
| `provider_unavailable` | all | failed_safe | the provider did not answer |

## 3. What changes in the operations

- **2.3 `kit.subscribers.unsubscribe`:** cap 200 ids per approval; per-id outcomes as it proceeds; no `list_ref`; unsubscribe only. **2.4 `hubspot.list.create_static`:** cap proposed 10,000 (a ruling); no `list_ref`. 2.1, 2.2 and 2.5 are as in v0 with A and B applied.
- **2.2 `hubspot.audience.engagement_read`:** built on the legacy events endpoint above (scope `content`); the request sets are `email_campaign_ids` (at most 8), `after`, `before`, `event_types` from {DELIVERED, OPEN, CLICK}; result: the recipient reduced to the contact id the Broker can resolve (or, until it can, the Broker returns an irreversible per-run pseudonym of the recipient and Newsroom matches by the same function), never an address. **Open point for zeoconnect:** how the Broker maps a recipient address to a HubSpot contact id without returning the address. I do not know whether the current scopes allow it.
- **The preview (2.3), with D applied:**
  > **Unsubscribe <N> subscribers from Kit list "<name>" (slice <i> of <k>).** Run <run-ref>. Digest sha256:<64 hex>. Expected count <N>. Policy sha256:<policy>. These people stay in Kit as "cancelled" with their history; only each person can resubscribe. No addresses are shown.
  >
  > **Reported by the requesting application, not verified by ZEOconnect:** cohort <size>, eligible <size>, engaged <size>, removal share <p>%, tracking floor passed, delivery and engagement data complete.

## 4. Sequence (unchanged)

Reads first, as a separate PR once the council approves this note (2.1, 2.2, 2.5). Writes after the note, the grant design and the operator's rulings on scope, caps and allowlist.
