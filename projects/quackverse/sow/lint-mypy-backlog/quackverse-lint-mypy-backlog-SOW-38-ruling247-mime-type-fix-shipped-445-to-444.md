---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 34
n: 38
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 37
status: SHIPPED
resolved_by: "ruling: 247"
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "master, RULING-247, authorizing SOW-37's get_mime_type
  finding"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round17-strict
branch: quackverse-lint-mypy-backlog/round17-strict
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 6082c092
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round17-strict && \
  make lint && \
  make test-fast 2>&1 | grep -q "1567 passed" && \
  make typecheck 2>&1 | tail -1 | grep -qx "Found 444 errors in 102 files (checked 428 source files)" && \
  echo "DONE_WHEN: PASS (RULING-247's fix shipped, 445 to 444 mypy, zero regressions)"
  # Run this session, 2026-08-16: PASS.
restaufwand: |
  444 mypy strict errors remain (down from 445 at this SOW's start -- 1
  cleared: the fix's own type-narrowing resolved the return-value tuple
  mismatch it had itself surfaced). No new findings named this SOW.
ledger:
  - claim: rebase-onto-current-main-before-fix-work
    state: SHIPPED
    commit: 998b082e
    gate: "git merge-base origin/main HEAD, work_repo, before any fix work"
    check: "origin/main had moved to 998b082e (Master's own merge of
      SOW-37's prior commits). git diff 30a44d50 origin/main --stat
      returned EMPTY -- content-identical, pure merge commit on top.
      git rebase origin/main: 'Successfully rebased', zero conflicts.
      Post-rebase: HEAD == merge-base == origin/main == 998b082e, all
      three identical. Per the standing every-round instruction."
  - claim: ruling247-mime-type-fix-shipped
    state: SHIPPED
    commit: 6082c092
    gate: "make lint + make typecheck + make test-fast, plus direct live
      interpreter reproduction on BOTH branches before and after the fix"
    check: "drive/operations/upload.py:98 (resolve_file_details) now
      does mime_result = standalone.get_mime_type(resolved_path);
      mime_type = mime_result.data if mime_result.success and
      mime_result.data is not None else 'application/octet-stream' --
      matching RULING-247's authorized shape exactly and this same
      file's own sibling fix (resolve_project_path, RULING-245). LIVE
      VERIFICATION pre-fix (re-confirmed independently, not just
      inherited from Master's own s0): standalone.get_mime_type('/etc/
      hosts') returns success=False/data=None yet bool(result) is True
      and result-or-fallback still evaluates to the DataResult object,
      not the fallback string -- matches Master's own sharper
      failure-path reproduction exactly. LIVE VERIFICATION post-fix: (1)
      happy path -- resolve_file_details on a real .txt file now returns
      mime_type == 'text/plain' (isinstance str confirmed), where pre-fix
      it returned the DataResult object; (2) failure path -- the same
      unwrap-and-check pattern applied directly to a genuinely-failing
      get_mime_type call now correctly evaluates to the literal
      'application/octet-stream' string, not the DataResult object,
      confirming the fallback branch itself is real and reachable, not
      just the success branch."
  - claim: ruling247-pinning-tests-rewritten-to-assert-success
    state: SHIPPED
    commit: 6082c092
    gate: "make test-fast"
    check: "test_operations_upload_mime_type_real_bug.py rewritten from
      2 tests asserting the bug's buggy behavior to 3 tests asserting the
      fix: the grounding test (get_mime_type still returns a truthy
      DataResult, now also asserting .success/.data on a real file);
      the happy-path test (resolve_file_details's mime_type is now a
      real string, 'text/plain', not a DataResult object); and a NEW
      failure-path test (the literal fallback fires correctly on a
      genuine get_mime_type failure) added specifically to cover the
      branch Master's own sharper reproduction exercised before ruling --
      the original 2-test pin only covered the success path. All 3 pass
      against the shipped fix."
  - claim: existing-masking-test-repaired
    state: SHIPPED
    commit: 6082c092
    gate: "make test-fast, full suite, before and after"
    check: "make test-fast FAILED with exactly 1 pre-existing failure
      (test_operations_upload.py::test_resolve_file_details,
      AttributeError: 'str' object has no attribute 'success')
      immediately after the production-code fix landed, before touching
      any test file -- confirms the fix changed real behavior and that
      this specific test was masking the bug via a mock matching the OLD
      buggy shape (mock_mime.return_value = 'text/plain', a raw string
      instead of a DataResult). Repaired: mock now returns
      DataResult(ok=True, data='text/plain') -- note DataResult's
      canonical field is ok, not the deprecated success alias, same
      detail this chain's own earlier RULING-245 landing SOW already
      documented. test_drive.py's re-exported copy of this same test
      class confirmed fixed automatically (verified by running its own
      test ID directly, not assumed). Full make test-fast re-run: 1567
      passed / 4 skipped / 0 failed (up from 1566 pre-fix -- the one net
      new failure-path test), zero remaining failures anywhere."
  - claim: mypy-444-fresh-gate-confirmed
    state: SHIPPED
    commit: 6082c092
    gate: "make lint + make typecheck + make test-fast, full depth, this
      session, not inherited from RULING-247's own figures"
    check: "make lint: All checks passed (0 errors). make typecheck:
      Found 444 errors in 102 files (checked 428 source files) -- down
      from 445 at this SOW's start (1 cleared: the fix's own
      type-narrowing resolved the tuple[..., DataResult[str | None] |
      str] return-value mismatch this same finding's own type-narrowing
      had surfaced under SOW-36's earlier partial fix). make test-fast:
      1567 passed / 4 skipped / 0 failed."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 34 (n:38) — RULING-247's fix shipped, 445 to 444 mypy, zero regressions

**Created:** 2026-08-16 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 33 (n:37, the pinned-finding HELD close)

## 0 — citing RULING-247

This SOW implements `RULING-247` in full: the `get_mime_type`-truthy-`or`-
fallback bug named in SOW-37 (drive `upload.py`'s `resolve_file_details`,
eleventh instance of the `RULING-236` through `RULING-246` disease family)
is now fixed, verified live on both branches, and gate-green. Master ruled
on this immediately rather than leaving it pending — independently
reproducing an even sharper failure-path case than this chain's own
original pinning evidence before ruling.

## 1 — rebase check, first act

`git merge-base origin/main HEAD` against a freshly-fetched `origin/main`
found it had moved to `998b082e` (Master's merge of SOW-37's prior
commits). `git diff 30a44d50 origin/main --stat` returned empty — pure
content-identical, my prior branch tip was the exact content Master
merged. `git rebase origin/main` succeeded with zero conflicts.
Post-rebase: branch HEAD, merge-base, and `origin/main` all read
`998b082e`.

## 2 — the fix, verified live on both branches

Applied the exact shape RULING-247 authorized:

```python
mime_result = standalone.get_mime_type(resolved_path)
mime_type = (
    mime_result.data
    if mime_result.success and mime_result.data is not None
    else "application/octet-stream"
)
```

Live verification, before AND after, on BOTH branches (not just the
success path this chain's own original pinning evidence covered):

- **Success path**: `resolve_file_details` on a real `.txt` file now
  returns `mime_type == "text/plain"` (a real string), where pre-fix it
  returned the whole `DataResult` object.
- **Failure path** (Master's own sharper reproduction before ruling):
  `get_mime_type` on a path outside the fs sandbox (`success=False`,
  `data=None`) — pre-fix, `result or "application/octet-stream"` still
  evaluated to the `DataResult` object (never falls through, since a
  `DataResult` instance is always truthy regardless of its own fields).
  Post-fix, the same unwrap-and-check pattern applied directly correctly
  evaluates to the literal `"application/octet-stream"` string.

## 3 — tests: rewritten pin plus one new failure-path test, one masking repair

The 2 pinning tests in `test_operations_upload_mime_type_real_bug.py`
were rewritten to assert success — and a **3rd, new** test was added
specifically covering the failure-path branch Master's own reproduction
exercised, since the original pin only covered the success path. One
pre-existing test (`test_operations_upload.py::test_resolve_file_details`)
failed immediately after the fix landed — its mock returned a raw string
(`"text/plain"`) instead of a `DataResult`, exactly the masking shape this
whole disease family has been caught by every time. Repaired to
`DataResult(ok=True, data="text/plain")` (canonical `ok` field, not the
deprecated `success` alias).

## 4 — discipline ledger

- `git stash`: zero uses (mechanically blocked; never attempted).
- No `quack-core` directory/package/import-path changes.
- No blanket `# type: ignore` — none added.
- Existing masking test: NOT deleted or weakened — repaired to mock the
  REAL return shape.
- `sow-lint`: still not locatable in this environment.
- Channel audit: all decisions and this SOW are filed in the chain, not
  chat prose. No exceptions.

## 5 — carry-forward

- **444 mypy errors remain.** Trend: FALLING every round/session since
  round 10 (842→619→532→507→496→445→444).
- No new findings named this SOW — the disease-family pattern search that
  produced eleven instances across this chain's full history appears to
  have reached a natural pause point; the next mechanical target is
  whatever fresh clustering on 444 surfaces.
- Named debt carried forward, unchanged: `repo-restructure` (RULING-111
  s1/RULING-232/RULING-234 s1), the duplicate `LLMIntegration` class in
  `quack_core.integrations.llms.service` (SOW-35), `examples/
  toolkit_usage.py`'s confirmed-needs-full-rewrite status (SOW-30),
  `test_plugins/test_protocols.py`'s uncollected-pytest-class gap
  (likely `quackverse-coverage-90`'s lane).

## 6 — resume pointer

Branch `quackverse-lint-mypy-backlog/round17-strict` @ `6082c092`, pushed
to origin. Worktree
`/Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round17-strict`
clean. A continuing session should re-verify `git merge-base origin/main
HEAD` fresh (every round, not just once), then continue mechanical
clustering on the current 444 the same way this session's five commits
have — error-code + file clustering, `src/`-first pattern-recognition
pass for any remaining Result-unwrap disease instances, mechanical
`str | None` narrowing and missing-annotation fixes for the rest.

— quackverse-lint-mypy-backlog, round 17 (RULING-247 implementation), 2026-08-16
