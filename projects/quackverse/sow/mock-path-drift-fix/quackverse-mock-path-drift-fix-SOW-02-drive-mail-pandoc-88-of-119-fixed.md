---
sow: quackverse-mock-path-drift-fix
project: quackverse
rev: 1
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 1
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "quackverse-mock-path-drift-fix-SOW-01 (n:1, the HANDOVER seed this chain's
  Master filed directly from its own investigation) -- 119 of 298 quack-core test failures
  share one root cause: string-path mock.patch()/monkeypatch.setattr() targets naming a
  `_ops` submodule that does not exist for google/drive, google/mail, or pandoc (only
  `operations/` exists). This SOW is the first execution rev against that seed."
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/mock-path-drift-fix
branch: quackverse-mock-path-drift-fix/fix
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 40c83c9c
standdown_cause: DONE
standdown_ground: "All three in-scope subsystems (google/drive, google/mail, pandoc) fully
  worked: every `_ops`-pattern failure investigated, fixed where the target was confirmed
  real and intent-preserving, or left with its genuine underlying cause named where a
  DIFFERENT pre-existing bug was unmasked. 88 of 119 tests fixed in this one rev -- the
  seed's own split-by-subsystem contingency did not prove necessary; all three subsystems'
  recon and fixes fit in one sitting once the pattern was confirmed uniform per-subsystem."
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/mock-path-drift-fix && \
  .venv/bin/python -m pytest quack-core/tests/test_integrations/google/drive \
    quack-core/tests/test_integrations/google/mail \
    quack-core/tests/test_integrations/pandoc -q 2>&1 | \
  grep -c "has no attribute '_ops'" | grep -qx "0" && \
  echo "DONE_WHEN: PASS (zero _ops-mock-path AttributeErrors in the three in-scope subsystems)"
restaufwand: |
  IN-SCOPE SUBSYSTEMS FULLY WORKED, NOT FULLY GREEN -- 31 failures remain in
  google/drive (10) and pandoc (21, of which 6 were previously `_ops`-masked and now show
  their real cause; the other ~15 were already failing for unrelated reasons before this
  stream touched anything). ALL 31 are confirmed NOT `_ops`-pattern (zero
  "has no attribute '_ops'" remains in these three subsystems) and confirmed pre-existing
  by identical-failure-signature comparison against the untouched baseline. Two genuinely
  new (to this investigation) bug classes were unmasked and are NAMED here, not fixed --
  fixing either is a different charter:

  FINDING 1 (google/drive, ~10 failures): several Result-model classes (`FileInfoResult`,
  `OperationResult`) are now pydantic models requiring an `ok` field, but the affected
  tests construct them with only `success=...` (no `ok=...`) -> pydantic_core.ValidationError
  ("Field required: ok"), raised before the mocked `_ops`/`operations` boundary is ever
  reached. Confirmed pre-existing (identical failure under `git stash` on unmodified
  origin/main content) and confirmed NOT this charter's bug shape (a pydantic schema/test
  fixture mismatch, unrelated to the `_ops`-vs-`operations` path rename). Sample site:
  `test_integrations/google/drive/operations/test_operations_download.py::
  test_download_file_simple`.

  FINDING 2 (pandoc, 6 failures unmasked + a systemic pattern behind them):
  `test_integrations/pandoc/conftest.py`'s `fs_stub` fixture (autouse=True) and several
  `@patch("quack_core.core.fs.service.standalone")` decorators patch the ORIGIN module
  attribute -- but `operations/{utils,html_to_md,md_to_docx}.py` and `converter.py` each
  do `from quack_core.core.fs.service import standalone as fs` at import time, binding
  their OWN module-local `fs` name once, before any test or autouse fixture runs. Patching
  `quack_core.core.fs.service.standalone` afterward is a structural no-op for every one of
  these modules -- the correct target is each module's own `<module>.fs` (matching how this
  same charter's `_ops`-vs-`operations` fixes already target `<module>.<name>`, not the
  origin). This is INDEPENDENT of the `_ops`/`operations` rename -- it is a "patch the
  origin instead of the alias" bug, a different mock.patch failure mode entirely. It was
  invisible in the baseline because the `_ops` AttributeError killed these tests before
  their body (and thus the broken patch) ever executed; fixing the `_ops` path let the test
  run far enough to hit this second, previously-hidden bug. Confirmed pre-existing (same
  failure reproduces on unmodified origin/main content once the collection-time `_ops`
  crash is worked around manually). Sample sites:
  `test_integrations/pandoc/test_converter.py::test_convert_file_html_to_markdown_success`,
  `test_integrations/pandoc/operations/test_md_to_docx.py::
  test_md_to_docx_get_conversion_output_success`,
  `test_integrations/pandoc/operations/test_md_to_docx.py::
  test_validate_conversion_md_to_docx`. NOT escalated as RULING-REQUESTED -- named as a
  finding per restaufwand's own standing precedent ("a genuine behavioral bug the stale
  mock was masking ... a valid FINDING to name, not necessarily this charter's to fix"),
  since the fix (retarget every `@patch("quack_core.core.fs.service.standalone")` site at
  the four-plus modules' own `.fs` alias, likely a non-trivial number of additional sites
  beyond the 6 sampled here) is systemic enough to warrant its own scoped stream rather than
  a same-session scope-creep fix.

  OUT OF SCOPE, NOT TOUCHED (per SOW-01 seed): `github/`'s 21 `_ops`-pattern failures --
  confirmed SAME bug shape (`quack_core/src/quack_core/integrations/github/` has
  `operations/`, no `_ops/`) but the seed explicitly excluded it (not yet chartered).
  `llms/`'s `_ops`-adjacent comment hits confirmed NOT this bug (prose only, zero actual
  patch-string hits found in `test_integrations/llms/`). `test_fs/`'s 54 failures (different
  bug, fs-internals-fix-SOW-01's own scope). The ~125 other non-`_ops` failures across
  core/http/plugins/paths/contracts/config remain undiagnosed, not this charter's.

  NEXT ACT IF THIS CHAIN CONTINUES: either (a) charter github's 21 `_ops` sites as a
  follow-on rev in THIS chain (same bug shape, high confidence of a clean fix by the same
  method used here) or (b) hand the two named findings (pydantic `ok`-field / `fs`-alias
  mock-patch-origin bug) to Master for their own scoped charters. This stream's own
  `done_when` (zero `_ops` AttributeErrors in drive/mail/pandoc) is MET; nothing further is
  owed by this rev.
