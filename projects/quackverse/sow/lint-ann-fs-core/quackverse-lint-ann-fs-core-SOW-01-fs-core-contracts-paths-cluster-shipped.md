---
sow: quackverse-lint-ann-fs-core
project: quackverse
rev: 1
n: 1
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: none
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "Operator directive to drive make lint from 875 errors and make test from 135
  failures to ZERO on main; one of six parallel new streams this wave, each on a disjoint
  file scope, extending the ANN001/ANN201/ANN202/ANN401 pattern the sibling
  quackverse-lint-mypy-backlog chain (8 rounds deep) already proved into directories that
  chain had not yet reached: quack-core/tests/test_fs/, quack-core/src/quack_core/core/
  (non-fs subdirs), quack-core/src/quack_core/core/fs/service/ (ANN401 only),
  quack-core/src/quack_core/contracts/, quack-core/tests/test_contracts/,
  quack-core/src/quack_core/core/paths/_internal/, and ANN-family-only fixes in
  quack-core/tests/test_paths/ (coordinated against the sibling
  quackverse-test-fix-paths-plugins stream, which owns real test-failure diagnosis in the
  same directory this same wave)."
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-ann-fs-core
branch: quackverse-lint-ann-fs-core/main
last_host: rodbot
last_head_sow_repo: 691489f
last_head_work_repo: bf579689
issue_first: true
standdown_cause: RELIEVED
standdown_ground: "Charter's full scope shipped and verified in one session; no unfinished
  cluster remains. Not a resumption point -- a clean charter closeout."
next_three_acts:
  - "Master: confirm contracts/ and test_contracts/ are genuinely at 0 ANN001/201/202/401
     already (verified fresh this session, matches sibling SOW-21's closeout claim) before
     merging -- no work was needed or done there, so there is nothing to review in those
     two dirs specifically."
  - "Master: sequence this branch's merge alongside quackverse-test-fix-paths-plugins for
     test_paths/test_utils.py specifically -- both streams touch the same file (this one:
     5 ANN401 sites only, no logic; that one: real test-failure fixes). Confirm no textual
     collision before a straight merge; if one exists, rebase mine on theirs (my diff is
     narrow: 3 import/signature lines + import addition)."
  - "If the operator's zero-lint/zero-test-failure goal wants a next slice, re-run
     ruff check quack-core/src quack-core/tests --select ANN001,ANN201,ANN202,ANN401
     --output-format=concise fresh (things move fast, 8+ parallel worktrees active this
     wave) and see what's left outside every chartered stream's declared scope."
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-ann-fs-core && \
  .venv/bin/python -m ruff check \
    quack-core/tests/test_fs \
    quack-core/src/quack_core/core/paths/_internal \
    quack-core/src/quack_core/core/fs/service \
    quack-core/src/quack_core/contracts \
    quack-core/tests/test_contracts \
    quack-core/tests/test_paths \
    quack-core/src/quack_core/core/serialization.py \
    quack-core/src/quack_core/core/mime.py \
    quack-core/src/quack_core/core/registry.py \
    quack-core/src/quack_core/core/jobs.py \
    --select ANN001,ANN201,ANN202,ANN401 2>&1 | grep -qx "All checks passed!" && \
  cd quack-core && PYTHONPATH="$(pwd)/../quack-core/src:$(pwd)/../quack-core/tests" \
    ../.venv/bin/python -m pytest tests -q 2>&1 | tail -1 | grep -q "135 failed, 1063 passed, 4 skipped" && \
  echo "DONE_WHEN: PASS (full charter scope clear of ANN001/201/202/401; test suite
    byte-identical to fresh pre-work baseline)"
  # Run this session, 2026-08-16: PASS.
