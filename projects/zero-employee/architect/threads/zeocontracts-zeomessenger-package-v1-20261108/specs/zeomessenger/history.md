# zeomessenger: the conversation history page, `zeo.operator-message-history/v1` (major 1)

**Created:** 2026-11-08 · **Last-updated:** 2026-11-08 · **Status:** see ../README.md, Status (proposed on a branch, published once merged into main)

This is how `messagelog.History` builds one page, at `rodriveracom/zeomessenger@34d8b2a87285c6c36394f68baccf3582a4c5fe9f:messagelog/history.go` (`34d8b2a8` for short). Bare line numbers below are lines of that file. `history.go` is byte-identical on Messenger's main, 2d76776725d1. The rules have IDs in behaviour.md §3 (MLH-n); the inputs and output are in history-options.schema.json and history-page.schema.json.

## 1. The source the caller supplies

History reads through a port; it owns no store (history.go:13-26).

| Method | Contract |
|---|---|
| `Context()` | Non-nil; cancellation stops the read (MLH-12) |
| `Now()` | The observation time written to `observed_at` |
| `CheckParticipant(id)` | Existence only, not permission (history.go:17-18) |
| `PostNames()` | The existing post names as `<message_id>.json` basenames, for every post, not only the scope's (history.go:16, 116) |
| `LoadPost(id)` | The post Record for that message_id |
| `LogStatus(id)` | The current log status Record for that message_id |

The source must not create a root, acknowledge, renew authority or inject into an actor. Absence must not be read as proof that a provider operation was not accepted (history.go:13-15).

In zeoruntime today the source is relay's own store: `PostNames` lists the `posts` folder, and `CheckParticipant` loads the instance record (internal/relay/log_history.go:24-32).

## 2. The steps

1. Return the context error if the context is already done (54-56).
2. Validate `project`, `participant` and `limit`; a limit of 0 becomes 50 (57-62). Then `CheckParticipant` (63-65).
3. If `after` is set: load it, require it to be in scope, and take its key (`created_at`, `message_id`) (92-102). A cursor post whose `created_at` does not parse refuses `message.history_time_invalid` (98-101), not `message.history_cursor_invalid`.
4. List all post names; refuse more than 10000 (103-109).
5. For each name: load the post, skip it if it is out of scope, parse its key, and keep the key if it is after the cursor. Only keys are kept, not bodies (110-130).
6. Sort the keys: time ascending, then `message_id` (131).
7. For each key, in order, until the limit or the byte budget stops it:
   - load the post again and its status;
   - refuse `message.history_changed` if anything moved (MLH-10);
   - add the row if it fits the budget, else end the page (132-173).
8. Set `observed_at` to `Now()` (174).

## 3. Paging, worked from the package's own test

From history_test.go:90-110. There are four in-scope posts with the same `created_at`: `msg_a`, `msg_b` and `msg_c` from `reader`, and `msg_d` to `reader`. Three posts are out of scope: another project, another participant, and an empty project.

| Call | Rows | `next_cursor` |
|---|---|---|
| limit 2 | msg_a, msg_b | `msg_b` |
| limit 2, after `msg_b` | msg_c, msg_d | `""` |
| after `foreign`, `private`, `legacy` or `missing` | refused `message.history_cursor_invalid` | — |

The fixtures in fixtures/history/ restate these and the other rules as data.

## 4. The byte budget, worked

From history_test.go:132-150:
- Three posts each carry a body of 180 KiB. With limit 100, the page holds two rows and `next_cursor` is `msg_b`, because the third would pass 512 KiB. The next page, after `msg_b`, holds `msg_c`.
- One post of 100 KiB made of `<` characters encodes larger than the budget, because Go escapes `<` as `\u003c`, six bytes each. As the first row of its page it is refused, `message.history_row_limit`, and never skipped.

The budget counts the **Go-encoded** row, so HTML characters (`<`, `>`, `&`) cost six bytes each. A consumer reimplementing this must count the same way, or its pages will split differently (README open question 5).

## 5. Errors

| Error | When |
|---|---|
| `message.history_input_invalid` | MLH-1 |
| `message.history_cursor_invalid` | MLH-5 |
| `message.history_time_invalid` | MLH-9 |
| `message.history_scan_limit` | MLH-8 |
| `message.history_row_limit` | MLH-7 |
| `message.history_changed` | MLH-10 |
| the source's own error, unchanged | MLH-2, MLH-11 |
| the context's error | MLH-12 |

Every error refuses the whole call. History never returns a partial page with an error.
