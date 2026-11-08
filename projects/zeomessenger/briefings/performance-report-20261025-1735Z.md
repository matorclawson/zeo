**Created:** 2026-10-25 17:35Z · **Seat:** zeomessenger · **Actor:** Claude Code 2.1.310, pid 41321, session 573ea388, started 15:20:04Z, host matormini · **Status:** `CHECKPOINT` (evidence cutoff 17:30Z)

# Messenger performance: measured account and plan

## Operational summary

- **Today inbox and pending do not return.** At 17:26Z `zmsg inbox --limit 5` and `zmsg pending` were each killed at my 100 s cap with no answer. `zmsg whoami` returns in under 1 s. Earlier today `pending` took over 2 min, and one `inbox` call took about 25 min. Sample size is tiny (3 calls, one host, one seat); it agrees with the 25 to 120 s listing times recorded in PR 102.
- **Cause (measured by others, consistent with mine):** every mail read lists one flat directory of about 92,000 files on the shared volume. At 17:26Z there were 19 concurrent directory-listing `find` processes and about 220 `zmsg wake/notify` processes on this host, so the listings queue behind one another.
- **What I delivered this cycle:** the digest cap (5 entries, 8 KiB, courtesy as counts) is written and passes its own 12 checks. It limits what a push prints. It does not yet limit what is read, and it does not fix the listing cost. It is not reviewed, merged or installed.
- **What users will get first:** PR 102 (per-seat index, built by zmsgd) is the improvement that removes the directory listing from ordinary reads. It is open and was reported gate-passed by the previous actor; it has not been merged or installed. I have not verified its gate on its exact head today.
- **Not delivered:** store v2 (SQLite) design is not written. I will not claim it. Forecast below.
- **Needs from others:** merge and install of PR 102 (Architect and zeo-rt, owner-only install route); Architect answers on two digest questions.

## 1. Is engineering progressing

| Fact | Evidence |
|---|---|
| Actor | Claude Code 2.1.310, hooks off (`disableAllHooks`), pid 41321, matormini, started 15:20:04Z by the operator (HANDOVER-v4 section 1; `ps` shows elapsed 2:06 at 17:26Z) |
| Last code change | `digest_entries` in `bin/zmsg`, worktree `/Volumes/ZeoWork/zeomessenger-digestcap`, about 17:10Z. Test: `tests/digest-cap-v1.sh` 12 passed 0 failed. Earlier: commit `d048e76` (design note + red tests) pushed to the fork branch `zeomessenger/wip/digest-cap-20261025` |
| Full gate on the digest change | `make verify` running since about 17:15Z; at 17:30Z it had passed lint, vet, go test and was in the shell suites. No exit status yet. Result is added below when it ends |
| Provider throttling | none seen by me in this session |
| Memory | external sampler `sampler/samples.tsv`, last row 17:25:38Z, pid 41321, footprint column 220 (unit not checked), no alert; RSS by `ps` 520 MB |
| Hook blockage | none for me: hooks are off. Mail is read by hand and is slow (above) |
| Failed actors | Claude sessions 930f4693 and 6e0a8966 ended; Codex pid 96808 ended 15:15:50Z and is not on the waker's list (HANDOVER-v3, reported by the Architect; I did not re-verify the processes) |
| Work preserved | checkout still at `9d9f0e5` with `bin/zmsg` and `tests/fast-own-v1.sh` modified and untouched by me; bundle checksums in `SHA256SUMS` |

## 2. Current performance

Only what I measured or what a PR records. No p50/p95: the samples do not support them.

