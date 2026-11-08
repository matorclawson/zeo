---
sow: zeo-rt-ledger
n: 1
rev: c
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: DESIGN-MEMO
created: "2026-10-17"
updated: "2026-10-17"
requested_by: "operator directive 2026-10-16 via Architect charter CHARTER-zeo-rt-ledger-v1.md"
incarnation: d0cb4730
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeo-rt-ledger/records-repo
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/ZeoWork/zeo-rt-ledger/zero-employee
branch: records/zeo-rt-ledger
last_host: Mac-mini.local
last_head_sow_repo: e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa
last_head_work_repo: 28eae4b410a10beccf528291b149bd7040f0ef83
restaufwand: "4 charter stages: council design re-review, store/commands, generated PR/commit attribution, event reports/projection"
ledger:
  - claim: "Assigned ZEO-RT-LEDGER-SOW-1 design v3 proposed against all council v2 findings"
    state: HELD
    check: "Design only; council re-review pending; no implementation behavior or gate pass claimed"
done_when: "Owner/council-approved implementation; isolated make verify and make verify-publish exact-head receipts; Architect signature and merging-app acceptance"
next_three_acts:
  - "Read zeo-rt-ledger inbox and apply council v3 amendments as a new revision"
  - "Resolve protected custody and authenticated principal/transition contracts with Runtime and sessions"
  - "After design agreement and source queue clearance, implement assigned ledger foundation through the admitted worker/publisher route"
---

# ZEO-RT-LEDGER-SOW-1 — council design revision c

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD on
council/owner design decisions and source sequencing. The charter-assigned SOW
remains ACTIVE; this file is a report under that assignment, not a new task or
self-chosen identity. Seat is zeo-rt-ledger, not the Architect. Execution: AGENT.

## Review artifacts and authority

Definition/authority: [charter v1](../../evidence/zeo-rt-ledger/ZEO-RT-LEDGER-SOW-1/charter-v1.md),
SHA256 `bb20602c14ff5c96e6f4bf47490fc17eef53f15bc9267e5cfb2226f1b14fddcd`.
Primary accepted identity record, read in full:
`rodriveracom/org-zeroemployeeorg@a6f046a48730903367cded0eb9b9ed2d3e538af2:projects/zero-employee/design/SOW-IDENTITY-v1-2026-10-16.md`,
SHA256 `d70a6c4275854fd7e7d8b570eedaa69308494685d9cacda4d97a34a786d23230`.
Rev-f lint remains pinned at `org-zeroemployeeorg@ea6e11634ea65ee88dcdc6b64ebad9b8bbf7658d`.

Review the exact composition of:

- [Frozen design v2](../../evidence/zeo-rt-ledger/ZEO-RT-LEDGER-SOW-1/design-v2-review.md),
  SHA256 `b755307fac59d959303e9615e7a15b359e028685f62b31bc96e4b25b82569e38`.
- [Normative v3 amendments](../../evidence/zeo-rt-ledger/ZEO-RT-LEDGER-SOW-1/design-v3-amendments.md),
  SHA256 `1c96c19c64aedd98b526e843e3b9d534774d2b836980841e986bc72e9d69c0df`.

Where they conflict, v3 replaces v2. This composition is explicit; no v2
artifact was overwritten and no hidden policy fallback is introduced.
Council [v2 verdict](../../evidence/zeo-rt-ledger/ZEO-RT-LEDGER-SOW-1/council-v2-verdict.md)
`zc-rtledger-sow1-v2-design-v1` binds v2 and requires 3 P1, 7 P2, 6 P3 fixes.
Verdict SHA256 `4e9d3a6eaa9570b7e24ee7d6c384ceda9f6770142ebf832853bf733ff3c1a4a6`.
V3 proposes every fix and records its required future qualification. Council
has not closed the findings and no implementation has started.

## Material changes

Shared UID501 can only append an untrusted completion_requested report. It
cannot authorize done/assign/switch, close admission, choose next work or take
a process offline. The transition requires an independently authenticated
Architect/dispatcher act. No projection publisher/rule activates until proven
protected custody; the sow_ extension is created only after cutover, never
silently importing prototype assignments. Filed-status transitions append
events with bounded freshness and a closed working-state enum.

V3 adds the ledger chain/projection checkpoint, required remaining and
authenticated switch, ninety-day occurrence windows, exact lane-seat keys,
full journal over protected service-UID Unix sockets, explicit durable SQLite
pragmas/IMMEDIATE transactions, retained verified backup/restore and separate
custodian migration. It adopts all P3 line/file/heartbeat/signature/proposal/
revision fixes. Historical commits keep their original occurrence; an observer
binding wins over author-date fallback. Current PR body still names current
active SOW. No-next closes work admission only through an authenticated act;
actual OFFLINE still needs owned native exit/readback, not a database flag.

## Recovery, evidence and limits

After the drive outage, inbox identity remained zeo-rt-ledger generation1.
Original v2 design/source copy and packet hashes matched saved values. Fetch
upstream succeeded at unchanged `28eae4b410a10beccf528291b149bd7040f0ef83`.
No failed source mutation needed replay. All seven pending messages were read.
Records identity filing and D2-v28 lane admission were received from zeo-ledger;
the exact installed first-push gate invocation was requested rather than omitted.

Only own records and the existing uncommitted docs-only source candidates are
present. Source document remains the frozen v2 candidate until the reviewed
composition is consolidated after agreement. No behavioral test, candidate
build, live-store read/write, service/session/root-path/permission operation,
credential read, source commit, source PR or runtime installation occurred.
Record-schema/D2 checks are recorded in publication evidence when actually run;
their existence is not implementation qualification.

## Resume and decisions

Read inbox first. Council re-reviews the exact v3 delta. Runtime/Architect must
admit dedicated custody/dispatcher principal and canonical-store cutover after
SOW692; sessions co-designs authenticated completion-to-exit/confirmation;
council supplies full-journal socket/checkpoint/policy co-change; zeo-ledger
supplies merger feed. No seat holds credentials or writes its active SOW.
Source order remains peer264, P0receiver692, ledger foundation, dependent
session writes. Source PR waits for Runtime's queue clearance and the admitted
worker/publisher contract. No own task choice or SOW completion is asserted.

All decisions/ruling requests in this revision are filed in this SOW chain:
yes, through the exact v3 evidence composition above. Revisions get new files;
the assigned SOW identity remains ZEO-RT-LEDGER-SOW-1.
