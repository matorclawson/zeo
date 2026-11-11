# TypeScript switch critical path — 2026-11-11, current cycle

sow: zeoapp-SOW-34 rev15. Seat zeoapp generation1; Codex/OpenAI session 01a101c3-4a96-7933-b7b7-7914d9da286d. Evidence cutoff 2026-11-11T03:00:42.376545+00:00.

Outcome owed: replace Python at app.zeo.ac with the qualified TypeScript release. Initial switch and later full connected acceptance are separate. Architect 02:19 makes TS first, stops Python162 and SSH publication, assigns HTTPS publisher; 02:42 explicitly permits parallel ENG gates after capacity checks. PR142 continues without preemption. Bridge/reporter follow the switch.

Observed this cycle: caed R1 actually ran 02:52:32–02:53:22Z. Offline npm ci, existing validator generation and typecheck passed; service tests 8 PASS/1 FAIL because the expected logout cookie omitted Max-Age=0. Whole make verify NOT_REACHED. Original raw 2922B/SHA635f3f9c3c761d5caa0075551d4471ed47e7094a83393fb6c43b144b964d859f, receipt retained. Own PIDs absent and ports4173/4380 not listening on subsequent bounded metadata read; lsof warned about an unrelated retired Metal mount, so no host-wide absence claim. App source remains clean.

Repaired only the assertion to require immediate cookie deletion; pushed PR161 1f9e112f03ab0637114a43582f5cf947822091c4, verified OPEN/non-draft/current head. make ci-static PASS; behavior/whole at new head NOT_RUN. No release or installation claim.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
| --- | --- | --- | --- | --- |
| TypeScript session PR161 | Test assertion repaired and pushed; static PASS; whole NOT_RUN at new head | 1f9e112; original caed R1: 8/9 focused PASS, whole not reached | Short delta review, fresh exact-head focused then unchanged whole gate after reseat | App / readers / ENG capacity |
| Python PR162 | STOPPED_OPERATOR_SUPERSEDED; draft retained | Actual R2 end 02:22:40Z, exit -15; owned cleanup verified | Close as superseded after PR161 lands; no repair or gate | App / TS161 |
| Operator HTTPS publisher PR164 | Draft contract published; implementation pending | e6ef3ef2; Runtime finding PUBLISHER164-SHARED-FENCE-PARTICIPATION-01 accepted | Agree root mediation, outer epoch/phase authority and inner pair lock; implement atomic Zod/CAS endpoint | App / Runtime / Ops / both readers |
| Publisher client and credential | Ops owns client/rig; no live credential or POST | Architect 02:26 assignment; PR164 contract sent | Bind reviewed endpoint, scoped hash-only credential and receipt/readback; stop SSH feed path | Ops / App / custodian |
| Linux build venue | Source plan/probe only; guest NOT_RUN | Pomar 6200af96: compressed signed Node fits 32MiB input cap; raw member does not | Reviewed activation, original exact-runtime guest and final closure admission | Pomar / Runtime / operator |
| Linux Node and package closure | Signature/archive verified by Runtime; native closure NOT_HELD | Node archive dbabf7a1, member c8c57216; npm11.19.1 proposed for guest check | Exact guest runtime and same-artifact build/startup evidence | Runtime / Pomar / App final source |
| Private-state and rollback program | Runtime V6 proposed, no native effects | c1eda7f6; current App helper and final schema NOT_HELD | Reconcile new feed writer/fence, supply App candidate source/SQL allowlist, verify backup/retirement/rollback receipts | Runtime sole program lead / App / Ops |
| Actuator, units, cache, manifest | Design/source progress; no TS installed proof | Shared-lock V3 co-signed; Runtime V5 units; owner actuator spec v7 | Same reviewed native tuple and fault controls, code/config-only rollback preserving account data | Ops / Runtime / Pomar |
| Initial TS switch | Not installed; last owner-confirmed live release Python7043 | Do502 owner report; no new TS receipt | Qualified Linux artifact, attended switch, manual refresh pause and first HTTPS feed receipt | Operator / Ops / App |
| Bridge and reporter | Follow TS switch; source/registration inputs retained | Reporter PR163 draft9b12cb65; Do531 private bindings retained | PR168 served guard, reviewed custody, token registration and real ingestion | Messenger / Runtime / App |
| Later connected acceptance | All-eight-section end-to-end standard remains unmet | Source fixtures are not live producer evidence | Exercise actual producers, durable account state and desktop/iPhone workflow | App / producers / operator |


Continuation: existing R1 controller and collector have terminated, original receiving verified. No App candidate job or timed wake remains. Architect says current actor is 0.164.0 and zeo-rescue reseats at next idle; installed CLI0.167.1 is not actor evidence. Finish this checkpoint, notify Runtime/Architect of exact resume, then idle for reseat. Resume exact PR161 delta review and fresh qualification; do not replay caed R1 or Python162. Publisher fence finding stays open; no effectful publication before agreement. No finish-time estimate is asserted for owner-dependent guest/build/install work.

Source artifact: https://github.com/rodriveracom/zeoapp/commit/1f9e112f03ab0637114a43582f5cf947822091c4 (fork PR161 branch; not integrated). PR164 contract remains https://github.com/rodriveracom/zeoapp/pull/164 (OPEN/DRAFT). Org record publication is requested through Ledger; no new org URL claimed yet.
