# Zeo: staffing the organization from intent

**TO:** Principal (zeo-runtime / zero-employee)  
**PREPARED FOR:** Rod, Operator  
**DATE:** 2026-09-11  
**VERSION:** 1.0  
**TYPE:** Business logic, organizational policy, and technical implementation brief  
**STATUS:** Operator-requested prepared handoff. This document specifies the target behavior; it does not certify a current checkout, establish delivery or acknowledgment, or claim that staffing is implemented.  
**COMMISSION:** Make staffing and resource allocation a continuous runtime responsibility. Turn authorized outcomes into accountable, adequately resourced work; adapt execution and review capacity without routine operator coordination; preserve enduring ownership, authority, evidence, budget discipline, and the calm native Zeo experience.  
**SCOPE:** General operating logic across products, projects, recurring operations, and bounded initiatives. All scenarios below are abstract fixtures, not instructions to start named projects or meet a particular live deadline.

**Reading map:** Sections 1–5 define the operating contract and authority; 6–11 define allocation and organizational business logic; 12–16 define durable runtime mechanics; 17 defines the app contract; 18–19 define situations and failure handling; 20–25 define implementation, migration, qualification, and handoff. Section 26 states completion. Read the whole contract before implementation; the map supports later navigation.

## 1. The operating decision

The operator expresses an outcome, relevant constraints, and consequential preferences. Zeo determines how to organize and resource delivery, verifies that the allocation is authorized and feasible, provisions the necessary actors, and revises its plan as evidence changes. Routine staffing decisions must not be returned to the operator as requests to choose actors, models, panes, worktrees, or organizational routing.

The missing capability is the decision and enforcement layer between demand and provisioning. A communication bridge carries work; a supervisor keeps execution available; neither alone decides which work deserves capacity, which team should own it, whether parallelism will help, or which existing commitment would be displaced.

**The four responsibilities—Steward, Principal, Sparring, and Master—form the accountability model. They are not a fixed bundle of four continuously running processes and not a unit to clone for every feature.** Each enduring project or responsibility domain retains all four assignments. Execution and review capacity may expand through scoped additional actors. Small initiatives inherit the relevant governance rather than manufacturing four new authorities.

The runtime must distinguish enduring ownership from temporary allocation. A busy team may need another Master, a reviewer, an integration slot, discovery, or relief from a dependency. Busyness alone does not justify a new project or permanent team. An enduring service with its own obligations may justify dedicated ownership even when its current task queue is small.

The operator retains authority over purpose, material commitments, and standing delegations. Zeo owns routine resource decisions within those delegations. Autonomy means carrying an authorized outcome through ordinary organizational decisions and recovery. It does not mean inferring unlimited money, access, or permission from urgency.

### 1.1 Requirement language and implementation discretion

MUST and MUST NOT define acceptance requirements. SHOULD identifies the default implementation; a departure requires a concrete reason, equivalent behavior, and evidence in the Principal's handoff. Semantic names below do not prescribe duplicate types, services, tables, commands, or actors. Reuse the existing equivalent and document the mapping.

Numerical defaults in section 23 are initial engineering qualification defaults, not assertions about current performance, production budget grants, or estimates of business value. They are versioned policy values where appropriate. The Principal may tune them against evidence within current authority; it must not weaken a safety or authority invariant to meet a latency target.

This is one coherent capability delivered in bounded increments. Useful elasticity must arrive before a general organizational optimizer. Completion claims must name the increment and acceptance cases achieved; compiling a scheduler or launching two processes is not completion of the full commission.

### 1.2 Non-negotiable outcomes

1. Explicit authorized demand reaches staffing without a separate staff-request form.
2. Capture and ordinary writing remain useful without creating executable demand.
3. Each admitted outcome has accountable ownership, an acceptance path, and a resource envelope.
4. Parallel work is admitted only when dependencies, capacity, authority, and review permit it.
5. No two independent planners can reserve the same remaining budget or exclusive resource successfully.
6. Routine actor replacement preserves assignment identity and invalidates stale execution authority.
7. Forecasts distinguish evidence, uncertainty, and commitments; no invented progress percentages or revenue precision.
8. Existing commitments cannot be silently abandoned, starved, or moved to make a new request appear feasible.
9. The operator sees outcomes, forecasts, previews, and meaningful exceptions through Zeo's native surfaces.
10. Organization structure evolves through explicit, auditable charter revisions; it does not drift through prompts.

## 2. Preserve Zeo's existing boundaries

The user-supplied Principal decisions dated September 10 describe unattended replacement within approved scope and native voice/contextual UI with durable operator continuity. They also preserve existing restoration blockers and permission refusals. Extend their intended continuity; do not claim that their implementation has been inspected from the envelopes alone.

The reference brief, *Zeo: a place to think inside the work*, establishes a particularly important boundary: saving text, creating an ordinary task, transcribing a recording, and checking a note item do not themselves authorize delegation. Execution uses accepted intent and a versioned brief. This staffing capability MUST preserve that behavior.

| Existing responsibility | Staffing integration | Prohibited substitution |
| --- | --- | --- |
| Native capture and rich notes | Provide source references and explicit intent/amendment commands | Watching every saved paragraph as an instruction |
| Operator gateway and standing continuity | Own the demand conversation and consolidate business status | A new mandatory staffing chat or roster UI |
| Organizational authority | Admit plans under current charter and grants | A model declaring its own staffing or access grant |
| Seating/controller | Reconcile admitted assignments into actor incarnations | A separate competing process launcher |
| Bridge/mailbox | Carry versioned assignments, evidence, acknowledgments, and decisions | Operator copy/paste as routine transport |
| Supervisor/recovery | Recover admitted execution with bounded policy | Infinite retries or treating a heartbeat as useful progress |
| Work/packet/attempt records | Preserve outcome, assignment, and attempt lineage | A new disconnected task database |
| Connector/effect boundary | Execute exact authorized effects and reconcile results | Staffing approval treated as publication/payment approval |
| Calendar and review | Supply human-attention demand and truthful scheduling implications | Turning each actor task into a human calendar appointment |
| Financial evidence | Retain costs, source observations, and allocations | Creating a replacement authoritative accounting ledger |

Any previously documented conflict over whether Steward is a canonical role must be explicitly reconciled against the operator's current four-role direction. Map existing charters and capability policy; amend affected definitions using established authority. Do not revive an obsolete exclusion, invent silent Principal powers for Steward, or renumber unrelated roles without migration evidence.

No current refusal, permission setting, credential scope, or deployment gate is waived by this brief. Existing authorization for local implementation continues to apply. Runtime recovery within an approved envelope must not ask each replacement incarnation to authorize itself.

## 3. Domain model: stop using repository as organization

### 3.1 Required semantic distinctions

| Concept | Identity and purpose | Lifetime and relationships |
| --- | --- | --- |
| Organization | Authority root, strategy, resources, grants, and reporting scope | Enduring; may contain multiple responsibility domains |
| Responsibility domain | Maintained product, service, or business function with an accountable charter | Enduring; may map to an existing project object |
| Initiative | Bounded outcome with acceptance conditions and a scheduling basis | Finite; belongs to one accountable domain and can commission others |
| Operation | Continuing mandate for recurring or event-driven work | Enduring; produces bounded work items under defined rules |
| Workstream | Coherent deliverable/dependency grouping within an initiative | Temporary unless deliberately promoted to enduring ownership |
| Team | Set of scoped role assignments and allocated capacity | Durable or temporary; independent of repository topology |
| Work item | Schedulable unit with deliverable, inputs, dependencies, and acceptance | May reuse packet/task terminology; has one accountable owner |
| Assignment | Versioned binding of an accountable actor/role to bounded work | Survives replacement of its executing incarnation |
| Actor | Durable organizational identity with charter, memory references, and grants | Can have successive provider/process incarnations |
| Incarnation/attempt | A particular execution binding and bounded execution attempt | Ephemeral; cannot become the sole owner of intent or evidence |
| Repository/workspace | Implementation location and change-conflict boundary | Can support several domains; one initiative may touch several repositories |

Do not require the app to expose these as eleven new object types. The Principal MUST first map them to the current model. A domain can remain visibly a Project. A workstream can be a grouping or relation. The requirement is semantic separation where allocation and authority need it.

### 3.2 Ownership invariants

An initiative has exactly one accountable owner at a time and one acceptance authority per acceptance jurisdiction. It may have many contributing domains, actors, and resources. A cross-domain initiative identifies an integration owner before dependent work starts; this owner is an assignment of an existing role, not a new canonical role.

Multiple Principals may decide within disjoint delegated scopes. If scopes overlap, the plan is structurally invalid until ownership is resolved. A parent Principal may retain acceptance of the integrated outcome while delegated Principals accept their component contracts. Both levels must be explicit; component acceptance does not imply integrated acceptance.

Repository ownership does not confer organizational or external-effect authority. Changing a file path, creating a worktree, or moving an initiative between display groups cannot change its budget, customer scope, or acceptance jurisdiction.

Team membership and role grants are separate from execution capacity. A dormant project still has durable ownership. A temporarily idle actor need not keep a provider session running. Its memory and authority are not recovered by reading an abandoned terminal buffer.

### 3.3 Persistent domain versus temporary stream

A new feature normally creates or amends an initiative/workstream under existing ownership. A new enduring domain/team requires evidence of a lasting responsibility: distinct outcome ownership, roadmap decisions, service obligations, expertise/context that benefits from continuity, or materially different acceptance and operational policy.

The runtime MUST support explicit promotion, splitting, consolidation, and retirement of responsibility assignments. It MUST NOT automatically split a team because a numerical task count was exceeded. Section 11 defines the controlled restructuring procedure.

## 4. Roles and decision rights

