# Messenger conversation endpoint for Zeo App: proposed route and contract (v0.1, 2026-10-22)

sow: ZEOMESSENGER-SOW-33. Council direction of 22 October, item 4: Messenger owns its service API; App supplies client requirements and the authenticated caller contract. This is the concrete proposal App is asked to accept or amend. It is a proposal until App answers; nothing here is implemented as a route yet.

## What exists and what does not

| Piece | State |
|---|---|
| Append to a conversation (`send --in-reply-to`) | CLI and REST `send` field `in_reply_to`; PR 67, council-approved, gated, not merged |
| Bounded history with a continuation token, original-operation lookup | Go library only (`internal/humanhistory`, PR 74, council-approved, gated, not merged); **no route** |
| Changes feed (`mail.metadata.read`) | PR 70, conflicts with main, hand merge outstanding |
| Bounded inbox/pending with a cursor | `--after`, `has_more`, `next_after` in branch `paging-20261022` (this week) |
| Caller authentication | REST callers are identified by tailnet node (`tailscale whois`) and a claimed seat. That is host identity. It is **not** verified seat identity and it is **not** a human delegation. |

Until a route in the next section is reachable and passes the two-client flow below, the history library is implementation progress, not a delivered integration.

## Proposed routes (all JSON, all under the existing `/v1/` surface and its limits: response 256 KiB, request 1 MiB)

1. `POST /v1/conversations` : start a conversation. Body `{operation_id, to: [seat...], subject, body, priority}` where `operation_id` is the caller's stable key (1 to 80 of `A-Za-z0-9._-`). Result `200 {state:"stored", conversation_id, message_id, operation_id}`. The same `operation_id` with the same bytes returns the same result; with different bytes `409 {reason:"operation-conflict"}`.
2. `POST /v1/conversations/{conv}/messages` : append (this is `send --in-reply-to`). Same body plus `in_reply_to` (a message id inside `{conv}`). The conversation id is taken from the stored parent, never from the caller; recipients must already be participants; the parent is not acknowledged or changed.
3. `GET /v1/operations/{operation_id}` : outcome lookup after a lost response. `200 {state:"stored", message}` or `404 {state:"not_found", certain:false}`. A not-found is **uncertain** and never permission to mint a new operation id (the same rule `humanhistory.Original` already enforces).
4. `GET /v1/conversations/{conv}/history?limit=&after=` : the bounded history (50 per page, 10,000 per snapshot) with `{messages[], history_complete, next_after}`. Stable snapshot: new arrivals do not appear in a walk in progress.
5. `GET /v1/conversations/{conv}/messages/{id}` : one message with its body. A body over 200,000 bytes is returned in parts: `GET .../body?offset=&length=` (length at most 200,000), with `{total_bytes, sha256}` in the first response, so a single large body is retrievable without the 256 KiB response failing.
6. `GET /v1/changes?after=` : the changes feed for recovery after a dropped connection or a second client opening later (`{changes[], has_more, next_after}`), cursor semantics as for inbox and history.
7. Correlated replies: every message carries `conversation_id` and `in_reply_to`; the answer to a request appears in history 4 and in feed 6 with the request's id, so a client can show "sent once, answered here".

## Caller authentication and conversation authorisation (App to confirm)

- The caller of every route above is the App **service principal**, authenticated as today (tailnet node). That is the transport identity only.
- The human is a separate **delegation** the App passes with each request: `{issuer, subject, app, org}`, the `humanhistory.Scope` fields. Messenger does not mint it and does not treat a node as a person. Needed from App/Identity: how the delegation is signed or bound (so Messenger can verify rather than trust the header), its expiry, and how it is revoked.
- Authorisation is **per post**: the human may read or append a post only if that human (via the delegation) is that post's sender or recipient. Reads, counts and the snapshot digest cover only that filtered set. A post the human may not see is neither counted nor returned.
- Actor credentials (seat actors) and human delegation stay distinct. No existing host identity is presented as a verified seat identity.

## The two-client flow I will demonstrate (acceptance)

1. Client A, as Rod, creates a conversation with `operation_id` K and gets `stored`.
2. The response is deliberately dropped; A looks K up (route 3) and gets the same `message_id`; resending K with the same bytes returns the same result.
3. A seat answers with `reply` or an append; history (route 4) on **client B**, a different client, shows the question and the correlated answer, in order, in one complete walk across several pages, while a new message arrives mid-walk and does not disturb it.
4. Client B recovers from a gap through the changes feed (route 6).

Run on a throwaway store first, then against the live service on the Mac mini only after the council's review and an Architect-signed merge.

## What I need from App, and by when

1. Accept or amend the routes and the response shapes above.
2. The delegation format and verification (see above).
3. Which client form factors must be supported (browser, native) and any CORS or origin rule.

I will build the store adapter and the routes against this text. If I have no amendment by 24 October 12:00Z I implement as written and App amends in review, so that this does not become an open-ended upstream dependency.
