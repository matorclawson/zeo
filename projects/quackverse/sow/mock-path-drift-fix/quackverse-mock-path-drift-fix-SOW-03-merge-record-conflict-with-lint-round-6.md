---
sow: quackverse-mock-path-drift-fix
project: quackverse
rev: 2
n: 3
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 2
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "Master (quackverse), recording the merge itself -- SOW-02's own work landed on
  main via a rebase-and-merge that hit real conflicts against a concurrently-shipped sibling
  stream (quackverse-lint-mypy-backlog round 6), and the resolution is real information
  neither stream's own SOW captures on its own"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 59c53289
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse && \
  git log --oneline -1 | grep -q 59c53289 && \
  .venv/bin/python -m pytest quack-core/tests -q 2>&1 | grep -q "210 failed, 988 passed" && \
  echo "DONE_WHEN: PASS (merge landed, test count matches the merged claim)"
restaufwand: |
  WHY THIS RECORD EXISTS: SOW-02 (n:2) shipped 88 of 119 stale-`_ops`-mock-path test fixes on
  branch `quackverse-mock-path-drift-fix/fix`, forked from `origin/main` at `af9ac17c`. Between
  that fork point and Master's merge attempt, a CONCURRENT sibling stream
  (`quackverse-lint-mypy-backlog` round 6, SOW-13) shipped and merged ANN001/ANN201 annotations
  on `pandoc/operations/` -- 4 of the SAME test files SOW-02 also touched
  (test_html_to_md.py, test_md_to_docx.py, test_utils.py, test_utils_fix.py), because both
  streams' seeds explicitly warned each other about this exact possible overlap (SOW-12 and
  this chain's own SOW-01 both named it) but ran concurrently anyway per the operator's own
  "start a first wave" scoping decision.

  THE CONFLICT: `git rebase origin/main` on SOW-02's branch produced 3 real content conflicts
  (test_html_to_md.py, test_md_to_docx.py, test_utils.py -- test_utils_fix.py auto-merged
  clean). Every conflicted hunk had the IDENTICAL shape: the lint round's side (`HEAD` during
  rebase) carried a correct-but-stale `@patch("...pandoc._ops.<x>...")` decorator WITH a newly
  added type annotation (`mock_validate: MagicMock) -> None`); the mock-path-fix side carried
  the CORRECTED `@patch("...pandoc.operations.<x>...")` path but WITHOUT the annotation (it
  forked before that annotation existed). Both changes are independently correct and
  non-overlapping in intent -- the right resolution is both together, not picking one side.

  RESOLUTION METHOD: for the 3 conflicted files, took each hunk's `HEAD` (annotated) form and
  mechanically replaced `._ops.` with `.operations.` inside it (verified this substring
  substitution was safe by confirming, across all 10 conflicted hunks total, the ONLY semantic
  difference between the two sides was that one substring -- read every hunk individually
  before writing the substitution script, did not assume the pattern held without checking).
  One follow-up `ruff format` fixup was needed: the corrected, longer `.operations.` string
  pushed one line (`_convert_markdown_to_docx_once`'s `@patch` decorator) past 88 chars, which
  `ruff format` re-wrapped automatically -- applied and re-verified, not left for a future E501
  finding.

  VERIFIED ON THE REBASED, CONFLICT-RESOLVED TREE (not assumed from either side's own claims):
  zero `._ops.` patch targets remaining in any of the 3 files (grep, exact-string). ANN001/201
  ruff check on the 3 files: clean (matching the lint round's own claim). Full-repo ANN001+201
  count: 756, byte-identical to pre-merge main (confirms zero annotations were lost in
  conflict resolution). Full `quack-core/tests` suite: 210 failed / 988 passed / 4 skipped / 14
  errors -- matches SOW-02's own claimed delta (298->210, -88) exactly, meaning the annotation
  work and the mock-path fixes compose with zero interaction effects on either side. Full ruff:
  1422, byte-identical to pre-merge main (test-behavior-only change, as expected, no lint
  regression). format-check: clean after the one fixup.
ledger:
  - claim: three-file-merge-conflict-resolved-both-changes-preserved-verified
    state: SHIPPED
    commit: quackverse@59c53289
    gate: "git rebase origin/main on SOW-02's branch; manual per-hunk resolution (10 hunks
      across 3 files, all identical shape); grep for remaining _ops targets; ruff
      check --select ANN001,ANN201 on the 3 files and full-repo; ruff format --check
      full-repo; pytest quack-core/tests -q full suite; git merge --no-ff into main;
      re-gate on main itself before push"
    check: "Zero _ops targets remaining (grep, exact). Full-repo ANN001+201: 756 (unchanged
      from pre-merge main). Full test suite: 210 failed/988 passed/4 skipped/14 errors
      (matches SOW-02's own -88 claim exactly, zero additional regressions from the conflict
      resolution itself). Full ruff: 1422 (unchanged from pre-merge main). format-check clean
      after one line-wrap fixup (applied via `ruff format`, not hand-wrapped, re-verified).
      Merged --no-ff to main at 59c53289, gated again on main itself (same four checks),
      pushed with a clean push-scope guard (only Master's own commits ahead of upstream)."
genre: sow
---

# SOW — `quackverse-mock-path-drift-fix` — Rev 2 (n:3) — merge record: SOW-02's fix combined cleanly with a concurrent sibling stream's lint work

**Created:** 2026-08-16 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 1 (n:2, `quackverse-mock-path-drift-fix-SOW-02-drive-mail-pandoc-88-of-119-fixed.md`)

SOW-02's branch forked before a concurrent sibling stream's lint round shipped ANN001/ANN201
annotations on 4 of the same `pandoc/operations/` files. Rebasing onto current `main` produced 3
real conflicts, all the identical shape (annotated-but-stale-path vs. corrected-path-but-
unannotated) — resolved by combining both changes, one small `ruff format` fixup applied after.
Full account, including the exact verification run against the merged tree, is in `restaufwand`
above. Both streams' work is fully present and independently re-verified; neither was silently
dropped or overwritten.

This record exists because a merge that reconciles two concurrent streams' work is real
information — SOW-02's own text (written before the conflict existed) and the lint round's own
SOW-13 (which doesn't know this branch existed) each only tell half the story on their own.

— MASTER (quackverse), 2026-08-16