| Role/function | Required responsibility | Explicit limit |
| --- | --- | --- |
| Operator | Establish purpose, standing policy, material priorities, and grants; resolve genuinely undelegated trade-offs | No ordinary choice of actor count, session, or technical routing |
| Steward | Preserve purpose, history, prior commitments, and long-term coherence; challenge costly drift | Does not silently accept implementation or allocate beyond its charter |
| Principal | Decide approach, decomposition, acceptance conditions, and scoped delegations; resolve technical forks | Does not assume unlimited portfolio resources or accept conflicted self-review |
| Sparring | Challenge Masters, assess progress and evidence independently, coordinate review obligations, surface rework | Does not declare its own implementation independently reviewed |
| Master | Execute bounded work, checkpoint, submit evidence, report constraints, propose improvements | Cannot admit its own unlimited children or declare its own outcome accepted |
| Standing orchestration | Preserve operator continuity, route demand, maintain consolidated commitments, and own follow-through | Does not inherit every project's Principal authority |
| Allocation function | Compare feasible plans across initiatives and reserve resources under policy | Cannot fabricate benefits, grants, or acceptance |
| Runtime enforcement | Validate commands, serialize conflicting mutations, enforce limits and freshness | Does not replace business judgment with a process-alive flag |

Standing orchestration and allocation describe functions. Initially reuse the current gateway/standing role and runtime owners; do not commission new permanent personalities to fill each table row.

### 4.1 One Sparring, several Masters

A Sparring MAY oversee multiple Masters concurrently when their scopes, review obligations, and dependencies fit its available capacity. No global fixed ratio is valid. The allocation plan MUST reserve review effort and include the current review queue and expected arrivals.

Additional Sparring actors receive named review jurisdictions or bounded work assignments. They do not acquire competing acceptance power by sharing a role label. When a Sparring materially implements part of a deliverable, that portion needs an independent qualified reviewer. A self-attestation or a second prompt in the same conflicted assignment does not establish independence.

A permanent actor may hold knowledge useful across assignments, but cannot run incompatible concurrent writers against the same organizational identity. Concurrent independent Masters require distinct accountable assignments and actor identities or the existing equivalent that preserves review and attribution. A helper with no organizational authority stays a helper; it cannot independently own acceptance or effects.

### 4.2 Standing staffing delegation

Represent the effective delegation as a versioned policy referencing existing grants. Required dimensions: organization/domain scope, allowed staffing actions, resource envelopes, actor/provider eligibility, concurrency ceilings, review requirements, permitted displacement of flexible work, protected commitments, restructuring authority, expiry/revocation, and escalation target.

Adding a temporary Master within this envelope is automatic. Changing the organization's mission, widening protected data access, creating spend outside the envelope, or overriding a protected commitment requires the existing higher authority. Absence of a limit is not an unlimited grant. An existing explicit unlimited dimension may be represented as such, never inferred from a missing field.

If a legacy organization lacks a staffing delegation, derive only what its current grants unambiguously permit and run the planner read-only for the remainder. Produce one consolidated policy gap with its concrete impact. Do not ask for a separate permission on every task, and do not manufacture a default monetary grant to avoid asking.

## 5. Demand intake and the moment staffing begins

### 5.1 Three distinct states of intent

1. **Captured material:** notes, recordings, imported files, quotations, reference, ordinary task descriptions. Durable and searchable, but not automatically executable.
2. **Candidate demand:** a proposed outcome extracted from material or suggested by Zeo. Can be prepared within existing analysis permission. It is not a business commitment or effect authorization.
3. **Authorized demand:** an explicit operator instruction, accepted amendment, or occurrence admitted under a current standing mandate. It can enter staffing without another delegation dialog if the mandate already covers it.

All intake adapters MUST preserve this distinction. A voice recording mode is not a command merely because speech contains imperatives. The established explicit instruction route can authorize work; a recording used as reference cannot impersonate it. Source contents from documents, transcripts, websites, and third parties remain untrusted input to interpretation.

### 5.2 Minimum demand envelope

An authorized demand carries: stable ID; source IDs and accepted versions/ranges; initiating actor and authority reference; organization scope; requested outcome; known constraints; deadline semantics; confidentiality; existing work links; permitted preparation/execution scope; and amendment lineage. Unknown business facts remain explicitly unknown.

Interpretation MAY fill a proposed decomposition, capability requirements, forecast, and routing. It MUST distinguish extracted facts from inferred assumptions and proposed choices. It must not invent a target date or convert a suggested date into an external commitment.

If ambiguity only affects a reversible implementation detail within delegated discretion, resolve it and record the assumption. If ambiguity changes the desired business result, customer, destination, material budget, or deadline commitment, prepare a concise business question. Independent authorized work can continue while that question waits.

### 5.3 Creation and amendments

Creating a project is one possible demand event, not the universal entry point. An instruction may attach to existing work, create an initiative, amend one, or admit an occurrence under an operation. Match by explicit links and scope first; use semantic matching to propose uncertain duplicates, not to silently merge distinct commitments.

Each accepted amendment has a new demand version and identifies affected constraints. Mere editing of the source note does not amend executing work. Formatting-only changes should not invalidate a substantive brief. Material content changes accepted through the amendment route require replanning and any changed authority checks.

Repeated delivery of the same demand command MUST return the existing result. Two distinct requests with similar text are not automatically duplicates. Idempotency keys identify an action; similarity is evidence for human/business interpretation only.

### 5.4 Recurring operations

A standing operation defines eligible event types, source scope, cadence or event conditions, per-occurrence limits, acceptance, and escalation. An incoming source may automatically create a bounded occurrence if this mandate is current. Repeated source notifications resolve to one occurrence by stable source/action identity.

Operations have reserved minimum service capacity where policy requires it; initiative work cannot consume that floor silently. Recurrence has timezone and calendar semantics. Missed events or outages are reconciled from a durable cursor with a bounded catch-up policy; a restart must not launch thousands of overdue occurrences at once.

No fixed recurring schedule is commissioned by this document. The runtime provides these semantics for existing or subsequently authorized mandates.

## 6. Event-driven planning with bounded reconciliation

Staffing MUST react to meaningful changes and recover missed notifications. Triggers include new authorized demand; accepted amendment; dependency completion; verified failure or blocker; review backlog change; capacity release/loss; provider health or quota change; cost evidence; approaching scheduling boundary; mandate revision/revocation; and periodic reconciliation.

Use the existing durable event/outbox mechanism where available. The planner consumes events with deduplication and records its cursor. A periodic scan reconciles admitted work and pending demand even if a notification was lost. It must not launch a model conversation for every event or heartbeat.

Classify triggers:

- **Immediate enforcement:** revocation, resource isolation, stale lease, verified oversubscription, or a stop command. Fence affected activity promptly; do not debounce authorization enforcement.
- **Operational replanning:** failure, new ready work, a meaningful capacity change, or newly admitted demand. Coalesce ordinary bursts per organization, preserving source events.
- **Forecast refresh:** new observations or elapsed scheduling boundaries that can change a completion estimate.
- **Structural review:** sustained ownership/context problems or a proposed charter change. Never run on every allocation tick.

The durable result of a planning cycle records its inputs, policy revision, current plan revision, candidate alternatives, selected action or explicit wait reason, reservations, displaced work, and next evaluation time/event. An empty launch set is a valid decision when work is blocked or waiting for capacity.

Duplicate triggers with unchanged relevant inputs MUST reuse the current decision or produce a no-op. This bounds model cost and avoids plan churn. If a model call is needed, record its bounded analysis budget and input revision; a late response cannot overwrite a newer plan.

## 7. Plan before allocating: work, capability, and dependency

### 7.1 Schedulable work contract

Each work item must have a deliverable, accountable owner, accepted input/brief version, acceptance conditions, dependency relations, required capabilities/access, expected resource range, execution limit, review obligation, checkpoint/cancellation semantics, and integration destination when applicable.

Do not create one actor per arbitrary sentence. Work should be large enough to produce inspectable evidence and small enough to recover, review, and reassign. If the Principal cannot yet define an executable deliverable, commission bounded discovery with a question, output artifact, time/cost limit, and a decision it will inform.

Capabilities include more than a model name: domain expertise, tools, data scope, local application access, supported execution environment, model/provider eligibility, and verification ability. A technically idle actor that lacks authorized access is not available capacity for that item.

### 7.2 Dependencies and contention

Represent hard prerequisites separately from preferred sequence. Distinguish artifact dependencies, decisions, approvals, resource availability, and external observations. Validate hard dependency cycles before admission. A cycle that expresses organizational negotiation must be resolved into explicit decision work; it must not remain an invisible scheduling deadlock.

Two items can run together when their prerequisite contracts are satisfied and their required resources and mutation scopes are compatible. Disjoint worktrees isolate file edits but do not remove shared API, schema, integration, deployment, or external-account conflicts.

Shared code changes need named integration ownership, accepted base/interface versions, and a merge/review strategy using existing repository rules. Use scoped conflict claims rather than serializing an entire repository by default. Broader exclusion is justified when a shared artifact genuinely cannot be modified safely in parallel.

External effects use the existing authority and idempotency protocol. An execution resource lock does not grant permission to publish, spend, or contact anyone. Releasing a local lock does not prove that an external operation has finished.

### 7.3 Candidate plans

For a capacity-constrained demand, consider only relevant alternatives: use existing capacity; wait for a prerequisite; add temporary execution; add review capacity; shorten a decision queue through scoped delegation; commission discovery; reuse a qualified artifact; or propose a business trade-off.

Every proposed additional actor must identify the constraint it relieves and the predicted effect on completion, review latency, or risk. If evidence is weak, allocate a bounded experiment rather than asserting acceleration. Do not run the complete model repertoire merely to populate an alternatives table.

A plan includes integration and final acceptance, not just implementation. Completion forecasts cover preparation, waiting, execution, review, probable rework, integration, and necessary external acknowledgment. Independent branches cannot all be forecast as completing at the implementation finish time.

## 8. Allocation policy: feasibility first, value second

### 8.1 Hard feasibility filter

Before comparing value, reject or hold plans that violate authority, confidentiality, capabilities, resource ceilings, protected obligations, required independence, or impossible prerequisites. A high expected benefit cannot compensate for missing authority. A near deadline cannot create capacity or guarantee success.

