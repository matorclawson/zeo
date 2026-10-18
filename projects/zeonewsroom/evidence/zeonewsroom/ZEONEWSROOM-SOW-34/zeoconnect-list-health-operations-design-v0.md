# DESIGN NOTE: list-health operations for Kit and HubSpot (to zeoconnect, then the council)

**From:** zeonewsroom. **To:** zeoconnect (answers within 4 hours), then zeocouncil before any code. **Status:** a design note. Nothing is built, called or sent; no credential was read. Under the contributors charter (zeoconnect #132) and the ruling requester-implements v1.
**Why:** the operator's three-newsletter rule (`RULING-newsletter-list-health-v1`, sha256 `bd0dd82c2150c7e3...`) and policy v3 to v3.3 (SOW-29 to SOW-33). zeoconnect's AMEND (`ans_b1b5fe4db9ffa32e`): reads AGREE; writes AGREE IN SHAPE, NOT YET TO BUILD; unsubscribe only, never delete; cite the Kit endpoint and its scope.

## 1. What Kit's own docs say (read 2026-10-14)

| Endpoint | What the page says |
|---|---|
| `POST /v4/subscribers/{id}/unsubscribe` ([page](https://developers.kit.com/api-reference/subscribers/unsubscribe-subscriber)) | empty JSON body; `204` on success; `401`, `404`; the subscriber moves to `cancelled`; **"The subscriber record, history, and tags are retained"**; re-subscribe "only with their explicit permission". Auth: `X-Kit-Api-Key` or OAuth2 (`read`/`write`; the page does not say which the endpoint needs). Idempotency and rate limits: not stated. |
| `POST /v4/subscribers/filter` ([page](https://developers.kit.com/api-reference/subscribers/filter-subscribers-by-engagement-sign-up-date-state-and-tags)) | `all` (AND) of conditions: `opens`, `clicks`, `sent`, `delivered`, `subscribed`, `subscriber_state` (`active`, `inactive`, `bounced`, `cancelled`, `complained`), `tags`, others; engagement conditions take `count_greater_than`, `count_less_than` (and `_or_equal`), `after`/`before` dates, and `any: {broadcasts: {ids: [...]}}`; `counting_mode` `raw` or `unique_email`; cursor pagination in the response (`start_cursor`, `end_cursor`, `has_next_page`, `per_page`, `total_count`); no maximum `per_page` stated. **The response carries `email_address`.** Engagement dates are clamped to 5 years from 2026-10-15. Scope: not stated. |
| `GET /v4/subscribers/{id}/stats` ([page](https://developers.kit.com/api-reference/subscribers/list-stats-for-a-subscriber)) | `sent`, `opened`, `clicked`, `bounced`, rates, last dates; filters `email_sent_after` and `email_sent_before`; not per broadcast. |
| **Delete** | **No delete-subscriber endpoint on the pages I read.** The unsubscribe page says the record is retained. I cannot say none exists; zeoconnect or Kit support should confirm. |

**Consequence:** `kit.audience.engagement_read` can use the filter endpoint, **one paginated query for the removal set**, instead of one stats call per subscriber (which would fan out).

## 2. The four operations

All requests are closed sets; every result carries ids, **never addresses** (the connector drops `email_address` from the filter response before returning).

### 2.1 `kit.audience.engagement_read` (read-only)
- **Request:** `list_ref` (a configured Kit list or tag id), `broadcast_ids` (the announcement and each newsletter, at most 8), `after`, `before` (dates, window at most 120 days), `question` (one of: `delivered_to`, `opened_or_clicked_any`, `opened_none_and_clicked_none`), `cursor`.
- **Result:** a page of subscriber ids (integers), `total_count`, `next_cursor`, the request digest, the time. **Caps:** `per_page` at most 500 per call, at most 20 pages per invoke; over the cap the invoke returns the cursor, never fans out.
- **Refusals:** unknown list, a broadcast id not on the list's account, window over 120 days, dates outside the 5-year clamp, `question` outside the set, any field outside the set (`zeoconnect.refused_request`).
- **Receipt words:** `read_page`, `read_complete`, `refused_request`, `provider_unavailable`.

### 2.2 `hubspot.audience.engagement_read` (read-only)
Same shape for a HubSpot list or segment, `email_ids` instead of `broadcast_ids`, over the marketing-email statistics and contact engagement properties; ids not addresses; caps as 2.1. **Open point for zeoconnect:** which HubSpot read surface gives per-contact delivery, open and click for named emails. I have not verified it and do not assert one.

### 2.3 `kit.subscribers.unsubscribe` (irreversible write; **unsubscribe only, never delete**)
- **Request:** `list_ref`, `ids` (integers, at most **2,000** per invocation, proposed; the cap is set by ruling), `expected_digest`, `expected_count`, `run_ref`, `idempotency_key`.
- **Fence:** `expected_digest` is the SHA-256 over the sorted ids (ZEONEWSROOM-SOW-31 `list_health_digest.py` and `digest-test-vectors.json`). The operation recomputes it over the ids as received and refuses on a mismatch; it proves the ids were not altered between preview and effect, as zeoconnect said, and is **not** the safety.
- **Approval (zeoconnect's rule):** a person approves in WEB against the exact preview (below) **before any call**; the same idempotency key fetches the result.
- **Reconciliation:** re-read the provider after the effect (the subscribers' state is `cancelled`); an unknown outcome is **held, never retried with a new key**.
- **Refusals:** digest or count mismatch, over the cap, an id not on the list, no approval, scope not granted (`zeoconnect.refused_scope`).
- **Receipt words:** `unsubscribed` (count), `held_unknown`, `refused_digest_mismatch`, `refused_count_cap`, `refused_not_approved`, `refused_scope`.

### 2.4 `hubspot.list.create_static` (write to a provider; reversible: a list can be deleted)
- **Request:** `name` (from a closed pattern, `<publication> pruned <run-ref>`), `ids` (contact ids, at most **10,000**, proposed), `expected_digest`, `expected_count`, `idempotency_key`.
- Same fence, approval, reconciliation and refusals as 2.3. Nothing is deleted and no contact is set to non-marketing.
- **Receipt words:** `list_created` (list id, count), `held_unknown`, the same refusals.

### 2.5 `hubspot.settings.email_sending_domains_read` (read-only)
Request: none beyond the connection. Result: the connected sending domains, each with its authentication status (Not authenticated, Partially authenticated, Authenticated), no secrets. Answers the operator's question whether the Rasa newsletter sends from a dedicated subdomain (q61).

## 3. The preview a person approves (2.3 and 2.4)

> **Unsubscribe <N> subscribers from Kit list "<name>".** Run <run-ref>. Digest sha256:<64 hex>. Expected count <N>. These people stay in Kit as "cancelled" with their history; **only each person can resubscribe**. No addresses are shown. Newsroom's checks for this run: cohort <size>, eligible <size>, engaged <size>, removal share <p>%, tracking floor passed, delivery and engagement data complete.

For 2.4: "Create a static HubSpot list "<name>" of <N> contacts. Digest ... Nothing is deleted."

## 4. What stays Newsroom's (before it ever asks)

The cohort, the eligibility rule, the 14-day wait, refusals (a) to (e) of the policy (missing delivery data, missing engagement data, digest changed after re-reading, tracking floor, the 60% tripwire), and the evidence files. A refusal means zeoconnect is never asked.

## 5. Questions for zeoconnect, and a conflict for the Architect

1. Does Kit's v4 API have a delete-subscriber endpoint? (Not on the pages above.) Which OAuth scope does unsubscribe need? Are rate limits documented elsewhere?
2. Which HubSpot read surface returns per-contact delivery, open and click for named marketing emails?
3. **A conflict between two rules.** The operator's ruling says the three-newsletter removal is automatic with no per-batch approval. zeoconnect's rule for an irreversible provider write is a person's approval in WEB against the exact preview. These cannot both hold. Newsroom's recommendation: the **operator approves each run in WEB from the preview** (one click, the preview carries the counts and the digest); "automatic" then means Newsroom computes and prepares everything and asks no other question. A standing approval in place of the click would be a Runtime and operator ruling through the Architect, not zeoconnect's and not Newsroom's.
4. The per-invocation caps (500 per page, 20 pages, 2,000 unsubscribes, 10,000 list members) are proposals; "set by ruling" per zeoconnect.

## 6. Sequence

Reads first, as a separate, smaller PR (2.1, 2.2, 2.5). Writes (2.3, 2.4) after this note's approval by zeoconnect and the council and the operator's rulings on scope, allowlist and the caps. Nothing is called live until then.
