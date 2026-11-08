# Messenger conversation endpoint: owner wire and fixtures, v0.2 (2026-10-22)

sow: ZEOMESSENGER-SOW-33 / zeoapp-SOW-34. Revises `app-conversation-endpoint-proposal-20261022.md` (v0.1 at records commit 5d7aa846) after App's amendments (`APP-AMENDMENTS.md`, six points). This is the owning wire and fixture text App asked for. **Status: source design only. Nothing here is implemented as a route, no route is activated, and no production pilot or Mac-mini activation is authorised by this document.** Masterclass and activation controls are untouched. Where a point depends on Connect or Broker facts I only have from App's note, it is marked CONNECT-OWNED and I will verify against Connect's source before building.

All routes are under `/v1/`, JSON, response ceiling 262,144 bytes (zmsgd `maxOutput`), request ceiling 1 MiB. Calls come only from the App backend (server to server). The browser never calls Messenger, so no CORS and no token custody in the browser.

## 1. Caller authentication (point 1)

- Transport: the App backend's tailnet node. This establishes transport only. It is not a human and not exclusive App custody; the real pilot needs the dedicated service identity and private store (not mine to provide).
- Human: the existing **Connect browser-delegation-v1** token, not an unsigned scope object. Header `X-Zeo-Delegation: <JWS>`. Messenger verifies the pinned EdDSA signature, `typ` = `zeoconnect-human-delegation+jwt`, exact `iss`, `aud`, `hiss`, `sub`, `org`, `app`, `classes`, `gid`, `iat`, `nbf`, `exp`, `jti`, with bounded token size, expiry and skew; then calls Broker `POST /v1/delegation/check` **on every action** with Messenger's own separately custodied check credential. No cache and no grace when the Broker is unavailable. A refusal and an infrastructure failure are different answers (section 6). CONNECT-OWNED: field list and Broker route taken from App's note; I verify against `rodriveracom/zeoconnect` `contract/browser-delegation-v1.md` and `app/delegation/token.py` before implementing.
- Stable scope: original operations and attention state are keyed by **`hiss` / `sub` / `app` / `org`**, never by `gid` or `jti`, so reauthentication does not strand a lookup.
- Human to participant mapping: the owner-verified canonical mapping; never a mailbox name the caller claims. Seat-actor controls are not relaxed for any human route.

## 2. Routes

| # | Route | Purpose |
|---|---|---|
| 1 | `POST /v1/conversations` | start a conversation |
| 2 | `POST /v1/conversations/{conv}/messages` | append |
| 3 | `GET /v1/operations/{operation_id}` | outcome lookup |
| 4 | `GET /v1/conversations/{conv}/history?limit=&after=` | bounded history |
| 5 | `GET /v1/conversations/{conv}/messages/{id}` | message detail (summary plus first chunk) |
| 6 | `GET /v1/conversations/{conv}/messages/{id}/chunks?offset=&length=` | encoded chunks of a body |
| 7 | `GET /v1/changes?after=` | changes feed (recovery), separate cursor |
| 8 | `GET /v1/attention?conversation=` and `POST /v1/attention` | shared human attention (new, point 2) |

Route 7 (changes) is the feed in PR 70, which is not yet merged; until then it returns `501 {"state":"not-built"}` and App uses history reload (App says bounded reload is enough for the preview).

## 3. Typed receipts and original operations (point 4)

Start and append request bytes are frozen with the scope in the idempotency check.

```json
POST /v1/conversations
{"operation_id":"k-2026-10-22-001","to":["architect"],"subject":"Question","body":"text","priority":"p1"}
```
```json
200 {"schema":"zeomessenger.operation/v1","state":"stored","operation_id":"k-2026-10-22-001","conversation_id":"conv_ab12","message_id":"msg-op-k-2026-10-22-001","stored_at":"2026-10-22T04:00:00.123Z","recipient_available_at":null,"acknowledged_at":null}
```
`recipient_available_at` and `acknowledged_at` are distinct nullable facts; neither is acceptance. A correlated reply is neither an acknowledgement nor work acceptance. Append additionally requires the URL conversation to equal the stored parent's conversation; recipients are confined to the existing participants; concurrent and consecutive appends by either participant are all kept.

Lookup after a timeout (`GET /v1/operations/{id}`) returns the **same** stored identity, authorised under the current stable scope (not the original token family). `404` with `{"state":"not_found","certain":false}` never licenses a new id.

| Outcome | HTTP | Body (state) |
|---|---|---|
| stored (first or replay with identical bytes) | 200 | `state: stored` as above |
| conflict (same operation id, different bytes or scope) | 409 | `{"state":"conflict","reason":"operation-conflict"}`; nothing is written |
| refused (confinement, recipient expansion, conversation mismatch, not a participant) | 403 | `{"state":"refused","reason":"<code>"}`; codes: `not-a-participant`, `recipient-not-in-conversation`, `conversation-mismatch`, `delegation-refused` |
| unknown (store stalled, outcome cannot be established) | 503 with `Retry-After` | `{"state":"unknown","reason":"store-unavailable"}` |
| pending (accepted, completion not yet established) | 202 | `{"state":"pending","operation_id":"..."}` (only if an asynchronous path is ever added; the first build never returns it) |
| not_found | 404 | `{"state":"not_found","certain":false}` |
| delegation service unavailable (distinct from refusal) | 503 | `{"state":"unknown","reason":"delegation-unavailable"}` |

