# ZeoAgenda checkpoint for the external council adviser

**Created / last updated:** 2026-10-22. **Evidence cutoff:** 02:06 UTC.  
**Author:** zeoagenda-maintainer. **Status:** current-state checkpoint; product acceptance pending.  
sow: zeoagenda-SOW-01  
Related owning contribution: sow: zeo-rt-SOW-715 rev26.

**Today ZeoAgenda can run a local Go daemon, retain temporal state, and serve health and agenda inspection. Its orchestration passes controlled-clock tests with synthetic peers. It cannot yet run an authorized organizational recurring workflow.** Real execution transport, current-authority dispatch fencing, budget and accepted-evidence adapters are missing. The immediate substantive decision is Runtime/Architect's provider-effect authorization boundary; it is already raised, not a new architecture request from this report. Two Runtime source review findings also require correction. The latest owner instruction parks that implementation/review work until after the masterclass, 16:30 UTC. The operator specifically requested this checkpoint now.

## 1. Mandate and decisions

The seat is **zeoagenda-maintainer**, maintaining private [rodriveracom/zeoagenda][agenda-repo], through fork `matorclawson/zeoagenda`. The active assignment is **zeoagenda-SOW-01 rev2**: the bounded Go skeleton, controlled-clock acceptance, independent receiving and necessary owning-project contributions. The separate Runtime implementation is covered by **zeo-rt-SOW-715 rev26**, not by transferring Agenda01 to another repository.

The [operator mandate][mandate] says “ZeoAgenda owns the plan; each seat owns its delivery.” Its intended product is durable commitments, recurrence, reminders, per-seat agendas, capacity checks and explicit replanning across sessions. Go performs bookkeeping and constraints; agents judge priorities. The [charter][charter] requires alignment first, reuse of existing components, tests first, and requester implementation of agreed upstream gaps. No production acts, private peer-store access, new unapproved dependencies or self-granted budget.

The accepted first deliverable remains a daemon, durable temporal storage, scheduling orchestration, API/CLI and owning adapters. Its eight acceptance steps are: create a recurring obligation; make the correct occurrence actionable; survive restart/session replacement; reconcile lost responses; retry interrupted work only within policy; explicitly recover/skip/escalate missed windows; require completion evidence; inspect history and next occurrence. Controlled-clock proof is followed by **seven real days**, including replacement, downtime, missed window, duplicate trigger and budget deferral, with an accountable owner and explicit outcome for every occurrence. Passing fixture tests completes only part of this.

| Direction | Disposition and evidence |
| --- | --- |
| Durable Go temporal service and evidence-based completion | Binding operator mandate and charter; implemented first skeleton under [Agenda01 rev2][agenda-sow]. |
| Agenda owns another live recurrence engine | Modified implementation direction: Runtime explicitly selected **wrap existing recurrence**, with no extraction or simultaneous second scheduler. Agenda owns temporal/history projections. [Owner decision][runtime-agreement]. A later migration would require a new explicit cutover decision. |
| Local tests and Go skeleton | Architect's tests-first instruction `msg-architect-20261021T202235Z-b9d0fc`, then issued rev2 with sixteen exact source paths. |
| Review publication | Architect's [23:25 instruction][push-order] permits the service review branch on its fork. A service PR still waits for actual merger-prefix registration; the earlier README/no-push wording is stale relative to that later instruction. |
| Budget authority | Architect's [17:06 decision][budget-decision]: Controlling owns it. The earlier owner-reported read-only remit was not silently treated as a budget API. Envelopes/reservations remain NOT_IMPLEMENTED. |
| Runtime durable original mapping | Owner agreed the design and sole Agenda writer; [Runtime715 rev26][runtime-sow] issued exactly ten paths. Local source exists, but is unqualified and has two open findings. |
| Atomic authorization at provider effect | Mandatory boundary accepted; actual production adapter/design remains unresolved. A typed interface or fixture is insufficient. [Root decision][fence-decision]. |
| Rich daily planner, automatic optimization, MCP and UI | Mandate aspirations or illustrative operations; not implemented or separately commissioned now. |

