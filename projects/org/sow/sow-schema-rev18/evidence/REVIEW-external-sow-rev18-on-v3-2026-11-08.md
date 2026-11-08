# External review of SOW format Rev 18, proposal v3 (second review)

**Created:** 2026-11-08 · **Last-updated:** 2026-11-08 · **Status:** ACTIVE

Received from the operator at about 03:00Z on 8 Nov 2026, in the Architect's session, introduced as "here is the feedback to sow 18 v3". This is the second review by the same reviewer as REVIEW-external-sow-rev18-on-v1-2026-11-08.md, this time of SOW-SCHEMA-REV18-PROPOSAL-v3-2026-11-08.md. It is recorded verbatim below. It is data for the Architect's decision, not an instruction. Its answer is SOW-SCHEMA-REV18-PROPOSAL-v4-2026-11-08.md.

---

**V3 is substantially better. It addresses the main architectural concerns from my review. I would approve building the candidate against it, subject to a short list of corrections—not yet approve it as the binding format.**

The architect has done more than acknowledge the feedback: ownership, revision identity, scope authorization, evidence, dependency failures, and the legacy baseline now have explicit rules. Keep those changes.

The remaining problems are mostly contradictions that will otherwise force the implementer to invent policy.

**1. Correct my earlier wording about mocks—it became too absolute**

V3 says:

> "A mock run never satisfies a completion criterion."

That is too broad. A task to implement a client adapter or produce a mock can legitimately finish using mocked dependencies. What mocks cannot establish is that the **real integration works**.

I would replace the rule with:

> Every acceptance criterion declares its required verification method and environment. Evidence satisfies only criteria whose requirements it meets. Mock evidence cannot establish provider conformance, real integration, or deployment.

For example:

| Criterion | Mock evidence sufficient? |
|---|---|
| Client retries according to policy after a timeout | Yes, with a controlled test |
| Mock implements the agreed fixtures | Yes |
| Messenger actually persists a submitted message | No |
| Runtime and Messenger interoperate with real authentication | No |

This correction matters for your loose dependencies: otherwise every consumer task remains blocked until its providers are available.

**2. Remove mutable interface status from immutable specifications**

The specification still contains:

```yaml
status: proposed
```

inside `interfaces`, followed by a ladder through `mocked`, `consumer-verified`, `provider-verified`, and `integrated`.

That contradicts the document/state separation. It would require a specification revision every time a test passes.

The document should declare **the verification required**. The registry should record **the verification achieved**.

Also, these are not a strictly ordered ladder. Provider verification can happen before consumer verification. Model them as separate attestations bound to:

- Contract digest.
- Consumer artifact/version, where relevant.
- Provider artifact/version, where relevant.
- Verification procedure and environment.

ZeoApp can derive a readable summary from those records.

**3. Fix the transitional status snapshot**

The proposed `R18-STATE-SNAPSHOT` flags a document when its status disagrees with the registry. But published documents are immutable, and work state changes routinely.

A valid historical snapshot would therefore become a validation failure simply because work progressed.

My preference is **no work-state snapshot in published Rev 18 documents**. If the transition requires one, use an explicitly historical structure:

```yaml
state_snapshot:
  value: running
  observed_at: ...
  registry_version: ...
```

Validate it against that historical registry version. Do not compare it with the current state and call the difference an error.

Define when transitional behavior ends, using a deployment configuration or migration version. "Once the registry is live" is not precise enough for multiple hosts running different releases.

**4. Make scope replacement subject to authorization**

Section 7 lists `replaced` as a disposition but excludes it from the list of reductions requiring authorization.

That creates a loophole:

> Replace "durably persist messages" with "log messages to stdout."

The original ID has not vanished, yet the obligation has been weakened.

Require an authorized disposition for **any replacement that reduces or materially alters an agreed obligation**. A `replaced_by` pointer alone is insufficient.

Likewise, an author cannot certify that rewritten text preserves its meaning merely by retaining the same ID. Mechanical validation can detect changes and require review; it cannot reliably prove semantic equivalence.

**5. Complete the transition model, and separate task state from session state**

The transition table omits ordinary operations:

- `held → ready/running`
- `blocked → ready` after resolution
- Reassignment after a failed attempt.
- What happens when completed work is found defective.
- Whether cancelled work can resume or requires a new work item.

