---
design: session-integration-topology
project: org
genre: design
created: 2026-08-23
status: SUPERSEDED
decided_into: projects/org/design/session-integration-branch-and-worktree-topology-2026-08-23-Rev-2.md
---

# Design — session integration branches, isolated worktrees, and real-time Master/Sparring review

QUESTION: What Git and relay topology lets several scoped agents work concurrently without a branch per filing, shared-index contamination, duplicate work, or a Sparring verdict stranded from the Master who must act on it?

## Ground

RULING-359 already requires one protected-trunk session branch and one end-of-session PR, but its reception did not define how Master integrates subagent work or how Sparring participates without becoming a parallel delivery lane. The result has been a fan-out of short branches whose files were later content-identical but not ancestry-identical.

`CONCURRENT-SEATS-SOW-1` records the paid failure from two seats sharing a worktree/index: one commit swept another seat's staged files into unrelated provenance. RULING-371 separately establishes that multiple Master/Sparring instances may coexist when exact identities and work scopes differ, and that ambiguous seat-type lookup must fail closed. The current relay can identify instances and deliver messages, but does not yet describe a Master session's integration branch or owned worktree set.

APPROACHES:

- name: "A — one Master-owned integration branch per session, short-lived agent worktree branches, relay-backed Sparring review (recommended)"
  evidence: "Extends RULING-359's one-session-branch cadence, satisfies RULING-371's exact-instance/scope law, and removes the shared-index mechanism paid for in CONCURRENT-SEATS-SOW-1."
  tradeoff: "Master must actively maintain a small session manifest and integrate each finished agent branch; a new `zeo session` surface and role/skill updates are required."

- name: "B — every filing or review opens its own branch and PR"
  evidence: "This is the practical shape that accumulated in the current repository: independently pushed filing branches, duplicate content with different ancestry, and reviews disconnected from the Master branch."
  tradeoff: "No shared index, but excessive branch/PR count hides ownership, makes duplicate work likely, and forces Master to reconstruct state from a graph rather than one session ledger."

- name: "C — Master, Sparring, and agents share one branch/worktree"
  evidence: "It minimizes branch count without new tooling."
  tradeoff: "Rejected: the paid concurrent-seats incident proves that independent sessions sharing a Git index contaminate commits and provenance. A shared branch is only safe when one serialized writer owns the worktree."

## Recommended model

Adopt A with these explicit boundaries:

1. **One Master session branch.** At session start, Master creates `master/<project-or-program>-<date>-<session-id>` from fresh `origin/main`. It is the only branch that will become the session PR.
2. **One Master session manifest.** A tracked, Master-only manifest on that branch records the session ID, Master and Sparring instance IDs, base SHA, integration branch, scoped work items, each agent's branch/worktree/head/state, and the eventual PR/termination state. It is durable successor state, not a secret-bearing runtime ledger; live thread addresses and credentials stay out of Git.
3. **One isolated worktree per writer.** Every executing subagent gets a distinct worktree and a branch rooted at the current Master integration branch. Its scope is one chartered task/stream. It may commit and push that branch for durability, but never opens a PR to `main`.
4. **Master integrates and retires.** When a subagent is green, Master rebases or cherry-picks its verified commits onto the integration branch, records the resulting integration SHA in the manifest, then removes the clean agent worktree and deletes its branch. A conflict, stale base, or incomplete gate stays `HELD` in the manifest rather than spawning a duplicate branch.
5. **Sparring reviews, not branches.** Sparring receives the Master branch/PR and exact session identity through relay. It uses an isolated read-only checkout, returns a `review-verdict`/ruling artifact to the exact Master instance, and never owns a competing delivery branch. Master materializes the received artifact by explicit path on the integration branch, preserving the Sparring instance and message ID as provenance.
6. **One PR and real review.** Only the Master integration branch is rebased, pushed, and opened as a PR. Sparring conducts the final GitHub PR review under its distinct account after sampled descent; approval is the review receipt, not a substitute for the relay verdict. Master never self-merges.

## Minimum manifest contract

The proposed `zeo session` record must make these fields queryable and validateable: `session_id`, `master_instance`, `sparring_instance`, `scope`, `integration_branch`, `base_sha`, `work_items[]` (`stream/task`, `agent_instance`, `branch`, `worktree`, `exclusive_scope`, `state`, `last_head`, `gate`), `pr`, and `termination`. Only Master may mutate the record. The tool rejects two ACTIVE work items with overlapping exclusive scopes, a branch outside the session namespace, or a worktree shared by two writers.

## Phased implementation after a decision

1. File a ruling/charter that supersedes RULING-359 only where necessary: Sparring becomes branchless reviewer; Master becomes integration-branch owner; streams retain isolated branches until integrated.
2. Build `zeo session start|add-work|record-integration|close|status` with schema validation and behavioral tests for duplicate scopes, shared worktrees, stale-base integration, and successor reconstruction from a fresh checkout.
3. Update Master/Sparring/stream roles, merge-ritual and relay skills, and installed/scaffolded seat copies from the same canonical text.
4. Run one bounded two-agent pilot. Its success criterion is one session branch, two short-lived agent branches, zero shared worktrees, one merged PR, and a Sparring review that names the exact relay verdict.

NOT DECIDING HERE:

This design does not change the one-corpus topology decision, authorize an immediate migration of existing branches/worktrees, or replace durable SOW/ruling truth with the session manifest. It also does not make a relay registration proof into a claim of live thread delivery.
