# Receipt evidence and accountant bundle implementation SOW proposal

**Created:** 2026-10-25 · **Status:** `PROPOSED — NOT ISSUED OR AUTHORIZED` · **Parent scope:** `zeoerp-SOW-01 rev4`.

This is supporting design material for the existing joint memo, not a minted SOW number or an implementation release. External council endorsed the first-workflow direction, expressly withholding implementation/transfer/deployment/live-data authority. Architect/issuer adoption and finite actual SOW coverage remain outstanding. The corresponding Dreamhuggers consumer adapter/change needs its own receiving-owner coverage; this proposal does not authorize edits in that repository.

## Outcome and finite source boundary

Produce one versioned reusable product workflow: submit synthetic receipt evidence, separately review business fields and catalogue identity through authorized operations, freeze a consistent private accountant bundle, verify it independently, reproduce it after restart and recover an isolated company backup. Dreamhuggers consumes the pinned product and records its own acceptance separately.

Work repository: `matorclawson/zeoerp`; receiving maintainer: `zeoerp-maintainer`. Proposed extraction source: `matorclawson/dreamhuggers-expenses@26a5872f5d25948c2d19421c8e25f398c4b4f848`, tree `86617d4e29965621d2eb9804bf2ddac21afe623e`. Inspected `037dca9989e528a676bc5c0fe1b22fc1d2b400d9` is one documentation-only commit ahead; its runtime/manifest/lock bytes are identical. The source owner has not yet confirmed rights/helper closure or accepted this boundary.

| Source | Proposed receiving paths | Required preserved behavior |
| --- | --- | --- |
| `pipeline.py`: `ingest`, `validate`, `review`, `csv_safe` plus explicitly agreed helper/import closure | `src/zeoerp/documents.py`, `review.py`, `money.py` | Byte integrity/provenance; finite exact amounts/currencies; business duplicate handling; reviewed correction/reasons; safe export text |
| `catalogue.py`: `review`, `original`, `named_path`, `bundle` and enumerated build/index helpers | `src/zeoerp/catalogue.py`, `bundles.py` | Separate identity verification; originals/hash/path/collision checks; explicit selection/completeness; immutable consistent snapshot rather than repeated live reads |
| `extraction.py`: only `media_type` and necessary detection seam | `src/zeoerp/media.py` | Supported-format validation; manual field proposals suffice; no paid/OCR service prerequisite |
| `store.py` as semantic/schema provenance only | New narrow `src/zeoerp/persistence.py`, `authorization.py`, versioned `migrations/` | PostgreSQL per company, version checks, append-only decisions/snapshots and resource binding; no SQLite DDL/credential import |
| New finite interface, fixture and checks | Structured `src/zeoerp/cli.py`; `tests/receipt_bundle/`; `Makefile`/package lock after required checks | Same domain rules for authorized operator/agent; no HTTP/MCP/App platform required for this delivery |

The adoption record must enumerate any helper dependency closure and approved source rights/attribution before transfer. No source licence grant is inferred from private access or a missing top-level licence. No whole history, private record, invoice, configuration or dependency lockfile is copied. Existing default-branch application behavior stays available until the separately approved consumer cutover is accepted. Rollback is to the previous consumer product pin; schema and fixture-resource rollback/cleanup belongs to the admitted owner contract, never destructive live migration.

## Minimum implementation

Persist original/blob references and submission history; versioned proposals; stable business-item/evidence relationships; immutable reviewed decisions and catalogue verifications; duplicate/exception resolutions; export snapshot inventories; export run/publication receipts; private audit and backup receipts. The amended joint memo defines exact invariants and transitions. PostgreSQL is one database per company. Immutable originals, exports and backups use the same authorized company map and independently qualified private storage contract.

Use an existing admitted principal verifier/execution context and server-owned company/action grants. The missing minimum contract is verified principal, issuer/audience, expiry/revocation, action/company binding and resource resolution. Arbitrary actor strings are attribution only. This does not require a bank/hosted Connect integration or authorize creating a new identity platform. A synthetic verifier can support labelled unit fixtures, but actual authorized-operation/isolation acceptance must use the owner-admitted context and not be claimed from mocks alone.

The structured operations are limited to submit/list/get/propose/review/catalogue-verify/export-status/export-retrieve and the admitted resource-owner backup/restore path. These are proposed domains, not existing endpoints. Bind idempotency keys to company, action and canonical payload digest; reject reuse with different payload. Reviews compare expected current revision atomically. Preserve the rejected stale attempt and successful correction's reasons without producing duplicate decisions.

Freeze the complete version inventory in one consistent read transaction. Bundle selection is an explicit issue-date half-open period; never quietly substitute service/settlement dates. Produce company/scope, originals, reviewed fields/stable references/review provenance, distinct included business-item versions, excluded/supporting/unresolved/duplicate inventories, completeness limits, separate currency totals and product/schema/format/source versions. Sum signed gross per distinct included item revision per currency, with linked credits; never a cross-currency total or tax deduction claim.

