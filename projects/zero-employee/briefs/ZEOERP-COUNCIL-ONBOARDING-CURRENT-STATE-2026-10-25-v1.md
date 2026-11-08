---
genre: council-briefing
project: zeoerp
seat: zeoerp-maintainer
mail_id: zeoerp
created: "2026-10-25"
updated: "2026-10-25"
status: REVIEW-REQUESTED
requested_by: operator directive 2026-10-25 external council onboarding and reporting enrollment
scope_sow: zeoerp-SOW-01 rev4
product_repository: matorclawson/zeoerp
product_branch: main
product_commit: 97fbba5281b70a5a73f99fd3f488e5bcf8bc0bbf
records_authored_against: 4a69873134b5ff292680e2e42caa2d52532416bf
evidence_cutoff: "2026-10-25T03:52:34Z"
authority: Evidence and recommendations only; no implementation release, deployment, spending, financial operation, organizational authority transfer or council adoption is asserted.
---

# ZEOERP council onboarding and current state

**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** `REVIEW-REQUESTED` · **Version:** 1

## 1. Situation

ZEOERP is intended to become the reusable finance ERP for Rod's online businesses. Its first customer is Dreamhuggers, the holding behind the projects. The first problem is practical: preserve receipts and invoices, review their meaning, relate them to bank observations, and produce a complete, explainable private handoff for an accountant without Rod repeatedly finding files and retyping the same facts. Several companies must keep separate books. This is the issued mission, not a newly adopted sales, CRM or general business-platform mandate. [E1]

**ZEOERP has no working product workflow today.** GitHub `matorclawson/zeoerp:main` remains at the initial commit and contains only `README.md`; its PR list was empty when checked. There is no product API, CLI, MCP service, database migration, application deployment or consumer acceptance demonstrated by this repository. [E2, E10]

Useful components exist in the separate private Dreamhuggers application: receipt intake, human review, a searchable catalogue, evidence matching, exports and document bundles. Their inspected source is identified below. Their existence does not prove a current operational deployment, full gate or accepted ZeoERP product. This seat has not invoked that application against live records. [E3–E6]

**Current authorized work:** finish the joint private design with `dreamhuggers-expenses-maintainer`, due **2026-10-25 19:47 UTC**, and prepare this operator-requested council briefing. The private design names a model, repository boundary, exact extraction candidates, a read-only Revolut ownership path and accountant outputs. A [byte-preserved draft snapshot](../evidence/zeoerp-maintainer/council-onboarding-20261025-v1/joint-design-draft-20261025-v1.md) accompanies this brief for council inspection. It remains a ZeoERP contribution awaiting the counterpart's agreement and council acceptance. Rod has also directly instructed this seat to ask the Architect what it should be doing and request inclusion in reporting; both requests have been sent. Neither request creates a new startup hold. [E1, E10]

**Recommended next usable outcome:** a versioned reusable receipt-to-reviewed-accountant-bundle workflow, accepted by Dreamhuggers, using existing document/review/bundle behavior and a small per-company PostgreSQL persistence layer. Live bank ingestion and a general ledger should not be prerequisites for that first workflow. This is a recommendation for the next finite implementation SOW, not permission to implement it now.

The immediate barriers are an agreed joint design and exact implementation/extraction SOW, plus actual own review/merger/wake enrollment before the first PR. A supported PostgreSQL test lease and ENG-UK executor still need concrete owner receipts before the corresponding tests can run. Missing Revolut contracts block later live ingestion, not receipt-only design or an offline fixture demonstration.

| Identity and placement | Evidence |
| --- | --- |
| Role / canonical mailbox / branch prefix | `zeoerp-maintainer` / `zeoerp` / `zeoerp-maintainer/`; these names refer to one actor, not two seats |
| Native session | `01a17109-fd30-74c0-b04d-a0daa75e5a27`; own `whoami` returned `zeoerp (generation 1, mailbox /Volumes/ZeoWork/zeo-mailbox/org)` |
| Product source | `matorclawson/zeoerp`, local and checked remote `main` at `97fbba5281b70a5a73f99fd3f488e5bcf8bc0bbf`; tree `acff22b0b12d5b87b9377ea1d89af86cd47afe63`; own tree clean |
| Source location / runtime | `/Volumes/ZeoWork/zeoerp-maintainer/zeoerp` on Mat; own tmux `zeoerp`; no ZeoERP product runtime or deployment evidenced |
| Gate placement | ENG-UK root `/Users/rodbot/zeo/seat-gates/zeoerp-maintainer`; charter reports directory probes only, not a checkout, toolchain, lease or accepted gate |
| Records authoring | Isolated checkout of private `matorclawson/org-zeroemployeeorg`, branch `zeoerp-maintainer/council-onboarding-20261025`, based on `4a69873134b5ff292680e2e42caa2d52532416bf` |
| Scope of observation | Source snapshots and own mail through the cutoff in frontmatter; no inference of another actor's liveness, credentials, live financial state or deployment |

