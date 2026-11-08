# zeomessenger: behavioural rules for the record codec and the history page (major 1)

**Created:** 2026-11-08 · **Last-updated:** 2026-11-08 · **Status:** see ../README.md, Status (proposed on a branch, published once merged into main)

These rules state what `messagelog` does at `rodriveracom/zeomessenger@34d8b2a87285c6c36394f68baccf3582a4c5fe9f` (the version zeoruntime pins in go.mod line 9; `34d8b2a8` for short). They describe that code; they do not change it. Every source citation below is `file:line` in `messagelog/` at that commit, unless it names another file. A conforming implementation, for example zeoruntime's own replacement, must give the expected result on every fixture in `fixtures/` whose name does not start with `observed-` (fixtures/README.md defines the fixture format and the `observed-` prefix). Each fixture names the rules it exercises.

"Refused" means the function returns an error and no value. Error text is given where the code fixes it. Where the error comes from Go's `encoding/json`, only "refused" is promised, not the wording.

## 1. Decoding a record (`Decode`), rules MLR

| ID | Rule | Source |
|---|---|---|
| MLR-1 | The input must be valid UTF-8 bytes, or it is refused: `invalid UTF-8`. The check is on raw bytes only (see MLR-8). | json.go:19-21 |
| MLR-2 | Object keys must be unique within each object, at every depth, compared **after** JSON unescaping (`"id"` and `"\u0069d"` are the same key). A repeat is refused: `duplicate_key`. | json.go:65-71 |
| MLR-3 | The root value must be a JSON object. An array, string, number, boolean or null root is refused: `record must be a JSON object`. | json.go:31-34 |
| MLR-4 | Exactly one JSON value. Any further value is refused: `trailing JSON`. Whitespace after the value is allowed. | json.go:28-30 |
| MLR-5 | Nesting depth: the root is depth 0, and each value inside a container is one deeper. A value (container or scalar) at depth greater than 128 is refused: `JSON nesting limit`. The check runs when a value is read, so an empty container reads nothing inside it. Hence: 127 nested arrays inside the root object, holding a scalar, are accepted, and 128 holding a scalar are refused (the scalar is at depth 129); 128 nested **empty** arrays inside the root object are accepted (the innermost array is at depth 128), and 129 are refused. | json.go:46-49, 72, 84 |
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
| MLH-9 | **Time.** Every in-scope post's `created_at`, and the cursor post's, must be a JSON string in the grammar of §3.1 and must not name the zero instant, or the whole call is refused: `message.history_time_invalid`. Out-of-scope posts are not parsed. The grammar is **not** RFC 3339: it is what Go's `time.Parse(time.RFC3339Nano, …)` accepts, which differs from RFC 3339 in both directions (§3.1). | history.go:84-90, 98-101, 120-126 |
| MLH-10 | **Consistency.** Each row's post is read again. If its time no longer parses (§3.1), or its key, its time or its scope changed, or its status's `project_id` differs from `project`, or the status `sha256` differs from the post's by the comparison of §3.2, the whole call is refused: `message.history_changed`. Nothing partial is returned. | history.go:145-148, 153-155 |
| MLH-11 | **Source errors.** Any error from `PostNames`, `LoadPost` (for any listed post, in scope or not) or `LogStatus` refuses the whole call with that error, unchanged. | history.go:103-106, 116-119, 141-144, 149-152 |
| MLH-12 | **Cancellation.** If the source's context is done, the call returns its error. It checks before any read, and before each post. | history.go:54-56, 113-115, 138-140 |
| MLH-13 | **Envelope.** On success: `schema` is `zeo.operator-message-history/v1`, `observed_at` is the source's `Now()`, `rows` is never null, and `next_cursor` is always present. | history.go:53, 174 |
| MLH-14 | **Read-only.** History creates, acknowledges and changes nothing. It returns the stored post and status records unchanged. | history.go:49-51; history_test.go:99, 120-123 |

### 3.1 The `created_at` grammar (MLH-9)

`readKey` calls Go's `time.Parse(time.RFC3339Nano, str(post, "created_at"))` and refuses an error or a zero result (history.go:84-88). `str` gives `""` for a value that is not a JSON string (history.go:186), and `""` does not parse. So the grammar is fixed by Go's standard library, not by `messagelog`. It was probed through `History` at the pin, built with Go 1.27.0, the version the pin's go.mod names (the probes and their log, probe-time.log, are in the Architect's evidence folder zeocontracts-zeomessenger-package-v1-20261108/provider-check/, outside this repository). This package promises exactly this grammar; a Messenger build whose toolchain parses differently breaks major 1 (compatibility.md).