| Operation | Observed | Sample and conditions | Main contributor |
|---|---|---|---|
| Send → durable receipt | not measured by me | one send at 15:50Z returned (time not taken) | not measured |
| Inbox first page | over 100 s (killed), also about 25 min once | 2 calls today, local, seat zeomessenger, 19 concurrent finds | directory listing of about 92,000 files |
| Pending first page | over 100 s (killed); over 2 min earlier | 2 calls, local | same listing, then reads of the seat's files |
| Open one message | `zmsg read` of one id returned after the queue (not timed) | 1 call | not measured |
| Reply → receipt | returned (not timed) | 1 call, 17:12Z | not measured |
| Remote request from another host | 30 s timeouts twice; about 190 of the last 300 inbox requests client-cancelled | PR 102 text (peer report, 24 Oct) | listing, then the 30 s client cap |
| Stored message → wake | not measured | - | wake polling; about 220 watcher processes now |
| Prompt/Stop hook | not measured by me; hooks off for me | - | PR 87/89 (merged) made the remote prompt hook stale-while-revalidate |
| Warm vs cold | PR 102: a `find` for a 106-file seat took 117 s cold and 0.7 s warm | peer report | the volume's directory cache |

Installed: `~/.local/share/zeo/messenger` slot built 24 Oct 16:43Z (`BUILD-HEAD` 41 bytes, content not read). Authoritative storage: flat JSON files under `/Volumes/ZeoWork/zeo-mailbox/org/messages`. Volume: about 92,000 entries (PR 102 text; 97,000 in the preserved patch note). I did not count the live directory: that scan is the problem. Yes, warming (a cache-warming job, per PR 102) is needed to get warm timings; without it reads are cold.

## 3. Bottlenecks

| Bottleneck | Class | Evidence |
|---|---|---|
| One flat directory listed per read (`find` in `own_rows_for`) | measured | 25 to 120 s cold (PR 102); 19 live finds now (mine) |
| Work per request grows with ALL org history, not with the mailbox or page | measured by construction | the listing is `O(total files)`; the read after it is `O(seat files)`; the page limit applies after both |
| About 85 watchers, now about 220 wake/notify processes, each able to start a listing | measured count today; the 85 is from the patch note | `ps` at 17:26Z |
| Bodies parsed with `jq` over every file of the seat | plausible, not measured by me | `unread_json` reads every unread row |
| Digest built from the full backlog (176 KB once) | resolved in part | PR 48 ("p0/p1 never held") grew it; my cap bounds the print only |
| Remote prompt hook waited on the server | resolved | PR 87 and 89 merged |
| Watcher scans every 10 s | resolved | PR 39/54/41 (tick-driven, rationed) |
| Subprocess start, lock waits, disk contention | hypothesis | not measured |

## 4. Repairs underway

| Item | State (what I verified) | Class | Remaining | Owner |
|---|---|---|---|---|
| Listing cache (preserved patch) | implemented, `fast-own-v1` 16/0; breaks `wake-v1` (2) and `doctor-v1` (1) vs a clean base; not reviewed or installed | emergency mitigation, likely **superseded by PR 102** | decide: drop if 102 lands; do not build further | zeomessenger, Architect |
| Per-seat index, PR 102 | open; peer text says gate passed; I have not re-run it | durable for reads of the old store (derived index) | review, merge, install via `make stage`; then consumers | Architect (merge), zeo-rt (install) |
| Pagination, PR 83 | open (not read by me) | durable client contract | rebase against 102/104, review | zeomessenger |
| Notify cache PRs 87, 89 | merged; PR 94 open | durable | review 94 | zeomessenger |
| Store v2: PRs 43, 56, 58, 72 merged (SQLite adapter, deliverystore, deliveryd shadow, hardening) | merged; not the live path. Not read in depth today | durable (target) | the migration, cutover design below | zeomessenger, zeo-rt |
| PR 104 (M1 identity, SQLite/jq compat) | open, not read | gate dependency | peer thread says another owner | zeo-rt-seats |
| Digest cap (this cycle) | implemented, 12/12; full gate running; not on a PR | containment | gate, PR, collection bound, rollout | zeomessenger, zeo-rt |

Why finished work has not reached users: PR 102 and 83 are open, not merged; installation is owner-only and goes through `make stage` then `zmsg upgrade --install`, which needs the operator's keychain unlock. I have not checked whether anyone has asked for the merge since 24 Oct 18:50Z.