## 2. Mandate, agreements and limits

The issued SOW is `zeoerp-SOW-01`, cumulative **revision 4**. Its full issued body was read and verified: 12,412 bytes, SHA256 `c8788ffa71209c64d1e0e6e5e0ea620df854a21fbae1c590f336ee59c1fa4b76`. Revisions 1 and 3 were also fully read and hash-verified. The immutable issuer record resolves on GitHub, although this does not prove it is integrated into records `main`. The local charter is `/Volumes/ZeoWork/zeoerp-maintainer/CHARTER-zeoerp-maintainer-v4.md`; the cumulative SOW records its material mandate and later Architect rulings. [E1, E10]

| Material commitment | Source and owner | Acceptance condition | Current status |
| --- | --- | --- | --- |
| Reusable ERP, Dreamhuggers as first customer; expenses, receipts, bank feeds, matching and accountant outputs | Operator order of 2026-10-24 carried in charter and issued SOW; Architect owns scope, ZeoERP owns product | Council accepts the joint design; later implementation has its own finite coverage and consumer acceptance | Established mission; design underway; no product delivered |
| Joint design due 2026-10-25 19:47Z | Charter, canonical first-task mail and SOW rev4; both maintainers | Joint model, exact repository/code boundary, read-only provider path and accountant outputs received and accepted by council | ZeoERP draft prepared; counterpart agreement and council acceptance not received |
| Product code/schema belongs in ZeoERP; holding data, originals, books and customer configuration stay private with Dreamhuggers | Charter / SOW; both maintainers | Agreed transfer SOW naming source lineage, exact files, destination, receiving owner and compatibility checks | Direction established; exact transfer agreement not established; no transfer performed |
| PostgreSQL, one database per company; Pomar owns disposable test clusters and later managed Hetzner service | Operator direction recorded in charter / SOW; Pomar | Actual resource/lease, isolation, migration and recovery contract, followed by tests and consumer acceptance | Architectural direction established; no own usable database/lease receipt |
| Revolut is read-only through ZEOconnect; provider package belongs in zeointegrations | Charter / SOW; Connect and integration owners | Supported company-scoped read contract, credential custody, revocation and replay semantics, then separately authorized qualification | Required direction; no ERP contract or live admission received |
| Start design now; council, merger and wake-map listing required before first PR | Architect `ans_223c13db963550b9`, `ans_e910a0242851a702`; explicit waiver `ans_0b9db097f49b5695` in rev4 | Actual owner enrollment/readbacks before PR; no repeated start | Established; design proceeds; enrollment still unconfirmed in received owner reply |
| Own native/full-read acceptance | Own receipt; Seats replies `ans_db84a91c236f8505`, `ans_53e3430dfda8af73` | Actual own identity/session/source and consumed assignment/revision IDs | **Confirmed by Seats**, 2026-10-25 03:29Z; no relaunch needed |
| Gates on ENG-UK; normal independent review, signature, merger and consumer acceptance stay separate | Charter / SOW; executor and review owners | Full exact-source gate and later independent acceptance at each boundary | No ZeoERP gate, review, merge, install or consumer acceptance exists to report |
| External council briefing and reporting inclusion | Rod's direct instruction in this session, 2026-10-25 | Evidence-backed Markdown, normal records handoff/publication, resolving immutable URL or explicit blocker; owner reporting readback | Briefing prepared; Architect, Controlling and filing owner asked; no new authority implied |

### Superseded and potentially confusing instructions

- The original wording delayed a separate ERP repository until the first Dreamhuggers version worked. The later charter addendum starts ZeoERP beside that work because Rod already created the repository.
- Historical rev2 role-mail and pre-start holds are superseded by the later canonical **`zeoerp`** ruling and rev4's explicit startup waiver. The old `zeoerp-maintainer` mailbox record remains for owner reconciliation; it is not an alias or permission for another actor.
- The SOW's `HELD` label does not reinstate a pre-start hold. The controlling prose expressly permits design now. Seats confirms the native receipt while separately withholding an enrollment claim.
- Dreamhuggers repository instructions preserve original invoices and consistent SQLite/JSON snapshots in its private repository. That customer persistence policy does not authorize copying financial data into ZeoERP, organization records, logs or mail.
- Dreamhuggers' existing direct `FileAuth` and bookkeeping-write code does not override the ERP charter's ZEOconnect/read-only boundary. No code was changed to resolve that difference.
- Older records-keeper charter wording allowing Ledger itself to merge into gold is expressly superseded in its rev3 charter: it prepares integration and the operator owns the named gold-merge checkpoint. Current filing responsibility is being checked with Ledger rather than inferred from that historical text. [E7]