## 4. History (point 3)

Order is `(created_at, post_id)` ascending, as the library does; App adapts the tuple. No invented integer sequence.

```json
GET /v1/conversations/conv_ab12/history?limit=50
200 {"schema":"zeomessenger.history/v1","conversation_id":"conv_ab12","snapshot_id":"snap_9f2c","state":"complete|partial","messages":[{"id":"msg-...","parent_id":null,"from":"architect","recipients":["human-1"],"created_at":"2026-10-22T04:00:00.123Z","subject":"Question","priority":"p1","classification":null}],"next_after":"<opaque>|null","history_complete":false}
```
- `snapshot_id` and `next_after` are tied to the same authorised view; new arrivals do not appear in a walk in progress. `history_complete` is true only on the last page of a complete walk.
- **The 10,000-message ceiling never reads as complete.** A conversation over the ceiling returns `200 {"state":"refused","reason":"history-too-large","history_complete":false}` with no truncated page, or an explicit supported walk; it is never a silent cut.
- A snapshot that no longer matches returns `410 {"state":"reset","reason":"cursor-reset"}`: the client reloads from the first page. Cursor expiry is 15 minutes. Do not confuse `next_after` (history) with the changes cursor.
- `classification` (company/project) is nullable and never blocks an authorised conversation.
- Counts, digests and the snapshot cover only posts the human may see (authorisation is per post).

## 5. Bodies: bounded encoded chunks (point 5)

I choose in Messenger: **base64 chunks with a declared decoded cap**, so JSON escaping cannot inflate the response.

```json
GET /v1/conversations/conv_ab12/messages/msg-...?  (summary only)
GET .../messages/msg-.../chunks?offset=0&length=180000
200 {"schema":"zeomessenger.body-chunk/v1","message_id":"msg-...","content_revision":"sha256:<64 hex of the whole body>","total_bytes":311877,"offset":0,"length":180000,"encoding":"base64","data":"<=240000 chars>","eof":false,"next_offset":180000}
```
Decoded cap 180,000 bytes, so data plus envelope is about 240,500 bytes, under 262,144. Offset units are bytes of the UTF-8 body. Stored message bodies are immutable, so `content_revision` (sha256 of the whole body) and `total_bytes` are constant across chunks; a mismatch means the client must start again. `eof` is true on the last chunk. An unauthorised, revoked or unavailable body returns `403` or `503` and is never shown as complete. The first compose size stays 32,768 UTF-8 bytes (App-owned limit). I measured the base64 expansion on a 300 KB body this week (`tests/message-part-v1.sh` in my paging branch: 200,000-byte raw parts overflowed 256 KiB once base64-encoded, which is why the cap is 180,000 and not the 200,000 I first wrote).

## 6. Shared human attention (point 2)

```json
POST /v1/attention
{"operation_id":"att-001","conversation_id":"conv_ab12","expected_revision":7,"mark":"read","displayed":[{"message_id":"msg-...","content_revision":"sha256:..."}]}
200 {"schema":"zeomessenger.attention/v1","state":"stored","attention_revision":8,"operation_id":"att-001","conversation_id":"conv_ab12","read":["msg-..."]}
409 {"state":"conflict","reason":"stale-revision","attention_revision":9}
```
Compare-and-set on `expected_revision`; retries with the same `operation_id` return the original outcome; a stale "read" never erases a newer explicit `mark: "unread"` (the server keeps the later intent and returns the authoritative revision). `GET /v1/attention?conversation=` returns the current revision and the read set. Reading, fetching, history and change sync **never** acknowledge work and never mark an unseen message read; organisational acknowledgement and acceptance stay separate explicit operations. App marks only bodies it fully retrieved and actually displayed. **Not built, and not designed before in Messenger:** this needs a new durable per-human record; I propose it lives with the mailbox store (one small file per human and conversation, written by atomic rename) until the SQLite store exists, and I will not start it before the council reviews this section.

## 7. Form factors and acceptance (points 6 and the closing paragraph)

Responsive desktop and phone web through App's same-origin backend, then native adoption of the same semantics; the backend works with the Mac App closed; drafts and outbox stay local and labelled, sent history and attention are shared. App's POST-only fixture transport adapts to this GET/POST wire only after these fixtures are accepted.

Acceptance, on a throwaway store first: one send despite an interrupted response (route 3 returns the same identity), a correlated Architect reply, the same complete conversation on a second client (phone) with the native App closed, shared attention (read on one client, unread on another, stale-read cannot erase it), and the refusal and session-recovery cases (delegation refused, delegation unavailable, cursor reset). Production host and activation follow the existing actual decisions.

## 8. Open questions for App and Connect

1. Connect/Broker: confirm the exact check request and response and the credential Messenger holds; I verify against Connect source before coding.
2. App: accept base64 chunks as the single body route (no raw-bytes route).
3. Architect/council: the attention record's home (section 6) before I build it.
