---
sow: quackverse-fs-test-suite-fix
project: quackverse
rev: 0
n: 1
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes:
status: HELD
lifecycle: HANDOVER
issue_first: true
requested_by: "Operator, direct instruction: quackverse's `make test`/`make lint` both fail
  and Master must file dedicated streams. This charter picks up exactly where
  quackverse-fs-internals-fix-SOW-01 (n:1, SHIPPED) left off -- that stream fixed 3 test_fs
  collection errors and explicitly, correctly declined to touch the 54 remaining BEHAVIORAL
  failures in test_fs/ as out of its own three-file charter, naming them for a successor."
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: af9ac17c
standdown_cause: RELIEVED
standdown_ground: "Brand-new chain, first filing -- not a resumption. zeo --locate
  quackverse-fs-test-suite-fix returns NO CHAIN DIR (expected first-run answer)."
next_three_acts:
  - "zeo --locate quackverse-fs-test-suite-fix . && zeo --inbox quackverse-fs-test-suite-fix .
    -- confirm no ruling landed since this seed was filed"
  - "READ quackverse-fs-internals-fix-SOW-01 (n:1) IN FULL FIRST -- it already built the
    complete recon map of core/fs's real current internal structure (the _internal/_ops/
    service/normalize.py layering, which symbols live where) that this charter's own fixes
    will need; do not re-derive that map from scratch, cite and reuse it"
  - "cut a fresh worktree off current origin/main, build a fresh venv, re-run
    `pytest quack-core/tests/test_fs -q` to confirm the 54-failure count and exact file list
    are still accurate before trusting this seed's own numbers"
done_when: |
  # This is a HANDOVER rev, not a build rev. Given the five distinct sub-problems named below,
  # done_when for the picked-up work is whatever THAT rev's own SOW states -- likely a per-
  # sub-problem sequence across several revs in this chain, not one single predicate.
