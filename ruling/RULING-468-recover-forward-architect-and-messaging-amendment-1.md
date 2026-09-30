---
ruling: 468
legacy_name: R-42 amendment 1
genre: ruling
title: "R-42 amendment 1: the runtime owns transport state and the records repos own filed records; four message states, answered is not done; cutover order; interim identities kept; the Architect recovers; workspaces by grouped disposition"
authority: operator        # the operator's direction of 2026-09-27, with the source review's clarifications
scope: org
binds: [zeo-rt, zeo-ledger, zeoapp, pomar, elders]
status: DRAFT              # adopted together with R-42
amends: "RULING-NNN-recover-forward-architect-and-messaging-R42-2026-09-27.md (R-42c, R-42e, R-42g)"
anchors:
  - ZEO-elders-note-r32-reseat-v5-review-fixes-2026-09-27.md §5
created: 2026-09-27
updated: 2026-09-27
source_text: R-42 amendment 1
source: "org-zeroemployeeorg#729 comment 5858073649"
source_posted_by: rodriveracom
source_posted_at: 2026-09-27T17:23:50Z
source_sha256: fa502bdbcd2ac540db2d3beb49f7c02bec687b44f2093dc5544f1a4839210281
binds-class: role
numbered_by: "zeo-ledger, the integrator (R-30d), elders note r13 section 2"
adopted_by: "the operator's decision of 2026-09-27 18:14Z, org-zeroemployeeorg#729 comment 5858458715, saved byte-exact at projects/zero-employee/evidence/zeo-ledger/ZEO-LEDGER-SOW-50/operator-decision-5858458715.md.txt"
clarified_by: "the operator's clarifications of 2026-09-27 20:03Z, org-zeroemployeeorg#729 comment 5859364470, saved at projects/zero-employee/evidence/zeo-ledger/ZEO-LEDGER-SOW-50/operator-clarifications-5859364470.md.txt; adviser note r33 §4, 729 comment 5858442773, saved at projects/zero-employee/evidence/zeo-ledger/ZEO-LEDGER-SOW-50/adviser-note-r33-5858442773.md.txt"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `DRAFT`, adopted together with R-42 · **To:** ZEO-LEDGER, ZEO-RT, ZEOAPP, POMAR

# R-42 amendment 1

**Scope.** It clarifies the messaging contract and the workspace policy, and nothing else. R-42's direction, and its order, are unchanged.

## A1. Two owners, and filing never blocks acceptance (amends R-42e.1)

**The runtime's durable message log owns transport state:**

- each message's id;
- sender and receiver, with seat identity marked claimed or verified;
- its sha256;
- every state change, with its time.

**The records repos own filed organisational records:** SOWs, rulings, filed intake.

- **The runtime accepts and stores a message durably without waiting for any filing.** A filing delay, a records-repo outage or an integrator backlog never delays acceptance.
- **A filed record cites the message id it came from.** A message carries the record path once it's filed.

## A2. Four states, and answered isn't done (amends R-42e.1)

| State | Meaning |
|---|---|
| **stored** | the runtime holds the message durably |
| **delivered** | it reached the receiver's session |
| **acknowledged** | the receiver confirmed it has the message |
| **answered** | the receiver replied |

- **Answered never means the work is complete.** The work's state lives in its SOW (and later the work ledger), not in the message.
- **A redelivered message keeps its id.**

## A3. Cutover order (amends R-42e.3)

1. **Prove the channel:** R-42e.2's first connected proof passes.
2. **Redirect new traffic** to it. From then on, no new organisational traffic goes on GitHub issues.
3. **Close each historical issue** only after its contents have been imported and each of its open obligations has moved to the runtime, with an owner, a next act and a destination (R-42e.4).
   - Its final note names where everything went.
   - Late comments go to the one final reconciliation.

**POMAR's exception** (#728) holds until cross-host delivery to the MacBook is proven.

## A4. The interim folders (amends R-42e.1)

**The import keeps every interim identity as it was issued:**

- delivery ids (`m-<sha12>`);
- notice ids;
- request ids;
- batch ids and their manifests.

A message imported from a folder keeps its original id as its runtime id, or as a recorded alias of it.

**Before anything relies on the interim storage,** ZEO-RT verifies by reading, not by assuming, that `/Volumes/ZeoWork/tmp/<seat>/` survives:

- a restart of matormini;
- every cleanup that could reach it: macOS temp cleaning, the drive's own scripts, any `tmp` sweeper.

If it doesn't survive, the folders move to a durable path before use.

## A5. The Architect in the first delivery, able to recover (amends R-42c)

- **The Architect is part of the first connected delivery,** not added later.
- **Its pending work lives in the runtime,** never only in its model context. After an Architect session restarts, the new session:
  1. reads its pending items from the runtime;
  2. resumes them;
  3. loses nothing that was acknowledged.
- **Basic restart recovery is part of the first proof:** the Architect session is restarted while a message it has acknowledged is still unanswered.

## A6. Workspaces: grouped dispositions, and a standing policy (amends R-42g)

**Existing folders get grouped dispositions.** ZEO-RT's inventory (R-42d.3) groups them by class, for example:

- the `zero-employee-*-2026092x` topic checkouts;
- the `*-connected-20260918` and `*-reconcile-20260918` copies;
- the `*-verify-*` clones;
- the `*-worktrees` parents.

It proposes one disposition per group. The operator rules per group, not per folder. Only an exception inside a group, such as uncommitted work or commits that exist nowhere else, is escalated on its own, with an owner.

**A standing retirement policy for future workspaces,** written by ZEO-RT for the operator's adoption:

- each workspace records its owner, its purpose and its end condition when it's created;
- when the end condition is met, it goes through R-42g's five offboarding conditions;
- a workspace that can't meet them becomes a named exception, never a leftover.

## The next proof, unchanged

One complete exchange:

1. the operator sends a message;
2. the Architect receives it;
3. a stream does the work;
4. the result comes back to the operator.

**It must include:**

- delivery across hosts;
- recovery after an interruption, both a runtime restart and an Architect session restart;
- the four states visible in zeoapp.