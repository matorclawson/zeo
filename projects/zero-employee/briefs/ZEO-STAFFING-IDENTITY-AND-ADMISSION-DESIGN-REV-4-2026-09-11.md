---
genre: design
design: zeo-staffing-identity-admission-rev-4
project: zero-employee
created: '2026-09-11'
updated: '2026-09-11'
status: OPEN
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** OPEN — concrete shared implementation contract for Master and runtime-owner review
**Author:** zeoapp Principal, combining bounded source proposals from team_configuration and team_api. No implementation or activation is certified here.
**Revision:** Rev4 retains Rev2/Rev3 corrections and incorporates Master I1 conditions C-a through C-e, including concrete effect-path evidence and invariant qualification. Prior revisions remain historical evidence.

QUESTION: How should the commissioned multi-organisation staffing extend existing identity, work ownership and admission so one accepted outcome receives scoped assignments and atomically reserved resources?

APPROACHES:
- name: Extend existing Go semantic owners and lifecycle admission commit
  evidence: Product2bcc12f has scoped organisation bindings, WorkPacket/session/ownership, accepted outcomes, lifecycle admission mutex/flock and synced immutable records; the attached Increment0 map traces these real owners.
  tradeoff: Requires coordinated versioned readers, shared mutation locking and a composite authoritative commit, but preserves one runtime and existing work/effect ownership. Recommended for implementation.
- name: Add an independent staffing database and orchestration authority
  evidence: Existing organization SQLite is explicitly disposable at work.go356–364 and current work writes are separately committed at105–142; a new authority store would need to coordinate these as well as lifecycle grants/effects.
  tradeoff: Adds competing work/authority ownership and dual-write obligations. No grounded necessity justifies it; the merged source contract rejects a parallel engine merely for convenience.

NOT DECIDING HERE: No new budget, provider credential grant, cross-org data transfer, deployed writer activation, runtime-owner reassignment or new Matrix role cardinality. This is a shared-code contract for review. Full69SA+13MX and all source scenarios/observed obligations remain commissioned.

## 1. Ground and current limits

Exact product baseline is2bcc12f18f182a69b15cac6a2a24814565e58953; vendor candidate850d2c49251ade97c6e6fc4d36a22af8b728aee5 remains a separately verified input. Source map is ../evidence/staffing-execution-20260911/INCREMENT-0-REUSE-MAP-REV-1.md. This proposal is source-grounded, not an absence proof over every package or a runtime test result.

organization/work.go105–142 publishes work, ownership and session separately. Its SQLite projection at356–364 is disposable, not authority. lifecycle/store.go67–84 serializes admission using a runtime mutex and file lock; writeImmutable586–625 publishes synced complete immutable records. authorization/store.go230–245 revocation does not currently share admission locking. Checking policy immediately before a separate commit does not close that race.

Candidate terminal plans still key installations by local project ID and role slot. Python relay rows have no explicit org/project scope. Current endpoints already separate binding, lease, runtime, provider session and generation; preserve those facts rather than replace them with a role string.

## 2. Role and identity contract

Approved responsibilities remain ZEO contact, Architect per organisation jurisdiction, Merovingian per project acceptance jurisdiction, Oracle as Steward, Seraph as independent reviewer and N Keymakers as execution Masters. Oracle is not a reviewer alias. Each domain retains one accountable Oracle responsibility; extra Seraph assignments have named review jurisdictions. A helper proposal containing two Oracles or Oracle-led independent artifact review was rejected before code.

Use validated Scope{organization_id, project_id} for new project APIs. Organisation identity is not a GitHub owner or repository string. Local project names may repeat across organisations. Storage IDs derive from canonical structured scope bytes; never concatenate unrestricted identifiers into paths.

Keep actor_id, assignment_id, role_id, binding_id/lease_epoch, endpoint_id/generation and relay instance_id separate. actor_id identifies the logical participant; assignment_id identifies its approved scoped responsibility/work membership. A process restart preserves the participant/assignment and changes the incarnation; an actual participant replacement changes its bound occupant through the existing fenced transition. Neither event silently changes authority.

Extend existing scoped binding/ownership records to express single current owners and named acceptance/review jurisdictions. Introduce a distinct authority-slot record only if current ownership keys cannot express the invariant; an extra record is not presumed necessary. Keymakers may share a role while remaining independently addressable and holding disjoint exclusive work. Overlapping authority and work ownership must fail atomically.

