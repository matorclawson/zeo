---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 58
n: 63
schema_rev: 17
supersedes: 61
status: HANDOVER
resolved_by: null
lifecycle: HANDOVER
issue_first: true
requested_by: "Master fan-out spawn: parallel file-disjoint clusters across
  the ~190-error mypy-strict surface (round28-drive, sibling to round28-
  core-adapters/SOW-61, round28-github/SOW-62, round27-1b-trial/SOW-61-dup,
  and the reserved-but-untouched google/mail 1B cluster), instead of the
  prior one-stream-per-round serial pattern"
standdown_cause: null
standdown_ground: null
next_three_acts: ["Master independently re-gates this branch fresh (not
  trusted from this SOW's own citation alone, per this chain's own
  standing discipline) before merging", "Master merges
  quackverse-lint-mypy-backlog/round28-drive --no-ff from a main-holding
  tree once main has absorbed whichever of the concurrent round28 sibling
  branches land first, re-gating after each rebase", "a follow-up SOW
  records the landed merge and the fresh post-merge gate numbers, matching
  every prior round's closeout shape -- the real, gate-confirmed delta
  will depend on merge order against the other concurrent round28 streams
  and must be re-measured, not assumed to be a simple sum"]
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round28-drive
branch: quackverse-lint-mypy-backlog/round28-drive
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 3c6c74f9
done_when: |
  This branch's own chartered scope (the 11-file google/drive cluster, 26
  mypy-strict findings) is done: all four gates green on the branch
  (lint clean, typecheck 164/58, test-fast 1982/4/0, coverage 90.08%
  floor held), committed at 3c6c74f9, pushed to origin. What remains is
  Master's landing decision (merge to main), not more engineering on this
  branch -- this stream does not merge/push main itself, per
  BOOT-SUBAGENT.md s4.
restaufwand: |
  0 code changes remaining on this branch's own chartered scope -- all 26
  findings fixed, gated, tested, committed, pushed. What is LEFT: (1) the
  merge itself, which Master must sequence against the other concurrently-
  landing round28 sibling branches (round28-core-adapters/SOW-61,
  round28-github/SOW-62, and whatever else is in flight) since they may
  all touch overlapping baseline line numbers even though their own files
  are disjoint from each other and from this branch's 11 files; (2) a
  follow-up SOW recording the landed merge and the fresh post-merge gate
  numbers. This branch alone takes quackverse's mypy-strict count from 190
  to 164 (69 to 58 files) IF merged onto a main still at 190 -- the actual
  post-merge number depends on merge order against the other in-flight
  streams and must be re-measured fresh, not assumed additive.
