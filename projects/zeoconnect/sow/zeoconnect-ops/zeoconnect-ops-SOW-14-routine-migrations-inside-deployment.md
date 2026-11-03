---
created: "2026-10-18"
done_when: Exact-release CD migration consumer passes non-superuser transactional qualification and recovery/freshness/refusal cases; independently reviewed owner receiving proves failure stops rollout with old app serving and complete actionable report.
genre: sow
issue_first: true
lifecycle: DESIGN-MEMO
"n": 14
next_three_acts:
  - Receive issued identity and preserve predecessor-parked note and unfinished originals
  - Agree exact owner interfaces and bounded implementation under decisions v3
  - Qualify exact source head and obtain independent review before separate receiving
project: zeoconnect
requested_by: operator directive Architect msg-architect-arch-dec3-mints-20261018 decisions v3
restaufwand: 4
restaufwand_unit: owner_contract_source_qualification_review_receiving_stages
schema_rev: 17
sow: zeoconnect-ops
sow_repo: matorclawson/org-zeroemployeeorg
status: DESIGN
updated: "2026-10-18"
work_repo: same-as-sow_repo
your_next: Receive14 plus predecessor-parked note, agree exact migration-test/destructive-detector/recovery contracts, implement consumer-only slice and obtain isolated gate and review before production adoption.
---

# zeoconnect-ops-SOW-14 — Routine migrations inside deployment

sow: zeoconnect-ops-SOW-14

Architect msg-architect-arch-dec3-mints-20261018 assigns decisions-v3 section2. Actual sole issuer reserved n14,reserved=true after13; no duplicate11/12 consumer/feed identity. Owner starts on issued14 plus its predecessor-parked note, preserving11/12/13 unfinished receiving/feed/backup obligations and immutable originals. DESIGN is work phase, not a live registry/admission claim.

One work repository is the reporting/scripts corpus, matorclawson/org-zeroemployeeorg upstream rodriveracom/org-zeroemployeeorg ID1271719396. Scope projects/zeoconnect/scripts/zeoconnect-ops/ and exact associated SOW/evidence. Product migration test/destructive detector belongs to zeoconnect in its own repository/SOW; this assignment does not edit that second repo. Existing ops11 CD and ops12 signed-feed/expiry boundaries remain; coordinate rather than duplicate or silently deploy them.

Implement routine release migrations in CD only AFTER all three exact-release prerequisites: production-equivalent NON-SUPERUSER migration test passes at that commit; a VERIFIED recovery point is taken (Storage Box backup when actually available, otherwise the same existing data export v12 uses); and freshness check passes. Agree exact test/result/detector/recovery/freshness input schemas and target release/DB identity with owner. Missing/unverified/unavailable prerequisites fail closed, never become a success based on a label or stale report. No speculative backup installation or invented freshness interval.

Operator-decision exceptions remain explicit: intentional data destruction including DROP TABLE/COLUMN, TRUNCATE, DELETE existing rows or lossy type changes; changes outside approved release scope; auth/security-role changes widening access; any migration not executable in one transaction. Preserve detector's exact statement/scope checks and refusal, no lexical guess or generic waiver in consumer. Exception requires the operator's specific decision through Architect; never auto-apply from this SOW.

On migration failure stop rollout, keep old app serving, and durably report full error, failing statement, migrations applied and exact verified recovery point. Retain report through approved protected storage; redact secrets in public summaries while preserving actionable original in owned custody. Never expose credentials through logs or automatically retry an uncertain application. Bind transaction/completion/readback to exact release; agree replay/concurrent rollout, freshness/recovery failure and unknown outcome handling with existing consumer authority. Do not start another claim/journal writer.

Qualify with meaningful isolated fixtures: exact non-superuser privileges, successful transactional migration, rollback/failure keeps old app, missing/stale/wrong-commit test/recovery, each destructive/security/scope/nontransactional exception, concurrency/replay/unknown outcome and complete failure report. Exact committed-head full gates/normal hooks/independent specialist Council review before separately approved installation/adoption. No DB/export/backup/restore/migration/CD run, production credential, role change, install or service action occurs by minting. Every source commit/PR first line sow: zeoconnect-ops-SOW-14; canonical carry and owner receiving remain separate.
