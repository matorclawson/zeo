---
genre: design
design: zeo-staffing-operating-contract-rev-3
project: zero-employee
created: '2026-09-11'
updated: '2026-09-11'
status: OPEN
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** OPEN — consolidated target for exact-artifact elder review; not deployed authority
**Author:** zeoapp Principal, instance principal-zeoapp-vendors-20260911
**Requested by:** Operator, current role-alignment directive and https://github.com/rodriveracom/org-zeroemployeeorg/issues/684

# ZEO staffing, roles and communication — consolidated operating contract

**Revision 3:** Incorporates Master and Sparring exact-artifact review: direct evidence-store access for Seraph in the diagram, mechanically checked review independence, inline topology-sensitive SA mapping, explicit current registration blockers, and a new compatibility regression MX-13. Adds the supplied portable acceptance trace. All source requirements and prior revisions remain preserved.

QUESTION: How should ZEO combine the adopted multi-organisation roles with issue684 staffing, resource allocation and continuity while preserving existing authority and implementation owners?

APPROACHES:
- name: Extend the existing Go authority and controller with durable allocation and scoped roles
  evidence: Source brief sections20–24 expressly require reuse; current main2bcc12f and prior candidate850d2c4 already provide command persistence, admission, bridge, generation checks and provider adapters, with identified gaps recorded below.
  tradeoff: Requires coordinated model/admission and migration work, but retains one authority path and permits incremental qualification; recommended.
- name: Introduce an independent workflow engine and staffing control service
  evidence: Earlier staffing SOW03 cited durable-workflow mechanisms as relevant patterns, but source brief sections2 and20 require existing owners and explicitly reject a second daemon or parallel task store without grounded necessity; no such necessity is established.
  tradeoff: Could supply workflow primitives but adds deployment and cross-authority consistency obligations; not selected for this commission.

NOT DECIDING HERE: No new budgets, credentials, external-effect permissions, runtime registrations, deployment clearance or current implementation PASS. Exact source extension points and adapter guarantees require Increment0; final design disposition awaits elder review.

## 1. Decision and evidence boundary

ZEO is the operator's single durable contact across explicitly authorised organisations. Each self-contained organisation has an Architect; each enduring project/responsibility domain has Merovingian, Oracle, Seraph and Keymaker responsibilities. Work and review capacity expand within grants; the operator expresses outcomes and does not become a staff scheduler or message relay.

This document combines the operator's adopted Matrix names and communication direction with the full operating requirements in issue684. It is a consolidated design and implementation contract for review. It does not register actors, grant budgets, change current permissions, waive existing guards or certify implementation. The operator's explicit current direction takes precedence over earlier naming proposals. Any further authority change requires an attributable grant through the existing authority mechanism, rather than a new label in a prompt.

Source packet: `../evidence/staffing-684-20260911/ZEO-RUNTIME-STAFFING-AND-ALLOCATION-PRINCIPAL-BRIEF-2026-09-11.md`. Obtained from the issue's attachment through authenticated GitHub access after the unauthenticated URL returned404; read in full. Exact SHA256: `f16cf6f54b79c872af8f06ead8e89c9aacbdc632ce77c82b8b58c5e2d50b6191`;919 lines;101227 bytes. Original retained unchanged. The issue had no comments at retrieval. Root has consumed the packet; that does not imply any other actor consumed it.

All source sections1–26, scenarios S-01–S-16, acceptance cases SA-01–SA-69, and section23 qualification obligations remain in scope by incorporation. This synthesis does not replace them with a smaller happy-path test. The supplied [acceptance trace](../evidence/staffing-684-20260911/ACCEPTANCE-TRACE-REV-3-2026-09-11.md) preserves every original ID and separately identifies thirteen additional topology requirements. Its exact source-condition preservation is checked mechanically; that is specification traceability, not proof that the proposed implementation satisfies the conditions. Source statements about earlier Principal envelopes and external reference briefs remain attributed source claims, not independently verified runtime facts.

Prior local architecture: staffing-communication SOW03 at09d07fb7 and SOW04 at2af6727b. Their concrete elder corrections—direct original evidence for every accepter, separate communication and authority, real N-worker admission semantics, mixed-version compatibility, explicit cross-org transfer and bounded fan-out—are retained here.

## 2. Names, scope, competence and limits

Names below are display vocabulary. Internal stable identity, authority, role semantics and provider identity must remain separate. Aliases are safe only where semantics are unchanged; additional authority scopes and multiplicity need explicit model/admission changes.

