---
sow: zcs-toolchain-floor-drift-20260901
n: 1
schema_rev: 17
project: zeocore
status: SHIPPED
lifecycle: DECISION-RECORD
created: '2026-09-01'
updated: '2026-09-01'
genre: sow
incarnation: d2f2bb47
restaufwand: 0
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/zeocore
work_worktree: /private/tmp/zcs-toolchain-floor-drift-20260901
requested_by: "operator directive 2026-09-01"
branch: stream/toolchain-floor-drift-20260901
last_head_sow_repo: 446a5db2
last_head_work_repo: 1efac999
last_host: matormini-01.local
issue_first: true
resume_cost: 0
done_when: "PR #25 (zeocore) merges to main -- no further act owed by this stream unless review comments land"
next_three_acts: ["none owed -- scope is closed pending Master/PR review", "if review requests changes, push a follow-up commit to stream/toolchain-floor-drift-20260901", "if UP037 or the black line-wrap reformat are ever wanted, that is a SEPARATE stream, not a reopening of this one"]
ledger:
  - claim: ruff-and-black-target-version-drifted-from-the-314-floor
    state: FINDING
    commit: zeocore@b11fd89e
    check: "On unmodified trunk b11fd89e: pyproject.toml:19 requires-python = \">=3.14\"; pyproject.toml:264 [tool.mypy] python_version = \"3.14\"; pyproject.toml:214 [tool.ruff] target-version = \"py313\"; pyproject.toml:260 [tool.black] target-version = [\"py313\"]. grep -c 'target-version' tests/test_release_consistency.py -> 0, so none of the file's six existing floor-agreement tests covered this axis."
    gate: "direct grep/read against trunk b11fd89e"
  - claim: two-new-tests-proven-red-on-trunk-before-green-after-fix
    state: SHIPPED
    commit: zeocore@1efac999
    check: "In an isolated worktree cut from origin/main (b11fd89e), make setup, then pytest tests/test_release_consistency.py -k target_version BEFORE editing pyproject.toml -> 2 failed: test_ruff_target_version_matches_pyproject_floor (\"target-version is 'py313', ... expected 'py314'\") and test_black_target_version_matches_pyproject_floor (same). After bumping both target-version values to py314: pytest tests/test_release_consistency.py -> 8 passed (the 2 new + the 6 pre-existing). Both new tests derive the expected value from requires-python via the file's existing _requires_python_floor() helper -- py314 is never hardcoded as the answer, only as the fixture literal inside the test's own docstring/assertion message."
    gate: "pytest tests/test_release_consistency.py"
  - claim: ruff-py314-bump-newly-activates-up037-deferred-not-silently-fixed
    state: FINDING
    commit: zeocore@1efac999
    check: "ruff check src tests --target-version py313 --statistics -> 3 E501 only. Same command with --target-version py314 -> 3 E501 + 64 UP037 (quoted-annotation), all --fix-safe, across 24 files in src/ and tests/. UP037 added to the existing ignore = [...] list in [tool.ruff.lint] alongside UP040/042/046/047, with a comment naming the file/finding count and the same out-of-scope-for-a-toolchain-PR rationale already established for the other four rules. Confirmed post-fix: ruff check src tests --statistics -> 3 E501 only (UP037 suppressed, not silently applied)."
    gate: "ruff check src tests --statistics (before and after)"
  - claim: ruff-format-pep758-except-rewrite-applied-across-22-files-verified-inert
    state: SHIPPED
    commit: zeocore@1efac999
    check: "make verify's [1/8] format-check step runs `ruff format --check`, not black -- and ruff format's own output is target-version-gated with no per-rule ignore (unlike ruff check's lint select/ignore). With target-version=py314, PEP 758 (parenthesis-free multi-except) is legal, so ruff format rewrites `except (A, B):` -> `except A, B:` -- 22 files (plus this SOW's own test-file line-length rewrap, unrelated to PEP 758). Verified semantically inert: `except ValueError, AttributeError:` parses under ast.parse and executes correctly (caught the raised exception) on Python 3.14.3 -- confirmed BEFORE applying repo-wide, on an isolated snippet. Applied via `ruff format src tests`, then `make verify` run in full: 2963 passed, 4 skipped, 13 warnings, coverage 90.14%, all 8 gate stages green, exit 0."
    gate: "make verify (full 8-stage gate)"
  - claim: black-target-version-corrected-but-not-invoked-by-the-gate-89-file-reformat-flagged-not-applied
    state: FINDING
    commit: zeocore@1efac999
    check: "grep -n black Makefile -> no output; the gate's formatting step is `ruff format`, not black -- so bumping [tool.black] target-version has zero effect on `make verify`. Confirmed separately that running `black --check --target-version py314 src tests` directly (not part of any gate) would additionally want to reformat 89 files, for reasons beyond the except-clause rewrite (line-wrap/wrapping heuristic changes at py314 vs py313) -- out of scope for a toolchain-config PR and NOT applied; reported here as a finding for a possible separate pass."
    gate: "grep Makefile (gate-membership check); black --check --diff --target-version py314 (direct tool run, not part of any Makefile target)"
  - claim: no-other-pyproject-version-pin-found-off-the-floor
    state: FINDING
    commit: zeocore@b11fd89e
    check: "grep -n 'py3\\|python_version\\|python-version\\|py31' pyproject.toml on trunk -> exactly four hits: line 19 requires-python (>=3.14, correct), line 214 ruff target-version (py313, drifted -- fixed this SOW), line 260 black target-version (py313, drifted -- fixed this SOW), line 264 mypy python_version (3.14, already correct). No fifth pin exists anywhere in the file. .github/workflows/ci.yml and Makefile's PYTHON_VERSION already agreed with the floor before this stream started (per zcs-readme-floor-20260901's prior recon, independently re-confirmed here)."
    gate: "grep -n against zeocore@b11fd89e pyproject.toml"