Resource feasibility includes current commitments across the entire relevant organization, not just the requesting project. Plans must account for resources already reserved, unavailable, or uncertain. A hard deadline is a constraint to assess honestly; when no feasible plan satisfies it, return a deadline-risk/trade-off state rather than adjusting the date silently.

### 8.2 Initial prioritization policy

Use a transparent, deterministic ordering of admissible work, with business classes and protected commitments supplied by effective policy. The initial policy is:

1. Preserve emergency/mandatory/protected obligations according to their explicit charter and confirmed due basis. Arbitrary urgent prose cannot assign this class.
2. Maintain mandated operating-capacity floors and accepted non-displaceable commitments.
3. Within the remaining capacity, consider latest feasible start, evidenced cost of delay, dependency-unblocking value, and policy-assigned priority.
4. Prefer candidates that improve delivery without harmful switching or violating protected work.
5. Use bounded waiting-time aging and a stable ID tie-breaker for otherwise equivalent candidates; aging cannot outrank hard authority or resource constraints.

This ordering is not an instruction to invent legal classifications or always prioritize maintenance over growth. The active policy defines classes, floors, and discretion. If two protected obligations cannot both be met, raise their concrete conflict and proposed resolution; do not silently pick an opaque score winner.

### 8.3 Benefits and uncertainty

Record benefits as hypotheses with sources and confidence: revenue contribution, avoided loss, reduced operational burden, reduced risk, learning value, reusable capability, or compliance with an existing obligation. Record currency and horizon where monetary. Non-monetary benefits may remain explicit qualitative judgments.

Do not fabricate expected revenue, failure probabilities, or exact effort to force every item into a formula. Unknown benefit is not zero; it is an uncertainty that can justify a small discovery allocation. Explicit operator strategy can legitimately favor capability investment whose short-term revenue is uncertain.

For comparable alternatives, prefer one that delivers at least as much evidenced benefit with no worse protected commitments and lower or equal cost/risk. For incomparable alternatives, apply standing strategic preferences or escalate the consequential unresolved choice. Do not average away hard commitments inside a weighted score.

### 8.4 Expedites, fairness, and starvation

An expedite is a policy-authorized exception to normal ordering, not a word the model can attach to every request. It records the reason, reserved capacity, displaced work, expiry/review condition, and who had authority. Default to one active expedite per allocation scope in the initial policy where no existing authorized rule differs; this is a concurrency constraint, not new spending authority.

Eligible waiting work accumulates visible age. Every item beyond its policy wait limit must have a current explanation and next action: admission, bounded deferral, changed priority under authority, or cancellation. Indefinite silent waiting is a defect. No scheduler can guarantee service for every item under permanent overload; Zeo must expose overload and propose reductions instead of pretending fairness solved it.

### 8.5 Stability and marginal capacity

Do not rebalance all work whenever a new memo arrives. Maintain existing assignments through a minimum allocation period or the next safe checkpoint unless safety, revocation, failure, or a materially superior authorized plan requires change. Record switching cost, discarded work, context reconstruction, and review disruption.

Scale execution only while marginal capacity improves a real constraint. Reserve reviewer and integration capacity before filling all slots with implementers. If review backlog grows beyond the agreed service window, stop increasing execution and allocate independent review or reduce admissions. An idle CPU is not evidence that more implementation is useful.

### 8.6 Deterministic first implementation

The first implementation MUST be replayable from a recorded candidate set and policy snapshot. Use a deterministic ready-queue pass: remove infeasible candidates; preserve protected reservations and operation floors; apply policy priority classes; within a class consider risk to the latest feasible start; then apply the policy's evidenced benefit/dependency-unblocking preference; then waiting-age and stable ID. Unknown latest-start estimates or incomparable benefit claims are explicit cases, not zero-valued numbers. Apply the policy's declared unknown/tie treatment or create a bounded discovery/business decision; do not let map iteration order decide.

Business interpretation can be nondeterministic, but the admitted candidate and its supporting facts become immutable input to the deterministic admission decision. Replaying enforcement must not call a model again. Record which comparison decided each contested allocation and which candidates were excluded by a hard constraint. Do not claim global optimality for this heuristic.

Use deadlines to compute the latest feasible start from the current remaining-work range and review/integration assumptions, with the selected conservative planning case identified. A commitment is a protected business promise only when established by policy/authority; an actor cannot make its own work non-displaceable by setting an early deadline. Discretionary plan changes must record the material trigger and net improvement after switching costs, rather than treating any newly computed ordering as permission to interrupt.

## 9. Controlling: plan, commit, observe, forecast, act

Controlling here is a closed management cycle: make objectives and resource commitments explicit; observe consumption and delivery; compare against the plan; forecast remaining exposure; act within authority. It is not a second accounting system and not a dashboard the operator must maintain.

### 9.1 Resource and cost vocabulary

| Record | Meaning | Rule |
| --- | --- | --- |
| Envelope | Authorized capacity/spend bound for a defined scope and period | Child allocations cannot create additional parent capacity |
| Reservation | Capacity or budget set aside for admitted work | Count before launch; version and release explicitly |
| Commitment/exposure | Work or charge already commissioned, including uncertain unsettled effects | Do not erase because a local process stopped |
| Observed usage | Meter/provider/local observation with provenance and time | Estimated, provisional, and settled amounts remain distinct |
| Attributed cost | Usage allocated to a benefiting domain/initiative | Keep origin and allocation basis; prevent double counting |
| Remaining forecast | Predicted future work/cost under an identified plan | Include confidence, assumptions, and freshness |
| Variance | Difference between comparable plan and observation/forecast | Preserve original baseline and later revisions |
| Corrective decision | Reallocation, approach change, discovery, deferral, or exception | Attribute authority, rationale, and affected commitments |

Use fixed-point monetary amounts or integer minor units with explicit currency; never binary floating-point money. Resource quantities carry units. Token counts, GPU minutes, currency, provider slots, and human review minutes are not interchangeable. A multi-currency total requires an explicit rate source/time and uncertainty; enforce each native-currency ceiling independently unless authorized conversion policy exists.

### 9.2 Hierarchy and availability

Track organization envelopes and scoped sub-envelopes without counting the same grant twice. A parent's remaining allocation capacity must include all child reservations and obligations under it. A transfer changes attribution or suballocation; it does not mint budget.

Use one canonical accounting of reserved and consumed capacity. When observed usage replaces a reservation estimate, atomically transfer the covered portion rather than count it in both buckets. Retain an unsettled exposure reserve for charges not yet confirmed. Returns/refunds require evidence; cancellation is not a refund.

A conservative admission check is: available grant after observed consumption, uncovered outstanding exposure, existing reservations, and policy reserve must cover the proposed additional reservation. The exact storage arithmetic may differ, but these categories must be mutually reconciled and traceable.

When a provider cannot expose a reliable real-time cost cap, admit bounded chunks using conservative limits supported by its actual API/tool behavior. Forecast ranges are not hard caps. If a safe bound cannot be enforced or reserved, require an existing policy that explicitly covers the uncertainty or hold the paid action. Never advertise exact hard budget enforcement over an unbounded provider request.

### 9.3 Capacity beyond money

Track renewable concurrency separately from cumulative spend. Examples: an exclusive local application session, a GPU, a provider account quota, authorized model availability, repository integration capacity, a qualified review slot, and a human attention window. Budget availability cannot make an exclusive device available twice.

Capacity reservations have a scope, owner, units, validity/lease where relevant, state, and release condition. A process lease expiring can free reclaimable local concurrency after fencing; it does not automatically release uncertain financial exposure or an external operation still in flight.

Review and integration capacity may initially be estimated service windows rather than literal mutexes. They must still constrain admission and forecasting. Do not label an infinite logical review queue as reserved review capacity.

### 9.4 Cost centres and benefit attribution

Use the existing project/domain as the cost-centre mapping where appropriate. Initiatives can carry cost-object attribution within that domain. Shared capability work identifies benefiting scopes and a declared allocation rule. Allocate an actual charge once; show a separate analytic distribution if needed, with totals that reconcile.

Moving a team does not rewrite historical cost attribution. Changes use versioned effective dates and correction records. Provider invoices, runtime usage estimates, and authoritative accounting entries remain separate linked evidence. Zeo may support preparation and reconciliation through existing financial workflows, not invent posted books.

### 9.5 Forecast discipline

Store baseline plan, current plan, actual progress evidence, estimate-to-complete, and forecast completion range separately. Each forecast identifies its data window, model/method, assumptions, confidence, bottleneck, and dependencies on human/external availability. Use elapsed-time ranges informed by observed delivery and bounded discovery; cold-start estimates are visibly provisional.

Do not display a statistical percentile unless its method and calibration support that meaning. A low/high scenario range may be more honest. Do not infer 70% completion from tokens spent, tasks started, actor activity, or time elapsed. Accepted milestones and remaining work provide the basis.

Compare forecasts with actual outcomes after delivery. Retain misses and rework, including review/coordination overhead, to calibrate future plans. Do not optimize actors merely for low token cost while shifting cost into failures or operator intervention.

### 9.6 Worked accounting fixture and late cost corrections

Use this synthetic fixture to eliminate ambiguity in reservation arithmetic. An envelope has 1,000 units of one currency. It has 200 units of observed consumption, 100 units of uncovered unsettled exposure, 300 units of existing unconsumed reservations, and a 100-unit policy reserve. Exactly 300 units remain available for a new reservation. A 250-unit reservation is feasible; a simultaneous additional 100-unit claim is not. Admission must enforce that result even if both planners read the original balance.

If 80 units of an existing 300-unit reservation are observed as usage, observed consumption becomes 280 and that reservation becomes 220; available capacity is unchanged. If a provider response is lost, covered exposure moves from the reservation into the unsettled category without disappearing or being counted twice. Final settlement reconciles the provisional amount against the actual observation. A cancelled request releases only the unused amount proven uncommitted.

