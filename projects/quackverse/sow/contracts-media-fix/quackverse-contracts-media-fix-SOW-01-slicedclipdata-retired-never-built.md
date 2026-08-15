---
sow: quackverse-contracts-media-fix
project: quackverse
rev: 2
n: 1
schema_rev: 17
created: 2026-08-15
updated: 2026-08-15
supersedes: 1
status: SHIPPED
lifecycle: DECISION-RECORD
done_when: "pytest quack-core/tests/test_contracts --collect-only shows 0 errors"
restaufwand: 0
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/contracts-media-fix
branch: quackverse-contracts-media-fix/fix
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: f4c9e717
issue_first: true
requested_by: "RULING-228 (/Users/rodbot/code/zeroemployeeorg/org/projects/quackverse/ruling/RULING-228-repo-hygiene-splits-into-six-scoped-streams.md), Cluster D - a ruling-originated charter, no asking SOW exists to cite. Per RULING-117 s5's own precedent (a repo-hygiene stream spawned directly off a ruling's ordered steps, no SOW# to cite because none asked for it), this first SOW cites the ruling directly rather than guessing or fabricating an asking-SOW path."
ledger:
  - claim: sliced-clip-data-never-had-a-src-implementation-proven-by-full-history-search
    state: FINDING
    commit: quackverse@f4c9e717
    gate: "git log --all --diff-filter=A -- '*contracts/capabilities/media*' '**/media.py'"
    check: "git log --all --diff-filter=A --name-only -- '*contracts/capabilities/media*' AND -- '**/media.py' both return zero hits for any quack_core.contracts.capabilities.media (or the earlier capability_models.media spelling) ever being added as a real file, across this repo's entire history. capabilities/__init__.py's own history (git log -p --follow) shows the `from quack_core.contracts.capabilities.media import (...)` block has ALWAYS been inside a commented-out triple-quoted string, never live code - confirmed back through its earliest ancestor commits (c9755c05/21a4e25a). contracts/__init__.py's own source comment states the intent explicitly: 'Media capability models below remain commented out to match __all__, which does not yet declare them stable.'"
  - claim: quackmedia-is-a-separate-uninwired-legacy-library-not-the-missing-contracts-module
    state: FINDING
    gate: "grep -rln 'SlicedClipData|SliceVideoRequest|TranscribeRequest' quack-core/src (excluding contracts/, tests/)"
    commit: quackverse@f4c9e717
    check: "docs/legacy/quackmedia-video.md documents a standalone `quackmedia.video` library (slice_video, probe, extract_frames, read_frames) - a different package, filed under docs/legacy/, not quack_core.contracts. grep -rln for SlicedClipData/SliceVideoRequest/TranscribeRequest/etc across quack-core/src outside contracts/ and tests/ returns zero hits; registry.py's only match is a docstring example string 'quackmedia.slice_video' (core/registry.py:39), not a real call site. The contracts-layer media models were evidently planned as a future wrapper around quackmedia but the wrapper module itself was never written."
  - claim: media-test-classes-retired-per-ruling-118-standard-demo-tests-kept-collection-clean
    state: SHIPPED
    commit: quackverse@f4c9e717
    gate: "pytest quack-core/tests/test_contracts --collect-only -q"
    check: "quack-core/tests/test_contracts/test_capabilities.py: TestTimeRange, TestSliceVideoModels, TestTranscribeModels (all three testing the never-built media models) deleted; TestDemoCapabilities (EchoRequest/VideoRefRequest - real, existing, passing) kept unchanged along with its supporting imports/fixtures. pytest quack-core/tests/test_contracts --collect-only -q: 59 tests collected, 0 errors (was 55 collected + 1 ImportError before). pytest quack-core/tests/test_contracts -q: 4 pre-existing failures in test_artifacts.py (missing fixtures/ directory, a file I did not touch, diff --stat confirms exactly one file changed) - unrelated to this fix, not regressed, not introduced. ruff on the touched file: 16 ANN201/E501 findings on origin/main's version -> 5 after (all on retained TestDemoCapabilities code + the pre-existing QV-LLM header banner line, byte-identical carryover, zero new findings) - net reduction, ANN*/E501 backlog itself is Cluster F's charter per RULING-228 s4, not addressed here. ruff format --check: clean. mypy invoked directly on the file aborts with the known pre-existing 'quack-core contains __init__.py but is not a valid Python package name' condition (RULING-117 s3's already-named Makefile-invocation issue, unrelated to my one-file edit, not attributable to this stream)."