**Delegation:** this seat can inspect source, coordinate, prepare design and evidence, and propose scoped work. It cannot use this briefing to release implementation, move customer code/data, provision a database, deploy, spend, connect a live bank account, move money, create payments, file with an authority, edit protected organizational configuration or start/relaunch another actor. Legal/tax treatment and consequential business decisions remain with Rod and his advisers. Resource, credential, runtime, review and publication owners keep their respective authority. No ERP-specific adopted council advice or accepted cross-seat implementation agreement has been received; the candidate modules in Rod's briefing request are proposals for assessment.

## 3. Product workflows in business terms

For one human and many agents, the useful unit is a record that carries its evidence, responsible owner, next permitted action and unresolved question. Rod should review exceptions and make business decisions once. Agents should collect and validate evidence, suggest matches and assemble the handoff without inventing approval or asking Rod to relay messages.

| Candidate area and status | User/agent and trigger | Business records → resulting action → benefit |
| --- | --- | --- |
| **Expenses and supplier invoices — in scope for product design** | Rod drops a receipt/photo/invoice; an authorized intake agent receives a document | Original, source provenance and reviewed expense fields → preserve, classify, flag missing/uncertain information → less filing and retyping |
| **Receipt matching and reconciliation — in scope for design** | New bank observation or reviewed expense | Source transaction revisions, receipt evidence and proposed allocations → suggest associations and explain exceptions for review → less manual searching; no claim that an association alone balances the books |
| **Accountant handoff — in scope for design** | Period handoff requested by Rod/accountant | Reviewed records, unresolved items, originals and integrity manifest → private reproducible export → less repeated document collection and clearer completeness limits |
| **Suppliers — limited in-scope references; full supplier master/agreements proposed** | Reviewed invoice identifies a counterparty | Supplier reference on expense is useful now; authoritative agreement, purchasing and legal-entity workflows need a later scope decision |
| **Customers and agreements — proposed, deferred from first delivery** | Sales/customer commitment created | Customer, contract and terms could support receivables and obligations; no adopted CRM or contract lifecycle mandate is evidenced |
| **Offers, orders, sales subscriptions and outgoing invoices — proposed, deferred** | Offer accepted, subscription renewed or delivery billed | Sales/order/invoice/status records could reduce follow-up; no current module or implementation grant. Incoming supplier invoices remain in the first expense scope |
| **Payment status — read observation in scope; execution out of scope** | A read-only transaction or explicit reviewed evidence arrives | Record an evidenced settlement observation; distinguish unknown, pending, booked and corrected. No action authorizes initiating a transfer |
| **Customer commitment linked to project delivery/acceptance — proposed** | A business promise needs work or acceptance evidence | Business obligation could reference Runtime-owned work/acceptance records; ERP cannot create organizational acceptance merely by changing its own status |
| **API/cloud subscriptions and equipment — expense evidence in scope; lifecycle proposed** | Invoice arrives or equipment is purchased | Record the incurred expense/evidence; renewal control, asset register, depreciation and purchasing authorization need separate decisions and accountant policy |
| **Budget commitments and cost allocation — proposed, deferred** | A spending commitment or allocation is requested | A future approved business obligation could feed Controlling measurements. Spending permission, allocation policy and budget authority are not delegated here; never infer a zero cost from missing data |
| **Missing receipts, duplicates, stale imports and review exceptions — in scope for design** | Validation/synchronization finds a discrepancy | Named exception with evidence, owner and resolution → agents handle routine recovery, Rod sees decisions that need him |
| **Renewals, overdue obligations and reminders — proposed** | A future approved obligation reaches a due date | ERP may retain the obligation/date; Agenda would schedule an agreed reminder. No reminder integration or autonomous renewal is currently agreed |

The recurring manual work to remove is searching scattered receipt files, entering the same supplier/date/amount repeatedly, spotting duplicate submissions, explaining missing evidence, reconciling a document to an observed charge, and rebuilding an accountant package. Legal/tax judgment, disputed business facts and authority for spending remain explicit decisions.

## 4. Service and data ownership

An ERP view does not acquire ownership of the records it displays. The table distinguishes chartered ERP boundaries, inspected counterpart documentation and **proposed, unconfirmed** product interfaces. Requests for current contracts have been sent to the named owners; silence and Messenger storage are not agreement. [E8–E10]

