---
created: "2026-10-19"
done_when: Focused race and BOTH full exact-head verify-publish/verify exit0; independent Council and receiving owner accept all synthetic boundedness, migration/idempotence/auth/cursor/restore refusal tests; separately authorized consumer copy rehearsal proves exact IDs and state preserved
genre: sow
lifecycle: DESIGN-MEMO
"n": 736
project: zero-employee
requested_by: operator directive 2026-10-19 Architect msg-architect-msg-architect-storev2-issue-1521; Root msg-zeo-rt-rt715-storev2-revised-split-907282-20261019
restaufwand: 4
schema_rev: 17
sow: zeo-rt
sow_repo: matorclawson/org-zeroemployeeorg
status: DESIGN
updated: "2026-10-19"
work_repo: rodriveracom/zeoruntime
your_next: Freeze actual schema/operation/cursor/auth and nonrollback restore contracts with linked owner; implement first bounded synthetic source slice in exclusive reviewed branch; no live store access or install
---

# zeo-rt-SOW-736 — Actual linked StoreV2 assignment

sow: zeo-rt-SOW-736

Actual installed single-store allocator reserved 736 with reserved:true on2026-10-19, after issuer inventory through 735. Delegated issuer zeo-rt-ledger under715; direct Architect split instruction and Root corrected receiving907282aafc2960ab752e857517f47dfa6bdaa9c3. Linked assignment zeomessenger-SOW-31; SAME715 revision11 preserves full55764B revision10 before appending the explicit claim movement. No identity guessed, self-selection, installed ACTIVE assignment or source completion is asserted.

The complete corrected receiving draft below is preserved verbatim as the accepted scope input; its DRAFT/unassigned labels are historical provenance superseded only by this actual identity and link. All technical requirements, owner boundaries, meaningful tests and independent review remain binding. Actual source/base/venue contract is to be frozen, not fabricated from the draft. Every implementation commit and PR description must contain standalone sow: zeo-rt-SOW-736. Work_repo is exactly rodriveracom/zeoruntime; cross-repository contributions use the corresponding covered linked SOW and named receiving maintainer, never a second writer.

D1-D6 are existing715 obligations, including D2 bounded queries and D4 compatibility. At the joint filing of736+31+715rev11,736 becomes their sole executing source chain, Root remains sole Runtime mailbox writer,715 retains history/design/receiving and every other unfinished protected claim. MOVE is neither done nor wholesale supersession. Ledger951e/currentchain is frozen and separately unqualified; no guessed migration ordinal or duplicate database.

No code, schema migration, live store read/write, deployment, new key/account/App, native gate or usable consumer acceptance is claimed at issuance. Doctor/lint only validate the documentary filing. Normal independent Council, receiving owner, trusted publication and separately authorized install/consumer acceptance remain.

## Complete exact corrected receiving draft

# DRAFT SOW-A (linked to SOW-B): Messenger store v2 in the Runtime relay store (SQLite single mailbox authority)

**sow:** DRAFT; the id is the sole issuer's to assign (none reserved or invented here). Authority: the operator's ruling at 2026-10-19 15:05Z as relayed by the Architect (ans_aba4a5c97323dd18; issue instruction msg-architect-storev2-issue-1521); ZEOMESSENGER-SOW-26; zeo-rt-SOW-715 rev9 (same-store mailbox source, Root-only) which this does NOT supersede. Author of the original split: zeomessenger; v2 co-design/claim-table receiving amendments: zeo-rt. **Owner: zeo-rt (Root, Runtime architectural receiver). work_repo: rodriveracom/zeoruntime.** Linked draft: SOW-B (work_repo rodriveracom/zeomessenger, owner zeomessenger). Original unsplit draft: records 59c805b1b1bdec4983147019a38e0215108a9911, file DRAFT-store-v2-sqlite-sow-20261019.md, 7,831 bytes, sha256 59a75ad209672589abffcb9dbfe0c4af304ed29bf03bf4243daaa56639042593 (immutable; kept beside this draft).