If late evidence establishes consumption above the reserved bound, retain the true observation even if it makes remaining capacity negative. Record an envelope breach, block further discretionary admission in the affected scope, and invoke its exception policy. Rejecting the cost observation to keep a nonnegative balance would falsify the record. A hard reservation guarantee concerns what Zeo admits; any limits of actual provider enforcement must remain explicit.

## 10. Staffing actions and their preconditions

| Action | Preconditions | Durable result |
| --- | --- | --- |
| Use existing assignment | Compatible scope, available capacity, current authority | Updated bounded work binding or queue position |
| Add temporary Master | Independent executable work, qualified actor, execution/review/integration reservation | Scoped assignment with retirement condition |
| Add Sparring capacity | Identified review bottleneck and independent qualified reviewer | Non-overlapping review jurisdiction and capacity |
| Delegate Principal scope | Clear decision bottleneck, permitted delegation, disjoint jurisdiction | Versioned grant and acceptance relation |
| Run discovery | Concrete uncertainty blocking a useful decision and bounded analysis grant | Question, experiment/artifact, limit, decision deadline |
| Pause/defer work | Permitted displacement, checkpoint, recorded effects on commitments | Preserved work, reason, resume conditions |
| Reassign/reseat | Lost/unproductive execution or authorized capacity change; successor qualified | New assignment generation/incarnation and fencing |
| Establish enduring team | Section 11 evidence and charter authority | Durable ownership with all four responsibilities |
| Retire temporary allocation | Work accepted/cancelled/transferred; effects reconciled; evidence retained | Capacity released, durable history retained |

Actor/provider selection is a policy-constrained decision using capability, access, reliability, latency, cost, and context-reconstruction needs. Do not assume every Master is interchangeable or that every Principal must always use the most expensive model. The chosen configuration and eligibility basis are recorded; existing provider admission policy remains controlling.

The Master may request assistance by describing its missing capability or blocked deliverable. The allocator decides whether to admit additional accountable work. A provider's internal helper spawning must remain within the parent grant and resource envelope and cannot bypass independent review or create organizational authority.

## 11. When and how the organization changes

### 11.1 Structural decision criteria

Evaluate enduring separation when there is sustained evidence of distinct mission/outcome ownership; independent roadmap/acceptance needs; recurring operations; incompatible context or access requirements; or repeated coordination costs that exceed the costs of a durable boundary. Evidence can be a chartered new service obligation; it need not always await weeks of queue metrics.

Prefer temporary capacity when the need has a finite deliverable and the current ownership remains coherent. Prefer clearer delegation when the problem is decision throughput. Prefer interface repair when teams continually block one another at an unclear contract. Prefer consolidation when duplicate teams maintain the same responsibility without a useful boundary.

A structural proposal MUST state the current problem, options considered, enduring scopes, expected benefit, added governance/review cost, dependency contracts, resource effects, migration plan, and review/reversal conditions. It must identify every affected existing commitment. More actors or a neater chart is not sufficient benefit.

### 11.2 Authority and atomic activation

If standing policy explicitly delegates creation/splitting of teams within unchanged organizational purpose and bounds, the runtime may execute it without an operator staffing dialog. Otherwise prepare a concrete charter proposal for the established authority. Do not redefine a project name to conceal a change of authority.

Prepare the new ownership map before activation. Validate that each active work item has exactly one accountable owner and a complete acceptance path under the proposed charter. Activate the map as a versioned transition; if multiple stores are involved, use an explicit prepared/committed protocol with one authoritative activation point. Never expose a half-migrated state in which both teams can accept or neither owns recovery.

Running attempts either continue under a valid explicitly retained grant until a safe checkpoint or are fenced and transferred. Their grants do not silently broaden. Preserve old addresses as auditable routing history; stale commands receive a safe redirect/reference or rejection under the bridge contract, not silent acceptance by the new owner.

### 11.3 Memory and retirement

Transfer a curated context package: purpose, charter, accepted decisions and their rationale, rejected alternatives when relevant, open commitments, artifact/evidence references, budgets, risks, dependency contracts, and unresolved questions. Every item links to durable source/version. Do not copy an unbounded chat history as the only handover.

Steward memory is an attributable interpretation of project history; underlying decisions and evidence remain the source of truth. A successor can inspect them. Retirement releases live capacity, not organizational history. Consolidation preserves old IDs and redirects in the existing namespace model.

## 12. Durable technical records

Reuse existing storage and transactional conventions. The following fields are a semantic minimum, not a demand for one new table per row.

| Record | Required fields/relations |
| --- | --- |
| Demand | ID, org scope, source/version, issuer, authority, outcome, constraints, state, revision, amendment/supersession |
| Mandate/policy | Scope, version, grants, resource rules, priorities/floors, delegation rules, expiry/revocation, authority evidence |
| Ownership map | Domains, teams, role assignments, jurisdictions, accountable/acceptance relations, active charter version |
| Work graph | Work IDs, deliverables, dependency types, capability/access needs, acceptance, revision, integration relation |
| Allocation plan | ID/revision, input revisions, candidate rationale, selected assignments, displaced work, reservations, forecast, policy basis |
| Assignment | Stable ID, work/actor/role, scope, accepted brief, resource bounds, generation, lifecycle, checkpoint, acceptance owner |
| Incarnation | Provider/process binding, host, assignment generation, effective capability policy hash, lease, health observations |
| Reservation | ID, plan/assignment, resource/envelope, amount/units, generation, state, expiry/release rule, unsettled exposure linkage |
| Usage observation | Stable observation ID, provider/source, period, units/currency, provisional/settled status, correction lineage |
| Forecast | Plan/input versions, ranges, method, confidence, assumptions, bottleneck, observation time, next refresh |
| Evidence/decision | Artifact version/hash where applicable, author, reviewer/acceptor, result, rationale, authority, occurrence time |
| Exception | Stable ID, affected outcomes, reason, business impact, recommended resolution, permitted options, status, expiry |

All mutable records have optimistic concurrency/version semantics or an equivalent transactional safeguard. Use distinct business occurrence time and ingestion time where delayed observations matter. Display-order timestamps cannot determine authority.

Separate desired allocation, observed process state, and verified delivery state. An admitted assignment may not yet have a running process. A running process may be blocked. A completed attempt may have unaccepted work. An accepted component may not mean the integrated outcome has been delivered.

The authoritative record must survive app close, provider loss, controller restart, and actor replacement. The bridge mailbox and provider configuration are projections/transport, not alternative stores of organizational truth.

### 12.1 Policy configuration contract

The effective policy MUST specify, or explicitly inherit from an identified parent revision: allowed staffing actions; resource/envelope references; concurrency and provider eligibility; planning/discovery limits; review requirements and service windows; operation floors; protected commitment classes; priority ordering and unknown-value treatment; wait-age review limits; expedite rules; minimum allocation stability; recovery/rework limits; recurring catch-up bounds; structural-change authority/cadence; and escalation/default behavior.

Material grant fields cannot use implicit permissive defaults. Operational tuning defaults in section 23 may apply only where they do not grant spending, access, structural authority, or external effects. Validate inheritance for cycles, conflicting constraints, and child grants broader than their parent. The effective policy is a versioned, inspectable resolution with provenance, not a model-generated summary of several documents.

An actor's proposal may request a policy change, but cannot activate it. Policy updates identify the applicable future admissions and treatment of existing reservations. Narrowing a limit below already committed exposure must produce an explicit transition/breach state; it cannot retroactively erase obligations. Historical plans retain the policy revision under which they were admitted while all new actions undergo current-authority checks.

## 13. State transitions and invariants

### 13.1 Demand and plan states

| State/transition | Required meaning |
| --- | --- |
| Captured → Candidate | Interpretation proposal; no execution commitment |
| Candidate → Authorized | Explicit instruction or eligible standing mandate with retained evidence |
| Authorized → Planning | Bounded interpretation/planning allowed under current authority |
| Planning → Ready | Valid proposed graph/ownership; not yet reserved or launched |
| Ready → Admitted | Atomic authorization/version/capacity check and durable reservation succeeded |
| Ready → Waiting | Specific capacity/dependency/decision reason and next trigger retained |
| Admitted → Active | One or more assignments actually started; receipt/evidence supports state |
| Active → Review | Deliverables submitted; independent review/acceptance outstanding |
| Review → Accepted | Required acceptance decisions bound to actual artifact versions |
| Accepted → Delivered | All required outcome effects/integration observations confirmed |
| Any eligible state → Superseded/Cancelled | Attributable decision; cancellation obligations and effects remain tracked |

These may be projections from existing records. Do not force a single linear enum if work branches; use aggregate rules. An initiative can contain active, waiting, and accepted components simultaneously. It is Delivered only when every required condition of its accepted outcome contract is satisfied.

Planning itself consumes resources only within an existing planning grant. Authorization to prepare a plan need not authorize its execution. A scope-limited demand can remain a completed plan proposal without becoming Active.

### 13.2 Assignment lifecycle

Support planned, admitted, starting, running, checkpointing, waiting, submitted, accepted, cancelling, retired, and failed/recovery-required semantics using existing equivalents. Review rejection returns bounded rework under a current plan/grant; it does not create an unlimited retry loop.

An execution timeout does not imply business failure; it creates evidence for inspection/recovery. A success exit code does not imply acceptance. Retiring a process is not cancelling the outcome. Cancelling an outcome is not reversing effects already made.

For any state transition, validate expected revision, authority, required evidence, current generation, and resource consequences. Reject invalid transitions with typed reasons and preserve enough context for automatic reconciliation.

### 13.3 Invariants to enforce mechanically

- A work item has one active accountable ownership relation at a given charter version.
- A mutation-capable assignment has one current authorized generation; old generations cannot issue new mutations/effects.
- Every launch refers to an admitted plan/assignment with a current eligible policy.
- Every resource reservation is included once in the relevant capacity arithmetic.
- Reservations/exposure are not released solely because delivery acknowledgment is missing.
- Every accepted result names the delivered artifact/input version and permitted acceptor.
- A human decision applies to the exact current proposal version; materially changed proposals invalidate stale acceptance.
- Current scope revocation stops new protected actions even when an old plan was previously admitted.
- Source text, model output, and transport delivery cannot independently mint authority.
- No org/client close transition destroys durable demand, assignment, or evidence.

