**Created:** 2026-10-25 · **Seat:** zeomessenger · **Actor:** Claude Code 2.1.310 pid 41321, matormini · **Evidence cutoff:** 2026-10-25 18:30Z · **Status:** `CHECKPOINT` (execution delta; answers the operator direction of 17:31Z)

# Execution delta

## Summary

- **PR 102 (per-seat index) is mergeable and the evidence now covers its code.** When I started, the PR head `5f5b7f6` conflicted with main (Makefile only). I merged main into it in a worktree (`fe90e64`): `make verify` exit 0, 46 suites, hermetic 165/0; mutants 11 of 11 killed. While I did that, **someone else pushed to the PR branch** (`70d4d34` main merge at 17:32Z, `358f928` index privacy 0700/0600 at 17:56Z, both committed as Mator Clawson, the shared git identity). I did not make those pushes and my own push was rejected as non-fast-forward, so I abandoned my merge. The current head `358f928` differs from my gated tree in 4 files (47 lines, `bin/zmsg`, `cmd/zmsgd/ownindex.go`, its test, `tests/own-index-v1.sh`); on `358f928` I ran `go test -race ./cmd/zmsgd` (ok), `own-index-v1` (24/0) and the mutants (11/11 killed). I have **not** re-run the full `make verify` on `358f928`; whoever pushed it should hold that evidence, and the Architect should confirm who that was. The earlier validation in the PR text covered `1e9349e`, two commits before `5f5b7f6`.
- **Digest cap, partial containment:** printing is bounded (5 entries, 8 KiB, courtesy as a count). **Collection is not bounded yet.** `attention-v1` and `doorbell-v1` asserted old behaviour (p2 listed by id); I changed them to the new contract (courtesy as a count). Full gate on the final head is still to run.
- **Contention, measured by ancestry (17:36Z):** the "220 watchers" were 34 top-level `zmsg wake/watch` processes plus 222 forked subshell copies. 26 directory `find`s were alive, each under its own `zmsg inbox/pending` caller; 28 inbox and 4 pending callers were waiting. I stopped nothing.
- **Monitoring:** the sampler's units are MB (script header, `footprint_mb`). For pid 41321 `footprint -p` says 240 MB (peak 258 MB) at ~17:40Z; the sampler's 225 MB at 17:33Z is the same quantity. **No alert has ever fired** (no `alerts.log`), so the 8 GB/16 GB mail path is untested end to end by use.
- **SQLite on main:** neither SQLite package is on the live read path. Gap list below.

## 1. PR 102: verified state

| Fact | Evidence |
|---|---|
| Exact head now | `358f9286a28d9effcd32cfc6d7d7e08b828312dc` (GitHub, updated 18:11Z), branch `zeomessenger/own-index-20261025`; first seen by me as `5f5b7f6` (3 commits `1e9349e`, `b0da2cd`, `5f5b7f6`) |
| Review state | no reviews, no comments, no CI checks on the PR (GitHub API); the PR text says the council reviewed in two rounds, which I have not seen |
| Mergeable | CONFLICTING at `5f5b7f6`; MERGEABLE at `358f928` (someone merged main at 17:32Z; Makefile keeps both `own-index-v1` and `prepush-env-v1`) |
| Gate evidence before today | `1e9349e` only (records `7ba3bfa7c`); not the head |
| Gate today | my merge `fe90e643cea08df2f5fd0911635986e749e23325` (main + `5f5b7f6`): `make verify` rc 0 at 18:17Z, "all 46 suites passed", hermetic-v1 165/0, DIRTY 0 |
| Mutants | 11 of 11 killed at `fe90e64` and at `358f928` (PR text said 8 of 8 at `1e9349e`) |
| On `358f928` | `go test -race ./cmd/zmsgd` ok; `own-index-v1` 24/0; full `make verify` not run by me |
| My push | rejected (non-fast-forward) because of the two pushes above; nothing of mine is on the PR branch |

Correctness conditions asked for, read from `bin/zmsg` in the PR and the PR's own tests:

