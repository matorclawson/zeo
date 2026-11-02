---
branch: zeoconnect-ops/records-20261012
created: "2026-10-18"
done_when: Independent reviewed backup design inventories every Supabase database and ZeoWork evidence source; binds consistent export, age encryption before upload, nightly product verb, 7 daily plus 4 weekly retention and isolated restore-test acceptance without claiming implementation or backup execution
genre: sow
issue_first: true
lifecycle: DESIGN-MEMO
"n": 13
next_three_acts:
  - After the operator page is delivered inventory every Supabase database and evidence backup owner with source and recovery requirements, without reading secrets
  - Draft the age-before-upload nightly product-verb design with seven daily and four weekly retention and a bounded isolated restore-test plan
  - Obtain independent review of exact design and unresolved owner/dependency/custody decisions before implementation or schedule installation
project: zeoconnect
requested_by: operator directive Architect msg-architect-arch-ops-sow12-and-backup-sow-20261018 and DECISION-operator-priorities-and-backup-v1-2026-10-18
restaufwand: 3
restaufwand_unit: provisional_inventory_design_and_independent_review_stages
schema_rev: 17
sow: zeoconnect-ops
sow_repo: matorclawson/org-zeroemployeeorg
status: HELD
updated: "2026-10-18"
work_repo: same-as-sow_repo
---

# zeoconnect-ops-SOW-13: nightly encrypted Storage Box backup design

Actual installed sole issuer reserved n13 exclusively; original reserved=true receipt is retained in Runtime735 evidence. Exact future owner commit/PR line: sow: zeoconnect-ops-SOW-13. Architect assignment msg-architect-arch-ops-sow12-and-backup-sow-20261018 and DECISION-operator-priorities-and-backup-v1-2026-10-18 authorize DESIGN, not a new backup service, schedule install, credential transfer or database operation by minting. Reporting/design home is matorclawson/org-zeroemployeeorg (canonical upstream rodriveracom/org-zeroemployeeorg), projectzeoconnect, one work_repo same-as-sow_repo. Any later product source in another repository requires its own owner/SOW.

**Sequencing:** retain existing ACTIVE SOW-11 unchanged until the operator page is delivered. SOW-12 is separately PROGRESS preparation for the deadline-bound Pomar signed-feed switch before2026-10-26, with all expiry and consumer holds intact. This new backup design is HELD for that page/owner scheduling, consistent with the already assigned after-v12 design sequence; not a simultaneous ACTIVE assignment, predecessor parking, completed feed switch or fabricated registry transition. Owner records the actual page-delivery milestone and later transitions. The provisional effort3 is a design-coverage estimate, not an owner operational commitment.

The operator has provisioned Hetzner BX11 #676329, zeo-backup-fsn1-01 (FSN1-BX2349),1TB. Existing destination metadata: u694405.your-storagebox.de, account u694405, SSH23, named key reference zeoconnect-admin-matormini. These are decision-record references only: no secret/private key is read, copied, repasted or placed in the design. Use established operator/owner custody and exact action-specific authority. Supabase paid plan and a migration-off-Supabase study were explicitly not selected.

Deliver one independent-reviewable design covering:

1. **Complete inventory and consistent source.** Name every current Supabase database, its accountable owner, approved export entry, relevant schemas/objects/roles required for restoration, consistency/completeness validation and bounded size/duration assumptions. Inventory may expose UNKNOWN sources; do not declare all databases backed up from a partial list. Include the nightly encrypted backup of /Volumes/ZeoWork/zeo-evidence as the decision's second safety net, while Architect/Council records are still filed canonically in org on the day written. Database export and evidence collection remain separately authorized future acts; no production dump or secret read is implied here.
2. **Encrypt before upload.** Design age-encrypted artifacts before any Storage Box transfer, with independent recipient/public identity metadata, protected decrypt-key custody, integrity hashes, manifests, minimal temporary/plaintext handling, failure cleanup and restore-key availability. Source logs/manifests must not contain secret values or raw database contents. If age or a supported exporter is not retained/adopted, name the exact dependency/preparation decision; do not install a new tool or create a new key under this reservation.
3. **Nightly product verb.** Specify one bounded owner-facing backup verb with idempotent attempt identity, honest partial/failed states, concurrency/overlap rules, existing scheduling/credential route, retry policy, health observation and missed-run escalation. Name the timezone/run window and owner in the reviewed design; do not invent an already active nightly trigger or build a new scheduling service. Remote destination validation, host identity, capacity budgets and action-specific least scope must precede any later transfer.
4. **Retention.** Exactly seven daily plus four weekly recovery points, with explicit tier/promotion/count semantics, completeness-before-retirement and no deletion of the last proven usable recovery point. Bound the1TB capacity and handling of incomplete/interrupted uploads; distinguish expiry of a restore point from authorization to delete database/source/evidence data. This is a retention design, not permission to delete existing backups or unknown remote objects.
5. **Restore-test plan and acceptance.** A bounded isolated restore of a selected completed encrypted backup into an owned disposable target, decrypt/hash/manifest verification, schema/data/roles/integrity checks appropriate to the real inventory, reproducible logs and an owner-reviewed recovery objective. No production overwrite or claim that a restore test already passed. State missing inventory, tool, credential, venue or capacity bindings explicitly. Design acceptance is independent review of this complete plan; later implementation and a successful actual restore must be recorded separately before operational acceptance.

Stopping predicate: source-linked inventory, exact encrypted artifact/retention/product-verb contracts, recovery-test procedure, custody/owner/dependency matrix and explicit unresolved decisions have an independent reviewed design verdict. No operational SHIPPED claim follows from an issued SOW, diagram or configuration proposal. Existing delivery/review/merge/owner authority is unchanged; Runtime does not accept its own design. Obtain a separate implementation/adoption assignment if source spans a different repo or effects go beyond this design.
