---
genre: intake
id: 2026-08-27-scope-commit-trailer-enforcement-to-corpus-repositories
intake: 2026-08-27-scope-commit-trailer-enforcement-to-corpus-repositories
created: '2026-08-27'
updated: '2026-08-27'
status: PROMOTED
promoted_to: projects/zero-employee/sow/hook-scope-boundary/hook-scope-boundary-SOW-01-scope-corpus-commit-enforcement-to.md
---

WHAT:
Scope commit-trailer enforcement to corpus repositories

WHY:

The legacy Python pre-commit hook currently treats ambient `ZEO_INSTANCE_ID` or
`ZEO_SEAT` as sufficient to enforce corpus commit trailers and Sparring-only staging.
On 2026-08-27, a clean Go Unit 2C code-worktree inherited
`ZEO_INSTANCE_ID=master-zeroemployee-1`; its pre-push test suite then reproduced a
false refusal because its code-repository commits do not carry corpus filing trailers.
Environment clearing let the correct work-repository gate run, but it is only isolation
for the incident, not a durable identity policy.


DONE WHEN:

Canonical corpus-root detection scopes trailer and Sparring staging enforcement. A real
corpus remains fail-closed for missing or mismatched trailers; a non-corpus work repository
with inherited identity is not blocked by corpus-only rules. The scope classification is
available to future Go governance evidence without serializing environment values or paths.


NOT THIS:

Do not weaken corpus enforcement, clear or rewrite governed identity globally, add trailers
to code-repository history merely to appease the wrong gate, or modify Python seat launch,
relay registration, provisioning, or Unit 2C behavior.


CONTEXT:

Live work-repository evidence, captured 2026-08-27:

- `src/zero_employee/workspace.py:119-136` reads trailer requirements solely from ambient
  `ZEO_SEAT`, `ZEO_INSTANCE_ID`, and `ZEO_CONVERSATION`.
- `src/zero_employee/hooks.py:335-356` invokes that check whenever the variables are set,
  without first proving the repository is a corpus.
- `tests/test_branch_gates.py:352-366` demonstrates `run_pre_commit`; with inherited
  `ZEO_INSTANCE_ID=master-zeroemployee-1`, it returned `1` and emitted the generic
  commit-trailer refusal in the Unit 2C code worktree.
- The intended correction is a scope boundary at the hook decision point, backed by positive
  corpus and non-corpus regression tests; this filing is not a ruling and does not itself
  implement the change.
