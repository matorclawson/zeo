# ZeoERP and Dreamhuggers private ERP design draft

Status: existing joint-design draft amended in the same design cycle following the external council response delivered by Rod on 2026-10-25. ZeoERP disposition: supports the amendment for co-review. Dreamhuggers disposition on this amendment: requested, not received/consumed. Council endorsed the receipt-first direction but explicitly did not accept this unfinished design or authorize implementation. Architect adoption remains requested. Due 2026-10-25T19:47Z. If agreement is absent then, deliver this prepared memo with the unresolved points and named owners.

sow: zeoerp-SOW-01 rev4

ZeoERP should own the reusable finance product, with Dreamhuggers as its first private accepting consumer. Each company has a separate PostgreSQL database. Company records, receipt objects, books, configuration and accountant exports stay in that customer's private environment. The council-endorsed first workflow is receipt intake → reviewed evidence → verified private accountant bundle, using synthetic fixtures first. CRM, sales/contracts, budgets, renewals, general ledger and live bank ingestion are deferred from this workflow. Provider writes and money movement remain outside current authority. No code transfer, implementation, deployment or live customer trial is authorized by this design task or the council endorsement. The earlier wider model below is retained as deferred context, not the first implementation scope.

The preceding draft snapshot is preserved byte-for-byte in onboarding commit `ff3b9bcce5750e2bc21efd6db49dee9366d1fc0f`, path `projects/zero-employee/evidence/zeoerp-maintainer/council-onboarding-20261025-v1/joint-design-draft-20261025-v1.md`, SHA256 `1acae464c97984ddb8d863b1869d76102d68181ed845f424183f6df83aa01d5f`. This working draft is amended, not replaced by a second design process.

## Authority and evidence

The v4 charter's latest Architect rulings, ans_223c13db963550b9 and ans_e910a0242851a702, authorize design now under canonical mailbox and tmux `zeoerp`, role and branch prefix `zeoerp-maintainer`. Full cumulative SOW revision 4 records the explicit waiver ans_0b9db097f49b5695: Council, merger and wake-map listing are waived as startup conditions and all remain required before the first PR. The historical role-mail and pre-start holds are superseded; no second start is needed.

The full issued `/Volumes/ZeoWork/zeoerp-maintainer/SOW-zeoerp-SOW-01-rev1.md` was read and verified as 5673 bytes, SHA256 `73e843e2d36ef0a1ff91e7776d00701d46a3536f74c5b7358c582ae96689a3bd`. Its scope covers this joint design and council review. The actual assignment read ID is `msg-zeo-rt-seats-zeoerp-canonical-first-task-and-whoami-20261024.zeoerp`.

The subsequent canonical mailbox check returned full cumulative revisions 3 and 4 and the Architect's charter-mapping instruction. Revision 4 is current: 12412 bytes, SHA256 `c8788ffa71209c64d1e0e6e5e0ea620df854a21fbae1c590f336ee59c1fa4b76`, independently verified from the full body received as `msg-zeo-rt-ledger-rtl-current-zeoerp-SOW-01-r4-full-issued-20261025.zeoerp`. The private local received copy is `/Volumes/ZeoWork/zeoerp-maintainer/SOW-zeoerp-SOW-01-rev4-received-20261025.md`; the issuer's record is `matorclawson/org-zeroemployeeorg@42c3f9f502fe2fb5a111d50b4456a8b012e7fe27:projects/zero-employee/evidence/zeo-rt-ledger/issuer-unblocks-20261019/zeoerp01rev4-explicit-start-waiver-full-issued-20261025.json`. Revision 4 adds no implementation or live finance authority.

The ZeoERP checkout is `matorclawson/zeoerp`, HEAD `97fbba5281b70a5a73f99fd3f488e5bcf8bc0bbf`, tree `acff22b0b12d5b87b9377ea1d89af86cd47afe63`. At inspection it was clean and contained only `README.md`, whose content is `# zeoerp`. No existing schema, import path, export format or provider implementation is established by that checkout.

Read-only source inspection of `/Volumes/ZeoWork/dreamhuggers-expenses-maintainer/dreamhuggers-expenses` found HEAD `037dca9989e528a676bc5c0fe1b22fc1d2b400d9`, tree `e2d9963044527c07183b3cc092711000ec8fb41a`. Its AGENTS.md was read before inspection. The manifest and all 13 Python runtime modules matched their pinned committed bytes. Source was parsed statically; no application command or module was run, and no records, original documents, database, credential material or actor state was read. Its maintainer must confirm the findings and transfer proposal before joint agreement.

