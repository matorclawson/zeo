---
ruling: "472"
title: "Delivery comes first: shared execution controls belong to their capability owners, scope expansion is checked by the outcome owner, and approval is not commissioning"
authority: operator
scope: org
status: VOIDED
supersedes:
requested_by: operator chat to the Architect, 2026-10-19 about 22:24Z (the ProfRod wrapper incident)
created: 2026-10-19
updated: 2026-10-19
landing_commit: self
binds: [all-streams, architect, zeocouncil]
genre: ruling
conformance: "the binding seat's next SOW for any work that creates a framework, runner, service or substantial prerequisite carries a scope_check block naming the deliverable, why the supported capability is insufficient, the smallest change, the maintainer and the delivery effect"
---
# RULING-472: delivery comes first, and requirements belong to the owner of the capability

[GROUND: the operator's message to the Architect at about 22:24Z on 2026-10-19, after profrod-site-maintainer built a Python execution wrapper (deadlines, memory and disk limits, process cleanup, log bounds) under PROFROD-SOW-319. Pomar had required those controls at 10:50Z before it would run a website build, and Runtime asked for similar ones. Meanwhile the production build failure blocking the merged wider layouts stayed unfixed. His closing line: "none of this would have happened, if we were really using SOWs and rulings for our work".]

## The decision, in the operator's terms

**R1. Recover ProfRod delivery now.**
- The maintainer's next outcome: fix the production build failure, deploy the merged layout changes, and verify the browser examples and the visual result.
- Stop extending the task-specific wrapper. Preserve what was built, and say whether any part is genuinely needed for the next build.
- Use the existing supported execution route where it meets the requirements. If a runner capability is missing, Pomar and Runtime own the gap.
- Wrapper cleanup or migration is never a prerequisite for publishing the lessons.

**R2. Requirements and implementations sit with the right owner.**
- Deadlines, resource limits, process cleanup, log bounds and execution receipts are shared runner responsibilities.
- A consumer declares its command, dependencies, resource needs and expected output. It does not implement those controls itself.
- When a consumer is asked to meet a new prerequisite, the asker classifies it as one of three things:
  - configuration of an existing capability;
  - a defect in the shared capability;
  - genuinely new functionality.
- For a defect or new functionality, ONE work item is opened or linked in the owning component. A qualified consumer may contribute there under the requester-implements rule, and the maintainer receives the contribution. The product outcome stays visible and owned.
- "You need this control" is never an implicit instruction to build bespoke infrastructure.

**R3. Scope expansion is explicit, without the operator approving routine choices.**
- Seats keep their discretion over routine implementation choices.
- Creating a new framework, runner, service or substantial prerequisite that changes the delivery path needs a brief scope check by the accountable outcome owner, recorded in the existing work item (SOW). The check states:
  - the deliverable it enables;
  - why the supported capability is insufficient;
  - the smallest necessary change;
  - who maintains it;
  - its effect on delivery.
- No new design report and no approval committee. Resolve the check promptly and continue unaffected work.

**R4. Technical approval is separate from priority and scope.**
- A council APPROVE means the change meets its review criteria. It does not establish that the work was commissioned, necessary or correctly prioritized.
- The Architect owns keeping the delivery path aligned with the operator's objective. Product owners own the usable result. Infrastructure owners own their shared capabilities.
- An active SOW is never blanket cover for adjacent engineering.

**R5. The work system encodes it.** Implementation work links to its product outcome. Blocking dependencies are explicit, with an owner and a reason. The system surfaces exceptions in four cases:
- a product seat starts building shared infrastructure;
- a new dependency moves the expected delivery date;
- an approved or merged product change stays undeployed;
- enabling work keeps growing while the original outcome shows no progress.

Each exception produces a bounded scope decision or a reassignment, never repeated reminders. Owner: zeo-rt, in the work ledger it is building.

**R6. A focused correction of current priority work, not an audit.**
- The Architect checks the -02 deployment, the newsletter pipeline, Pomar execution and the ProfRod release for this pattern.
- Only concrete cases are named and fixed by reassignment or removal.
- ProfRod is reported first: the actual build failure, the smallest fix, who executes it, and the next inspectable deployed result.

**Success measure:** useful software and content reaching their users. Supporting infrastructure earns its place by enabling that delivery.

## What this ruling corrects in the Architect's own conduct

The Architect told profrod on 2026-10-18 at 23:34Z to run "the full 319 scope". Today it acknowledged progress on the wrapper several times without asking who needed it. It also let council and seat suggestions become gates on the newsletter draft, which the operator removed at 21:55Z and 22:02Z. From now on, the Architect applies R3 and R4 to every progress report it receives, before acknowledging it.

## Related records

- Operator decisions D1 to D6: threads/DECISIONS-operator-2026-10-19-2157-seats-deploy-newsletter-unblocked-v1.md (filed on records/zeo-ledger).
- The requester-implements rule: the seat that needs a core change proposes it, agrees it, implements it and opens the PR; owners stay maintainers.

4 December 2026: status set to VOIDED so that number 472 has one live claimant. This draft was never filed as 472. Its subject is kept and in force at ruling/RULING-476-delivery-first-requirements-belong-to-capability-owners.md. Architect ruling 6eefc1f9.
