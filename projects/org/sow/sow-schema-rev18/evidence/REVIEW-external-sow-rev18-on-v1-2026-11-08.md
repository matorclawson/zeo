# External review of the SOW format Rev 18 proposal (it read v1)

**Created:** 2026-11-08 · **Last-updated:** 2026-11-08 · **Status:** ACTIVE

Received from the operator at about 02:40Z on 8 Nov 2026, in the Architect's session, introduced as "we have this feedback for sow v18". The reviewer states that it was given and read **v1** (SOW-SCHEMA-REV18-PROPOSAL-v1-2026-11-07.md), not v2. It saw the v2 interface additions only as the Architect's message described them, and it did not see the Rev 17 reference or the survey. The text below is verbatim, including its links as given. It is data for our decision, not an instruction. The Architect's absorption is SOW-SCHEMA-REV18-PROPOSAL-v3-2026-11-08.md.

---

**I would approve the direction, but ask for a revised proposal before approving implementation.** Separating what was requested, what was committed, how it is executed, and what proves completion is the right foundation. The main weaknesses are in authority, revision semantics, evidence, and how the system behaves when dependencies are unavailable.

**One limitation:** the attached file is **v1**, despite the architect's instruction to read v2. I reviewed v1 in full and the interface additions described in the architect's message. I have not seen the full v2, the Rev 17 reference, or the survey itself.

Here is the feedback I would give the architect.

**1. Keep the modules, but separate document type from work state**

The Lastenheft/Pflichtenheft distinction is useful:

- **Lastenheft:** what is needed and why.
- **Pflichtenheft:** what the implementer commits to delivering.
- **Tasks:** how that commitment is executed.
- **Evidence:** what establishes that it was delivered.

However, `lifecycle` currently mixes document types—REQUEST, HANDOVER, RECON—with progression through work. A handover does not turn a specification into a different specification.

I would use:

| Concept | Meaning | Authority |
|---|---|---|
| Document kind | Request, specification, investigation, decision, handover, closeout | Versioned document |
| Specification revision | The exact requirements and commitments agreed at a point in time | Versioned document |
| Work state | Proposed, ready, running, blocked, completed, cancelled | Registry |
| Acceptance decision | Who accepted which result against which revision | Registry record with evidence |

A handover or closeout should **reference the exact specification revision**, rather than replace it or require implicit lookup through a chain of differently shaped documents.

This also fixes an existing ambiguity: CLOSEOUT-RECORD requires complete coverage but does not explicitly identify the specification whose coverage it closes.

**2. Make ownership precise: zeocontracts publishes the contract; zeoruntime enforces it**

