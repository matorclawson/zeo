---
sow: runtime-app-interoperability
n: 4
schema_rev: 17
project: zeocore
status: HELD
lifecycle: DECISION-RECORD
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Independent Core review and jointly agreed Runtime binding pass the real
  application acceptance sequence
restaufwand: 5
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/zeocore
requested_by: operator directive 2026-09-10 unlocked continue where you left
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# Unrestricted gate passed and Core implementation delivered

This revision resolves SOW-03's local Keychain obstruction. The Operator confirmed that the Mini's login keychain was unlocked. The exact three formerly failing real-Keychain tests then passed in 0.37 seconds. A full gate started during the restricted-tool session was interrupted before completion; its partial log is retained as evidence, never counted as a pass. The restarted unrestricted gate and the repository's mandatory pre-push gate both completed successfully.

The implemented candidate is now committed and delivered in [profrodai/zeocore PR 66](https://github.com/profrodai/zeocore/pull/66), head `da8955f0ac1b3e442fbc02778d27812fa0ff32b9`. This closes the local authentication obstruction and the uncommitted-code state. It does not close independent review, joint wire agreement or application acceptance. The resting state is HELD on those named review and integration steps, not BLOCKED on credentials.

## Concrete delivery

- Host, wire models, schemas/vectors, CLI, managed execution guard, tests and setup wiring: `profrodai/zeocore@55bdaaeb0b2a26b72e144911a2c134ecf171d605`.
- Retained legacy transactional registration, surviving-owner restoration, snapshot cleanup and entry-point ambiguity repairs: `profrodai/zeocore@da8955f0ac1b3e442fbc02778d27812fa0ff32b9`.
- Base: `75c0270396aaf1489396406d81f9e1159e88e048`, independently fetched again before committing and still the current Core main at that check. No rebase was necessary.
- `origin/principal/zcp4/runtime-host-20260909` contains the committed head. GitHub reports that exact head on PR 66. The Core worktree is clean, and all 26 committed files match the SHA-256 values in the previously preserved candidate. No reviewed source changed merely to get a green gate.

The existing Core pull-request template is completed with the actual gate result. The PR remains a draft for concrete Runtime/ZEOconnect contract review; it has not been merged, released or independently accepted. Runtime can review source files and executable schemas directly instead of extracting the earlier patch.

## Verification receipt

New evidence is appended under `projects/zeocore/evidence/runtime-host-implementation-20260910/`; the preceding files remain intact. `verification-v2.json` binds the commits, PR, commands, results and log references.

| Run | Result |
| --- | --- |
| Exact three macOS Keychain tests after the Operator unlock | 3 passed, zero failures |
| Unrestricted `make verify PYTEST_ARGS=-q`, log `zcp4-runtime-host-verify-v5.log.json` | Exit 0; 4089 passed, four normal skips, zero deselections; coverage 90.59 percent; strict docs and all configured code gates passed |
| Existing pre-push hook's independent `make verify`, log `zcp4-runtime-host-push-v1.log.json` | Exit 0; 4089 passed, four normal skips, zero deselections; coverage 90.59 percent; push completed |
| Final source identity | Every committed file matches the prior 26-file candidate byte for byte |

The earlier 4086-test supplemental gate is superseded as the current verification status. It remains a truthful historical run with three explicit deselections. Coverage is measured with actual Python subprocess collection, at the unchanged 90 percent threshold. No authentication test was removed, weakened or waived. The local environment remains macOS and CPython 3.14.3. GitHub's Python 3.14 Linux gate was running when this receipt was prepared; follow the live PR checks for its independent result.

## Remaining sequence and ownership

SOW-02's complete S-1 through S-6 and C-1 through C-6 requirements remain binding. Runtime and ZEOconnect must accept the concrete version-1 wire packet or provide exact deltas: inherited-channel child/session authentication, canonical normalized request bytes, bootstrap redemption, per-effect consumption and revocation/fencing, and Runtime-owned artifact/result acceptance. The local IPC simulator remains explicitly a test peer, not the real Runtime proof.

After joint agreement, Runtime owns the matching Go adapter, durable operation and effect accounting, scoped artifacts and the real supervised execution path. Creator's owner must update its inspected Core dependency without an implicit pin override. The first real proof remains `creator.plan_content_portfolio@1.0.0`; Newsroom admission/restart parity, a real scoped agent turn, and one independently confirmed external effect follow in order. No acceptance row is silently closed by Python unit tests.

No further Operator credential action is required for the completed local gates. Review can proceed on the durable PR and issue668 directly, without Operator relay. The next owned Core act is to respond to concrete review deltas, rerun the affected checks on any changed source and keep the PR/receipt bound to the resulting head. Protected merge and independent acceptance remain with the authorized reviewing seats.