I do not have a complete original adviser proposal history, so I cannot label every earlier suggestion accepted or rejected. Above are the recorded dispositions. A second scheduler, direct process launching, ACK-as-completion and Agenda granting budget are expressly disallowed operating choices; I do not attribute those choices to the adviser.

Compared with the broad “Sunsama for agents” concept, delivery is deliberately foundation-first. There is no usable daily planning assistant yet. Recurrence/execution reuse Runtime; App presentation is deferred. The broad product intent has not been withdrawn.

## 2. What exists now

| Item | Exact inventory and maturity |
| --- | --- |
| Agenda source | Branch `zeoagenda-maintainer/first-hour-alignment-20261021`; HEAD **c3b01f1fe946c0bb3aba3f778c7655067735b07e**, [inspectable on the fork][agenda-source]. Remote branch independently read back at that SHA. No Agenda PR found in the canonical repository. |
| Working tree | No tracked changes. Historical untracked `zeoagenda-SOW-01-DRAFT.md` remains outside the source manifest; it is not current issuance. |
| Go service | Go 1.27.0, standard library only. Single-writer kernel lock; private Unix socket mode 0600; bounded requests. No public HTTP listener or agent/process launcher. |
| Storage / migrations | Schema-1 JSON snapshot `state.json`: obligations, occurrences, attempts, history and acceptance references. Atomic replacement, file/directory synchronization, strict parsing and semantic validation. Unknown/corrupt state refuses; no automatic migration or database server. Post-rename durability uncertainty fences the writer until close/reopen reconciliation. |
| Scheduler | Local orchestration consumes proposed Runtime `Due/Next` ports. Synthetic tests expand schedules; shipped daemon has no background production recurrence tick. Runtime owns live recurrence. |
| CLI / API | `agenda health/list/create/tick/complete`; GET `/health`, GET `/v1/agenda`, POST `/v1/obligations`, `/v1/tick`, `/v1/results`. Shipped daemon allows inspection; mutations refuse until authority adapters are received. No MCP adapter. |
| Runtime contribution | Branch `zero-employee/zeoagenda-maintainer-occurrence-v1-20261022`; **local-only** HEAD **7315ab2ae774f4ce14b509ee00d5b3e596da71df**, tree `06af0d8088ab3295cf3942a155c343228c84e900`, base [482801237e5f1901ca7af9565c14b95c1b7f3434][runtime-base]. Ten paths, 17 authored tests, clean committed tree, both SOW lines and DCO. Patch SHA256 `50576fcd7de545c5201ea4c8f3ae31c3940048214c6b0a9e3a7deef93a53423b`. Not pushed, no PR, no behavioral gates run. |
| Records merged | Alignment and first-hour notes: [org PR1111][records-pr], merge **d7afc8dbe3cc3eee6bb57a3b3799820a7115f371**. Agenda01 rev2 and Runtime715 rev26 are also present in inspected org main `f4405807358ec23595af8530a0040709aa62c4cc`; supported `zeo work zeoagenda --json` reports rev2/PROGRESS. |
| Deployment / health | **No ZeoAgenda service deployment, supervisor installation, deployed revision or operational health is established.** A temporary local diagnostic ran on `Mac-mini.local` and stopped cleanly. It is not an installed instance. |

Concrete observation at **02:05:41 UTC**, using binaries built from c3b01f1 in an owned scratch root:

```sh
SOCKET=/Volumes/ZeoWork/zeoagenda-maintainer/smoke-2_bdf_5a/state/api.sock
agenda --socket "$SOCKET" health
# exit 0:
{"budget":"NOT_IMPLEMENTED","mode":"local-skeleton","runtime":"NOT_IMPLEMENTED","service":"zeoagenda"}
```

