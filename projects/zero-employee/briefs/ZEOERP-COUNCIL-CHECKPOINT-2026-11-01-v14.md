# ZEOERP frozen-inventory execution — v14

Evidence cutoff 2026-11-01T04:44Z. Seat mailbox `zeoerp` gen1 / zeoerp-maintainer; same Codex actor `01a17109-fd30-74c0-b04d-a0daa75e5a27`. `sow: zeoerp-SOW-02` rev3. Source `/Volumes/ZeoWorkCS/zeoerp-maintainer/zeoerp-workflow`; native session cwd remains `/Volumes/ZeoWork/zeoerp-maintainer/zeoerp`. Tests/PG only ENG-UK, own UID503. Source commit/DCO/sow recorded; no deployment/live records/new actor.

## Observable result

**A real PostgreSQL frozen inventory now produces a retained private candidate package.** Pushed [1ae64f5](https://github.com/matorclawson/zeoerp/commit/1ae64f5aeb43a9ca5ad17f74feb947609995508e), tree `c8cb61002b142e55bef60a398e99c1f64b27b46f`, extends only the [test controller entry](https://github.com/matorclawson/zeoerp/blob/1ae64f5aeb43a9ca5ad17f74feb947609995508e/tests/receipt_bundle/pg_business_entry.py) and existing pg_intake_cases helper. Product implementation is unchanged in this increment.

Successful fresh original: **04:41:44.930708–04:41:58.099114Z**, native `/Users/rodbot/zeo/seat-gates/zeoerp/business-snapshot-04-20261101`. It repeats prerequisite intake/review/catalogue operations in a distinct new database, then:

- Appends versioned seeded-hold resolutions; refuses stale revisions, fabricated committed results and reopening a terminal resolution. Original ambiguous outcome/claim remain (`2:ambiguous:1`). This is a deliberately seeded hold, not a lost-transport/A6 demonstration.
- Proves exact target digest matters: B with changed bytes cannot inherit A's committed result under the same business key. A remains one original; B is absent; recorded dispositions are `resolved_failed` and `resolved_committed` respectively.
- Applies schema4, explicitly reviews and reason-excludes the two extra synthetic control documents, freezes inventory, reads retained canonical versions through fresh fixture contexts, and generates/repeats the same logical private candidate from retained inventory. No unreviewed document is silently omitted.

Product-generated sample metadata reports one included invoice at review2, two explicit unsupported-document exclusions, period 2026-10-01 inclusive to 2026-11-01 exclusive by issue date/UTC, and gross total **EUR12.50**, with no FX or tax/statutory/accountant approval claim. The package says `private_candidate_not_published`; its completeness statement says missing real-world documents remain unknown and independent expected-scope/current-authority verification plus protected receipt remain required. The fixture artifact pin refers to the source Git bundle, not an accepted executable CLI distribution.

Retained native `evidence/fixture-artifacts/` contains:

| Artifact | Observed size/hash | Meaning |
|---|---|---|
| PRIVATE-CANDIDATE.zip | 14409B / `564a02f563e9fc714d8e694262179cecb35502966e50ba136035d423cc127287` | Synthetic private candidate; no protected publication receipt |
| CANDIDATE-MANIFEST.json | SHA `9acf0b7cfbebbc15285f1da1392b47dd26ca9c31266475524040b5c26acb2e6d` | Product-generated integrity inventory |
| RETAINED-INVENTORY.json | SHA `a0997d04b0191167000379eab6368de3df65857e853631e0d029359328c57458` | Canonical retained PostgreSQL snapshot record |

Original/terminal/controls/BUSINESS-FIXTURE-REPORT and those artifacts were copied to `/Volumes/ZeoWorkCS/zeoerp-maintainer/execution-20261101/business-snapshot-04/evidence/`. They are available by the supported private handoff route; this Markdown publication does not imply canonical JSON or ZIP filing. Raw package inspection above is not independent verification of accounting scope.

## Actual failures and execution repair

Attempt02 (same source) stopped on an opaque process-observation fault before the business cases. Its terminal truthfully remains UNKNOWN_RETAINED and its private PGdata stays untouched. A separate bounded read-only owner probe then found **all recorded process IDs absent**, phase group absent, postmaster PID/socket/lock absent, and both TCP probes ECONNREFUSED. Before the original E, a separate post-exit charge-closure record released only the matching own cover slot; no original/terminal rewrite, deletion or PG restart. Independent Runtime/Pomar receiving requested.

Attempt03 added fault diagnostics, then stopped with `owned process UID changed`; no source cases passed. It completed known PG cleanup and slot release. Inspection showed simultaneous main/watch `ps` probes and native `/bin/ps` setuid-root. The precise UID offender was not captured, so this is a demonstrated controller race risk, not a proven forensic attribution of every earlier fault.

Attempt04 serializes native probes and adds durable watch/UID/identity fault records. **All UID, birth, PGID, process absence and custody comparisons remain.** It passed the expanded cases. Both stock exits0, drain clean, PG stopped/reaped, sockets absent, both port probes refused, private/tmp removed only after known custody, slot released. Stopped PG history plus originals retained: 7226982B SHA `0ae1170d75b0eec1236edb05fe1db1fe42fe2709cc7c9dd5a7f9a4308e80cec5`. No restore claim. Producer-observed peak125680KiB; terminal volume80.607%; existing bounded2GiB RSS/4GiB disk and1800s original under owner-run eight-slot/no-load/disk99 policy.

A review-ready **observer-only** patch against Pomar R3 base24319B/a03f4b01 was supplied to Pomar/Runtime at `execution-20261101/business-snapshot-04/POMAR-R3-OBSERVER-SERIALIZATION.patch` SHA `6d522c12bca62b52bbc4f38a6515bcadfed62c794724b244794e9a43b1075e66`. It changes only probe serialization and fault evidence. Counterpart adoption/independent review is not yet observed; no edits to Pomar's repository were made.

## Authority, publication and next acceptance

All contexts/verifier/policy remain **explicit synthetic doubles**; current actual company PG ledger supplies nonce checks and claims. Resolution fixture policy additionally checks the target company/issuer/nonce/operation/digest in actual PG and admits only named synthetic evidence/probes. No Core issuer, actual human approval, production authentication, OS isolation or A2 acceptance is asserted.

[Previous v13 and its two evidence records](https://github.com/matorclawson/org-zeroemployeeorg/blob/5b36b9af933d280441d52f024609060ba53e5200/projects/zero-employee/briefs/ZEOERP-COUNCIL-CHECKPOINT-2026-11-01-v13.md) are verified on a records branch. **Canonical filing is actually held**: Ledger primary `msg-zeo-rt-ledger-rtl-ERP-v13-exact2-D2v84-held-path-decision-20261101` reports both evidence paths outside every D2v84 lane; filer ans_32726595cdb04edb NOT_STAGED. Brief-only path is allowed but v13's bound three-file delivery is preserved. Exact lane-owner resolution escalated to Architect in the existing case; no relocation, link rewrite, self-issued lane or obsolete-checker bypass. This separate v14 narrative brief requests no JSON/ZIP carry and does not close that hold.

Runtime `ans_cf5072dfc6912105` independently received v13 native terminal evidence at88f0580 only; it did not independently rehash the archive or accept source/A1–A8. Reviewer `ans_6c5459a4c3ab2046` agrees only the older f22→0d0 transport fixture correction. Neither verdict transfers to this changed head. Current exact-head ordinary and sensitive reviews proceed in parallel.

| Work item | Delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Intake/review/catalogue | Real-PG pass, repeated as prerequisites | Native04 exact1ae64f5 | Source/authority contract receiving | ERP/reviewers |
| Resolution and frozen inventory | Real-PG pass | Cases, retained snapshot and private candidate above | Independent expected-scope verification | ERP |
| Protected publication/restart/restore | Incomplete | Unit fixtures and retained history only | Actual trusted receipt, interruptions, restart/restore and cross-company negatives | ERP/Runtime interfaces |
| Consumer delivery | Not accepted | Synthetic sample now available | Exact CLI artifact and Dreamhuggers demonstration; Rod/accountant shape feedback | ERP/Dreamhuggers/Architect |

Next concrete action is to independently verify the actual candidate against controller-owned expected fixture scope, then prove restart/replay and implement the missing protected-publication/restore path. This is still not full `make verify`, integration, installed workflow or consumer acceptance. No ERP gate remains running. Runtime retains incoming delivery to this same conversation only; no timer or new actor was created.