## 1. Why
The relay store is a directory of text files: 47,359 message files (42,039 posts, 47,349 message locks). `relay message-inbox` (Store.Inbox, baseline 482: ListMessages(false), read and validate all files, then filter) has no limit, since, cursor, per-seat count or index (zeo-rt's run, evidence fe607bde9). One scan: 10.9 s real, 2.2 s user + 7.8 s system CPU, 527 MB for a seat with 173 unread (2026-10-19, load 40). 21 watchers produced 530 to 900 percent CPU. Client rationing (PR 54) cannot remove the cost.

## 2. Scope (Runtime store, this repo only)
D1 single-authority SQLite mailbox schema, one writer, atomic operations, change feed with a monotonic sequence, restore epoch. D2 bounded, indexed per-seat queries (unread, overview page, pending) that read no body, 50 per page, 256 KiB ceiling. D3 migration API: read-only source, dry run, resumable, ids preserved, counts and per-seat digests verified. D4 explicit old-id read-through (get, reply parent lookup, thread) during and after migration. D5 transaction lock and idempotency authority replacing the 47k lock files (same key and bytes returns the prior result; different bytes conflict). D6 backup and restore API with the restore epoch bump and nonrollback fence.
Out of scope: any Messenger client or script (SOW-B), identity and binding (C23, Seats/ZEOconnect), the Ledger commitments store and survey migration 951e (frozen, Ledger-owned), the receipts chain (ZEO-LEDGER), `messagelog/` ownership, the nodes file, DNS, tailnet policy, any key, account or App.

## 3. Actual715 claim mapping and linked assignment (Root receiving amendment)

All rows retain zeo-rt as sole Runtime mailbox implementation owner. Until
actual linked issuance plus explicit715 cross-reference is filed, 715 remains
the source claim. After that administrative assignment, A is the ONE executing
source chain for these D1-D6 claims, tracking prior715 obligations by reference,
not another parallel implementation or a declaration715 is complete. Issuer
must use the actual assigned id, preserve every prior715 body/obligation and
file the link; this draft does not invent or itself move an identifier.

| Deliverable | Existing actual715 source coverage | Disposition in linked A / preserved owner |
| --- | --- | --- |
| D1 schema/domain representation | Rev9 same authoritative SQLite mailbox-domain TABLES in same hash-checked schema_migrations chain; schema/index/transactions; no second DB/file | Existing claim, NOT new. A executes the same claim after linked issuance; Root sole implementation, Ledger store/crash/backup reviewer and chain maintainer |
| D1/D5 operation/state/event/summary atomicity | Rev8 atomic mutation+operation result+summary/action+sequence; rev9 post/recipient+stable request digest/conflict+event+count all ONE SQLite transaction | Existing claim; no second writer or eventual repair/read-triggered rebuild. Preserve immutable raw bytes/ids and generation fences |
| D2 unread/overview/pending/sync | Rev8 explicitly covers bounded body-free summaries, overview, exact get, bounded thread, sync/pending; maintained indexes/counts; distinct page vs sync cursors. Rev9 keeps it and50rows/256KiB proposal | Existing claim, NOT a new obligation as draftA says. A refines actual query/response/instrumentation acceptance, one Root query writer |
| D3 offline migration/import/export | Rev9 explicit reviewed offline migration/import only; immutable JSON fixtures, bounded exporter/importer, counts and per-seat canonical tuple digests, interruption/restore/replay tests | Existing claim. A keeps read-only source, dryrun/resume, immutable rollback bytes/hash, no uncertainty replay; no live writer fence from source work |
| D4 old-ID get/thread/reply-parent compatibility | Rev8 exact retrieval/bounded thread and capability transition; rev9 exact post/recipient/answer ids, reply/conversation links, raw body bytes, lossless import/reconnect | Existing compatibility claim refined by explicit old-ID acceptance, NOT a second new reader. No silent fallback to unbounded old listing or old writer |
| D6 migration backup/restore source | Rev9 migration-specific retained backup bytes/hash, rollback archive through acceptance and failure/restore/readback tests; rev8 C23 epoch/cursor/generation prerequisites | Existing mailbox-specific claim. Co-design shared-store backup/restore with Ledger; do not replace generic store/commitments recovery authority or invent nonrollback proof |

## Claims retained outside the new A implementation

- 715 protected binding adapter remains Seats-only under rev8; Root co-designs
  typed integration and commit fencing, never a second registry/verifier. The
  backend MUST consume adopted verified scope/current generation/epoch and
  fail closed if unavailable. Excluding identity implementation does not waive
  auth, audience, replacement/revocation and restore prerequisites.
- 715 original provisioning/wake/sole issuer/C21/C22/integration coordination
  and rev10 exact-ref publication contribution remain unfinished under their
  existing owners. None becomes done, canceled or silently widened.
- Ledger04 source951ec9e3/current v18 controls and commitments/survey migration
  remain Ledger-owned/frozen and separately unqualified. Existing v1/v2/v3 SQL
  and hashes are preserved exactly; mailbox migration ordinal is selected
  only after Ledger exclusive checkpoint and exact integrated source/chain.
  Do not assume product store-v2 means migration2/4, or create another file.
- Messenger owns client protocol, durable event+cursor commit and one-host
  sync, semantics/replay/transition and consumer acceptance. B contains only
  rodriveracom/zeomessenger source. Routine cross-repo interface work within
  the two covered assignments is coordinated, not a compulsory third SOW or
  fresh Architect permission; real scope/new-key/account/App changes still
  need their actual decision/coverage. Any Runtime contribution receives
  exact Runtime-path coverage, sole-writer assignment and independent review.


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

## 8. Root receiving constraints retained from715

1. Preserve rev8 cursor binding to verified seat_id/assignment_generation,
   epoch, query/filter/scope and actual committed position. Page and sync
   cursor semantics are distinct, server-issued/integrity/expiry mechanism
   must be frozen; no caller base64 struct or new signing key is implied.
   Sync/read cannot acknowledge or write state. Include ack/edit/action
   events and atomic durable consumer event+cursor commit in B acceptance.
2. Preserve rev9 equivalence checks: per-seat post/entry/answer counts AND
   SHA256 over canonically sorted unambiguous tuples
   (message_id,log_state,log_ack_generation,created_at), raw body bytes/reply
   links unchanged. Counts alone cannot establish migration equivalence.
   Do not read arbitrary caller paths as authoritative legacy input.
3. Initial index/byte/latency work uses synthetic10/10k/1M fixtures, instrumented
   zero body reads and bounded indexed work; do not perform raw live/private
   corpus reads to prepare tests. Any actual-store rehearsal needs a scoped
   immutable owner-provided supported export/copy and custody. Production
   access/cutover remains separate. Define and measure a real common budget;
   do not infer O(1) latency from two old measurements or choose retention
   (90d operations / proposed30d feed / cold tables) without frozen contract.
4. Explicit migration only; no OpenStore/read/survey/observer/commitment auto
   create/migrate/rebuild. Missing/incomplete coverage/auth/cursor failures
   return typed unavailable/refused, not empty success. Crash/restore tests
   cover all-or-none transaction failures, duplicate/conflict/ambiguous
   outcomes, corrupted/future migration chains and no uncertain replay.
5. Root/Ledger must freeze an actual nonrollback restore-epoch/registry
   mechanism; an epoch table inside a restored backup alone cannot prove
   revocations stay revoked. Unavailable current authority refuses. No key,
   epoch store or positive production verifier is invented by the drafts.
6. Use ordinary coordinated cross-repository contributions under each correct
   linked SOW and independent receiving. Only actual uncovered scope/authority
   changes require a new assignment/decision; crossing repos alone does not.
   Keep actual work_repo/owner boundaries.
7. Retain source versus consumer qualification: focused race plus BOTH full
   verify-publish/verify at exact source/base in admitted effective venue,
   retained original terminal/failure evidence, independent Council, trusted
   publication and later separately approved install/reconnect acceptance.
   New source commits/PR descriptions use the actual assigned SOW line.


Documentary assignment can proceed under Architect split instruction; it is not schema/auth/cursor/migration adoption or live activation. Root completes the independent review and source sequence at a safe checkpoint; no duplicate active source writer. Full original7831B and both Messenger-authored v1 drafts remain immutable provenance.
