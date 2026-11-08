# DRAFT SOW-A (linked to SOW-B): Messenger store v2 in the Runtime relay store (SQLite single mailbox authority)

**sow:** DRAFT; the id is the sole issuer's to assign (none reserved or invented here). Authority: the operator's ruling at 2026-10-19 15:05Z as relayed by the Architect (ans_aba4a5c97323dd18; issue instruction msg-architect-storev2-issue-1521); ZEOMESSENGER-SOW-26; zeo-rt-SOW-715 rev9 (same-store mailbox source, Root-only) which this does NOT supersede. Author of the draft: zeomessenger. **Owner: zeo-rt (Root, Runtime architectural receiver). work_repo: rodriveracom/zeoruntime.** Linked draft: SOW-B (work_repo rodriveracom/zeomessenger, owner zeomessenger). Original unsplit draft: records 59c805b1b1bdec4983147019a38e0215108a9911, file DRAFT-store-v2-sqlite-sow-20261019.md, 7,831 bytes, sha256 59a75ad209672589abffcb9dbfe0c4af304ed29bf03bf4243daaa56639042593 (immutable; kept beside this draft).

## 1. Why
The relay store is a directory of text files: 47,359 message files (42,039 posts, 47,349 message locks). `relay message-inbox` (Store.Inbox, baseline 482: ListMessages(false), read and validate all files, then filter) has no limit, since, cursor, per-seat count or index (zeo-rt's run, evidence fe607bde9). One scan: 10.9 s real, 2.2 s user + 7.8 s system CPU, 527 MB for a seat with 173 unread (2026-10-19, load 40). 21 watchers produced 530 to 900 percent CPU. Client rationing (PR 54) cannot remove the cost.

## 2. Scope (Runtime store, this repo only)
D1 single-authority SQLite mailbox schema, one writer, atomic operations, change feed with a monotonic sequence, restore epoch. D2 bounded, indexed per-seat queries (unread, overview page, pending) that read no body, 50 per page, 256 KiB ceiling. D3 migration API: read-only source, dry run, resumable, ids preserved, counts and per-seat digests verified. D4 explicit old-id read-through (get, reply parent lookup, thread) during and after migration. D5 transaction lock and idempotency authority replacing the 47k lock files (same key and bytes returns the prior result; different bytes conflict). D6 backup and restore API with the restore epoch bump and nonrollback fence.
Out of scope: any Messenger client or script (SOW-B), identity and binding (C23, Seats/ZEOconnect), the Ledger commitments store and survey migration 951e (frozen, Ledger-owned), the receipts chain (ZEO-LEDGER), `messagelog/` ownership, the nodes file, DNS, tailnet policy, any key, account or App.

## 3. Overlap disposition with zeo-rt-SOW-715 rev9 (Root completes the claim list; I cannot read rev9's text)
715 rev9 already covers the same-authoritative-SQLite mailbox source in Root's work_repo. Rule for this SOW: each still-unimplemented source claim of 715 is assigned to ONE covered writer and chain, and this SOW cites it; none is duplicated, none is claimed done. Mapping proposed (Root corrects): D1, D5, D6 are the product-side obligations of 715 rev9's same-store source; D2 and D4 are new product obligations (bounded queries, old-id read-through) not in 715; D3 is the migration of the existing text store into that single store. Obligations moved here or retained by 715 are listed by Root in a table appended before issue. The Ledger04 commitments/survey migration 951e is a separate chain: do not assume store v2 means "migration 2" or a second SQLite file or writer; the actual migration ordinal and chain are coordinated with Ledger before any schema is written.

## 4. Preserved (acceptance inputs)
Message and post ids (`<post-id>.<seat>`), `log_state`, `log_ack_generation`, headers (Priority, Subject, Thread, Final), `in_reply_to`, conversation ids, per-recipient acknowledgement state, operation records (op key = verified seat_id + op_id, payload digest, result, expiry; retention at least 90 days), Ledger attribution receipt chain, immutable originals, C23 prerequisites (restore epoch, exact generation equality).

## 5. Acceptance (each a test written before the code)
1. Count and digest after migration: every id, recipient state and header equals the source; per-seat unread sets identical; none lost or duplicated.
2. Idle-check bound: unread/overview/changes return within the same bound for 10, 10,000 and 1,000,000 stored messages and read no body (store counter asserts zero body reads).
3. One writer: a second writer is refused; a crash mid-migration leaves the source intact and the target resumable.
4. Idempotence: same send/reply retried returns the prior result; changed payload conflicts; an unknown outcome after a restore is typed and never resent.
5. Old ids: get, reply-parent lookup and thread work for ids from before the migration.
6. Restore: restore a backup to a second location; revoked assignments stay revoked; cursors from before the restore are refused.

## 6. Order (Root's)
Agreed schema/operation/cursor/auth contract -> bounded queries and fixtures -> migration and restore-epoch rehearsal -> exact-id legacy read-through compatibility -> client cutover acceptance (SOW-B) -> separately authorized install and production boundary. Nothing touches the live store before the rehearsal passes.

## 7. Review, receiving owner, limits
Receiving owner: zeo-rt. Co-design: Ledger (existing store maintainer). Independent review: council at D1, D3, D6. Not claimed: no schema, tool or install exists; numbers are of 2026-10-19 under load; linearity of scan cost is two data points.