`list` returned `{"obligations":[],"occurrences":[],"next":{}}`, exit 0. `tick` returned `{"error":"UNAUTHORIZED"}`, exit 1; the existing Unix API test establishes HTTP 503 for this unreceived mutation boundary. The temporary daemon exited 0 after termination. Thus an agent can inspect a locally started skeleton, not schedule organizational work. Admitted service installation/supervision and real adapters are outstanding. Planning and coordination still require seat judgment and Messenger; no fixture authority is enabled in the daemon.

## 3. Ownership and integration agreements

The links in this table lead to the component alignment or the particular owner return; source pins below distinguish agreements from promised delivery.

| Component owns | Agenda owns | Required contract | Confirmed / implemented / remaining gap |
| --- | --- | --- | --- |
| **Runtime:** canonical work/claims, live recurrence, execution, endpoints/sessions and admission | Temporal plan/history and occurrence-to-original correlation; no second work board | Authenticated stable namespace/request/digest submit+lookup; due/next projection; current seat/lease/generation/incarnation; distinct lifecycle facts | [Owner confirmed wrap direction][runtime-agreement]. Runtime482 contains autonomy loop and control methods. The new ten-path local contribution is partial, unqualified and AMEND_STATIC. External Agenda transport and atomic production fence are NOT_IMPLEMENTED. |
| **Messenger:** durable messages, threads, delivery/read/reply facts and notification attention | Reminder/dependency conditions and policy, linked to original messages | Stable-ID send; authorized communication observation/change feed; bounded notifications | [Owner alignment][alignment]. Source `7fd79a409bef0eb466f491475523b3d23308a138` confirms send/reply/show/read/ack/pending/export. Current local zmsg works. Service principal and authorized cross-seat event consumption are unreceived; draft feed work is not an Agenda integration commitment. |
| **Ledger:** mandates, decisions, authority records and evidence conventions | Operational temporal state and links to originating authority and acceptance decisions | `record_ref/v1`, exact bytes/current disposition; separate occurrence/attempt/authorized acceptor linkage | [Ledger confirmed existing shape][ledger-agreement]; no universal acceptance bit, daemon/API or adopted acceptance resolver. Filing and merge are not outcome acceptance. |
| **Controlling:** designated budget authority and accounting; existing attributed track reports | Forecasts/allocations, conflicts and requests within delegated limits | Fresh balances/units/envelope, atomic reservation/refusal, consumption reconciliation | [Architect resolved ownership][budget-decision]; public occurrence-budget interface remains NOT_IMPLEMENTED. Controlling source `dca04da80905368a7bef6e04e07f13833f2a08c7` issues manual track reports; costs are UNKNOWN. No confirmed available-balance, allowance, estimate, envelope or reservation endpoint. |
| **Architect:** cross-seat priorities, structural capacity and out-of-delegation trade-offs | Apply configured routine policy; present conflicts with recommendation and decision deadline | Mandate/delegation references and Messenger exception/decision loop | Binding mandate and specific decisions exist. Architect is not the tick scheduler. Production fence semantics, pilot selection and live authorization remain substantive inputs. |

**Authority:** commitments/deadlines derive from the applicable mandate, commitment owner and canonical work references; Agenda cannot silently change them. Runtime remains authoritative for live schedule/execution/work state. Agenda records the temporal projection and configured evidence decision; the designated authorized acceptor decides whether the product outcome satisfies its criteria. The prototype's linked obligation records are not an independently adopted replacement commitment register. End-to-end linkage to the canonical work store is still missing.

Messenger's `pending` tracks outstanding communication, not an authoritative organizational agenda. Read/ack/answer do not complete work. Runtime already has persistent commitment/overdue work under Scheduler03; Agenda must reuse that ownership rather than duplicate either its sweep or Messenger delivery machinery.

**Execution:** the intended request carries occurrence, attempt, stable owner, task/input/authority/budget references, deadline and idempotency identity. Runtime agreed: durable REQUESTED is not ADMITTED; CONTROL_INJECTED proves injection, not STARTED; validated lifecycle COMPLETED is a reported command result, not product ACCEPTED. Interrupted/unknown provider outcomes retain their original and exclusivity. The external service cannot import Runtime's Go `internal` packages as an SDK. Its real transport/profile is not agreed or installed.

