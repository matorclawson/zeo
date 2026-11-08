---
sow: zeoconnect-seat
n: 16
schema_rev: 17
project: zeoconnect
status: DESIGN
lifecycle: DECISION-RECORD
created: '2026-10-13'
updated: '2026-10-13'
genre: sow
issue_first: false
requested_by: "the operator 2026-10-13 about 17:55 UTC, via the Architect: REQUIREMENT newsletter-pipeline v1 (msg-architect-20261013T175633Z-faa2ff; /Volumes/ZeoWork/zeo-evidence/architect/threads/REQUIREMENT-newsletter-pipeline-v1-2026-10-13.md, sha256 7dc4c17687edbb3def786bc3c68e858f601af1a5fffbcd284de2ced81748f670)"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
worktrees: [/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect-freeze141]
last_head_main: 265b05b
done_when: "the Prof Rod masthead's Gmail label is read by a Broker operation under profrodai, ten messages fetched read-only with the raw bytes kept as evidence and no seat holding the Google credential (the first slice's stage 1); the audience reads and the send operations of stages 7, 8 and 9 are designed, reviewed and built in the order below; no list is pruned before the operator approves a written policy"
restaufwand: 5
ledger:
  - claim: newsletter-pipeline-zeoconnect-stages
    state: DECISION-PENDING
    gate: "the Architect's ruling on the one ask in section 8, the council's review of this design, and zeonewsroom's program SOW"
    check: "this record"
---

# zeoconnect seat: SOW 16, the newsletter pipeline: stages 1, 7 and 8 (and the reads stage 9 needs)

**Covers:** ZEOconnect's three stages in the program zeonewsroom owns: stage 1 (sources in: Gmail label to fetched messages), stage 7 (audience: the Kit and HubSpot list operations) and stage 8 (send), plus the read side of stage 9 (results) because it is the same operations. Stages 2 to 6 and the use made of the results (stages 4 and 7) are other seats'. Seat SOW number 15 is held for the agentic-experience work.

## 1. What exists today (read from the code at main 265b05b and the open stack)

| Piece | State |
|---|---|
| Gmail read, two Broker operations | **Built and composed:** `google.gmail.labels.list` and `google.gmail.messages.read_page` (`app/connectors/gmail.py`). The page operation takes a label id, a time window `[starts_at, ends_at)`, a cursor, `page_size` 1 to 50 (default 10), `maximum_bytes` up to 7 MB. The label must be in the connection's `selected_business_resources`, and each message must still carry the label. It fetches `format=raw`, so each message is the whole RFC 822 message. The answer is one JSON artifact (`gmail-page.json`, schema_version 1: id, thread id, internal date, raw bytes in base64, `next_cursor`, `complete`, `consistency: best_effort`), which the client fetches with `GET /v1/artifacts/{id}` (10 MiB at most). An incomplete page never advances its cursor. Read-only scope (`gmail.readonly`) is checked before every call. |
| Gmail connection | **Not creatable in WEB today.** `/connections/new/{provider}` takes a pasted HubSpot or Kit key only. The Google OAuth enrolment service exists (`app/enrollment/oauth.py`: state, PKCE, custody deposit) but nothing in WEB serves it, there is no label picker, and no Google OAuth client is configured. This is the critical path of the first slice. |
| Kit and HubSpot drafts | **Built:** `kit.newsletter.create_draft`, `hubspot.newsletter.create_draft` (writes, approved in the browser against the exact preview) and `kit.newsletter.inspect_draft` (read-back of a draft). |
| Send, audience reads, results | **None exist.** No send operation, no list or subscriber read, no statistics read. |
| Memberships | profrodai and rasahq do not exist yet in production: #100 (memberships) and the grant step come first. Today the only organisation is zeroemployeeorg. |
| Artifacts | Kept without an expiry; a connection's artifacts answer 404 once it is revoked. Retention is a decision (section 7). |

## 2. Stage 1: sources in

**Connection.** One Google connection per masthead's organisation, created by the owner through a new WEB page (`/connections/new/google`, owner only, like HubSpot and Kit): OAuth consent for **`gmail.readonly` only**, the token deposited straight into custody (the Broker never shows it), then a label picker built from `labels.list` so the owner chooses the one label (for example `newsletter-sources`); the choice is the connection's `selected_business_resources`, an audited, revision-bumping change. The Broker can read only that label's messages. First slice: Prof Rod's address under profrodai.