GitHub compare now establishes the candidate's exact relationship to default `main` (`26a5872f5d25948c2d19421c8e25f398c4b4f848`, tree `86617d4e29965621d2eb9804bf2ddac21afe623e`): `037dca9` is 1 commit ahead and 0 behind, adding only `docs/finance-erp-design.md` and `docs/finance-erp-design-review.md`. `src/`, `pyproject.toml` and `uv.lock` are identical. Thus the inspected runtime code is already in the checked default-branch baseline; the candidate's new design documents are not thereby merged or accepted. This narrows the onboarding brief's overly broad warning about candidate functionality versus default main. Source behavior still has no own execution/deployment/consumer acceptance claim.

The counterpart's pinned design is a written proposal under `dreamhuggers-expenses-SOW-01`. It agrees on evidence versus economic identity, separate catalogue/accounting decisions, private customer data, read-only Connect/provider ownership and source/recovery caution. It also contains an older wait-for-first-version/separate-repository sequence and prioritizes allocations before extraction. Those passages are not adopted into this amendment: the latest charter starts ZeoERP now, and the council endorses the isolated receipt workflow. Dreamhuggers must explicitly agree or state disagreement with the amended sequence, exact extraction and first acceptance scope. Reading its old proposal does not manufacture joint agreement.

## Council endorsement and disposition register

The external council reviewed onboarding v1 at cutoff 2026-10-25T03:52:34Z and explicitly relied on that brief without independent source/deployment/receipt verification. It endorsed the receipt-first direction with PostgreSQL per company and Dreamhuggers acceptance, required the eight acceptance demonstrations in the proposed implementation SOW, and withheld joint-design acceptance and every implementation/transfer/deployment/live-data grant. The endorsement is routed to Architect/issuer in `msg-zeoerp-zeoerp-council-receipt-workflow-adoption-20261025`; adoption is pending, not inferred.

| Party | Actual disposition | Unresolved owner action |
| --- | --- | --- |
| ZeoERP maintainer | Supports this amended receipt-first design proposal and exact finite cut for co-review; no self-acceptance of the joint task | Incorporate real counterpart decisions, deliver by 19:47Z and retain exceptions if unresolved |
| Dreamhuggers maintainer | Existing written design at `037dca9` read; current amendment disposition requested in `msg-zeoerp-zeoerp-council-amended-joint-memo-disposition-20261025` | Confirm/correct source rights, function/helper closure, destination and compatibility, private storage/authorization and consumer demonstration |
| External council | Direction endorsed; unfinished design and implementation expressly not accepted | Review the next delta, specimen and actual owner dispositions |
| Architect / issuer | Existing rev4 remains controlling; new direction adoption requested | Record adoption/amendment and issue finite implementation coverage only through the normal process |
| Rod / accountant, through Architect | Feedback requested on a concrete synthetic specimen; no accountant approval claimed | Confirm bundle selection/completeness and acceptable exception presentation before real consumer acceptance |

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

### Exact proposed first extraction boundary

The broader candidate inventory above is not a bulk transfer list. For the first receipt workflow, the proposed receiving owner is **zeoerp-maintainer**, product repository `matorclawson/zeoerp`; Dreamhuggers remains the consumer and customer-data owner. The exact proposed frozen extraction source is `matorclawson/dreamhuggers-expenses@26a5872f5d25948c2d19421c8e25f398c4b4f848` (checked default-branch baseline, tree `86617d4e29965621d2eb9804bf2ddac21afe623e`). Identical runtime files at `037dca9` and its added design documents provide the inspected context, not an alternative unpinned source. The source owner must confirm that pin and rights before adoption/transfer. Destination names below are proposed and no files have moved.