restaufwand: |
  WHAT SHIPPED (5 commits, all on quackverse-lint-ann-fs-core/main, pushed to origin):

  1. commit 7eee8860 -- quack-core/src/quack_core/core/fs/service/standalone.py: all 51
     ANN401 hits. This file is a pure pass-through wrapper module (every function body is
     exactly `return get_service().<method>(*args)`), so the correct fix was NOT to invent
     a type but to read the REAL FileSystemService method signatures across all 7 mixin
     files it delegates to (file_operations.py, directory_operations.py, path_operations.py,
     path_validation.py, structured_data.py, utility_operations.py, file_info_operations.py)
     -- every single one already declares its path-like params as `FsPathLike`
     (quack_core.core.fs.protocols.FsPathLike, a TypeAlias explicitly documented in that
     file as "the standard public input type for the entire service layer": `str | Path |
     PathLike[str] | HasPath | HasData | HasValue | HasUnwrap | BaseResult`). Every bare
     `Any` in standalone.py mapped 1:1 to the real method's `FsPathLike` parameter, verified
     function-by-function before editing, not assumed. `dict[str, Any]` data params
     (write_yaml/write_json) were left as-is -- already a real typed dict, not a bare Any,
     correctly out of ANN401's scope. `ruff format` needed a follow-up run (gate-safe, only
     reflows 5 lines that crossed 88 chars because `FsPathLike` is longer than `Any` --
     format-check never mutates the gate itself, this was a local `ruff format` pass same as
     the `format` Makefile target does).

  2. commit 8c6c1987 -- quack-core/tests/test_fs/ cluster: all 55 ANN001/ANN201/ANN202
     hits across test_api_surface.py (14), test_architecture.py (4), test_path_utils.py
     (20), test_suite.py (17). Delegated to a background subagent under an explicit
     method brief (read every site's body before annotating, no grep-and-stamp,
     mock/patch params to MagicMock, fixture params to what the fixture returns, test
     methods with no return -> None only after confirming no return statement). I
     independently re-verified the agent's diff before committing: fresh ruff scan (0
     ANN hits), format-check clean, mypy before/after diff (agent found it byte-identical
     after stripping untyped-def noise, I spot-checked the diff shape and one full file
     diff for logic-only-untouched sanity), and re-ran the test_fs pytest suite myself
     (139 passed, 1 skipped, matching the agent's own report) before staging.

  3. commit c9358675 -- quack-core/src/quack_core/core/paths/_internal/utils.py: all 8
     ANN401 hits. Same FsPathLike reasoning as (1): this module's `_normalize_path_param`
     helper duck-types across `.path`/`.data`/`__fspath__` attributes -- structurally
     identical to what FsPathLike's union already names (HasPath/HasData/PathLike
     protocols). Confirmed FsPathLike is importable here with no new circular-import risk
     (quack_core.core.fs.protocols has zero dependency on core.paths; this module already
     imports quack_core.core.fs.service, a sibling at the same layer). A pre-existing
     C901 complexity finding on _find_project_root (12 > 10) surfaced in the full-lint
     pass -- confirmed via a git-show byte copy that it predates this edit unchanged
     (function body complexity is unaffected by signature-only annotation changes);
     C901 is explicitly out of this stream's charter (owned by quackverse-lint-e501-c901-n803
     per the live worktree list), left untouched, noted here only.

  4. commit 4dfd03e0 -- quack-core/src/quack_core/core/serialization.py: all 4 ANN401
     hits, and this is the one RISK CATEGORY 1 case (genuine Any) the charter warned to
     watch for and NOT mechanically avoid. `normalize_for_json`'s `data: Any` param and
     `-> Any` return ARE genuinely dynamic -- the function's whole documented purpose is
     to accept an arbitrary Python object (primitives, dataclasses, Pydantic models,
     Enums, sets, nested lists/dicts, arbitrary unknown types) and recursively normalize
     it to a JSON-safe value; no narrower static type captures "recursive JSON value"
     without introducing a new recursive JSONValue type alias, which is out of scope for
     an annotation-only pass. Kept `Any` on both, added narrow `# noqa: ANN401 -- <reason>`
     on each per the charter's explicit instruction (not a silent unannotated-vs-typed
     blur -- the reasoning is inline). `is_json_safe`'s `data: Any` (4th site) is the same
     pattern, delegates straight to normalize_for_json. The ONE param that was NOT
     genuinely dynamic: `logger: Any | None` is only ever called as `logger.debug(...)` /
     `logger.warning(...)` -- narrowed to `logger: logging.Logger | None` (stdlib
     `logging.Logger`, matching `quack_core.core.logging.get_logger`'s real return type;
     added `import logging` at module top -- this module deliberately has zero quack_core
     internal imports besides an optional pydantic try/except, so stdlib logging keeps
     that discipline rather than importing the local core.logging package). Pre-existing
     E501 (docstring line, 3 body lines) and C901 (normalize_for_json itself, 20 > 10)
     confirmed identical before/after via git-show byte copy, both out of this stream's
     charter, untouched. One pre-existing mypy gap noticed (asdict() called on a value
     mypy narrows to DataclassInstance | type[DataclassInstance], line 76) -- confirmed
     via the same before/after diff to predate this edit byte-for-byte, so per the
     charter (annotations only, do not fix unrelated pre-existing gaps) it was left
     alone and is recorded here as an observation only, not fixed. Also recorded as an
     observation, not fixed: a stray one-off `python -m doctest <path>` invocation from
     the repo root initially appeared to show a circular import after adding `import
     logging` -- this was purely an artifact of that invocation's naive sys.path
     insertion shadowing stdlib `logging` with the local `quack_core.core.logging`
     package; re-run via the correct package-relative import (`import
     quack_core.core.serialization`) it loads and runs cleanly with zero import errors,
     confirmed identical to the pre-edit module's own doctest behavior (one pre-existing,
     unrelated docstring-comment cosmetic doctest mismatch, present before my edit too).
     The module is not wired into the real pytest suite via --doctest-modules, so this
     never touches the actual gate either way -- flagged here purely for the record.

  5. commit bf579689 -- quack-core/tests/test_paths/test_utils.py: all 5 ANN401 hits,
     landed LAST as the charter's coordination-risk directory required (checked
     `git worktree list` before touching it -- the sibling `test-fix-paths-plugins`
     worktree was still live and unmerged, origin/main still at df4f9278, so no merge
     race). ANN-family fixes ONLY, verified via a full pre/post diff review that zero
     test logic or assertions moved -- only import lines, one constructor signature, and
     4 mock-function parameter annotations changed. `MockDataResult.__init__`'s
     `data: Any` narrowed to `data: str | list[str]` (verified against its own 3
     call sites: two pass a plain str, one passes `list(parts)` -- a real, exhaustive
     union, not a guess). `mock_join_path`/`mock_normalize` (the two whose bodies were
     already going to accept a real FsPathLike, matching what they monkeypatch onto
     `fs_standalone.join_path`/`normalize_path`) typed to `FsPathLike`. The other two
     mocks (`mock_split_path`, `mock_get_extension`) INITIALLY typed to `FsPathLike` too,
     but a mypy before/after diff (git-show byte copy, not stash -- see incident below)
     surfaced 2 genuinely NEW errors: `Path(path)` inside those two mock bodies rejects
     FsPathLike's wider HasPath/HasData/HasValue/HasUnwrap/BaseResult union members,
     which `pathlib.Path()` doesn't structurally accept. Fixed by narrowing those two
     specifically to `str | Path` (what `Path()` actually accepts and what these two
     mocks are actually built to handle) -- re-ran the full before/after mypy diff after
     the fix and confirmed it returned to byte-identical-modulo-line-shift versus the
     pre-edit baseline (26 errors both sides, same messages, same order, only line
     numbers shifted from the added import). This is exactly the RISK CATEGORY 2 pattern
     the sibling chain's prior rounds established (a wider/more-honest annotation can
     surface a real pre-existing type mismatch the old Any silently hid) -- caught,
     diagnosed to its precise cause, and fixed with the narrowest correct type rather
     than reflexively reverting to Any.

  SCOPE BOUNDARY FINDING, not fixed (flagged for whoever owns core/fs proper): the
  charter said "core/fs/service/ (51 ANN401 hits) -- a distinct known-heavy cluster" and
  separately "core/ non-fs subdirs ... NOT core/fs/ itself." A fresh scan of the whole
  core/fs/ tree found 5 ADDITIONAL ANN401 hits strictly inside core/fs/ but OUTSIDE
  core/fs/service/: core/fs/normalize.py (3) and core/fs/protocols.py (2). Neither
  cluster name in the charter covers these 5 sites explicitly, and core/fs itself is
  governed by its own Vision-Invariants Brief (directionality one-way, sandbox
  discipline -- CLAUDE.md section 11) which this stream was not chartered to own. Left
  untouched rather than silently absorbed into either named cluster; reporting the exact
  count (5) so Master can assign it if it's meant to be someone's.

  ALREADY-ZERO CONFIRMATION (no work needed, verified not assumed): quack-core/contracts/
  (source) and quack-core/tests/test_contracts/ both scanned at 0 ANN001/201/202/401
  hits fresh this session, against this worktree's own origin/main base (df4f9278). This
  matches the sibling quackverse-lint-mypy-backlog chain's SOW-21 closeout claim (fully
  shipped ANN001/ANN201 across both dirs, commit c8f98091, already merged into df4f9278's
  ancestry per `git log --oneline -3` showing that merge 2 commits back from base). No
  redundant work was attempted; confirmed via a live fresh scan, not trusted from the
  prior SOW's prose alone.

  A NEAR-MISS git-stash INCIDENT, disclosed for the record though NOT a data-loss event
  this time: mid-session, while diagnosing whether a C901 finding predated my edit, I ran
  `git stash` in this worktree out of habit before remembering WORK-REPO.md's standing
  warning (refs/stash is a single ref shared across all worktrees off one .git dir; the
  quackverse-lint-mypy-backlog sibling chain hit an actual cross-worktree collision from
  this exact pattern, recorded in their SOW-20/21). Caught immediately (before any other
  worktree's concurrent stash operation could interleave), verified `git stash list`
  showed exactly one entry correctly named for my own branch/commit, and popped it back
  within the same block with the tree confirmed restored byte-identical via grep before
  proceeding. No sibling worktree's WIP was touched. Going forward for this stream (and
  recorded here so a fresh Claude resuming this chain does not repeat it): before/after
  diffs in this repo use `git show HEAD:<path> > tmp` or a disposable detached worktree
  (`git worktree add <scratch-path> <sha> --detach`), never `git stash`, full stop -- both
  patterns were used successfully elsewhere in this same session (see the disposable
  baseline-check worktree used to independently confirm the test_paths pre-existing
  failure set, cleaned up after use).

  BASELINE (fresh, this worktree, this session): quack-core test suite under the
  Makefile's own PYTHONPATH-based invocation (not plain pytest against the editable
  install -- confirmed via the sibling chain's own documented CRITICAL note and matched
  exactly): 135 failed / 1063 passed / 4 skipped / 14 errors, at origin/main @df4f9278.
  Re-confirmed BYTE-IDENTICAL after all 5 commits landed -- same counts, same failure
  set. The 26-failed/16-passed subset within test_paths/ (all pre-existing, independently
  reproduced against a disposable detached worktree pinned at the clean base commit, not
  just trusted from a prior stream's prose) is exactly the sibling
  quackverse-test-fix-paths-plugins stream's live charter -- none of it touched, none of
  it claimed as this stream's fix.

  VERIFICATION METHOD, every commit: fresh `.venv` built via `make setup` (uv-based,
  editable install + `.[dev]` + all integration extras) in this dedicated worktree;
  per-file/per-cluster ruff --select ANN001,ANN201,ANN202,ANN401 before AND after;
  ruff format --check after every edit (one follow-up `ruff format` run needed, on
  standalone.py, for line-length reflow only -- gate-safe, whitespace-only); a targeted
  mypy --explicit-package-bases before/after diff on every touched file, using
  MYPYPATH-based invocation matching the Makefile's own typecheck target, comparing
  against a git-show byte copy of the pre-edit content (never git stash, see incident
  above) with line-shift tolerance to separate real regressions from cosmetic shifts;
  the relevant pytest subdirectory re-run after every commit (test_fs, test_paths); the
  FULL quack-core test suite re-run once at the end of the whole batch, confirmed
  byte-identical to the fresh pre-work baseline. Every SHIPPED ledger claim below cites
  its own specific gate, not a blanket "tests pass."

  Branch quackverse-lint-ann-fs-core/main @ bf579689 (5 commits total, listed above),
  pushed to origin (own branch only, RULING-007 standing clearance -- no push to main,
  no merge, no rebase attempted).

  NEXT: Master to review and sequence merge, in particular coordinating the
  test_paths/test_utils.py touch against quackverse-test-fix-paths-plugins per the
  charter's own flagged coordination risk (see next_three_acts). No further ANN001/
  ANN201/ANN202/ANN401 work remains inside this stream's declared scope as of this
  commit -- the two boundary findings above (5 sites in core/fs/ outside service/;
  core/errors/ and core/logging/ subdirs scanned and confirmed already at 0, no work
  needed there either) are the only open edges, both reported rather than silently
  absorbed or silently dropped.
ledger:
  - claim: fs-service-standalone-ann401-resolved
    state: SHIPPED
    commit: 7eee8860
    gate: "ruff check quack-core/src/quack_core/core/fs/service/standalone.py --select ANN401"
    check: "All checks passed! 0 findings, down from 51 fresh-confirmed pre-edit. Every
      param mapped 1:1 to FsPathLike matching the real FileSystemService mixin methods
      it delegates to (verified file-by-file across 7 mixins, not assumed). mypy
      --explicit-package-bases: Success, no issues found (0 before, 0 after -- this file
      had no pre-existing gaps). quack-core/tests/test_fs full suite: 139 passed, 1
      skipped, matching pre-edit run exactly."
  - claim: test-fs-cluster-ann-family-resolved
    state: SHIPPED
    commit: 8c6c1987
    gate: "ruff check quack-core/tests/test_fs --select ANN001,ANN201,ANN202"
    check: "All checks passed! 0 findings, down from 55 fresh-confirmed pre-edit across 4
      files. format --check: 4 files already formatted. mypy before/after diff
      (line-shift-tolerant): byte-identical substantive error set (29 pre-existing
      arg-type/union-attr/var-annotated findings, all from intentional invalid-input
      test cases, none newly introduced). Full quack-core test suite after this commit:
      135 failed/1063 passed/4 skipped/14 errors, identical to fresh pre-work baseline."
  - claim: core-paths-internal-utils-ann401-resolved
    state: SHIPPED
    commit: c9358675
    gate: "ruff check quack-core/src/quack_core/core/paths/_internal/utils.py --select ANN401"
    check: "All checks passed! 0 findings, down from 8 fresh-confirmed pre-edit. mypy
      --explicit-package-bases: Success, no issues found both before and after (0/0).
      Pre-existing C901 (_find_project_root, 12>10) confirmed identical via git-show
      byte copy, out of this stream's charter, untouched. quack-core/tests/test_paths
      suite: 26 failed/16 passed both before (disposable detached worktree pinned at
      df4f9278) and after this commit -- byte-identical failure set, all pre-existing
      and independent of this file's annotation-only change."
  - claim: core-serialization-ann401-resolved
    state: SHIPPED
    commit: 4dfd03e0
    gate: "ruff check quack-core/src/quack_core/core/serialization.py --select ANN401"
    check: "All checks passed! 0 findings, down from 4 fresh-confirmed pre-edit. 3 of 4
      sites kept Any with an inline noqa reasoning (genuinely dynamic JSON-normalization
      dispatch, per the charter's explicit RISK CATEGORY 1 instruction not to
      mechanically avoid correct Any); 1 site (logger) narrowed to logging.Logger | None,
      the one param that was NOT genuinely dynamic. format --check: 1 file already
      formatted. Pre-existing E501 (docstring + 3 body lines), C901
      (normalize_for_json, 20>10), and one mypy asdict() arg-type gap (line 76)
      confirmed identical before/after via git-show byte copy -- all out of this
      stream's charter, none introduced, none fixed. quack-core/tests/test_tools suite
      (the only real consumer of this module): 31 passed, matching pre-edit run."
  - claim: test-paths-test-utils-ann401-resolved-annotation-only
    state: SHIPPED
    commit: bf579689
    gate: "ruff check quack-core/tests/test_paths/test_utils.py --select ANN401"
    check: "All checks passed! 0 findings, down from 5 fresh-confirmed pre-edit. Diff
      reviewed line-by-line to confirm ANN-family-only (import lines, one constructor
      signature, 4 mock-function param annotations -- zero assertions, zero test bodies,
      zero fixture logic touched), per the charter's explicit coordination-risk
      instruction for this specific file. mypy before/after diff (git-show byte copy,
      line-shift-tolerant): 26 errors both sides, byte-identical messages and order --
      one intermediate iteration (FsPathLike on all 4 mocks) surfaced 2 genuinely new
      Path()-argument-type errors, diagnosed to Path()'s narrower structural
      acceptance than FsPathLike's full union, and fixed by narrowing exactly those 2
      mocks to str | Path before the final commit; the committed version is confirmed
      byte-identical-modulo-line-shift to the pre-edit baseline. quack-core/tests/
      test_paths full suite: 26 failed/16 passed both before (disposable detached
      worktree at df4f9278) and after -- byte-identical, all pre-existing, none
      attributable to or fixed by this commit (in scope of the sibling
      quackverse-test-fix-paths-plugins stream, not this one)."
  - claim: full-charter-scope-zero-ann-findings-zero-test-regression
    state: SHIPPED
    commit: bf579689
    gate: "ruff check <all 10 chartered paths> --select ANN001,ANN201,ANN202,ANN401, plus
      full quack-core test suite, both run fresh against this worktree's final state"
    check: "0 ANN001/201/202/401 findings across the entire chartered scope (test_fs/,
      core/paths/_internal/, core/fs/service/, contracts/, test_contracts/, test_paths/,
      serialization.py, mime.py, registry.py, jobs.py). Full test suite: 135 failed/1063
      passed/4 skipped/14 errors, byte-identical to the fresh pre-work baseline captured
      at session start against the same origin/main @df4f9278 base -- zero new failures,
      zero new passes lost, across the entire 5-commit batch."
