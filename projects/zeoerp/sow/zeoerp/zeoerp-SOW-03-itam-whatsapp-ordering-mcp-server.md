---
sow: zeoerp
n: 3
schema_rev: 17
project: zeoerp
status: PROGRESS
lifecycle: DECISION-RECORD
created: "2026-11-14"
updated: "2026-11-14"
genre: sow
done_when: Exact-head make verify and independent review pass; normal merge; consenting operator phone orders through Mantle and custody Broker to one sheet row and reservation, confirmed prompt-first-yes, admin setting Status to Shipped and the customer phone receiving the shipped notification, separate cancellation/release coverage, customer/admin notifications, replay and restart evidence accepted by rasa-bench.
restaufwand: 1
sow_repo: matorclawson/org-zeroemployeeorg
work_repo: matorclawson/zeoerp
requested_by: Architect ans_b3ffac1ab394c29d and operator ITAM direction November 14, 2026
---

# ERP03: ITAM WhatsApp ordering MCP server

**Created:** November 14, 2026 · **Last-updated:** November 14, 2026 · **Status:** PROGRESS

sow: zeoerp-SOW-03

## Authority and allocation

The operator direction DIRECTION-operator-itam-zeoerp-whatsapp-mantle-sheets-2026-11-14 and Architect ans_b3ffac1ab394c29d assign this NEW ERP03 scope. ans_311f8069cb5a8d4f explicitly permits local domain, ports, and fakes while filing is repaired; PR submission waits for this actual SOW record and normal readers. The supported `zeo sow new ... --n 3 --sows-root <own records worktree>` returned n3, schema_rev17, no collision, YAML/required fields/canonical Rev17/lint checks passing. The earlier root-discovery refusal was not bypassed; the tool owner supplied this supported root-bound ordinal route.

ERP02 remains a preserved, paused finance/receipt assignment, not renamed or folded into ERP03. Its actual received rev3 body is preserved byte-for-byte at org-zeroemployeeorg merge f93de0f72d6e2c5d151e053b3c9dfeeaf3c89086, zeo-evidence/zeoerp/rescued-20261106/mandate-design/SOW-zeoerp-SOW-02-rev3-received-20261027.md, SHA25645eb3b753939f11641409e502dcea87f7e58d4f100b81e77c15ff81f11a1a426. The canonical chain currently has two historical n1 files and no n2 path; that historical filing gap is disclosed, not filled with an invented allocation. ERP03 was explicitly assigned and allocated with the supported ordinal option.

## Problem and usable outcome

For the operator-only ITAM demo/video, an operator customer phone orders through Twilio Sandbox and Rasa Mantle; ERP supplies reusable Python MCP/domain logic, and Google Sheets is the admin backend. Students watch only. No student phones, shared keys, card data, payments, real customer records, or provider credentials in ERP.

## Scope

Implement catalog and stock, customers bound to Broker-verified WhatsApp records, draft/confirmed/fulfilled/cancelled orders, explicit confirmation before reservation, nine closed MCP tools, Sheets and notifier ports, durable standard-library operation/reservation/outbox journal, status poller, in-memory fakes, and exact-head make verify. Reuse approved zeocore MCP adapter with official mcp2.3.0 and published zeocore/zeo-integrations; no Rasa import/provider SDK in ERP. Full45package hash lock and registry ages were recorded before setup; no .env reads or mcpCLIextra.

Three tabs: Products, Orders, Customers. StockTotal-Reserved-Fulfilled; one writer and paused admin stock edits during checkout. ERP owns prompt send/time; confirmation is the customer's FIRST inbound after that prompt and an exact yes/confirm, verified from Broker records. One SID permits one mutation; exact replay returns original operation, conflicts refuse. Pending/unknown provider outcomes are held/reconciled, never blindly resent under a new key. Orders Status is last; admin may mark Shipped or Cancelled, ERP locates rows by fresh OrderId and verifies readback. Sheet phones are masked only. Poll12seconds/cache10seconds; no false Sheets transaction/CAS claim.

Only Broker operations are used for provider effects. Architect ans_60e429a75ae4b356 chooses inbound polling through Rasa's custody-authenticated InputChannel, closed text/template sends, one granted sheet/sandbox number/count caps, and bounded approval-free classes; all other effects retain browser approval. Local MCP endpoint binds127.0.0.1 with exact Host/Origin allowlists and reviewed paired-worker reachability; knowing a fresh SID on the local host is a disclosed residual, not universal authentication.

## Interfaces and acceptance

Tools: list_products, check_stock, create_draft_order, confirm_order, order_status, cancel_order, my_orders, request_human_handoff, operation_status. Exact versioned input/output/error/context/schema examples are private review artifacts MCP-TOOLS-AND-CONTEXT-v3.json and MCP-WIRE-ROUNDTRIP-CASES-v3.json. Reader corrections and SDK/transport execution remain distinct.

Gate cases: no draft reservation; explicit current-version first yes; two confirmations cannot oversell; repeat SID one order/reservation; different payload/SID conflict; same-customer scoped reads/cancels/lookups; stale quote/expiry refusal; negative capacity exception; row tamper/status/fulfillment/cancellation; prompt queued/unknown never authorizes confirmation; repeated poll/restart one local event; provider ambiguity held without resend; stable original-operation lookup; no raw phone/secret/.env output; no Rasa import. Whole schema/SDK/MCP/Broker-adapter tests and independent readers precede final normal merge.

Rasa-bench separately accepts a real consenting operator phone through the pinned sandbox/Mantle/Broker/ERP/Sheet stack: order/draft, explicit confirmation, one row/reservation, admin alert, the admin setting Status to Shipped, and the customer phone receiving the corresponding shipped message. Cancellation with reservation release and its customer update is a separate additional case and cannot substitute for shipping. Acceptance also requires replay, restart/reconciliation, and human handoff. Implemented, tested, reviewed, merged, installed, and real consumer acceptance are separate stages.

## Owners and exclusions

ERP owns its source only. Integrations owns Sheets injection/Twilio provider helpers; Connect owns credential custody/operation grants and message lookups; Rasa owns orchestration/thin adapter; Runtime owns source-gate venue and production host/process/storage admission; bench owns independent real run; ZBS owns the deck/run sheet/video. Normal Council/zeoreviewer, Architect signature, and zeomerger apply.

No banking, payments, finance-product completion, provider credential handling, independent tunnels, spending, unapproved service/actor start, cleanup deletion/move, or source changes in other owners' areas. Full phones stay only in admitted private journal/Broker; presenters see masked views.

## Current worktree and stage

Registered source: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoerp/worktrees/zeoerp/zeoerp-SOW-03, branch zeoerp-maintainer/itam-ordering-v1, Mac mini, expires November17. Finance73/native actor path untouched. Local domain/ports/outbox/fake tests are authored and AST-checked only. No test/gate/setup/PR/install/realphone acceptance is claimed yet. Actual host, process isolation, active custody grants, license/model route, SDK transport, and complete schema qualification remain unresolved receiving requirements.

## Done when and deadlines

The runnable stopping predicate is the frontmatter done_when plus all gate and real-run cases above. Design by November14 at10AM UTC; built/merged November15 atnoon UTC; realrun4PM; rehearsal6PM. Class MondayNovember16 at1PM UTC per ZBS/operator receiving. No deadline substitutes for an acceptance receipt.