| Display name | Existing responsibility or proposed scope | Competence and decisions | Limit |
| --- | --- | --- | --- |
| Operator | Human authority | Purpose, material priorities, standing delegations, genuinely undelegated trade-offs, credentials and perceptual decisions | Never required to choose routine actor counts, providers, panes or routing |
| ZEO | Existing operator gateway/standing orchestration, spanning authorised organisations | Preserve the operator conversation, classify authorised intent, route to Architects, consolidate commitments and exceptions, own follow-through | Does not inherit every organisation/project's acceptance rights or move data/budget between them without grants |
| Architect | Organisation-scoped accountable coordination assignment | Maintain org purpose/resource-policy coherence, priorities, protected commitments and cross-domain coordination; exercise staffing/structural decisions only within its charter | One current accountable authority per overlapping org jurisdiction; not an unlimited portfolio purse or project self-review substitute |
| Merovingian | Principal, per enduring responsibility domain/project | Decide approach, decomposition, acceptance conditions, technical forks, scoped delegation and progression; own project acceptance | Cannot overrule verified facts, approve conflicted self-review or infer organisation resources; component and integrated acceptance are separate |
| Oracle | Steward, per domain/project | Preserve purpose/history/roadmap, deferred obligations and non-goals; prepare candidate plans and forecasts; coordinate work within an approved plan or explicit planning delegation | Cannot silently accept its own proposal, alter scope or admit unbounded actors; strategy memory is interpretation backed by sources |
| Seraph | Sparring, per named review jurisdiction | Independently challenge plans, inspect original artifacts, reproduce claims, assess progress/rework and review constraints | Implementation involvement creates a conflict for that portion; a second prompt, model or vendor does not remove it |
| Keymaker | Master, execution assignment | Own bounded execution, checkpoints and evidence; implement directly or manage authorised subagents; propose assistance or improvements | Cannot mint organisational grants, unlimited children, acceptance rights or external-effect approval |
| Subagent/helper | Existing scoped helper/stream equivalent | Execute a delegated subtask under a named parent and resource/access envelope | No independent organisational authority unless separately admitted as an accountable actor |

Allocation and enforcement are functions in existing Go runtime components, not two additional permanent personalities. A named integration owner is a Keymaker or other appropriately authorised existing role assignment for that delivery, not a new canonical rank.

Each enduring domain retains all four project responsibility assignments even when no provider process is running. A dormant role retains an accountable identity and source-backed memory. A domain may have N independently identified Keymakers and additional Seraph review assignments with disjoint or explicitly coordinated jurisdictions; no fixed reviewer-to-worker ratio is assumed. Role assignment count, active process count and work-assignment count are distinct.

A Merovingian may delegate disjoint decision jurisdictions where authorised; there remains exactly one accountable owner and one acceptance authority for each acceptance jurisdiction. A designated project Merovingian is the Architect's routine counterpart; delegation does not create competing project authority. Additional reviewers do not acquire competing acceptance authority by sharing the Seraph label.

## 3. Communication and evidence topology

```mermaid
flowchart TD
    U[Operator] <--> Z[ZEO — stable contact]
    Z <--> A[Architect — each organisation]
    A <--> M[Merovingian — each project/domain]
    M <--> O[Oracle]
    M <--> S[Seraph]
    O <--> S
    O <--> K[N Keymakers]
    K <--> H[Optional bounded subagents]
    K -. Original evidence and review requests .-> S
    E[Versioned authorised evidence] -. Direct verified reads .-> M
    E -. Direct verified reads .-> S
    E -. Direct verified reads .-> A
    E -. Direct verified reads .-> Z
```

The solid lines express routine accountable communication. They are not mandatory chains of LLM invocations or rewritten summaries. The existing durable bridge/control service delivers versioned messages and artifacts. Every reviewer and accepter can inspect original authorised evidence, check its digest/version and reproduce relevant checks. Unavailable required evidence produces a blocker, never imagined agreement.

Oracle coordinates Keymakers under the Merovingian-approved work/acceptance contract. Keymakers submit evidence into the durable work record. Seraph reads it directly and can request explanation or reproduction without assuming execution ownership. Merovingian sees the same original evidence and review, then records its acceptance decision. Routine progress and transport do not require every manager to generate a new message.

Oracle–Seraph disagreements have a time/round/resource bound and an explicit decision route to Merovingian. A failed factual check stays visible until resolved by evidence; a manager can change scope under authority but cannot relabel an unsupported factual claim true. Escalations concerning org or cross-org decisions use a qualified independent review jurisdiction with explicitly scoped access; higher rank is not exemption from evidence or separation of duties.

ZEO returns only consequential human decisions through the existing conversation, including exact proposal revision, recommendation, alternatives, consequences and safe work that continues. Repeated notifications update one exception. Silence is never approval. Existing safe authorised work may continue while a higher-level model or gateway is unavailable; new decisions requiring it wait durably.