ledger:
  - claim: worktree-provisioned-fresh-venv-built-anchored-per-convention
    state: SHIPPED
    commit: 672ea439
    gate: "git worktree add + make setup + make install-all + boot-block
      anchoring assertions"
    check: "git worktree add .claude/worktrees/lint-mypy-round28-drive -b
      quackverse-lint-mypy-backlog/round28-drive 672ea439 (current main at
      spawn time, confirmed matching origin/main). Sibling worktrees for
      round27-1b-trial, round28-github, round28-llms confirmed present
      via git worktree list before creating this one, confirming the
      file-disjoint parallel-fan-out pattern the spawn message described.
      No pre-existing .venv in this fresh worktree -- built via make setup
      + make install-all (all optional integration extras, matching this
      cluster's google/drive dependency needs). Anchored: pwd + git
      rev-parse --show-toplevel + git rev-parse --abbrev-ref HEAD + git
      rev-parse HEAD + git status --short all asserted clean before any
      edit."
  - claim: baseline-independently-reverified-live-exact-26-findings-11-files-matching-spawn-message-exactly
    state: FINDING
    commit: 672ea439
    gate: "fresh make lint / make typecheck on this worktree BEFORE any
      edit, grepped for exactly the cluster's 11 files (with a
      false-positive check for llms/test_config_provider.py, which the
      naive grep pattern also matched but is NOT in-cluster -- excluded
      explicitly)"
    check: "make lint: GREEN. make typecheck: 190 errors / 69 files,
      byte-identical to the spawn message's cited current state. Grepped
      for the 11 chartered files: exactly 26 errors, zero files outside
      the given 11-file list, zero given files with no errors --
      one-to-one match confirmed via comm -23/-13 set difference before
      any edit, not assumed from the spawn message's own 26-error count."
  - claim: join_path-duck-typed-ternary-sites-converged-independently-on-the-already-proven-round27-1b-idiom
    state: SHIPPED
    commit: 3c6c74f9
    gate: "git log --all --oneline showed e4495582 (round27-1b-trial,
      190->188, NOT yet an ancestor of this branch's base 672ea439,
      confirmed via git merge-base --is-ancestor) already fixing the
      identical two call sites this cluster also needed to fix"
    check: "drive/operations/download.py:41-46 and drive/service.py:
      275-279 both had the DataResult-vs-None-vs-str hasattr-ternary
      arg-type finding. Rather than devise an independent fix, read
      e4495582's own diff directly and applied the byte-identical str(...)
      wrap RULING-274 s2 / SOW-56 s7's own live-trial-and-revert already
      proved safe and coverage-neutral, to avoid a divergent alternate fix
      colliding with that sibling branch at merge time. Both sites verified
      clearing the arg-type finding via a direct single-file mypy
      invocation before the full-suite re-run."
  - claim: cast-and-bool-wrap-idioms-applied-matching-round26-precedent-4-files
    state: SHIPPED
    commit: 3c6c74f9
    gate: "direct mypy invocation per file after each edit, before moving
      to the next file"
    check: "drive/service.py:374 (_execute_upload, googleapiclient .execute()
      returns Any, no type stubs) and drive/operations/upload.py:44
      (initialize_drive_service, googleapiclient build() returns Any):
      cast(dict[str, Any], file) / cast(DriveService, build(...)),
      matching round 26's own 2A MockRequest cast idiom for this exact
      no-stubs shape. mocks/media.py's five comparison dunders
      (__eq__/__lt__/__le__/__gt__/__ge__ on MockDownloadStatus): reveal_type
      confirmed the hasattr-narrowed other.progress() call leaked Any into
      each bool-declared return; wrapped each in bool(...), matching this
      repo's own existing precedent at tools/mixins/env_init.py:91."
  - claim: two-genuine-production-bugs-found-not-silently-absorbed-as-mypy-idiom
    state: FINDING
    commit: 3c6c74f9
    gate: "direct trace of each site's call graph and return-value flow
      before treating either as a routine type-annotation gap, per this
      chain's own RULING-236-family disclosure discipline"
    check: "(1) drive/service.py:214-253 _resolve_file_details: exact
      RULING-247 disease family (DataResult always truthy, `x or fallback`
      never reaches its fallback branch) at a second call site RULING-247's
      own fix missed -- operations/upload.py::resolve_file_details already
      carries the fix and its own comment claims service.py's copy was
      'fixed identically', which is false, confirmed by direct read of
      both functions side by side. mime_type flows into the real Drive API
      request body (file_metadata['mimeType']) on every upload where the
      source file's extension is unrecognized. Fixed with the identical
      proven unwrap-then-fallback idiom, verbatim structure match to
      operations/upload.py:105-110. (2) drive/operations/list_files.py:42
      `get_logger(__name__) or logger(__name__)` -- operands backwards
      (get_logger() is unconditional so the fallback is dead code) AND the
      dead branch itself calls the logger parameter, a Logger | None, as a
      function -- confirmed via mypy's own literal error text ('Logger'
      not callable / 'None' not callable) plus direct read of get_logger's
      implementation (logging.getLogger, never returns falsy). Every
      sibling operations/*.py file in the same directory uses the correct
      `logger or logging.getLogger(__name__)` order; this was the sole
      outlier, with zero existing test coverage passing an explicit logger
      to catch it. Fixed to match the sibling idiom exactly. Both are
      real, low-blast-radius-but-real correctness bugs, not type-only
      gaps -- named explicitly here rather than folded silently into the
      mypy fix commit's idiom description."
  - claim: variable-renaming-for-incompatible-generic-reassignment-3-plus-1-sites-not-fixable-by-variance
    state: SHIPPED
    commit: 3c6c74f9
    gate: "direct read of each Protocol method's declared return generic
      before renaming, to confirm the reassignment really does cross an
      incompatible type parameter rather than being fixable by adding
      covariance (round 26's own 2B idiom, already exhausted for this
      exact DriveRequest[R] Protocol)"
    check: "test_protocols.py:109/131/137 (get_media -> DriveRequest[bytes],
      delete -> DriveRequest[None], permissions() -> DrivePermissionsResource,
      each reassigning a `result` variable first bound to
      DriveRequest[dict[str, object]] by an earlier call in the same test
      method) and test_operations_folder.py:269 (mock_service.files() ->
      protocol-typed DriveFilesResource, reassigning a files_resource
      variable first bound to the concrete MockDriveFilesResource at
      module scope in the same test). Round 26's own commit message
      already noted 109/131/137 specifically as 'not fixable by variance
      and untouched here' -- confirmed independently by reading
      DriveFilesResource's protocol declarations directly (get/list/update/
      create all return DriveRequest[dict[str, object]], identical;
      get_media returns DriveRequest[bytes]; delete returns
      DriveRequest[None] -- genuinely different type parameters, not an
      inference artifact). Fixed by giving each reassignment site its own
      variable name (media_result, delete_result, permissions_result,
      returned_files_resource) rather than reusing one name typed
      narrowly by an earlier, unrelated call -- zero behavior change,
      each site's own isinstance() runtime check is what the test actually
      asserts, not the reused variable's static type."
  - claim: type-ignore-idiom-for-intentional-pydantic-validation-failures-and-instance-level-monkeypatch-matching-existing-repo-precedent
    state: SHIPPED
    commit: 3c6c74f9
    gate: "grep for an existing type: ignore[call-arg] / [method-assign]
      precedent in this repo before inventing a new idiom"
    check: "test_drive_models.py:123/126/129 and test_config_provider.py:
      339/375 (both `with pytest.raises(ValidationError): SomeModel(...)`
      deliberately omitting a required field to test pydantic's own
      runtime validation) -- no existing call-arg precedent found, but
      test_fs/test_path_utils.py:110/173 established the exact house
      style for this shape (# type: ignore[arg-type]  # deliberate invalid
      input, testing the ... contract). Applied the equivalent
      [call-arg] tag with an inline reason at each site.
      test_operations_upload.py:174 (files_resource.create = create_method,
      instance-level monkeypatch of a real bound method) matched an
      existing [method-assign] precedent directly
      (test_pandoc_integration.py:87/131/145/172/186) -- applied verbatim."
  - claim: list-element-type-annotation-added-where-untyped-literal-inferred-too-narrowly-from-first-append-site
    state: SHIPPED
    commit: 3c6c74f9
    gate: "direct mypy invocation confirming the fix, plus a check that
      both DriveFile and DriveFolder really do both flow into the same
      eventual list[Mapping] via .model_dump() later in the same function"
    check: "list_files.py:63 `files = []` was inferred as list[DriveFolder]
      from its first .append() call site (line 75), flagging line 77's
      DriveFile append as incompatible. Both branches already converge
      into `file_maps: list[Mapping] = [file.model_dump() for file in
      files]` two lines later -- the mixed-type list was always the
      correct intent, just unannotated. Added
      files: list[DriveFile | DriveFolder] = [] explicitly."
  - claim: generator-fixture-return-type-added-matching-sibling-file-verbatim
    state: SHIPPED
    commit: 3c6c74f9
    gate: "grep for an existing Generator[GoogleDriveService, None, None]
      fixture in a sibling test file before inventing a new annotation"
    check: "test_drive_service_download.py's drive_service fixture yields
      mid-function (via nested `with patch(...)` context managers) but was
      declared -> GoogleDriveService instead of a Generator/Iterator type.
      test_drive_service_files.py's own drive_service and
      real_drive_service fixtures (lines 24, 322) already use the correct
      Generator[GoogleDriveService, None, None] from collections.abc --
      applied identically, including the same import source."
  - claim: mypy-delta-is-190-to-164-verified-by-full-positive-two-way-diff-zero-incidental-surprises
    state: SHIPPED
    commit: 3c6c74f9
    gate: "make typecheck, full 442-file surface, before and after,
      sorted error-line sets diffed both directions"
    check: "make typecheck on round28-drive: 164 errors / 58 files (was
      190/69). Full positive two-way diff: comm -23 (disappeared) = 26
      lines, comm -13 (appeared) = 0 lines. The 26 disappeared lines'
      file set matches the chartered 11-file list exactly (verified via
      sort -u comparison), zero files outside the cluster touched, zero
      new findings introduced anywhere in the 442-file checked surface."
  - claim: coverage-real-bug-fix-branch-tested-not-left-uncovered-90.08-held
    state: SHIPPED
    commit: 3c6c74f9
    gate: "make test, before and after this branch's edits, checking the
      specific new/changed lines in service.py's mime-type fallback branch
      against the coverage report's own uncovered-line list"
    check: "service.py's _resolve_file_details mime-type unwrap-then-
      fallback block (new lines ~261-266) does not appear in the file's
      own uncovered-line list post-fix -- both the success path (already
      exercised by two pre-existing tests using real .txt files) and the
      fallback path were confirmed covered. Added one targeted test,
      test_drive_service_error_paths.py::TestResolveFileDetailsErrorPaths::
      test_resolve_file_details_mime_type_fallback_on_unrecognized_extension,
      using a real file with an unrecognized extension
      (.unrecognizedext12345) to force mimetypes.guess_type's genuine
      None-mime-type path and assert the literal 'application/octet-stream'
      fallback fires -- matching this chain's own established discipline
      (test_operations_upload_mime_type_real_bug.py's identical-shaped
      fallback test for the sibling already-fixed call site) of testing
      structurally-possible defensive branches directly rather than
      leaving them dead. make test (coverage): 90.08%, floor held, exactly
      unchanged from the pre-edit baseline despite the new source lines
      and the new test."
  - claim: all-four-gates-green-on-branch-pushed-to-origin
    state: SHIPPED
    commit: 3c6c74f9
    gate: "make lint / make typecheck / make test-fast / make test, full
      depth, run on this branch after all edits"
    check: "make lint: GREEN. make typecheck: 164 errors / 58 files.
      make test-fast: 1982 passed / 4 skipped / 0 failed (1981 baseline +
      1 new regression test, zero failures, zero regressions). make test
      (coverage): 90.08%, floor held. Branch
      quackverse-lint-mypy-backlog/round28-drive, HEAD 3c6c74f9, pushed to
      origin/quackverse-lint-mypy-backlog/round28-drive (confirmed via
      git push output, new branch, tracking set up) -- standing clearance
      per RULING-007/BOOT-SUBAGENT.md s4, own-branch push, no Master
      round-trip needed for this step."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 58 (n:63) — round 28 (google-drive cluster): 190 to 164, plus two real bugs found

**Created:** 2026-08-17 — **Status:** HANDOVER — **Lifecycle:** HANDOVER — **Supersedes:** Rev 56 (n:61, round 27 1B trial / fresh-recon handover, the last common base this parallel fork shares with its file-disjoint round28 siblings)

## 0 — charter and orientation

Executes a Master-fanned-out cluster charter (not a single serial ruling number — this round
uses parallel file-disjoint streams instead of the prior one-stream-per-round pattern): the
26-mypy-strict-error **google-drive cluster**, 11 files
(`quack-core/src/quack_core/integrations/google/drive/{operations/{download,list_files,upload},service}.py`
plus 7 test/mock files under `quack-core/tests/test_integrations/google/{drive/**,test_config_provider.py}`).
Explicitly file-disjoint from the reserved `google/mail/` cluster (the concurrent "1B join_path"
round already trialed there) and from sibling round28 streams `round28-core-adapters` (SOW-61)
and `round28-github` (SOW-62), confirmed via the spawn message's own pre-check and independently
re-confirmed here by `git worktree list` showing those siblings' worktrees already present at
spawn time.

Own worktree provisioned fresh at `.claude/worktrees/lint-mypy-round28-drive`, branched from
`main` at `672ea439` (matching origin/main exactly, confirmed via `git rev-parse`). No pre-existing
`.venv` in this fresh worktree — built via `make setup` + `make install-all` (all optional
integration extras).

## 1 — baseline reconfirmed live, not trusted from the spawn message

Per the spawn message's own instruction and this chain's TEXTUAL-vs-BEHAVIOURAL discipline:
`make typecheck` on the fresh worktree, before any edit: **190 errors / 69 files**, byte-identical
to the cited current state. Grepped for exactly the 11 chartered files (excluding a false-positive
match on `test_integrations/llms/test_config_provider.py`, which shares a basename with the
in-cluster `test_integrations/google/test_config_provider.py` but is a different file, reserved to
a different cluster): **exactly 26 errors**, one-to-one against the given 11-file list — zero files
outside the list had errors, zero given files had zero errors. Confirmed via `comm -23`/`comm -13`
set difference, not assumed from the spawn message's own count.

## 2 — fix idioms applied, each read against live source before fixing

Per this SOW's own instruction — read each error site directly, do not pattern-match on the error
code alone — every one of the 26 findings was traced to its call graph before choosing a fix:

- **`join_path` duck-typed-ternary coercion** (`drive/operations/download.py:41-46`,
  `drive/service.py:275-279`): mid-session discovery — `git log --all` showed a **concurrent
  sibling branch**, `quackverse-lint-mypy-backlog/round27-1b-trial` (commit `e4495582`, **not** an
  ancestor of this branch's own base `672ea439`, confirmed via `git merge-base --is-ancestor`),
  had already fixed the identical two call sites with a live-trial-and-revert-proven `str(...)`
  wrap (RULING-274 §2 / SOW-56 §7's own methodology). Rather than devise an independent fix for
  the same two lines, applied the byte-identical `str(...)` wrap directly from that sibling's own
  diff — avoids a divergent alternate fix colliding with that branch at merge time, and reuses an
  idiom already proven coverage-neutral and behavior-preserving.
- **`cast()` for untyped SDK-boundary calls returning `Any`** (`drive/service.py:374`
  `_execute_upload`; `drive/operations/upload.py:44` `initialize_drive_service`) — matches round
  26's own 2A `MockRequest` cast idiom for the identical "no type stubs" shape
  (`googleapiclient.discovery.build(...)` / `.execute()`).
- **`bool(...)` wrap for comparison dunders** (`mocks/media.py`'s `MockDownloadStatus.__eq__` /
  `__lt__` / `__le__` / `__gt__` / `__ge__`) — `reveal_type` confirmed the `hasattr`-narrowed
  `other.progress()` call leaks `Any` into each `bool`-declared return; wrapping in `bool(...)`
  matches this repo's own existing precedent at `tools/mixins/env_init.py:91`.
- **Distinct variable names instead of one name reused across incompatible generic/class
  reassignments** (`test_protocols.py:109/131/137`; `test_operations_folder.py:269`) — round 26's
  own commit message already flagged 109/131/137 specifically as "not fixable by variance and
  untouched here." Confirmed independently by reading `DriveFilesResource`'s protocol declarations
  directly: `get`/`list`/`update`/`create` all return `DriveRequest[dict[str, object]]` (identical,
  no error); `get_media` returns `DriveRequest[bytes]`; `delete` returns `DriveRequest[None]`;
  `permissions()` returns an entirely different class, `DrivePermissionsResource` — genuinely
  different type parameters/classes, not an inference artifact fixable by covariance (round 26's
  2B idiom, already applied to this same `DriveRequest[R]` Protocol and exhausted). Renamed each
  reassignment site (`media_result`, `delete_result`, `permissions_result`,
  `returned_files_resource`) rather than reusing one narrowly-typed name — zero behavior change,
  each site's own `isinstance()` call is what the test actually asserts.
- **`type: ignore[call-arg]` / `[method-assign]` with an inline reason** (`test_drive_models.py:123,126,129`;
  `test_config_provider.py:339,375`; `test_operations_upload.py:174`) — matches this repo's own
  established house style at `test_fs/test_path_utils.py:110,173`
  (`# type: ignore[arg-type]  # deliberate invalid input, testing the ... contract`) for the
  `call-arg` sites (intentional missing-required-field `pytest.raises(ValidationError)` tests), and
  an existing exact `[method-assign]` precedent at `test_pandoc_integration.py:87,131,145,172,186`
  for the instance-level monkeypatch site.
- **Explicit `list[DriveFile | DriveFolder]` annotation** (`list_files.py:63`) — an untyped `files = []`
  was inferred as `list[DriveFolder]` from its first `.append()` call site, flagging the second,
  `DriveFile`-typed append as incompatible; both branches already converge into
  `list[Mapping]` two lines later via `.model_dump()`, confirming the mixed-type list was always
  the intent, just unannotated.
- **`Generator[GoogleDriveService, None, None]` fixture return type** (`test_drive_service_download.py`) —
  matches `test_drive_service_files.py`'s own identical sibling fixtures (`drive_service`,
  `real_drive_service`, lines 24 and 322) verbatim, including the same `collections.abc` import.

## 3 — two real production bugs found, disclosed here rather than absorbed silently into the mypy fix

Per this chain's own RULING-236-family disclosure discipline (and this SOW's own explicit
instruction not to silently "fix" a genuine bug as if it were a routine mypy idiom):

**Bug 1 — `drive/service.py:214-253` `_resolve_file_details`, the RULING-247 disease family, at a
second call site RULING-247's own fix missed.** `standalone.get_mime_type(path_obj) or
"application/octet-stream"` — `get_mime_type` returns a `DataResult[str | None]` pydantic object,
**always truthy regardless of its own `.success`/`.data` fields** (no `__bool__` override), so the
`or` fallback can never fire, on either the success or failure path. `operations/upload.py`'s own
near-identical twin function, `resolve_file_details`, already carries the correct fix (unwrap via
`.data` after checking `.success`/`.data is not None`) — and that file's own comment explicitly
claims `drive/service.py`'s copy was "fixed identically." **That claim is false**, confirmed by
direct side-by-side read of both functions: `service.py`'s copy still had the broken `or` pattern.
`mime_type` flows unguarded into the real Google Drive API request body
(`file_metadata["mimeType"] = mime_type`) on every upload where the source file's extension is
unrecognized (`mimetypes.guess_type` returns `None` for e.g. unrecognized extensions) — the API
would receive a `DataResult` object where it expects a MIME-type string. Fixed with the identical
proven unwrap-then-fallback idiom, verbatim structural match to `operations/upload.py:105-110`.
Added a targeted regression test (`test_drive_service_error_paths.py::TestResolveFileDetailsErrorPaths::test_resolve_file_details_mime_type_fallback_on_unrecognized_extension`)
forcing the genuine-unrecognized-extension fallback branch, since neither pre-existing test at this
call site exercised anything but the success path (`.txt` files only).

**Bug 2 — `drive/operations/list_files.py:42`** — `local_logger = get_logger(__name__) or
logger(__name__)`. The operands are backwards, and the dead fallback branch itself is broken two
ways: `get_logger()` (a thin wrapper over `logging.getLogger`) **always returns a truthy `Logger`**,
so the `or` branch is dead code; and even if it were somehow reached, `logger(__name__)` calls the
`logger` **parameter** — typed `logging.Logger | None`, an object, not a callable — as if it were a
function, which would raise `TypeError` at runtime. Confirmed via mypy's own literal error text
(`"Logger" not callable` / `"None" not callable`) plus a direct read of `get_logger`'s
implementation. **Every sibling file in the same `operations/` directory**
(`download.py:103`, `folder.py:44,108`, `permissions.py:43,97`) uses the correct
`logger or logging.getLogger(__name__)` order — `list_files.py` was the sole outlier, and zero
existing test passes an explicit `logger` argument to `list_files()` to have caught it. Fixed to
match the sibling idiom exactly: `local_logger = logger or get_logger(__name__)`.

Both are real, low-blast-radius-but-genuine correctness bugs (an edge case each — an unrecognized
file extension; an explicitly-passed logger — not hit by the existing test suite's happy-path
coverage), not type-annotation gaps. Named explicitly here per this chain's own escalation
discipline rather than folded silently into the mypy-fix commit's idiom description.

## 4 — result: 190 to 164, verified by full positive two-way diff

`make typecheck` on `quackverse-lint-mypy-backlog/round28-drive`: **164 errors / 58 files** (was
190/69). Full positive two-way diff (sorted before/after error-line sets): `comm -23` (disappeared)
= exactly 26 lines, `comm -13` (appeared) = **zero** lines. The 26 disappeared lines' file set
matches the chartered 11-file list exactly — zero files outside the cluster touched, zero new
findings introduced anywhere in the 442-file checked surface.

## 5 — coverage: the real-bug fix's new branch tested, not left dead; floor held at 90.08%

`service.py`'s `_resolve_file_details` mime-type unwrap-then-fallback block does not appear in the
post-fix coverage report's own uncovered-line list for that file — both the success path (already
exercised by two pre-existing tests using real `.txt` files) and the fallback path are covered.
Added one targeted test using a real file with an unrecognized extension
(`.unrecognizedext12345`) to force `mimetypes.guess_type`'s genuine `None`-mime-type path and
assert the literal `"application/octet-stream"` fallback fires — matching this chain's own
established discipline (`test_operations_upload_mime_type_real_bug.py`'s identically-shaped
fallback test for the sibling already-fixed call site) of testing structurally-possible defensive
branches directly. `make test` (coverage): **90.08%**, floor held, exactly unchanged from the
pre-edit baseline despite the new source lines and the new test.

## 6 — all four gates, on the branch

| gate | result |
|---|---|
| `make lint` | GREEN |
| `make typecheck` | 164 errors / 58 files (was 190/69) |
| `make test-fast` | 1982 passed / 4 skipped / 0 failed (1981 baseline + 1 new regression test) |
| `make test` (coverage) | 90.08% (floor held, unchanged) |

Branch `quackverse-lint-mypy-backlog/round28-drive`, HEAD `3c6c74f9`, pushed to
`origin/quackverse-lint-mypy-backlog/round28-drive` — standing clearance per
RULING-007/BOOT-SUBAGENT.md §4, own-branch push, no Master round-trip needed for this step.

## 7 — sibling-seat / parallel-fan-out awareness

This session is one of several concurrent `zeo-stream` seats working file-disjoint clusters of the
same ~190-error surface, per Master's own fan-out decision (named explicitly in the spawn message,
a departure from this chain's prior one-stream-per-round serial pattern). Confirmed via
`git worktree list` at spawn time: `lint-mypy-round27-1b-trial` (already shipped, `e4495582`, not
yet merged to main), `lint-mypy-round28-github`, `lint-mypy-round28-llms` all present alongside
this stream's own `lint-mypy-round28-drive`. **Filing-layer collision found and handled, not
silently overwritten**: at filing time, `zeo --locate` reported `n:62` as next, but the chain
directory already contained a filename collision at `n:61` (two different SOWs — `round27-1b-trial`
and `round28-core-adapters` — both self-declaring `n:61`/`rev:56`) and `n:62` was already claimed
by a third sibling (`round28-github`). Re-listed the directory immediately before filing (per this
chain's own standing instruction to re-list right before picking a number, since siblings file
concurrently) and used the first genuinely free number, **n:63**, superseding `n:61` (the last
common base this parallel fork shares with its siblings) rather than either of the colliding `n:61`
files or the sibling's own unrelated `n:62`.

**Merge-order caution for whoever lands this**: because these are parallel forks off a common base
(`672ea439`) rather than a serial chain, the eventual post-merge mypy count on `main` will depend on
merge order and on whether any two sibling branches happened to fix overlapping baseline error
*counts* in files neither branch directly edits (unlikely here, since this cluster's own 11 files
are confirmed disjoint from every named sibling, but the aggregate number across all landed streams
should be re-measured fresh on `main` after each merge, not assumed additive from each branch's own
solo delta).

## 8 — discipline ledger

- `git stash` was not used at any point in this session — this repo's shared-`refs/stash`-across-
  worktrees hazard is well-documented in `.claude/WORK-REPO.md` and this stream avoided it entirely
  by using direct file edits and `git diff`/`git show` for all before/after comparisons.
- Truncation guard: every edited file was re-read or diffed after editing; all touched production
  files gained lines net (the real-bug fix in `service.py` added a guard block), none shrank
  unexpectedly.
- Sibling-seat safety: `git worktree list` checked before starting and before filing; no other
  worktree's files touched. Only this cluster's own 11 chartered files plus one adjacent
  coverage-gap test file (`test_drive_service_error_paths.py`, for the new regression test,
  matching round 25's own precedent of touching an adjacent coverage-gap file) were edited — zero
  files under `google/mail/`, zero files in any sibling round28 stream's own named cluster.
- Channel audit: all findings (the join_path convergence, the two real bugs, the filing-layer
  collision) are filed here, not left in chat.

## 9 — resume pointer

Master reads §3 first (two real bugs, both fixed with proven idioms, not held for a separate
ruling — low enough risk and precedented enough, per RULING-247's own already-established fix
shape, that this stream applied them directly rather than escalating; flagged prominently per this
chain's disclosure discipline, not silently absorbed). Then §7 for the merge-order caution against
the other concurrently-landing round28 streams. This branch is landing-ready by every measure this
stream can produce (gated 4x fresh on `main`'s current tip, zero variance risk from further
engineering) — what remains is Master's own sequencing decision across the parallel fan-out, then a
follow-up SOW recording the landed merge and fresh post-merge gate numbers.

— quackverse-lint-mypy-backlog, round 28 (google-drive cluster), 2026-08-17
