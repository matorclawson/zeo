---
sow: runtime-principal-definition
n: 23
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-22-ci-requested-signing-hold-linkage-recorded.md
requested_by: "Master zeoruntime-master-g5: independent native sync review v2 PASSED both actual coordinator cases at zero-employee@12d48b311f8cb4b9746b02349f39f1015864e201 (request b1cccf95bd79b7e4aca3a9521737f9b3e33b750a03673443ac910af6915cd947, whole 5316-byte log SHA256 fd5e0d6f589d5ab78694cb3ff11cd9f175492d09d3418aae5ea1160e7c98eda3); the earlier plan-20 failure attributed to roots own harness setup omitting terminal-activation, not a regression in either fix; a final full gate on the integrated candidate still required before publication; remain HELD, no new work"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 742899bf8d4277a2c19fac4c1b2f2e0b59c0e129
last_head_work_repo: 12d48b311f8cb4b9746b02349f39f1015864e201
issue_first: true
ledger:
  - claim: independent-native-sync-review-v2-passed-both-coordinator-cases
    state: HELD
    commit: "zero-employee@12d48b311f8cb4b9746b02349f39f1015864e201"
    check: "none -- Master's own relayed result, not this stream's run. Request b1cccf95bd79b7e4aca3a9521737f9b3e33b750a03673443ac910af6915cd947, completed 14:13:07.243419Z, whole 5316-byte log SHA256 fd5e0d6f589d5ab78694cb3ff11cd9f175492d09d3418aae5ea1160e7c98eda3: both ticks preserve native row bytes including extra fields (the predicate extraction changed nothing it was not meant to, confirmed behaviourally rather than only by the earlier static term-by-term comparison), and an unknown runtime is still refused (the allowlist extension did not weaken the guard). The earlier plan-20 failure is attributed to root's own harness setup omitting terminal-activation (project.relay_activation_unavailable), not a defect in either fix, and that failed receipt is not usable for publication. A final full gate on the integrated candidate remains required before anything publishes."
    gate: "n/a -- independent CI, not run by this stream; a final full integrated gate is still owed before publication"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-23 — both Go fixes independently verified, holding for the final integrated gate

Independent native sync review v2 confirms both assigned fixes at
`zero-employee@12d48b311f8cb4b9746b02349f39f1015864e201` behaviourally, not just
statically: byte-preservation of native rows including unknown extra fields (the
predicate extraction proven clean, now confirmed behaviourally rather than only by the
term-by-term comparison this stream ran before extending it), and an unrecognized
runtime still refused (the allowlist extension did not weaken the guard). The earlier
plan-20 failure is root's own harness gap (`terminal-activation` omitted from the
fixture setup, yielding `project.relay_activation_unavailable`), never a regression in
either fix, and that receipt is not valid for publication. A final full gate on the
integrated candidate is still owed before anything publishes.

**Holding, as instructed.** No CI is running against this stream's scope; the remaining
path is a decision chain (the signing hold, the live-transition dependency already
recorded in SOW-21/SOW-22), not an engineering one. No new work started. If the final
integrated gate names a defect in this stream's code, that returns here. `93826`,
`24803`, the fleet, and the retired `dryrun-principal` row remain untouched.

## Location and commit record

Recording only -- no code, role-text, or allocation change this revision. Local commit,
nothing pushed, per RULING-437.
