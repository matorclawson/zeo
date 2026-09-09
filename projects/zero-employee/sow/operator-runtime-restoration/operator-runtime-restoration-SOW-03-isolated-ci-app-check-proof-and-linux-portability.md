---
sow: operator-runtime-restoration
n: 3
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator whole operating outcome in Judge Dredd mode
branch: principal/zeo-runtime/operating-recovery-20260909
last_head_work_repo: efd330de46b3e81ec5567432c1c0a4bb38fee0d7
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/principal-zeo-runtime-recovery-20260907
---

# Isolated CI and App receipt publication exercised

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HANDOVER

Continues SOW-02. Runtime efd330de46b3e81ec5567432c1c0a4bb38fee0d7 is committed and pushed on the single operating-recovery branch. Full make verify passed in /tmp/zeo-operating-gate-03.log. No runtime PR or intermediate elder review was opened. New localci package provides host-installed plans, exact Git bundles, durable request IDs, bounded isolated Woodpecker execution, host-owned logs, signed receipts, no implicit rerun after uncertain intent, standing discovery and App publication. The worker receives neither the signing key nor GitHub credentials. Failed and unknown results publish failure. Publication failures are held until explicit retry.

Real controlled process probes ran through zeoci, then product CI receipt verification and the existing Keychain App client. Commit 8e82f0175c024df19ae422d594efeb04c59d58e9 now has independently fetched App check 102321508283, ci/zeo/transport-pass, success; and check 102321513803, ci/zeo/transport-fail, failure. Publisher is App4796237. Passing request cc59a6778e8b6f2cf30e7ecaf6eae68f326dd84e26985bb4b46e7eaf213f6c70; failing request 07a55b67cf185983d22cb9cb85f98989bafa21e34bf1f8dce4c364443c7d5556. Receipts and logs are under /Users/rodbot/.local/share/zeo/operating-proof-20260909/local-ci/requests. The checks are non-required transport probes, not a substitute for the repository gate or a merge proof. No branch protection has changed.

Pinned Woodpecker executable SHA256 576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6, version3.18.1. Isolated toolchain image SHA256 08bc43b48f881f67e27f156d0942506fe4bbd3d876779b5e3365f646ac3b803f includes Go1.27, uv, Python, jq and gh. The initial minimal image exposed test assumptions about gh/jq presence. Default workflow-root discovery selected the workflow's directory; explicit repo-path corrected it. Private bounded blob handling was needed because Git bundles exceed the seat-profile document reader's one-MiB limit; actual 4.6-MiB source export exercised this boundary.

The full Linux ARM64 gate at efd330d ran as request d4c4d7d60e36d92a36b9a5d6e924102130079f7e59606b7687e1f3107437b42b. Python passed; Go found one real terminal-input portability defect: syscall.Dup2 was unavailable on Linux ARM64, and replacing it with unix.Dup2 exposed Dup3's rejection of equal old/new descriptors when the owned input already occupies fd0. The pending correction retains fd0 and clears CLOEXEC without duplicating it. The existing behavioral test covers closed stdin and zero/19/one-MiB bodies; its cross-compiled Linux ARM64 run passed after this correction. Full local make verify is running in /tmp/zeo-operating-gate-04.log before committing that correction and rerunning the full Linux request at the new exact head.

Current GitHub principal authentication has push but not maintain/admin permissions on both runtime and org; both repositories are private. Ruleset cutover therefore requires a separately authorized admin credential or Operator action once the exact verified replacement and rollback are prepared. No blind retries or protection weakening. The native zeoci host account is absent and sudo requires authentication; preserve the hosted native lane until the isolated native replacement can actually run. Current Claude auth status reports loggedIn=true via claude.ai; this is a login observation, not quota or a completed provider-turn proof.

A fresh worktree inventory is saved at operating-proof-20260909/worktree-inventory-0409.json. Other actors are actively changing work: the app Master runtime tree advanced to a938051 with two tracked changes during this session, and app/ducktyper Principal org trees have untracked work. Preserve them. Main trees are clean; runtime main is behind. Our runtime and org worktrees are clean at their respective checkpoints apart from the explicit pending fd0 correction. Org PR644 is CLOSED, not a usable open preservation PR. New org SOW commits still need remote preservation and eventual integration in one consolidated change.

Remaining work is not waived: finish interrupted-CI recovery and retention, current build/project upgrade behavior, protocol schema and scoped client coverage, CI status/usage projection, deterministic workspace retirement with live-actor refusal and remote preservation, Linux shadow equivalence and admin-ready protected cutover artifacts, real Master/Sparring provisioning and provider turns, organizational bindings/commission loop, and an actual App-mediated reviewed merge. Prepare all independent installation work before any unavoidable credential checkpoint. Do not ask elders to review this internal checkpoint or call the operating outcome complete.