For legacy records, retain existing seat-based interpretation. New versioned records carry explicit assignment and binding identity and use assignment-specific validation. No Oracle-to-Master fallback, no privileged unknown-role default, and no new authority inferred from provider/model.

## 3. Scope resolution and migration

Add one host-owned scope-to-storage index mapping complete scope to opaque storage_id, storage format and optional legacy project/base-plan/migration reference. The index may map a verified legacy scope to existing physical storage without moving its bytes. All new path construction, lock identity and lookup flows use this resolver.

Missing mapping differs from a valid empty project. Contradictory legacy provenance or ambiguous unscoped project lookup refuses with a typed exception. A malformed project cannot make unrelated scoped inventory unavailable. New writes must not create a second authority copy beside an old writable store.

Version terminal plan to scope plus assignments[] keyed by assignment_id, with role, approved provider choice, explicit workspace allocations and source spec digest. Host constructs executable/model policy; clients supply eligible choice IDs, not raw paths or credentials. New staffing get/configure/replace APIs take scope, expected revision and exact assignment/binding/source facts. Preserve candidate vendor choice, explicit retirement and replay semantics.

Role discovery returns qualified lists; an ambiguous role-only destination refuses. Python holds routing projections verified against Go-owned identity and a pinned scope manifest. No new scoped-role writer activates before supported readers and current writer custody are established.

## 4. Business demand and effective policy

Extend existing accepted outcome ingestion with stable BusinessCommand identity: org, command_id, revision, expected predecessor, project/outcome, source digest, accepted material-intent digest, issuer, authorisation and amendment lineage. Same identity+same canonical payload replays the same result; changed payload conflicts; different business requests do not deduplicate merely by text. Capture/import remains non-executable.

Outcome anchor/revision and business-command result mapping need one committed intake record or equivalent authoritative marker. Derived indexes are rebuildable. Raw source edits do not amend accepted material intent automatically.

Staffing policy retains contributing grant/policy revisions and effective digest. Explicitly distinguish bounded, explicitly unlimited and unspecified dimensions. Resolve provider eligibility, staffing actions, work/review/integration limits, planning/recovery budgets, floors, priority/fairness/stability and expiry without broadening an ancestor. Missing limits remain missing; they are not infinite grants.

## 5. Single authoritative admission commit

Extend lifecycle.Store admission ownership with one immutable StaffingAdmissionCommit containing stable command/revision, accepted graph/policy facts, admitted WorkPacket payload references or complete payloads, assignment/ownership reservations, resource postings and outbox intent. Organisation remains owner of packet/session/ownership meaning and consumes committed batches through a narrow CommittedWorkReader interface. Do not sequentially call AdmitPacket, OpenSession and reserve resources and label that atomic.

The transaction sequence is:
1. Model interpretation and candidate planning happen outside locks.
2. Acquire the common authority/admission gate, then subordinate ownership/resource locks in a documented order.
3. Reload command, accepted outcome, graph, effective policy, grants, revocations, ownership and all affected pool balances.
4. Validate expected versions, current permission, dependencies, review qualification and every resource dimension.
5. Assign stable admission, assignment, reservation and outbox IDs.
6. Publish one complete immutable commit and sync its containing directory.
7. Return ADMITTED only after that durable point.

Before commit, interrupted temporary data has no authority. After commit, missing indexes are reconstructed from the authoritative batch without re-admitting or releasing its resources. No model call occurs in the transaction or on replay.

Relevant policy activation/revocation, outcome amendment/cancellation and ownership changes participate in the same common gate. An extracted lock primitive may avoid package cycles but owns no business state. Guard ordering and all participating writers must be enumerated; a selective lock on the new path alone is insufficient.

All shared resources admitted in this initial local deployment resolve to one authoritative coordinator journal. Cross-store distributed admission needs its explicit prepared-reservation/commit protocol and cannot be simulated by separate optimistic ledgers.

## 6. Resources and deterministic accounting

Use checked integer quantities with explicit unit/currency and overflow refusal. Availability equals envelope minus observed consumption, uncovered exposure, unconsumed reservations and policy reserve. Distinct ancestor constraints are each checked once; child grants do not add money. A shared pool needs an explicit grant; common ownership of organisations is not pooling authority.