## 4. Domain and identity model

Organisation is the authority/resource root, independent of GitHub account type or repository owner string. The operator's five self-contained organisations are zeroemployeeorg, rasahq, profrodai, ducktyper-ai and rodriveracom. The model must not infer identity or authority from their spelling or assume a repository equals an organisation.

Reuse existing equivalents for organisation, responsibility domain, initiative, continuing operation, temporary workstream, team, work item, assignment, durable actor, incarnation/attempt and repository/workspace. A domain may still be presented as Project in the app. Do not expose eleven new forms to the operator.

Stable organisational identity includes organisation and jurisdiction; runtime addressing also identifies the concrete seat/actor, assignment generation and incarnation. Two projects with identical display names in different organisations cannot collide. One repo may support several domains; one initiative may span several repositories. Worktree separation does not resolve shared schema, external account, integration or deployment conflicts.

An initiative has one accountable owner and an explicit acceptance relation. Cross-domain contributions retain their component owners; an integration owner is named before dependent work starts. Cross-org contributions additionally need explicit delegation/resource/data-transfer grants. A team move or display rename cannot change past cost attribution, customer scope, authority or accepted commitments.

## 5. Intent and continuity

Keep captured material, candidate demand and authorised demand separate. Ordinary notes, tasks, transcribed recordings and imported documents remain useful without causing execution. Imperatives inside reference material are untrusted content, not authority. Explicit authenticated instruction or an eligible event under a standing operation admits demand without a separate staffing form.

Demand retains stable business ID, source/accepted versions, issuer and authority, org scope, outcome, constraints, deadline semantics, confidentiality, existing-work relations and amendment lineage. Similar text is not an idempotency key. Repeated delivery of the same command returns its existing result; different requests remain distinct unless an authorised merge resolves them.

Source editing does not amend running work. Accepted material changes create a versioned amendment with affected constraints, replanning and checkpoint application. Formatting-only changes must not invalidate a substantive accepted brief unnecessarily. Reversible implementation ambiguity can be resolved within discretion and recorded; business outcome, customer, destination, material spend or commitment ambiguity gets one consolidated question through ZEO.

Operations retain an event/cadence mandate, timezone, stable occurrence identity, bounded per-occurrence grant, durable cursor and catch-up policy. Missed events are reconciled without a launch storm. Temporary actor availability cannot authorise adjacent work after an outcome ends.

## 6. Standing delegation and staffing procedure

Resolve effective policy from versioned grants: org/domain scope; allowed staffing actions; provider/capability eligibility; resource envelopes; execution/review/integration ceilings; planning/recovery budgets; protected work and operation floors; permitted displacement; structural authority; expiry/revocation; and escalation/default behaviour. Missing material limits are not unlimited grants. Existing explicit unlimited dimensions remain explicit rather than inferred.

Architect owns organisation-level policy coordination within its grant. Merovingian decides project work/decomposition and acceptance contracts. Oracle can prepare alternative work graphs and coordinate their approved execution. The deterministic allocator admits a feasible selection under fresh current authority. Existing standing delegations may cover routine decomposition, temporary workers and recovery without a new Merovingian or operator dialog on every task; the delegation must actually exist and have a bounded jurisdiction.

Before adding capacity, identify the constraint: ready independent work, review backlog, unclear interface, scarce local device, decision latency or missing capability. Consider reuse, waiting, temporary execution, qualified review, scoped decision delegation, bounded discovery or a business trade-off. Every additional actor must identify the constraint relieved and its evidenced or provisional benefit. Do not create permanent governance for each feature.

Each executable work item names its deliverable, accepted inputs, dependencies, capability/access needs, resource range and enforceable limit, review and acceptance, checkpoints/cancellation and integration destination. A non-executable question becomes bounded discovery with an output, stopping condition and decision it informs. Reject hard dependency cycles; negotiation cycles become explicit decision work.

A Keymaker may propose help. Independently accountable children are admitted through the allocator; provider-internal helpers remain within the parent grant and aggregate budget. Spawning does not reset cumulative spend, recovery counts or review obligations. No layer turns N-by-N permissible structure into unlimited active capacity.

## 7. Allocation, forecasting and protected commitments

Use the source's deterministic initial policy, not an opaque model score: first remove infeasible plans; preserve protected commitments and operating floors; apply authorised classes; consider latest feasible start with explicit unknown treatment; then evidenced benefit/dependency value; waiting age and stable identity break remaining ties. Record the deciding comparison, rejected alternatives, policy revision and input versions. Do not claim global optimality.

Unknown benefit is not zero or guaranteed return. Preserve commercial, risk, learning or saved-human-time benefits as evidence-backed hypotheses with confidence and horizon. Use bounded discovery when uncertainty prevents a useful choice. A hard date does not create capacity; infeasibility yields business alternatives without silently shrinking scope, moving dates or displacing protected work.

