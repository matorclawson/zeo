---
sow: zeoerp
n: 3
rev: 10
supersedes: 9
schema_rev: 17
project: zeoerp
status: PROGRESS
lifecycle: DECISION-RECORD
created: "2026-11-15"
updated: "2026-11-15"
genre: sow
done_when: Commerce and seven MCP tools pass gates and normal merge; Status shipped poll dispatches one notice through the admitted Broker channel; usable live workflow is independently accepted.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: matorclawson/zeoerp
requested_by: Architect msg-architect-arch-zeoerp-status-notice-today-20261115
---

# Status-to-notice execution checkpoint

sow: zeoerp-SOW-03 rev10
Seat zeoerp/gen1, existing Codex actor. Evidence cutoff November15 2026 13:01UTC.

Architect's November15 instruction authorizes the Status-to-notice increment now, one PR before18UTC, while PostgreSQL adoption stays after Monday. Previous rev6-9 are integrated through org PR2401 merge4398d4b5119874b6d3f16b47e335a7cccb242948; all four merged file hashes were independently verified. Broker compatibility source PR5 is integrated asa0ced5aaff2738f8d69d12239de829894ae68abf, zero source delta from its approved head.

## Action and observed result

PR https://github.com/rodriveracom/zeoerp/pull/6 is OPEN, non-draft at147e22215987ceeacc819bfb2735b4a8372c1ab9, tree545581da623539194a5101ecf8886b8ad5e93d15. Isolated registered worktree zeoerp-SOW-03-notices, branch zeoerp-maintainer/status-notices-v1. Four files implement ShippingNoticePoller, BrokerWhatsAppNotices, pinned request-schema fixture, tests and composition documentation.

A bounded poll reads the pinned Orders window, requires authenticated admin authorization and matches ERP-owned fields/digest to the confirmed journal order. It atomically records fulfillment and a company/order shipping claim, then sends through twilio.whatsapp_send_template outside the database transaction. Recipient comes only from authenticated journal CustomerIdentity, never editable sheet fields. Repeated polls, restart, concurrent journal claims and status toggles do not create another dispatch. A crash or uncertain/failed send stays held without retry. This is at-most-once dispatch, not guaranteed exactly-once delivery; a crash after claim can lose a notice. Templates are explicit approved configuration and used in all windows.

Literal make verify:66PASS at exact head, clean worktree; approved B lockbc8b485512ac65812b245056716fb9b688e242ae8c2b5a60353fe0af5ac3bebe unchanged. Actual Core SDK types are exercised through a synthetic transport against Brokerc4d9410e template schema. Cases cover shipped-row once across restart, concurrent pollers, crash/UNKNOWN/safe failure holds, tampered/duplicate/reordered rows, wrong company/admin and unsupported channel. Local gate receipt /Volumes/ZeoWorkCS/zeo-evidence/zeoerp/status-notices-20261115/EXACT-HEAD-GATE.json, logSHA25665b63888984a6fdba64517b05c8d385bc562a7ea1901b05b77f6ecab433a1936. No live provider, model, Sheet send, install or service start occurred.

## Independent review and consumer gap

Current-head review requested from Council and zeoreviewer via msg-zeoerp-erp03-status-notice-pr6-review-20261115. No approval/sign/merge is inferred. Architect receives the same exact-head packet.

Connect owning reply ans_d0afb9c39013d784 confirms the pinned Twilio operation schema, kernel key semantics and no overlapping implementation. Operator-approved sandbox ContentSid, enrolled connection, sender, join, device/operation allowlists and caps are NOT_HELD. Rasa ans_b1c258818286bd47 reports its historical adapter preserves whatsapp:+E164, but the current authenticated WhatsApp-to-CoreRequest bridge is not implemented. Producer contract channelwhatsapp/user_id authenticated whatsapp:+E164 is explicit, not evidence of deployed caller behavior. Opaque tracker IDs must never become recipients. Receiving contribution request msg-zeoerp-erp03-status-notice-pr6-recipient-receiving-20261115 sent to Rasa/Connect, offering ERP tests or a covered narrow contribution and checking active ownership. Consumer acceptance still needs the owning bridge, actual grants and separately authorized live Sheet/Broker path. No production schedule is installed; the poll method composes with the owning application's bounded poll loop.

## Migration planning remains separate

The November18 plan retains receipt-first PostgreSQL17/Alembic, separate later commerce PG17 port, Pydantic boundaries and no pre-Monday switch. Architect22:49 seeded-fixture rule is adopted locally: deterministic fixtures cover every table/role; fresh PG17 up/down/up; actual-role RLS/owner/denial checks; schema/readback snapshots; 10x fixture timings and explicit performance budgets. No migration tests have run for this plan.

Runtime final November15 DATA msg-zeo-rt-rt-erp-ops-contract-notheld-final-receiving-20261115 relays Ops: ERP pipeline/job/target/backup/migrator/copy interface remain NOT_HELD. Unrun Connect backup designs and scratch PG rigs are not admitted ERP services. November17 noon Singapore release1 plan remains owed independently.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Status shipping notice | Implemented, full gate passed, PR open | PR6 exact147e2221;66PASS | Both readers, Architect sign, normal merge | ERP/readers/Architect |
| Live notice workflow | Not accepted | Owning Connect/Rasa DATA | Authenticated bridge, approved template/grants, bounded consumer trial | Rasa/Connect/operator, ERP contribution offered |
| Migration standard plan | Plan drafted; seeded fixture addendum adopted | Previous rev9, local plan | Review after Monday; exact contracts/pins then implementation | ERP/Connect/Architect |

Next acceptance checkpoint: address exact-head review findings, then verify normal merge; separately prove actual consumer workflow when owners admit it. Continuation is supported own-mail Messenger delivery for reviews and receiving disposition. No background sender, native trial or new scheduled wake is claimed.
