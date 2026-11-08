# ZeoERP and Dreamhuggers private ERP design draft

Status: initial ZeoERP contribution with pinned Dreamhuggers source findings, awaiting its maintainer's confirmation and co-author agreement. Council acceptance remains outstanding. Due 2026-10-25T19:47Z.

sow: zeoerp-SOW-01 rev4

ZeoERP should own the reusable finance product, with Dreamhuggers as its first private customer. Each company has a separate PostgreSQL database. Company records, receipt objects, books, configuration and accountant exports stay in that customer's private environment. The proposed first implementation is an offline receipt and transaction model with synthetic fixtures; read-only bank ingestion follows only after the existing ZEOconnect and provider contracts are confirmed. No code transfer or implementation is authorized by this design task.

## Authority and evidence

The v4 charter's latest Architect rulings, ans_223c13db963550b9 and ans_e910a0242851a702, authorize design now under canonical mailbox and tmux `zeoerp`, role and branch prefix `zeoerp-maintainer`. Full cumulative SOW revision 4 records the explicit waiver ans_0b9db097f49b5695: Council, merger and wake-map listing are waived as startup conditions and all remain required before the first PR. The historical role-mail and pre-start holds are superseded; no second start is needed.

The full issued `/Volumes/ZeoWork/zeoerp-maintainer/SOW-zeoerp-SOW-01-rev1.md` was read and verified as 5673 bytes, SHA256 `73e843e2d36ef0a1ff91e7776d00701d46a3536f74c5b7358c582ae96689a3bd`. Its scope covers this joint design and council review. The actual assignment read ID is `msg-zeo-rt-seats-zeoerp-canonical-first-task-and-whoami-20261024.zeoerp`.

The subsequent canonical mailbox check returned full cumulative revisions 3 and 4 and the Architect's charter-mapping instruction. Revision 4 is current: 12412 bytes, SHA256 `c8788ffa71209c64d1e0e6e5e0ea620df854a21fbae1c590f336ee59c1fa4b76`, independently verified from the full body received as `msg-zeo-rt-ledger-rtl-current-zeoerp-SOW-01-r4-full-issued-20261025.zeoerp`. The private local received copy is `/Volumes/ZeoWork/zeoerp-maintainer/SOW-zeoerp-SOW-01-rev4-received-20261025.md`; the issuer's record is `matorclawson/org-zeroemployeeorg@42c3f9f502fe2fb5a111d50b4456a8b012e7fe27:projects/zero-employee/evidence/zeo-rt-ledger/issuer-unblocks-20261019/zeoerp01rev4-explicit-start-waiver-full-issued-20261025.json`. Revision 4 adds no implementation or live finance authority.

The ZeoERP checkout is `matorclawson/zeoerp`, HEAD `97fbba5281b70a5a73f99fd3f488e5bcf8bc0bbf`, tree `acff22b0b12d5b87b9377ea1d89af86cd47afe63`. At inspection it was clean and contained only `README.md`, whose content is `# zeoerp`. No existing schema, import path, export format or provider implementation is established by that checkout.

Read-only source inspection of `/Volumes/ZeoWork/dreamhuggers-expenses-maintainer/dreamhuggers-expenses` found HEAD `037dca9989e528a676bc5c0fe1b22fc1d2b400d9`, tree `e2d9963044527c07183b3cc092711000ec8fb41a`. Its AGENTS.md was read before inspection. The manifest and all 13 Python runtime modules matched their pinned committed bytes. Source was parsed statically; no application command or module was run, and no records, original documents, database, credential material or actor state was read. Its maintainer must confirm the findings and transfer proposal before joint agreement.

## Repository and private data boundary

| Concern | Owner and destination | Proposed interface |
| --- | --- | --- |
| Reusable domain model, PostgreSQL migrations, matching, review workflow and export generation | ZeoERP private product repository | Versioned schema and product contracts, tested with synthetic fixtures |
| Revolut provider implementation | Existing provider package in zeointegrations, subject to owner contract confirmation | Read-only provider operations authorized through ZEOconnect |
| Connection identity, authorization and credential handling | ZEOconnect | Scoped connection reference and supported invocation contract; no credentials in product or customer configuration |
| Actual holding companies, records, books, receipts and customer configuration | Dreamhuggers private repository and private storage/database environment | Explicit company configuration referencing provisioned resources |
| Company database provisioning and service operation | Pomar | Disposable PostgreSQL test cluster now; managed Hetzner service later |
| Customer deployment and product version pin | Dreamhuggers consumer owner | Versioned product release and explicit schema compatibility/migration plan |

