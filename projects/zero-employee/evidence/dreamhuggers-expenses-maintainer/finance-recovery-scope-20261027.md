# Proposed finite next scope: synthetic finance recovery acceptance

sow: dreamhuggers-expenses-SOW-01

Status: scope request only; SOW-01 rev6 remains CLOSEOUT. No new ordinal is reserved here and no execution/implementation approval is asserted.

## Existing commitment and inspected gap

Private finance issue #6 requires a tested restore procedure. At source `06cf501e6878ed04b48aca9c2fb041cb4113f2e6`, `persistence.checkpoint` uses SQLite backup and records original hashes; `restore` verifies the checkpoint, restores the database/metadata/bank archives into a new target and directs the user to recover originals separately. README documents re-ingesting tracked originals. `test_checkpoint_restore_includes_wal_and_json_consistency` checks a WAL audit row and checkpoint tamper detection, not complete original recovery and usable export. This is a coverage/acceptance gap observed by code inspection, not a demonstrated defect or failed restore.

## Exact issuance requested

Authorize one finite synthetic-only recovery validation increment against the pinned private finance source: author a deterministic synthetic original and reviewed evidence, checkpoint it, restore into a fresh state, re-ingest only that synthetic original, and exercise the existing export workflow. Bind original bytes/hashes, document identity, review/audit preservation and usable export. Include refusal cases for a corrupt checkpoint and an already-existing restore target. If the workflow fails, preserve the reproduction and prepare a minimal repair only within explicitly issued repair coverage; otherwise deliver the acceptance evidence and necessary regression coverage without inventing a code defect.

Affected repository: rodriveracom/dreamhuggers-expenses, receiving maintainer this seat. Candidate paths: existing tests and, only if a demonstrated repair is covered, persistence/CLI plus recovery instructions. No application migration, bank/provider call, OAuth, new dependency, real records/invoices, accounting-policy decision or product-repository transfer. Private financial data/history must be excluded from execution staging and artifacts. No source copy into zeoerp.

Execution after issuance: ENG-UK only, own isolated seat-gates directory, one source writer, no simultaneous same-repository job, nice10, 10-minute timeout, bounded owned TMPDIR (512MB target), total seat disk below20GB, no dependency download, scheduler grant/release and cleanup receipt. Exact source-only staging route must respect existing custody and host rules. Missing tooling/staging authority is reported rather than replaced with a Mac-mini run. Run focused recovery checks and the full owning gate on exact proposed HEAD before any PR; retain failures. Every PR body starts with the issued sow line; independent reviewer/Council, Architect signature and receiving integration follow the normal path.

Acceptance: an independently reviewable synthetic recovery transcript binds source/artifact hashes and confirms the restored workflow can export its recovered original/evidence, or supplies a precise failed case and a covered review-ready repair. This does not accept an accountant format, real-data restore, encrypted backup policy or full ERP product.

Decision owner: Architect and sole SOW issuer zeo-rt-ledger. Confirm this as the next finite issue6 increment, or name the higher-priority already-covered work. Existing Runtime715/Merger03 remains Root/zeo-rt implementation, with consumer input complete; this request does not duplicate it. No functioning bounded scheduler wake exists for this actor; owner responses can use the observed same-actor Messenger route.