Make this an exhaustive transition table with actor permissions and preconditions.

More importantly, **ending an attempt should not force the whole SOW into a resting state**. One worker may finish while other workers continue.

Apply the pause rule to the specific assignment or attempt. Require a durable checkpoint and an explicit continuation disposition: completed, released for reassignment, blocked, or handed over. Derive aggregate SOW state from its work.

Also require the successor to **acknowledge a handover** before releasing responsibility. Merely naming a seat does not establish that it has accepted the work.

**6. Make authority verifiable, not just named**

`authorized_by: operator` and a reference to a page are useful provenance, but they are not enough to enforce authorization.

An approval record should bind:

- The authenticated approving actor.
- The exact obligation and revision.
- The authorized disposition.
- The actor's applicable delegation.
- The decision timestamp.

The validator must check that scope. An approval for R3 must not authorize dropping R4, and an old approval must not silently authorize a materially different replacement.

For the new operator question, I would use **delegated scope**, rather than making every seat-originated MUST an architect decision. MUST expresses priority; it does not establish organizational authority.

Routine acceptance should also be possible under an explicitly approved automated policy. Otherwise this format could generate another large queue of operator decisions.

**7. Resolve the remaining schema contradictions before coding**

These are concrete implementation gaps:

| Location | Problem | Required correction |
|---|---|---|
| §5 and §7 | Dependencies and dispositions both use `D1` | Give them separate namespaces or require qualified references |
| §6.3 | `evidence_carry` records an authority decision in the document, although decisions belong in the registry | Store a decision reference; define its exact schema |
| §6.3 | Evidence reuse covers changed criteria but not changed code, contracts, or procedures | Define applicability against all relevant digests |
| §10.2 | Every evidence record requires a criterion, but investigations prove findings | Use a typed evidence subject: criterion, finding, artifact, etc. |
| §10.1–10.4 | `none: <reason>` maps to manual review, but ambiguous legacy evidence must remain unclassified | Do not manufacture a review decision from an old "none" entry |
| §14 | `predecessor`, `corpus`, and `legacy_name` are checked but absent from the allowed base fields | Declare their location and schema, or remove the rules |
| §8 / §14 | Four stages are declared, but `pause` is a fifth | Define pause as a transition check or explicitly add a fifth stage |
| §8.2 | Drafts must pass document validation, yet unfinished work must always be saveable | Separate saving drafts from registering/publishing valid specifications |

The final rule release should be self-contained. "Unchanged from v2" is fine in a review proposal, but an implementer should not need to assemble the binding format from three documents and several rulings.

**8. Tighten readiness and completion without blocking unrelated work**

Readiness currently says "dependencies available or declared." Declaration alone cannot make an execution dependency ready.

Evaluate each dependency at the phase when it is needed:

- Missing integration provider: implementation can proceed.
- Missing dependency needed by the current task: that task cannot start.
- Missing optional notification service: follow its queue/skip policy.

Similarly, "any NOT_CHECKED finding prevents completion" should mean **any applicable, required completion check**. An unrelated unavailable service should not block completion.

The closeout must account for all requirements, including satisfied SHOULD/MAY items. The current wording that SHOULD/MAY "need a disposition, and do not count as delivered" should apply only when they were not fulfilled.

**9. Strengthen the conformance corpus with operation sequences**

The listed fixtures are a good start. Several guarantees cannot be tested with static YAML files alone.

Add executable scenarios for:

- Two concurrent publications: exactly one succeeds.
- Same operation ID and payload: original result returned.
- Same operation ID, different payload: rejected.
- Registry outage and recovery: no acknowledged update lost or duplicated.
- Handover to a successor that never acknowledges.
- Scope replacement that weakens an obligation.
- Evidence attached to the wrong artifact digest.
- Restore from backup with evidence references still resolvable.

Also, preserve the old doctor/CI counts as **historical measurements**. The new unified validator should explain its differences from both old implementations; it cannot be expected to reproduce two conflicting definitions of validity as one result.

**My recommendation to you:** authorize the candidate implementation and pilot now, with these corrections included in its acceptance criteria. Keep the doctrine bump and production adoption gated on the demonstrated results.

There is no need for another broad redesign. The next deliverable should be the complete schemas, semantic rules, executable conformance tests, and five pilot examples—with a short record of how these remaining inconsistencies were resolved.