The product repository may contain synthetic documents and anonymized-by-construction fixtures, never copies derived from live customer records. Customer configuration may identify a connection reference but cannot contain provider credentials. The customer owns authorized runtime data access, retention choices and accountant delivery. Shared infrastructure may manage resource references, but no shared cross-company ledger or cross-company query is proposed.

### Code movement requires a separate agreement

The following exact source paths are candidates for a later extraction agreement, all relative to `src/dreamhuggers_expenses/` at pinned Dreamhuggers HEAD `037dca9989e528a676bc5c0fe1b22fc1d2b400d9`. No file is approved for transfer yet.

| Source paths and observed responsibility | Proposed destination or treatment | Evidence required before agreement |
| --- | --- | --- |
| `extraction.py`, document intake/validation/review portions of `pipeline.py` | Extract reusable document service into ZeoERP | Preserve PDF/image/HEIF and OCR behavior; dependency/system-tool checks; identify customer category and policy assumptions |
| `bank.py` import, candidate matching and evidence links | Reuse domain behavior behind a ZeoERP import/matching contract | Exclude direct HTTP/token fetching; distinguish current evidence association from future payment allocation |
| `store.py` SQLite schema/version and persistence access | Design portable PostgreSQL schema and explicit compatibility adapter | Preserve provenance, revisions and isolation; no direct copy of SQLite DDL or migration of live records |
| `catalogue.py` review, indexes and bundle; `pipeline.py` export | Extract reusable bundle/manifest logic and retain customer adapters | Separate internal broad archive from minimal accountant handoff; remove Dreamhuggers title and policy assumptions from reusable code |
| `inbox.py`, `persistence.py`, `cli.py` | Split reusable orchestration from customer CLI and save/deployment policy | Keep holding-specific Git snapshot/original-document paths and consume-after-save behavior under customer ownership |
| `revolut.py`, `revolut_auth.py`, `revolut_cli.py`, `revolut_workflow.py`, `data/revolut.json`, `scripts/update_revolut_schema.py` | Integration owners assess provider/schema lineage; ZeoERP gets an approved read-only contract | Replace product-side file credentials/direct API calls with ZEOconnect/zeointegrations contract; exclude all provider write/outbox execution from this ERP scope |
| Holding records, receipts, books, configuration and generated customer catalogue | Stay in Dreamhuggers private environment | Preserve existing operator-directed persistence policy; no sensitive data copied into product source |

For each actual move, record source repository/HEAD/path, destination repository/path, licence and attribution, receiving owner, consumer call-site changes, behavior checks and rollback. No top-level LICENSE/LICENCE/COPYING/NOTICE path was identified in the pinned tree; that observation establishes no transfer right. Source ownership/licence and the generated provider-schema lineage still require owner confirmation. The agreed transfer SOW must cover both repositories and any integration-owner contributions. Preserve migration history and verify extraction using synthetic fixtures before the consumer switches versions. Do not remove the old consumer path until independent review and consumer acceptance establish the replacement.

### Existing behavior and migration gaps

`store.py:40` opens SQLite in WAL mode and supports schema versions 0 through 3. Its tables include documents, sources, extractions, audit, bank transactions, evidence links, settings, provider records, sync runs, outbox and catalogue reviews. It has no journal-entry/line schema. PostgreSQL and a balanced journal are new product work; they are not already implemented by this expense evidence register. `pyproject.toml` requires Python 3.14 or later and includes document/image, HTTP, JWT, schema-validation and decimal-JSON dependencies. The inspected manifest/modules do not use Supabase.

`bank.py:132` suggests candidates for approved documents using completed transactions, exact opposite-signed same-currency leg amounts and a date window. `bank.py:165` records an actor/note-backed evidence association and explicitly distinguishes that from a payment allocation or reconciled balance. The proposed allocation model must preserve that distinction rather than reinterpreting historical links as settlement.

