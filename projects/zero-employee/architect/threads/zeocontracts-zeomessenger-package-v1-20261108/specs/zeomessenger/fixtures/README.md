# zeomessenger fixtures: the format, and the harness a runner must provide (major 1)

**Created:** 2026-11-08 · **Last-updated:** 2026-11-08 · **Status:** see ../../README.md, Status

A conforming implementation gives the expected result on every fixture here whose name does not start with `observed-` (section 5). This file says exactly what each fixture means, so that a runner can be written from it alone, without Messenger's source. `fixture.schema.json` (JSON Schema 2020-12) fixes the shape; this file fixes the meaning. Where they could disagree, this file wins, and the disagreement is a defect of the package.

Rules are cited as in ../behaviour.md (MLR-n, MLV-n, MLH-n). Source lines are `rodriveracom/zeomessenger@34d8b2a87285c6c36394f68baccf3582a4c5fe9f:messagelog/<file>:<line>`.

## 1. Files

- One fixture per file, at `fixtures/<operation>/<fixture>.json`, where `<operation>` is `decode-record`, `decode-value` or `history`, and the file's base name is the value of its `fixture` member plus `.json`.
- Each file is UTF-8 JSON. Its own string escapes are decoded by an ordinary JSON parser; for example `"input": "{\"a\":\"\\ud800\"}"` gives the operation the 14 characters `{"a":"\ud800"}`.
- Fixtures are independent. Each runs alone, with a fresh harness source (section 4).

## 2. Members common to every fixture

| Member | Required | Meaning |
|---|---|---|
| `fixture` | yes | The name: `valid-…` (expected to be accepted), `invalid-…` (expected to be refused) or `observed-…` (section 5). The prefix is a hint for readers; `expect.result` decides |
| `rule` | yes | The rule IDs it exercises, at least one |
| `operation` | yes | Which function it runs: section 3 or 4 |
| `expect` | yes | The expected result; its members depend on the operation |
| `derived_from` | yes | Where the expectation comes from, `repo@sha:path:line` |
| `note` | no | Free text. A runner ignores it |

No other member is allowed (the schema has `additionalProperties: false` at every level of a fixture except inside stored posts and statuses).

## 3. Decoding fixtures

### 3.1 `decode-record` (MLR)

- **Input:** exactly one of `input` (a string; the operation receives its UTF-8 bytes) or `input_base64` (standard base64 with padding; the operation receives the decoded bytes, which need not be UTF-8).
- **Run:** call the implementation's equivalent of `messagelog.Decode(bytes)` once.
- **Expect members:** `result`, and optionally `error`, `number_text`, `string_value` (sections 3.3 and 3.4). The paths start at the decoded record.

### 3.2 `decode-value` (MLV)

