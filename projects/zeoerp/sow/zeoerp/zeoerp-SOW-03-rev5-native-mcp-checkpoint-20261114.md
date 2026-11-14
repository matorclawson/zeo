---
sow: zeoerp
n: 3
rev: 5
supersedes: 4
schema_rev: 17
project: zeoerp
status: PROGRESS
lifecycle: DECISION-RECORD
created: "2026-11-14"
updated: "2026-11-14"
genre: sow
done_when: Steps 1 through 3 pass their approved full gates, both readers, and normal merge; channel-neutral products, stock, customers and orders, a Sheets backend and in-memory fake, and the seven-tool MCP server are usable by Rasa without a channel import; step 4 separately proves admin Status changes emit notices through a channel port.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: matorclawson/zeoerp
requested_by: Operator core-first direction and Architect msg-architect-arch-zeoerp-core-first-20261114-1340
---

# ERP03 revision 5: native MCP execution checkpoint

sow: zeoerp-SOW-03 rev5

Evidence cutoff: November 14, 2026, 5:22 PM UTC. Seat zeoerp/gen1, role zeoerp-maintainer, existing Codex conversation 01a17109-fd30-74c0-b04d-a0daa75e5a27, own Mac mini execution. Native cwd remains /Volumes/ZeoWork/zeoerp-maintainer/zeoerp; registered implementation worktree is /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoerp/worktrees/zeoerp/zeoerp-SOW-03-mcp, branch zeoerp-maintainer/mcp-core-v1.

## Governing scope and acceptance

This is a state update of ERP03, not additional scope. The finite steps and exclusions of revisions 3 and 4 remain: channel-neutral commercial records, Sheets value-port backend, exactly seven MCP tools, then admin Status-to-channel notice. Architect ans_f11666a3f7a27458 binds the provider boundary to custody Broker closed Sheets operations; no direct Google service, credential files or provider calls in ERP. Architect ans_0cfa678fe5df72b9 authorizes the local full make verify. Architect ans_b15e465a3280b304 and ans_5fcafcf48c146605 explicitly allowed step3 authoring during PR3 review, superseding the earlier strict merge-before-authoring clause for that step. PR3 has now actually merged.

Whole-source readers are Council and Architect under the current specific ruling; signing and integration remain separate. No source gate implies installation, authenticated live operation or consumer acceptance.

## Outcome and usable capability

The outcome owed is reusable ordering and stock logic, Sheets business projections and a callable seven-tool interface for Rasa. Domain PR2 merged as 4f055b0e9b33ec141854a71f00c02f14ec8dc6f1. Sheets PR3 merged at November14 4:58:35PM as e3fb45c393b1eaf3a0696a96df294504199ec1bc, with reviewed head05d60ecd16e582e4bf5aa96b237d47f1c728aaaf and 30 passing tests. Its read budget is at most six table reads per sync, not per order.