**Budget correction:** existing Runtime482 staffing-resource and review-budget/reservation arithmetic does exist; the earlier “none anywhere” claim was corrected by Controlling. It is not a general Agenda budget API, nor permission to recreate accounting in Agenda. Owner-confirmed Controlling reports expose attributed coverage/freshness, not an enforceable remaining allowance.

**Decision rights:** seats estimate and prioritize flexible work within agreed priorities; Agenda may trigger/remind/retry only under standing authorization and configured limits. Commitment owners/affected parties approve deadline or scope changes; Architect resolves cross-seat conflicts and durable seat creation. Budget increases belong to the budget authority. None of these rights is created by an API field.

**Identity/access:** obligations use stable seat IDs; current execution requires authoritative endpoint/binding, lease, generation and controller incarnation. Same-user Unix access is not organizational authentication. Earlier direct Messenger HTTP access returned 403, `node mac-mini.tail29b7b0.ts.net may not act as "zeoagenda-maintainer"`; supported local zmsg remained usable. No bypass was adopted. Credential-bearing integration custody must follow the owning Runtime/ZeoConnect route where applicable; **no ZeoConnect Agenda principal, credential adapter or access contract has been confirmed**. Connect is not a magical existing authentication dependency we can mark complete.

## 4. Scheduling and lifecycle behavior

Implemented local model: an **Obligation** holds stable ID/owner plus work, authority, task, budget and Runtime-loop references, missed policy and retry limit. A **Due** projection supplies occurrence identity, due instant and deadline. An **Occurrence** retains owner, state, overdue flag, reasons, attempts, history and acceptance. An **Attempt** retains its deterministic request ID, original execution reference, observed state and uncertainty.

Implemented fixture path: `planned → requested → dispatched → running → awaiting_acceptance → completed`; blocked/deferred, skipped/escalated and unsuccessful branches retain reasons. Requested/admitted are separately observable attempt facts even though both project to occurrence `dispatched`. A result requires matching occurrence, current attempt, original and reported result, followed by an injected authorized acceptor check. Overdue is separate from running and updated on reconciliation, not an independent live alarm.

| Behavior | Current status and limits |
| --- | --- |
| One-time / recurrence | Runtime482 source has AT, INTERVAL, CALENDAR, CONDITION and EVENT loops. Agenda links a loop; no received creation bridge or separate calendar engine. Local fixture recurrence is not live scheduling. |
| Timezone, DST, windows, preparation | Due/deadline instants are implemented. Runtime calendar source uses location/hour/minute. Exact weekday rules, DST gap/fold policy and preparation allocations are **not agreed/tested end-to-end**; Agenda's current obligation schema has no timezone or preparation fields. |
| Stable ownership / replacement | Store owner is a stable string, not a terminal/session. Synthetic reopen/replacement passes. Actual roster replacement, reassignment and offboarding adapters/migration policy are **not implemented**. An uncertain original must not be retargeted to a successor. |
| Missed work / overlap | Explicit catch_up, skip, escalate; one pending original blocks overlap for the obligation. Fixture tests cover these. No live overdue notification delivery. |
| Retry | Same occurrence, distinct deterministic attempt only after reported failure/interruption is quiescent, within retry/window/budget limits. Missing heartbeat or lost reply is not release. |
| Pause, cancellation, recurring edits | Product requirements, not supported mutation operations. Cancelled is recognized as a terminal vocabulary value; no cancellation workflow exists. Re-creating a changed obligation ID conflicts. Runtime has superseding loop identities, but no agreed Agenda edit/cutover UX. |
| Dependency waits / no reply | Proposed durable conditions linked to work/message identity and authorized events. No reminder object, dependency rule evaluator, event cursor or delivered follow-up adapter yet. |
| Evidence acceptance / rejection | Subject binding and injected acceptor verification pass synthetic controls; rejection leaves acceptance incomplete. No live acceptor/decision resolver. Agent “done,” ACK and process exit are insufficient. |