Accepted, as one JSON string with nothing before or after (no whitespace):

| Part | Accepted |
|---|---|
| Date | `YYYY-MM-DD`: exactly 4, 2 and 2 ASCII digits; month 01-12; a day that exists in that month and year, leap years included; year 0000-9999 |
| Separator | an uppercase `T` only |
| Hour | **1 or 2** digits, 0-23 |
| Minute, second | exactly 2 digits each, 00-59 |
| Fraction | optional: a `.` **or a `,`**, then one or more ASCII digits, any number of them. Digits beyond the ninth are dropped (truncated, not rounded) |
| Offset | an uppercase `Z`, or `+` or `-`, exactly 2 digits for hours **00-24**, `:`, exactly 2 digits for minutes **00-60** |
| Instant | not 0001-01-01T00:00:00Z, after the offset is applied and the fraction truncated |

Where this differs from RFC 3339 §5.6:

| # | Input | RFC 3339 | Here |
|---|---|---|---|
| T1 | lowercase `t` or `z` | allowed | refused |
| T2 | leap second `:60` | allowed | refused |
| T3 | `,` as the fraction separator | not allowed | accepted |
| T4 | offset hours `24`, for example `+24:00` | not allowed (00-23) | accepted |
| T5 | offset minutes `60`, for example `+01:60` or `+24:60` | not allowed (00-59) | accepted |
| T6 | a one-digit hour, for example `T1:00:00Z` | not allowed | accepted |
| T7 | more than nine fraction digits | kept | truncated to nanoseconds, so `…00.0000000009Z` and `…00Z` are the same instant and sort by `message_id` |
| T8 | the instant 0001-01-01T00:00:00Z, in any spelling | allowed | refused |

A space instead of `T`, a missing fraction digit (`…00.Z`), an offset without its colon (`+0100`) or with one hour digit (`+1:00`), `+25:00`, `+01:61`, a one-digit minute or second, hour 24, and minute or second 60 are all refused, as RFC 3339's grammar also refuses them. An accepted offset is applied to find the instant: `2026-10-09T12:00:00+24:00` is 2026-10-08T12:00:00Z, and ordering (MLH-4) uses that instant.

### 3.2 The `sha256` comparison (MLH-10)

History compares the status's `sha256` with the post's as two decoded values with Go's `!=` (history.go:153). Both records come through the source. In zeoruntime, posts are read with `Decode` (zeoruntime internal/relay/log.go:94-100, store.go:149-170), so numbers keep their text (MLR-6), and statuses are built in code by `LogStatus` (log.go:591). The outcomes, probed at the pin:

| Post `sha256` | Status `sha256` | Result |
|---|---|---|
| a string | the same string | equal: the row is kept |
| a string | a different string | `message.history_changed` |
| absent, or JSON `null` | absent, or JSON `null` (any mix) | equal: passes, so the check checks nothing |
| a number | a number with the same text (`1` and `1`) | equal |
| a number | a number with different text (`1` and `1.0`) | `message.history_changed` |
| `true` or `false` | the same boolean | equal |
| any type | a different type, or absent on one side only | `message.history_changed` |
| an object | an object | **Go runtime panic**, whatever the contents |
| an array | an array | **Go runtime panic**, whatever the contents |

The contract states `sha256` as a string on both records (messagelog-record.schema.json). The last two rows are outside the promise: no fixture expects a panic.

## 4. What is not promised

- **No snapshot.** A page is a live observation. Two pages may see different states, and a cursor is not a change feed (history.go:49-51).
- **No authorisation.** Neither decoding nor History authorises anything; the caller authenticates the reader and checks scope first (json.go:13-14, history.go:13-18).
- **No proof of delivery or of work.** A post or a status says nothing about whether a provider received a message or a seat started work (runtime-boundary-v1.md:10-11 on main).
- **No error wording from `encoding/json`.** Only the strings named above are fixed.
- **Not covered:** a `sha256` that is not a string. §3.2 records what happens: an object on both sides or an array on both sides makes History panic; other non-string cases compare as §3.2 says; absent or `null` on both sides passes. Fixtures named `observed-sha256-*` record the non-panic cases. Whether Messenger should refuse these is README open question 3.
