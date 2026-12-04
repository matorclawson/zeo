---
sow: zeoerp
n: 3
rev: 3
supersedes: 2
schema_rev: 17
project: zeoerp
status: PROGRESS
lifecycle: DECISION-RECORD
created: "2026-11-14"
updated: "2026-11-14"
genre: sow
done_when: Steps 1 through 3 pass their approved full gates, both readers, and normal merge in order; channel-neutral products, stock, customers and orders, a Sheets backend and in-memory fake, and the seven-tool MCP server are usable by Rasa without a channel import; step 4 separately proves admin Status changes emit notices through a channel port.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: matorclawson/zeoerp
requested_by: Operator core-first direction and Architect msg-architect-arch-zeoerp-core-first-20261114-1340
---

# ERP03 revision 3: channel-neutral ERP core first

Authority: Architect priority-zero msg-architect-arch-zeoerp-core-first-20261114-1340, delivered November 14, 2026, at 2:42 PM UTC, quoting the operator. Stop recovery hardening. ERP logic and Google Sheets are the core; Rasa orchestrates, and WhatsApp or Telegram is a replaceable front end. The Architect's capacity statements were explicitly withdrawn by msg-architect-arch-zeoerp-capacity-withdrawn-20261114-1345; they supply no scope or staffing inference.

sow: zeoerp-SOW-03 rev3

## Finite sequence and acceptance

1. Domain: products, catalog and stock checks; customers keyed by company, channel and user ID; draft to confirmed to fulfilled or canceled orders. Draft reserves nothing, explicit approval of the exact draft reserves, cancellation releases, fulfillment consumes stock. Reuse valid existing transactions. Test Telegram and WhatsApp identity separation, stock contention, replay/restart, scope, currency, quote/version and transition behavior. No channel, Rasa, MCP or provider import.
2. After step 1 merges, implement the Sheets backend using existing zeointegrations google/sheets through a port and in-memory fake. Products/Inventory are admin-maintained; ERP is the sole Orders row writer while the admin edits Status only; Customers stores business identity without exposing provider credentials. Test actual adapter calls with synthetic service injection, mapping, row ownership, and restart/error behavior. Authentication and custody remain with their owners.
3. After step 2 merges, implement the MCP server exposing exactly list_products, check_stock, create_draft_order, confirm_order, order_status, cancel_order and my_orders. No Rasa or channel imports. Test SDK/schema/tool calls against the real in-memory ERP composition; supply Rasa the exact callable, wire/context/approval contract and gate evidence.
4. After the preceding core, implement the status poller: admin Status changes produce an outbound notice through a channel port. The channel belongs to its maintainer. Mandatory shipped customer-notice acceptance remains a complete demo requirement; cancellation is additional, never a substitute for shipping.

Each step is separately gated, pushed to the own fork, reviewed by zeoreviewer and Council, signed and merged through the established path BEFORE the next step is implemented. No monolithic unmerged collection or new recovery-hardening cycle.

## Identity and boundary

Domain RequestContext correlation strings are not authentication. Injected AuthorityPort verifies caller, action and explicit draft approval and yields channel-neutral CustomerIdentity(channel,user_id). External channel adapters interpret actual user input; the domain never assumes a MessageSid is a Telegram identity. Full provider keys, live calls, channel deployment and Rasa imports remain out of the domain. Existing protected hosting/custody controls apply only when composing those actual external components, not as a reason to postpone the synthetic ERP core.

## Plan and execution facts

Architect ans_658be9a49887157e accepts targets: step 1 ready by November 14 at 4 PM UTC; step 2 by 8 PM; step 3 by November 15 at 8 AM; sequential merge before each next step. Notify immediately if evidence shows steps 1-3 cannot meet November 15 at noon. These targets are not successful tests or merge receipts.

Existing eaea45d prototype and finance ERP02 are preserved. New registered step-1 worktree zeoerp-SOW-03-core, branch zeoerp-maintainer/core-domain-v1 from eaea45d, contains channel-neutral domain changes and fourteen authored synthetic controls. Only AST/diff checks have run at this evidence cutoff; no tests, providers, server or installation claimed.

The new ruling says full local gate; earlier exact source-route rulings said own GitHub CI only, workflow PR1 still open. Exact route clarification requested in msg-zeoerp-erp03-core-step1-exact-gate-route-20261114; no refused job retry, borrowed actor or executor. Source authoring continues while this is resolved. The issuer's eventual route answer is controlling; no new general approval condition is invented.

## Owners and exclusions

ERP owns domain, Sheets adapter and MCP server. Integrations owns provider helpers, Connect owns credentials, Rasa owns orchestration/channel adapter, Runtime owns actual deployment, and bench owns complete demo acceptance. Keep existing actors and work; no new service starts or credential access. No banking, payments, general-ledger or CRM expansion.