`pipeline.py:157` already validates decimal strings, finite amounts, currency/date form, net plus tax equals gross, FX provenance fields and approval requirements. `pipeline.py:324` exports approved expenses, private evidence and a broader internal bank/link/audit snapshot, with totals separated by currency. It identifies its output as an evidence register rather than a general ledger or tax return. Those semantics should remain visible during extraction.

`catalogue.py:738` builds review/final document bundles, includes unresolved documents in review packages, blocks final mode while catalogue verification is pending, verifies original content through helpers and writes a hash manifest. Its handoff metadata omits local paths, extracted text, bank data and unrelated audit history. Prefer that narrower handoff boundary for accountant delivery; keep the broader internal export separately authorized.

`persistence.py:12` uses SQLite's backup API, integrity checks, table/metadata snapshots and a manifest written last. `persistence.py:116` stages and commits the customer records, original-document directory and catalogue and can push. These customer persistence actions must not become implicit product actions. Inspection did not invoke them.

`revolut.py:132` is a direct generic API client using `FileAuth` tokens and supports methods beyond GET; `revolut_auth.py` owns local credential setup/refresh. `revolut_workflow.py:309` contains operator-attributed outbox execution with an allowlist for bookkeeping writes, while refusing payments/transfers/currency exchange. The current ERP scope is stricter: read-only excludes bookkeeping writes as well. No write execution or direct file-auth pathway should be carried into the new ERP read adapter. This is a design boundary for later owner review, not a change to the existing customer tool.

## Proposed company data model

Each company database contains one company's books. Database routing uses an authorized server-side company-to-resource mapping and a least-privileged database role. It must fail closed when the company mapping is absent or mismatched. A company identifier carried in a request does not itself authorize access. Receipt storage namespaces and export locations follow the same company isolation, including background jobs and restore tests.

| Entity | Key fields and relationships | Required behavior |
| --- | --- | --- |
| Company and book settings | Company identity, jurisdiction, fiscal periods, book currency, schema/config version | Operator/adviser supplies accounting policy and legal details; no inferred tax status |
| Financial account | Internal ID, opaque provider connection/account reference, account currency | Real bank identifiers stay private and out of logs/mail; account belongs to this database |
| Bank transaction and source revision | Account, stable provider ID, source revision/hash, booked/value dates, amount and currency, pending/booked/reversed state | Replay-safe import; retain corrections and link reversals; pending items cannot silently become posted books |
| Receipt or invoice document | Internal ID, private object reference, content hash, media type, source and received time | Original preserved; same-company duplicate detection reports a candidate; identical bytes alone do not prove a duplicate business expense |
| Extraction revision | Document ID, extractor/version, candidate fields, confidence and review state | Preserve original versus extracted/corrected values; uncertain fields require review; extraction service and budget are unselected |
| Expense or invoice and lines | Document links, supplier reference, document date, original currency, line/net/tax/gross values, category candidates | Validate arithmetic and decimal scale; operator-approved mappings determine treatment; a receipt may cover several lines |
| Match allocation | Transaction and expense/document references, allocated amount, currency, method/version, score and review status | Many-to-many support for split expenses, combined payments, partial settlement and fees; enforce allocation bounds |
| Chart of accounts and policy mappings | Account code, category mapping, tax-treatment reference, effective version | Initial mappings require accountant/operator approval; no automatic legal or tax determination |
| Journal entry and lines | Source/review links, posting date/period, account, debit/credit, currency and book amount, rate provenance | Balanced under approved currency/rounding policy; draft review before posting; posted entries corrected through linked reversals and replacements |
| Review and audit event | Actor/service reference, action, timestamp, object ID and version, reason | Private append-only history; no receipt text, payee names or amounts in operational logs |
| Import run and cursor | Connection reference, scope, cursor/checkpoint, provider request reference and run state | Advance checkpoint only with durable normalized records; bounded retries; explicit stale or revoked status |
| Export run and manifest | Period, schema/format version, included entry revisions, object references, hashes and review approval | Reproducible snapshot with reconciliation and exception report; authorized private delivery |