| Condition | Finding |
|---|---|
| Missing/incomplete index cannot look empty | **Holds.** No manifest, root-sum mismatch, age > 900 s, no `.complete`, seat not registered before the build, seat's `.lst` absent: all return 1 and the caller lists the directory. Empty `.lst` means "known, no mail". |
| New messages visible, including writes outside zmsgd | **Partly.** Mail sent or answered through `zmsg` is appended to a per-generation tail and unioned at once. Mail written by anything else (direct relay call) appears only at the next build: pause is max(30 s, 2 x last build) up to 300 s, hard bound 900 s, and `index_age_s` is returned (stderr note past 120 s). That is the documented limit, not full freshness. |
| Restart and interrupted rebuild | **Holds by design:** `MANIFEST` replaced last and atomically, readers refuse an incomplete generation, and re-check the generation after reading. Tests O11/O12 cover future manifest and publish-while-reading. I did not run a kill-during-build drill against a real zmsgd. |
| Refresh cannot accumulate overlapping scans | **Holds for the builder** (one build at a time, pause scaled to last build). **Not for readers:** when the index is unavailable every caller falls back to its own `find`. That fallback has no admission control; it is today's contention. |

Remaining actions to release (owners): review the merged head (Architect/council); merge; `make stage` (login keychain unlocked by the operator in his own shell) then `zmsg upgrade --install` at a Mac sitting (Runtime/operator); zmsgd default `-own-index auto` needs no plist change (PR text, not tested by me). The review (council) is the next gate if the PR text's two rounds are not yet closed on `358f928`. **Forecast:** I control none of the steps after that; I expect relief in the sitting that installs it, and I will not give a clock time.

Dependency of 102 on SQLite: none. It is retired when the SQLite store is authoritative.

## 2. Contention (read-only)