Independent expected fixture:1000−200−100−300−100=300. Observing80 covered by the reservation yields consumption280/reservation220 and still300 available. Concurrent250 and100 requests against the initial state cannot both commit. A250 admission leaves50. These expected values are not generated by the allocator.

Currency, token/provider quota, concurrent slots, exclusive devices, review/integration windows and human attention remain distinct resources. Money does not substitute for unavailable review or device capacity. Use conservative supported reservations or explicit uncertainty policy; do not label provider estimates enforceable caps.

Usage has stable source identity, observation/ingestion times and correction lineage. Covered usage transfers atomically from reservation to consumption. Lost-response exposure cannot vanish or count twice. Cancellation releases only proven reclaimable capacity; actual late overrun remains recorded even when availability goes negative, with a visible breach and constrained discretionary admission.

Deterministic plan ordering follows the full source policy: feasibility, protected commitments/floors, authorised class, latest feasible start with explicit unknown handling, evidenced benefit/dependency value, age and stable identity. Preserve healthy assignments through stability windows. No invented benefit, date change or scope reduction.

## 7. Wired dispatch and actual effect authority

Extend existing authenticated operator.request backend classification, replay and routing for demand submit/amend and staffing admission; adding a coordinator switch alone is insufficient. Existing operation occurrences use their stable occurrence identity through the same admission owner.

The existing coordinator reconciliation loop drains only committed outbox entries into existing lifecycle reservation/apply/issue. Persist the exact downstream request/command identity before first delivery and reuse it after interruption. NewCommand on every retry is forbidden. An unknown launch result holds authority pending reconciliation rather than launching a duplicate.

Recheck assignment generation, current grants/policy and exact work at dispatch and actual effect boundaries. Reuse governed delivery and existing provider/tool gates. Staffing grants do not approve publishing, payment, contact or merges. Generic StartExecution unit proof is not evidence that every real adapter calls it.

Initial vertical qualification: org A/site and B/site; A/site has Merovingian, Oracle, independent Seraph and two Keymaker assignments; both Keymakers hold separate work and receive admitted resources; the selected Seraph reviews exact artifacts independently; authorised acceptance and effect follow the existing boundary. Replacement fences stale commands while preserving other assignments. Relay readback matches scoped assignments and current endpoints. Runtime tokens/credentials remain inside their existing provider mechanisms.

## 8. Scope ownership and qualification

Proposed code owners are identity/storage; organisation binding/work ownership; lifecycle admission/resources/outbox; terminal/service activation; Python projections; and native views. These are disjoint file responsibilities only after shared exported contracts and dependency order are agreed. Master owns integration, runtime Principal coordinates shared authority paths, and Seraph reviews exact evidence.

Required interleavings include duplicate command/conflicting payload/amendments; parent/shared resource races; device and review scarcity; process death before/after write, sync, publication and response; issuance before missing receipt; revocation/narrowing/cancellation/ownership changes before commit and effect; duplicate/corrected usage; overflow/units; and deletion/rebuild of derived projections. Two independent processes, not only one controller mutex, must prove shared admission exclusion.

Supported readers and strict mutation refusal precede new writers. The activation revision and writer-custody transfer are hard gates before new allocator/role writes; unchanged legacy binaries cannot be fenced by a marker they never read. A read-view flag alone is not migration completion.

This design needs a concrete decision on the shared commit format, lock participation and versioned identity contract before those code changes. It supplies an executable proposal rather than another naming question for the operator. All original acceptance definitions, native evidence and five actual operating days remain required.


## 9. Identity and migration corrections from bounded review

ProjectScope alone does not describe organisation and domain responsibilities. Use a validated JurisdictionRef with an explicit kind of organisation, project or named domain, retaining the owning organisation in every case. Organisation jurisdiction must not be encoded as an empty project or wildcard. Singleton ownership is keyed by jurisdiction plus accountable responsibility. Unknown, contradictory or multiple current owners refuse until reconciled; display names do not identify jurisdictions.

