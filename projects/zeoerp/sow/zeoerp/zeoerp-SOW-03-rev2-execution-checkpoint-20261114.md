---
sow: zeoerp
n: 3
rev: 2
supersedes: 1
schema_rev: 17
project: zeoerp
status: PROGRESS
lifecycle: DECISION-RECORD
created: "2026-11-14"
updated: "2026-11-14"
genre: sow
done_when: Exact-head make verify and independent review pass; normal merge; consenting operator phone orders through Mantle and custody Broker to one sheet row and reservation, confirmed prompt-first-yes, admin setting Status to Shipped and the customer phone receiving the shipped notification, separate cancellation/release coverage, customer/admin notifications, replay and restart evidence accepted by rasa-bench.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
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

Only Broker operations are used for provider effects. Architect ans_60e429a75ae4b356 chooses inbound polling through Rasa's custody-authenticated InputChannel, closed text/template sends, one granted sheet/sandbox number/count caps, and bounded approval-free classes; all other effects retain browser approval. Current transport design uses an operator-created root-owned Unix socket and inherited listening FD3, with dedicated ERP and paired Mantle UIDs, exact Host/Origin policy, and no TCP or self-bind fallback. Descriptor provenance, ownership, membership, unauthorized-peer, and restart tests must pass before admission. Earlier loopback design is superseded; source inspection alone is not authentication proof.

## Interfaces and acceptance

Tools: list_products, check_stock, create_draft_order, confirm_order, order_status, cancel_order, my_orders, request_human_handoff, operation_status. Exact versioned input/output/error/context/schema examples are private review artifacts MCP-TOOLS-AND-CONTEXT-v3.json and MCP-WIRE-ROUNDTRIP-CASES-v3.json. Reader corrections and SDK/transport execution remain distinct.

Gate cases: no draft reservation; explicit current-version first yes; two confirmations cannot oversell; repeat SID one order/reservation; different payload/SID conflict; same-customer scoped reads/cancels/lookups; stale quote/expiry refusal; negative capacity exception; row tamper/status/fulfillment/cancellation; prompt queued/unknown never authorizes confirmation; repeated poll/restart one local event; provider ambiguity held without resend; stable original-operation lookup; no raw phone/secret/.env output; no Rasa import. Whole schema/SDK/MCP/Broker-adapter tests and independent readers precede final normal merge.

Rasa-bench separately accepts a real consenting operator phone through the pinned sandbox/Mantle/Broker/ERP/Sheet stack: order/draft, explicit confirmation, one row/reservation, admin alert, the admin setting Status to Shipped, and the customer phone receiving the corresponding shipped message. Cancellation with reservation release and its customer update is a separate additional case and cannot substitute for shipping. Acceptance also requires replay, restart/reconciliation, and human handoff. Implemented, tested, reviewed, merged, installed, and real consumer acceptance are separate stages.

## Owners and exclusions

ERP owns its source only. Integrations owns Sheets injection/Twilio provider helpers; Connect owns credential custody/operation grants and message lookups; Rasa owns orchestration/thin adapter; Repository GitHub Actions owns source verification under the Architect ruling; Runtime owns production host/process/storage admission; bench owns independent real run; ZBS owns the deck/run sheet/video. Normal Council/zeoreviewer, Architect signature, and zeomerger apply.

No banking, payments, finance-product completion, provider credential handling, independent tunnels, spending, unapproved service/actor start, cleanup deletion/move, or source changes in other owners' areas. Full phones stay only in admitted private journal/Broker; presenters see masked views.

## Current worktree and stage

Registered source remains /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoerp/worktrees/zeoerp/zeoerp-SOW-03, branch zeoerp-maintainer/itam-ordering-v1. Current source head 4f03ee608a55bd698aea95eb95f06bf06c54812d; domain, outbox, prompt renderer, and private recovery adapter/tests are locally committed. AST/diff checks only; no source tests, SDK imports, setup, product PR, installation, provider run, or consumer acceptance. Finance73/native actor path untouched. Actual hosting, custody grants, license/model, and full wire qualification remain unfinished.

## Done when and deadlines

The runnable stopping predicate is the frontmatter done_when plus all gate and real-run cases above. Design by November14 at10AM UTC; built/merged November15 atnoon UTC; realrun4PM; rehearsal6PM. Class MondayNovember16 at1PM UTC per ZBS/operator receiving. No deadline substitutes for an acceptance receipt.

## Revision 2 authority and publication sequence

Architect ans_ea07decd051e8e0e explicitly directs the checkpoint as the next revision of this ERP03 chain, a new file through the existing Ledger SOW lane; no new briefing lane. This is a state update, not a new assignment. It supersedes rev1 represented by PR2373 ad2667bf only through normal reviewed integration; PR2373 must be received first. Its mandatory shipped acceptance remains unchanged. sow_repo now names the canonical repository, resolving Council L1. Literal wire states and Sheet Status values are preserved.

Architect ans_c2727927bd7ffc2e adopts Connect retry semantics, superseding Council D4 same-key wording: failed_safe/RATE_LIMITED is persisted and same-key replay makes no provider call. A new key requires authoritative failed_safe/no-write proof; UNKNOWN/AMBIGUOUS never permits resend. Google429 retries stay inside one Broker call under12seconds then RATE_LIMITED/retry_after; Twilio never internally retried. Inclusive boundary-second history must be complete; equal timestamps refuse. These are requirements, not implemented retry or live-proof claims.