---

# SOW — Cluster D: `SlicedClipData` retired, not rewritten - the media capability surface was never built (SOW-01, Rev 2)

> **Authored against `schema_rev: 17`.** Stream `quackverse-contracts-media-fix` (brand new
> chain, chartered by RULING-228 Cluster D) · seat little-Claude STREAM · DoD: resolve
> `quack-core/tests/test_contracts/test_capabilities.py`'s `ImportError: cannot import name
> 'SlicedClipData' from 'quack_core.contracts'` collection error, sorting DELETE-vs-REWORK per
> SOW-37/RULING-118's discipline, without touching the other four files in `test_contracts/`
> or any other cluster's scope.

> **Rev 2 note:** zeo's own commit-gate flagged Rev 1's `lifecycle: EXECUTION` as an invalid
> genre enum on push (must be one of `DESIGN-MEMO | HANDOVER | SELF-CORRECTION | ESCALATION |
> DECISION-RECORD | CLOSEOUT-RECORD | RECON`) and three ledger claims as missing `gate:`. This
> revision fixes both — `lifecycle: DECISION-RECORD` (a disposition decision, executed), and a
> `gate:` line naming the command each ledger claim's `check:` is a report against. No content,
> disposition, or evidence changed; Rev 1 landed at `org@36d7c41` with the gate defect present
> (WARN, not a hard block, so the commit still went through) — recorded here per doctrine's
> append-don't-revert rather than silently overwritten, since Rev 1 was already pushed to
> shared main before the defect was caught.

## A. First act, as ordered

`zeo --locate quackverse-contracts-media-fix .` -> `NO CHAIN DIR` (correct, expected first-run
answer, per RULING-228 s6). `zeo --inbox quackverse-contracts-media-fix` -> 0 documents, all
readable, nothing open/answered/resolved. This chain and this SOW are the first artifacts under
`quackverse-contracts-media-fix`.

## B. The fork, read in full before deciding

Read in full: `quack_core/contracts/__init__.py`, `contracts/capabilities/__init__.py`,
`contracts/capabilities/contract.py`, `contracts/capabilities/demo/__init__.py`,
`contracts/capabilities/demo/models.py`, `contracts/capabilities/demo/_impl.py`,
`contracts/common/*.py`, and `test_contracts/test_capabilities.py` end to end.

The test file imports `SlicedClipData`, `SliceVideoRequest`, `SliceVideoResponse`, `TimeRange`,
`TranscribeRequest`, `TranscriptionSegment`, `TranscribeResponse` from `quack_core.contracts` -
none exist. `contracts/capabilities/__init__.py` itself carries the answer, unprompted: a
triple-quoted, entirely commented-out block reading
`from quack_core.contracts.capabilities.media import (SlicedClipData, SliceVideoRequest, ...)`
directly beneath the live demo import, with `__all__`'s media entries all commented too.
`contracts/__init__.py` mirrors the same pattern and states outright: *"Media capability models
below remain commented out to match `__all__`, which does not yet declare them stable."*

**This is not the RULING-118 pattern** (real architecture, deleted deliberately, zero current
consumers). It is a different, earlier-stage shape: the module was never written at all.
`git log --all --diff-filter=A --name-only` for any `contracts/capabilities/media*` or
`capability_models/media*` path returns **zero hits**, across the full history including this
package's earliest ancestor commits. The commented import has always pointed at nothing.

Searched for a live consumer that would argue for building the module instead of retiring the
tests: none in `quack-core/src` outside `contracts/`/`tests/`. The one textual hit
(`core/registry.py:39`) is a docstring example string, `"quackmedia.slice_video"`, not a real
call. `docs/legacy/quackmedia-video.md` documents an entirely separate, already-built library
(`quackmedia.video`: `slice_video`, `probe`, `extract_frames`, `read_frames`) filed under
`docs/legacy/` - the contracts-layer wrapper was evidently planned to formalize a future
capability around that library, but the wrapper itself was never started.

## C. Disposition: DELETE the media test classes, same family as RULING-118

Per RULING-118's own reasoning (a test suite exists to protect a real caller; authoring/keeping
coverage for a module nothing calls and that was never even built is speculative substrate
investment, exactly what QuackVerse doctrine PART VI §24-25 gates against) - **retire, do not
build stub models to satisfy the test.**

- **Deleted:** `TestTimeRange`, `TestSliceVideoModels`, `TestTranscribeModels` (3 classes, all
  targeting the never-built media surface). Trimmed the shared import block to only the names
  that are real (`CapabilityStatus`, `EchoRequest`, `VideoRefRequest`) — `pytest` and
  `ValidationError` were unused once the media classes were gone, dropped too.
- **Kept unchanged:** `TestDemoCapabilities` (4 tests against `EchoRequest`/`VideoRefRequest`,
  which exist and pass) plus its `_impl` import.
- **Added:** a module docstring explaining the retirement (never-built module, not deleted
  architecture; points at `quackmedia` as the real library and at RULING-118 as the standard
  applied) so the next reader does not need to re-derive this from git history.

## D. Verification, run not guessed

`pytest quack-core/tests/test_contracts --collect-only -q`: **59 tests collected, 0 errors**
(was 55 collected + 1 `ImportError` before). The other four files in the directory
(`test_artifacts.py`, `test_dependency_boundaries.py`, `test_envelopes.py`,
`test_schema_examples.py`) were not touched (`git diff --stat` against `origin/main` shows
exactly one file changed).

Running the tests (not just collecting) surfaces 4 pre-existing failures in
`test_artifacts.py::TestManifestFixtures` (`FileNotFoundError` on a missing
`test_contracts/fixtures/` directory that does not exist on disk at all). **Foreign, not mine**:
diff-stat confirms I touched zero bytes of that file, and the fixtures directory is simply
absent - a pre-existing gap unrelated to this cluster's charter (collection-clean is the
`done_when`, not zero test failures repo-wide; RULING-228 s4 scopes each stream to its own
files' collection state).

`ruff check` on the touched file: origin/main's version carried 16 ANN201/E501 findings across
the whole file; my version carries 5 (all on the retained `TestDemoCapabilities` code and the
pre-existing QV-LLM header banner's E501, byte-identical carryover) — net reduction, zero new
findings introduced. `ruff format --check`: clean. `mypy` invoked directly on the file aborts on
the known `quack-core contains __init__.py but is not a valid Python package name` condition
(RULING-117 s3's already-named pre-existing Makefile-invocation issue) — unrelated to a
single-file test edit, not attributable here. The ANN*/E501 backlog itself is Cluster F's
charter per RULING-228 s4, explicitly not this stream's scope.

