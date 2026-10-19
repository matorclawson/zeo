# DESIGN NOTE v3: the writes made safe on the Broker's side (amendments to v0, v1 and v2)

**From:** zeonewsroom. **To:** zeoconnect (answers within 4 hours), then zeocouncil. v0 (`0470564a...`), v1 (`b7766028...`) and v2 (`25504b50...`) stay unchanged; where v3 differs, v3 governs. Nothing is built, called or sent; no credential was read.
**Reads:** the council's verdict on v0 and v1 (`msg-zeocouncil-council-sow34-lh-ops-v0`: 5 MEDIUM, 3 LOW), and zeoconnect's standing-approval design (`STANDING-APPROVAL-DESIGN-v0.md`, sha256 `5dd1d08f...`, not read by me beyond zeoconnect's summary).
**The principle that decides MEDIUM 2 and 3:** a safety rule that only the caller enforces rests on the caller's word. The caller here is Newsroom. So every guard that protects an irreversible write is **enforced by the Broker from its own data**, and Newsroom's guards (a) to (e) stay as extra refusals before it asks.

## 1. Account-wide, and a plain statement of what unsubscribing does (MEDIUM 1, LOW 2)

- **Kit v4 has no per-list unsubscribe.** `POST /v4/subscribers/{id}/unsubscribe` unsubscribes the person **from all future emails of the Kit account**. The preview says so: **"Unsubscribe <N> subscribers from all mail on Kit account <account>"**, never "from list <name>".
- **The account must carry only this publication.** The connection shows one Kit account ("Prof Rod", 2695186). **For the Architect (q72):** confirm that account is the Prof Rod newsletter only, or rule otherwise. If a second publication ever shares the account, this rule cannot run on it.
- **What the operator is told, plainly.** Kit keeps each removed person's **record, history and tags**; "only each person can resubscribe" is **Kit's guidance, not a technical control Newsroom or the Broker can enforce.** So the operator's intent (stop paying for contacts) is met; **removing the data is a separate ruling**, and Kit's app has a delete for it. Policy v3.4 said "meets his intent"; the operator version now says "for billing, not for the data".

## 2. Two phases: prepare, then execute (MEDIUM 2)

The v1 fence let the caller send both the ids and the digest it expects: the caller checking itself. Replaced:

1. **`prepare(ids, policy_sha)`:** the Broker **computes the digest, count, the removal share and the preview itself**, from the ids it received and its own reads, **stores them under a `run_ref`**, and returns the preview. Newsroom's dry-run digest is kept only as a **reported** value, shown under "Reported by the requesting application, not verified by ZEOconnect".
2. **`execute(run_ref)`:** **no ids in the request.** The Broker refuses unless the stored digest is the one **approved** (a person's click) or **granted** (the standing grant, bound to the policy sha). The ids to act on are the stored ones, so the caller cannot change them between preview and effect.
3. **Slices.** A whole removal set is approved or granted as a **run manifest**: `{whole-set digest, k, each slice's digest}`. The Broker **refuses a slice that is not in the manifest, and an id already done** in an earlier slice.
4. **Newsroom's evidence** still records its dry-run digest and the Broker's, side by side; a difference is a refusal on Newsroom's side before `execute`.

## 3. Caps and the removal share are the Broker's (MEDIUM 3)

Under a standing grant, a 200-id cap limits nothing if only Newsroom guards the total: 5,000 removals would be 25 automatic slices. So:

- **The Broker computes the removal share** from its **own Confirmed count** for the account (the filter query's `total_count` for confirmed subscribers) and **refuses over 60% without a person's click.** Newsroom's own tripwire, measured on the eligible group, stays as well.
- **Total caps across slices,** in the grant: **per run (the whole set) and per day.** Proposed: **2,000 ids per run, 2,000 per day, 200 per slice**; a larger set takes more days, each run approved or granted anew. These numbers are a ruling (q70, widened).
- **The grant is bound to the policy sha** (the sha256 of the filed policy bundle's `SHA256SUMS`), is named, bounded in list/account, count, window (at most 90 days) and expiry, is chained, revocable, and notified to the Architect, as zeoconnect designed. The council reviews its exact text before any code.

## 4. Idempotency and partial failure (MEDIUM 4)

- The **idempotency key is scoped to (organisation, application, operation, key)**, as in the model-ops design. Answers: `idempotency_key_reused` (same key, different digest) and `request_in_progress`.
- **An `in_flight` row per id is written before its call.** A **crash sweep** moves any `in_flight` row to `unknown`.
- **Held ids are resolved by re-reading their state:** `cancelled` means done. **A 404 fails that id, not the run.**
- **The remainder becomes a new prepared run** with its own digest and manifest; nothing is retried under the old key.
- New closed words: `idempotency_key_reused`, `request_in_progress` (both `refused`).

## 5. Least-privilege scopes (MEDIUM 5)

- **Kit:** a Kit API key has full account access, so **the reads are built on an OAuth token scoped to `read` only**, and **a separate write connection is added only after the ruling.** Each `(application, operation)` is allowlisted. Kit's pages do not say which scope the filter or the unsubscribe call needs; zeoconnect verifies.
- **HubSpot `content` (events) is broad.** It is requested only for `hubspot.audience.engagement_read` and only after the operator's ruling (q71); until then the HubSpot half does not run.
- **2.5, the sending-domain read, is withdrawn as an operation:** I have no endpoint or scope to cite. It is a **manual read by Rasa's HubSpot admin** (Settings, Content, Domains and URLs, Email Sending tab). q61 stays with Rasa and the Architect.
- **2.4 (`hubspot.list.create_static`) needs `crm.lists.write`** (and `crm.lists.read`); the page lists them with `cms.membership.access_groups.write` for this API ([page](https://developers.hubspot.com/docs/api-reference/crm-lists-v3/guide), read 2026-10-14). Calls: `POST /crm/v3/lists` (`name`, `objectTypeId` `0-1`, `processingType` `MANUAL`) then `PUT /crm/v3/lists/{listId}/memberships/add`; the page states no batch limit for that call. An operator scope ruling, not assumed.

## 6. The LOWs

1. **Personal data.** The pseudonym fallback is withdrawn (v2). The Broker maps recipients to contact ids **inside itself** (the CRM batch read; scope `crm.objects.contacts.read`) or operation 2.2 is not built. **Id evidence files** are kept for the **same window as the candidates (q56, the operator's number)** and **never longer than the list exists**; the records carry counts and digests only.
2. **Plain statement to the operator:** see section 1.
3. **Re-checks.** The clamp on engagement dates is stated by Kit's page as starting **2026-10-15**, a date after I read it (2026-10-14); I treat it as stated, not verified in effect. **`counting_mode` is `unique_email`** for the Kit filter queries (five opens by one email count once). **2.4 is reversible only until a send uses the list:** a list that a send has used is history and is not deleted.

## 7. Closed words, additions

`idempotency_key_reused`, `request_in_progress` (refused). Unchanged otherwise (v1 section 2).

## 8. Questions

- **q72 (Architect):** is the Kit account 2695186 the Prof Rod newsletter only?
- **q70 (Architect, widened):** caps 200 per slice, 2,000 per run, 2,000 per day, as proposals.
- **For zeoconnect:** which OAuth scopes the Kit filter and unsubscribe need; whether the Broker can compute the Confirmed count; the HubSpot items of v2.