Use exact decimal values with explicit currency and scale rather than floating point. Preserve original transaction/document amounts separately from book-currency conversions, including approved FX source/date and rounding differences. Do not add amounts in different currencies. UTC timestamps identify system events; local accounting dates and source timezone remain explicit so period assignment is reproducible.

Retain raw provider responses only where the confirmed provider/customer policy permits and only in protected company storage. Normalized records need enough provenance to explain changes without placing raw payloads in logs. Retention, deletion, document encryption, backups and restore ownership require a concrete customer/Pomar agreement before live data use.

## Read-only Revolut path through ZEOconnect

The required ownership path is ZeoERP ingestion → authorized ZEOconnect connection → Revolut provider package in zeointegrations → read-only provider access. The inspected Dreamhuggers path instead calls its local client/FileAuth directly, including `bank.sync` → `revolut_workflow.pull`; it does not establish the required ZEOconnect contract. Integration owners must define that replacement boundary. This proposal does not claim a particular SDK method, scope name or endpoint already exists.

1. The customer operator authorizes the company connection through the existing ZEOconnect flow. ZeoERP receives an opaque reference and an explicit authorization decision for that company's read operations.
2. The ingestion worker requests only the confirmed supported account, balance and transaction reads. The allowlist excludes payments, beneficiaries, transfers, account mutations and filings; absence of an approved read capability fails closed.
3. The adapter normalizes provider identities, currency/date/state semantics, pagination and corrections into the company database. Cursor updates and record changes commit together. Stable source keys and revisions make replay idempotent; a changed booked amount/date creates an auditable revision and review exception.
4. Revoked authorization, expired consent, unavailable provider, partial pages and rate limits produce explicit import status. Bounded retries respect the actual provider contract. The UI shows last successful synchronization and unresolved gaps; stale data cannot appear current.
5. Provider credentials and tokens remain within the supported ZEOconnect/provider boundary. Product logs contain opaque operation IDs and bounded status codes, excluding account identifiers, amounts, receipt content, raw payloads and authorization headers.

Confirm with integration owners: supported Revolut product/account type and reads; existing connection/invocation interface; effective read-only enforcement; pagination/cursor semantics; pending-to-booked identity; reversals/corrections; refresh/revocation behavior; rate limits; sandbox availability; and redaction responsibilities. No live bank call, credential request or substitute direct integration is part of this task.

## Receipt intake and reconciliation

Intake preserves the original privately, calculates a same-company content hash, validates media/type/size limits and records the source without copying filenames or document content into logs. Existing iPhone/photo and inbox workflows must be inventoried before proposing their replacement. Parsing produces reviewable candidates with provenance, never a posting decision.

Matching first narrows by currency, amount/tolerance and date window, then uses supported merchant/invoice evidence. Expose the reason and ambiguity for each suggestion. A reviewed allocation can settle several documents against one payment or one document across several payments; bank fees and exchange differences remain explicit components. Reimbursements and refunds need linked review rather than negating an unrelated expense. Unmatched transactions, unmatched documents and disputed duplicates remain visible in a queue.

The proposed initial behavior requires a human review decision before a match posts to the books. A period close blocks unresolved exceptions unless the operator/accountant explicitly approves their treatment. Reopening or correcting a closed period is an audited policy action. Receipt availability alone never establishes deductibility, VAT treatment or statutory compliance.

## Accountant outputs and acceptance

The product should produce a private, versioned period bundle from a specific reviewed snapshot. Confirm target formats and fiscal/tax requirements with the operator's accountant before accepting a consumer adapter.