The precise responsibility fence is an immutable assignment revision. Commands, review requests, reservations and outbox entries pin assignment ID/revision, binding ID/lease epoch and endpoint incarnation. A scope or responsibility change creates a reviewed assignment revision; occupant replacement changes the binding; provider restart changes the endpoint incarnation. No restart creates permission or bypasses a responsibility revision. The phrase assignment generation in section7 refers to this exact tuple, not an additional implicit counter.

Scope mapping uses stable IDs and an immutable mapping revision. Reject two distinct project scopes resolving to the same physical project authority store, including path aliases. The intentional shared resource coordinator is a separately identified resource authority, not an alias for two project stores. Verified legacy provenance is mandatory; compare the expected mapping revision under the existing storage lock before any transfer. Resolve physical path identity consistently with existing private-root/path checks, and reject ambiguous aliases rather than guessing. Mapping replay returns the same approved mapping; conflicting payloads refuse.

CommittedWorkReader must include existing live ownership and newly committed admission reservations when determining availability. A new journal lacking an old claim is not evidence of vacancy. Do not copy a live claim into two writable authorities. Unresolved legacy ownership or resource exposure remains unavailable pending explicit reconciliation. Journal replay and derived-index rebuild must preserve this cross-format view and cannot release capacity merely because the index was deleted.

Existing Python Principal authority is not merely a routing row: the canonical Principal record is an authority source today. Migration therefore needs an explicit reviewed authority transfer bound to its exact digest, owner and retained history, followed by writer custody and consumer cutover. Never reconstruct authority from SeatInstance.write_authority, row role, process liveness or a read-view projection. Until that transfer is implemented and qualified, keep the canonical owner and strict consumers authoritative. New scoped projection roots remain separate from unsupported strict legacy roots.

These constraints extend the existing ownership, binding and migration mechanisms. They do not presume an additional authority-slot database, parallel daemon or runtime release. Root received this bounded review from team_configuration; shared Master/Sparring decision and runtime-owner coordination remain pending.


## 10. Independent review corrections and executable ownership

Sparring receipt msg_3a46b25ded0a4236, addressed to Master with Principal via Master, clears bounded I1/I2 design subject to C1–C3. Principal directly read the receipt; this section incorporates those corrections. Master still owns integration and its explicit shared-contract disposition; source-review clearance is not deployed evidence.

C1: authorization/ is an explicit code-owner responsibility. Proposed bounded owner team_api owns policy activation/revocation participation and tests under internal/authorization, plus the shared lock primitive if extraction is required. Lifecycle owner team_native consumes that exact gate and owns admission/resources/outbox. Organisation and outcome writers join the same gate through their named owners; Master must enumerate exact files and lock order before simultaneous edits. Do not ship I1 admission while policy revocation, narrowing, cancellation or ownership mutation can race outside its gate. No deferral of that safety condition is authorised. These proposed file responsibilities coordinate implementation and do not reassign runtime deployment authority from the current runtime Principal.

C2: validation is observational. Before the single durable admission commit, no helper may consume, decrement, reserve or otherwise durably change an allowance, quota, lease, counter, work ownership or resource exposure. All refusal paths leave those durable business records byte-identical. Lock files and non-authoritative diagnostics are not grants or resource postings and cannot be interpreted as admission. Stage proposed changes in memory or non-authoritative temporary data; publish every accepted durable mutation in the one authoritative commit. A helper named Authorize or Validate is not assumed pure: inspect its body and test actual writes.

The required proof brackets the action with independent reads of every relevant durable record, compares byte identity on refusal and reopens the stores before checking the result. Repeat for wrong scope, absent endpoint, stale command/policy/assignment, unavailable review/device resource, conflicting ownership and insufficient budget. The successful control must prove exactly the expected single consumption/reservation and no duplicate on replay. K1's verified before/act/after lease comparison is the concrete precedent.

C3: the first two-Keymaker/one-Seraph vertical reserves review effort using current queue and expected arrivals. Saturate the qualified Seraph's review window while execution capacity and money remain available. Further Keymaker admission must refuse or throttle with typed REVIEW_CAPACITY_EXCEEDED, preserving resource and ownership records on refusal. Clearing qualified review capacity allows a later stable business request to admit once. Adding workers must not silently increase the review queue beyond the approved window or route independent review to its implementer, Oracle or an unqualified Seraph. This fixture supplements the successful parallel-work case and remains mandatory for I2 qualification.