- **Input:** as 3.1. The bytes are a stream that may hold several JSON values one after another.
- **Run:** open one decoder over the whole stream, then call the equivalent of `messagelog.DecodeValue(decoder)` `values` times (default 1) on that same decoder, stopping at the first error.
- **Expect members:**
  - `result`: `accept` if every call succeeded, `refuse` if one returned an error (section 3.4 applies to that error).
  - `values`: how many calls to make, at least 1.
  - `then: "eof"`: after the calls, nothing but whitespace remains in the stream (in Go: the decoder's next `Token()` returns `io.EOF`). Without `then`, nothing is asserted about what remains: MLV-4 says DecodeValue leaves it to the caller.
  - `number_text`, `string_value`: as 3.3, but each path's **first segment is the zero-based index of the value read**, for example `1/next` is member `next` of the second value.

### 3.3 Paths and value checks

- A path is a sequence of segments separated by `/`; a leading `/` is ignored. Each segment selects an object member by its exact (unescaped) name, or an array element by a zero-based decimal index.
- `number_text`: `{path: text}`. The value at each path must be a JSON number whose literal text, as written in the input, is exactly `text` (MLR-6, MLV-6). `"3.0"` is not `"3"`.
- `string_value`: `{path: string}`. The value at each path must be a JSON string equal to `string` after decoding, for example U+FFFD for a replaced lone surrogate.
- A path that does not exist fails the check.

### 3.4 `result` and `error`

- `result: "accept"`: the operation returned no error.
- `result: "refuse"`: the operation returned an error and, for Decode, no record.
- `error` (only with `refuse`): the error's text must be **exactly** this string. These texts come from `messagelog` itself (behaviour.md) or from the harness source (section 4.2). Where a refusal's text comes from Go's `encoding/json`, the fixture has no `error`, and only the refusal is expected (behaviour.md, preamble).
- Value checks (3.3) apply only to accepted results.

## 4. History fixtures (MLH)

### 4.1 What runs

Build a source from `source` (4.2), build options from `options` (4.4), call the implementation's equivalent of `messagelog.History(source, options)` once, and compare the result with `expect` (4.5).

### 4.2 The source a harness must provide

The source implements History's six methods (history.md §1). Its stored data come from the fixture's `source` member, decoded with **numbers kept as their literal text**, as `Decode` does (MLR-6).

| `source` member | Required | Harness behaviour |
|---|---|---|
| `participants` | yes | `CheckParticipant(id)` succeeds when `id` is in this list; otherwise it returns an error whose text is exactly `participant absent` |
| `now` | yes | An RFC 3339 time; `Now()` returns this instant |
| `posts` | yes | The stored posts, each an object with a string `message_id`, after `$repeat` expansion (4.3). A post is stored under the name `<message_id>.json` |
| `statuses` | yes | `{message_id: status}`: the stored log statuses, after `$repeat` expansion |
| `post_names_count` | no | An integer N of at least 1. `PostNames()` then returns exactly N **empty** strings instead of the stored names. Posts stay stored and loadable by `message_id`, for example as a cursor. It lets a fixture pass the scan limit without N post bodies |
| `cancelled` | no | `true`: `Context()` returns a context that is already cancelled, whose error text is `context canceled` |
| `change_on_second_read` | no | `{message_id, field, value}`: see `LoadPost` below |

The methods:
- **`Context()`**: a live context, or a cancelled one when `cancelled` is true.
- **`Now()`**: the `now` instant.
- **`PostNames()`**: the stored names, `<message_id>.json`, sorted in ascending byte order; or N empty strings (`post_names_count`). It never fails.
- **`LoadPost(id)`**: a fresh deep copy of the post stored under `id`, with numbers keeping their literal text. An `id` with no stored post, including the empty string, returns an error whose text is exactly `post absent`. If `change_on_second_read` names this `id`: count the calls of `LoadPost` with this `id` during the History call, the cursor load included; on the **second** call, and only the second, set member `field` of the returned copy to `value` (added if absent). The stored post never changes.
- **`LogStatus(id)`**: a fresh deep copy of `statuses[id]`; if there is none, an error whose text is exactly `status absent`.
- **Read counting**, for `source_reads`: every call of `CheckParticipant`, `LoadPost` and `LogStatus` counts one read. `Context`, `Now` and `PostNames` do not count.

The three fixed error texts are the harness's own. They are not Messenger's wording; they exist so a fixture can check that History returns the source's error unchanged (4.5, `error_from`).

### 4.3 `$repeat`

Inside `posts` and `statuses`, at any depth, an object whose **only** member is `"$repeat"`, with the value `[s, n]` (a string and an integer of at least 0), stands for the string `s` repeated `n` times. Expand it before storing. An object with a `$repeat` member and any other member, or a malformed value, makes the fixture invalid: the runner must stop with an error, not treat it as data. No stored post or status may have a real member named `$repeat`.

### 4.4 `options`

`project` and `participant` (strings, required), `after` (a string; absent means `""`) and `limit` (an integer; absent means 0, which History treats as 50). They map one to one onto `HistoryOptions` (history-options.schema.json).

### 4.5 `expect`

| Member | Applies to | Check |
|---|---|---|
| `result` | all | `accept`: no error; `refuse`: an error, and no page |
| `error` | refuse | The error text, exactly (3.4) |
| `error_from` | refuse | The error is the one this source method returned, **unchanged**: in Go, the same error value (`==`), not wrapped or replaced; in any language, at least the same text, with nothing added. The text is in `error`, which is then required. Values: `source.CheckParticipant`, `source.LoadPost`, `source.LogStatus` |
| `source_reads` | refuse | The number of counted reads (4.2) before History returned |
| `rows` | accept | The `message_id` of each row, in page order, exactly this list |
| `row_count` | accept | The number of rows |
| `next_cursor` | accept | The page's `next_cursor`, exactly |
| `max_encoded_bytes` | accept | The page, encoded as Go's `encoding/json` encodes it (HTML characters escaped as `\u003c`, `\u003e`, `\u0026`), is at most this many bytes |
| `schema` | accept | The page's `schema` member |
| `observed_at` | accept | The page's `observed_at` names this instant |
| `status_value` | accept | `{"<row>/<path>": string}`: in row `<row>` (zero-based), the status record's value at `<path>` (3.3) is this string |

Every accepted page must also encode to a document valid against ../history-page.schema.json, whether or not the fixture names any page member. The one exception is an `observed-` fixture (section 5): it records behaviour outside the contract, so its page may break it; for example `observed-sha256-absent-vs-null-pass` returns a status whose `sha256` is `null`.

## 5. `observed-` fixtures

A fixture whose name starts with `observed-` records what the pinned `messagelog` does in a case the contract does **not** promise: the lone-surrogate replacement (MLR-8), invalid UTF-8 inside `DecodeValue` (MLV-5), and the non-string `sha256` cases (behaviour.md §3.2). The provider check runs them, so a change in Messenger shows up. A consumer may match them and must not depend on them. Changing the behaviour one records is allowed within major 1, with the fixture updated in the same change (compatibility.md).

## 6. What a runner checks, in order

1. The file parses, is valid against fixture.schema.json, its name matches `fixture`, and its folder matches `operation`.
2. The source and options are built as in section 4, `$repeat` strictly.
3. The operation runs once.
4. Every member of `expect` that applies is checked, as sections 3 and 4 say; an applicable member that fails fails the fixture.
5. For history, an accepted page is checked against history-page.schema.json, except for `observed-` fixtures.

A reference runner in Go is proposed for zeomessenger's own tests. It is kept in the Architect's evidence folder for this package, under `provider-check/`, and is not part of this repository, because it imports `messagelog`.