Blocking uncertainty/corrupt originals/conflicting identity must refuse frozen publication unless a recorded authenticated exclusion resolves the policy requirement. Review-only exports visibly retain unresolved scope. “Final” denotes a frozen named snapshot only, not statutory completeness, accountant approval or tax correctness. Assemble privately; hash/scope/total-check before atomic or owner-qualified conditional publication. Interrupted runs expose no complete package; replay reconciles the same immutable run/output rather than overwrites or duplicates. Subsequent corrections yield a new snapshot, keeping old source versions/originals and delivered bundles intact.

## Required acceptance demonstration

| Case | Observable success and refusal evidence | Required actual dependency |
| --- | --- | --- |
| A1 Submit/retry | One original blob for identical bytes; attributable submission/replay history and one idempotent result. Different-byte capture stays separate evidence; distinct recurring charges remain distinct economic items | Product code; synthetic original storage; approved test context |
| A2 Authorized review/catalogue | An admitted principal/company/action reviews fields and separately verifies catalogue identity. Proposal or actor label alone cannot approve; absent/wrong/expired authority refuses | Existing admitted verifier/grant contract; no bank access |
| A3 Concurrent corrections | Two attempts against revision N: one creates N+1; stale one refuses before mutation. Prior values/reasons and attribution survive restart | PostgreSQL transaction/concurrency gate |
| A4 Consistent bundle | Independent verifier recomputes selection, all payload/original hashes and per-currency totals from retained included item versions. Linked credit and supporting duplicate cannot double count | Approved synthetic selection/format policy; actual private object/export resources |
| A5 Restart/replay | After service/process restart, the same snapshot reconstructs the same logical rows, decisions, scope, original hashes and totals; new correction cannot change old output | Retained version inventory plus original versions; deterministic logical comparison |
| A6 Failure/recovery | Interrupt before publish and after immutable output commit/before receipt update; never present partial success. Retry reconciles one run. Back up and successfully restore the company to an approved isolated target with all referenced original/export versions | ENG executor; Pomar/PostgreSQL lease; qualified backup/original/export namespace and restore authority |
| A7 Negative boundaries | Corrupt original, selected unresolved identity/date, inconsistent catalogue/review and suspected economic duplicate refuse frozen publication. Company A caller cannot retrieve/review/export B records or restore A backup through B target/resources; fail before private disclosure | Two synthetic companies/databases and object/export/backup scopes; actual admitted authorization |
| A8 Consumer acceptance | Dreamhuggers installs/consumes the exact product version under its own approved adapter scope and runs the fixture workflow. Its owner records accept/reject, evidence and limitations separately from gate, review, merge and installation | Explicit counterpart disposition, paired consumer coverage, independent review and normal release receipts |

Only after fixture acceptance can a live customer trial be considered under the existing customer authorization. No live record access is supplied here. Rod/accountant feedback on the authored synthetic bundle must be recorded as feedback, not inferred acceptance of software. Fixing private tax/accounting policy is not delegated to the implementation.

## Gates, release and dependency conditions

Before any implementation/extraction: actual adopted direction, joint boundary, rights/helper inventory, finite issued coverage and required dependency checks. Any new PostgreSQL driver/tool/package requires the standing check before install; none is selected or installed by this proposal. Before the corresponding real integration gate: accepted ENG command/toolchain/capacity lease, Pomar databases/roles, scoped original/export storage and successful isolated restore contract. Proposed product `make verify` must be defined in that implementation to cover formatting, lint/type checks, unit and real PostgreSQL integration/refusal/concurrency/recovery acceptance; no existing gate target is asserted today.

Before first PR: actual council/merger/wake listing and exact-head own full gate. Independent source review, Architect signature, normal merger action, installation and Dreamhuggers acceptance remain separate. The concrete dependency register carries named contacts, exact request IDs, required replies and the particular blocked steps. A ready ENG directory, Messenger storage, process name or mock result is not a received lease, reviewer assignment or security acceptance.

Deferred: CRM/sales/contracts, budget/cost allocation machinery, renewals, journal/general ledger, bank evidence/matching/settlement, live Revolut/Connect bank integration, all provider writes, payments/filings, hosted App/Agenda/Controlling business-data interfaces and broad UI/platform replacement. Reporting enrollment continues independently. None is a prerequisite for the isolated receipt workflow.

## Adoption status and next release milestone

External council direction endorsement: received through Rod, scope-limited and explicitly not implementation release. Architect/issuer adoption: requested, no actual adoption record consumed. Dreamhuggers boundary/disposition: requested, with its older written proposal preserved as distinct evidence. Implementation SOW number: **not minted or claimed**. Product source remains README-only at the previous evidence cutoff.

Next observable milestone: one jointly dispositioned design package and a concrete synthetic bundle reviewed by Rod/accountant, followed by a finite actually issued implementation/consumer coverage pair. If counterpart agreement is absent at 2026-10-25T19:47Z, deliver the prepared memo, this proposal and named unresolved owner points rather than claim acceptance or defer the deadline.