## 11. Master I1 conditions and concrete effect-path boundary

Master receipt msg_25859dbc2c574057 clears bounded deterministic I1 implementation through existing component owners after the following conditions. Principal incorporates them here. I2 activation remains held on proven I1 contention/crash consistency, qualified scoped role/assignment compatibility and runtime-owner coordination. Local implementation does not release any held deployed actor or tool.

C-a: the shared resource coordinator is a component inside the existing Go runtime authority, using the existing lifecycle store and supervisor. It is not a new process, daemon, permanent actor, database service or competing work owner.

C-b: the section6 numeric fixture is a required executable I1 gate. Two separate processes both read the original300 available and attempt250 and100; at most one may commit, with balances reconstructed from durable records. Covered usage80 must preserve300 available. A late valid observation exceeding its reservation must be durably recorded even when remaining capacity becomes negative, produce an envelope-breach diagnostic and constrain discretionary admission. Tests must prove that rejecting this observation to preserve a nonnegative balance is forbidden. Existing reservation/accounting payloads are independently specified, not generated as expected values by the allocator under test.

C-c: admission atomicity is not actual-effect fencing. Exact current product89cc86a14a32ab18fc65d4f5a90511499d4be18c has a real governed merge path: service/coordinator.go115 constructs DeliveryQueue with DeliveryAuthorityStore.Execute; delivery/authority_store.go266 implements Execute; delivery/transaction_runner.go102 checks durable authority and113 invokes ExecuteOrReconcileMerge; delivery/effect.go179 preserves uncertain submission,185 publishes the cross-process submission claim, and193 calls provider.MergeExactHead. This is one named wired path, not evidence that arbitrary provider tools or credentials are fenced. Staffing must add current assignment/revision/binding/incarnation checks at dispatch and the actual relevant effect gate, retaining exact-head checks and uncertain-result reconciliation.

The same inspected source has authorization/controller.go176 defining StartExecution and numerous actual tests, including authorization_test.go1425,1583 and1649. Master's repeated zero-test-reference sentence in msg_25859dbc2c574057 is factually wrong and is rejected here; root directly verified those bytes. The narrower known gap is absence of a discovered production call to that generic method. Its unit tests cannot certify the real provider path. Do not infer a missing test suite or universal effect protection from a name search.

Before any staffing-managed effect is enabled, enumerate every permitted adapter/tool/credential path for that assignment. Bind its real effect to the current assignment tuple and current policy/outcome. An adapter with unrestricted retained credentials that can bypass this gate cannot be labelled stale-effect fenced; keep its autonomous effects held until capability custody/revocation or an equivalent enforceable provider boundary is qualified. Admission may be developed and tested without claiming those deployment conditions complete. Source scope is explicitly the same-user trust boundary; role names and tmux do not create hard tenant isolation.

C-d: money uses checked integer minor units or fixed-point amounts, explicit currency and overflow refusal. Binary floating point cannot represent an authoritative monetary quantity. Each native-currency ceiling is independently binding absent an approved conversion policy; no implicit conversion or child-envelope addition.

C-e: safety checks are invariants, not statistical targets. Required zero counts are unauthorised launches/effects, oversubscribed hard reservations, acceptance of stale mutation authority, unowned admitted work, silent scope reduction, routine operator staffing repair during the qualified operating trial, and conflicted independent review. Any counterexample fails the relevant acceptance; high aggregate success does not compensate.

The already merged PR685 role decision governs Oracle as Steward and Seraph as reviewer. Existing runtime schema still accepts only master/sparring/stream/principal; that is an implementation/migration gap, not grounds to assign Steward silent Principal authority. Prior exclusion is superseded semantically by the operator's current four-role direction; preserve historical records, map existing charters/capabilities, and amend the concrete role definitions through the runtime owner before activation. No unverified claim that a particular historical ruling has already been mechanically migrated is made.

Concrete supporting inputs are ../evidence/staffing-execution-20260911/AUTHORITY-WRITER-INVENTORY-REV-1.md and the forthcoming exact admission-interface inventory. Existing admission, relay, lifecycle, outcome and authorisation owners retain their semantic responsibilities. Root support workers make bounded contributions under Master integration; no parallel runtime ownership is created. External mandate, receipt and operator-authority writers still require grounding before claiming all authority sources share the gate.