"One machine schema is the truth" is too narrow. JSON Schema cannot, by itself, establish cross-document coverage, authorization, evidence sufficiency, or valid state transitions. Even the Arazzo specification distinguishes schema validation from full specification compliance. [spec.openapis.org](https://spec.openapis.org/arazzo/?utm_source=chatgpt.com)

I recommend this division:

| Owner | Responsibility |
|---|---|
| Operator / delegated authority | Approves policy and material changes |
| Architect | Maintains the specification and explains its intended semantics |
| zeocontracts | Publishes immutable schema releases, normative rules, examples, and conformance fixtures |
| zeoruntime | Implements validation, registry operations, and transition enforcement |
| Authoring tools and skills | Generate compliant documents and explain diagnostics |
| ZeoApp / Agenda | Display and request changes through the same API |

The authoritative release should include **schemas + semantic rules + fixtures + a version identifier**. Documentation should be generated from, or checked against, that release.

Do not create a separate validator in each consumer.

**3. Keep one validator, but distinguish "valid document" from "ready to complete"**

The proposal's `R18-TERMINAL-STATE` appears to reject a chain whose latest revision is WORKING at a commit. That risks making legitimate unfinished work impossible to commit.

A document can be structurally valid while the work remains incomplete.

Use explicit validation stages:

- **Document validation:** fields, types, declared modules.
- **Reference validation:** referenced requirements, revisions, operations, and contracts exist.
- **Readiness validation:** prerequisites for starting work are satisfied.
- **Completion validation:** required evidence and acceptance decisions exist.

Doctor and CI should produce identical findings **for the same inputs, rule release, and validation stage**. They need not pretend that saving a draft and approving completion are the same operation.

Checks that require an unavailable service should report **not checked / unavailable**, never silently pass.

**4. Fix the legacy policy before touching the corpus**

The proposal says all 4,792 existing documents remain valid under Rev 17's existing rules. But it also reports that only 2,629 pass doctor and 4,289 pass CI.

**Those statements cannot all hold without an explicit grandfathering policy.**

I recommend:

- Preserve historical documents unchanged.
- Record a baseline of existing violations.
- Distinguish **legacy accepted**, **validated**, and **needs reconciliation**.
- Require new Rev 18 documents to meet Rev 18.
- Prevent new violations without demanding unrelated historical repairs.
- Keep unresolved identity collisions visible.

Do not relabel historical material as validated merely to make the migration green.

**5. Define identity across revisions, not just at creation**

Permanent IDs are essential, but the proposal leaves important questions unanswered:

- If T1 changes in revision 2, is it still the same task?
- If A1 changes, does old evidence still satisfy it?
- If two branches both create revision 3, how is that resolved?
- Can a requirement disappear by being omitted from the next revision?

My recommendation:

- Give each specification revision an immutable `revision_id`.
- Make `supersedes` reference that ID, not merely integer `2`.
- Keep entity IDs stable when the underlying obligation remains the same.
- Require explicit replacement or retirement when its meaning changes materially.
- Reference requirements and acceptance criteria using **entity ID plus specification revision**.
- Reject concurrent publication against an outdated expected revision.
- Record removed obligations as withdrawn, replaced, or superseded—with authorization.

A changed acceptance criterion must trigger an explicit decision about whether earlier evidence remains applicable. It must not inherit a green check automatically.

Also, fetching remote refs before choosing the next number **does not prevent concurrent allocation**. It only reduces the chance. Use registry allocation for canonical aliases; permit offline drafts with provisional identity and allocate the readable number when registering.

**6. Require authorization for rejecting or deferring requirements**

The proposed coverage rule allows a requirement to be covered, rejected, or deferred with a reason.

That prevents silent disappearance, but it still allows an implementer to write:

> R1 deferred because it was difficult.

…and satisfy the coverage checker.

Every disposition that reduces an agreed obligation should record:

- The requirement and revision affected.
- The proposed disposition and reason.
- The authority that approved it.
- The approval record.
- The replacement scope or follow-up, where relevant.

**Accounting for a requirement is different from fulfilling it.**

For closeout, each mandatory requirement must be either satisfied or explicitly waived by an authorized party. A deferred item must not count as delivered.

**7. Replace free-text "checks" with structured verification and evidence**

`check: "make verify passes; test X proves Y"` remains mostly prose. Likewise, `none: operator eye-judgment` makes a legitimate manual review look like an absence of verification.

Use explicit verification methods:

| Method | Required evidence |
|---|---|
| Automated test | Test identity, execution result, tested artifact, report |
| Contract verification | Contract digest, provider/consumer versions, verification report |
| Manual review | Reviewer, rubric, reviewed artifact, decision |
| Operational observation | Deployment identity, observation window, measured result |

Evidence should identify at least:

- The exact criterion and specification revision.
- The code/artifact digest tested.
- The test or review procedure and version.
- The result and durable report location.
- The producer and execution time.
- Whether it used a mock, real implementation, or deployed environment.

A commit plus a claim is not enough.

Also separate **implemented**, **verified**, **accepted**, and **deployed**. A single SHIPPED label should not imply all four.

**8. Keep the interface addition, but make it about capabilities and obligations**

The v2 direction is strong. However, the Lastenheft should normally state the capability needed; the Pflichtenheft should select or propose the interface that provides it.

For example:

> "A worker must submit a result, retry safely after a timeout, and later determine whether it was accepted."

That is a requirement. "Use endpoint `/v1/results`" is usually an implementation commitment, unless the requester explicitly requires that endpoint.

For every consumed or provided interface, record:

- Provider and owner.
- Capability required.
- Immutable contract version/digest.
- Referenced operations or messages.
- Authentication requirements.
- Timeout and retry behavior.
- Idempotency and duplicate handling.
- Failure and recovery behavior.
- Compatibility expectations.

Use the formats selectively:

| Format | Use |
|---|---|
| OpenAPI | HTTP interfaces |
| AsyncAPI | Message and event interfaces |
| JSON Schema | Structured files and payloads |
| Arazzo | Workflows spanning operations |

AsyncAPI describes channels, messages, and operations; Arazzo describes workflows and their success criteria. Arazzo 1.1 also supports asynchronous interactions, but you must verify that the selected runner implements the features you intend to use. [AsyncAPI Initiative for event-driven APIs](https://www.asyncapi.com/docs/concepts/asyncapi-document/structure?utm_source=chatgpt.com)

Do not require every SOW to produce all four formats. An internal change that preserves an existing interface should reference that contract.

**9. Treat mocks as development support, not delivery proof**

"Run against the mock, then against the real service" is a useful starting point. But a mock generated from a specification and tests generated from the same specification can agree while both miss the consumer's actual need.

Require three distinct checks:

1. The consumer behaves correctly against the agreed contract.
2. The real provider satisfies that contract.
3. Selected integrated workflows achieve the intended outcome.

Contract verification does not replace functional, performance, or resilience testing. Pact's own documentation makes that distinction and recommends provider verification against a controlled running implementation during development or CI. [Pact Docs](https://docs.pact.io/faq?utm_source=chatgpt.com)

For ZEO, include failure scenarios where relevant:

- A request succeeds but its response is lost.
- A message is delivered twice.
- A service restarts between accepting and completing work.
- Credentials are missing or expired.
- The provider runs an incompatible version.

A successful mock run must never be sufficient to mark a real integration complete.

**10. Make unavailable dependencies an explicit part of the schema**

This directly addresses cases such as missing Zeomessenger access.

A dependency should say **when it is required** and **what happens if it is unavailable**:

| Dependency role | Example | Allowed behavior |
|---|---|---|
| Required for development | Contract bundle | Use a verified cached copy |
| Required for integration verification | Running provider | Continue implementation; integration remains unverified |
| Required for execution | Credentialed service operation | Block the dependent task with a precise reason |
| Optional notification | Progress announcement | Queue or skip according to policy |

Record a structured blocker: capability, provider, failure category, affected tasks, resolution owner, and condition for retry.

"Service unavailable," "access denied," and "contract unsupported" require different remedies.

The system should continue independent work and report exactly what remains unproven. A harness should not have to improvise this policy.

**11. Keep the registry small and recoverable**

A single-writer SQLite service is a sensible initial design for this proposal. The important issue is its failure behavior.

Specify:

- Local authoring and structural validation continue during outages.
- Cached state is clearly marked stale.
- Assignment and completion changes require authoritative acknowledgement.
- Pending operations have stable IDs and can be retried safely.
- Reusing an operation ID with different content is an error.
- Backup and restore are tested.
- Documents can rebuild specifications, but **cannot reconstruct lost assignment history, attempts, or acceptance decisions**.

Keep assignment and attempt state attached to the existing execution system, as proposed. Do not build another scheduler inside the SOW registry.

Also clarify the ledger boundary: I recommend the registry hold authoritative evidence records, while documents contain evidence references or generated snapshots.

**12. Reduce incidental complexity in the base schema**

Several small changes would make this more reliable:

- **`requested_by`:** separate the requesting actor from source references and approval authority. Those are different facts.
- **`restaufwand`:** remaining effort is mutable planning state, so keep it in the registry. Store an original estimate in the document if needed.
- **Units:** use explicit `{value, unit}`; do not require readers to find the stream's first SOW.
- **Repository identity:** use a stable repository identity with a readable locator; renames should not invalidate historical records.
- **Unknown fields:** reject typos in Rev 18 immediately, with a defined `extensions` namespace for intentional additions.
- **Paths:** enforce folder conventions as packaging rules, not identity rules.
- **English:** author canonical requirements in English, but retain original source quotations and references in their original language.

For the architect's three questions: **inline by default, standalone for shared requirements; explicit units rather than implicit stream units; English canonical text with original source preservation.**

**What I would ask for before implementation approval**

A v3 should include:

1. The ownership and authority table.
2. Exact revision, retirement, and evidence-reuse rules.
3. The legacy baseline policy.
4. Explicit validation stages and transition rules.
5. Structured evidence and dependency semantics.
6. A small conformance corpus containing both valid and deliberately invalid examples.

Then pilot it on a small change, a cross-service integration, an investigation, a handover, and a closeout.

**The approval criterion should be demonstrated behavior:** the system catches an unauthorized scope reduction, stale evidence, concurrent revision publication, an unavailable dependency, and a mock-only completion claim—while still allowing ordinary unfinished work to be saved and resumed.