| Relationship | Authoritative records | ERP reads, writes or requests | Existing interface or missing contract; counterpart confirmation |
| --- | --- | --- | --- |
| **ZEOERP / Dreamhuggers** | Product owns reusable domain/schema; customer owns its actual records, originals, books/configuration and authorized storage | Future ERP domain actions inside the authorized company; consumer pins a product version | Charter confirms direction. Local legacy CLI exists; exact extraction, data access and consumer contract **not jointly accepted** |
| **ZeoControlling** | Its owner documents observed activity, reporting snapshots and proposed economic dimensions; it does not thereby own supplier invoices or financial books | Propose supplying versioned, authorized business facts/source IDs; consume reporting projections without writing a second ledger | Actual documented reporting input is owner-managed `seat-charters.tsv` plus registry/GitHub/observed evidence, via `zeoctl seats overview`. ERP event/cost reconciliation contract **unconfirmed**; reporting enrollment requested [E8] |
| **ZEO-Ledger / current issuer contact zeo-rt-ledger** | Organizational corpus, SOWs, rulings, provenance and records admission; financial books remain in company storage | File design/decisions/evidence references; request review/publication; no financial record ingestion into org corpus | Messenger and records Git repository are actual coordination surfaces. Exact current Ledger/Runtime-ledger responsibility and briefing admission **requested, not assumed** [E1, E7] |
| **ZEO-RT** | Runtime execution authority, governed work/commitment records and actor/runtime lifecycle; ERP would own separately approved business obligations | Reference work/acceptance evidence; request work through an admitted contract; never mark runtime delivery accepted from a business status alone | Runtime source documents work/governance services. No ERP business-obligation adapter or counterpart agreement received [E9] |
| **ZeoAgenda** | Proposed split: ERP retains the business due date/version; Agenda owns scheduling/reminder execution | Request or cancel an authorized reminder referencing an obligation; receive reminder status | No ERP–Agenda contract evidenced; owner confirmation requested. No schedule created |
| **ZeoMessenger** | Message transport and delivery/read/answer metadata; not financial workflow completion | Send/receive coordination and later agreed notifications with opaque references | `zmsg` is working for this seat. Business event payload, subscription and correlation contract **not agreed**; reply/read is not payment, posting or delivery acceptance |
| **ZeoConnect / ZeoCore / zeointegrations** | Connect owns identity, scoped connection/grant and credential custody; Core supplies reusable capability/result/effect contracts; integration owner supplies provider implementation. ERP must own its domain authorization and business state | Request an admitted read with company context and opaque connection reference; retain only allowed normalized observations and provenance | Connect/Core documented boundaries exist. Current Revolut package, exact read capabilities, consent/refresh/pagination/revocation and company-role contract **not received**; no new dependency adopted [E8, E9] |
| **ZeoApp** | Proposed split: ERP owns authoritative financial actions/state; App owns presentation and submits authorized typed requests | Expose a later agreed read/action interface; App caches projections, never a competing book or credential store | No ERP screen/API/MCP integration demonstrated; counterpart confirmation requested. No frontend implementation or deployment grant |
| **Architect / Rod** | Architect owns adopted scope/sequencing and organizational rulings within delegation; Rod retains operator/legal/tax/spending decisions | Request scope and ownership rulings; show concrete evidence and questions; record the actual adoption separately | Existing charter/SOW and Messenger are actual interfaces. Mandate clarification sent at Rod's request; new answer pending at this cutoff |

**Duplication to avoid:** separate ERP and Controlling cost totals without common source IDs; organizational acceptance copied into an independently editable ERP field; due dates duplicated in Agenda without a source version; Messenger inbox state used as a business task database; financial snapshots treated as org SOWs; and App-local state becoming an editable ledger. Controlling's economic model is explicitly proposed and says no cost value is reported yet; its cost-object/measurement ideas are not an adopted ERP accounting policy. [E8]

## 5. Implementation and operational reality

| Capability | Designed | Implemented / merged evidence | Tested | Deployed / accepted |
| --- | --- | --- | --- | --- |
| ZeoERP product | Private draft, not joint/council acceptance | `97fbba5`: README only; no product PR found | No product tests/gate exist to report | No product deployment or consumer acceptance evidenced |
| Legacy receipt store/review | Existing behavior inspected | Dreamhuggers `037dca9`, `store.py`, `pipeline.py`, `extraction.py`; SQLite WAL schema version 3 | Static source inspection only by this seat; no owner gate receipt received | Private customer workflow source exists; runtime/consumer acceptance not verified here |
| Legacy catalogue/bundle | Existing reviewed/final modes inspected | `catalogue.py:503`, `:577`, `:738`; collision detection, original hash check and manifest | No execution claimed | Not a ZeoERP release; no accountant acceptance receipt received |
| Legacy bank evidence | Exact currency/date/amount candidate logic and actor/note links inspected | `bank.py:132`, `:165`; links explicitly are evidence associations, not payment allocations | No provider or application call run | No bank integration is admitted by this design task |
| Legacy provider reads/writes | Direct client, credential and write-outbox boundaries inspected | `revolut.py:132`, `revolut_auth.py`, `revolut_workflow.py:175`, `:309` | No live call, credential read or write run | Existing code is not proof of current operational access or ERP authorization |
| PostgreSQL company isolation, journal, ERP API/UI | Proposals only | No ZeoERP code or migrations | No accepted test lease or own gate | Not deployed or accepted |

