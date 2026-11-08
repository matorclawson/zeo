# zeomessenger: behavioural rules for the record codec and the history page (major 1)

**Created:** 2026-11-08 · **Last-updated:** 2026-11-08 · **Status:** DRAFT, interface state proposed (not mocked)

These rules state what `messagelog` does at `rodriveracom/zeomessenger@34d8b2a8` (the version zeoruntime pins). They describe that code; they do not change it. Every rule cites `file:line` in `messagelog/`. A conforming implementation, for example zeoruntime's own replacement, must give the same result on every fixture in `fixtures/`. Each fixture names the rule it exercises.

"Refused" means the function returns an error and no value. Error text is given where the code fixes it. Where the error comes from Go's `encoding/json`, only "refused" is promised, not the wording.

## 1. Decoding a record (`Decode`), rules MLR

| ID | Rule | Source |
|---|---|---|
| MLR-1 | The input must be valid UTF-8 bytes, or it is refused: `invalid UTF-8`. The check is on raw bytes only (see MLR-8). | json.go:19-21 |
| MLR-2 | Object keys must be unique within each object, at every depth, compared **after** JSON unescaping (`"id"` and `"id"` are the same key). A repeat is refused: `duplicate_key`. | json.go:65-71 |
| MLR-3 | The root value must be a JSON object. An array, string, number, boolean or null root is refused: `record must be a JSON object`. | json.go:31-34 |
| MLR-4 | Exactly one JSON value. Any further value is refused: `trailing JSON`. Whitespace after the value is allowed. | json.go:28-30 |
| MLR-5 | Nesting depth: the root is depth 0, and each value inside a container is one deeper. A value (container or scalar) at depth greater than 128 is refused: `JSON nesting limit`. So 127 nested arrays inside the root object, holding a scalar, are accepted; 128 are refused. | json.go:46-49, 72, 84 |
| MLR-6 | Numbers keep their literal JSON text (Go `json.Number`): `3`, `3.0`, `1e2` and `-0` stay distinct. A consumer must not normalise them when it re-encodes or compares a record. | json.go:23 |
| MLR-7 | Empty or truncated input is refused (the error comes from `encoding/json`; for empty input it is `EOF`). | json.go:24-27, 50-53 |
| MLR-8 | An escaped lone surrogate such as `"\ud800"` is not refused; Go replaces it with U+FFFD. This is observed behaviour, not a promise (see compatibility.md). | json.go:19 (raw-byte check only) |

## 2. Decoding a receipt value (`DecodeValue`), rules MLV

`DecodeValue` reads one value from a decoder the caller owns. zeoruntime uses it for delivery and business-result receipts, then checks for trailing data itself (zeoruntime internal/relay/messages.go:281-292).

| ID | Rule | Source |
|---|---|---|
| MLV-1 | Any single JSON value is accepted, including scalars and arrays. Objects inside it are Records. | json.go:41-44, 55-57 |
| MLV-2 | Duplicate keys, after unescaping, are refused at every depth: `duplicate_key`. | json.go:69-71 |
| MLV-3 | The same nesting limit as MLR-5, counted from the value read; the limit cannot be relaxed by the caller. | json.go:38-40, 46-49 |
| MLV-4 | It stops after one value. Trailing data is **not** checked; the next value stays in the decoder for the caller. | json.go:38-40; json_test.go:45-61 |
| MLV-5 | Invalid UTF-8 inside strings is **not** refused here (unlike MLR-1); Go replaces it with U+FFFD. A consumer that needs the MLR-1 guarantee for receipts must check the bytes itself. | json.go:41-44 (no utf8.Valid call) |
| MLV-6 | Numbers keep their literal text, as MLR-6. | json.go:42 |

## 3. The history page (`History`), rules MLH

The algorithm is set out step by step in history.md. These are its rules.

| ID | Rule | Source |
|---|---|---|
| MLH-1 | **Input.** `project` and `participant` must match `^[A-Za-z0-9][A-Za-z0-9._:-]{0,255}$`, and `limit` must be 0 to 100, or the call is refused: `message.history_input_invalid`. A limit of 0 means 50. | history.go:57-62, 178-185 |
| MLH-2 | **Participant.** The source's `CheckParticipant` must succeed; its error is returned unchanged. Existence is checked, not permission. | history.go:17-18, 63-65 |
| MLH-3 | **Scope.** A post is in scope when its `project_id` equals `project`, and either its `from_instance` equals `participant` or a string element of its `recipients` equals `participant`. Non-string recipient elements are ignored. | history.go:66-79, 187-196 |
| MLH-4 | **Order.** By the parsed `created_at` instant, ascending, then by `message_id` in byte order. Different time-zone offsets naming the same instant sort as equal times. | history.go:84-91, 131 |
| MLH-5 | **Cursor.** `after` must name a post that loads and is in scope, or the call is refused: `message.history_cursor_invalid`. The page holds only posts strictly after the cursor's key. | history.go:92-102, 127 |
| MLH-6 | **Page end.** At most `limit` rows. `next_cursor` is the last row's `message_id` when more rows remain, and `""` when the page reaches the last row in scope. | history.go:133-136, 170-172 |
| MLH-7 | **Byte budget.** 4096 bytes are reserved for the envelope. Each row costs its JSON length plus 1. A row that would pass 524288 bytes ends the page, with `next_cursor` at the previous row. No row is skipped: if the first row alone does not fit, the call is refused: `message.history_row_limit`. | history.go:30, 132, 157-168 |
| MLH-8 | **Scan limit.** If the source lists more than 10000 post names, in scope or not, the call is refused: `message.history_scan_limit`. | history.go:28, 103-109 |
| MLH-9 | **Time.** Every in-scope post's `created_at` must parse as RFC 3339 (fraction optional) and must not be the zero time, or the whole call is refused: `message.history_time_invalid`. Out-of-scope posts are not parsed. | history.go:84-90, 120-126 |
| MLH-10 | **Consistency.** Each row's post is read again. If its key, its time or its scope changed, or its status's `project_id` differs from `project`, or the status `sha256` differs from the post's, the whole call is refused: `message.history_changed`. Nothing partial is returned. | history.go:141-155 |
| MLH-11 | **Source errors.** Any error from `PostNames`, `LoadPost` (for any listed post, in scope or not) or `LogStatus` refuses the whole call with that error, unchanged. | history.go:103-106, 116-119, 141-144, 149-152 |
| MLH-12 | **Cancellation.** If the source's context is done, the call returns its error. It checks before any read, and before each post. | history.go:54-56, 113-115, 138-140 |
| MLH-13 | **Envelope.** On success: `schema` is `zeo.operator-message-history/v1`, `observed_at` is the source's `Now()`, `rows` is never null, and `next_cursor` is always present. | history.go:53, 174 |
| MLH-14 | **Read-only.** History creates, acknowledges and changes nothing. It returns the stored post and status records unchanged. | history.go:49-51; history_test.go:99, 120-123 |

## 4. What is not promised

- **No snapshot.** A page is a live observation. Two pages may see different states, and a cursor is not a change feed (history.go:49-51).
- **No authorisation.** Neither decoding nor History authorises anything; the caller authenticates the reader and checks scope first (json.go:13-14, history.go:13-18).
- **No proof of delivery or of work.** A post or a status says nothing about whether a provider received a message or a seat started work (runtime-boundary-v1.md:10-11 on main).
- **No error wording from `encoding/json`.** Only the strings named above are fixed.
- **Not covered:** the behaviour of a non-string `sha256` (it crashes, see README open question 3), and of an absent `sha256` on both post and status (it passes, see open question 3).
