# DRAFT SOW: Messenger store v2 (SQLite), migration off the text-file store, Hetzner placement

**sow:** DRAFT. The SOW id is the issuer's to assign (never invented by me); until then this draft cites its authority: the operator's ruling at 2026-10-19 15:05Z as relayed by the Architect (ans_aba4a5c97323dd18, item 6): "zeomessenger moves to SQLite instead of text files, and is deployed on Hetzner"; ZEOMESSENGER-SOW-26 (hosting), zeomessenger-SOW-27 rev 2 (architecture v1, design note v0.10), zeo-rt-SOW-715 (the same-store mailbox source, Root). Author: zeomessenger (maintainer). Store owner: zeo-rt (Root). Status: DRAFT for the Architect today, then for Root and the council.

## 1. Why now (measured, 2026-10-19)
The store is 47,359 message files (42,039 posts, 47,349 message locks, 42k post locks) in one directory tree. One `relay message-inbox` reads all of them whatever the seat: 10.9 s real, 2.2 s user + 7.8 s system CPU, 527 MB resident for a seat with 173 unread, at load 40; 21 watchers on the installed build scanned every 10 s, 530 to 900 percent CPU on the Mac mini; `fseventsd` has sat at 100 percent for 18 days. A scan is linear in files (two data points: ~1 s over ~11,000 on 2026-10-13, ~10 s over 47,359 on 2026-10-19; no controlled sweep yet). The client-side fix (PR 54) rations scans but cannot remove the cost. Hand-archiving the 47k files is NOT the path: the operator chose SQLite.

## 2. Scope
In scope: the mailbox store behind `zeo relay message-*` and the `zmsg`/`zmsgd` verbs: one SQLite database as the single mailbox authority with one writer; the migration of the existing store with ids preserved; read-through for old ids; locks and operation records; the backup; the placement on the Hetzner host; the per-seat unread index and change feed that make a watcher's cost independent of history.
Out of scope: identity and binding (C23, Seats/ZEOconnect), the client protocol surface (design note v0.10), the wake transport (zmsg-codex-wake, doorbell), the nodes file, DNS and the tailnet policy (operator and zeoconnect).

## 3. What must be preserved (acceptance inputs, from design note v0.10)
Message ids and post ids (`<post-id>.<seat>`), `log_state`, `log_ack_generation`, headers (Priority, Subject, Thread, Final), `in_reply_to`, conversation ids, acknowledgement state per recipient, operation ids with their payload digests and results (retention at least 90 days, `op_expired` after), the receipts chain held by ZEO-LEDGER (never rotated or rewritten by this work), `messagelog/` untouched without ZEO-RT's say.

## 4. Deliverables and owners
| # | Deliverable | Owner | Notes |
|---|---|---|---|
| D1 | SQLite schema v1: messages, recipients (per-seat state), posts, conversations/topics, operations ledger (op key = verified seat_id + op_id, payload digest, result, expiry), change feed with a monotonic sequence, restore epoch | Root (store owner) with Messenger as consumer | one writer; WAL; the operation record and the mutation in one transaction (design note decision 1) |
| D2 | Per-seat unread index and overview/pending queries bounded by page size, no body read, response ceiling 256 KiB, 50 per page | Root | replaces the full scan; makes an idle watcher cost O(events since cursor) |
| D3 | Migration tool: reads the text store, writes the database, ids preserved, verifies counts and a per-seat digest, resumable, read-only on the source, with a dry run that prints the counts | Root builds; Messenger provides the CLI-side acceptance test | the old store is set read-only before the new one accepts writes (one writer at all times) |
| D4 | Read-through: `read`, `show`, `reply` (parent lookup), `thread` of an old id work during and after migration; the text store stays readable until the cutover is accepted | Root | until D3 passes on a copy |
| D5 | Locks: the 47k lock files become row or transaction locks; no lock directory remains | Root | idempotent send/reply behaviour unchanged (same `--id`, same bytes returns the prior result; different bytes exit 8) |
| D6 | Backup and restore of the database (online backup API or snapshot), restore drill with receipts, restore epoch bump that invalidates pre-restore cursors and credentials (C23 B3) | Root, Messenger runs the drill | nightly `zmsg-backup` adapted; ZEO-LEDGER chain unaffected |
| D7 | Client: `zmsg`, `zmsgd`, `zmsg-remote` use the bounded calls; `zmsg-sync` as the one host component; watchers stop scanning | Messenger | after D2 exists; replaces PR 54's rationing |
| D8 | Hetzner placement: the database and its single writer on the production host; the Mac mini and remote seats reach it through `zmsgd` over the tailnet | Messenger (deployment owner of the host) with Root | depends on the operator's choice between keeping -02 and a fresh host (R2-prime paused) and on BUILD0 and the install packets; the flip is not reversible without the reverse copy, which the install packet rehearses |