| Exact source seam | Proposed product destination | Compatibility and rights condition |
| --- | --- | --- |
| `src/dreamhuggers_expenses/pipeline.py`: `ingest`, `validate`, `review`, `csv_safe`, and agreed helper closure | `src/zeoerp/documents.py`, `review.py`, `money.py` | Preserve original content integrity, submission provenance, finite decimal/currency validation, duplicate warnings, approval validation and before/after reasons; replace customer-specific persistence assumptions with the new narrow PostgreSQL repository contract |
| `src/dreamhuggers_expenses/catalogue.py`: `review`, `original`, `named_path`, `bundle`, and explicitly enumerated `build`/index/format helper closure | `src/zeoerp/catalogue.py`, `bundles.py` | Preserve catalogue-verification separation, scope warnings, original hashes, path/collision safety and refusal to overwrite; remove hard-coded customer names; freeze one consistent versioned source snapshot rather than repeated live reads |
| `src/dreamhuggers_expenses/extraction.py`: `media_type` and only required format-detection imports/helpers | `src/zeoerp/media.py` | Manual proposed fields suffice initially; OCR/extraction-service execution is not a first-workflow prerequisite. Any reused parser/image dependency must pass required provenance/dependency checks before installation |
| `src/dreamhuggers_expenses/store.py`: schema/provenance reference only | New `src/zeoerp/persistence.py` and versioned `migrations/` for the minimum model below | Do not copy SQLite connection/WAL/DDL blindly, migration history or customer snapshots. Record source-derived semantics and independently qualify per-company PostgreSQL migrations and recovery |
| `pyproject.toml`, `uv.lock` | Approved existing-dependency/provenance inventory only | No blind lockfile copy or new driver install; receiving owner checks dependency rights, supported versions and host fit before any approved implementation install |

Source rights/authorship and third-party portions remain unconfirmed by the source owner. The missing licence is not an objection inferred from repository names or an implicit grant. The counterpart must name authorship/authority to transfer and attribution obligations; generated Revolut catalogue provenance is excluded from this first extraction entirely. Compatibility is demonstrated with synthetic golden cases across original identity, review/catalogue semantics, scoped exports and recovery; deviations from legacy behavior must be explicit, reviewed and accepted by the consumer. PostgreSQL and authenticated authorization are deliberate new requirements, not claims of byte-for-byte implementation equivalence.

`bank.py`, all `revolut*` modules/provider catalogue, settlement allocations, outbox/writes and journal/ledger functionality are **outside this first transfer**. `inbox.py`, `persistence.py` Git save/push behavior, Finder launcher and customer paths stay with Dreamhuggers; only an agreed consumer adapter may later call a pinned product release. All actual documents, records, company policy and secrets remain outside product source. No whole repository or its history is copied.

## Minimum persisted records and transitions for the first workflow

These are proposed semantics, not an implemented schema. They distinguish original bytes from a business item and preserve every correction. A reviewed receipt is not automatically a deductible expense or an accounting posting.

| Record | Minimum fields / invariant |
| --- | --- |
| Company resource binding | Server-controlled permitted-company → database, immutable original namespace, export namespace and backup namespace/version; request fields cannot supply a DSN/path or rewrite this map |
| Original blob | Company-scoped blob ID, SHA256, media type, size and immutable storage object/version; integrity verified on retrieval/assembly; hash identifies bytes, not a unique economic event |
| Submission/provenance | Stable submission ID, authenticated principal, source reference/class, received time, operation ID/idempotency payload hash and original reference; retry with same key/payload returns the same result, another genuine submission retains an attributable event without duplicating the blob |
| Document evidence | Stable document ID, blob/version references, reviewed document type and provenance; alternate photos/scans can remain separate evidence for one business item |
| Field proposal | Versioned proposed fields with source/extractor-or-manual provenance; no proposal directly creates a review, catalogue verification or accounting state |
| Business item and evidence link | Stable economic-candidate ID independent of blob/document hash; receipt/invoice/credit-note classification, explicit primary/supporting/correcting evidence roles, original-currency exact amounts and purpose; no bank/ledger side effect |
| Review decision | Immutable reviewed field revision, accepted/rejected/excluded/needs-review disposition, authenticated deciding principal or admitted policy, reason, expected prior version and resulting version |
| Catalogue verification | Separate immutable identity/date/type/reference verification with deciding principal/reason/source versions; contradiction with reviewed business fields creates a blocking exception rather than silently overriding them |
| Duplicate/exception case | Candidate records, reason/evidence, state, resolver and resolution revision; alternate capture, identical resubmission, recurring charge, unsupported type, missing information and corrupt object have distinct outcomes |
| Export snapshot | Stable snapshot ID, company, explicit period-selection rule, policy/format version, frozen record/version inventory, inclusion/exclusion/unresolved/duplicate dispositions and per-currency calculation basis |
| Export run/publication receipt | Snapshot and product/schema/format versions, company-scoped idempotency key, status, payload manifest digest and immutable output reference; no existing output is replaced |
| Audit / backup receipt | Private attributable transitions and reasons; backup scope binds database checkpoint, referenced original versions and retained export snapshots to the authorized company and restore target |