**Source lineage matters:** the inspected Dreamhuggers commit `037dca9989e528a676bc5c0fe1b22fc1d2b400d9` resolves on GitHub, but both checked `matorclawson` and `rodriveracom` default branches reported `26a5872f5d25948c2d19421c8e25f398c4b4f848`. The fork PR query returned none. Do not describe the inspected candidate as merged default-branch functionality. No top-level licence file was identified in the inspected source tree; source/provider-schema lineage and transfer rights remain an owner confirmation, not an inference from private access. [E3, E10]

### Persistence, recovery and external access

The legacy store has documents, sources, extraction revisions, audit, transactions, evidence links, settings, provider records, sync runs, outbox and catalogue-review tables. It has no double-entry journal schema. `persistence.checkpoint` uses SQLite's backup API and integrity verification, writes projections and a manifest last; `verify`, `restore` and `bootstrap` commands exist. `persistence.save` can commit customer records/originals/catalogue and push. These are private customer policies, not implicit ERP product behavior. No backup, restore or data migration was performed by this seat. [E4, E6]

Future product migrations are portable PostgreSQL and one database per company. The exact driver, migration implementation, roles, object-store policy, retention, backup/restore tests and Pomar resource lease have not been selected or qualified here. No new dependency was installed.

The legacy Revolut client uses local `FileAuth` and contains generic calls plus an allowlist for bookkeeping writes; payments/transfers/exchange are refused by that workflow. The ERP charter is stricter: read-only provider access through Connect. Even bookkeeping writes do not enter this first ERP scope. Connect's inspected README names identity/custody and a limited alpha; it does not establish an available Revolut operation. [E5, E9]

### Reproducible walkthrough and its present limit

**No ZeoERP end-to-end workflow has been demonstrated.** The strongest source-backed candidate is the legacy sequence below. It is a reproduction recipe for an already qualified environment with that pinned application and its existing dependencies, **not a test result from this seat**. Use only a fresh isolated state directory and a synthetic receipt fixture; never point it at `.finance`, customer originals or live provider commands.

1. In a checkout pinned to Dreamhuggers `037dca9`, use the existing qualified `expenses` entrypoint with `--state-dir <fresh-fixture-state>` and run `ingest <synthetic-receipt-file>` twice. Expect one content-addressed document, with the repeat reported unchanged/duplicate source rather than a second expense. Obtain its ID through `list`/`show`.
2. Run `review <document-id> --metadata <synthetic-expense-json> --state approved --actor <reviewer> --reason <reason>`. The JSON uses the actual supported fields: supplier, document date, currency, decimal-string gross amount, receipt type, a supported category such as `software`, and business purpose. Invalid arithmetic or unclassified approval must refuse.
3. Run `catalogue-verify <document-id> --metadata <synthetic-catalogue-json> --actor <reviewer> --reason <reason>`. Catalogue fields are supplier, document type/date and optional invoice number/gross amount/currency/notes; this is distinct from accounting approval.
4. Run `bundle --year <fixture-year> --kind expense --mode final --output <new-private-bundle-path>`. Expect original content, scoped register/index and manifest; unverified catalogue entries must block final mode. A repeated output path must refuse rather than replace an existing handoff.
5. Independently verify every manifest digest and original digest, then `checkpoint <new-fixture-checkpoint>` and `verify-checkpoint <same-path>`. Inspect only synthetic output. No `inbox`, `save`, `--push`, bank or provider command is needed for this reproduction.

Exact command flags and validation come from the pinned CLI and domain functions. [E3–E6] The missing evidence is an owner-run fixture transcript/gate at that head and independent consumer/accountant acceptance. For an actual ZeoERP workflow, reusable extraction, company PostgreSQL persistence and the receiving consumer version are also absent. This briefing does not convert the recipe into a PASS.

## 6. Rod and an authorized agent using the same workflow

