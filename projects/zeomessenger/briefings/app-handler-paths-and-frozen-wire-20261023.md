# Conversation endpoint: handler paths and frozen send and attention wire (2026-10-23)

sow: ZEOMESSENGER-SOW-33 / zeoapp-SOW-34. Architect ruling 14:08Z: zeoapp may author the human HTTP handlers against a throwaway store; nothing activates. This freezes what zeoapp needs. It refines `app-conversation-endpoint-wire-v0.2-20261022.md`; where they differ this file governs. Design and boundaries only: no route exists today.

## Base and files

Base: gold main `81994790b06cc1e9ca016f839c966d9442088fae`, plus PR 74 (`internal/humanhistory`, head `c67eecbd`, open) which the handlers call for history and original-operation lookup. Until 74 merges, branch from its head.

| Path | Status | Content |
|---|---|---|
| `internal/humanapi/handlers.go` | NEW | handlers for routes 1, 2, 3, 4, 6 (v0.2 numbering) |
| `internal/humanapi/wire.go` | NEW | request/response structs, validation, error states |
| `internal/humanapi/handlers_test.go` | NEW | handler tests on a throwaway store |
| `internal/humanapi/testdata/` | NEW | credential-free fixtures generated from the handlers |
| `cmd/zmsgd/main.go` | EDIT, one hunk | mount `/v1/conversations`, `/v1/operations/`; nothing activated unless `-human-api` is set (default off) |

Route 5 (message detail) is SUMMARY ONLY; bodies come only from route 6 chunks (the v0.2 table wording "summary plus first chunk" is withdrawn). Route 7 (changes) stays `501 not-built`. Route 8 (attention) is frozen below but built by me after the council reads it.

## Frozen send wire (routes 1 and 2)

Request fields. Route 1: `operation_id`, `subject`, `body`, `priority`, `to` all required. Route 2: `operation_id`, `in_reply_to`, `body`, `priority` all required; `in_reply_to` is the id of an existing message in the URL conversation (the stored parent; never inferred from the latest message; an id outside the conversation is refused `conversation-mismatch`); route 2 takes NO `subject` and NO `to` (a supplied `subject` or `to` is refused `unexpected-field`; recipients come from the stored conversation, and a `to` is `recipient-not-in-conversation`). A field that is absent stays absent: there are no mutable defaults, and a missing required field is `400 missing-field`. Limits: `operation_id` 8-64 chars `[A-Za-z0-9._-]`; `body` UTF-8, 1..32768 bytes; `priority` `p1` or `p2` (no p0); `subject` 1..200 chars; `to` 1..8 participant ids.
Frozen context and `request_digest`: sha256 over the canonical JSON of the object {scope:{hiss,sub,app,org}, route:"start"|"append", conversation_id (route 2 only), in_reply_to (route 2 only), to (route 1 only, sorted, de-duplicated), subject (route 1 only), priority, body}. Canonical JSON = keys sorted at every level, UTF-8, compact separators (no spaces), no HTML escaping (`<`, `>`, `&` stay literal), integers without exponent, absent fields omitted (never `null`), strings escaped only as JSON requires. `gid` and `jti` are NOT in the scope. Same `operation_id` with the same digest returns the SAME stored result with HTTP 200 and `replayed:true`; a different digest or scope is `409 operation-conflict` and nothing is written. Result states and HTTP codes as in v0.2 section 3 (stored 200, conflict 409, refused 403, unknown 503 with Retry-After, not_found 404 with `certain:false`).

## Frozen attention wire (route 8)

`GET /v1/attention?conversation=ID` -> `{schema:"zeomessenger.attention/v1", conversation_id, attention_revision:int, read:[message ids], has_more:bool, next_after:string|null}`; `read` holds at most 1000 ids per page, oldest first; follow `next_after` until `has_more` is false.
`POST /v1/attention` -> body `{operation_id, conversation_id, expected_revision:int>=0, mark:"read"|"unread", displayed:[{message_id, content_revision}]}`; `displayed` has 1..200 entries; `content_revision` is the body sha256 the client fully retrieved. Success `200 {state:"stored", attention_revision, operation_id, read:[ids changed by this call]}`. A stale `expected_revision` returns `409 {state:"conflict", reason:"stale-revision", attention_revision:current}` and the client re-reads.
Unread semantics: `mark:"unread"` removes the ids from the read set and records an explicit intent at the new revision. A later `mark:"read"` for the same id succeeds only if its `expected_revision` is at or after that unread revision; otherwise that id is skipped and reported in `skipped:[{message_id, reason:"newer-unread"}]` (still HTTP 200). So a stale read never erases a newer explicit unread. Reading, fetching, history, chunks never change attention and never acknowledge work. `operation_id` replays return the original result.

Honest limits: attention needs a new durable per-human record (one small file per human and conversation, atomic rename) that does not exist; numbers above (200, 1000, 8 recipients, 32768 bytes) are mine to set and are frozen here.

## Amendment 14:20Z

Route 2 now requires `in_reply_to` and the digest includes it (App's amendment, accepted). Canonical JSON rules are fixed above. Attention and the rest unchanged.