---

# SOW — zcs-toolchain-floor-drift-20260901 · ruff/black target-version synced to the 3.14 floor · Rev 1 (genesis, shipped)

## Why this stream exists

A prior stream reported, and I independently re-verified on trunk `b11fd89e`,
that `pyproject.toml` disagreed with itself about the Python floor: the 3.14
floor bump (RULING-412/415) landed for `requires-python` and mypy's
`python_version`, but `[tool.ruff]`/`[tool.black]` `target-version` were left
at `py313`. `target-version` tells each tool which language level to assume
for both lint-rule activation and formatter output; pinned low, they silently
ignore floor-era syntax and rewrite/accept code inconsistently with the
interpreter the package actually declares. This is the exact
self-inconsistent-declaration defect family RULING-415 §3c names — and it
survived `tests/test_release_consistency.py`'s six floor-agreement tests
untouched: `grep -c 'target-version'` on that file returned 0 before this
stream. A guard built the same night specifically to catch floor drift had a
hole in exactly the place the drift lived.

## Recon (byte-grounded, before any edit)

On unmodified trunk `b11fd89e`, in an isolated worktree cut from
`origin/main` (never the shared checkout — noted stale by the task brief,
independently avoided here):

```
pyproject.toml:19   requires-python = ">=3.14"
pyproject.toml:214  [tool.ruff] target-version = "py313"      <- DRIFT
pyproject.toml:260  [tool.black] target-version = ["py313"]   <- DRIFT
pyproject.toml:264  [tool.mypy] python_version = "3.14"
```

`grep -n 'py3\|python_version\|python-version\|py31' pyproject.toml` finds
exactly these four lines — no fifth version pin exists anywhere in the file.
`.github/workflows/ci.yml`'s matrix (`["3.14"]`) and the Makefile's
`PYTHON_VERSION := 3.14` already agreed with the floor.

## The fix, and the fork it uncovered