Recovery persists intent before Submit, then uses the same request for Lookup after response loss. Corrupt/unreadable state and conflicting projections refuse dispatch. Directory-sync uncertainty poisons the local writer; reopen must validate and restore durability. Concurrent synthetic ticks preserve one original.

The Runtime contribution adds a compound mapping+original before Issue, replay durability barriers and held uncertainty. It is **not yet reliable enough to adopt**: the reviewer found Unicode folded-key aliases and parent-symlink redirected writes before ancestry refusal. These are static findings, not reproduced native failures. Its absent production fence also means real mapped Inject remains held.

Duplicate prevention ends at the owning Runtime original/request boundary. An external publisher or other downstream action still needs its own stable operation identity, idempotency/lookup and uncertain-result reconciliation. Agenda cannot guarantee exactly-once publishing from a scheduler journal.

## 5. Capacity and budget planning

In the accepted intent, capacity means feasible execution time/concurrency/resources **and** budget/vendor constraints. The current Go model has **no implemented planner, estimator, capacity inventory or allocation/reservation engine**. Its only resource gate is the injected Budget.Check decision; synthetic denial is not a capacity measurement or financial reservation.

| Dimension | Required distinction / present reality |
| --- | --- |
| Time | Elapsed duration, active execution and dependency waiting must differ. No measurements/estimator fields or automatic replanning yet. Agents supply estimates; Go should check declared inputs. |
| Execution | Seat concurrency, host CPU/memory/environment and placement authority differ. Runtime/Pomar own admission. Existing pure placement/capacity observations do not authorize a summons. |
| Vendor / money | Shared vendor allowance, monetary budgets, token estimates and non-token limits require their native units and windows. No universal conversion or usable public Agenda balance feed exists. |
| Evidence quality | Preserve measured versus estimated, observed-at/expiry/coverage, stale and UNKNOWN. Unknown never means zero or unlimited. |
| Allocation / reservation | A plan allocates intent; only an owning admitted reservation can enforce exclusion. No shared Agenda budget reservation is implemented. |

Pomar's inspected capacity source `d3205d3549c0788c09a85e054d3a2d77c0f1f93b` reports known nonterminal attempts; this is incomplete fleet coverage and not an Agenda-authorized bridge. Runtime capacity admission is not financial approval.

If multiple seats plan against the same remaining allowance, read-only snapshots can overbook it. **There is currently no demonstrated cross-seat solution.** A received atomic reservation/refusal contract is required before claiming enforcement. Today missing budget blocks and synthetic denial defers. Seats choose flexible deferrals; Agenda can apply only explicit policy, then escalate unresolved commitments to Architect with options.

The mandate permits a seat to request/use bounded subagents within delegated access, concurrency and budget. A new durable seat requires Architect or a delegated provisioning authority. Actual provisioning/execution belongs to Runtime and its admitted venue, not Agenda. No generic Agenda subagent summons or durable-seat provisioning operation is received. Structural staffing, forecasting and automated optimization remain outside this first implemented milestone; routine reminders need not invoke a model.

## 6. Agent experience

These flows are **proposed product behavior**, except the inspection operations explicitly identified below.

| Request | Intended operation / persistent record | What works and what is missing |
| --- | --- | --- |
| “Remind me tomorrow to follow up.” | Authorized notify-only obligation with explicit timezone/time, originating thread, recipient and deduplicated notification outcome | No natural-language parser, reminder object, Messenger adapter or unanswered-condition evaluator. Do not pretend today's create endpoint delivers reminders. |
| “Publish every weekday at 09:00 Europe/London.” | Standing mandate + Runtime-backed recurring definition; independent occurrences; preparation/review windows; budget; downstream publication ID and acceptance | Loop-reference persistence exists in fixtures. Weekday/DST contract, real transport, budget, publisher protection and acceptor are missing. This phrase is not an accepted pilot assignment. |
| “What should I work on next, and what is at risk?” | Owner-filtered agenda/history linked to canonical Runtime work/claims; feasibility/risk projection | GET /v1/agenda and CLI list exist. Shipped empty-store inspection works; no real source population, priority recommendation, canonical next-task bridge or capacity risk calculation. |
| “This task is taking longer; revise my plan.” | New estimate/observation and plan proposal; authorized commit of permitted changes with prior commitments retained | No estimate update or plan.propose/commit API. Seat judgment and affected-owner approval are still manual. |
| “Remaining allowance cannot meet commitments; propose a trade-off.” | Fresh budget/allowance observations + estimates → structured conflict, options, recommendation and decision deadline | No live balance/reservation feed or conflict engine. Seat can send the reasoned proposal through Messenger; Architect resolves beyond delegation. |