**Today:** there is no ZeoERP interface for either user. The legacy CLI has `list`, `show`, `review`, `catalogue`, `catalogue-verify`, `match`, `link`, `export` and `bundle`. It requires actor/reason strings for review and verification; those strings provide an audit label, not a demonstrated authenticated role/permission system. A searchable HTML catalogue exists in source, not a verified ERP operating view. [E3–E6]

**Proposed same-domain journey:** Rod finds a receipt in a company-scoped “needs review” queue, opens the original beside candidate fields and reasons, corrects or confirms them, then requests a private bundle. An authorized agent uses the same typed domain operations to submit the original, obtain its existing ID on retry, propose fields/matches and request review. The agent may approve/post only if a separately adopted domain policy explicitly permits that actor/action/company; model confidence or a Connect credential grant cannot supply that authority. Both callers receive the record/version, resulting state, evidence and unresolved exceptions.

| Concern | Existing evidence | Proposed product requirement |
| --- | --- | --- |
| Finding records | Legacy content IDs, CLI list/show and catalogue | Company-scoped search/queues and stable opaque references; no cross-company search by accident |
| Authority and approval | Current charter grants this seat design only; CLI actor fields are attribution | Authenticated actor/company/action checks plus explicit approval state and record version; human policy decisions recorded separately |
| Retry/duplicate effects | Legacy content hashing, duplicate approval checks, transactional review; new export path required | Scoped action/idempotency key and payload binding; compare-and-set versions; ambiguous result query before retry; no duplicate record/post/export effect |
| Attribution and correction | Legacy before/after review audit and catalogue verification audit | Preserve source/correction provenance; approved snapshots versioned; posted books, if later built, corrected by reversal/replacement rather than hidden edits |
| Failures and staleness | Legacy validation, final-bundle refusal, partial synchronization and error states in source | Explicit freshness/cursor/last-success information, unresolved queue, recoverable validation failures and owner action; unavailable never becomes empty success |
| Credentials | Legacy file-auth exists; Connect custody is a separate required direction | Models, prompts, `.env` files and ERP configuration receive no provider secret. Use admitted opaque Connect references; revocation blocks reads and visibly stales the feed |

**Payment distinctions:** recording an evidenced bank observation is part of the intended read-only model; it is not executing a payment and is not an implemented ZeoERP feature yet. Preparing a supplier-payment request is a proposed future workflow with no current implementation grant. Executing a payment, transfer or money movement is prohibited by the current charter/SOW. The legacy bookkeeping-write outbox is not a payment service and is excluded from the new ERP read-only path.

The smallest proposed operator view is one company's receipt/exception queue, original plus reviewed fields, suggested association with reasons, synchronization freshness when a bank feed exists, and an export request/status. Typed operations for submit/list/get/propose/review/verify/bundle are proposed domain concepts, not existing API names. No ZeoERP HTTP, CLI or MCP endpoint exists; Core adapters and an App view require agreed contracts and finite implementation coverage.

## 7. Recommended next delivery

**Deliver one receipt-to-reviewed-accountant-bundle vertical.** Rod or the Dreamhuggers operator should be able to submit a private receipt once, find and review it, and generate a scoped package whose originals and totals can be independently explained. Begin acceptance with synthetic fixtures; any live customer trial remains an explicit customer-owner authorization, outside this design task.

This refines the draft's earlier database-first synthetic increment into an observable workflow proposal. It does not alter the PostgreSQL direction or release extraction. Council/Architect adoption and a finite SOW are still required.

| Delivery item | Smallest needed work / acceptance |
| --- | --- |
| Reuse | Extract only the agreed document identity/validation/review/catalogue-bundle behavior from the pinned source; retain attribution, duplicate checks, original integrity and unresolved-document behavior |
| Product persistence | Small PostgreSQL implementation for this vertical's documents, provenance, review and bundle snapshot; one company per database; preserve original customer tooling until explicit cutover acceptance |
| Access surface | A small structured CLI/domain interface first; Rod gets a simple reviewable output/queue. UI/MCP packaging may follow a counterpart contract rather than block the domain proof |
| Demonstration | Fresh company fixture store: submit same receipt twice, review/verify, create final bundle, independently check hashes/scope/totals, restart and regenerate from retained versions; demonstrate a second company cannot retrieve it |
| Failure/recovery | Corrupt original, duplicate invoice, unverified catalogue, invalid currency/arithmetic, concurrent stale review, interrupted bundle, reused output path and restore failure all produce attributable refusal/recovery; original evidence stays intact |
| Acceptance | Exact-source full gate on supported ENG-UK executor; independent review, Architect signature and merger; separate installation receipt and Dreamhuggers consumer demonstration. No mail delivery or green unit test substitutes for those outcomes |