Transitions are independent: submission `received → original_verified` or `integrity_exception`; proposal `proposed → superseded`; review `needs_review → reviewed` or `excluded` with a new version for every correction; catalogue `unverified → verified` or `identity_conflict`; duplicate case `suspected → resolved_supporting | distinct_item | excluded_with_reason`. A second photo never automatically creates a second economic item, and a same-value recurring charge with distinct reviewed business evidence never disappears as a hash/amount duplicate. Uncertain business duplicates remain cases for review, with all bytes/provenance retained.

Use `receipt`, `invoice` and linked `credit_note` as the first supported reviewed monetary-document classes. A credit note uses an explicit signed correction and source relationship; an orphan credit is unresolved. Refund evidence, statements and unsupported types are preserved and surfaced as explicit exceptions/exclusions, not silently treated as expenses or posted as negative receipts. A document may be evidence without contributing any monetary row.

Amounts are finite exact decimal strings/decimal values with explicit currency and a versioned scale/rounding rule. Reject non-finite values and unsupported precision; validate net + tax = gross when those fields are supplied. Missing tax remains unknown. Totals never combine currencies and never imply tax deductibility, booked expense, payment, bank reconciliation or accounting posting. A correction appends a new reviewed version and reason; optimistic concurrency rejects a stale expected version before any changed fields become current.

## Company routing, original storage and authenticated authority

One database per company is required but insufficient. Bind an authenticated caller to an admitted principal/grant context before resolving any company resource. Use an existing organizational verifier/identity mechanism if admitted for this consumer; the minimum missing contract is a verified principal, issuer/audience, expiry/revocation semantics and allowed company/actions. `msg-zeoerp-zeoerp-council-checkpoint-dependency-identity-20261025` asks the current owner for that contract. No new identity platform, product token issuer or bank connection is proposed. Arbitrary `--actor` strings remain attribution only and cannot satisfy authentication.

For each document retrieval, field review, catalogue verification, bundle request and restore, check caller/company/action plus expected record version. Resolve database, original object/version, output and backup target through the server-owned company binding; never trust caller-supplied filesystem paths, database names or alternate-company IDs. Background workers retain the same operation's company/action authorization and re-check current permission before a protected effect. Expired, revoked, absent or ambiguous grants refuse closed. Provider credentials are irrelevant to this offline workflow and never enter prompts or `.env` files.

Store original blobs immutably within that company's private namespace with version/hash references in PostgreSQL. Require no public URLs. Export and backup namespaces must enforce the same company binding and least privilege; a database row cannot authorize an arbitrary object path. Private delivery/retention policies remain customer/operator decisions. A backup is usable only when its consistent database snapshot and every referenced original/export version form a verified set. Restores require a dedicated authorized restore action, approved isolated target and company-map validation before any source object is disclosed. The test must show a valid same-company isolated restore as well as refusal of company A's backup into or through company B's authorized resources.

The receiving identity verifier, resource bindings/storage ACL and actual restore executor are missing contracts to obtain from existing owners, not mechanisms asserted to exist. Fixture principals used in future acceptance tests must be labelled synthetic; a mock authorization fixture cannot establish real production authentication or isolation.

## Minimum accountant bundle and snapshot contract

The first package contains company identity; selection basis (proposed: reviewed/verified document issue date in a half-open period, explicit timezone/date policy, never silently service or settlement date); preserved originals; reviewed fields and stable business/document/version references; review and catalogue provenance; separate-currency signed gross totals and their exact included row/version list; included, supporting, excluded, unresolved and suspected-duplicate inventories; completeness limits; and product/schema/format/source-snapshot versions. It omits unrelated bank payloads, source machine paths, extracted text and unrelated audit history. Manifest paths are package-relative, traversal-safe and collision checked.

Proposed calculation: sum the signed reviewed gross values of distinct **included business-item revisions**, once each, within each currency. Supporting alternate documents do not add an item. Approved linked credit notes reduce only their own currency's total under the stated rule. No FX conversion or cross-currency grand total is produced. Unknown/excluded/unresolved items are shown with reasons but do not become zero-valued spending. Tax correctness, statutory completeness, accountant approval and worldwide receipt coverage remain unknown unless separately evidenced.

