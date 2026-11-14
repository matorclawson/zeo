---
sow: zeoerp
n: 3
rev: 4
supersedes: 3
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

# ERP03 revision 4: Sheets backend execution checkpoint

Authority: Architect priority-zero msg-architect-arch-zeoerp-core-first-20261114-1340, delivered November 14, 2026, at 2:42 PM UTC, quoting the operator. Stop recovery hardening. ERP logic and Google Sheets are the core; Rasa orchestrates, and WhatsApp or Telegram is a replaceable front end. The Architect's capacity statements were explicitly withdrawn by msg-architect-arch-zeoerp-capacity-withdrawn-20261114-1345; they supply no scope or staffing inference.

sow: zeoerp-SOW-03 rev4

## Finite sequence and acceptance

1. Domain: products, catalog and stock checks; customers keyed by company, channel and user ID; draft to confirmed to fulfilled or canceled orders. Draft reserves nothing, explicit approval of the exact draft reserves, cancellation releases, fulfillment consumes stock. Reuse valid existing transactions. Test Telegram and WhatsApp identity separation, stock contention, replay/restart, scope, currency, quote/version and transition behavior. No channel, Rasa, MCP or provider import.
2. After step 1 merges, implement the Sheets backend through a plain-value port and in-memory fake, with an adapter invoking custody Broker sheets.read_range, sheets.append_rows and sheets.update_range. Architect ans_f11666a3f7a27458 explicitly supersedes the earlier aggregate-reuse wording: no GoogleSheetsService import, OAuth/provider credential file or direct Google call in ERP. Products/Inventory are admin-maintained; ERP is the sole Orders row writer while the admin edits Status only; Customers stores business identity without exposing provider credentials. Test actual adapter calls with synthetic service injection, mapping, row ownership, and restart/error behavior. Authentication and custody remain with their owners.
3. After step 2 merges, implement the MCP server exposing exactly list_products, check_stock, create_draft_order, confirm_order, order_status, cancel_order and my_orders. No Rasa or channel imports. Test SDK/schema/tool calls against the real in-memory ERP composition; supply Rasa the exact callable, wire/context/approval contract and gate evidence.
4. After the preceding core, implement the status poller: admin Status changes produce an outbound notice through a channel port. The channel belongs to its maintainer. Mandatory shipped customer-notice acceptance remains a complete demo requirement; cancellation is additional, never a substitute for shipping.

Each step is separately gated, pushed to the own fork, reviewed by zeoreviewer and Council, signed and merged through the established path BEFORE the next step is implemented. No monolithic unmerged collection or new recovery-hardening cycle.

## Identity and boundary

Domain RequestContext correlation strings are not authentication. Injected AuthorityPort verifies caller, action and explicit draft approval and yields channel-neutral CustomerIdentity(channel,user_id). External channel adapters interpret actual user input; the domain never assumes a MessageSid is a Telegram identity. Full provider keys, live calls, channel deployment and Rasa imports remain out of the domain. Existing protected hosting/custody controls apply only when composing those actual external components, not as a reason to postpone the synthetic ERP core.

## Plan and execution facts

Architect ans_658be9a49887157e accepts targets: step 1 ready by November 14 at 4 PM UTC; step 2 by 8 PM; step 3 by November 15 at 8 AM; sequential merge before each next step. Notify immediately if evidence shows steps 1-3 cannot meet November 15 at noon. These targets are not successful tests or merge receipts.

Step 1 is merged: PR2, merge4f055b0e9b33ec141854a71f00c02f14ec8dc6f1 at November14 4:31:06PM UTC. Council APPROVE plus Architect whole-source ADEQUATE; exact author full gate14PASS. The old prototype and finance ERP02 remain preserved.

Architect ans_0cfa678fe5df72b9 explicitly supersedes own-CI-only: full local make verify in the author's registered Mac-mini worktree, then fork push and PR; recorded logs are the reader input while workflow setup waits. No refused Runtime job, alternate actor or borrowed venue was used.

Step 2 is branch-published in https://github.com/rodriveracom/zeoerp/pull/3 exact58cdbdd5f40b6177fd41527b7f83c5519ec80703. Registered worktree zeoerp-SOW-03-sheets, branch zeoerp-maintainer/sheets-backend-v1 from actual merged step1. Full local make verify EXIT0/29PASS on clean exacthead Mac-mini.local/Python3.14.3; logSHA25630d1cc4920f12257969ff3d8746a2caa6d64ef8eb8d3dff43a78531ec5c141a9. Full log/JSON receipt under /Volumes/ZeoWorkCS/zeo-evidence/zeoerp/itam-whatsapp-20261114/STEP2-EXACT-HEAD-GATE.*. No independent gate rerun is inferred.

