**Created:** 2026-10-30 · **Last-updated:** 2026-10-30 · **Status:** ACTIVE · Revised 17:10Z: authority section added

# Resource-backed execution: capabilities, missing connections and owners

Section 9's first product, assembled by the Architect on 30 Oct 2026 about 17:05Z from the seven owners' rows, each read from code (sources below). Direction: DIRECTION-operator-resource-backed-planning-and-execution-2026-10-30.md, sha256 eaecc8e8. Source existing is not proof of installed; the owners keep that distinction, and so does this map.

## The finding in one paragraph

Every service has a useful piece; nothing joins them. There is no shared work or phase ID across Agenda, Runtime, Controlling and App. A placement planner exists but reserves nothing and has no production caller. No budget or cost value exists anywhere. Above all, no installed actor-free worker can run a phase on ENG-UK: that is why the five-minute test needed a person to start it, and it is the first thing to fix.

## Capability map

| Line in the direction | What exists, from code | What is missing | Limit tag today |
|---|---|---|---|
| **Agenda:** work items, dependencies, calendar projection | Durable store, todo compare-and-swap, history; proposed Runtime and Budget ports | Serve wires both ports Unavailable (server.go:24); no phase, dependency, accepted work period or receipt-based calendar | none |
| **Controlling:** budgets, actuals, variance | Read-only reports (zeoctl, calendar_view.py); Kostenstelle and Kostenträger as a proposed design note | Budget record per work ID; actual-cost reader from receipts; variance causes as fields | monitored, by text only |
| **Scheduler and Runtime:** placement, reservation, admission, dispatch, lifecycle | jobplacement.Select (pure fit, no reservation, no production caller); localci stable request key and receipts; execution store and Coordinator.Recover; buildadmission (durable submit, claim, start, end; still needs a foreground caller); zeo ci worker serve can admit installed Woodpecker workers unattended | Accepted phase to atomic reservation; exclusive claims; automatic dispatch; start-grace failure; successor release. `zeo job run` is synchronous and not isolated, so it is not the route | placement computed, not enforced |
| **Pomar and host workers:** boundaries, limits, checkpoints, cleanup | Manager attempts (POST /v1/attempts, duplicate ID refused, reconcile after loss); VM shape, no direct network and wall-time stop; signed terminal evidence and cleanup | Future reservations; fleet placement; authenticated checkpoint request and acceptance; a Runtime-callable native worker on the host | enforced in the VM: vCPU, memory, network, wall time. Monitored: CPU time, disk, native memory |
| **ZEOconnect:** provider access, spending controls | Broker allowlists with key custody and per-call approval; operator stops; model ledger with caps and replay-safe keys | Nothing in the app calls the ledger; no work or cost tag; no consumption read; live migration state unverified | enforced: Broker, stops. Enforced in source only: model spend. Monitored: provider 429s. Unknown: subscription quotas |
| **ZeoApp:** operator view | Ownership view from the Seats chart behind Connect sessions, with stale and unknown states | Adapter for Agenda, Runtime, Controlling and Connect; a planned-versus-actual view | read-only |

## Implementers

Named by the Architect. The council reads this map for authority and dispatch boundaries; the investigation below is read-only and starts now.

| Owner | Builds | Their estimate, not a date |
|---|---|---|
| zeo-rt, **lead** | Durable phase-to-worker binding, reservation store, automatic dispatch, start-grace reconciliation, successor events, protected install | 30 active minutes for the investigation; the rest unknown until then |
| zeo-rt-sched | Placement and claim policy; earliest-feasible query | 60 minutes for its share of the join |
| pomar | Submit, status and stop boundary for the chosen worker; start, terminal and cleanup evidence; enforced, monitored or estimated tag per limit; checkpoint and stop semantics | 30 minutes for the join; the rest unknown |
| zeoagenda-maintainer | Work and phase IDs and links; calendar projection from receipts | Unmeasured; bounded seam look first |
| zeocontrolling | Budget record, actual-cost reader, variance table | 4 to 8 h of seat time, plus one 420 s ENG-UK window |
| zeoapp | One read-only phase view: planned against actual, conflict decision | 90 to 180 minutes once contracts are pinned; 30-minute fit check before that |
| zeoconnect | Broker reserve and settle keyed by phase | 1.5 days. **Not on the first path** if its task makes no model call. PR 291 stays first |

## First complete path

Section 9's chain: work item, approved budget, feasible reservation, automatic start, terminal receipt, successor release, actual-cost record, calendar update.

