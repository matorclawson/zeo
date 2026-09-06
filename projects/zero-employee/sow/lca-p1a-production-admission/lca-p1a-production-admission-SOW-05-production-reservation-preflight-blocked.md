---
sow: lca-p1a-production-admission
n: 5
schema_rev: 17
project: zero-employee
incarnation: f6de4a0a
created: '2026-09-06'
updated: '2026-09-06'
supersedes: 4
predecessor: lca-p1a-production-admission-SOW-04-linearizable-reservation-registration-held.md
requested_by: "Principal decision msg_0aa4ac66-9610-4d68-bfec-2ff3faaa8441 at org issue #224 comment 5560100542, bound to runtime f7ad850d1416ef75c4326d0cb20e826fbda47c2a"
status: BLOCKED
lifecycle: HANDOVER
standdown_cause: MISSING-INPUT
standdown_ground: "The authorized reservation-and-plan-only act cannot begin: production root, binding root, all three production worktrees and branches are absent; no exact capsule references or bytes were supplied; and the Principal provider session remains unresolved while provider allocation is not authorized. No production mutation occurred."
next_three_acts: ["Principal decides and separately authorizes exact worktree/branch, runtime-root/binding-root, and capsule provisioning with exact capsule source semantics", "after those artifacts exist, reverify canonical paths, clean heads, subjects, capsule SHA-256, collision absence, and unchanged canary", "authorize and perform the separately bounded Codex allocation before requiring a fully valid immutable admission plan, or provide a reviewed staged-plan contract that the current strict CLI actually supports"]
restaufwand: "exact capsule source paths and bytes for zep5, zem7, zes7; separately authorized worktree/branch and root provisioning; one separately authorized provider-native Codex allocation; then reservation receipt and valid immutable plan creation"
issue_first: true
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-lca-p1a-production-admission-sow-02
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/runtime-lca-p1a-production-admission
branch: stream/lca-p1a-production-admission/runtime-01
last_host: matormini-01
last_head_sow_repo: 4bb1ff2b5648173ad28bf1935034e0575e5fd332
last_head_work_repo: f7ad850d1416ef75c4326d0cb20e826fbda47c2a
done_when: "preflight either proves all exact reservation and valid-plan inputs exist without drift or stops before mutation with exact evidence; no provider launch, endpoint effect, or invented field occurs"
ledger:
  - claim: authorized-production-reservation-preflight-stopped-before-mutation
    state: BLOCKED
    commit: f7ad850d1416ef75c4326d0cb20e826fbda47c2a
    check: "filesystem probes -> production runtime root and all three named production worktrees absent; git local and remote ref probes -> all three named branches absent; PR #543 exact SOW bytes -> capsule refs/IDs remain UNRESOLVED; strict runtime reservation validation requires existing roots/worktrees/capsule files"
    gate: "separate authority and exact bytes are required; the stream cannot infer capsule content or broaden reservation-only authority into repository/root/daemon provisioning"
  - claim: subjects-and-canary-remain-unchanged
    state: HELD
    commit: external
    check: "gh api user -> matorclawson/261499607; gh api users/profrod-sparring -> profrod-sparring/210677307; old profrod-ai login -> 404; ps and launchctl -> PID 11318 still org.zeroemployee.zeo.canary2 at the Canary 2 root"
    gate: "reverify again immediately before any later authorized mutation"
---

# LCA-P1A SOW-05 — production reservation preflight blocked

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `BLOCKED`

## 1. Authorized boundary

Principal decision `msg_0aa4ac66-9610-4d68-bfec-2ff3faaa8441` accepted runtime
`f7ad850d1416ef75c4326d0cb20e826fbda47c2a` and authorized production
reservation plus immutable admission-plan creation only. Provider allocation,
provider launch, endpoint effects, enrollment, merge, and canary mutation remain
held. The instruction explicitly requires stopping rather than improvising if
facts drift or the CLI cannot perform the staged operation.

## 2. Exact preflight ground

The exact production runtime root remains absent:

`/Users/rodbot/Library/Application Support/Zero Employee/orgs/org_local000000000000`

Therefore its binding root and coordinator socket are also absent. The three
exact PR #543 worktrees remain absent:

- `/Users/rodbot/code/zeroemployeeorg/org-worktrees/runtime-production-principal-zep5`
- `/Users/rodbot/code/zeroemployeeorg/org-worktrees/runtime-production-master-zem7`
- `/Users/rodbot/code/zeroemployeeorg/org-worktrees/runtime-production-sparring-zes7`

Their local and remote branches also remain absent:

- `runtime/production/principal-zep5-20260906`
- `runtime/production/master-zem7-20260906`
- `runtime/production/sparring-zes7-20260906`

This is consistent with, not newer than, the PR #543 cutoff. It nevertheless
prevents the current reservation command: request validation requires an
existing runtime root, binding root, three existing canonical worktree
directories, and three existing capsule files.

PR #543 gives no exact capsule file path or capsule bytes for any seat. Its
capsule IDs and sources remain `UNRESOLVED`. Creating capsule content or
choosing a path would infer a production identity field. Creating the named
worktrees, branches, roots, binding source, or a production daemon would also
expand the decision beyond reservation-and-plan-only authority.

The Principal Codex allocation and provider session remain `UNRESOLVED`.
Provider-native `thread/start` is a separately authorized provider effect and
is not authorized here. The strict plan validator requires the exact returned
Principal session and matching allocated record, so a valid immutable prepared
plan cannot be created before that separate stage. The runtime exposes no
reviewable incomplete-plan state that can later be mutated in place.

## 3. Reverified external state

Current authenticated Principal subject is exactly
`matorclawson/261499607`. Current Sparring identity is exactly
`profrod-sparring/210677307`; the historical `profrod-ai` login returns 404.
This satisfies the decided numeric independence relationship but does not fill
the missing filesystem or provider inputs.

Canary PID `11318` is unchanged. `ps` still reports the pinned canary binary
running at `/Users/rodbot/Library/Application Support/Zero Employee Canary 2`,
and `launchctl` still maps it to `org.zeroemployee.zeo.canary2`. It was not
stopped, repurposed, signaled, or written.

## 4. Outcome and resume condition

No production directory, branch, worktree, capsule, reservation, receipt,
plan, allocation, binding, endpoint, occupancy, supervision, or rotation was
created. Consequently there is no receipt path, reservation digest, minted ID,
or provider session to report.

Resume only after a new exact decision supplies capsule source semantics and
authorizes the prerequisite roots/worktrees/branches, or points to already
provisioned exact artifacts. A fully valid immutable plan additionally waits
for a separately authorized provider-native Codex allocation. Re-run every
preflight and recheck PID `11318` immediately before any mutation.
