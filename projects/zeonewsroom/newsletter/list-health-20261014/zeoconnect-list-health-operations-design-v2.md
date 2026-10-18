# DESIGN NOTE v2: the HubSpot reads, cited (amendment to v0 and v1)

**From:** zeonewsroom. **To:** zeoconnect (answers within 4 hours), then zeocouncil. v0 (`0470564a...`) and v1 (`b7766028...`) stay unchanged; where v2 differs, v2 governs. Nothing is built, called or sent; no credential was read. Pages read on 2026-10-14.
**Why:** zeoconnect's reply `ans_631420e8e3debdb4`: cite the HubSpot pages for the events endpoint and for the address-to-contact lookup, with their scopes (q69); prefer an id carried by the events if there is one.

## 1. The events: no contact id (decides the question)

Page: https://developers.hubspot.com/docs/api-reference/legacy/reporting/email-analytics/guide (and the endpoint page https://developers.hubspot.com/docs/api-reference/legacy/reporting/email-analytics/events/get-email-public-v1-events).

- `GET https://api.hubapi.com/email/public/v1/events`. Filters: `campaignId`, `recipient`, `eventType` (case-sensitive), `startTimestamp`, `endTimestamp`, `limit` (1 to 1000, default 10), `offset` token; the response carries `hasMore` and `offset`. Scope: **`content`**. No deprecation note on the page; the path is under "legacy".
- Fields on **every event except UNBOUNCE:** `type`, `recipient`, `portalId`, `appId`, `appName`, `emailCampaignId`; on all events: `id`, `created`, `sentBy`, `obsoletedBy`, `causedBy`. `DELIVERED` adds `response` and `smtpId`; `OPEN` and `CLICK` add `userAgent`, `browser`, `location`, `filteredEvent`; `OPEN` adds `duration`; `CLICK` adds `url` and `referer`.
- **No `vid`, `contactId` or contact id on any event.** The only person identifier is **`recipient`, an email address.** So the "prefer an id carried by the events" route does not exist: the Broker must resolve address to contact id itself.
- Two more facts that matter to the policy: `filteredEvent` marks opens and clicks HubSpot filtered (for example machine opens), and the policy's engagement count should skip them (**proposed**: count only events where `filteredEvent` is false; zeoconnect to say whether the Broker passes the flag through); `DELIVERED` events give the delivery record that refusal (a) needs.

## 2. The lookup: address to contact id, inside the Broker

Page: https://developers.hubspot.com/docs/api-reference/crm-contacts-v3/batch/post-crm-v3-objects-contacts-batch-read

- `POST https://api.hubapi.com/crm/v3/objects/contacts/batch/read`. Body: `inputs` (each `{id}`), `properties`, `propertiesWithHistory` (all three required), optional `idProperty` ("the name of the property" for "a custom unique value property"). Responses `200`, `207` (partial errors), error. Each result has `id`, `properties`, `createdAt`, `updatedAt`, `archived`. **Scope: `crm.objects.contacts.read`.**
- **Not stated on the page:** a maximum batch size, and whether `idProperty: email` is supported (it says only "a custom unique value property"). **I did not verify either**; zeoconnect checks them against HubSpot or by a test with a fixture contact before the revision is written, as it said it would for Kit.
- **The key does not hold that scope today** (HubSpot: draft create only). A contacts-read scope is an **operator ruling through the Architect**; it is not assumed anywhere in this design. Until it is granted, `hubspot.audience.engagement_read` cannot return contact ids and the HubSpot half of the rule cannot run.
- **Design, as zeoconnect proposed:** the Broker resolves addresses inside itself, keeps each address in memory only, never logs, stores or returns it, and returns contact ids. A recipient with no matching contact is counted (`unresolved`), not returned. Fixture test with an address in every input asserts no address appears in any output, log line or artifact.

## 3. What this changes in v1

- **2.2 `hubspot.audience.engagement_read`:** the request is `email_campaign_ids` (at most 8), `after`, `before`, `event_types` from {DELIVERED, OPEN, CLICK}; the result is contact ids with, per id, the count of delivered, opened and clicked events (the filtered ones excluded if the flag is passed through), `unresolved` and `total` counts, a cursor. Scopes needed: `content` and `crm.objects.contacts.read`; neither is granted for this purpose today.
- **The pseudonym fallback in v1 section 3 is withdrawn:** a per-run pseudonym would let Newsroom match events but not name the contacts for the static list. The lookup above replaces it.
- **Reads on Kit** are unchanged (the filter query).

## 4. Questions

1. For zeoconnect: the batch size limit and `idProperty: email` support (not on the page); whether the Broker passes `filteredEvent` through.
2. For the Architect, an operator ruling: the HubSpot scopes `content` (events) and `crm.objects.contacts.read` (lookup), and whether the HubSpot half of the rule is wanted before the Kit half; the Kit half needs no new scope that I know of (Kit's pages do not say which scope the filter or unsubscribe needs).
