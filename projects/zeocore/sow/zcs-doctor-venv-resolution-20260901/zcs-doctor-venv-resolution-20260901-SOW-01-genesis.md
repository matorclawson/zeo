---
sow: zcs-doctor-venv-resolution-20260901
n: 1
schema_rev: 17
project: zeocore
status: SHIPPED
lifecycle: DECISION-RECORD
created: '2026-09-01'
updated: '2026-09-01'
genre: sow
incarnation: ff68365e
restaufwand: 0
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/zeocore
work_worktree: /private/tmp/zcs-doctor-venv-20260901
requested_by: "operator directive 2026-09-01 (live-demo urgency escalation), org/projects/zeocore/ruling/RULING-415 s3e"
branch: stream/doctor-venv-resolution-20260901
last_head_sow_repo: 9d06424979d645010136497742bed78e9f92f0c9
last_head_work_repo: 608ba24e
last_host: matormini-01.local
issue_first: true
resume_cost: 0
done_when: "PR https://github.com/zeroemployeeorg/zeocore/pull/26 merges to main -- no further act owed unless review requests changes"
next_three_acts: ["none owed -- scope is closed pending Master/PR review", "if review requests changes, push a follow-up commit to stream/doctor-venv-resolution-20260901", "the tools/release-check.sh sibling defect (same VENV_PYTHON hardcoding, same location bug) is reported below but NOT this stream's scope -- a concurrent stream owns that file"]
ledger:
  - claim: doctor-sh-blind-to-non-default-venv-reproduced-on-unmodified-trunk
    state: FINDING
    commit: zeocore@b11fd89e
    check: "bash tools/doctor.sh <repo> <repo>/.venv/bin/python .venv with VIRTUAL_ENV=/private/tmp/elsewhere-venv exported (a fully working venv with zeocore + all dev/lint extras installed) and no project .venv/ present -> '✗ no virtual environment', 'checked: test -x <repo>/.venv/bin/python', plus 5 of 7 checks printing 'skipped — no venv yet' (zeo_core import, dev/lint tooling, integration extras, credentials directory), exit code 1. Reproduces the exact defect report byte-for-byte on trunk b11fd89e, no simulation needed -- the working venv existed, doctor never looked at it."
    gate: "direct invocation of the real tools/doctor.sh on unmodified trunk, output captured verbatim"
  - claim: venv-resolution-order-added-VIRTUAL_ENV-then-CONDA_PREFIX-then-venv-shaped-PATH-python3-then-project-.venv-fallback
    state: SHIPPED
    commit: zeocore@608ba24e
    check: "Same RED scenario (VIRTUAL_ENV set, no project .venv/) against the FIXED script: 'virtual environment found (NOT .venv/ -- see note)', explicit warn naming which env var resolved it and which interpreter is being diagnosed, then zeo_core import/dev-lint-tooling/extras/credentials-dir checks all RUN (not skipped) and pass -- '10 checks passed', exit 0. CONDA_PREFIX path verified the same way (elsewhere-venv exported via CONDA_PREFIX instead of VIRTUAL_ENV -- same result). Stale/dead VIRTUAL_ENV (pointing at a deleted dir) verified to fall through cleanly to the project .venv/ rather than fail through -- 'virtual environment found at .venv/', no spurious warning."
    gate: "direct invocation of the fixed tools/doctor.sh under three constructed scenarios, output captured verbatim; see prose for full transcripts"
  - claim: default-.venv-only-layout-unbroken-by-the-fix
    state: SHIPPED
    commit: zeocore@608ba24e
    check: "No VIRTUAL_ENV/CONDA_PREFIX active, project .venv/ present (the pre-existing default layout, unchanged code path): 'virtual environment found at .venv/', no non-default-environment warning, '9 checks passed' -- identical shape to pre-fix output for this scenario. True-negative case (no venv anywhere, neither active nor at .venv/) still correctly reports '✗ no virtual environment' and still correctly skips the 4 downstream checks with 'skipped — no venv yet' -- resolution never manufactures a venv that does not exist."
    gate: "direct invocation of the fixed tools/doctor.sh under both scenarios, output captured verbatim"
  - claim: regression-suite-shells-out-to-real-doctor.sh-against-real-disposable-venvs-mutation-verified
    state: SHIPPED
    commit: zeocore@608ba24e
    check: "tests/test_tools_scripts/test_doctor_venv_resolution.py (zeocore repo) -- 6 tests, subprocess.run against the real tools/doctor.sh, real venvs built via stdlib venv.EnvBuilder(with_pip=False) (near-instant, no network, no pip installs needed since only interpreter-presence + pyvenv.cfg-shape matter to the resolution step under test). MUTATION-VERIFIED: `git stash` the fix and re-run -> 2 of 6 tests (the VIRTUAL_ENV-elsewhere and CONDA_PREFIX scenarios) correctly go RED against unmodified trunk; the other 4 (default layout, stale-VIRTUAL_ENV fallback, true-negative, sanity) stay green since that behavior was never broken. Fix restored, all 6 green again. `make verify` full gate green on the branch: 2967 passed, 4 skipped, 90.14% coverage, format-check/ruff/mypy-strict/import-linter/hygiene-check/hygiene-secrets all pass."
    gate: "make verify"
  - claim: release-check.sh-carries-the-identical-defect-at-the-identical-location-reported-not-fixed
    state: FINDING
    commit: zeocore@b11fd89e
    check: "grep -n VENV_PYTHON tools/release-check.sh: line 15 receives VENV_PYTHON as a raw positional arg from the Makefile's $(PYTHON) = $(REPO_ROOT)/$(VENV_NAME)/bin/python (same hardcoding doctor.sh had); lines 59/74/84/94 gate on '[ -x \"$VENV_PYTHON\" ]' with the identical 'no virtual environment to check against' failure mode. NOT fixed in this stream: scope explicitly reserved tools/doctor.sh only, and a concurrent stream is editing tools/release-check.sh (confirmed: commit 788c2cd3 landed on trunk mid-session touching that exact file) -- fixing it here would collide."
    gate: "none — direct grep/read of tools/release-check.sh on trunk, a recon finding with no behavioral check applicable (the defect is not exercised, only located)"