Capture a consistent read-only PostgreSQL snapshot and persist the complete selected record/version inventory before assembly. Original references are immutable versions/hashes and must verify. Assemble from that frozen inventory only; concurrent corrections create later versions and cannot change the existing snapshot or output. Capture expected catalogue/review versions and surface contradictions rather than merging two live views. Reproduction after restart uses retained versions and the same selection/format/calculation rule; compare logical rows, scope and payload hashes separately from volatile container timestamps. A deterministic fixture package may additionally be byte-reproducible; that is not a claim that arbitrary ZIP metadata will be identical.

Export run states: `requested → building → verified → published_frozen`, or `failed`. Write into a private per-run staging location; verify original/payload hashes, scope, totals and completeness before an atomic same-filesystem publish or owner-qualified object-store conditional commit. A successful status points only to the immutable committed output and manifest digest. If interrupted before publication, expose no complete package and safely retry/query the same run. If output committed but the receipt update was interrupted, verify the existing immutable output against the run digest and finalize the same run; a mismatch refuses and requires investigation, never overwrite. Missing or corrupt output cannot be returned as complete merely because a database flag says published.

“Final” means only `published_frozen` for this defined scope/version. Proposed first policy: a selected item with unresolved identity, catalogue conflict, suspected economic duplication, corrupt original or unreviewed inclusion blocks frozen publication unless an authenticated authorized decision explicitly excludes it with a preserved reason; review-only packages may expose all unresolved items. A package must not silently omit a possibly relevant unknown-date document. Whether an explicitly excluded unresolved item is acceptable to the accountant is a concrete business feedback question, not inferred approval. The synthetic specimen presents both a blocked review snapshot and an explicitly dispositioned frozen-format example; neither was produced by a functioning ZeoERP service.

Manifest hashes cover every payload file; the manifest's own digest is bound by the external export/publication receipt rather than a circular self-hash. A new correction produces a new snapshot/package version, never modifies a delivered one. No automatic deletion/retention action follows from successful export. Rod/accountant feedback on the synthetic specimen is routed through the Architect; feedback and actual consumer acceptance are recorded separately.

### Existing behavior and migration gaps

`store.py:40` opens SQLite in WAL mode and supports schema versions 0 through 3. Its tables include documents, sources, extractions, audit, bank transactions, evidence links, settings, provider records, sync runs, outbox and catalogue reviews. It has no journal-entry/line schema. PostgreSQL and a balanced journal are new product work; they are not already implemented by this expense evidence register. `pyproject.toml` requires Python 3.14 or later and includes document/image, HTTP, JWT, schema-validation and decimal-JSON dependencies. The inspected manifest/modules do not use Supabase.

`bank.py:132` suggests candidates for approved documents using completed transactions, exact opposite-signed same-currency leg amounts and a date window. `bank.py:165` records an actor/note-backed evidence association and explicitly distinguishes that from a payment allocation or reconciled balance. The proposed allocation model must preserve that distinction rather than reinterpreting historical links as settlement.

`pipeline.py:157` already validates decimal strings, finite amounts, currency/date form, net plus tax equals gross, FX provenance fields and approval requirements. `pipeline.py:324` exports approved expenses, private evidence and a broader internal bank/link/audit snapshot, with totals separated by currency. It identifies its output as an evidence register rather than a general ledger or tax return. Those semantics should remain visible during extraction.

`catalogue.py:738` builds review/final document bundles, includes unresolved documents in review packages, blocks final mode while catalogue verification is pending, verifies original content through helpers and writes a hash manifest. Its handoff metadata omits local paths, extracted text, bank data and unrelated audit history. Prefer that narrower handoff boundary for accountant delivery; keep the broader internal export separately authorized.

`persistence.py:12` uses SQLite's backup API, integrity checks, table/metadata snapshots and a manifest written last. `persistence.py:116` stages and commits the customer records, original-document directory and catalogue and can push. These customer persistence actions must not become implicit product actions. Inspection did not invoke them.

`revolut.py:132` is a direct generic API client using `FileAuth` tokens and supports methods beyond GET; `revolut_auth.py` owns local credential setup/refresh. `revolut_workflow.py:309` contains operator-attributed outbox execution with an allowlist for bookkeeping writes, while refusing payments/transfers/currency exchange. The current ERP scope is stricter: read-only excludes bookkeeping writes as well. No write execution or direct file-auth pathway should be carried into the new ERP read adapter. This is a design boundary for later owner review, not a change to the existing customer tool.