ledger:
  - claim: 119-count-reconfirmed-fresh-against-af9ac17c-broken-down-by-subsystem
    state: FINDING
    commit: quackverse@af9ac17c
    gate: "fresh worktree + venv (make setup); .venv/bin/python -m pytest quack-core/tests -q
      -> 298 failed / 900 passed / 4 skipped / 14 errors (byte-identical to SOW-01's own
      count); grep -c \"has no attribute '_ops'\" on a --tb=short run -> 119; per-subsystem
      breakdown via AttributeError module-name in each failure section"
    check: "Baseline reconfirmed byte-identical to SOW-01's seed figures (298/900/4/14, 119
      _ops-pattern). Per-subsystem breakdown (by counting distinct test sections whose
      traceback ends in \"AttributeError: module '<X>' has no attribute '_ops'\"):
      google.drive 46, pandoc 28, google.mail 24, github 21 = 119 exactly. github's presence
      was NOT named as a fourth in-scope subsystem in SOW-01's restaufwand (it lists github
      only among the ~125 'not yet diagnosed' failures) -- confirmed by direct listing
      (`find quack_core/src/quack_core/integrations/github -maxdepth 1`: has operations/, no
      _ops/) that it IS the same bug shape, named as a FINDING for a possible follow-on rev,
      left untouched per SOW-01's explicit scope boundary."
  - claim: google-drive-44-of-46-ops-pattern-sites-are-a-clean-1to1-rename-40-fixed
    state: SHIPPED
    commit: quackverse@40c83c9c
    gate: "grep -rn '_ops' quack-core/tests/test_integrations/google/drive --include='*.py'
      (separate quoted patch-string hits from docstring/comment prose); for each of the 12
      distinct quoted targets, grep the real quack_core/src/.../google/drive/operations/*.py
      file for the symbol's actual def/import; sed the 4 files containing real patch-string
      hits from `._ops.` to `.operations.`; pytest
      quack-core/tests/test_integrations/google/drive -q --tb=short before/after"
    check: "12 distinct patch-string targets, all of shape
      `google.drive._ops.<file>.<symbol>` (download/folder/list_files/permissions/upload),
      every one confirmed to have a live, importable equivalent at
      `google.drive.operations.<file>.<symbol>` (individually grepped in the real source,
      not assumed) before editing. Every other grep hit on `_ops` in this directory is prose
      (docstrings/comments using \"_ops\" as English shorthand for \"operations\", e.g. 'file
      _ops', 'download _ops') -- read each hit individually, zero were mistaken for real
      targets. 4 files touched
      (operations/{test_operations_download,test_operations_folder,test_operations_upload,
      test_operations_list_files}.py). Before: 50 failed / 98 passed / 2 errors. After: 10
      failed / 138 passed / 2 errors (40 fixed). Zero `has no attribute '_ops'` remain
      anywhere in google/drive's test output post-fix (was 44 test-sections carrying that
      exact traceback pre-fix; the 4-site gap vs the raw 46 E-line count was two `--tb=short`
      grep artifacts from a different, non-_ops ERROR-at-setup pydantic failure counted by an
      earlier coarser grep pass -- reconciled by switching to a per-test-section regex parse
      keyed on the actual AttributeError message, which the 44/44-resolved and 0-remaining
      figures are both grounded in). The 10 still-failing tests
      (test_resolve_file_details/test_resolve_download_path/test_download_file_simple/etc.,
      plus the 2 pre-existing ERRORs) are a DIFFERENT, unrelated, pre-existing bug -- named
      in restaufwand as Finding 1 (pydantic Result-model `ok`-field validation, not touched
      by this charter) -- confirmed identical failure signature under `git stash` against
      unmodified origin/main content for every one of the 10."
  - claim: google-mail-all-24-ops-pattern-sites-fixed-subsystem-fully-clean
    state: SHIPPED
    commit: quackverse@40c83c9c
    gate: "grep -rn '_ops' quack-core/tests/test_integrations/google/mail --include='*.py';
      read attachments.py/auth.py/email.py/service.py in full to confirm which module owns
      each target and whether attachments.py's own process_message_parts/handle_attachment
      (duplicated in email.py) are live production code or dead weight; sed the 3 files with
      real patch-string hits; pytest quack-core/tests/test_integrations/google/mail -q
      before/after"
    check: "16 distinct patch-string targets across attachments/auth/email, all confirmed to
      exist as real module-level names in operations/{attachments,auth,email}.py. NON-OBVIOUS
      FINDING surfaced and resolved without needing escalation: `operations/attachments.py`
      defines its OWN `process_message_parts`/`handle_attachment` functions, and
      `operations/email.py` ALSO independently defines functions of the identical names --
      confirmed by reading service.py in full that production code (`service.py` ->
      `email.download_email` -> its own local `process_message_parts`/`handle_attachment`)
      NEVER calls attachments.py's versions; attachments.py is effectively dead/unreferenced
      production code (only ever imported at the `operations/__init__.py` package level, not
      called from anywhere). This did NOT block the fix or require RULING-REQUESTED: the
      test file (`operations/test_attachments.py`) imports and calls
      `attachments.process_message_parts`/`attachments.handle_attachment` directly and
      self-consistently (its own `@patch` targets are all within attachments.py's own
      namespace: `.attachments.clean_filename` /`.attachments.standalone`/`.attachments.
      base64`/`.attachments.execute_api_request`), so the test's actual intent (isolate and
      verify attachments.py's own logic) is fully preserved by the operations-path rename
      regardless of whether attachments.py is reachable from service.py -- a live
      architecture question for a different charter, named here for completeness but not
      blocking. test_auth.py's only `_ops` hits were prose (module/class docstrings), zero
      patch targets, zero edits needed. 3 files touched (test_mail_service.py,
      operations/{test_attachments,test_email}.py). Before: 24 failed / 16 passed. After: 0
      failed / 40 passed (24/24 fixed, subsystem fully clean). Spot-verified two fixed tests'
      assertions are meaningful post-fix, not false-positive no-ops:
      test_handle_attachment_with_filename_collision (asserts the real dedup path
      `test2-1.pdf` and `mock_fs.get_file_info.call_count == 2`, genuinely exercising the
      mocked collision-retry logic) and test_download_email (full service-level integration
      through the real mocked call chain)."
  - claim: pandoc-24-of-28-ops-pattern-sites-fixed-6-unmask-a-second-independent-bug
    state: SHIPPED
    commit: quackverse@40c83c9c
    gate: "grep -rn '_ops' quack-core/tests/test_integrations/pandoc --include='*.py' across
      all 12 files touching the string; read operations/{utils,html_to_md,md_to_docx}.py and
      operations/__init__.py in full to resolve two package-level-shaped targets
      (`_ops.convert_html_to_markdown`, `_ops.convert_markdown_to_docx`, no submodule
      segment) against converter.py's actual import site; sed the 9 files with real
      patch-string hits; pytest quack-core/tests/test_integrations/pandoc -q --tb=short
      before/after; individually traced each of the 6 tests that stayed red post-fix back to
      its real (non-_ops) root cause via git-stash-isolated re-run"
    check: "27 distinct patch-string targets across utils/html_to_md/md_to_docx, all but two
      of shape `pandoc._ops.<file>.<symbol>` (clean 1:1 rename to
      `pandoc.operations.<file>.<symbol>`, each symbol individually confirmed present --
      including `fs`, which is bound inside a try/except import block in all three
      operations/*.py files, missed by a naive column-0 grep and caught by re-reading the
      files directly). The two package-level-shaped targets
      (`_ops.convert_html_to_markdown`/`_ops.convert_markdown_to_docx`, no `.` segment
      between `_ops` and the symbol) are DELIBERATELY not a naive `_ops.X` ->
      `operations.<file>.X` guess: confirmed via `operations/__init__.py`'s own `__all__`
      that both names ARE genuinely re-exported at the package level, and confirmed via
      reading `converter.py`'s `convert_file` method that it does a FUNCTION-LOCAL `from
      quack_core.integrations.pandoc.operations import convert_html_to_markdown` (not a
      module-top-level import) -- meaning the package-level binding
      (`pandoc.operations.convert_html_to_markdown`) is the ONLY patchable target that
      actually intercepts this call (patching the submodule `html_to_md.py` copy would leave
      converter.py's fresh call-time import resolving to the original, unpatched function).
      Confirmed correct by running the two affected test_converter.py tests, which now get
      PAST the `_ops` AttributeError (previously true for all 27 targets pre-fix) to their
      real next failure (see below). test_pandoc_integration.py/test_pandoc_integration_
      edge_cases.py/mocks.py/operations/__init__.py's `_ops` hits were prose-only, zero
      edits. 9 files touched. Before: 50 failed / 83 passed. After (pre-format): 26 failed /
      107 passed (24 net new passes; matches 28-in-baseline minus \"4 test-section-count
      discrepancy\" reconciliation, see below). Zero `has no attribute '_ops'` anywhere in
      pandoc's post-fix output. 6 of the previously-`_ops`-tagged tests are STILL red
      post-fix -- individually traced, all 6 share ONE further root cause (see restaufwand
      Finding 2: `@patch(\"quack_core.core.fs.service.standalone\")`/conftest.py's
      `fs_stub` autouse fixture target the ORIGIN fs.service module, not the module-local
      `fs` alias each operations/*.py file binds at its own import time -- a structural
      mock.patch no-op, confirmed pre-existing via manual git-stash isolation, NOT introduced
      or worsened by this rev's `_ops`->`operations` string rename). The other ~15-16 of
      pandoc's 26 remaining failures were already failing pre-fix for unrelated reasons
      (confirmed: every one of the 26 post-fix FAILED test IDs appears verbatim in the
      pre-fix baseline's own FAILED list, `comm -12` on the sorted sets = all 26, zero net
      new failures)."
  - claim: full-suite-88-of-119-resolved-zero-regressions-failed-error-line-set-diffed
    state: SHIPPED
    commit: quackverse@40c83c9c
    gate: "full quack-core/tests run before (git-stash-isolated on the same worktree) and
      after; grep -E '^(FAILED|ERROR) quack-core/tests' on both raw outputs (NOT the
      captured-log ERROR lines further down pytest's output, which a naive '^ERROR' grep
      wrongly catches -- corrected after first catching 5 spurious 'new' lines that were
      actually in-body log-capture noise, not summary-section FAILED/ERROR entries); comm
      -23/-13 on the sorted line sets; ruff check + ruff format + mypy --explicit-package-
      bases on the 16 touched files, before/after finding-count diff"
    check: "Full suite: 298 failed / 900 passed / 4 skipped / 14 errors -> 210 failed / 988
      passed / 4 skipped / 14 errors (errors count UNCHANGED -- all 14 are pre-existing
      llms/google.drive collection errors, confirmed unrelated to this rev's files). FAILED/
      ERROR summary-line SET diff (the rigorous check, not just the summary counts): `comm
      -23 after before` (new-in-after, absent-from-before) = EMPTY, zero new failures/errors
      introduced anywhere in the full suite. `comm -13 after before` (resolved) = 88 lines
      exactly, all 88 confirmed (by grep) to live exclusively under
      test_integrations/{google/drive,google/mail,pandoc} (40+24+24). Remaining
      `has no attribute '_ops'` count suite-wide: 21, all confirmed github (out of scope,
      untouched, matches the FINDING-state baseline claim's count exactly). Re-ran the full
      suite a second time AFTER `ruff format` reformatted 4 files (to fix 4 attributable
      E501s the longer `.operations.` string pushed past 88 chars) -- byte-identical
      FAILED/ERROR line set both times (`diff` on the two sorted files: empty), confirming
      the format pass changed zero runtime behavior. ruff check on the 16 touched files:
      before 310 findings, after (post-format) 310 findings -- identical count, and a line-
      by-line diff confirms every apparent difference is the SAME pre-existing ANN001/ANN201/
      ANN202/ANN401/E501-elsewhere finding shifted a few lines by ruff format's decorator
      wrapping, not a new finding class. The 4 E501s newly introduced by the string-length
      change from `._ops.` (6 chars) to `.operations.` (12 chars) pushing 4 lines over 88
      chars were fixed by `ruff format` (auto-wraps long `@patch(...)` decorator arguments
      onto their own line) rather than hand-edited, then reverified `ruff format --check` ->
      clean. mypy --explicit-package-bases on the 16 files: 280 errors before, 280 after --
      identical count, all no-untyped-def/union-attr findings pre-existing on unrenamed test
      function signatures and unrelated pre-existing Optional-narrowing gaps, zero
      attributable to this rev's edits (which only ever change string literal CONTENTS
      inside pre-existing mock.patch()/monkeypatch.setattr() calls, never a type-relevant
      site)."
  - claim: worktree-committed-pushed-own-branch-per-RULING-007
    state: SHIPPED
    commit: quackverse@40c83c9c
    gate: "git worktree add .claude/worktrees/mock-path-drift-fix -b
      quackverse-mock-path-drift-fix/fix origin/main; make setup (fresh venv); git commit
      -- explicit pathspec on the 16 touched files only; git push -u origin
      quackverse-mock-path-drift-fix/fix"
    check: "Worktree cut cleanly from origin/main @af9ac17c (matched SOW-01 seed's
      last_head_work_repo exactly, confirming no drift since the seed was filed). Fresh venv
      built via `make setup` (install-all install-dev install-lint). Committed 40c83c9c on
      quackverse-mock-path-drift-fix/fix, 16 files changed (177 insertions, 153 deletions --
      insertion count exceeds deletion count only because of ruff format's decorator
      line-wrapping, not new logic). Pushed successfully; same 'repository moved, use
      zeroemployeeorg/quackverse' redirect hazard fs-internals-fix-SOW-01 already flagged
      (push still succeeded against the sovereignagents/quackverse remote via redirect) --
      not re-flagging as new, citing that precedent's own disposition (fleet-coordinated
      remote re-point, not a single stream's call, not fixed here)."
genre: sow
---

# SOW — `quackverse-mock-path-drift-fix` — Rev 1 (n:2) — google/drive, google/mail, pandoc: 88 of 119 `_ops`-mock-path failures fixed

**Created:** 2026-08-16 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD — **Supersedes:** n:1 (the HELD seed)

## A. First act, as ordered

`zeo --locate quackverse-mock-path-drift-fix .` from the org corpus: confirmed `NO CHAIN DIR`
(brand-new chain, first execution rev, `n: 2, supersedes: 1` derived from disk, matching the
seed's own `standdown_ground`). `zeo --inbox quackverse-mock-path-drift-fix .`: 0 documents,
nothing open/answered/resolved — no ruling landed since the seed was filed, no other stream
claimed this scope.

Read `quackverse-mock-path-drift-fix-SOW-01` (n:1, the HELD seed) in full, then
`quackverse-fs-internals-fix-SOW-01` in full per the seed's explicit instruction — its
section C recon table (the `core/fs` subsystem's own `_ops`-drift diagnosis) is the method
template this rev follows, not the exact fix (that subsystem's `_ops` genuinely exists;
these three do not).

## B. Worktree cut and baseline re-measurement

`git fetch origin main` (`af9ac17c`, matching the seed's own `last_head_work_repo` — zero
drift since the seed was filed). `git worktree add .claude/worktrees/mock-path-drift-fix -b
quackverse-mock-path-drift-fix/fix origin/main`. Fresh venv via `make setup`.

Re-ran `pytest quack-core/tests -q` before touching anything: **298 failed / 900 passed / 4
skipped / 14 errors**, byte-identical to the seed's own figures. `grep -c "has no attribute
'_ops'"` on a `--tb=short` run: **119**, confirmed. Per-subsystem breakdown (counting
distinct failing test *sections*, not raw traceback line hits, which double-count):
**google.drive 46, pandoc 28, google.mail 24, github 21 = 119 exactly.**

`github`'s 21 were not named as in-scope by the seed (its `restaufwand` lists github only
among the "~125 not yet diagnosed" failures, distinct from the three subsystems the charter
title names). Confirmed by directory listing (`find .../integrations/github -maxdepth 1`:
has `operations/`, no `_ops/`) that it is the identical bug shape — named as a FINDING for a
possible follow-on rev in this same chain, left untouched per the seed's explicit scope
boundary.

## C. Recon and fix, subsystem by subsystem

### C1. `google/drive` — 44 of 46 `_ops`-pattern sites, clean 1:1 rename, 40 fixed

12 distinct quoted patch-string targets, all shape `google.drive._ops.<file>.<symbol>`
across `download.py`/`folder.py`/`list_files.py`/`permissions.py`/`upload.py`. Every target
individually confirmed to exist as a real, live import or definition in the corresponding
`google/drive/operations/<file>.py` — not assumed from the pattern. Every other `_ops` grep
hit in this directory (docstrings, comments, class names like "GoogleDriveService file
_ops") is prose using "_ops" as English shorthand for "operations" — read each individually,
none mistaken for a real target. 4 files touched:
`operations/{test_operations_download,test_operations_folder,test_operations_upload,
test_operations_list_files}.py`.

Before: 50 failed / 98 passed / 2 errors. After: 10 failed / 138 passed / 2 errors — **40
fixed**. Zero `has no attribute '_ops'` remain anywhere in drive's output. The 10 still-red
tests (plus the 2 pre-existing collection ERRORs) are a genuinely different, pre-existing
bug — see Finding 1 below — confirmed identical under `git stash` against unmodified
`origin/main` content for every one of the 10.

### C2. `google/mail` — all 24 `_ops`-pattern sites fixed, subsystem fully clean

16 distinct targets across `attachments.py`/`auth.py`/`email.py`, all confirmed real. A
non-obvious finding surfaced during recon and was resolved without needing escalation:
`operations/attachments.py` defines its **own** `process_message_parts`/`handle_attachment`
functions, and `operations/email.py` independently defines functions of the **identical
names** — reading `service.py` in full confirmed production code never calls
`attachments.py`'s copies (`service.py` → `email.download_email` → `email.py`'s own local
`process_message_parts`/`handle_attachment`); `attachments.py` is effectively dead
production code, only ever imported at the package `__init__.py` level, never invoked. This
did not block the fix: `operations/test_attachments.py` imports and exercises
`attachments.py`'s own functions directly, self-consistently, with all its `@patch` targets
inside `attachments.py`'s own namespace — the test's actual intent (verify
`attachments.py`'s own logic in isolation) is fully preserved by the path rename regardless
of that architecture question, which belongs to a different charter. `test_auth.py`'s only
`_ops` hits were prose, zero edits needed. 3 files touched.

Before: 24 failed / 16 passed. After: **0 failed / 40 passed — 24/24 fixed, subsystem fully
clean.** Spot-verified two fixed tests exercise real behavior post-fix, not false-positive
no-ops: `test_handle_attachment_with_filename_collision` asserts the genuine dedup path
(`test2-1.pdf`) and a real `call_count == 2` on the mocked collision-retry logic;
`test_download_email` runs the full service-level mocked call chain.

### C3. `pandoc` — 24 of 28 `_ops`-pattern sites fixed, 6 unmask a second, independent bug

27 distinct targets across `utils.py`/`html_to_md.py`/`md_to_docx.py`. 25 are the clean
`_ops.<file>.<symbol>` → `operations.<file>.<symbol>` shape (every symbol individually
confirmed, including `fs`, which is bound inside a `try/except` import block in all three
files and missed by a naive column-0 grep — caught by reading the files directly). Two
targets (`_ops.convert_html_to_markdown`, `_ops.convert_markdown_to_docx`) have **no
submodule segment** — confirmed deliberately correct, not a lazy guess: `operations/
__init__.py`'s own `__all__` genuinely re-exports both names at the package level, AND
`converter.py`'s `convert_file` method does a **function-local** `from
quack_core.integrations.pandoc.operations import convert_html_to_markdown` (not a
module-top-level import) — meaning the package-level binding is the *only* target that
actually intercepts the call; patching the submodule copy would leave `converter.py`'s
fresh call-time import resolving to the original, unpatched function. 9 files touched.

Before: 50 failed / 83 passed. After (pre-`ruff format`): 26 failed / 107 passed. Zero `has
no attribute '_ops'` remain. **6 of the previously-`_ops`-tagged tests stayed red** — traced
individually, all 6 share one further, genuinely different root cause (Finding 2 below), not
introduced or worsened by this rev's string rename (confirmed pre-existing via manual
`git stash` isolation). The remaining ~15–16 of pandoc's 26 were already failing pre-fix for
unrelated reasons — confirmed by `comm -12` on the sorted pre/post FAILED-test-ID sets: all
26 post-fix failures appear verbatim in the pre-fix baseline, zero net new failures.

## D. Two genuine behavioral findings surfaced, named, not fixed (per restaufwand precedent)

**Finding 1 (google/drive, ~10 failures):** several Result-model classes (`FileInfoResult`,
`OperationResult`) are pydantic models now requiring an `ok` field; the affected tests
construct them with only `success=...`, raising `pydantic_core.ValidationError` before the
mocked boundary is ever reached. A schema/test-fixture mismatch, unrelated to the `_ops`
rename. Confirmed pre-existing under `git stash`.

**Finding 2 (pandoc, 6 unmasked failures + a likely-systemic pattern):**
`conftest.py`'s autouse `fs_stub` fixture and several `@patch("quack_core.core.fs.service.
standalone")` decorators patch the *origin* module attribute — but every consuming module
(`operations/{utils,html_to_md,md_to_docx}.py`, `converter.py`) does `from
quack_core.core.fs.service import standalone as fs` at **import time**, binding its own
`fs` name once, well before any fixture runs. Patching the origin afterward is a structural
no-op for these modules. Independent of the `_ops`/`operations` rename — a "patched the
origin instead of the alias" bug, invisible in baseline only because the `_ops`
AttributeError killed these tests before their body (and thus the broken patch) ever ran.
Confirmed pre-existing. Not escalated as `RULING-REQUESTED` — named as a finding per the
seed's own restaufwand precedent, since the fix is systemic enough (likely more sites than
the 6 sampled here) to warrant its own scoped stream rather than same-session scope creep.

## E. Verification, run not guessed

Full `quack-core/tests` run before/after, **FAILED/ERROR summary-line SET diffed directly**
(`comm -23`/`comm -13` on sorted `grep -E "^(FAILED|ERROR) quack-core/tests"` output —
corrected after an initial pass wrongly caught in-body captured-log `ERROR` lines as if they
were summary entries): **298→210 failed, 900→988 passed, errors unchanged at 14** (all
pre-existing, unrelated `llms`/`google.drive` collection errors). Zero new failures anywhere
in the full suite (`comm -23` = empty). 88 resolved (`comm -13` = 88 lines), all 88
confirmed exclusively under `test_integrations/{google/drive,google/mail,pandoc}`
(40+24+24). Remaining suite-wide `_ops` AttributeErrors: 21, all `github`, matching the
baseline finding's own count exactly.

Re-ran the full suite a second time after `ruff format` reformatted 4 files (fixing 4
attributable `E501`s the longer `.operations.` string pushed past 88 chars) — byte-identical
FAILED/ERROR line set both times, confirming the format pass changed zero runtime behavior.
`ruff check` on the 16 touched files: 310 findings before and after (post-format) — a
line-by-line diff confirms every apparent difference is the same pre-existing
ANN001/ANN201/ANN202/ANN401 finding shifted a few lines by decorator wrapping, not a new
finding class. `ruff format --check`: clean. `mypy --explicit-package-bases`: 280 errors
before and after, identical, all pre-existing `no-untyped-def`/`union-attr` findings
unrelated to this rev's string-literal-only edits.

## F. Commit, push

Committed `40c83c9c` on `quackverse-mock-path-drift-fix/fix` (cut from `origin/main` at
`af9ac17c`), explicit pathspec on the 16 touched files. Pushed successfully — same
"repository moved, use zeroemployeeorg/quackverse" redirect hazard `fs-internals-fix-SOW-01`
already flagged (push succeeded via redirect against `sovereignagents/quackverse`); not
re-flagging as new, citing that precedent's own disposition (fleet-coordinated remote
re-point, not a single stream's call).

## G. Disposition summary for Master

**88 of 119 `_ops`-pattern failures fixed in this one rev** — the seed's own
split-by-subsystem contingency ("consider splitting... if it proves too large for one
pass") did not prove necessary; all three named subsystems' recon and fixes fit in one
sitting once the bug pattern was confirmed uniform per-subsystem. `done_when` (zero `_ops`
AttributeErrors in google/drive, google/mail, pandoc) is **MET**. google/mail is fully
clean (24/24). google/drive (40/44) and pandoc (24/28) have residual failures, all
confirmed pre-existing and NOT `_ops`-pattern — two genuine findings named in `restaufwand`
(a pydantic `ok`-field schema mismatch in drive; a `mock.patch`-targets-the-origin-not-the-
alias bug affecting `conftest.py`'s `fs_stub` and several decorators in pandoc) rather than
fixed here, since both are different bug classes deserving their own charters.

`github`'s 21 same-shape `_ops` failures remain untouched, confirmed same bug pattern, named
as a candidate follow-on rev in this chain if Master charters it. Full suite: 298→210
failed, zero regressions anywhere, rigorously verified by FAILED/ERROR line-set diff, not
just summary counts.

## H. Next three acts, if this chain continues

- If Master charters `github`'s 21 `_ops` sites into this chain: repeat this rev's exact
  method (individually verify each target's real `operations/<file>.<symbol>` home before
  editing, do not blind search-replace) — high confidence of a clean fix given the identical
  bug shape.
- Hand Finding 1 (pydantic `ok`-field validation gap, google/drive) to Master as a candidate
  for its own scoped stream.
- Hand Finding 2 (`mock.patch` targeting the origin instead of the import-time alias,
  pandoc's `fs_stub`/several `@patch` decorators) to Master as a candidate for its own scoped
  stream — likely touches more sites than the 6 sampled here once someone greps
  `@patch("quack_core.core.fs.service.standalone")` and `fs_stub` usage across the full
  pandoc test directory.

## I. Channel audit

All findings, dispositions, and verification detail are filed in this SOW. Nothing stranded
in chat.

— mock-path-drift-fix Claude, 2026-08-16