---

# SOW — zcs-doctor-venv-resolution-20260901 · doctor.sh venv-resolution fix · Rev 1 (genesis, shipped)

## Why this stream exists

A live demo with a room of students cloning, installing, and pasting real
credentials was scheduled for the next day. The Sparring seat measured
`tools/doctor.sh` reporting `✗ no virtual environment` and skipping 5 of 7
checks on a machine that had a perfectly good virtual environment active —
just not at the project's own `.venv/`. Students using `~/.virtualenvs`,
conda, direnv, or `uv venv --path` would be told they have no environment
while their real problem (if any) goes undiagnosed. The diagnostic tool was
exhibiting the exact failure it exists to catch: a confident report derived
from looking in exactly one place.

Scope was deliberately narrow and stated as such: fix venv resolution in
`tools/doctor.sh` only, make the five gated downstream checks actually run
once a venv is found by any route, and — more important than the fix
itself per the task brief — make doctor say plainly when it is diagnosing
an environment that is not the project's default `.venv/`, so a student
never gets a silent "everything is fine" about the wrong interpreter.

Context: `RULING-415` s3e (this corpus, `projects/zeocore/ruling/`) records
this as a LOCATION bug, explicitly separated from a second MODEL bug in the
same script (extras marked "absence is fine" though missing extras break
test collection) — that second gap was named out of scope and not touched.

## What shipped

**The defect, reproduced on unmodified trunk (`b11fd89e`) before touching
anything:**

```
$ export VIRTUAL_ENV=/private/tmp/elsewhere-venv   # fully working venv, zeocore installed
$ export PATH="/private/tmp/elsewhere-venv/bin:$PATH"
$ bash tools/doctor.sh "$(pwd)" "$(pwd)/.venv/bin/python" ".venv"   # no project .venv/ present
  ✗ no virtual environment
      checked: test -x /private/tmp/zcs-doctor-venv-20260901/.venv/bin/python
  ! zeo_core import            skipped — no venv yet
  ! dev/lint tooling           skipped — no venv yet
  ! credentials directory      skipped — no venv yet
  ✗ 1 of 7 checks failed.
```