genre: sow
---

# SOW — lint-ann-fs-core — Rev 1 (n:1) — fs/core/contracts/paths ANN001/201/202/401 cluster SHIPPED

**Created:** 2026-08-16 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD

## Summary for a fresh Claude with zero memory of this session

Brand-new stream, first SOW, whole charter shipped in one session. Extends the
`quackverse-lint-mypy-backlog` sibling chain's 8-round-proven ANN001/ANN201/ANN202/ANN401
pattern into a disjoint set of directories that chain had not yet reached, per operator
directive to drive `make lint` and `make test` to zero. One of six parallel streams this
wave, each on a non-overlapping file scope.

**Housekeeping note (worth a line for whoever reads this next):** the spawn message named
`roles/BOOT-LITTLE-CLAUDE.md` as a required read; that path does not exist on disk (checked
directly, confirmed via `find`). The closest real analog, `roles/BOOT-SUBAGENT.md`, was read
and followed instead, alongside `claude-md/CLAUDE.md` in full, `authoring/sow-authoring-SKILL.md`,
and `roles/TOOL-RUNBOOK.md` (all of which do exist and were read in full). Flagging per the
doctrine's own instruction that a spawn message disagreeing with disk is wrong and gets
reported, not silently worked around.

**Shipped, 5 commits on `quackverse-lint-ann-fs-core/main` (base `df4f9278`, pushed to
origin):**
- `core/fs/service/standalone.py`: 51 ANN401 -> 0 (every `Any` mapped to the real
  `FsPathLike` type used by the actual service methods it wraps, verified against all 7
  mixin files, not guessed)