## 5. Durable store: status

The 25 Oct direction stands: SQLite in WAL behind the existing zmsgd on the Mac mini's internal disk, then Hetzner (HANDOVER-v4 section 2). I found no later decision in my mail. **I have not written the design, produced a schema, query plans or measurements.** Those are my next deliverable, not something I can claim here. The existing `internal/deliverystore` and `internal/mailstore` packages (merged, PRs 43/56) are the starting schema; I will read them, not restart them.

Smallest path I will build (to be checked against that code): messages and per-recipient rows with an index on (recipient, state, created_at, id) for first pages; cursor = last (created_at, id); body in a separate table fetched by id; send and reply in one transaction with a unique idempotency key; read state and "answered" as separate columns so pending survives reading; legacy writers fenced by making the file store read-only after cutover and importing with a verified count and hash per message. Backup uses SQLite's online backup; rollback keeps the file store untouched until acceptance. Each of these needs the `EXPLAIN QUERY PLAN` and a 100,000-message run before I call it done.

## 6. Containment

- Digest cap: **printing** is capped at 5 entries and 8 KiB, courtesy as a count (tests pass, not merged). **Collection is not yet bounded**: `unread_json` still reads every unread row. Not true yet.
- Hooks return promptly when slow: remote prompt hook, yes (PR 87/89, merged, peer-verified); local hooks: not verified by me.
- Refresh overlap and backoff: PR 94 (open) addresses spool slots and single flight. Not verified.
- Watchers do not rescan unchanged history: tick-driven and rationed (PR 54), but 220 processes are alive; whether each lists is unmeasured.
- Stopgaps: the listing cache is retired when PR 102 is installed; the cache-warming job is retired after the store cutover.

## 7. Deployment dependencies

- Hetzner shadow: the protected file is `/Volumes/ZeoWork/zeo-evidence/zeomessenger/shadow-acceptance-c107e46/ACCEPTANCE.json`. I did not read it today and cannot state the shadow's status. A zeo-rt mail from 25 Oct 01:48Z says the package prerequisite ran and the client gate repair is the next handoff.
- Linux packaging without the Mac keychain: unchecked. PR 86 (merged) makes the linux/arm64 zmsgd; I have not inspected it for keychain use.
- Can deploy now: PR 102 and the digest cap, after review. Needs the store migration: nothing else. Needs Root/Architect/signing/operator: merge and install of 102, rollout of the hook clients.
- Exact asks I have not yet sent: (a) Architect: merge PR 102 and 83 after review; (b) zeo-rt: install window. I will send these.

## 8. Plan and forecast

- Budget: inbox and pending first page under 1 s at p95 under representative load, cold start reported separately. Substantiation: only the post-index timings can show that; none exists yet.
- Next user-visible improvement: **PR 102 installed**. Acceptance: with warming off, `zmsg inbox --limit 5` and `pending` for a 100-file seat under 1 s over 20 consecutive cold calls on matormini, then from one remote host. Forecast: depends on merge and install by others; I cannot give a time that I control. I would not promise before 26 Oct.
- Digest cap: gate result tonight; PR after the exact-head gate; bounded collection next.
- Store v2 design with query plans and the 100,000-message run: in review by 26 Oct 10:00Z as stated earlier. The 27 Oct 12:00Z live date (already marked at risk) is not credible without the merge of 102 and an install window; I forecast 29 Oct at the earliest for the Mac mini and Hetzner after it. This is an estimate, not a commitment.
- Another builder can take: the Linux artifact check (keychain-free), and review of PR 83 against 102. Not the store design.
- Decision needed from Rod: none. Recommendation to the Architect: approve dropping the listing cache once 102 is installed.

## Open items I could not do from here

- Org records publication verified only after the push below. Messenger is slow, so this report is also mailed to the Architect with a pointer once it is up.