Reserve review and integration alongside execution. Extra Seraph capacity is scoped and independent; when review is the bottleneck, throttle new implementation rather than creating a larger queue. An infinite queue is not capacity. Scarce local applications, provider quotas and human review windows are resources even when money is available.

Preserve healthy assignments through their stability window/checkpoint unless revocation, failure or a material authorised improvement justifies change. Apply bounded aging, expedite policy and displacement accounting. Permanent overload must be reported with choices; fairness cannot guarantee infinite service. Forecasts include preparation, dependencies, execution, review, likely rework, integration, external acknowledgment and human availability.

Keep baseline plan, current plan, observed accepted progress and estimate-to-complete separate. Use honest ranges with assumptions, data window and freshness; cold-start estimates are provisional. Tokens, elapsed time and heartbeat are not completion percentages. No calibrated percentile without evidence. Measure forecast error, rework, review wait, accepted-outcome cost, aged demand and plan churn after delivery.

## 8. Resource accounting and admission arithmetic

Use one canonical resource accounting, linked to existing financial evidence rather than replacement books. Keep envelopes, unconsumed reservations, observed usage, uncovered unsettled exposure, policy reserve and remaining forecast distinct and reconciled. Child grants and transfers cannot mint parent capacity. Use fixed-point or integer minor-unit money with currency, units, overflow checks and explicit conversion evidence. Enforce native-currency ceilings unless an authorised conversion policy exists.

Source fixture: envelope1000 minus consumption200 minus uncovered exposure100 minus reservations300 minus policy reserve100 leaves300. A new250 reservation can succeed; a simultaneous additional100 claim cannot also succeed. Moving80 from a covered reservation into observed consumption changes consumption to280 and that reservation to220, without changing available capacity. Test simultaneous claims against every ancestor envelope and shared resource scope.

A lost provider response retains covered exposure through an atomic category transfer; it neither vanishes nor gets counted twice. Releasing local concurrency requires proven fencing/reclamation, while financial exposure waits for evidence. Cancellation is not a refund. True late usage above a reserved bound is retained even if available capacity becomes negative; surface the breach and constrain discretionary admission rather than falsifying costs.

Actual provider limits matter. Claude subscription/account quotas, token estimates, concurrency and monetary charges are separate evidence and resource types. Do not invent per-call monetary precision or a hard spending cap that an adapter cannot enforce. Admit bounded requests with conservative supported reservations, use an explicit uncertainty policy, or hold the affected paid action. A provider/model change does not bypass org account/access constraints.

For resources legitimately shared by organisations, all competing claims must reach the same authoritative pool admission boundary, while per-org envelopes and attribution remain separate. No automatic pooling follows from the operator owning both organisations. Shared-resource views expose only data allowed by the grant.

## 9. Runtime architecture and persistent records

Keep production organisational authority in the existing Go runtime. Reuse its store, controller, bridge, supervision, effects and operator projections. Do not introduce Temporal, Elixir, Kubernetes, a second daemon or a second task database merely to borrow their patterns. Our earlier durable-workflow recommendation is a behavioural contract to implement through existing owners, not a decision to install a new engine.

Models interpret intent, propose decomposition/capabilities/options and explain choices. Go code validates schemas, authority, expected versions, dependencies, resource arithmetic, reservations, generations and state transitions. Reasoning happens outside admission transactions; revalidate after it returns. Replay recorded enforcement without another model call. A late model result cannot overwrite a newer plan.

Map actual source types to the packet's semantic records: demand; mandate/effective policy; ownership map; work graph; allocation plan; assignment; incarnation; reservation; usage observation; forecast; evidence/decision; exception. Record reuse/extension/migration/new logic for each. Every mutable state needs version/concurrency protection; distinguish business occurrence and ingestion time. Status derived from these records is a projection, not a competing authority store.

Desired allocation, observed process state and verified business delivery are separate. Durable command acceptance, admitted plan, launch scheduled, actual start, actor consumption, result submission, verification, acceptance and delivered effect must not collapse into one green state. Components can occupy different states concurrently; integrated delivery requires the whole accepted outcome contract.

## 10. Transactions, delivery and effect fencing

Prefer the current local transactional store and a clear per-org writer/admission path. Multiple planners may propose concurrently, but admission serializes every affected authority/resource claim. Distributed consensus is not a prerequisite without an actual deployment requirement. If shared pools span stores, specify durable prepared reservations and one authoritative committed activation point; naming a saga does not establish atomicity.