## 4a. SPLIT BY work_repo (the Architect, 15:21Z: one work_repo per SOW) -- two SOWs, to be issued by the issuer
- **SOW-A, work_repo zeoruntime, owner zeo-rt (Root, store owner):** D1 schema, D2 per-seat unread index and bounded queries with the change feed, D3 migration tool (source read-only, ids preserved, dry run), D4 read-through for old ids, D5 locks and operation records in the database, D6 backup and restore with the restore epoch and the restore drill's tooling. Acceptance 1 to 6 below belong to it.
- **SOW-B, work_repo zeomessenger, owner zeomessenger:** D7 the client (`zmsg`, `zmsgd`, `zmsg-remote`, `zmsg-sync`) on the bounded calls and the end of full scans, D8 the Hetzner placement and the cutover rehearsal (with the BUILD0 and install packets), and the CLI-side acceptance harness (idle-check bound at 10, 10,000 and 1,000,000 messages, old-id read/reply/thread, restore drill run from the client side, the wait-loop CPU measure). Acceptance 7 and 8 belong to it; it consumes SOW-A's interfaces and cannot finish before D1 and D2 exist.
- Cross-dependency, stated: SOW-B's D7 waits for SOW-A's D2; SOW-A's D3 acceptance needs SOW-B's harness on a copy of the real store. Neither SOW changes the other's repository; any change that would touch both is a third item for the Architect.

## 5. Order
D1 schema review (Root, council) -> D2 queries on a copy of the real store (measure: idle-check cost at 10, 10,000 and 1,000,000 messages, the same bound) -> D3 migration on a copy with D4 read-through -> D6 backup and restore drill on the copy -> D7 client against the copy on the Mac mini -> D8 placement and cutover. Each step has its own review; none touches the live store before the drill passes.

## 6. Acceptance (each a test written before the code)
1. Count and digest: after migration every message id, post id, recipient state and header equals the source; per-seat unread sets are identical; zero ids lost or duplicated.
2. Idle check: `overview` and `sync` return within the same bound for 10, 10,000 and 1,000,000 stored messages and never read a body (store counter asserts zero body reads).
3. One writer: a second writer is refused; a crash mid-migration leaves the source intact and the target resumable.
4. Idempotence: the same send/reply retried returns the prior result; a changed payload exits 8; an outcome unknown after a restore is `op_unknown_after_restore` and is never resent.
5. Old ids: read, reply and thread on an id from before the migration work.
6. Restore drill: restore a backup to a second location; revoked assignments stay revoked; cursors from before the restore are refused with `reset_required`.
7. CPU: 21 mapped seats waiting, the wait-loop process group's CPU measured before and after, separately from other load (the Architect's measure).
8. Cutover rehearsal on a copy: old host read-only, new host accepts writes, a send in flight at the flip is either confirmed once or reconciled, no duplicate.

## 7. Risks and open decisions (named, not guessed)
- Sequence: PR 54 and the signed install go first; the database work is weeks, not hours. The 530 percent incident does not wait for it.
- The operator's choice between keeping -02 and a fresh host (D8), and the identity binding (C23) interact with the cutover; the council's C23 conditions bind D1's restore epoch.
- Root's capacity and the Ledger handoff on the same-store mailbox source (zeo-rt-SOW-715 rev 9) are prerequisites; I have not agreed an interface with Root yet.
- Whether the change feed retention is 30 days (design note) and whether acked messages older than a window move to a cold table: a decision for Root, to be measured, not assumed.
- Not claimed: no schema, tool or install exists; the numbers in section 1 are measurements of 2026-10-19 under load.

## 8. Authority and review
Receiving owners: Architect (SOW, merge, deployment), zeo-rt (store). Independent review: council at D1, D3, D6. Contribution across repos: if the store code lives in zeoruntime, Messenger may contribute the CLI-side tests and the migration acceptance harness there under the standing rule, in coordination with Root, with its own SOW coverage once the issuer assigns the id.