| Output | Proposed contents | Acceptance check |
| --- | --- | --- |
| General journal and ledger | Dates, entry/line IDs, approved account codes, debit/credit, original and book amounts, source/document references | Balanced entries and reproducible totals under approved currency policy |
| Trial balance and control totals | Opening balance, period movements and closing balance per account/book currency | Opening plus movements equals closing; agrees with included ledger snapshot |
| Bank reconciliation | Approved opening/closing statement positions, imported activity, ledger mapping and outstanding items | No unexplained difference; missing statement evidence and pending items remain explicit |
| Expense and tax review schedule | Line classification, approved treatment, net/tax/gross, review status and source links | Arithmetic verified; unapproved treatment separated from approved totals |
| Receipt and invoice manifest | Internal document references, private originals, hashes and journal/expense links | Every exported reference resolves in authorized bundle; sensitive content never in public links |
| Exception report | Missing receipts, unmatched items, duplicates, sync gaps, disputed extraction, corrections and unapproved categories | Counts reconcile to the selected snapshot; unresolved items are visible |
| Export manifest | Company, period, schema/format version, snapshot and inclusion IDs, hashes, generator version and reviewer approval | Bundle verifies and can be regenerated from retained revisions |

Start with machine-readable CSV for tabular records and a structured manifest if the consumer agrees; do not assume a particular accounting application's import format. Spreadsheet-targeted CSV must handle formula-like cell values safely. Bundle assembly must prevent path traversal and collisions. Private delivery needs explicit recipient authorization and expiry/access policy; an accountant output is not a tax filing or evidence of acceptance by an authority.

## Proposed finite implementation after design acceptance

The first implementation SOW should cover only portable PostgreSQL schema/migrations, synthetic receipt and transaction fixtures, reviewable allocations and a deterministic accountant export preview. It should specify exact source paths and checks after both owners approve the boundary. No database provisioning, live ingestion, extraction service or code movement is implicit.

Required checks should exercise database/role isolation, cross-company routing rejection, exact decimal/currency behavior, split allocations, idempotent replay and corrections, balanced journal posting/reversals, review-state enforcement and export reconciliation/redaction. Migration checks should use a Pomar disposable PostgreSQL cluster through the supported ENG-UK executor when supplied. Gate-root readiness alone does not establish a source checkout, toolchain, capacity reservation or accepted gate.

Before a PR: actual SOW coverage, confirmed council/merger listing, installed own wake enrollment, exact source HEAD, full own gate on the supported ENG-UK path and evidence required by repository policy. Source review, independent review, Architect signature, merger action, installation and Dreamhuggers consumer acceptance remain separate outcomes.

## Joint decisions still required

| Decision | Owner input needed | Consequence |
| --- | --- | --- |
| Confirmation of pinned schema/code findings, exact extraction candidates and licence/lineage | Dreamhuggers maintainer and integration owners | Converts the source-grounded proposal into a joint boundary and scopes a transfer SOW |
| Existing private record destination and review packet route | Dreamhuggers maintainer and Ledger | Makes the jointly agreed artifact available for council review without public disclosure |
| Current read-only provider contract | ZEOconnect and zeointegrations owners | Determines the later bank ingestion increment |
| Book currency, fiscal periods, chart/tax mappings and target accountant formats | Operator/accountant through Architect | Defines acceptance and avoids encoding assumed legal/tax treatment |
| Database/object-store isolation, retention and restore contract | Pomar and customer owner | Required before any live customer data |
| Council/merger enrollment and own wake readback | Responsible runtime/config owners | Required before first PR; design continues now |

## Private source references

- `/Volumes/ZeoWork/zeoerp-maintainer/CHARTER-zeoerp-maintainer-v4.md`, read in full on 2026-10-25.
- `/Volumes/ZeoWork/zeoerp-maintainer/SOW-zeoerp-SOW-01-rev1.md`, full hash-verified issued scope.
- Full cumulative issued revision 4, hash-verified received copy and issuer record cited above; revision 3 was also fully read and verified at 10794 bytes, SHA256 `9c4f8d1ba046b1fb8b8575ffae81bbaa3ecba6363defa0660c56272ff214f0ad`.
- Messenger read `msg-zeo-rt-seats-zeoerp-canonical-first-task-and-whoami-20261024.zeoerp`.
- ZeoERP checkout and README at the HEAD/tree recorded above.
- Dreamhuggers source at pinned HEAD/tree above: repository AGENTS.md, `pyproject.toml`, static module inventory/schema, and committed functions in `store.py`, `bank.py`, `pipeline.py`, `persistence.py`, `catalogue.py`, `revolut.py` and `revolut_workflow.py`. Owner confirmation and co-author review pending.