Dependencies are: Dreamhuggers confirmation and exact source/transfer SOW (**requested**); Architect implementation sequencing and review enrollment (**existing requirement, completion unconfirmed**); Pomar disposable PostgreSQL lease and supported executor (**direction established, actual resource contract not received**); source licence/schema provenance and any new driver/dependency check (**not completed**); and customer/accountant agreement on handoff contents and acceptance (**not received**). Connect is required for the later bank vertical and is deliberately not made a dependency of receipt-only acceptance.

Deliberately defer sales CRM/orders/subscriptions, contract lifecycle, budget approval, cost allocation machinery, renewal automation, automated extraction services with spend, a full double-entry ledger, live bank ingestion, all provider writes, payments, filings and broad platform/UI replacement. These remain deferred recommendations or explicit prohibitions, not deletion of the longer-term finance mission.

**Next three concrete actions:**

1. Obtain Dreamhuggers' correction/acceptance of the pinned findings and exact reusable/private boundary; combine the actual contributions into the joint memo due 19:47Z and send it through Ledger for council review.
2. Have the Architect adopt or amend the finite first-workflow proposal, identify the receiving owners and approve the implementation/transfer SOW; obtain real own council/merger/wake enrollment and supported PostgreSQL/ENG lease evidence before the corresponding work/PR.
3. Under that actual SOW, implement the smallest reusable receipt/review/bundle slice, prove the fixture and refusal/recovery cases on its exact head, then obtain independent review and a separate Dreamhuggers acceptance. Until released, continue design, evidence, filing and manual canonical-mailbox polling.

## 8. Decisions for council and Rod

Council advice is requested below. It becomes an adopted decision only when the responsible authority records adoption; this document itself adopts none.

| Decision and responsible party | Recommendation | Alternatives and consequences | Blocks what? |
| --- | --- | --- | --- |
| First usable product acceptance — council advice, Architect sequencing, Rod business priority | Receipt/review/verified private bundle first, reusing existing components; preserve PostgreSQL product direction | A bank-first delivery waits for the missing Connect provider contract; a general-ledger-first delivery needs a larger accounting policy/model/acceptance scope | Blocks implementation release and next workflow SOW, **not** current design |
| Exact reusable/private boundary and source lineage — both maintainers plus integration owners | Extract agreed document/domain/bundle pieces; keep customer persistence/deployment and data private; provider/credential responsibilities stay with their owners | A wholesale repository copy brings SQLite/customer Git policy/direct auth/write surfaces into product; a rewrite discards existing useful behavior and adds risk | Blocks code transfer; source inspection/design continue |
| Business facts versus organizational/measurement truth — council and affected owners | ERP owns approved company business records; Controlling measures them by stable source IDs; Runtime owns execution/acceptance; Ledger owns organizational record admission; Agenda/Messenger/App retain their named roles | Duplicated editable ledgers/status/due dates require reconciliation and can show false financial or organizational acceptance | Blocks those integrations, **not** the isolated receipt workflow |
| Accountant handoff and permission policy — **Rod with accountant/advisers**, via Architect | Approve the first bundle's fields, completeness statement, recipient rules and which actions require human review | Treating an evidence register as compliant books/tax output would overstate current capability; requiring statutory outputs immediately expands the first SOW | Blocks real customer acceptance and later posting/tax policy; fixture design continues |
| Wider commercial modules — **Rod's priority decision**, with council advice | Defer CRM/contracts/orders/budgets/renewals until the expense workflow proves useful; assess a single later business need at a time | Making all candidate areas a commitment creates an unapproved platform program; selecting one specific obligation workflow later allows a finite contract | Does not block current mandate; needed before expanding scope |

Reporting enrollment, wake/listing evidence, record filing and resource leases are owner actions rather than open product design questions. Architect and Controlling were explicitly informed at Rod's request; successful Messenger storage is recorded in the evidence index, while actual reporting enrollment remains a separate readback.

## Evidence and publication record

This is a new versioned brief in the existing organization-records layout. It does not rewrite the issued SOW or claim a new SOW number. Canonical-target integration, branch preservation and usable consumer acceptance are separate facts. The normal records owner has been asked to admit the artifact; the first-PR prerequisites remain in effect. A resolving commit URL establishes readable preserved bytes, not automatic canonical-trunk publication. [E7, E11]