The next usable source is [MCP PR4](https://github.com/rodriveracom/zeoerp/pull/4), OPEN and independently read back at exact77d24f7b4b5a842b67459a83f872f462e7d2010d against that actual main. It registers a private Core OperationRegistry and uses Core's existing MCP adapter. Native public SDK middleware publishes and validates closed input/output models for list_products, check_stock, create_draft_order, confirm_order, order_status, cancel_order and my_orders. No Rasa or channel imports occur.

Caller context and exact draft approval come from injected authority, outside model arguments. Synthetic binding headers are expressly not production authentication. Business refusals are sanitized. Durable domain success with an unresolved projection returns pending, not a fictional rollback. A confirmed projection of an old draft cannot prove that a later order version reached Sheets.

## Action and evidence

Actual clean exact-head make verify exited0 with38 tests on CPython3.12.13, Mac mini. Gate log MCP-EXACT-HEAD-GATE.log SHA256c5786377d1b65dd7b5e1ffb4b090b9285289172422184a76716546ebd9839d2d is retained under /Volumes/ZeoWorkCS/zeo-evidence/zeoerp/itam-whatsapp-20261114. It exercises the actual MCP2.3.0 ClientSession, StreamableHTTP ASGI transport and Core0.53.5 adapter against the real domain and synthetic Sheets backend. No socket listener or provider is started.

The actual example examples/mcp_demo.py calls all seven tools, refuses confirmation without approval, then confirms quantity2 and cancels: Available12 to10 to12. Tests cover exact schemas, strict and extra arguments, cross-customer refusals, unknown effects, stale projection versions and fresh-process no-dotenv imports. The proposed 45-package requirements.lock is unchanged, SHA256e1faf1d38428ee0e41640c06d6b76ddb55af0ab38674f7e1b4cdeffa4015d069.

This native workflow exposed a bug already on merged PR3: restoring an earlier inventory value reused a historical projection intent. Fix daad0abd9ab48228370af37ac3dcdc056e360414 now chains the previous logical intent; an exact retry retains its original key. Architect ans_48196c82603dd7fd and Council ans_fb90ce8b0696079b explicitly placed this fix in PR4. The same test test_cancellation_returning_to_old_available_is_a_new_intent actually fails on05d60ec and passes ondaad0ab; CANCEL-REGRESSION-RED-GREEN.json records both runs. This fix is not yet on main and must precede the live cancellation rehearsal.

Carried LOWs have concrete evidence: the closed adapter preserves literal formula-prefixed text; static admitted Broker source at499491dde3aedd70a9cbe914d128b07e0aa2ca87 specifies RAW for append and update. That is source evidence, not proof of the installed provider. docs/DEMO-RUNBOOK.md names ERP as held-effect first responder, Connect as provider-evidence owner and the operator as approval owner. Missing positive evidence leaves the original effect held; no replacement key, journal reset or blind resend is allowed.

## Delivery table

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Domain | Merged | PR2/4f055b0e,14PASS | Preserve semantics | ERP |
| Sheets | Merged, one discovered fix pending | PR3/e3fb45c,30PASS | Land daad fix in PR4 | ERP/readers |
| MCP | Tested and branch-published | PR4/77d24f7,38PASS and native example | Whole-source reads, sign, merge, consumer qualification | Council/Architect/merger/Rasa |
| Admin poller and notice | Next authorized step4 | Existing finite sequence | Admin Status produces actual channel notice after core | ERP/channel owner |
| Live composition | Not installed or accepted | Injected seams only | Authenticated factory, Broker/Sheet protection, Runtime host, Rasa SDK1.28 route | Owning seats |
| Receipts release1 | Preserved until after Monday | Charter695064bd,73f2f3e branch | Plan dueNovember17 noonUTC | ERP/operator facts |

## Coordination and continuation

Actual review packet msg-zeoerp-zeoerp-erp03-step3-pr4-ready-20261114 was stored to Architect and Council. Caller handoff msg-zeoerp-zeoerp-erp03-pr4-native-caller-handoff-20261114 was stored to Rasa and bench. These are requests, not review verdicts or consumer acceptance. The producer SDK2.3 gate does not establish Rasa SDK1.28/Mantle interoperability.

Next action: address actionable PR4 findings, then normal signing/merge and caller qualification. No background product job is claimed. Existing Messenger arrival delivery is the continuation for responses. The separately reported Architect-owned November17 8AM reminder remains session-bound, not an Agenda registration.

The charter remains the evidence-backed commercial and financial records mission, bounded commerce for Monday and receipts/PostgreSQL17 per company afterward for the first Singapore entity. Release1 plan dueNovember17 noonUTC; GST, FYE and accountant software remain unknown/operator-owned. No receipt implementation, payment, banking, general-ledger or CRM expansion was started. Revision4's prior detailed checkpoint was integrated through [org PR2390](https://github.com/rodriveracom/org-zeroemployeeorg/pull/2390), mergee06afc6003cc1b1eecb908d42a5522bd128f5cb5.


## Later review disposition, November14 5:30PM UTC

Architect ans_05d8fc3eb12187c4 gives ADEQUATE with M1 and a signing HOLD: operator dependency admission is absent. Earlier approved-lock wording was incorrect; actual tests do not grant admission. Alternative older-release lock44c8fc0b48c76d13f98d608b79c77b9f9f33db5c on zeoerp-maintainer/mcp-older-dependency-candidate resolves45packages with all nine requested packages older than the October31 cutoff, exempting only our zeocore and zeo-integrations. None of the requested pins was blocked. Candidate SHA256bc8b485512ac65812b245056716fb9b688e242ae8c2b5a60353fe0af5ac3bebe; not installed or tested. Operator owns the admission decision.

M1 fixed in current PR4 head8ec0409: absent Origin refuses by default; explicit allow_missing_origin=True permits only an absent header. Empty/unlisted present Origins and wrong Hosts still refuse. Context authentication remains mandatory. Exact full gate40PASS on the existing environment, log SHA256324858fc9aae688297c5e9f400e8cff01c05c037242b58cb8652fd3c6b18b81f. Rasa was asked for actual Mantle headers. These new tests do not qualify the older candidate or erase the dependency hold.

Bench independently reports existing PR95 callerddadda NOT_COMPATIBLE with the current seven-tool schema: nine tools/extra list args, pending envelope and order fields differ; authenticated context/approval bridge remains missing. E01-E08 NOT_RUN. ERP sent concrete alignment request to Rasa, preserving original-effect recovery through its owner-only path rather than an extra model tool or new mutation. No consumer acceptance claimed.
