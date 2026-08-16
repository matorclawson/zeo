---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 32
n: 36
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 35
status: SHIPPED
resolved_by: "ruling: 245"
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "master, RULING-245, authorizing SOW-34's three ruling-requested
  fix sites"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round17-strict
branch: quackverse-lint-mypy-backlog/round17-strict
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 80b5097c
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round17-strict && \
  make lint && \
  make test-fast 2>&1 | grep -q "1564 passed" && \
  make typecheck 2>&1 | tail -1 | grep -qx "Found 496 errors in 104 files (checked 427 source files)" && \
  echo "DONE_WHEN: PASS (RULING-245's three fixes shipped, 507 to 496 mypy, zero regressions)"
  # Run this session, 2026-08-16: PASS.
restaufwand: |
  496 mypy strict errors remain (down from 507 at this SOW's start -- 11
  cleared: the 3 RULING-245-authorized sites plus 2 latent PathResult.path
  is None guards the fix's own type-narrowing surfaced, plus side-effect
  clearances). One new, out-of-scope finding named but not fixed
  (upload.py's get_mime_type-or-fallback bug, s3 below).
ledger:
  - claim: rebase-onto-current-main-before-fix-work
    state: SHIPPED
    commit: 9ad24417
    gate: "git merge-base origin/main HEAD, work_repo, before any fix work"
    check: "Confirmed origin/main had moved to 9ad24417 (Master's own merge
      of this chain's round17 work, landed between this SOW's predecessor
      and this session). git diff af03afce origin/main --stat returned
      EMPTY -- origin/main was byte-identical in tree content to my prior
      branch tip, just with an extra merge commit on top (my own round17
      work, already merged). git rebase origin/main: 'Successfully rebased
      and updated' with zero conflicts (nothing to replay -- pure
      fast-forward-equivalent). Post-rebase: git rev-parse HEAD ==
      git merge-base origin/main HEAD == git rev-parse origin/main ==
      9ad24417, all three identical. Per RULING-243/244/245's standing
      every-round instruction."
  - claim: ruling245-fix-1-drive-operations-module-vs-instance-shipped
    state: SHIPPED
    commit: 80b5097c
    gate: "make lint + make typecheck + make test-fast, plus direct live
      interpreter reproduction before AND after the fix"
    check: "drive/operations/download.py::resolve_download_path (line 53)
      and upload.py::resolve_file_details (line 73) now instantiate
      paths_service.PathService() before calling .resolve_project_path(...),
      matching drive/service.py:229/293's already-fixed shape exactly.
      LIVE VERIFICATION pre-fix: paths_service.resolve_project_path('x')
      raised AttributeError (confirmed, matching RULING-245 s0's own
      independent reproduction). LIVE VERIFICATION post-fix, direct
      interpreter calls: download.resolve_download_path({'name':
      'report.pdf'}, local_path='some/local/dir') now succeeds, returning
      a real resolved path string (no exception). upload.resolve_file_details
      for a genuinely nonexistent file now correctly raises
      QuackIntegrationError('File not found: ...') instead of AttributeError
      -- confirms resolve_project_path succeeded and the function reached
      its own intended file-existence check. Also guarded a latent second
      bug the fix's own type-narrowing surfaced: PathResult.path is
      str | None even when success=True per its own pydantic field type
      (core/paths/api/public/results.py:26) -- download.py:60 and
      upload.py:80 now also check '.path is None', matching
      drive/service.py:229's own precedent
      ('if not path_obj_result.success or path_obj_result.path is None').
      Both were previously invisible to mypy because the pre-fix bare
      module call resolved to an untyped/Any attribute lookup."
  - claim: ruling245-fix-2-and-3-mail-attachment-unwrap-shipped
    state: SHIPPED
    commit: 80b5097c
    gate: "make lint + make typecheck + make test-fast, plus direct live
      interpreter reproduction before AND after the fix (happy path AND
      both collision paths)"
    check: "mail/operations/email.py::handle_attachment's Bug A (line 396,
      unconditional join_path-unwrap miss) fixed: now checks .success and
      unwraps .data before using the result as a path, matching
      attachments.py's own established pattern. mail/operations/email.py's
      and attachments.py's Bug B (both inside the filename-collision retry
      loop) fixed: split_path's DataResult now unwrapped via .data after
      checking .success, matching pandoc/converter.py:265 /
      google/auth.py:246's precedent. LIVE VERIFICATION, direct interpreter
      calls, real filesystem, real DataResult objects (no mocking):
      (1) happy path -- email.handle_attachment on a brand-new filename now
      returns the real intended path (matches expected exactly) AND the
      file actually exists on disk with the correct content, where pre-fix
      it returned the DataResult repr string and wrote nothing; (2) email.py
      collision path -- a real pre-existing colliding file now correctly
      produces a de-duplicated 'report-pdf-1' path, where pre-fix it
      crashed internally (TypeError: 'DataResult' object is not
      subscriptable, swallowed by the bare except) and returned None;
      (3) attachments.py collision path -- identical de-duplication
      confirmed, same before/after contrast. Extracted _unwrap_join_path
      and _deduplicate_attachment_path helper functions in BOTH mail
      operation modules (identical shape in each) to keep handle_attachment
      under the C901 complexity threshold after the added unwrap guards --
      ruff flagged 'too complex (12 > 10)' in both files immediately after
      the inline fix, resolved by extraction matching the established
      precedent already used for the same reason in core/base.py
      (_config_path_from_env_var, _resolve_project_root_for_config) and
      google/config.py."
  - claim: ruling245-pinning-tests-rewritten-to-assert-success
    state: SHIPPED
    commit: 80b5097c
    gate: "make test-fast"
    check: "Both pinning test files committed in round17
      (test_operations_resolve_project_path_real_bug.py,
      test_handle_attachment_split_path_real_bug.py) rewritten from
      asserting the bug's buggy behavior (pytest.raises(AttributeError),
      negative assertions on garbage/None returns) to asserting the fixed,
      correct behavior. Drive file: 4 tests (grounding test unchanged --
      the module still correctly lacks resolve_project_path, the fix
      instantiates PathService rather than relying on the module gaining
      one; download happy-path succeeds; upload correctly reaches its
      file-not-found check rather than crashing earlier; a full
      happy-path-with-a-real-existing-file test added for end-to-end
      proof). Mail file: 5 tests (grounding tests unchanged; email.py
      happy-path now asserts the real path AND real file content; BOTH
      email.py's and attachments.py's collision paths now assert the
      correct de-duplicated path, file existence, correct content, AND
      that the pre-existing colliding file was left untouched -- the
      email.py collision test is NEW this SOW, added for symmetry since
      round17's own pin only covered attachments.py's collision case).
      All 9 tests pass against the shipped fix."
  - claim: existing-masking-tests-repaired
    state: SHIPPED
    commit: 80b5097c
    gate: "make test-fast, full suite, before and after"
    check: "make test-fast FAILED with exactly 10 pre-existing test
      failures immediately after the production-code fix landed (before
      touching any test file) -- confirms the fix changed real behavior,
      not just internals, and that these specific tests were masking the
      bug via mocks matching the OLD buggy shape (a raw str/list return
      instead of a DataResult/PathResult), exactly as RULING-245 s3
      predicted. Repaired 4 test files: test_operations_download.py and
      test_operations_upload.py (4 occurrences total of
      'mock_paths_service.resolve_project_path.return_value' ->
      'mock_paths_service.PathService.return_value.resolve_project_path.
      return_value', since resolve_project_path is now correctly called on
      the PathService() instance returned by the mocked module's
      PathService attribute, not the module directly) and
      test_attachments.py (mock_fs.join_path/split_path .return_value and
      .side_effect changed from raw str/list literals to real
      DataResult(ok=True, data=...) instances -- note DataResult/
      OperationResult's canonical field is 'ok', not 'success' -- '.success'
      is a deprecated computed_field property delegating to '.ok'
      (core/fs/results.py:64-69), so construction requires ok=True, a
      detail the first construction attempt got wrong and pydantic's own
      ValidationError caught immediately). test_drive.py and test_mail.py
      (aggregator files that re-import the same test classes) confirmed
      fixed automatically via the shared underlying test code -- verified
      by running their re-exported test IDs directly, not assumed. Full
      make test-fast re-run after all 4 repairs: 1564 passed / 4 skipped /
      0 failed (up from the pre-fix 1562 -- the one new symmetric email.py
      collision test), zero remaining failures anywhere in the suite."
  - claim: mypy-496-fresh-gate-confirmed
    state: SHIPPED
    commit: 80b5097c
    gate: "make lint + make typecheck + make test-fast, full depth, this
      session, not inherited from RULING-245's own (already-stale-by-design)
      figures"
    check: "make lint: All checks passed (0 errors). make typecheck:
      Found 496 errors in 104 files (checked 427 source files) -- down
      from 507 at this SOW's start (11 cleared: 3 direct RULING-245 sites
      + 2 latent PathResult.path-is-None guards this fix's own
      type-narrowing surfaced and required fixing to stay green + side
      effects). make test-fast: 1564 passed / 4 skipped / 0 failed."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 32 (n:36) — RULING-245's three fixes shipped, 507 to 496 mypy, zero regressions