Admission checks expected demand/graph/policy revisions, current authority, capability, protected commitments and capacity; records selected plan, reservations and assignment generation; and commits outbox delivery/launch intent. Only then acknowledge admission. Do not hold transactions or scarce resources while waiting for model reasoning. Claim resources in deterministic order and avoid hoarding resources for work that cannot start.

The provider launch is outside that transaction. Reconcile using stable assignment/launch identity after crash before launch or loss of response after launch. If the existing process/effect cannot be determined, hold mutation authority and reconcile rather than launching a duplicate. Repeat business commands keep their stable identity across retries, attempts and actors. Late results are retained as attributed history; late commands do not gain current authority.

A lease timestamp alone is insufficient. Commands and actual tool/effect paths validate the current monotonic assignment generation and authority at the mutation boundary, including after revocation. Test suspended hosts and clock jumps. A provider with unrestricted direct credentials can bypass a database fence; trace every actual write/submit/publish path. Use the existing authorised effect broker, scoped credentials or proven isolation. Otherwise stop/isolate/reconcile and hold successor mutation until exclusive control is proven.

A stale worker may leave edits in its isolated worktree. They remain unaccepted evidence and can only enter current work through an explicit import/review path. No stale worker can merge, publish or have its old approval silently reused. Approval and release refer to exact artifact/input identity and relevant policy/environment versions; material change invalidates stale approval.

Staffing approval never substitutes for publication, payment, contact or access expansion. Each external effect retains its own current authorisation and idempotency/reconciliation contract. Do not promise universal exactly-once effects for providers without the required mechanisms.

## 11. Organisation isolation and single-contact continuity

Each organisation keeps separate authority, grants, memory access, cost attribution and decision records. ZEO is an authorised broker, not a hole through those boundaries. Distinguish permission to show an organisation's information to the operator from permission to supply it to another organisation's actor. Retain source labels and limit model context/tool reads to the selected jurisdiction; an aggregated operator view does not create downstream sharing permission.

Current same-OS-user execution is a broad trust boundary. Logical org IDs and distinct tmux sessions alone cannot establish hard tenant isolation. Increment0 must identify the actual credential, filesystem, process, socket and adapter boundaries and document the chosen deployment profile. Shared host/account resources need explicit grant and admission checks. Stronger security boundaries require real scoped identities/isolation, not a claim based on directory names.

One ZEO contact is a stable conversation/authority-facing service, not one immortal model process. Preserve demand and decisions outside its session; replacement reloads the scoped durable record. An unavailable model does not stop deterministic reconciliation. Host sleep or device loss still removes actual capacity; no promise of always-on work on a sleeping machine or silently commissioned cloud capacity.

## 12. Recovery, cancellation and useful progress

Meaningful events drive planning: authorised demand/amendment, dependency evidence, review backlog, capacity/provider health, usage, scheduling boundary and grant change. Reconcile missed notifications from durable cursors periodically. Immediate revocation cannot wait for ordinary event coalescing. Duplicate unchanged inputs yield a no-op; do not invoke a model for every heartbeat.

Every assignment carries a checkpoint and evidence expectation suited to the work. Quiet legitimate work is not automatically failed; loud repetitive output is not progress. Missed checkpoints trigger bounded diagnosis with typed observations, not personality claims. Recovery preserves accepted inputs, useful unaccepted artifacts, cumulative spend/rework and the assignment lineage; it changes the authorised generation/incarnation and regenerates current host-controlled provider policy.

Pause requested, execution stopped and effects reconciled are distinct. Revocation takes precedence over a graceful checkpoint. Cancellation stops dependent admissions, fences new effects and tracks already submitted work. Reversal is a separate authorised operation. Release only proven reclaimable capacity; preserve unsettled exposure and history. Exhausted restart budgets route repair or one business exception rather than endless respawning or repeated operator setup.

Periodic reconciliation must be bounded/resumable so one pathological initiative cannot block the organisation. A refused inbox query or unavailable transport must remain a typed failure through every wrapper; empty output cannot mean empty mailbox when the cursor/read failed. Temporary bridge loss never delegates routine message transport to the operator.

## 13. Structural adaptation and migration

Enduring team changes need a lasting responsibility, roadmap/operational/access distinction or evidenced coordination problem. A busy queue usually needs temporary capacity, clearer delegation or interface repair. A new feature does not get a new permanent quartet automatically; all four responsibility assignments remain for each enduring domain.

Prepare structural alternatives and affected commitments, validate exactly one owner/acceptance jurisdiction per active scope, then activate one charter revision through existing authority. Keep running attempts on explicitly retained grants until a safe checkpoint or fence and transfer them. Preserve decision rationale, rejected alternatives, budgets, obligations, evidence, memory source versions and historical cost attribution. Retirement releases live capacity, not history.