restaufwand: |
  WHY THIS SEED EXISTS: `quackverse-fs-internals-fix-SOW-01` (SHIPPED, 2026-08-15) fixed three
  test_fs files' COLLECTION errors (import-time ModuleNotFoundError/ImportError) and, in its
  own ledger row 3, explicitly isolated and confirmed the remaining 54 test_fs failures as
  PRE-EXISTING and OUT OF its own charter -- verified via git-stash isolation (its own fix
  removed, the 54 failures reproduce byte-for-byte on unmodified content). This seed picks up
  those 54, re-measured fresh 2026-08-16 against main @af9ac17c (SAME COUNT, confirmed stable):

  FIVE DISTINCT SUB-PROBLEMS, do not treat as one bug -- read each file's actual failure before
  assuming a shared cause:

  1. **test_architecture.py / test_api_surface.py (6 failures)** -- ALREADY ROOT-CAUSED by
     fs-internals-fix-SOW-01's own ledger row 3: `test_architecture.py`'s `PACKAGE_ROOT` is
     computed as `Path(__file__).resolve().parent.parent`, which resolves to
     `quack-core/tests/`, not the real `quack-core/src/quack_core/core/fs/` the checker's
     `allowed_dirs` list (`tests/_ops`, `tests/_internal`, `tests/tests`) was clearly meant to
     validate against -- a structural path-computation bug in the TEST file itself, not the
     source it's checking. This makes `test_ops_import_boundary` fail unconditionally for any
     test file that imports `_internal`/`_ops` by name, including test_fs's own legitimate
     white-box tests (fs-internals-fix-SOW-01 named this as "structurally unavoidable" for
     `test_operations.py` specifically). `test_api_surface.py`'s 4 failures (DID NOT RAISE
     AttributeError on internal-module access) are LIKELY the same root cause or a closely
     related one -- the public-API `__getattr__` guard these tests expect may never have been
     wired up, or may itself reference the wrong path. READ BOTH FILES IN FULL, read
     `quack_core/core/fs/__init__.py`'s actual `__getattr__`/`__all__` (if any) before
     concluding whether this is "fix the test's PACKAGE_ROOT computation" (likely, per prior
     diagnosis) or "the source is missing a guard the test correctly expects" (a real product
     gap, would need its own careful fix, not a test-only change).

  2. **test_atomic_wrapping.py (6 failures)** -- NOT diagnosed this session, fresh territory.
     Likely candidates given the pattern established by fs-internals-fix's own findings
     (behavior genuinely moved/changed during the `core/fs` reorg, not just renamed): read
     `_ops/write_ops.py` and whatever "atomic write" logic currently exists, compare against
     what these 6 tests expect, determine DELETE-vs-REWORK per this stream's own established
     discipline (SOW-37/RULING-118).

  3. **test_results.py (19 failures)** -- NOT diagnosed this session. These test result-object
     classes (OperationResult, ReadResult, WriteResult, FileInfoResult, DirectoryInfoResult,
     FindResult, DataResult) -- given this session's OWN work on `quack-core/src/quack_core/
     core/fs/results.py` (the pydantic-mypy-plugin round found `OperationResult.ok: bool` has
     NO default, a required field -- see `quackverse-lint-mypy-backlog-SOW-07`), these
     failures may be testing an OLDER result-construction contract (e.g. constructing without
     `ok=`) that the current, correctly-required-field model no longer accepts. Check this
     hypothesis FIRST via one sample failure's actual traceback before assuming it's the
     answer for all 13.

  4. **test_service.py (23 failures, the largest cluster)** -- NOT diagnosed this session.
     `TestFileSystemService` -- given fs-internals-fix-SOW-01's own finding that
     `_ops.base.FileSystemOperations` now takes ZERO-ARG construction (no `base_dir`) and every
     method takes an already-absolute `Path` rather than a relative-string-plus-base_dir pair,
     these 25 failures may be the SAME base_dir-removal drift propagating up to the
     service-layer tests. Read `service/base.py`'s current `__init__`/method signatures before
     assuming; this is a strong hypothesis given the pattern, not a confirmed diagnosis.

  METHOD: same discipline this whole session has used throughout -- read the actual current
  source before touching a test, verify DELETE-vs-REWORK per symbol (a test asserting behavior
  that genuinely no longer exists gets reworked to match current real behavior, or deleted if
  the behavior was deliberately removed -- never silently deleted to make a red go away without
  that judgment call being named). Verify behaviorally: full quack-core/tests suite
  before/after, FAILED/ERROR line-set diffed. This is a LARGE charter (54 failures, likely
  several genuinely distinct root causes per the four hypotheses above) -- per this session's
  own established sizing discipline (RULING-228 s4's ruff-rule-sized/file-cluster-sized rule,
  which applies by extension here), SPLIT THIS ACROSS MULTIPLE REVS in this chain, one
  sub-problem (or one file) at a time, rather than attempting all 54 in one pass. A stream
  session that tackles test_architecture.py/test_api_surface.py first (already has the most
  diagnosis done, likely fastest) and files its own SOW before moving to the next sub-problem
  is the right shape.

  ESCALATE rather than guess if: the `test_api_surface.py` investigation finds the source is
  genuinely missing a security/API-boundary guard the tests correctly expect (that is a real
  product gap needing a design decision, not a test-only fix) or if the `test_results.py`/
  `test_service.py` investigations find the CURRENT behavior looks like an unintentional
  regression rather than a deliberate reorg (i.e., something looks actually broken, not just
  test-drifted) -- either is a legitimate RULING-REQUESTED, not this stream's call to silently
  paper over.
ledger:
  - claim: fifty-four-failures-remeasured-fresh-five-subproblems-scoped
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "pytest quack-core/tests/test_fs -q 2>&1 | grep -E '^FAILED'; cross-referenced
      against quackverse-fs-internals-fix-SOW-01's own ledger row 3 diagnosis"
    check: "54 failures confirmed stable at the same total fs-internals-fix-SOW-01 recorded.
      Exact per-file breakdown, re-measured fresh 2026-08-16 (run individually per file, not
      assumed from the earlier combined scan): test_api_surface.py 4, test_architecture.py 2,
      test_atomic_wrapping.py 6, test_results.py 19, test_service.py 23. Sum: 4+2+6+19+23=54,
      matches the whole-directory total exactly."
genre: sow
---

# SOW — `quackverse-fs-test-suite-fix` — Rev 0 (n:1) — seed: 54 remaining `test_fs` behavioral failures, five sub-problems

**Created:** 2026-08-16 — **Status:** HELD — **Lifecycle:** HANDOVER — **Supersedes:** none (brand-new chain)

## Resume note for a fresh Claude with zero memory of this session

`quackverse-fs-internals-fix-SOW-01` (SHIPPED) fixed three `test_fs` files' collection errors
and explicitly, correctly named the remaining 54 behavioral failures as out of its own scope,
confirming them pre-existing via git-stash isolation. This new chain picks those up.

**Read `quackverse-fs-internals-fix-SOW-01` in full before starting** — it already built a
detailed recon map of `core/fs`'s real current internal structure (which symbols live where
after a reorg: `_ops.base.FileSystemOperations` now zero-arg-constructed, methods take
already-absolute `Path` not relative-string-plus-base_dir, etc.) that almost certainly explains
several of these 54 failures too.

Five distinct sub-problems are named in `restaufwand` above, each with a working hypothesis
(not a confirmed diagnosis except sub-problem 1, which cites an exact prior finding) — read it
in full. This is explicitly a LARGE charter; split it across multiple revs in this chain, one
sub-problem at a time, rather than attempting all 54 in a single pass. Start with
`test_architecture.py`/`test_api_surface.py` (sub-problem 1) — it has the most diagnosis
already done.

— MASTER (quackverse), 2026-08-16
