---
sow: org-reconciliation-20260909
n: 4
schema_rev: 17
project: org
status: HELD
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: gh pr checks 649 passes and gh pr list --state open contains only 649
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: same-as-sow-repo
requested_by: operator directive 2026-09-09
branch: master/org-reconciliation-20260909
issue_first: true
last_host: Mac-mini.local
next_three_acts:
- verify hosted checks and source ancestry
- close only preserved source PRs and verify one open PR
- operator reviews and merges PR 649
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/master-org-reconciliation-20260909
standdown_cause: GATE-CLOSED
standdown_ground: operator review and protected trunk merge remain outside this reconciliation
  task
supersedes: 3
work_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/master-org-reconciliation-20260909
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD

# SOW-04: Final reconciliation candidate held for operator review

The single integration PR is https://github.com/rodriveracom/org-zeroemployeeorg/pull/649. Cleanup is executed: nine inactive worktrees and eleven local branch names retired after verified preservation, 8,904 ignored/untracked files archived and hash-checked, root main fast-forwarded to origin/main. Eight worktrees remain: root main, this integration, and six source workspaces retained for active sessions. The recovery location, original refs, archive hashes and reconstruction procedure are in SOW-02 and its evidence.

## Exact source boundary

- PR #643: `28f0394fa36c8fc777e840e8e37b7d7149a3edcc`.
- PR #644: `3354896df72f884355c668851d68efa293c7467d`.
- PR #645: `bf2d3394f605471a253c6c37d1dc7d4ad591d963`.
- PR #646: `309de56d2b8cb3812e753e4bd928d11bd86c6916`.
- PR #647: `ab5d466d932f7e9b56fe2138b2da3d3b1c9cb230`.
- PR #648: `cf670383d4b07e676ae36e94aef0a7577cad399e`.

All these exact heads and local runtime correction a071f71501c977449646cffadcc2a72d2ffad9e1 are ancestors. The final inventory is 452 source path comparisons, 451 exact blobs, with the sole intentional Makefile change registering the integration's CI regression suite. The latest additions include native console window evidence, ZeoCore consolidated review evidence, and final runtime correction publication receipts. All integrations were conflict-free; evidence/source-blob-identity-v4.json is the exact comparison ledger. Source evidence whitespace remains inherited SOURCE_RED, not normalized; every integration-owned edit passes git diff --check.

## Final hosted validation strategy and correction to SOW-03

The published PyPI zero-employee 0.12.0 wheel does not advertise multi-path checking, unlike the locally installed CLI. The published wheel was read directly from PyPI and checked against its published SHA256, without installing dependencies. Executing one real --commit-check using that wheel and the existing environment took 9.94 seconds locally and exited zero. Source job 102278408989 on ubuntu-slim had validated only about 29 files before its explicit 15-minute timeout.

Thus batch support alone was insufficient. The final workflow uses ubuntu-latest, retains the 15-minute limit, uses one canonical batch when supported, and otherwise invokes every selected file through four concurrent legacy workers using NUL-delimited xargs. Empty selections and exact debt exemptions retain their old semantics. A nonzero validator exit makes xargs and the workflow fail; deletion/rename protection runs first. No dependency, exemption or acceptance check was removed. Tests execute the actual workflow shell, including negative outcomes and all-path checking; v3 compares legacy call sets without assuming concurrent order. Earlier test versions remain historical artifacts; Makefile selects v3.

The full local gate passes 100 tests and every configured corpus check, recorded in evidence/verify-parallel-legacy-v1.log. The gate is repeated on this complete candidate before push. Hosted validation is still required on the final remote head; no claim of hosted success is made prematurely.

## Publication and source closure protocol

After pushing this candidate through the governed hook, verify GitHub's exact head and hosted check. Reread each of PRs 643–648, prove its current head is contained in origin/master/org-reconciliation-20260909, then close it with a native supersession comment linking PR 649 and the preserved hash. Re-read after closure to catch a racing head; reopen any source whose new head is not incorporated. The native GitHub closure events and linked comments are the execution receipts for this protocol, not a claim that source code was merged into protected main. Verify the remaining open PR list contains only 649. If another head advances, preserve it before claiming supersession.

The integration worktree remains clean after publication; active source workspaces are deliberately retained. The stream rests HELD for operator review/merge of PR 649. No protected-trunk merge or independent acceptance of the source implementations is claimed. The operator's requested review-queue outcome is one open PR; GitHub's live list and the source closure events are its primary ground.

All decisions/ruling-requests this session are filed in the SOW chain: yes.