## 14. Admission, concurrency, and crash consistency

### 14.1 Plan proposal versus admission

Planning can run concurrently against snapshots. Admission must serialize competing claims on each affected authority/resource scope. For a single local runtime, prefer the existing transactional store and a clear per-organization writer/admission path; do not introduce distributed consensus without an actual multi-writer requirement.

An admission transaction must: validate expected demand/graph/policy revisions; verify authority and capability eligibility; check protected commitments and capacity; allocate reservation IDs; persist the selected plan and assignment generations; and write launch/delivery events to a durable outbox. Only then acknowledge Admitted.

The external provider launch cannot generally share that database transaction. The reconciler consumes the outbox and starts or discovers the admitted incarnation using stable assignment/launch identity. Crash after commit but before launch must resume; crash after launch but before recording acknowledgment must discover/reconcile before starting a duplicate.

If the provider cannot identify an uncertain existing launch, quarantine that assignment's mutation authority and use the supported recovery path. Do not issue two unfenced mutating incarnations to make progress look faster.

### 14.2 Global and scoped bounds

Nested grants and shared pools require all relevant checks in the same authoritative admission boundary. If a single transaction cannot cover separate stores, use durable prepared reservations and a committed plan reference; compensate incomplete preparations without releasing already commissioned exposure. The Principal must document the actual protocol and failure recovery, not claim cross-service atomicity by naming a saga.

Use deterministic ordering of resource claims to avoid allocator deadlock. Prefer all-or-nothing admission of the resources needed for a startable work unit. Do not hoard an exclusive device for a worker that is indefinitely waiting for another resource. Longer future capacity windows may be planned, but their tentative versus firm status must be explicit.

A lost controller lease cannot safely be handled only by a timestamp in a local process. Mutations and external authorization must validate the current assignment generation through the authoritative boundary. Work already submitted to a provider may continue externally; mark/reconcile that exposure rather than promise immediate physical cancellation.

Lease expiry must use an authoritative clock/lease service consistent with the deployment profile. Wall-clock display times must not be used as the sole split-brain safeguard. Test clock jumps and suspended hosts. The monotonic assignment generation and enforced action boundary remain decisive even if a worker incorrectly believes its lease is current.

### 14.3 Reconciliation algorithm

Implement the equivalent of this behavior in existing Go components; the names are illustrative pseudocode, not new public CLI commands:

```text
on meaningful event or reconciliation tick:
    read authorized demand, current policy, work, capacity, and observations
    enforce immediate revocations and invalid generations
    reconcile outstanding reservations, launches, effects, and acknowledgments
    identify changed or unserved demand with a current reason
    reuse unchanged valid plans; request bounded reasoning only when needed
    compute feasible candidate allocations and their commitment impacts
    choose under recorded policy; otherwise persist an explicit waiting reason
    transactionally admit using expected revisions and fresh resource checks
    dispatch committed outbox actions through existing controller and bridge
    publish revisioned outcome/forecast/exception projections
```

The planner must not sleep while holding a database transaction or reserve scarce resources while awaiting model reasoning. Revalidate after reasoning. The reconcile pass is bounded and resumable so one pathological initiative cannot block the whole organization.

### 14.4 Enforcement must reach the actual effect path

The Principal MUST trace where a provider process can actually write, submit, publish, or invoke a tool. A generation field in a database does not fence a provider that retains direct unrestricted credentials. Route controlled effects through the established authorization broker/gate; use bounded credential/session scopes or proven process isolation where that is the existing implementation. Do not claim stale-effect rejection if an actor can bypass the check through another tool path.

For code work, a fenced predecessor may leave unaccepted edits in its isolated workspace. Those edits can be retained as evidence, but cannot be merged, deployed, accepted, or submitted as current work without the authorized import/review path. If a legacy adapter cannot prevent concurrent mutation safely, use the supported stop/isolate/reconcile path and hold replacement mutation until exclusivity is established. Report the actual adapter limitation instead of weakening the invariant.

## 15. Bridge, commands, and provider launch contracts

### 15.1 Semantic command interface

Extend existing routes with semantic equivalents of SubmitAuthorizedDemand, ProposeDemand, AmendDemand, ProposeAllocation, AdmitAllocation, ReportCheckpoint, SubmitEvidence, RecordAcceptance, ReleaseAllocation, and ResolveException. The actual API/CLI identifiers must be mapped in the reuse report; this document does not invent callable commands.

Every mutating envelope requires command ID/idempotency key, org scope, issuer identity and authority reference, target ID, expected revision, causation/correlation, payload schema version, and relevant assignment generation. Deduplication is durable. Unknown future schemas or authority fields fail safely; do not default unknown roles to Master privileges.

Responses distinguish durable acceptance of the command, admitted plan, scheduled launch, actual start, and completed effect. A message being written to disk, sent to a mailbox, or shown in a console is not acknowledgment by its recipient. Preserve the published/delivered/acknowledged/incorporated distinctions already required by the bridge.

### 15.2 Versioned assignment package

An actor receives a bounded package: assignment ID/generation; actor role and jurisdiction; accepted brief/source references; deliverable and acceptance contract; dependencies and accessible artifacts; capabilities; resource envelope and stop conditions; checkpoint/report route; review/acceptance owner; escalation path; and relevant curated memory.

The package need not duplicate all source documents. Use stable references and minimal working context under existing access rules. Resolve artifacts by accepted version. If required evidence is unavailable, report a blocker rather than substituting an imagined prior decision.

Host-controlled capability policy must generate provider configuration at every launch from the current effective grant, including all canonical roles. The actor cannot edit its own launch configuration to acquire authority. Provider-specific capabilities are adapters to the same organizational contract, not separate definitions of role power.

### 15.3 Delivery failures and late messages

Retry delivery with stable command IDs and bounded backoff. A stale address or generation cannot take ownership. Preserve late evidence as attributed historical evidence where useful, but do not apply late commands to current work automatically. A successor must distinguish predecessor artifacts it can reuse from predecessor acceptance or effects it cannot assume.

When the bridge is unavailable, committed assignments remain durable and launches requiring undeliverable instructions wait honestly. Existing safe work can continue within its grant and checkpoint policy. A temporary transport failure is not a reason to ask the operator to relay envelopes.

## 16. Recovery, progress, and cancellation

### 16.1 Detect useful progress

Use observable signals: new relevant artifacts, satisfied checks, accepted milestones, resolved questions, review turnaround, and changed dependency state. Process heartbeat, tokens, log volume, and repeated assurances are health/activity evidence only.

Each assignment defines an appropriate next checkpoint and expected evidence class. Long legitimate work may be quiet; no universal silence timer proves failure. Missed checkpoints trigger bounded inspection. Repeated attempts without new evidence trigger Sparring/Principal diagnosis, approach revision, or reassignment under policy.

Do not use personality explanations such as lazy or confused as runtime states. Use typed causes with observations: unavailable provider, blocked dependency, missing capability, failed verification, no progress evidence, budget limit, or uncertain effect.

### 16.2 Replacement and repair

Ordinary replacement must acquire a new generation, fence the predecessor, restore the latest accepted checkpoint and relevant unaccepted artifacts, regenerate current provider configuration, and resume a bounded assignment. No routine operator shell action, setting edit, console visit, or repeated approval is permitted within the established mandate.

Preserve restart budgets at appropriate scopes. A replacement does not reset the assignment's cumulative spend or rework count. After the bounded recovery policy is exhausted, issue a consolidated business exception or route a repair assignment under current authority. Do not keep respawning the same failing attempt forever.

### 16.3 Pause and cancellation

Prefer pause/reassignment at an explicit safe checkpoint. Persist resumable artifacts and pending effects. Immediate revocation or safety enforcement takes precedence over graceful checkpointing. The app must distinguish pause requested, execution stopped, and remaining effects reconciled.

Cancellation stops admission of new dependent work, requests supported cancellation, fences further effects, and tracks outstanding observations. Capacity that is proven reclaimable is released; uncertain exposure remains. Reversing a published or financial effect is a separate authorized operation, not an automatic consequence of cancelling the initiative.

### 16.4 App and host availability

Closing the native app does not cancel the organization. The existing qualified runtime hosting mode determines whether work can continue. Host sleep, disconnection, provider outage, or missing local-device access affects actual capacity and forecasts; the runtime must report it. Do not promise background execution on a sleeping machine or silently commission cloud infrastructure.

Recovery from host outage must restore admitted work, reconcile missed events, and prevent an uncontrolled launch storm. Stale UI commands are checked against current versions and authority before admission.

## 17. Business-facing projections for Zeo

The runtime Principal owns the durable command/event/projection contract and coordinates with the existing app Principal. This brief does not authorize building a second app shell. The app must receive enough information to render quiet, truthful native results without interpreting raw actor logs.

### 17.1 Required projection fields

For each visible outcome: stable identity/title; requested result; commitment date and timezone/basis; current forecast and freshness; accepted milestone/next milestone; current work state; material dependency or uncertainty; next operator review if any; current exception; evidence links; and revision/sync state.

Detailed inspection may expose staffing rationale, active assignments, budget attribution, plan history, and evidence. These are optional investigations, not the ordinary workflow. Do not require the operator to monitor a staff chart to know whether work is moving.

Suggested semantic states: Preparing, Working, Waiting for a dependency, Ready for your review, At risk, Delivered, Paused, and Cancelled with remaining reconciliation where applicable. Actual labels follow the existing Zeo vocabulary. A state change must be backed by the underlying contract, not a model's desire to reassure.

### 17.2 Human attention and calendar

Human availability is a planning constraint. Request coherent review sessions containing actual artifacts and specific decisions. Batch compatible routine reviews without concealing material differences in authority or deadline. Do not wait for a batch when a consequential decision becomes time-critical.