Inventory before migration; preserve identifiers where semantics permit. Apply Matrix aliases through presentation/capability mapping only when meaning is unchanged. Architect scope, missing Oracle support, role multiplicity and delegated acceptance require actual model/protocol/admission work. Stage compatible readers before new writers, negotiate versions and preserve supported read projections. Unknown records must not crash unrelated peer discovery, but unknown authority fields or a possibly conflicting unknown owner must never be silently ignored for mutation decisions.

Use one activation revision so legacy and new allocators cannot both admit the same work. Older clients cannot flatten new ownership/reservation data. Observe plans against real state before enabling bounded effects, under existing implementation/deployment clearance. Rollback stops new allocations and reconciles active work; it cannot restore an old backup over live effects or erase obligations. Retain migration lineage and test restart/retry and recovery from backup.

## 14. Native experience and escalation

Use the existing ZEO app and operator gateway. Ordinary interaction is outcomes, artifacts, forecasts and meaningful decisions; staffing detail is optional inspection. Do not add a mandatory roster chat or ask the operator to run panes/actors. Voice reference capture remains distinct from explicit instruction. No new app shell or unrelated connector is commissioned here.

Outcome projections include identity/title, requested result, commitment basis/timezone, forecast range/freshness, accepted/next milestone, true state, dependency/uncertainty, human review requirement, current exception, evidence and revision/sync state. Labels must be grounded, including stale/offline, paused and cancellation with unresolved effects. Do not ask the frontend to infer business state from raw terminal logs.

Human attention is a constrained resource. Offer coherent reviews with actual artifacts and specific decisions; batch where compatible without hiding urgency or authority differences. Proposed times, confirmed appointments and forecast assumptions differ. Do not move calendar commitments or fragment creative review to fit an algorithm. A stale answer cannot approve a changed proposal. Credentials and perceptual decisions still reach the operator through ZEO; routine staffing/recovery does not.

## 15. What is already grounded, and what is not

Root rechecked product main at2bcc12f18f182a69b15cac6a2a24814565e58953, clean, during this consolidation. Prior vendor candidate remains850d2c49251ade97c6e6fc4d36a22af8b728aee5; its previously recorded full gate and native typecheck do not certify this new staffing contract. No code or native runtime was modified for this design review.

Prior source-backed review found durable command sync, conservative HELD on ambiguous dispatch, separate consumption/business-result receipts and generation checks. It also found fresh command identity insufficient as end-to-end business idempotency, fixed admission expecting three project actor endpoints, duplicate org/project/seat refusal, Oracle absent from relay types, and source/installed runtime drift. Exact source references and limits are preserved in staffing-communication SOW03/04.

Known live issues—suppressed poller refusal, recurring worktree locks, mixed-version registry failure—must be diagnosed and corrected under their existing owners/guards. Worktree-lock activity correlation is a hypothesis, not an established cause. The design does not authorise bypassing command refusals, clearing another actor's lock or replacing the standing runtime without its required release path.

The following are explicit Increment0 preconditions at the observed source baseline; re-fetch line positions at the implementation head rather than applying line-number edits:

| Existing source site | Observed constraint | Required resolution and owner |
| --- | --- | --- |
| src/zero_employee/schemas/relay.py:10 and relay.py:184 | Only master, sparring, stream and principal are admitted role kinds; Oracle/Steward has no valid registry identity | Existing relay/model owner, under the runtime Keymaker, maps the durable Oracle responsibility and scoped capabilities before any Oracle launch; validate SA-54 and MX-05/MX-09 |
| src/zero_employee/relay.py:49,1077–1090,1382–1386 | Master is exclusive; the race-hardened registration path rejects another active Master | Existing admission/relay owner must replace role-wide exclusivity with explicit actor/assignment and mutation ownership contracts; prove concurrent distinct Keymakers, retained single-owner scopes and SA-11/SA-12/SA-17/MX-06 |
| internal/lifecycle/admission.go:112,124 and controller.go:229 | Production actor tuple/cardinality and duplicate org/project/seat checks also encode the old shape | Update and test all connected admission/reservation/endpoint/controller boundaries; a Python alias or registry patch alone cannot enable the topology |
| Deployed old readers versus current Principal/native-session records; source contract at schemas/relay.py and relay.list_instances | A new Principal record caused old installed readers to lose unrelated peer resolution and their own inbox | Existing runtime/protocol and relay compatibility owner closes MX-13 during Increment0 before new-role writes; qualify again in I1/I2/I4; preserve unsupported-authority refusal |