| Measure, 17:36Z | Value |
|---|---|
| matching `ps` lines | 381 |
| `zmsg wake/watch` lines | 256 = 34 top-level + 222 forked copies (a copy's parent is itself a zmsg process) |
| `find . -maxdepth` processes | 26, each with a distinct parent (zmsg inbox/pending), ages up to 3.5 min |
| `zmsg inbox` / `pending` / `notify --hook` callers | 28 / 4 / 4 |
| Parents of wake children | 26 under `zmsg-codex-wake` pid 52779; 16 under a `claude` session pid 11127; 5 under pid 91642 (13 days old) |

Redundant or orphaned: not established. The 13-day-old session 91642 and 16 children of 11127 are the first candidates for their owners to inspect. Asked of Runtime by mail (`msg-zeomessenger-messenger-rt-hetzner-contention-20261025`); I do not signal other seats' processes. Warming job: I have not found or measured it; its state is Runtime's to report.

Admission control for expensive reads (single flight for the fallback `find`) is the missing piece; `inbox-singleflight-v1` exists for the relay scan path, not for this listing. I have not designed it yet.

## 3. Digest cap: output vs collection

| Bound | Status |
|---|---|
| Output: 5 entries, 8 KiB (1536 B reserved for header), p0 first, courtesy as count, "more available" and `zmsg pending` pointer, applied to notify, notify --all, wake, doorbell | done; `tests/digest-cap-v1.sh` 12/12; told-marking covers the whole set so there is no re-announce |
| Existing suites | `attention-v1` 93/0 and `doorbell-v1` 19/0 after changing 5 assertions from "p2 listed by id" to "courtesy count" |
| Full gate on the final head | not yet run (needs a quiet machine; run after the 102 push gate) |
| Collection: `unread_json` reads every unread row, `digest_header` filters the whole set with `jq` | **not bounded** |
| Local hook responsiveness when Messenger is slow | **not verified.** Remote prompt hook: PR 87/89 merged. Local notify/wake call `unread_json` synchronously. |

Ships as: "printing cap, partial containment" once its gate passes. Next: hooks read a bounded cached metadata file written by one owner (this is the PR 87/89 pattern for the remote client; to be reused, not duplicated).

## 4. SQLite already on main: gap assessment tied to code

Neither is imported by `zmsgd` or the `zmsg` CLI. `internal/mailstore` is used by `cmd/storebench`; `internal/deliverystore` by `internal/deliverysvc` and `cmd/zmsg-deliveryd` (the `-02` shadow).

| Capability asked | Where it exists | Gap |
|---|---|---|
| Indexed mailbox queries, bounded pages | `deliverystore.Unread(seat, after, limit)` uses partial index `deliveries_unread (seat, seq) WHERE noticed_at IS NULL`, limit 50, no bodies | only **unread**; no read-but-unanswered ("pending") page; no inbox of already-read mail |
| Cursors under late arrivals | cursor = `seq` (INTEGER AUTOINCREMENT, arrival order), not a timestamp: a late write gets a larger seq | cursor persistence exists (`cursors` table); the client contract (PR 83 paging) is not wired to it |
| Bodies on demand | `Body(seat, id)`; list returns `preview` only | the 100-character preview is stored at accept time; legacy import must compute it |
| Transactional send/reply, dedup | `Accept(opKey, m)` with `operations` digest table (idempotent; same key different content conflicts) | replies and the `final`/thread relation: `parent_id` and `conversation_id` columns exist, but no "answered" state and no reply operation |
| Read state independent of unanswered | `deliveries.delivered_at`, `noticed_at` | `noticed_at` is acknowledgement; there is **no obligation/answered column**, so pending cannot survive "read" without new schema |
| `messagelog` semantics (entries, posts, log_state, carried-forward rows, participants, registry) | `internal/mailstore` implements `messagelog.TransactionStore` with `posts` and `entries` blobs and index `entries_by_recipient (to_instance, log_state)` | `EntriesFor` returns whole records (bodies included) for one recipient and `ListEntries` scans all: no page limit, no cursor. It preserves semantics but not the performance goal. |
| Legacy writers fenced | none | `bin/zmsg` writes JSON files directly and also calls the relay; every writer, including the relay and `messagelog/` (owner ZEO-RT), must route through one authoritative writer. Not started. |
| Receipts / registry relationships | not modelled | CLI receipts file is not to be rewritten (ZEO-LEDGER chain head); migration must leave it alone and record counts only |
| Backup and restore | `deliverystore.Backup`, `VerifyBackup(path, requireNonEmpty)` | restore drill under new writes not shown |
| Query plans | `INDEXED BY deliveries_unread` forces the plan; no `EXPLAIN QUERY PLAN` recorded in a test | to produce on a 100,000-message synthetic set |

**Rollback after SQLite accepts writes.** Correction accepted: the untouched file store is a recovery baseline for the period before cutover only. Plan: after cutover the database is the only writer; rollback before the first admitted write is exact; after it, rollback means exporting the database back to the file layout with a verified count and hash per message (new work), or accepting loss of nothing by staying forward. I will define the export as a required acceptance step, not an assumption.

**Smallest missing integration (what I will implement):** a read-only first slice, behind zmsgd's REST, that serves inbox and pending pages from `deliverystore` with an added `answered_at` column and a pending partial index `(seat, seq) WHERE answered_at IS NULL AND priority <= 1`, imported from a **copy** of the file store with a per-message count and hash check. Query plans and a 100,000-message run on a synthetic set come with it. No cutover, no write to live data.

## 5. Settled deployment facts, carried forward

- **Linux payload needs no Mac keychain.** Dated evidence: `execution-plan-20261024-1930Z.md` section 2: built 24 Oct in a clean detached checkout of `c107e46`, `go1.27.0`, rc 0, with the keychain locked. The Mac `make stage` still needs the login keychain unlocked; that is separate.
- **Hetzner -02 status:** last recorded (24 Oct plan): relay accepted, target clean, nothing installed; remaining steps (a) to (d) in that plan. **Current status:** asked of zeo-rt by mail at ~17:40Z; no reply yet. I will not restate an old status as current.

## 6. Table

| Work item | Stage | Evidence | Remaining | Owner |
|---|---|---|---|---|
| PR 102 per-seat index | implemented, tested (full gate 0 at my merge `fe90e64`; targeted tests and mutants at head `358f928`); council review per PR text (unverified); mergeable; not merged, not installed | `fe90e64`, `358f928` | review, merge, stage, install, then consumer timing | Architect, zeo-rt, operator (unlock) |
| Listing cache (preserved patch) | implemented; breaks 3 suite checks | earlier mail | drop after 102 is installed, on Architect's word | zeomessenger |
| Digest cap | printing bound done, gate pending | `16b22d1` on worktree branch | gate, PR, collection bound, hook cache | zeomessenger, zeo-rt (integration) |
| Fallback-listing admission control | not started | section 2 | design + test | zeomessenger |
| Pending/inbox pages from SQLite (read-only slice) | not started | section 4 | schema column + index, import, query plans, 100k run | zeomessenger |
| PR 83 paging, PR 94 notify cache | open, not read by me | - | review/rebase | zeomessenger |
| Hetzner shadow | unknown today | asked zeo-rt | their reply | zeo-rt |
| Monitoring | sampler running, units MB, no alert ever fired | `footprint -p` 240 MB | an alert drill is Runtime's | zeo-rt-seats |

## Next action

Ask the Architect who pushed `70d4d34`/`358f928` and whether the full gate exists on `358f928`; then the digest-cap gate, then the read-only SQLite slice.