The Architect's source-gate ruling permits workflow-first PR qualification via own repository CI. Both readers approve workflow PR1 exact740619ae, Architect reports signature; operator merge and private-fork workflow settings remain pending. Do not use an alternate executor or rely on unverified fork settings. The original Runtime command refusal remains preserved.

## Execution checkpoint body

# ZEOERP execution checkpoint

Evidence cutoff: November 14, 2026, 7:50 AM UTC. Seat zeoerp/gen1, role zeoerp-maintainer, Codex in the existing conversation. Active assignment zeoerp-SOW-03: operator-only WhatsApp ordering demo/video, Monday, November 16, at 1 PM UTC. ERP02 receipt delivery and cleanup are preserved and paused behind this operator priority.

Outcome owed: operator orders through Mantle and custody Broker, one order/reservation and Sheet row, admin alert, then admin Status Shipped and customer phone receiving the shipped message. Cancellation/release is additional, never a substitute. No student onboarding or credentials.

Currently usable: local committed synthetic domain/journal/outbox, prompt renderer, and private recovery producer callable. No tests have run; there is no deployed MCP service, populated demo Sheet, provider evidence, or real consumer acceptance.

This cycle opened workflow-only [ERP PR 1](https://github.com/rodriveracom/zeoerp/pull/1), exact740619aeb3380e321334e5aed43b6c4503a9cf51. Both Council and reviewer approve; Architect reports signature apr1-1432534440-1. Operator merge remains pending. Architect explicitly assigns repository CI for first qualification, replacing the refused Runtime route; no alternate gate or argv-switch retry occurred. Private-fork Actions settings are unverified (permission reads returned404), and Architect says not to rely on fork CI until the operator checks them. Main currently has README only/no Makefile; the workflow bootstrap is not a gate PASS.

Supported ERP03 allocation and own-root lint passed. The shipped-acceptance amendment is remotely byte-verified in replacement [org PR 2373](https://github.com/rodriveracom/org-zeroemployeeorg/pull/2373), headad2667bf1d94902915d2ccebde440756b6420ca9,7559B/SHA256bdda789c145956b034e9f4b5e663ed554991764e909353359f0a595178b106a0. Prior PR2367 closed unmerged; previous verdicts do not transfer. Readers/signature/merge remain separate.

Source head4f03ee608a55bd698aea95eb95f06bf06c54812d on zeoerp-maintainer/itam-ordering-v1 adds private async original-operation recovery with closed argument normalization, independently recomputed domain payload, Broker-verifying context factory, and read-only journal lookup. Authored mapping, unsorted-line, changed-quantity, payload-tamper, restart, and no-dispatch cases. AST/diff checks passed; tests NOT_RUN. The consumer must convert the ERP tuple into its own type. Actual admitted private wire/SDK qualification is unfinished.

Both readers accepted the finite v4 contract cleanup SHA0e4b3e77867977955b84ddae33292a632c7471b72aac26cdc3e63272e4e705e6; frozen v3 unchanged. Same-second affirmative refusal and sanitized SDK validation remain rehearsal/implementation cases. ERP supplied ZBS actual synthetic seed and masked-only schema/prompt wording.

Architect adopted Connect's corrected retry contract: failed_safe is persisted, same key reads without provider call; new key only after authoritative failed_safe/no-write proof; NEVER resend UNKNOWN/AMBIGUOUS. Google429 retries inside one Broker call within12seconds then RATE_LIMITED/retry_after; Twilio no internal retry. ERP automatic new-key retry is not implemented. Council reports provider PR352427a20a8 has CHANGES and an exclusive cursor conflicting with adopted inclusive boundary semantics; asked Connect and Rasa for corrected source evidence, without duplicate work or provider replay.

Runtime independently retained the exact approved Uvicorn wheel; ERP rehashed wheel and both source files. Direct uds defaults0666; proposed operator-owned root directory0710/socket0660 passes preboundFD3 instead. Actual wrapper, UID/group/ACL, activation provenance, negative-peer/restart tests, host/resource admission, model/license, and custody grants remain unfinished. No import/install/socket/service/host operation occurred.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| ERP03 SOW | Corrected branch published | Org PR2373/ad2667bf, exact hash above | Both readers, sign, merge | Ledger/readers/Architect |
| CI workflow | Both approved and signed, open | ERP PR1/740619ae | Operator merge and private-fork settings proof | Operator via Architect |
| Ordering/recovery | Local commits, untested | Source4f03ee6 | MCP/Broker composition and exact-head CI | ERP/Rasa |
| Broker history/retries | Contract adopted, source corrections pending | Connect owner answer/Council PR352 findings | Corrected pins, existing review, adapter tests | Connect/Rasa/ERP |
| Hosting/real demo | Design and fixtures only | Runtime source custody; bench NOT_RUN | Peer/process admission, install, end-to-end acceptance | Runtime/Connect/Rasa/bench |

Next milestone: observe workflow merge/settings proof, open the authorized draft source PR, obtain an actual exact-head CI result, and address failures. Continue authorized local adapter authoring meanwhile. No running source job or newly registered wake exists; existing Messenger conversation delivery is active. Local handover preserves exact resume actions. This Markdown is a publication candidate until a permitted records lane and verified URL exist.