Bumping `[tool.ruff] target-version` and `[tool.black] target-version` to
`py314` is the direct fix. Before applying it I checked what it would
*activate*, per the task's explicit instruction not to bump blind — there is
a comment at pyproject.toml:236 explaining that the prior `py313` bump
activated four pyupgrade rules (UP040/042/046/047), all deferred to an
`ignore` list rather than applied speculatively. I treated that as the
established precedent for how this repo handles a target-version bump
surfacing real-but-out-of-scope findings, and followed it twice over:

1. **`ruff check`'s new finding — UP037.** Scoped to the project's actual
   `select`/`ignore` config (not a bare `--select ALL`, which is noisy and
   not what the gate runs), `--target-version py313` finds only the 3
   pre-existing `E501`s; `--target-version py314` adds 64 `UP037`
   (quoted-annotation) findings across 24 files. All `--fix`-safe, all real
   modernization, all clearly in-family with the four already deferred —
   but 24 files is not "trivial" by the task's own bar. Added `UP037` to the
   existing `ignore = [...]` list with a comment naming the count and
   rationale, same shape as the four it sits next to.

2. **`ruff format`'s own output changed — no ignore mechanism exists for
   this one.** This is the finding the task didn't anticipate and I did not
   expect either: `make verify`'s `[1/8] format-check` stage runs `ruff
   format --check`, and `ruff format`'s target-version-driven style choices
   have **no per-rule opt-out** the way `ruff check`'s `select`/`ignore`
   does — it's one shared `target-version` key for both subsystems. With
   `py314` known, PEP 758 (Python 3.14, parenthesis-free multi-exception
   `except` clauses) is legal, so `ruff format` rewrites every
   `except (A, B):` to `except A, B:`. This is not optional or deferrable:
   leaving it unapplied means `target-version = py314` is true in name but
   `make format-check` goes red immediately, which is worse than the
   original drift (a claim that fails its own gate on the first commit
   after asserting it). I verified the rewrite is semantically inert before
   applying it anywhere — `ast.parse` and direct execution of an isolated
   `except ValueError, AttributeError:` snippet under this repo's Python
   3.14.3 confirmed it is real, accepted, equivalent syntax, not a
   regression — then ran `ruff format src tests`, which touched 22 files
   (plus this SOW's own new test lines needing an unrelated normal
   reflow). Full `make verify` afterward: 2963 passed, 4 skipped, 90.14%
   coverage, all 8 stages green.

   I want to be explicit about why I did not treat this the same as UP037
   (defer, don't apply): there is no deferral knob for the formatter the
   way there is for the linter's `ignore` list. The fork was binary — leave
   `target-version` at the (wrong) `py313` value, or apply the mechanical,
   verified-inert reformat that correcting it requires. Given the task
   named fixing the actual drift as the primary scope, and given the
   reformat is small (22 files, ~40 net lines, one mechanical pattern,
   verified behavior-preserving, not the 64-site/24-file UP037 case), I
   applied it and called it out distinctly in both the PR body and here,
   rather than silently absorbing it into "just a config change" framing.
   This is the one part of the diff that is not toolchain-config-only, and
   a reviewer should look at it as its own thing.

3. **black is not invoked by the gate at all.** `grep -n black Makefile`
   returns nothing — `make verify`'s formatting stage is `ruff format`, not
   `black`. So bumping `[tool.black] target-version` is a pure
   config-correctness fix with zero effect on any gate. I still checked
   what a direct `black --check --target-version py314` would want,
   since the task asked me to report new findings from either tool: 89
   files, for reasons beyond the except-clause change (line-wrap/wrapping
   heuristics differ at py314 vs py313 in this black version). **Not
   applied** — out of scope, non-trivial, and the gate doesn't run black
   regardless. Reported as a finding for a possible separate pass, not
   fixed here.

## What shipped

One commit (`1efac999`) on branch `stream/toolchain-floor-drift-20260901`,
in worktree `/private/tmp/zcs-toolchain-floor-drift-20260901` (fresh
`git worktree add` off `origin/main`, then `make setup` — never the shared
checkout, which the task brief flagged as stale with an editable venv
pointing at old src):

- `pyproject.toml`: `[tool.ruff] target-version` and `[tool.black]
  target-version` both `py313` → `py314`; `UP037` added to `[tool.ruff.lint]
  ignore` with an explanatory comment.
- 22 `src`/`tests` files: mechanical `except (A, B):` → `except A, B:`
  (PEP 758), produced by `ruff format` once `target-version` told it 3.14
  syntax was available — not hand-edited.
- `tests/test_release_consistency.py`: two new tests,
  `test_ruff_target_version_matches_pyproject_floor` and
  `test_black_target_version_matches_pyproject_floor`, both deriving the
  expected `pyNNN` string from the file's existing `_requires_python_floor()`
  helper rather than hardcoding `py314` — the next floor bump will make
  these fail loudly instead of staying silently stale, same failure mode
  this whole stream exists to close.

**Not touched, per hard constraint:** `[project] version` (still `0.6.0`),
`src/zeo_core/__init__.py` (empty diff, confirmed via `git diff --stat`), no
tag created.

## Evidence: RED before, GREEN after (RULING-415 §3c binding — not simulated)

In the isolated worktree, on unmodified trunk `b11fd89e`, before touching
`pyproject.toml`:

```
FAILED test_ruff_target_version_matches_pyproject_floor
  AssertionError: [tool.ruff] target-version is 'py313', but the
  requires-python floor is 3.14 (expected 'py314').