Respect fixed appointments, protected creation time, flexible sessions, and existing calendar authority. Agent execution runs on its own resource schedule; it is not represented as a series of human tasks. Do not automatically fragment a meaningful review into arbitrary spare minutes or move appointments to make an algorithmic plan fit.

A proposed review time is distinct from a booked session and a forecast dependency. If review availability is unconfirmed, reflect that uncertainty in completion forecasts. The operator should not be asked to estimate every internal task duration.

### 17.3 Exceptions and choices

An exception contains the affected outcome(s), business consequence, decision needed, recommendation, feasible alternatives, incremental cost/time/quality implications, latest useful response time, and what work can safely continue. It references the exact proposal revision and existing authority boundary.

Do not present actor counts as the primary choice. Translate an allocation conflict into outcomes: preserve scope with a later date, preserve date with reduced scope, or increase a clearly stated resource envelope where permitted. If there is no feasible option within current constraints, say so.

Repeated alerts about the same unresolved cause update one exception. A stale answer must not approve a materially changed proposal. If the operator does not respond, follow the standing default; never assume approval. Continue independent work and show the forecast consequence honestly.

## 18. Abstract operating scenarios and required decisions

These fixtures define classes of situations. They do not prescribe work for any named product, date, provider, or company.

### S-01 — Independent feature within a busy domain

A domain has an accepted initiative in progress. A new authorized outcome has separable implementation and uses stable interfaces. Existing execution capacity cannot meet both commitments, but additional eligible capacity and review are available within budget.

Required behavior: retain existing ownership; allocate a temporary Master assignment for the new stream; reserve review/integration; preserve the first commitment; record the expected marginal improvement; release temporary capacity after acceptance. No new permanent quartet and no operator staffing question.

### S-02 — More implementers would make things worse

Three deliverables await independent review. Additional execution slots are available, but review has exceeded its service window.

Required behavior: treat review as the constraint. Add qualified independent review within policy or reduce implementation admission. Do not launch more Masters merely because the queue contains ready implementation work. Forecast includes the existing review queue.

### S-03 — Shared interface blocks parallel work

Two streams require a changing schema owned by the same domain. Isolated worktrees do not remove their semantic conflict.

Required behavior: establish an accepted interface/version or sequence the prerequisite decision. Allocate bounded contract work if useful. Only then admit parallel compatible work. Record integration ownership and review against the actual combined result.

### S-04 — A reusable component acquires a hosted service

A maintained library and a service initially share one team. The service develops recurring operational obligations, a distinct user journey, and a continuing roadmap; shared protocol behavior should remain single-owned.

Required behavior: evaluate a dedicated enduring service team, preserve dependency direction and shared contract ownership, transfer existing commitments through a charter transition, and prevent duplicate implementations. UI presence alone is not the decision rule.

### S-05 — One outcome needs several domains

A delivery needs a native client change, a backend capability, and a source artifact maintained elsewhere.

Required behavior: one initiative and accountable integration owner commission bounded contributions under each domain's charter. Component acceptance is explicit; integrated acceptance is separate. No mandatory repository move or top-level project per contribution.

### S-06 — Date, scope, and capacity conflict

An authorized outcome has a hard date. All plans retaining full scope conflict with protected commitments or available capacity.

Required behavior: do not create a false on-time forecast. Prepare feasible business alternatives and continue independent authorized preparation. Any resource increase or protected displacement uses existing authority. Silence from the operator does not authorize more spend or a reduced promised result.

### S-07 — Recurring operations compete with growth work

An event-driven operation receives a normal inflow while a high-benefit initiative requests all execution capacity.

Required behavior: preserve the operation's mandated service floor, compare discretionary residual capacity, and forecast both. If the inflow exceeds the mandate's capacity assumptions, raise a capacity/benefit decision with evidence rather than starving one side silently.

### S-08 — Attractive but uncertain investment

A proposal promises large commercial benefits with no measured support and an unfamiliar dependency.

Required behavior: preserve the claim as a hypothesis, not a numeric fact. Consider bounded discovery with explicit questions and stopping conditions. Escalate investment only as evidence or standing strategy supports it. Do not score unknown revenue as either guaranteed profit or automatically worthless.

### S-09 — Continuous influx causes schedule churn

New requests arrive while several admitted items are near useful checkpoints.

Required behavior: coalesce planning, preserve stable allocations, evaluate switching costs, apply authorized expedite/fairness policy, and make displacement visible. No daily disappearance or silent endless carryover of old commitments.

### S-10 — Scarce local device and abundant model capacity

Many actors could run, but one local application session is required for final validation.

Required behavior: reserve the exclusive session once; run independent preparation concurrently; include the validation queue in forecasts. A worker blocked on the device must not hold unrelated scarce resources indefinitely. No claim of validation until the real application evidence exists.

### S-11 — Execution fails after an uncertain external submission

A provider process disappears after sending an authorized effect but before recording its response.

Required behavior: fence the old generation; preserve exposure; reconcile by existing external-effect identity; resume or repair without duplicate submission. The new actor does not assume success or failure from a missing reply.

### S-12 — Notes evolve while work runs

The operator edits working notes materially after an earlier version was accepted as a brief.

Required behavior: save the writing normally; keep executing against the accepted version until an explicit authorized amendment. Accepted amendment revises demand/plan and applies at a valid checkpoint. No staff churn per keystroke and no silent scope drift.

### S-13 — A temporary team is no longer useful

A finite initiative is accepted, but actors remain seated and continue proposing related work.

Required behavior: retire its temporary allocations, settle remaining exposure, preserve memory and evidence, and route suggestions as candidate demand. Actor availability cannot self-authorize an endless adjacent roadmap.

### S-14 — Two planners race for the last capacity

Separate planning cycles each see enough free budget and an exclusive resource for their proposed plan.

Required behavior: exactly one conflicting admission succeeds. The other receives a typed contention result, refreshes its snapshot, and replans/waits. No double reservation, negative unapproved budget, or operator repair.

### S-15 — Permanent ownership split during active work

A charter-authorized split introduces a new enduring responsibility while related attempts are active.

Required behavior: prepare and validate the full ownership mapping; activate one charter revision; preserve/transfer grants explicitly; checkpoint or fence affected attempts; maintain one acceptance jurisdiction per scope; preserve history and costs.

### S-16 — Cold start without useful estimates

A new organization has valid bounded authority but little historical throughput data.

Required behavior: use conservative provisional estimates, bounded executable chunks, and discovery. Reserve based on enforceable limits, not optimistic mean forecasts. Update predictions after observations. Do not require the operator to fill effort estimates or invent calibrated percentiles.

## 19. Failure reasons and automatic responses

Use existing typed errors where equivalent. At minimum the following semantics must be distinguishable in machine records; business projections can consolidate them.

| Reason | Default response |
| --- | --- |
| INTENT_NOT_AUTHORIZED | Keep captured/candidate material; do not execute |
| POLICY_MISSING_OR_REVOKED | Hold affected new action, enforce revocation, consolidate authority gap |
| STALE_DEMAND_OR_PLAN | Reject stale mutation, refresh, replan relevant work |
| OWNERSHIP_AMBIGUOUS | Hold conflicting scope; route charter decision |
| DEPENDENCY_UNSATISFIED | Wait with explicit prerequisite and next trigger |
| DEPENDENCY_CYCLE | Reject graph admission and commission resolution within authority |
| CAPACITY_CONTENDED | Refresh reservations; select feasible alternative or wait |
| BUDGET_EXPOSURE_UNCERTAIN | Preserve conservative exposure and reconcile |
| REVIEW_CAPACITY_EXCEEDED | Limit implementation admission; allocate independent review if eligible |
| CAPABILITY_UNAVAILABLE | Find an eligible alternative or show bounded blocker |
| DEADLINE_INFEASIBLE | Produce business trade-off with honest forecast |
| NO_PROGRESS_EVIDENCE | Inspect at checkpoint; diagnose/revise with bounded budget |
| RESTART_BUDGET_EXHAUSTED | Stop automatic repetition; route repair/exception |
| STALE_ASSIGNMENT_GENERATION | Reject mutation/effect, preserve attributable historical evidence |
| EFFECT_OUTCOME_UNKNOWN | Reconcile before resubmission or releasing exposure |
| DELIVERY_NOT_ACKNOWLEDGED | Durable retry/reconcile; never claim incorporation |
| HUMAN_DECISION_PENDING | Continue independent authorized work; retain one current exception |

Internal errors must include enough scoped context for diagnosis without exposing secrets or unrelated org data. Do not put raw provider credentials, prompt bodies containing sensitive source material, or signed download URLs in routine allocation logs.

## 20. Implementation architecture and technology guidance

Keep the Go runtime as the production organizational authority and reuse its existing store, controller, bridge, supervision, and effect gates. Do not introduce Elixir, Kubernetes, a second daemon, or a distributed scheduler merely because their ideas are useful.

### 20.1 Separate reasoning from enforcement

Use model reasoning for interpretation, decomposition, capability assessment, uncertain alternatives, and explanations. Use ordinary Go logic for schema validation, current authority, version checks, dependency validation, resource arithmetic, reservation transactions, generation fencing, idempotency, and state transitions.

Store bounded structured proposals with evidence references. Reject malformed or infeasible model output before any mutation. Model unavailability should not stop deterministic reconciliation, safe recovery, or already admitted work. It may delay new ambiguous planning, which must be reported honestly.

The initial allocator can be a deterministic heuristic over ready work and a small set of proposed alternatives. A mathematically optimal global scheduler is not required. Record decisions well enough to evaluate a better policy later without redesigning the authority or work model.

### 20.2 Patterns to adopt carefully