## E. Commit, push, hazard noted not fixed

Committed `f4c9e717` on `quackverse-contracts-media-fix/fix` (cut from `origin/main` via
`git worktree add .claude/worktrees/contracts-media-fix`), zeo's commit-gate hook ran clean, no
defect flagged. Pushed `HEAD:quackverse-contracts-media-fix/fix` — succeeded, branch created at
`f4c9e717` on `origin` (`git@github.com:sovereignagents/quackverse.git`).

**Hazard flagged, not fixed** (same discipline SOW-02/RULING-117 §6 used for an analogous
redirect): the push printed `This repository moved. Please use the new location:
git@github.com:zeroemployeeorg/quackverse.git`. The push still succeeded against the
`sovereignagents/quackverse` remote (redirect honored server-side), and this session's own
working directory is already rooted at `/Users/rodbot/code/zeroemployeeorg/quackverse` — so the
two names may already refer to the same underlying repo via GitHub's org-rename redirect.
Per RULING-117's own "redirects are not guarantees" standard, I did not re-point the remote
unilaterally (a fleet-coordinated act, not a single stream's call while siblings may still point
at the old URL). Flagged for the operator/Master to reconcile if a canonical re-point is due.

## F. Disposition summary for Master

**Cluster D: SHIPPED, `restaufwand: 0`.** No remaining judgment call — the media surface's
non-existence was conclusively provable from full git history (zero hits for the module ever
being added), not merely absent today. `test_contracts` collects clean end to end. Only the two
items named above (pre-existing `test_artifacts.py` fixture gap, the remote-redirect notice) are
outstanding, and both are explicitly out of this cluster's charter per RULING-228 s4 — recorded
for whoever owns them, not carried as open work here.

## G. Next three acts (none — cluster closed)

This SOW's `done_when` is met and no further work is chartered to this stream under RULING-228's
scope. If a future ruling assigns this stream new scope, it starts fresh from here.