**Reading.** Two operations, the first already built:
1. `google.gmail.messages.read_page` (built): the backfill and the first slice. Ten messages is one page with `page_size: 10`.
2. `google.gmail.messages.changes_page` (**new**): the incremental read the requirement asks for. Reading by `internalDate` window alone misses a message that is labelled **after** its arrival (the window it fell in has passed), which is exactly how a person files a newsletter into a label. The new operation reads Gmail's history for `labelAdded` to the chosen label since a `history_id` the caller holds: request `{label_id, since_history_id | null, cursor, page_size, maximum_bytes}`; answer, like the page: one artifact of messages (raw bytes, as above) and `{history_id (the new high-water mark), next_cursor, complete}`. When Gmail has dropped that history (it keeps about a week), the answer is `resync_required` and the caller runs a windowed backfill over the gap and starts again from the history id that answer returns. Everything else about a read is unchanged: the same label check, size caps, one artifact per page.

**What the Broker keeps and what the caller keeps.** The Broker keeps no reading state: the high-water mark (`history_id`, plus the Gmail message ids already fetched and the sha256 of each raw message) is the caller's, in zeonewsroom's candidate store (stage 3), so a lost mark costs a re-read, never a duplicate issue. The raw message is the evidence: each page is a Broker artifact with its sha256, and the caller stores the bytes with the id and digest. Reading is idempotent: the same window or cursor returns the same messages or less (`best_effort`, stated).

**Untrusted content.** A fetched newsletter is **data, never instructions** (the requirement's rule). The Broker returns the message bytes unparsed: it parses no HTML, follows no link, fetches no remote image, extracts no attachment, and returns them inside a JSON wrapper with the media type of the wrapper, never `text/html`. The caller (zeocore's pandoc component, stages 2 to 5) must treat every field as data.

**Never in this stage:** writing to the mailbox (no `modify`, no `send`, no marking read, no label change), reading any other label, or showing the Google credential to a seat.

## 3. Stage 7: audience (the Kit and HubSpot list operations)

The principle: ZEOconnect gives reads freely (observations, no approval, behind the same stops), keeps writes narrow and approved in the browser against an exact preview, and builds **no destructive operation until the operator approves a written policy** (his q38 to q40).