- `tests/test_fs/` cluster: 55 ANN001/ANN201/ANN202 -> 0 (4 files, delegated to a
  background subagent under an explicit read-before-annotate brief, independently
  re-verified before commit)
- `core/paths/_internal/utils.py`: 8 ANN401 -> 0 (same FsPathLike reasoning)
- `core/serialization.py`: 4 ANN401 -> 3 kept-Any-with-noqa (genuinely dynamic
  JSON-normalization dispatch) + 1 narrowed to `logging.Logger`
- `tests/test_paths/test_utils.py`: 5 ANN401 -> 0, landed LAST as the charter's flagged
  coordination-risk directory required, ANN-family only, a real mid-fix mypy-surfaced
  gap caught and correctly narrowed (see restaufwand)

**Already confirmed at zero, no work needed:** `contracts/` (src) and `tests/test_contracts/`
— matches the sibling chain's own SOW-21 closeout, re-verified fresh rather than trusted.

**Full test suite: 135 failed / 1063 passed / 4 skipped / 14 errors — byte-identical
before and after the entire batch.** Zero regressions across 5 commits.

**Two findings reported, not silently absorbed:** (1) 5 ANN401 sites inside `core/fs/`
but outside `core/fs/service/` (`normalize.py` 3, `protocols.py` 2) fall in a scope
boundary gap between this charter's two `core/fs`-adjacent clusters — left untouched,
flagged for Master to assign. (2) a near-miss `git stash` use mid-session, caught and
recovered within one block with zero data loss or cross-worktree collision — full
incident and the corrected practice (git-show byte copy or a disposable detached
worktree, never stash) are in `restaufwand` for the next Claude who touches this repo.

**Coordination flag carried into `next_three_acts`:** `tests/test_paths/test_utils.py` is
also touched by the live sibling `quackverse-test-fix-paths-plugins` stream (real test-logic
fixes, disjoint concern from this stream's annotation-only change). Checked
`git worktree list` before touching it — that sibling's branch was still unmerged
(`origin/main` still at `df4f9278`) at the time I landed my commit, so there was no race
this session, but Master should confirm no textual collision at merge time; my diff there
is narrow (3 signature lines + 1 constructor + 1 import) so a rebase, if needed, is cheap.

— quackverse-lint-ann-fs-core stream seat, 2026-08-16
