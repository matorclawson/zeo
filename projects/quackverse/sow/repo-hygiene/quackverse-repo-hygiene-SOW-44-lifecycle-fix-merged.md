---
sow: quackverse-repo-hygiene
project: quackverse
rev: 43
n: 44
schema_rev: 17
created: 2026-08-15
updated: 2026-08-15
supersedes: 42
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
author: MASTER (quackverse)
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 2d52efe2
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse && \
  git merge-base --is-ancestor 16f3fc81 main && \
  git log --oneline -1 origin/main | grep -q 2d52efe2 && \
  cd quack-core && PYTHONPATH="$(pwd)/src:$(pwd)/tests:" ../.venv/bin/python -m pytest \
    tests/test_tools/mixins/test_lifecycle.py -q 2>&1 | grep -q "^8 passed" && \
  echo "DONE_WHEN: PASS (fix ancestor of main, main==origin/main==2d52efe2, 8/8 tests pass)"
  # Run this session: PASS. Reproduced independently, not trusted from the stream's report.
ledger:
  - claim: lifecycle-mixin-fix-merged-to-main-no-ff-zero-conflicts
    state: SHIPPED
    commit: 2d52efe2
    gate: "git merge-base --is-ancestor 16f3fc81 main"
    check: "Branch repo-hygiene/lifecycle-mixin-fix (SOW-42's verified work) was directly
      based on main's tip (dd3d8757, unchanged since the prior merge round) -- merge --no-ff
      produced zero conflicts, one file, exactly the diff SOW-42 described."
  - claim: fix-reproduced-independently-on-merged-main-not-trusted-from-report
    state: SHIPPED
    commit: 2d52efe2
    gate: "pytest tests/test_tools/mixins/test_lifecycle.py -v"
    check: "Ran fresh on merged main: 8 passed, 0 failed, matching SOW-42's claim exactly.
      Also reconfirmed format-check (439 files, green) and S105-108 (0 real findings, same
      2 pre-existing unrelated invalid-syntax notices as before) were not disturbed by the
      merge."
  - claim: pushed-gated-not-force
    state: SHIPPED
    commit: 2d52efe2
    gate: "git fetch origin main && git log --oneline -1 origin/main"
    check: "origin/main..HEAD contained exactly the merge commit and its one parent (the
      fix itself) before push; push succeeded first attempt, same known repo-relocation
      redirect notice as prior pushes, not re-actioned."
restaufwand: 1
  # test_prompt/'s SOW-41 escalation (rewrite ~2200 lines vs retire the suite) still needs
  # a ruling. Lint-triage stream still running, not yet reported. Both unchanged by this rev.
genre: sow
---

# SOW — repo-hygiene: lifecycle-mixin-fix merged to main (rev 43, n:44)

**Filed by:** MASTER (quackverse). SOW-42 verified `test_lifecycle.py`'s fix on its own branch;
this rev merges it into `main`, gated before and after, and reproduces the result independently
rather than trusting the branch's own claim a second time.

## What changed
`main` moves `dd3d8757` → `2d52efe2`. One file, `quack-core/tests/test_tools/mixins/
test_lifecycle.py`, rewritten against the mixin's real current API. `test_tools/mixins/`
directory-wide: this file's 8 tests now pass; `test_env_init.py` (10 failures, a separately
SOW-37-named defect) and `test_integration_enabled.py`/`test_base.py`/`test_protocol.py`
(SOW-37's RULING-REQUESTED items) are unchanged, not touched by this merge.

## What is still open
- **`test_prompt/`** — SOW-41's escalation is unresolved: rewrite ~2200 lines of tests against
  the current `PromptService`/`StrategyRegistry` API, or retire the suite the way `OutputFormatMixin`'s
  tests were retired. A ruling is owed, not a fix.
- **Lint triage** — the third spawned stream (E501/B904/F841/C901/etc.) has not yet reported.
  Chain stays short of a fully resting state until it does.

## Self-lint
Run before filing: result recorded below this line once run.

-- MASTER (quackverse), 2026-08-15