Byte-for-byte the reported shape: one wrong finding, four checks silently
skipped (extras section also prints "skipped — no venv yet"), on a machine
that was actually fine.

**The fix (`tools/doctor.sh`, step 0 — new, inserted before any check
runs):** resolve the effective venv python in this order, first match
wins: `$VIRTUAL_ENV` → `$CONDA_PREFIX` → a `python3` on `PATH` that is
venv-shaped (has a sibling `pyvenv.cfg`, distinguishing it from a bare
system/pyenv interpreter) → the project's `.venv/` (unchanged default,
never removed). Whichever source wins becomes `VENV_PYTHON`, which every
existing downstream check already consumed unmodified — so checks 4
through 7 (zeo_core import, dev/lint tooling, integration extras,
credentials directory) automatically stop skipping once ANY route finds a
venv, with zero further code changes needed in those checks.

Check 3 (venv-present) now reports which source resolved it, and —
because the brief was explicit that this matters more than the fix
itself — prints an unconditional, unmissable note whenever the resolved
environment is not the project's own `.venv/`: which interpreter, which
env var named it, and what to do if that's not the environment the reader
meant to check. This is not buried in a success path; it fires every time
a non-default environment is used, pass or fail.

**After the fix, same RED scenario:**

```
  ✓ virtual environment found (NOT .venv/ -- see note)
  ! diagnosing a non-default environment
      checked: resolved via $VIRTUAL_ENV (/private/tmp/elsewhere-venv)
      note:    doctor is reporting on /private/tmp/elsewhere-venv/bin/python, which is NOT
               this project's .venv/. Every check below is about THIS interpreter. ...
  ✓ zeo_core imports cleanly from the active environment (/private/tmp/elsewhere-venv/bin/python)
  ✓ dev tools installed (pytest, ruff importable)
  ✓ mypy installed
  ✓ import-linter installed (architecture gate)
    ✓ gmail / notion / pandoc / llms / bluesky / jupytext
  ✓ All 10 checks passed. This machine is ready.
```

**Default layout, proven unbroken (no `VIRTUAL_ENV`/`CONDA_PREFIX`, project
`.venv/` present — the pre-existing, never-touched code path):**

```
  ✓ virtual environment found at .venv/
  ✓ zeo_core imports cleanly from .venv/
  ...
  ✓ All 9 checks passed. This machine is ready.
```

Identical shape to pre-fix output for this scenario — the `.venv/`
fallback was never removed, only demoted to last resort.

**True-negative case, proven still correctly fails** (no venv anywhere,
neither active nor at `.venv/`): `✗ no virtual environment`, checked-line
now names all four things it looked for
(`$VIRTUAL_ENV`/`$CONDA_PREFIX`/`python3` on PATH/the project path), and
the four downstream checks still correctly print `skipped — no venv yet`.
Resolution never manufactures a venv that does not exist.