**Which phase is an open decision and the investigation's first output.** The operator preferred a blocked release test with a prepared specification, and named ZEOconnect's five-minute test as the failure. Candidates on the table:

| Candidate | For | Against |
|---|---|---|
| ZEOconnect PR 291 gate | His example | Runtime: no installed actor-free interface for its ENG-UK file-source phase. It is also an incident, so it is going ahead by the current route today and may no longer be blocked |
| Pomar's PR-B release test | Real blocked release test, 600 s proposed maximum | Native PostgreSQL consumer; adopted service entry missing |
| Agenda b739 full run | Prepared, real | Full runtime unknown, 3600 s proposed maximum |
| Read-only Ruff-diff phase | Smallest, 900 s maximum under current controls | Calibration, not a blocked release |

The investigation must end with: the chosen phase and why, the exact worker and request and receipt joins, the restart and uncertain-start contract, what must be installed and by whom, and a revised estimate. Deliberately not a promised finish date: a time budget is not proof that an unsolved problem gets solved.

Acceptance stays the operator's eight cases in section 9, shown on a real job and visible in App. Pomar's warning stands: these need real integration runs, not local arithmetic.

## Authority (added 17:10Z after the council's read, ans_3c0799aa)

The first version had no row for who may cause a run. The investigation must answer these before anything builds:

- **B1** Who mints a reservation: requesting and authorising are separate paths, and the authority is something a seat cannot make. Same for budget extensions.
- **B2** A reservation binds one spec by hash: head, tree, wrapper, env, limits. VM and native phases are separate classes; native work is allow-listed by pinned wrapper. Workers hold no GitHub, provider or SSH credentials.
- **B3** Today's manual checks, listed one by one: each becomes a code check at dispatch, or is named as dropped with the Architect's agreement. Otherwise "controls unchanged" cannot be checked.
- **B4** Recheck at dispatch: head, spec, policy, operator stop, freeze, withdrawn approval. A moved head voids the reservation. Operator stops beat everything.
- **B5** Successor release stops at review and deploy gates; it never reaches approval, the merger, an install or a publish. An expired reviewer reservation means late, not approved.
- **Should:** B6 the worker pulls and verifies. B7 receipts seats cannot make, or they count as monitored. B8 the first App cut is read-only; a decision control is an authority path and goes to the council.

The council's view of the first path, from the boundary side only: not PR 291; Ruff-diff is safest but is not a blocked release test; Agenda b739 fits if it needs no credential; Pomar's PR-B needs a native service.

## Rules this map keeps

No new scheduler, calendar or store. Isolation, review and deployment controls are unchanged. Unknown stays unknown: no invented token balances.

## Sources

- zeo-rt-sched: https://github.com/matorclawson/org-zeroemployeeorg/blob/bd2822930998e64361a60e4899e7220bbae5c216/projects/zero-employee/evidence/zeo-rt-sched/sow04-delivery-20261019/delivery-resume-20261023/Resource-backed-map-and-Thought-review-20261030T162419Z/SCHEDULER-RESOURCE-BACKED-MAP.md
- zeo-rt: https://github.com/matorclawson/org-zeroemployeeorg/blob/f1c2cf3f0e8f92de9a25a577a8e34e5d1873daa7/projects/zero-employee/migration/cleanup-receiving-20261025-2150/Resource-backed-execution-Runtime-map-20261030/RUNTIME-ROW.md
- zeoagenda: https://github.com/rodriveracom/org-zeroemployeeorg/blob/6f9be1b271db6ce08ee3640830aace13361ff39d/projects/zeoagenda/evidence/zeoagenda/adviser-checkpoint-20261023/RESOURCE-BACKED-PLANNING-AGENDA-MAP-20261030-v2.md
- zeocontrolling: https://github.com/matorclawson/org-zeroemployeeorg/blob/9d48ec52b4fd718692c4e52c21b35b72ab618d7a/projects/zeocontrolling/evidence/checkpoint/tooling/RESOURCE-MAP-ROW-CONTROLLING-20261030.md
- pomar: https://github.com/rodriveracom/org-zeroemployeeorg/blob/c12b98677368f44c319a4baa69fc0c2093884322/projects/pomar/evidence/pomar/pg-priority-plan-20261029/RESOURCE-BACKED-POMAR-WORKER-MAP-20261030.md
- zeoconnect: mail msg-zeoconnect-rbp-map-row-zeoconnect-20261030. zeoapp: mail ans_3f0446071fb41fb7.
- All seven rows were read in full from their mail bodies or summaries. The Architect did not re-verify the code citations; the council may sample them.
