---
sow: session-topology-distribution
project: org
rev: 1
n: 1
schema_rev: 17
created: 2026-08-23
updated: 2026-08-23
status: PROGRESS
lifecycle: DECISION-RECORD
execution_model: AGENT
requested_by: "ruling: RULING-372, projects/org/sow/session-topology-distribution/CHARTER-session-topology-role-skill-distribution-and-pilot.md"
done_when: "Canonical role, Codex persona, merge/relay skill, and bounded pilot runbook updates land and lint; pilot execution remains held on companion zero-employee mechanics commands."
restaufwand: 2
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-worker-session-topology-distribution-20260823
work_repo: zeroemployeeorg/org
work_worktree: /private/tmp/org-worker-session-topology-distribution-20260823
branch: agent/session-topology-distribution-20260823/role-skill-pilot
last_host: matormini-01
last_head_sow_repo: 1635771608b6e3072416bfe8fb70f8b034cc787a
last_head_work_repo: 1635771608b6e3072416bfe8fb70f8b034cc787a
ledger:
  - claim: canonical-role-docs-name-ruling-372-session-topology
    state: PROGRESS
    check: "pending lint after integration"
  - claim: bounded-two-worker-pilot-runbook-filed
    state: PROGRESS
    check: "pending lint after integration"
next_three_acts: ["Run zeo lint on this SOW and the runbook", "Master integrates this worker branch into master/session-topology-distribution-20260823", "Hold actual pilot execution until companion zero-employee mechanics commands exist"]
---

# session-topology-distribution SOW-1 - role, skill, and pilot runbook distribution

## What changed

This rev distributes RULING-372's transactional session topology into the org-owned role
and skill surfaces:

- `roles/BOOT-MASTER.md`
- `roles/BOOT-SPARRING.md`
- `roles/BOOT-SUBAGENT.md`
- `roles/agents/zeo-master.md`
- `roles/agents/zeo-sparring.md`
- `roles/agents/zeo-stream.md`
- `.codex/agents/zeo-master.toml`
- `.codex/agents/zeo-sparring.toml`
- `.codex/agents/zeo-stream.toml`
- `.codex/skills/zeo-merge-ritual/SKILL.md`
- `.codex/skills/zeo-relay/SKILL.md`

The added contract is the one RULING-372 authorized: one Master integration branch per
active session, code workers as short-lived child branches/worktrees with exclusive scope,
Master as sole integrator/session-projection writer, Sparring with no implementation branch,
exact ruling lifecycle tracking, and pilot-only close/GC enforcement.

## Pilot runbook

Filed `projects/org/runbooks/session-topology-two-worker-pilot-2026-08-23.md` as the bounded
two-worker pilot runbook. It is intentionally held on the companion zero-employee mechanics
commands; the runbook does not claim fleet enforcement exists yet.

## Handoff

If zero-employee needs source scaffold copies, consume these org artifacts by path and commit.
Do not rebuild role text from memory.