MX-13 distinguishes already-broken legacy N0 binaries from the supported compatibility-capable release N. Inventory actual running client/adapter builds, upgrade or pin N0 to the supported protocol before activating new writes, then prove N-reader/N+1-writer compatibility using supported read projections or equivalent. A new paragraph cannot make unchanged N0 parsers understand new records. No continuing dependence on operator relay or manually selected source modules counts as migration completion.

Increment0 owes a refreshed symbol-level reuse map and actual effect-path trace at its chosen implementation head. The source brief explicitly made no source inspection; this packet must not promote its prose into evidence of deployed features.

## 16. Acceptance, delivery increments and completion

Retain all69 source acceptance cases and16 scenarios, with exact method/result/artifact binding in the companion trace. Initial status is specification coverage only, NOT RUN for implementation qualification. Do not turn an existing unrelated test, a field grep or this review into PASS. Added topology cases are additive and separately identified. Scenario walkthroughs remain synthetic fixtures, not commissions to start new live projects.

| Increment | Concrete scope and exit |
| --- | --- |
| 0 — Ground and reconcile | Exact source/type/route/authority reuse map; current grants; named Oracle/N-Keymaker and actual effect-path prerequisites; MX-13 compatible-reader remediation before new-role writes; inventory and migration exceptions; known blocker owners; reviewed insertion point |
| 1 — Demand and admission | Explicit intent/amendments; deterministic current-policy admission; durable records, reservations, idempotency and outbox; budget/device races and crash consistency before elastic launch |
| 2 — Execution and review | N independently identified Keymakers, bounded helpers, qualified Seraph capacity/backpressure, real controller/bridge/provider binding, checkpoint/replacement/fencing/retirement; preserve acceptance authority |
| 3 — Allocation and controlling | Operation floors, protected work, policy ordering, fairness/stability, cost attribution/settlement, calibrated-or-provisional forecasts and business exceptions |
| 4 — Structural adaptation | Charter-authorised domain/team changes, active-work transfer, full migration/rollback, preserved memory and cross-domain integrated acceptance |
| 5 — Native and observed proof | Actual native intent→allocation→parallel work→independent review→authorised effect→receipt→native result; sustained operation and operator-intervention evidence |

Useful temporary staffing can ship before structural adaptation, but every increment names its achieved/open acceptance cases. The earlier two-Keymaker/two-organisation fault exercise is an early qualification milestone, not a replacement for complete acceptance.

The inline mapping below names requirements whose satisfiability depends on the adopted topology. The source already explicitly permits several Masters and scoped extra reviewers; it does not require a singleton Master. Current implementation restrictions, rather than that source requirement, must change.

| Source cases | Meaning retained under the adopted names | Qualification obligation |
| --- | --- | --- |
| SA-11, SA-12, SA-14, SA-27 | Temporary N Keymakers under existing governance; qualified Seraph review capacity constrains execution and added workers relieve a real bottleneck | Prove independent assignments, useful concurrency, review backlog/backpressure and retirement; I2 with I3 allocation evidence |
| SA-13 | A Seraph that implemented the reviewed portion cannot independently review it | Check producer/contributor lineage and review jurisdiction mechanically; another prompt/vendor/incarnation cannot clear conflict; I2 |
| SA-15, SA-18 | Merovingian delegations are disjoint; component and integrated acceptance stay separate | Oracle coordination cannot acquire those rights; name integration owner and reject overlap; I1/I2 and structural I4 |
| SA-19, SA-20, SA-55 | Four enduring responsibility assignments persist without four always-running processes; permanent changes require a charter activation | Prove sleeping ownership, temporary retirement, active-work transfer and one owner per jurisdiction; I2/I4 |
| SA-28, SA-29, SA-30, SA-56 | Org Architect grants stay separate; shared real capacity and ancestor envelopes cannot be double reserved | Two-org contention, no budget minting, no cross-org context/credential transfer without grants; I1/I3, MX-01–MX-04 |
| SA-39, SA-40, SA-41, SA-54, SA-67, SA-68 | Any mapped role/provider incarnation retains work lineage and cumulative limits; actual mutation paths enforce current authority | Role-by-adapter launch, stale-generation, helper and suspension/bypass tests; I2, MX-06–MX-08 |
| SA-53, SA-66 | Models, new role names and inherited policy cannot mint or amplify grants | Oracle/Merovingian boundaries, current-policy checks, unknown authority and narrowed-envelope behavior; I1/I3 |
| SA-57, SA-58 | Alias/semantic migration preserves identities, obligations and one active allocator while older supported reads remain available | I0 compatibility precondition MX-13; I1/I2 regression; I4 full migration/rollback MX-09/MX-10 |
| SA-60, SA-64 | End-to-end native authorised effect and five operating days remain required despite a convincing role diagram | I5; mixed-org ZEO continuity is additional MX-12 coverage, not a substitute live/observed proof |