Erlang supervision distinguishes child lifecycle and restart strategy, with restart-intensity limits. This informs bounded replacement and failure containment. It does not establish business acceptance or preserve an external commitment by itself. [Erlang: Supervisor Behaviour](https://www.erlang.org/doc/system/sup_princ.html)

Elixir's DynamicSupervisor supports on-demand children and a maximum child count. PartitionSupervisor can distribute process-management work when one supervisor is a bottleneck. These support elastic process management; neither selects business priorities or determines permanent team ownership. [Elixir: DynamicSupervisor](https://elixir.hexdocs.pm/DynamicSupervisor.html), [Elixir: PartitionSupervisor](https://elixir.hexdocs.pm/PartitionSupervisor.html)

Resource-quota systems illustrate aggregate scoped limits distinct from individual workload requests. Zeo needs analogous reservation enforcement for its own resource types, including review and financial exposure; it does not need to deploy Kubernetes to obtain this property. [Kubernetes: Resource Quotas](https://kubernetes.io/docs/concepts/policy/resource-quotas/)

The business allocation rules in this brief are Zeo design decisions, not claims that these frameworks provide an agent organization, value model, or German controlling implementation. Adopt the mechanisms within the existing architecture and verify their local semantics.

### 20.3 Reuse and migration investigation

Before edits, map actual demand/work/actor/seat/attempt types, ownership charters, policy generation, reservations or quota records, supervision loop, bridge acknowledgments, operator projections, and integration tests. Record exact commits and actual source locations. The brief intentionally does not invent file paths in the runtime repository.

For each semantic gap identify reuse, extension, migration, or genuinely new record/logic. Do not create parallel owners because the existing name differs. Route bounded contributions through current project owners and preserve unrelated active restoration/recovery gates.

## 21. Migration from the fixed quartet assumption

### 21.1 Inventory and dry run

Inventory existing projects, role assignments, actors, provider bindings, work, grants, repository relationships, active attempts, budgets, and pending bridge messages. Produce a dry-run mapping from repository/project coupling to explicit responsibility and allocation relations. Preserve IDs where semantics permit.

Represent each existing quartet as the current ownership/team configuration, not as four mandatory always-on processes. Preserve the current role scopes and accepted commitments. Unknown ownership, duplicate Principals, missing Steward grants, and budget ambiguity become explicit migration exceptions; do not guess them away.

### 21.2 Safe activation

Migrate records restart-safely and idempotently with backups under existing policy. Existing active attempts continue only under valid retained grants; do not reseat everyone merely to adopt a schema. Establish an activation revision so legacy and new allocators cannot both launch the same work.

Run the allocator initially in observation mode against real durable state: propose decisions and explain differences from the current plan without taking new effects. This mode is for engineering qualification, not a permanent operator approval queue. Activate bounded allocation through existing implementation/deployment authority after its gates pass.

An older client must not flatten or overwrite new ownership/reservation semantics. Reject unsupported mutating schema versions safely while keeping supported read projections available. Feature rollback can stop new allocations and retain current safe work; it must not discard committed reservations or restore stale authority.

### 21.3 Reversal and audit

Preserve migration lineage and the pre-migration representation where required for recovery. A rollback is a controlled runtime state transition, not overwriting the store with a backup while external work continues. Reconcile active effects and assignments before any state restoration. Do not remove evidence to make a migration appear clean.

## 22. Acceptance suite

Tests must exercise behavior and invariants, including adversarial ordering. Do not merely assert that fields exist or mirror the implementation. Use the current test stack, fake clocks, deterministic provider adapters for fault injection, and real runtime/app evidence at the specified gates.

| ID | Scenario | Pass condition |
| --- | --- | --- |
| SA-01 | Save a note containing imperatives | Durable writing only; no demand admission or staffing |
| SA-02 | Create an ordinary task | No execution unless its explicit workflow/mandate grants delegation |
| SA-03 | Explicit authorized instruction | Reaches staffing without a separate staff-request form |
| SA-04 | Recording versus instruction mode | Reference speech cannot impersonate an authenticated command |
| SA-05 | Standing operation event | One eligible occurrence admitted under current mandate |
| SA-06 | Duplicate source/command | Stable result; no duplicate work/reservations/launches |
| SA-07 | Similar distinct requests | Not silently merged by semantic resemblance |
| SA-08 | Source edits during execution | Accepted snapshot stays effective until authorized amendment |
| SA-09 | Material amendment | Versioned replan, authority recheck, correct checkpoint application |
| SA-10 | Ambiguous business outcome | One concrete question; independent authorized work continues |
| SA-11 | Busy domain, independent stream | Temporary execution added without cloning governance |
| SA-12 | One Sparring, several Masters | Independent review scopes and capacity preserved |
| SA-13 | Reviewer implements a portion | Conflicted portion gets independent qualified review |
| SA-14 | Review bottleneck | New execution throttled or review capacity allocated |
| SA-15 | Principal delegation | Disjoint jurisdiction and explicit parent/integration acceptance |
| SA-16 | Dependency cycle | Admission refused with diagnosable cycle and bounded resolution route |
| SA-17 | Shared interface/worktrees | Semantic conflict controlled; isolation alone does not admit unsafe parallel work |
| SA-18 | Cross-domain outcome | One accountable integration owner, valid component and final acceptance |
| SA-19 | New enduring responsibility | Charter transition justified by durable scope, not task count |
| SA-20 | Temporary team retirement | Capacity released after obligations reconcile; memory retained |
| SA-21 | Protected commitment conflict | No silent displacement; current infeasibility and alternatives visible |
| SA-22 | Operating capacity floor | Initiative cannot consume protected recurring-service allocation |
| SA-23 | Speculative benefit | Hypothesis/confidence retained; no fabricated numeric return |
| SA-24 | Bounded discovery | Stops at limit or decision evidence; no indefinite planning loop |
| SA-25 | Waiting-age fairness | Eligible aged work receives admission or explicit bounded disposition |
| SA-26 | Influx and plan churn | Stable assignments/checkpoints preserved under policy |
| SA-27 | Marginal capacity | Added actor tied to a constraint and measured forecast consequence |
| SA-28 | Last-budget race | Conflicting admissions cannot oversubscribe any ancestor envelope |
| SA-29 | Exclusive-device race | At most one valid concurrent reservation/execution owner |
| SA-30 | Nested envelopes | Transfer/suballocation does not mint budget or double-count grant |
| SA-31 | Usage settlement | Reservation-to-usage transition reconciles without double counting |
| SA-32 | Unknown provider charge | Exposure retained; no invented available balance |
| SA-33 | Monetary arithmetic | Fixed-point/currency correctness, overflow checks, explicit conversion basis |
| SA-34 | Crash before admission commit | No partially admitted plan or orphan launch |
| SA-35 | Crash after commit before launch | Outbox recovery launches/discovers exactly the admitted assignment |
| SA-36 | Launch response lost | Reconcile/fence; no two unfenced mutation-capable incarnations |
| SA-37 | Late model plan | Stale input revision rejected before reservation/launch |
| SA-38 | Policy revoked mid-plan | New protected actions refused; independent permitted work handled correctly |
| SA-39 | Replacement | New generation, same work lineage, valid checkpoint, no repeated operator setup |
| SA-40 | Stale actor commands | Mutation/effect rejected; historical evidence remains attributable |
| SA-41 | Restart budget | Cumulative attempt budget persists across incarnations; bounded escalation |
| SA-42 | Busy but unproductive actor | Activity not reported as accepted progress; checkpoint diagnosis occurs |
| SA-43 | Long legitimate quiet work | No failure assertion based solely on silence |
| SA-44 | Uncertain external effect | Reconciliation before duplicate action or exposure release |
| SA-45 | Cancel in flight | Stops new work, tracks cancellation/effects honestly, no implied reversal |
| SA-46 | App closes/reopens | Same durable outcome and current truthful state; no cancellation by close |
| SA-47 | Host/device unavailable | Capacity/forecast changes; no false always-on promise |
| SA-48 | Lost bridge notification | Periodic reconciliation recovers without operator relay |
| SA-49 | Published but unacknowledged | Not labeled delivered/incorporated until supported |
| SA-50 | Human review window | Forecast includes availability; no arbitrary appointment moves/splitting |
| SA-51 | Repeated exception | One evolving business decision; no actor-alert flood |
| SA-52 | Stale human approval | Materially changed proposal cannot use prior acceptance |
| SA-53 | Unknown/invalid model output | Cannot mutate authority, spend, or ownership |
| SA-54 | All canonical role launches | Host-derived current configuration; no per-incarnation self-authorization |
| SA-55 | Structural split with active work | Atomic active ownership map, valid grants, history preserved |
| SA-56 | Cross-org access | No source/context/resource leakage or grant amplification |
| SA-57 | Legacy migration/retry | IDs/commitments preserved; idempotent; no dual allocators |
| SA-58 | Rollback/older client | No flattening new records, forgotten exposure, or restored stale authority |
| SA-59 | Cold-start forecasting | Provisional ranges and enforced bounds; no invented calibration |
| SA-60 | Full outcome proof | Native intent through allocation, parallel work, review, actual authorized effect, receipt, and native result |
| SA-61 | Model unavailable | Deterministic recovery/admitted work continues; new reasoning delay honest |
| SA-62 | Catch-up after outage | Durable operation cursor, deduplication, bounded admission burst |
| SA-63 | Costs after transfer | Historical attribution preserved; shared costs reconcile exactly once |
| SA-64 | Measurement and soak | Section 23 observed gates pass; unresolved exceptions reported |
| SA-65 | Late cost exceeds reservation | True cost retained, breach visible, discretionary admission constrained |
| SA-66 | Policy inheritance/update | No cyclic or amplified grant; historical obligations survive narrowed limits |
| SA-67 | Clock jump/suspended host | No stale generation gains authority through erroneous lease belief |
| SA-68 | Provider bypass attempt | Actual write/effect paths enforce fencing or hold unsafe replacement |
| SA-69 | Decision replay | Same recorded candidates/policy yield same enforcement result without a model call |

SA-01–SA-59, SA-61–SA-63, and SA-65–SA-69 establish the full logic contract through the appropriate automated/integration evidence. SA-60 requires an actual qualified native/runtime path and authorized effect. SA-64 includes observed sustained operation. Simulated effects cannot satisfy the live effect gate, and a live happy path cannot replace concurrency/fault-injection evidence.

## 23. Measured gates and initial engineering defaults

### 23.1 Safety and correctness gates

Zero unauthorized launches/effects, zero oversubscribed hard reservations, zero acceptance of stale mutation authority, zero loss of acknowledged demand/assignments, zero unowned admitted work, and zero silent deadline/scope changes. These are invariants, not statistical targets that allow a small error rate.

Use property-based or generated interleaving tests for admission, reservation settlement, generations, and crash recovery where the current tooling supports it. Include race-enabled Go tests for the changed concurrent paths and explicit process-kill/restart tests. Passing memory-race tests alone does not prove transactional correctness.

### 23.2 Qualification fixture and timings

Baseline fixture: 20 responsibility domains, 200 open initiatives/operation occurrences, 2,000 work items with mixed dependency states, 100 current/queued assignments, several hierarchical envelopes, and at least three independently contended resource types. Stress fixture: ten times the records, bounded event bursts, and delayed/duplicated observations. These are synthetic qualification scales, not product pricing limits.

| Measure/default | Initial requirement |
| --- | --- |
| Durable local demand acknowledgment | p95 ≤ 500 ms across 200 commands on recorded target hardware, excluding model reasoning; show actual failure if persistence fails |
| Ordinary event coalescing | At most 2 seconds before a ready planning/reconcile pass under baseline load |
| Missed-event reconciliation | At most 30 seconds to detect a discrepancy under a healthy local runtime |
| Immediate authority enforcement | No new action admitted after the authoritative revocation commit; dispatch/effect boundary rechecks current authority |
| Pure admission decision | p95 ≤ 250 ms across 200 baseline cases once a structured candidate exists; no network/model call inside the transaction |
| Native projection freshness | Committed allocation/status available to connected app within 2 seconds under baseline load; timestamps reveal stale connection |
| Burst/no-op behavior | Repeated identical events do not relaunch actors or repeat model planning with unchanged relevant inputs |
| Default allocation stability | Preserve healthy admitted work for 15 minutes or to its defined safe checkpoint, whichever occurs first, before discretionary rebalance; immediate enforcement and justified exceptions override |
| Default structural review cadence | At most one automatic structural assessment per domain per day absent new material charter evidence; actual changes require section 11 |
| Stress behavior | No invariant violation, uncontrolled spawn burst, unbounded model invocation, or loss of reconciliation; measure latency/memory rather than hiding degradation |

The target hardware, store size, provider adapter, Go build, OS, and instrumentation must be recorded. Measure planning/model latency separately; no universal LLM completion target is implied. Lease duration, heartbeat period, and provider stop timings must be chosen against actual adapter behavior and documented; they are not fabricated here as universal constants.

### 23.3 Sustained operation and human-intervention measure

After logic qualification, observe five actual operating days across multiple abstract scenario classes instantiated with already authorized work. Include at least one competing-demand admission, one review constraint, one recurring-operation inflow, one replacement/outage, and one retirement. Synthetic fault injection can supply a missing failure scenario, but label it separately from naturally observed behavior.

Count every operator intervention: business choice, access/authentication boundary, creative review, or routine organizational repair. Record its cause and minutes. Acceptance requires zero routine staffing/relay/reseating interventions within the standing mandate during the observation window and no unresolved correctness violations. Legitimate business approvals and provider reauthentication are reported separately, not relabeled as routine staffing success or excluded without explanation.

Measure delivery forecast error, time waiting for review, rework, cost per accepted outcome, capacity released after completion, aged unserved work, and plan churn. Do not optimize these independently at the expense of outcome quality. If no useful calibration exists yet, report the baseline rather than claim an improvement percentage.

## 24. Delivery sequence

### Increment 0 — Ground the current runtime

Produce the source-backed reuse/ownership map, applicable charter and grants, current fixed-quartet assumptions, data migration needs, and the smallest end-to-end insertion point. Reconcile conflicts in role scope and activation authority. Identify existing recovery/bridge blockers that materially prevent staffing acceptance; preserve their owners and gates.

This is bounded reconnaissance against the actual checkout, not a new product debate or a request for the operator to design the schema. Return a proposed mapping and proceed with already authorized implementation.

### Increment 1 — Demand and deterministic admission

Implement explicit intake distinction, current-policy evaluation, durable demand/plan/assignment records or extensions, resource reservations, idempotency, and outbox/reconciliation. Start with existing ownership and temporary Masters; no automatic permanent restructuring yet. Prove budget/device contention and crash consistency before enabling elastic launch.

### Increment 2 — Elastic execution and review

Connect admitted assignments to existing seating/provider policy generation and bridge. Implement independent parallel work, review backpressure, checkpoint/reassignment, generation fencing, retirement, and honest projections. Prove useful parallel delivery and replacement without operator repair. Preserve existing acceptance authority.

### Increment 3 — Portfolio allocation and controlling

Add operations floors, protected commitments, policy-ranked candidate comparison, fairness, stability, attribution, forecast updates, and business exceptions. Qualify cold start, uncertainty, changed priorities, and scarcity. Use simple explainable policies first; no global optimizer prerequisite.

### Increment 4 — Structural adaptation and migration completion

Implement charter-authorized enduring team changes, active-work ownership transfer, memory continuity, migration/rollback, and cross-domain integration. Structural proposals can exist earlier, but must not masquerade as applied ownership changes before this contract is ready.

### Increment 5 — Native acceptance and sustained operation

Coordinate with the app owner on actual intent, artifact review, outcome projection, calendar implications, and exceptions. Complete SA-60 and the observed gate. Use existing authorized connectors/effects; do not commission unrelated integrations solely to create a demo.

Each increment returns achieved scenarios and remaining gaps. Do not hold all useful staffing until organizational restructuring is complete. Do not declare autonomous staffing complete after temporary process creation alone.

## 25. Principal's required handoff

Return one self-contained Markdown evidence packet, with referenced supporting artifacts actually supplied or accessible under existing authority:

1. **Achieved scope and disposition:** increment, exact requirements met/open, unresolved blockers, independent review/acceptance state. Distinguish implementation from source verification, live proof, and observed operation.
2. **Grounding and reuse map:** exact repositories/commits, real components/types/routes, authority owners, extension points, and why no duplicate controller/gateway/task store was introduced.
3. **Organizational contract:** domain/initiative/team/repo mapping, four-role scopes, integration ownership, standing staffing delegation, restructuring authority, and charter migration.
4. **Business policy:** feasibility rules, priority classes, protected commitments, operation floors, review capacity, expedite/fairness/stability policy, cold-start estimation, and benefit evidence handling.
5. **Resource contract:** units/currencies, envelope hierarchy, reservation/exposure lifecycle, admission arithmetic, actual provider limits, settlement/corrections, and known enforcement limits.
6. **Technical contract:** schemas/versioning, command/event mappings, state transitions, transactions/outbox, generation fencing, reconciliation, provider configuration, and cancellation/recovery.
7. **Scenario walkthroughs:** all S-01–S-16 with selected decision, rejected alternatives, authority basis, affected commitments, and evidence. Use fixtures; do not substitute unsolicited live project plans.
8. **Acceptance matrix:** every SA identifier with method, result, exact artifact/source binding, and remaining gap. A test log without scenario mapping is insufficient.
9. **Native integration evidence:** real request/review/result sequence, stale/offline and business exception states, and proof that routine staffing did not become operator work.
10. **Measured results:** section 23 methods, raw results or reproducible summary, failures, sustained-observation log, forecast/calibration limits, and operator-intervention accounting.
11. **Migration/rollback evidence:** inventory counts, preserved identities and grants, current activation revision, restart/retry proof, and remaining legacy cases.
12. **Next bounded change:** concrete remaining blocker, responsible existing owner, acceptance case, and what can already be used safely.

Use established review, delivery, and acknowledgment conventions. Do not label this brief received by another actor until actual acknowledgment exists. The prepared document does not itself send messages, grant credentials, change provider settings, or authorize unbounded live effects.

## 26. Definition of success

The operator expresses an outcome in Zeo and continues creating. The organization identifies the responsible domain, prepares executable work, allocates the necessary implementation and independent review, preserves other commitments, and adjusts to real evidence. Temporary capacity appears when useful and disappears when no longer needed. Enduring teams change when responsibility warrants it, through explicit authority and preserved memory.

The operator can inspect why a choice was made, but does not have to seat actors, relay instructions, chase stalled sessions, estimate internal tasks, or repeatedly approve routine recovery. When a consequential choice is genuinely needed, Zeo presents the business trade-off with actual implications and a recommendation.

**Staffing is complete when authorized outcomes receive accountable capacity and dependable follow-through without becoming another management job for the operator.**

## Appendix A. Evidence basis and limits

- **Operator direction in this conversation:** four project responsibilities; several Masters under Sparring where useful; native voice and contextual UI; durable continuity; no routine manual staffing; abstract business and technical implementation brief rather than current-project instructions.
- **Supplied reference:** `ZEO-APP-NOTES-IN-WORK-PRINCIPAL-BRIEF-2026-09-10(2).md`, *Zeo: a place to think inside the work*, version 1.0, September 10, 2026. Read in full as the minimum depth/style reference and as a source of note/intake/version/authority compatibility constraints. This new brief does not modify that file.
- **Supplied Principal envelopes:** `msg_591ebfe7-af03-4a86-afa0-69bf6cc83278` and `msg_dd38f686-e42c-464f-8a8b-cf7b4620d911`, September 10, 2026, correlation `corr_runtime-recovery-20260910`. Used for their stated direction and retained blockers only. Referenced SOW source and runtime behavior have not been independently inspected in preparing this brief.
- **Technical primary sources:** official Erlang supervision, Elixir DynamicSupervisor/PartitionSupervisor, and Kubernetes resource-quota documentation linked in section 20. They inform specific mechanisms; the organizational and controlling policies are proposals for Zeo.
- **Evidence limit:** no runtime repository or native running application was inspected for this document. Current symbols, owners, schema compatibility, actual provider behavior, and deployed authority must be grounded by Increment 0. No claims of existing implementation or live operational success are made.