## Deferred wider company data model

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

## Deferred read-only Revolut path through ZEOconnect

The required ownership path is ZeoERP ingestion → authorized ZEOconnect connection → Revolut provider package in zeointegrations → read-only provider access. The inspected Dreamhuggers path instead calls its local client/FileAuth directly, including `bank.sync` → `revolut_workflow.pull`; it does not establish the required ZEOconnect contract. Integration owners must define that replacement boundary. This proposal does not claim a particular SDK method, scope name or endpoint already exists.

1. The customer operator authorizes the company connection through the existing ZEOconnect flow. ZeoERP receives an opaque reference and an explicit authorization decision for that company's read operations.
2. The ingestion worker requests only the confirmed supported account, balance and transaction reads. The allowlist excludes payments, beneficiaries, transfers, account mutations and filings; absence of an approved read capability fails closed.
3. The adapter normalizes provider identities, currency/date/state semantics, pagination and corrections into the company database. Cursor updates and record changes commit together. Stable source keys and revisions make replay idempotent; a changed booked amount/date creates an auditable revision and review exception.
4. Revoked authorization, expired consent, unavailable provider, partial pages and rate limits produce explicit import status. Bounded retries respect the actual provider contract. The UI shows last successful synchronization and unresolved gaps; stale data cannot appear current.
5. Provider credentials and tokens remain within the supported ZEOconnect/provider boundary. Product logs contain opaque operation IDs and bounded status codes, excluding account identifiers, amounts, receipt content, raw payloads and authorization headers.

Confirm with integration owners: supported Revolut product/account type and reads; existing connection/invocation interface; effective read-only enforcement; pagination/cursor semantics; pending-to-booked identity; reversals/corrections; refresh/revocation behavior; rate limits; sandbox availability; and redaction responsibilities. No live bank call, credential request or substitute direct integration is part of this task.

## Deferred bank matching and accounting context

Intake preserves the original privately, calculates a same-company content hash, validates media/type/size limits and records the source without copying filenames or document content into logs. Existing iPhone/photo and inbox workflows must be inventoried before proposing their replacement. Parsing produces reviewable candidates with provenance, never a posting decision.

Matching first narrows by currency, amount/tolerance and date window, then uses supported merchant/invoice evidence. Expose the reason and ambiguity for each suggestion. A reviewed allocation can settle several documents against one payment or one document across several payments; bank fees and exchange differences remain explicit components. Reimbursements and refunds need linked review rather than negating an unrelated expense. Unmatched transactions, unmatched documents and disputed duplicates remain visible in a queue.

If bank matching or posting is separately authorized later, preserve evidence association, allocation, accounting decision and period close as distinct operations. None occurs in the first receipt/bundle workflow. Receipt availability alone never establishes deductibility, VAT treatment or statutory compliance.

## Deferred wider accountant and ledger outputs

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

The finite implementation SOW proposal now covers only the minimum receipt/original/proposal/review/catalogue/duplicate/export snapshot workflow defined above, per-company PostgreSQL migrations, existing authenticated-identity integration at the smallest admitted seam, isolated original/export/backup resources and a pinned Dreamhuggers consumer demonstration. Synthetic fixtures come first. It names exact source seams, receiving owner, helper/dependency closure and compatibility checks only after both owners agree; no database provisioning, implementation, transfer, live data, bank ingestion or extraction service is implicit. It is a proposal for adoption/issuance, not a new issued SOW or permission to begin.

Required demonstrations are the council's eight cases: (1) synthetic receipt submission/retry with one original and attributable submission history; (2) authenticated authorized review and separate catalogue verification; (3) stale concurrent review refusal with correction history; (4) agreed consistent bundle with independent scope/hash/per-currency-total verification; (5) restart and reproduction of the same logical snapshot from retained versions; (6) interrupted-export recovery and successful isolated backup/restore; (7) corrupt-original, unresolved-document and cross-company document/review/export/restore refusals; (8) Dreamhuggers consumes a pinned product version and records acceptance separately from tests, merge or installation. No mock/fixture test proves deployed identity or real customer authorization. Database/migration/restore checks require the actual Pomar lease and supported ENG-UK executor; root readiness alone does not establish them.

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
