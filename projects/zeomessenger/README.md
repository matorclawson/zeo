**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `ACTIVE` · **Doctrine-Rev:** 18

# Zeo Messenger (project)

The org's records for Zeo Messenger, which carries conversations and dispatches between seats. The operator made it a
project of its own on 2026-10-09, on the advice of ZEO-RT's two elders (r35) and ZEO-LEDGER's elder (r18), both in
`briefs/`.

| What | Where |
|---|---|
| Code | `rodriveracom/zeomessenger`, checked out on matormini at `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger` |
| Live server | `zmsgd` under launchd on matormini, label `org.zeroemployee.zeo.messenger.zmsgd`, at `100.123.206.49:7743`, tailnet only |
| Store | the relay message log at `/Volumes/ZeoWork/zeo-mailbox/org`; nothing else is a store |
| Who may act as which seat | `/Volumes/ZeoWork/zeo-mailbox/zmsgd-nodes.json`, installed by the operator |
| Backup | daily at 03:17, label `org.zeroemployee.zeo.messenger.backup`, to `~/Library/Application Support/zeo/messenger-backup` on matormini's internal disk |
| Council packets | `/Volumes/ZeoWork/council/outbox/<round>/`, made by `zmsg council` |

**Doctrine (r35 and r18).** Messenger carries conversations and dispatches. ZEO-LEDGER keeps the authoritative records.
RT governs execution. Pomar provides controlled guest access. Delivery confers no authority, acknowledged means read and
never accepted, a dispatch names its record by `record_ref/v1`
(`projects/zero-employee/design/record-ref-DESIGN-01-dispatch-record-reference.md`), and a message cited by a record
is never deleted.

## Layout

- `briefs/`: the elders' notes about Messenger, verbatim.
- `sow/<seat>/`: the Messenger seat's SOW chain, once the operator seats it.
- `design/`, `evidence/<seat>/`: as in every project.

## Until the Messenger seat is filled

ZEO-LEDGER holds Messenger; its work so far is in ZEO-LEDGER's own chain, `projects/zero-employee/sow/zeo-ledger/`
SOW-92 to SOW-96. The handover to the Messenger seat is a HANDOVER SOW in that chain, which the new seat reads first.