**`CONDA_PREFIX` and a stale/dead `VIRTUAL_ENV`** were also verified by
hand (transcripts in the ledger's `check:` fields): conda's signal is
honoured the same way `VIRTUAL_ENV` is, and a `VIRTUAL_ENV` pointing at a
deleted directory correctly falls through to `.venv/` rather than failing
through to "no environment."

## The test seam, and how it was mutation-verified

No existing test harness in this repo exercises `tools/*.sh` at all — no
bats, no subprocess-wrapper tests, nothing (`git grep` across `tests/`
confirmed this before writing anything). The closest and most honest
precedent found was `tests/test_config/test_gitignore_secrets.py`, which
states its own discipline plainly: "these tests shell out to the real git
... exactly as verification was done by hand." I followed the identical
pattern rather than inventing a new one: `tests/test_tools_scripts/
test_doctor_venv_resolution.py` shells out to the real `tools/doctor.sh`
via `subprocess.run` against real, disposable venvs built with the stdlib
`venv.EnvBuilder(with_pip=False)` (near-instant, no network — only
interpreter presence and `pyvenv.cfg` shape matter to the resolution logic
under test, so a full package install per test case would be waste, not
rigor).

Six tests: sanity (script exists), default-layout unbroken, the two
regression scenarios (`VIRTUAL_ENV` elsewhere / `CONDA_PREFIX`), the
stale-env fallback, and the true-negative case.

**Mutation proof, not just "passes after the fix" (the hard constraint
this corpus names explicitly):** ran the suite against unmodified trunk by
`git stash`-ing the fix. 2 of 6 tests went RED — exactly the two
regression scenarios the fix addresses — while the other 4 stayed green,
because default-layout, stale-env-fallback, true-negative, and the sanity
check describe behavior that was never broken and should never have been
expected to fail. Restored the fix; all 6 green again. This is the
falsifiability check: a test suite that cannot fail on the unfixed code
proves nothing.

One incidental correction made along the way: my first test-fixture draft
built its "clean" subprocess environment from `os.environ` without
scrubbing `PATH` of the test runner's OWN active venv `bin/` directory —
since I ran the test suite from inside an activated dev venv, doctor's
`python3`-on-`PATH` fallback picked up my OWN venv as a false "non-default
environment found," producing a spurious pass with the wrong assertion
message. Caught by reading the actual failure output rather than trusting
green, fixed by scrubbing the active venv's `bin/` entry from the
constructed `PATH` in the test fixture. Named here as a self-correction,
not smoothed over.

**`make verify` full gate**, run in a dedicated `git worktree` cut from
`origin/main` via `make setup` (the shared checkout was known-stale per
task brief and not used): format-check, ruff lint, mypy --strict,
import-linter, hygiene-check, hygiene-secrets, and the full suite all
green — 2967 passed, 4 skipped, 90.14% coverage (gate floor is 90%).

## Constraints honoured

- **Own worktree, `make setup`, not the shared stale checkout** —
  `/private/tmp/zcs-doctor-venv-20260901`, cut from `origin/main`
  (`b11fd89e` at fork time; rebased cleanly onto `788c2cd3` once a
  concurrent commit landed mid-session, no conflicts — that commit touched
  `tests/test_package_init.py` and `tools/release-check.sh`, neither
  overlapping this stream's files).
- **Branch `stream/doctor-venv-resolution-20260901`**, never pushed to
  main directly.
- **Version/tag untouched** — `pyproject.toml` and
  `src/zeo_core/__init__.py` unchanged, confirmed by `git diff --stat`
  against both before and after the rebase.
- **Only `tools/doctor.sh` touched, plus tests** — `tools/release-check.sh`
  was NOT edited despite carrying the identical defect (see the FINDING
  ledger entry and the section below); that file belongs to a concurrent
  stream and did in fact receive an unrelated landed change
  (`788c2cd3`) during this session, confirming the collision risk was
  real, not hypothetical.

## Found but not fixed: `tools/release-check.sh` carries the identical defect

`tools/release-check.sh` line 15 receives `VENV_PYTHON` as a raw
positional argument from the same Makefile-hardcoded
`$(REPO_ROOT)/$(VENV_NAME)/bin/python`, and lines 59/74/84/94 gate on the
identical `[ -x "$VENV_PYTHON" ]` test with the identical
"no virtual environment to check against" failure mode. This is the exact
same LOCATION bug, in the exact same place a concurrent stream would need
to touch. Reported here per the task's explicit instruction (report, do
not fix — collision risk), not fixed. A future stream fixing this should
be able to lift the same resolution-order pattern (step 0 in the fixed
`doctor.sh`) nearly verbatim.

## Deliverables

- PR (zeocore, code): https://github.com/zeroemployeeorg/zeocore/pull/26
  — branch `stream/doctor-venv-resolution-20260901`, commit `608ba24e`.
- This SOW (org corpus): genesis + closeout in one filing, since the scope
  was small enough to complete and verify in a single session with no
  open questions.

## Channel audit

All decisions and findings from this session are filed in this SOW; no
ruling-request was needed (no fork requiring Master/Sparring judgment
arose — the fix direction was unambiguous from the task's own stated
resolution order). No separate chat-only decision exists outside this
record.