FAILED test_black_target_version_matches_pyproject_floor
  AssertionError: [tool.black] target-version is ['py313'], but the
  requires-python floor is 3.14 (expected ['py314']).
2 failed, 6 deselected
```

After the fix:

```
8 passed in 0.07s
```

Full gate, same worktree, after all edits:

```
make verify
...
2963 passed, 4 skipped, 13 warnings in 45.81s
Required test coverage of 90% reached. Total coverage: 90.14%
✓ verify complete: doctrine gate passes
```

Committed by explicit pathspec (24 named files via `git add`, never `-A` or
`-am` — the org corpus itself had unrelated uncommitted changes visible in
`zeo --locate`'s own output at boot, from `projects/zero-employee/briefs/`,
which this stream never touched or staged). Pushed the branch (never main,
per RULING-007 standing clearance). Opened [PR
#25](https://github.com/zeroemployeeorg/zeocore/pull/25) against `main`.

## Defects found but NOT fixed (circle-of-control discipline)

- **UP037** (64 findings, 24 files) — deferred to `ignore`, same as the four
  it sits next to. `--fix`-safe but out of scope for a toolchain-config PR.
- **black's own reformat want** (89 files under a direct `black
  --target-version py314` run) — not applied; black isn't in the gate at
  all, and the diff is non-trivial and partly unrelated to the
  except-clause change (line-wrap heuristic differences). A future stream
  wanting black actually enforced in the gate, or wanting its output
  reconciled with `ruff format`'s, should treat that as new scope.

## Channel audit

All decisions and findings this session are filed in this SOW and in PR
#25's body — no side-channel decisions. `zeo --inbox` at boot showed zero
open/answered items for this fresh stream. `RULING-292` (never cite a
bypass ruling without reading it) was noted as binding but not triggered —
no gate bypass occurred; every gate ran to its real conclusion. No
ruling-request was needed: the ruff-format fork was real but resolvable by
applying the smaller, verified-inert, clearly-scoped option and reporting
the larger one, rather than a case where two live directions both needed
building before a human could choose.

## Resume pointer

None needed — this chain is closed pending PR review. If review comments
land on PR #25, the next act is a follow-up commit to
`stream/toolchain-floor-drift-20260901` in the same worktree
(`/private/tmp/zcs-toolchain-floor-drift-20260901`, still present as of this
filing), not a new SOW rev unless the scope changes. If UP037 or black's
89-file reformat are ever wanted, that is new scope for a different stream,
not a reopening of this one.