**Created:** 2026-08-16 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 31 (n:35, the round17 HELD close)

## 0 — citing RULING-245

This SOW implements `RULING-245` in full: all three ruling-requested fix
sites from SOW-34 (drive operations module-vs-instance, mail operations
join_path unwrap, mail operations split_path unwrap) are now shipped,
verified live, and gate-green. This is the SOW that IMPLEMENTS the ruling,
not one that requests a new one — per Master's own clarifying note in the
spawn message, `requested_by` names the ruling that authorized this work
rather than a new escalation.

## 1 — rebase check, first act

`git merge-base origin/main HEAD` against a freshly-fetched `origin/main`
found `origin/main` had moved to `9ad24417` (Master's own `--no-ff` merge
of this chain's round17 work, landed between SOW-35's filing and this
session). `git diff af03afce origin/main --stat` returned empty — pure
content-identical, my prior branch tip WAS the content Master merged, just
missing the merge commit itself on top. `git rebase origin/main` succeeded
cleanly with zero conflicts (nothing to replay). Post-rebase: branch HEAD,
merge-base, and `origin/main` all read `9ad24417` — genuinely current, not
assumed.

## 2 — the three fixes, each verified live before AND after

Full detail already lives in `RULING-245` itself (s0's own independent
verification) and this SOW's own ledger above (each claim carries the
specific before/after evidence). Summarized:

1. **`drive/operations/download.py`/`upload.py`**: instantiate
   `PathService()` before calling `.resolve_project_path(...)`. Also fixed
   a second, latent bug the type-narrowing surfaced: `PathResult.path` is
   `str | None` even on `success=True` per its own field type — both files
   now guard `.path is None` too, matching `drive/service.py:229`'s own
   precedent shape exactly.
2. **`mail/operations/email.py`'s Bug A**: `join_path`'s `DataResult` is
   now correctly unwrapped via `.data` after checking `.success`, instead
   of being stringified directly (which produced the pydantic repr, not
   the path — an unconditional bug that broke every real attachment save).
3. **`mail/operations/email.py` + `attachments.py`'s Bug B**: `split_path`'s
   `DataResult` is now correctly unwrapped the same way inside the
   filename-collision retry loop, instead of being subscripted directly
   (which raised `TypeError`, silently swallowed, dropping the attachment).

A C901 complexity finding surfaced immediately in both mail files after
the inline fix (`handle_attachment` went from within-budget to `12 > 10`)
— resolved by extracting `_unwrap_join_path`/`_deduplicate_attachment_path`
helpers in each file, matching the established extraction precedent
already used in `core/base.py` and `google/config.py` for the identical
reason.

## 3 — one new finding surfaced, named, not chased (out of RULING-245's scope)

