---
sow: operator-runtime-restoration
n: 14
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
requested_by: operator directive 2026-09-09 complete remaining operating outcome
branch: principal/zeo-runtime/operating-recovery-20260909
last_head_work_repo: 7aed8f4472f80abd663a68b1c5189a9acfb07701
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/principal-zeo-runtime-recovery-20260907
---

# Managed pre-push isolation repaired

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HANDOVER

Continues SOW13 under the same Operator whole-outcome commission. Generation4 is running4bacf1a with unchanged managed allocations. The first actual Master push exposed a real candidate integration defect before any PR existed: inherited ZEO_RELAY_ROOT overrode fixture corpus locations. No hook bypass or environment-unset push occurred.

Master's first finding is preserved at its assigned org review/runtime-master-advance-prepush-block-v1.md. Principal required a new v2 correction: an environment-dependent failure of commissioned push behavior is a candidate defect; the controlled pytest run and absent push retry are distinct; a force-with-lease attempt is a forbidden mutation attempt even when the guard refuses it, never a read-only probe. Master acknowledged and filed v2. This correction does not rewrite the original testimony.

Direct ground: src/zero_employee/relay.py:54-72 prioritizes the explicitly installed managed root over the corpus argument, as intended for production. tests/conftest.py had no baseline clearing for that variable. tests/test_relay.py:148 created synthetic stream-1.json in the actual managed registry at2026-09-09T10:59:35.740404Z. Principal verified that exact fixture identity/runtime/empty worktree/timestamp, preserved its bytes and digest, and removed only that synthetic file. Existing console records remained intact. Evidence is under successor-g4-v1/synthetic-stream-1-*.json in the private operating-proof root.

Runtime commit7aed8f4472f80abd663a68b1c5189a9acfb07701 adds62 lines in only tests/conftest.py and tests/test_conftest_relay_root_guard.py. The autouse fixture removes inherited ZEO_RELAY_ROOT before each test; explicit test-installed roots remain usable. Two nested pytest subprocess controls use disposable external registries: without the fixture, a real relay write pollutes the external registry and the default-corpus assertion fails; with the fixture, both default and explicit root tests pass and the external registry contains only its unchanged sentinel. No production relay behavior or hook is changed.

The falsification condition was a guarded nested run still writing externally, or an explicit managed-root selection no longer working. Neither occurred. Fifteen focused tests passed. Full make verify gate18 then passed under umask022 with a disposable inherited root:1167 Python passes, one existing documented skip, Go vet/race suites green, and final external-registry-unchanged assertion true. Original full log and machine exit receipt are retained at /Users/rodbot/.local/share/zeo/operating-proof-20260909/successor-g4-v1/full-gate18-*. The remaining proof is actual guarded Master push under its unmodified managed environment, not another synthetic test.

Host will fast-forward the two clean assigned runtime branches to7aed8f4 for independently reviewed delta4bacf1a..7aed8f4. Existing advance reviews remain valid only for their stated range. New concise committed PR body is projects/zero-employee/review/runtime-master-advance-pr-body-v2.md. Master and Sparring each review the test delta from their owned checkouts; Master then performs one ordinary guarded assigned-branch push and opens the real PR with that body. Sparring fetches the actual PR source ref and submits a committed exact-head review if independently satisfied. The standing App supplies merge and certification. Serving release remains4bacf1a because this correction changes test files only.

Administrator authentication for actual protected CI cutover remains pending via the separate profile requested in SOW13. Do not broaden permissions, fabricate a ruleset preimage or claim cutover done. Finish all independent delivery, branch-continuation and flat packet evidence while awaiting that external input.

All decisions/ruling-requests this session are filed in the SOW chain: yes.