All other original cases retain their complete governing source clauses and individual trace rows; this focused mapping does not remove them. The trace has69 original cases plus13 supplemental MX cases,82 acceptance definitions total, all initially unqualified for this new implementation.



Retain source section23 fixture:20 domains,200 initiatives/occurrences,2000 work items,100 queued/current assignments, hierarchical envelopes and at least3 contended resource types;10× record stress. Initial local qualification defaults: demand ACK p95≤500ms over200 commands; structured admission p95≤250ms over200 cases; ordinary coalescing≤2s; missed-event detection≤30s; connected projection freshness≤2s. Record hardware/store/build/OS/adapters and failures; separate model latency. No safety invariant is weakened to meet timing.

Retain policy defaults of15-minute-or-safe-checkpoint stability and at most one automatic structural assessment per domain/day absent material charter evidence; they grant no spend/access/structural authority. Source defaults can be tuned only with concrete equivalent behaviour/evidence and current authority.

Observe five actual operating days after logic qualification, covering competing demand, review constraint, recurring inflow, replacement/outage and retirement. Label synthetic faults separately. Count all operator interventions and minutes by business choice, authentication/access, creative review and routine organisational repair. Target zero routine staffing/relay/reseating interventions within standing mandate and zero unresolved correctness violations; legitimate human checkpoints remain reported. No instantaneous demo can satisfy this observation window.

Safety gates retain the source's six invariants: zero unauthorised launches/effects, zero oversubscribed hard reservations, zero stale-authority acceptance, zero loss of acknowledged work, zero unowned admitted work, and zero silent scope/deadline changes. Add a seventh explicit gate: zero conflicted independent reviews or acceptances, enforcing SA-13 rather than leaving it implicit. Use behavioural interleavings, race tests and process-kill/restart evidence; a race-detector pass alone is insufficient.

At review and acceptance, resolve the artifact's producer/contributor history, delegated implementation helpers and incarnation aliases to durable identities. A person/actor that materially implemented that reviewed portion, or a review helper still controlled by its executing assignment, cannot supply the required independent verdict. Retain real contribution evidence and current jurisdiction; self-declared role labels are insufficient. Unknown/conflicting provenance holds independent acceptance. This is implementation/contribution lineage, not every causal ancestor: merely commissioning work does not automatically disqualify its Merovingian from accepting it. A plan artifact uses its own authorship/review contract. The gate preserves distinct independent review and authorised business acceptance rather than granting Seraph a new execution or acceptance role.

## 17. Required delivery packet and unresolved implementation choices

Every implementation handoff follows source section25: achieved scope; exact reuse map; organisational/authority contract; business policy; resource contract; technical transitions; all16 scenario decisions; every acceptance ID; native evidence; measured/observed results; migration/rollback; and next bounded owner/change. A durable report without actual delivery/acknowledgment is not incorporated work.

No new operator design questionnaire is needed for implementation mechanics covered by existing authority. Increment0 must resolve from live evidence: precise stable role/assignment mapping; transactional boundary for any shared pools; how current adapters enforce real writes; actual review and provider capacity measurements; scope isolation/hosting profile; missing grants; schema cutover protocol; and which existing components own each semantic responsibility. Missing material grants become one consolidated business exception, not invented defaults or repeated task-level approval.

Review this exact artifact with existing Master and Sparring before considering the consolidated design settled. Record their strongest objections, the disposition, and any new revision as a new file. Original source packet and previous revisions remain unchanged. Adoption of this design never implies the code, deployment, native verdict or five-day acceptance has already happened.

## 18. Exact-artifact review disposition

Master verdict msg_ee5d34c1e2c943c3 reviewed Rev2 hash e342c6f9 and co-signed architecture with two bounded deltas. It verified structure/counts and read the full contract, but explicitly did not read the full919-line source. This revision adds the requested inline requirement mapping, supplies the companion trace and names the current Oracle/N-Keymaker source preconditions. No broader source-fidelity attestation is attributed to Master.

Sparring verdict msg_3444f5ef789441f6 was addressed to Master for relay; root consumed that exact durable message directly using current source tools. It co-signed architecture with three bounded deltas and the same full-source-read limit. This revision adds direct E→Seraph access, the seventh independence gate with precise implementation-lineage semantics, and MX-13 with owner/increment and already-broken-reader remediation. Full original source and final contract fidelity is separately reviewed by support that has read both, with its exact boundary recorded in the companion SOW.

The final revision requires a bounded delta check by the same elders. Their final receipts and delivery/incorporation state belong in the companion SOW; this immutable document does not pre-claim them. The source's69 cases and16 scenarios remain unchanged; all13 MX cases and strengthened gates are additional proposed qualification, not implementation PASS.