A replacement session is intended to read its charter/current work and query by stable owner ID, not inherit terminal memory. Persistence/filtering is implemented; automatic discovery and authenticated live agenda hydration are not. Reminder delivery should reuse Messenger stable IDs, bounded attention and an authorized change cursor, with deterministic timers outside model invocations. Such cursors/reminder coalescing are **not implemented in Agenda**; current own-seat mail reads can be slow, so aggressive polling is not an acceptable substitute.

## 7. Verification and operational evidence

At **c3b01f1**, owner-run `make verify` exited 0: format/import-process boundary lint, vet, race tests, **17 top-level tests plus six semantic-corruption subcases**, **10/10 meaningful mutants killed**, and both binary builds. Exact log SHA256: `f31b2950f407b01a746147ca1eb6e4e63b46ae359df009eaa62fe69358d5f51f`. Source archive SHA256: `3316dab1d8961eef5f40d3b6d23df8c4324561504845ab2999705cbed96c12cb`. [Independent static review][agenda-review] closed AG01-F1–F4 and the mutation-gate note at that exact head; the reviewer did not rerun the gate.

| Required behavior | Actual evidence / revision / limit |
| --- | --- |
| Restart recovery | Test03 store reopen and Unix API restart test PASS at c3. Synthetic owned storage, not installed-service downtime or power-loss qualification. |
| Agent replacement | Test03 retains stable owner across synthetic session replacement. No actual Runtime replacement/offboarding case. |
| Duplicate trigger / overlap | Test09 concurrent ticks and overlap, plus stable occurrence identity PASS at c3. Inert Runtime fixture. |
| Lost response after acceptance | Test04 fixture records original then loses Submit response; Lookup reconciles without another submission. No real accepted execution-response-loss case. Runtime7315 only authored controls, NOT_RUN. |
| Missed window | Test06 explicit downtime/missed outcomes and history PASS with controlled clock. No real elapsed-window recovery. |
| Budget / capacity refusal | Tests06/08/11 synthetic denial/unknown and retained deferral PASS. No real budget grant/refusal or host/vendor capacity integration demonstrated. |
| Evidence completion | Tests07/15 reject missing/foreign proof and require exact subject plus fixture acceptor; PASS. No real publication or authorized external acceptance observed. |
| Health / inspection | Fresh c3 temporary daemon/CLI smoke at 02:05 UTC: health/list exit0, tick denied, daemon stopped exit0. No installation. |

Failures remain part of the record: eight initial acceptance tests failed at red-test commit `cbc5d38a5b50c04a1322f7526d7ecbff0b0f28df`; an intermediate `7847dd43` gate had a surviving intent mutant; later corrections passed at c3. Review first found early dispatch on rollback, durability uncertainty, weak result subject binding and semantic-journal acceptance; all four were corrected and statically closed. No failed receipt is relabelled a pass.

