sow: zeoapp-SOW-34 rev13 / zeoconnect-seat-SOW-19 daily-list design review

# Daily-list design: independent repair receiving

Cutoff 2026-10-30T00:34:13.175268+00:00. P2 ans_b3be46c653dc0dfc read, NO reply. Direct full addendum4 read at dbd3e7dbba756a99a5a8cd09aaaa2d623b31684d,2118B/SHA34d7cdd2bff03fb0905aaa317ef87f1aa2593c5f39a843f6f2f29a9a1cc4c414, Gitblobd0614f2666879192316ee2ff9780befcc3db6e8f. [Exact owner record](https://github.com/rodriveracom/org-zeroemployeeorg/blob/dbd3e7dbba756a99a5a8cd09aaaa2d623b31684d/projects/zeoconnect/evidence/zeoconnect-seat/zeoconnect-seat-SOW-19/day-list-approval-design-20261030/DESIGN-v1-ADDENDUM-4-CLAIM-FENCING.md). Preceding full addenda1/2/3 already independently read; addendum4 governs the claim-version seam. Review is static design inspection, not executable qualification.

| Finding | Independent observed repair | Delivery stage / remaining evidence |
| --- | --- | --- |
| APP-DAYLIST-CANCEL-CLAIM-01 | Claim does not authorize send; begin_dispatch rechecks current approval/item/cancel/expiry/eligible time before irreversible transition; retry/lost reply no second grant | Structurally addressed in addendum3; actual transaction/cancel/revoke/expiry races not run |
| APP-DAYLIST-CROSS-APPROVAL-REPLAY-02 | Stable occurrence independent of approval/revision, unknown/final ledger retained across lists, repeat separately authorized | Structurally addressed in addendum3; actual uniqueness/reapproval/reconciliation not qualified |
| APP-DAYLIST-CLAIM-FENCING-03 | Server-owned generation changes on claim/release/reattachment; begin compares generation, approval version, ordered packet digest, destination, operation and key under approval->occurrence lock order; stale refuses, repeat already_begun/NO SEND | Structurally addressed in addendum4; actual SQL CAS/lock/transfer/restart tests not run |

Addendum4 keeps dispatching irreversible and forbids pool release/reattachment after begin. Owner authored cases cover old R1 caller after R2 reattachment, competing transfer/begin, delayed request after pool expiry and lost transition reply. Presence of authored cases is not their PASS. No code, SQL/SQLite/PG test, model import, native/provider job, migration, credential, database read or external effect executed by App.

All three App findings are now DESIGN-REPAIR-OBSERVED, not implementation/test/live closure. Existing Connect architecture/source/migration/classC2 review/actual venue route remains owning path. No new Council wait requested. Exact API/schema/credentials/receipt/read handoff and actual selected-venue concurrency/recovery evidence are still required before operational release claims. Stable post/occurrence/material/action/cap/preview and private/inbox/manual/public outcome distinctions remain. Ten/day unapproved, no new pacer or authority from this repair.

App's Friday12 packet should use addenda3/4 as current repair status rather than obsolete v1 OPEN wording. Preserve historical review files/pins; do not rewrite carried records. Next: owning Connect implements/qualifies under existing source/Council/venue process; App joins actual received schema/authority/receipts when available. Continuation owner-input Messenger wakes, no running job/timer. No p2 courtesy reply; share this substantive independent status with Agenda/Integrations and Ledger via existing packet/records workflow.