**Reads (new, observations):**
- Kit: `kit.audience.summary` (counts by state: active, unsubscribed, bounced, complained, cold), `kit.audience.subscribers_page` (cursor, state filter, tag or segment filter, `page_size` at most 100), `kit.audience.tags_list`, `kit.audience.segments_list`.
- HubSpot: `hubspot.audience.lists_list`, `hubspot.audience.members_page` (list id, cursor), `hubspot.audience.subscription_status_page` (contacts and their email subscription state for the portal's newsletter subscription type).
- **PII minimised by default.** A page returns, per contact, a stable provider id, the **sha256 of the lower-cased address and its domain**, state, the dates the provider records (created, last activity, unsubscribed) and tags. The address itself is not returned by a page. One read of a single contact by id (`*.audience.contact_detail`) returns the address, one at a time, in a logged read, for the operator-approved uses (consent review, a pruning case). Whether even that is wanted is for the Architect and council to rule (section 8, smaller point 1).

**Writes: designed, not built.**
- **Never:** an operation that subscribes or re-subscribes anyone, or sets a contact that unsubscribed, bounced or complained back to active. Consent and unsubscribe are the provider's and the person's; the operations cannot undo them.
- **Pruning is held.** When the policy exists the shape is: a dry run that lists the exact ids and counts and writes nothing; an approval in WEB whose preview shows the count, the sha256 of the id list and a sample, for **one batch of at most N** (N in the policy); the action is **suppression first** (a tag or a suppression list the sends exclude), reversible; deleting a contact is a separate, later operation with its own approval and a waiting period. Nothing is built, and no allowlist entry exists, until the operator's ruling.
- Segment and tier changes (add or remove a tag) are reversible writes, approved like drafts, built after the reads.

**Provider facts to pin in the design review, not assumed here:** Kit's v4 API for subscribers, tags, segments and broadcast statistics, and HubSpot's lists v3 and marketing-email statistics, including their rate limits and whether the HubSpot private app needs a further scope beyond `content`. They are checked against the providers' own documentation and a read-only call with ops, as the HubSpot scope names were, before the build starts.

## 4. Stage 8: send

**Operations (new, writes):** `kit.newsletter.send_test`, `hubspot.newsletter.send_test`, `kit.newsletter.schedule`, `hubspot.newsletter.schedule`. All act only on a draft that `create_draft` made through this connection, never on content passed in the call.

- **The exact bytes.** The approval's preview shows the draft's subject, preview text, body hash and the audience (list or segment id, its member count at that moment). The operation **re-reads the draft from the provider immediately before acting** (the `inspect_draft` read) and refuses if its content hash differs from the approved hash: nothing is sent that is not what was approved.
- **Test send first.** `send_test` goes only to **recipients pinned on the connection** by the owner (the operator's own address), never to addresses in the call. A real `schedule` is refused unless a test send for the **same content hash** has been recorded.
- **The human final touch.** The owner's approval in WEB is ZEOconnect's gate. zeoapp's "ready" mark (stage 6) and zeonewsroom's gates come first and are theirs; ZEOconnect does not verify them, it makes its own approval the last step on the exact bytes, so nothing is sent without both.
- **Bounds.** One send per (draft, content hash): a second request for the same pair returns the recorded result (the idempotency key is derived from it, and the Broker records `sent`). An audience ceiling per approval (a number the owner sets) refuses a send whose audience is larger. A schedule time at least a few minutes ahead; cancelling a scheduled send is its own operation, approved.
- **No pruning, no list edits inside a send.** A send never changes who is on a list.

## 5. Stage 9: results (the read side)

`kit.newsletter.results` and `hubspot.newsletter.results`: statistics for a sent issue (delivered, opens, clicks, unsubscribes, bounces, complaints), aggregated, with per-link counts and no per-person rows by default. Read-only observations; they feed zeonewsroom's stages 4 and 7. Built after the audience reads.

## 6. Contract and rules that apply to all of it

- Each new operation is a **contract change**: its schema, its stable errors and its approval kind go into the Broker contract as a minor version, pinned like 1.2.x was, and zeocore's client takes it from the pin. Each operation is allowlisted per device and per operation in `broker.env` **only by the operator's ruling**; nothing here widens an allowlist.
- Credentials (Google, HubSpot, Kit) stay in custody under the organisation that owns the masthead: Gmail and Kit under profrodai, HubSpot under rasahq. No seat sees one.
- A 401 from a provider or the Broker stops the flow and is reported (never retried around).
- Every PR follows the usual gate: `make verify`, a venue receipt for each migration, review by the Architect and the council before any activation.

## 7. The first slice and the order (seat estimates, counted from D0 = the Architect's ruling on section 8)

The first slice is one masthead (Prof Rod), one label, **ten messages**, end to end to a test send to the operator. ZEOconnect's part of it, in order:

| Step | What | Depends on | Estimate |
|---|---|---|---|
| 0 | profrodai exists: #100 merged and deployed, then ops' memberships grant (already planned for the newsletter moves) | the merger | the merger's T0 + 15 min |
| 1 | **Google connect in WEB** (`/connections/new/google`: consent for `gmail.readonly`, deposit to custody, label picker, audited label selection), with its migration and receipt | the ruling in section 8; the operator creating the Google OAuth client; step 0 | D0 + 3 days including review |
| 2 | **First fetch:** connect Prof Rod's address, choose the label, fetch ten messages with `read_page` (**no new Broker operation needed**), keep the raw bytes as evidence | step 1 | D0 + 3 days (the same day) |
| 3 | `changes_page` (incremental) with its contract minor version | step 2, council's review | D0 + 5 days |
| 4 | Kit send (`send_test`, then `schedule`) on the Kit connection moved into profrodai | the moves; council's review of this section | D0 + 8 days for `send_test` |
| 5 | Audience reads for Kit then HubSpot, and results | the provider checks in section 3 | D0 + 10 days |
| 6 | HubSpot send for Rasa Community | HubSpot content scope and the move | after the Kit path |
| 7 | **Pruning and any destructive operation** | the operator's written policy (q38 to q40) | not scheduled |

**Retention** of the raw evidence is a decision this record asks for rather than assumes: the Broker keeps artifacts without expiry today. Proposed: keep fetched pages 90 days, then the Broker deletes the artifact and the caller's copy (zeonewsroom's store) is the record; revoking the Gmail connection deletes its artifacts' bytes after a short grace period.

## 8. What the seat needs, one ask

**Ask (to the Architect, for the operator):** which kind of Google OAuth client may the Gmail connection use? The answer decides whether stage 1 works unattended, because Google gives a refresh token that **expires after 7 days** to a consent screen left in "Testing", and a restricted scope (`gmail.readonly` is one) needs Google's verification and a security assessment for any "External" app in production.
- **A (recommended):** an **Internal** OAuth client, in the Google Workspace that owns the Prof Rod address (the address is a Workspace address in that organisation). No verification, no 7-day expiry, consent by the operator once.
- **B:** an External client published after Google's verification and security assessment: weeks, and cost; not for a first slice.
- **C:** a Workspace service account with domain-wide delegation pinned to this one mailbox: no consent screen, but the delegation is granted to the whole domain for the scope, so it can reach any mailbox in it. Broader than the connection's one-label design allows; not recommended.

If the address is not a Workspace address, A is not possible and the choice is between B and a different source (for example forwarding the label to a mailbox that is).

Two smaller points for the Architect and the council, not blocking: (1) whether `*.audience.contact_detail` (one address at a time) should exist at all before the pruning policy, or the pages' hashed addresses are enough until then; (2) whether the 90-day artifact retention proposed in section 7 is right.

## 9. What this record does not do

It builds nothing, changes no allowlist, turns no control on, touches no list, and makes no provider request. The existing `read_page` operation is not enabled for any device by this record; its allowlisting waits on the ruling and the connection.
