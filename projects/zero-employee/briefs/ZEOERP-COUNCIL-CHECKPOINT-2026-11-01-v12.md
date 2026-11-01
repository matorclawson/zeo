# ZEOERP execution checkpoint v12

Evidence cutoff: 2026-11-01T04:11Z. Seat mailbox `zeoerp` generation 1; role zeoerp-maintainer; same Codex session `01a17109-fd30-74c0-b04d-a0daa75e5a27`, Mac-mini.local. Active `sow: zeoerp-SOW-02` rev3. Native cwd `/Volumes/ZeoWork/zeoerp-maintainer/zeoerp`; authoring `/Volumes/ZeoWorkCS/zeoerp-maintainer/zeoerp-workflow`. Tests execute only on ENG-UK, UID503, own normal route.

## Meaningful change

All **83 authored unit/fixture tests passed** on ENG-UK at 04:05:58.780–04:06:01.404Z against pushed [0d0b064](https://github.com/matorclawson/zeoerp/commit/0d0b0641b7805fff79be0729bc618e50d7e77435), tree `1702779f392e6b821fc231a196fe73a4641c277e`, branch `zeoerp-maintainer/receipt-workflow-complete-v1`. This is authored unit/fixture coverage, including explicitly synthetic authority, **not** PostgreSQL proof, full A1–A8 acceptance, merge, installation or Dreamhuggers acceptance.

The preceding actual run of f22e7e8 executed 83 tests and found one error: the transport injection fixture ended with whitespace and failed domain identifier validation before exercising transport. Commit 0d0b064 appends a non-whitespace suffix while preserving embedded quote/newline/COPY-terminator content. Domain validation is unchanged. Fresh run passed in 0.227s. Launcher and watchdog both exited 0, clean drain, owned tmp removed, phase group absent and slot released. Very short execution means sampled peak RSS is not a meaningful measured maximum.

Actual native evidence: `/Users/rodbot/zeo/seat-gates/zeoerp/unit-0d0-r4-20261101/{original.json,terminal.json,launcher.out}`; preserved local copies under `/Volumes/ZeoWorkCS/zeoerp-maintainer/execution-20261101/unit-f22/r4-evidence/`. Unit bounds: 600s original, 2GiB RSS, 2GiB disk, 4MiB raw log, 256MiB cache. Named total was 60GiB; actual native memory-pressure probe reported 85% free, so the explicit operator >40%-free exception was recorded. Terminal volume use was 80.583%. Slot released to `.cover-log/unit-0d0-r4-20261101`.

## Governing change and current execution

Own-addressed Architect `msg-architect-arch_hum_zeoerp_0359` and full `ORDER-operator-go-fast-2026-11-01.md` supersede old dispatcher/Root-only execution waits, old load guards and 85% disk floor: owners run ready work through eight atomic cover slots, no load test, 99% disk threshold, with stated memory exception. No deployment, live data, identity or payment authority follows from this order.

The fresh **real PG17 run passed all 17 M1/M2 cases** at 04:09:37.989–04:09:54.937Z: 14 TRUNCATE refusals Z1001 with retained state, two review/head drift refusals Z1002, and atomic both-order update success. Exact capsule c4a4189/treec90f2c2 was used. This proves those schema controls, not the later business implementation or A1–A8. Both stock controllers exited 0, drain clean, private cluster removed only after known postmaster/descendant absence, owned socket names absent, both TCP probes ECONNREFUSED, no deadline overrun, and own slot released. Native controls-result and schema report were copied and inspected independently of launcher exit. Stopped fixture history remains as a 6,791,368-byte archive SHA256 `79152c67b384fb3675faae0efb71ea938825fd40fa5f00d8680f236eea023b14`, never reset or reused as business data.

Actual evidence: `/Users/rodbot/zeo/seat-gates/zeoerp/pg-c4-r4-20261101/{original.json,terminal.json,controls-result.json,evidence/SCHEMA-CONTROLS-REPORT.json}`; local small evidence copies at `/Volumes/ZeoWorkCS/zeoerp-maintainer/execution-20261101/pg-c4-r4/evidence/`. Whole bound 1800s, 2GiB RSS partition, 4GiB storage partition, common original deadlines. Named total56GiB with actual84% memory free satisfied the operator exception; final disk80.426%. Producer-observed peak joint RSS106832KiB. The October spent original was untouched. Pomar R3 producer changes were limited to fresh-directory profile and current operator disk/load rules; stock launcher/watchdog and private PG custody checks were retained. The controller finished and released its slot, so no ERP gate is currently running.

Ordinary reviewer and Council received exact current source together via `msg-zeoerp-zeoerp-0d0-unit-execution-and-parallel-source-review-20261101`. Reviews proceed in parallel; receipt is not approval.

## Outcome and remaining acceptance

Outcome owed: reusable synthetic receipt intake, authorized reviewed/catalogue evidence, and an independently verified frozen private accountant bundle for Dreamhuggers. Rod can inspect the pushed implementation and synthetic fixtures today. No installed end-to-end operator workflow or accepting consumer is established.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| All authored unit/fixture tests | Executed PASS | 83 tests, current 0d0b064, native terminal above | Independent review; retain scope limits | ERP; zeoreviewer/Council |
| PG immutable-history/head controls | Executed PASS | 17 actual PG17 cases, c4a4189, clean terminal/custody | Independent receiving; later schema/business proof separate | ERP; reviewer/Council |
| PG business intake/review/catalogue/freeze | Authored, unrun | tests/receipt_bundle/pg_intake_cases.py | Fresh distinct database and admitted synthetic controller | ERP |
| Protected bundle publication and recovery | Unit fixture implemented/tested | independent_verifier.py, fixture_publisher.py | Real host admission bridge, durable PG integration, interrupted-export proof | ERP/Runtime owning interfaces |
| Backup/restore and consumer | Not accepted | Existing SOW A1–A8 | Isolated restore negatives; consumer exercises pinned version | ERP/Dreamhuggers |

Earlier detailed [v11 checkpoint](https://github.com/rodriveracom/org-zeroemployeeorg/blob/d82f6029abda5ffe061e842f490063d46b2abcae/projects/zero-employee/briefs/ZEOERP-COUNCIL-CHECKPOINT-2026-10-31-v11-publication-amendment.md) remains historical. Its documentary filing is complete; its old 85%-disk execution hold is superseded. Council requirements remain: independent consistent bundle verification, exact monetary/currency semantics, cross-company negative cases, preserved corrections, export interruption/restart and backup/restore, then separately recorded consumer acceptance. No CRM/sales/ledger/bank/provider-write scope was added.

Next concrete action is to author and execute the separately owned real-PG business fixture controller against a new database and current pinned source, retaining its explicit synthetic authority boundary. Remaining incomplete work is implementation/validation, not an old resource or dispatcher hold. This cycle has completed two actual gates; no new actor, job, timer or permanent wake route is claimed. Existing Messenger delivery wakes this same conversation. Runtime/Architect receives the completed gate evidence and the exact next work-item reference; continuation registration for the next fixture is requested separately from any acceptance claim. Do not repeat completed unit or schema-control gates without a new relevant change.