While fixing `upload.py`'s `resolve_file_details`, found that
`standalone.get_mime_type(resolved_path) or "application/octet-stream"`
(line 98, now 104 post-fix) returns the entire `DataResult[str | None]`
object as the function's `mime_type` return value whenever
`get_mime_type` runs — a `DataResult` object is always truthy, so the `or`
fallback never fires, and the returned "MIME type" is actually a
`DataResult` repr, not a string. Confirmed live: `standalone.get_mime_type(...)
or "application/octet-stream"` returns the `DataResult` object itself, not
the fallback string. This is the same disease family, an eleventh
instance, but it is a DIFFERENT bug at a DIFFERENT call site than any of
RULING-245's three authorized fixes — not touched here. The pre-existing
mypy finding at this line (`return-value` type mismatch) is unchanged in
count terms (present both before and after this SOW's fixes; my changes
only improved the FIRST element of the same return tuple from `Any` to
`str`, not this one). Named for a future round's own recon or a dedicated
ruling-request; not escalated as a new `RULING-REQUESTED` SOW this session
per the operator's own framing that this SOW documents an authorized
ruling's implementation, not a new ask — the next round should pick this
up in its own pattern-recognition pass.

## 4 — discipline ledger

- `git stash`: zero uses (mechanically blocked; never attempted).
- No `quack-core` directory/package/import-path changes.
- No blanket `# type: ignore` — none added this SOW.
- Existing masking tests: NOT deleted or weakened — repaired to mock the
  REAL return shape (`DataResult`/`PathResult` instances with the correct
  canonical `ok` field, not the deprecated `success` alias) rather than
  loosened to tolerate the old broken assumption.
- `sow-lint`: still not locatable in this environment this round. Filed
  `check: "none — sow-lint not locatable"` is not needed here since no
  ledger entry lacks a real check — noted for completeness per §1's
  precedent of stating this explicitly every session it recurs.
- Channel audit: all decisions and this SOW are filed in the chain, not
  chat prose. No exceptions.

## 5 — carry-forward

- **496 mypy errors remain.** Trend: FALLING every round since round 10
  (842→619→532→507→496).
- **One new named finding** (s3 above): `upload.py`'s `get_mime_type`
  truthy-`or`-fallback bug — same disease family, different call site, not
  yet a ruling-request.
- Named debt carried forward, unchanged: `repo-restructure` (RULING-111
  s1/RULING-232/RULING-234 s1), the duplicate `LLMIntegration` class in
  `quack_core.integrations.llms.service` (SOW-35 s"test-init-module..."
  claim), `examples/toolkit_usage.py`'s confirmed-needs-full-rewrite status
  (SOW-30), `test_plugins/test_protocols.py`'s uncollected-pytest-class gap
  (likely `quackverse-coverage-90`'s lane).

## 6 — resume pointer

Branch `quackverse-lint-mypy-backlog/round17-strict` @ `80b5097c`, pushed
to origin. Worktree
`/Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round17-strict`
clean. A continuing session should re-verify `git merge-base origin/main
HEAD` fresh (every round, not just once), then continue mechanical
clustering on the current 496 the same way rounds 10 through this one have
— error-code + file clustering, `src/`-first pattern-recognition pass for
the Result-unwrap disease shape (the `get_mime_type` finding in s3 is a
strong next candidate), mechanical `str | None` narrowing for the rest.

— quackverse-lint-mypy-backlog, round 17 (RULING-245 implementation), 2026-08-16