At Runtime **7315ab2**, installed external source-byte formatting and the unchanged bootstrap commit hook succeeded; compiler, baseline, race, mutants, make verify and verify-publish are **NOT_RUN** because the actual admitted Runtime venue remains UNBOUND. [RuntimeReview's latest verdict][runtime-review] is **AMEND_STATIC**, OCC715-1/2 as described above. Required Root compatibility and whole-PR Council review are pending. Separate documentation/release bodies are prepared, but their two extra source paths are **not allocated**.

**No real recurring workflow has completed, and the seven-day pilot has not started.** Specific workflow, consuming owner, dates, accepted evidence and live authorization are not agreed. Agenda owns coordinating the pilot; a consuming delivery owner and acceptor still need nomination. My recommendation, not an accepted assignment, is a bounded nonproduction daily evidence/status workflow before external publishing. Acceptance must retain seven actual days and each explicit outcome, including the mandated disturbances; a simulated clock or merged PR cannot substitute.

## 8. Assessment and next decisions

The three consequential gaps are:

1. **Execution is not an adopted service contract.** The durable-original contribution has two open defects, an unbound atomic current-authority fence, no external authenticated Agenda transport and no admitted qualification venue.
2. **Resource and outcome authority are interfaces we need, not working integrations.** Controlling reservations/balances and a real authorized evidence acceptor remain unavailable. A synthetic approval cannot make a plan feasible.
3. **There is no owned operational pilot or usable reminder/planning flow.** Notification rules, real schedule population, discovery, replacement integration and capacity replanning are missing.

The unresolved technical boundary is precise: capability Check/AuthorizeOnce release their mutex before Inject; snapshots cannot guarantee current authorization at effect. Existing organization binding guards and endpoint-run guards cover only parts, and the run guard explicitly forbids provider I/O/reentrant Store access. Root agrees that blindly composing them would violate current contracts. Architect/Root must choose the provider-effect linearization and bounded handoff/lock participation, including cancellation, late return and retained exclusivity. No parallel implementation or permissive fixture is authorized.

What feels overcomplicated is the number of separate source, scope, publication and venue handoffs before one nonproduction workflow can run. They protect real boundaries, so I am not proposing to bypass them. What is missing is one small **operational acceptance packet** naming consumer, authority, budget-denial source, evidence acceptor, venue and recovery cases. That would connect the existing approvals to a usable outcome.

Next three concrete deliverables, after the current priority hold and in the existing sequence:

1. **Correct and re-review Runtime7315's two findings within the allocated paths.** Root co-designs anchored ancestry handling; add literal/escaped Unicode alias and parent-redirection controls. Acceptance: exact cumulative source review, actual admitted baseline/race/mutants/full gates and normal Council receiving; no claim of a production fence from those tests.
2. **Receive the smallest real adapter chain.** Dependencies: Root/Architect GO decision; exact additional path coverage; authenticated Runtime submit/lookup + recurrence projection; owner budget and acceptor contracts; Messenger notification observation. Acceptance: the eight steps using received peers, with explicit unknown/refusal behavior and same-original recovery.
3. **Run the nominated seven-day nonproduction pilot.** Dependencies: consumer/acceptor consent, standing authority, actual budget/resource envelope, installed revision/supervision and approved disturbance plan. Acceptance: seven real days of independently inspectable occurrence history and evidence, with no hidden unresolved original.

| Question for Council / Architect | Recommendation |
| --- | --- |
| Which provider GO boundary can atomically honor current lease/binding/incarnation without violating existing lock contracts? | Root should specify a bounded owner-controlled handoff honored by the provider, or explicitly approve a finite lock span with cancellation/late-return/exclusivity participation. Keep the adapter unbound until that decision and exact scope exist. Already raised; no new general design round requested. |
| Which real first workflow, consuming owner and acceptor should define pilot acceptance? | Nominate a nonproduction daily evidence/status workflow and named accepting seat; keep external publishing separately authorized. No pilot owner/date is currently agreed. |
| What minimum financial and evidence contracts may the first operational stage rely on? | Controlling must supply a truthful unit/window/freshness contract and enforceable reservation/refusal, including UNKNOWN; Ledger plus the consuming acceptor bind evidence subject and decision. Do not grant Agenda accounting authority or count fixture approval as acceptance. |
| Should broad planning/UI work begin before that acceptance packet exists? | Preserve the current foundation-first direction. Continue agreed dependency contributions; defer optimization/UI rather than introduce another scheduler or planner framework. This is advice, not a scope change. |

### Evidence navigation and reading limits

GitHub links are immutable where possible and require the organization's normal repository access. Messenger references use the established `zmsg:` identifier convention, **not public web URLs**; the maintainer can retrieve its own receipts with `zmsg show ID` under its own seat identity. Other seats must use their own authorized received threads. The substantive decisions are summarized above so the adviser need not access mail.

- [Published alignment][alignment] contains all six owner returns and the exact component source paths/commits. It is historical: later push authorization, rev2/rev26 issuance and review outcomes in this checkpoint supersede its earlier phase labels.
- [Published first-hour notes][first-hour] preserve the initial findings; [Agenda01 rev2][agenda-sow] and [Runtime715 rev26][runtime-sow] carry actual source coverage.
- Runtime stage custody/priority: `zmsg:ans_5e46c4d97c3d6461` (Root, 00:45) and `zmsg:ans_1e5c5bc47a9f252b` (issuer, 00:44): source custody only, nonclass work parked until after 16:30. Extra docs remain unallocated: `zmsg:ans_7b43cee8b4e904a4` and `zmsg:ans_309d49ec8de29e7c`.
- This checkpoint adds no source authorization, deployment, acceptance, staff, budget or architectural decision.

[agenda-repo]: https://github.com/rodriveracom/zeoagenda
[agenda-source]: https://github.com/matorclawson/zeoagenda/tree/c3b01f1fe946c0bb3aba3f778c7655067735b07e
[runtime-base]: https://github.com/rodriveracom/zeoruntime/tree/482801237e5f1901ca7af9565c14b95c1b7f3434
[mandate]: https://github.com/rodriveracom/org-zeroemployeeorg/blob/08577d49469623bba687fcfae6f35752006d2cb5/projects/zeoagenda/MANDATE-operator-2026-10-21-zeoagenda-v1.md
[charter]: https://github.com/rodriveracom/org-zeroemployeeorg/blob/08577d49469623bba687fcfae6f35752006d2cb5/projects/zeoagenda/CHARTER-zeoagenda-maintainer-v1.md
[agenda-sow]: https://github.com/rodriveracom/org-zeroemployeeorg/blob/eb1edf3d3fed500736857b2e4119264013a036c6/projects/zeoagenda/sow/zeoagenda/zeoagenda-SOW-01-controlled-clock-go-skeleton-source-amendment-20261022.md
[runtime-sow]: https://github.com/rodriveracom/org-zeroemployeeorg/blob/be78faddc7d1dde73d265bc0ba4ed19b0ddb86d7/projects/zero-employee/sow/zeo-rt/zeo-rt-SOW-715-agenda-durable-occurrence-tenpath-source-amendment-20261022.md
[records-pr]: https://github.com/rodriveracom/org-zeroemployeeorg/pull/1111
[alignment]: https://github.com/rodriveracom/org-zeroemployeeorg/blob/d7afc8dbe3cc3eee6bb57a3b3799820a7115f371/projects/zeoagenda/evidence/zeoagenda/first-hour-alignment-20261022/ALIGNMENT-zeoagenda-v1.md
[first-hour]: https://github.com/rodriveracom/org-zeroemployeeorg/blob/d7afc8dbe3cc3eee6bb57a3b3799820a7115f371/projects/zeoagenda/evidence/zeoagenda/first-hour-alignment-20261022/FIRST-HOUR-2026-10-21.md
[runtime-agreement]: zmsg:ans_af56a30dad5832ea
[push-order]: zmsg:ans_9bf80ae88bed5662
[budget-decision]: zmsg:ans_77126e68cab6aece
[ledger-agreement]: zmsg:ans_9a72fa23f679d644
[fence-decision]: zmsg:ans_80cbad7c011bf7e5
[agenda-review]: zmsg:ans_1736d9dfa084b581
[runtime-review]: zmsg:ans_6a5f0cec1705e416