## Execution checkpoint

Outcome owed: reusable ERP ordering and stock logic with Sheets admin records, then a seven-tool MCP interface for Rasa. What can be used now: merged domain and a branch-published synthetic Sheets composition. No MCP server exists yet; no live provider, pairing, deployment or complete consumer acceptance is claimed.

Action actually taken: implemented ValuesPort/InMemoryValues/BrokerValues and company-bound SheetsBackend. Products/Inventory shows admin CapacityTotal and ERP Reserved/Fulfilled/Available/Exception. Per-product deficits or invalid rows do not close the shop. Orders use stable IDs, sole ERP-owned business columns and admin Status last; fresh lookup/readback and duplicate/tamper checks. Customers are masked; admin-role fulfillment adds no customer identity. Catalog I/O moved outside journal locks. Explicit admin-role checks and constructor close fixes address prior reader notes.

Persistent projection claims precede external writes. Unknown/inflight outcomes remain held, not resent or assigned new keys; positive exact unique-record readback can reconcile the same projection after restart, while absence is not no-write proof. Later versions cannot jump unresolved earlier entity writes. Original provider disposition and receipt are retained.

The actual example command PYTHONPATH=src python3 -B examples/sheets_demo.py creates one confirmed synthetic order, total USD500minor, CapacityTotal12/Reserved2/Available10. Output independently checked and saved STEP2-SYNTHETIC-DEMO.json, SHA256096bf46e0f8fb88beba6289086f9f8450bde0f256be074876677881b61f91af4.

Tests use a recording custody client/request factory and real local domain/value composition. The production adapter delegates to an already-admitted HostedConnectionClient with the actual HostedOperationRequest factory and expected enrollment binding injected. Actual Core SDK/authenticated wire, Broker install, Google consent and Sheet protection remain unqualified; no such effect occurred.

| Work item | Delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Domain step1 | Merged | PR2/4f055b0e,14PASS | Preserve semantics | ERP |
| Sheets step2 | Full local gate and PR open | PR3/58cdbdd,29PASS and synthetic example | Council+Architect, sign, merge | ERP/readers |
| MCP step3 | Not implemented, waits actual step2merge | Accepted sequential plan | Seven-tool server and native/fake SDK gate | ERP/Rasa consumer |
| Admin poller/channel | Later step4, not implemented | Current issued sequence | Status-to-notice acceptance | ERP/channel owner |
| Receipts release1 | Preserved/parked until afterMonday | Charter695064bd, branch73f2f3e | Plan dueNov17 noon, then authorized qualification | ERP/operator facts |

Reviewers were notified immediately at4:44PM UTC, before the8PM target. Next concrete action is actionable review and normal PR3 integration; only after actualmerge may MCP implementation start. Existing Messenger arrival delivery is the current continuation; no background product job or new actor exists. A separate Architect-owned reminder for the release1 plan is reported armed forNov17 8AM UTC, script wake-zeoerp-17nov-0800-v1.sh/stablekey architect-zeoerp-wake-17nov-0800, dependent on that Architect session; Agenda itself returned NO_REGISTRATION.

## Charter alignment

Read the full operator charter decision in DIRECTION-operator-zeoerp-charter-external-council-2026-11-14.md, SHA256695064bdc724cc378f8fed3edc28c8eda999c57bf9ce60c5c3e52e7080881b8b. ITAM remains bounded commerce in this repository; nothing changes beforeMonday. AfterMonday receipts73f2f3e/PostgreSQL17/percompany becomes release1 for one real period of the first Singapore entity. Plan dueNovember17 noon covers actual qualification/gaps, CLI/publisher/backuprestore/consumer, package layout/separate stores and later commerce PostgreSQL migration. GST/FYE/accountantsoftware are UNKNOWN/operator-owned. No receipt-release execution has started.

## Owners and exclusions

ERP owns domain, Sheets adapter and MCP server. Integrations owns provider helpers, Connect owns credentials, Rasa owns orchestration/channel adapter, Runtime owns actual deployment, and bench owns complete demo acceptance. Keep existing actors and work; no new service starts or credential access. No banking, payments, general-ledger or CRM expansion.