- **E1 — Current issued mandate:** [immutable SOW rev4 issuer record](https://github.com/matorclawson/org-zeroemployeeorg/blob/42c3f9f502fe2fb5a111d50b4456a8b012e7fe27/projects/zero-employee/evidence/zeo-rt-ledger/issuer-unblocks-20261019/zeoerp01rev4-explicit-start-waiver-full-issued-20261025.json). Includes cumulative historical text and explicit rev4 waiver; full body hash recorded above.
- **E2 — Product bytes:** [ZeoERP initial README](https://github.com/matorclawson/zeoerp/blob/97fbba5281b70a5a73f99fd3f488e5bcf8bc0bbf/README.md). GitHub tree/PR observations are retained in E10.
- **E3 — Legacy intake and CLI:** [CLI](https://github.com/matorclawson/dreamhuggers-expenses/blob/037dca9989e528a676bc5c0fe1b22fc1d2b400d9/src/dreamhuggers_expenses/cli.py), [pipeline](https://github.com/matorclawson/dreamhuggers-expenses/blob/037dca9989e528a676bc5c0fe1b22fc1d2b400d9/src/dreamhuggers_expenses/pipeline.py), [dependency manifest](https://github.com/matorclawson/dreamhuggers-expenses/blob/037dca9989e528a676bc5c0fe1b22fc1d2b400d9/pyproject.toml).
- **E4 — Legacy persistence:** [store/schema](https://github.com/matorclawson/dreamhuggers-expenses/blob/037dca9989e528a676bc5c0fe1b22fc1d2b400d9/src/dreamhuggers_expenses/store.py), [checkpoint/recovery/customer Git policy](https://github.com/matorclawson/dreamhuggers-expenses/blob/037dca9989e528a676bc5c0fe1b22fc1d2b400d9/src/dreamhuggers_expenses/persistence.py).
- **E5 — Bank and provider boundaries:** [evidence matching/linking](https://github.com/matorclawson/dreamhuggers-expenses/blob/037dca9989e528a676bc5c0fe1b22fc1d2b400d9/src/dreamhuggers_expenses/bank.py), [direct API client](https://github.com/matorclawson/dreamhuggers-expenses/blob/037dca9989e528a676bc5c0fe1b22fc1d2b400d9/src/dreamhuggers_expenses/revolut.py), [read/write workflow](https://github.com/matorclawson/dreamhuggers-expenses/blob/037dca9989e528a676bc5c0fe1b22fc1d2b400d9/src/dreamhuggers_expenses/revolut_workflow.py).
- **E6 — Narrower accountant candidate:** [catalogue review, original verification and bundle](https://github.com/matorclawson/dreamhuggers-expenses/blob/037dca9989e528a676bc5c0fe1b22fc1d2b400d9/src/dreamhuggers_expenses/catalogue.py).
- **E7 — Records ownership:** [Ledger rev3 records-keeper charter](https://github.com/matorclawson/org-zeroemployeeorg/blob/4a69873134b5ff292680e2e42caa2d52532416bf/projects/zero-employee/sow/zeo-ledger/ZEO-LEDGER-SOW-01-charter-rulings-strays-and-records-fork.md). Historical charter is used for its explicit supersession and record purpose; current exact filing responsibility is queried.
- **E8 — Controlling source:** [seat-overview/reporting contract](https://github.com/matorclawson/zeocontrolling/blob/10f8e3454fa630d4a51cd6349c0471070214d438/docs/seat-overview.md), [proposed economic dimensions](https://github.com/matorclawson/zeocontrolling/blob/10f8e3454fa630d4a51cd6349c0471070214d438/docs/economic-model.md). These do not establish a confirmed ERP integration.
- **E9 — Existing owner documentation:** [Connect identity/custody and limited alpha](https://github.com/matorclawson/zeoconnect/blob/f60d039c82d0880761c11f84f2765324c21fbcef/README.md), [Core typed capability model](https://github.com/matorclawson/zeocore/blob/0a385ad87d85da5796fd47649bd5ca9be82c0647/README.md), [Runtime work/governance purpose](https://github.com/matorclawson/zero-employee/blob/df65a6c714497e45f1b7b7ed8f25824173de0caa/README.md). Source snapshots do not prove current deployments or ERP contracts.
- **E10 — Own evidence index and short owner receipts:** [cutoff-bound observations](../evidence/zeoerp-maintainer/council-onboarding-20261025-v1/source-observations.json). Includes source heads, actual API observations, mandate/reporting requests and Seats' receipt/enrollment distinction; no financial data or large logs.
- **E11 — Publication distinction:** [filing-delivery design and observed remote-only failure](https://github.com/matorclawson/org-zeroemployeeorg/blob/4a69873134b5ff292680e2e42caa2d52532416bf/projects/zero-employee/sow/filing-delivery/filing-delivery-SOW-01-corpus-filing-delivery-conditions-and.md), [protected-trunk/session-branch rule](https://github.com/matorclawson/org-zeroemployeeorg/blob/4a69873134b5ff292680e2e42caa2d52532416bf/ruling/RULING-359-session-branch-cadence-and-protected-trunk-merge-ritual.md).
