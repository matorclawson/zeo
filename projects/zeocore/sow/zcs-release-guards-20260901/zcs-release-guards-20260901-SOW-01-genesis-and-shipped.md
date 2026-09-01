---
sow: zcs-release-guards-20260901
n: 1
schema_rev: 17
project: zeocore
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-09-01'
updated: '2026-09-01'
genre: sow
incarnation: 425d5ff6
restaufwand: 0
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/zeocore
work_worktree: /private/tmp/zeocore-release-guards-20260901
requested_by: "operator directive 2026-09-01, relayed via zeocore Master (zcm2); cites RULING-414 and RULING-415"
branch: stream/release-guards-20260901
last_head_sow_repo: 40931bcf0c2d6dcebc00e1274c96aa4762630321
last_head_work_repo: ae1e36e90b1fb913599cc1acfab08011f2fc36aa
last_host: matormini-01.local
issue_first: true
resume_cost: 0
done_when: "PR https://github.com/zeroemployeeorg/zeocore/pull/22 merges to main -- no further act owed by this stream unless review comments land"
next_three_acts: ["none owed -- scope is closed pending Master/zcs1 review at release depth per RULING-415 s2", "if review requests changes, push a follow-up commit to stream/release-guards-20260901", "if a fresh self-consistency gap is found elsewhere (e.g. the ruff/black target-version=py313 vs requires-python>=3.14 gap this stream found but did not fix), file it as a SEPARATE stream rather than absorbing it here"]
ledger:
  - claim: version-agreement-defect-confirmed-live-and-guard-authored
    state: SHIPPED
    commit: zeocore@ae1e36e9
    check: "The guard was run against GENUINELY UNMODIFIED pre-fix trunk, not a simulated desync, per an explicit correction mid-session (a guard never observed failing on the real defect is not known to be a guard). In a throwaway worktree cut from zeocore@6f271337 (never committed), with ONLY the new test copied in (not the fix): `.venv/bin/python -m pytest tests/test_package_init.py -v` -> `AssertionError: assert '0.5.0' == '0.6.0'`, `1 failed, 3 passed`. That worktree was discarded (`git worktree remove --force`) after capturing the red. On the actual fix (src/zeo_core/__init__.py derives __version__ via importlib.metadata.version('zeocore') instead of a hardcoded literal, committed zeocore@9a845fa6), the same test passes: 4 passed. Renamed in a follow-up commit (zeocore@ae1e36e9) to test_package_identity_the_shipped_artifact_must_agree_with_its_own_metadata after confirming `pytest -k version` collects 62 OTHER passing tests on this trunk that test version handling, not identity, and the original name would have been indistinguishable from that population; the new name is absent from `-k version` and discoverable via `-k package_identity`."
    gate: "make verify (full 8-stage gate); targeted pytest runs against both pre-fix (throwaway worktree) and post-fix trees"
  - claim: pypackagenotfounderror-fallback-verified-unreachable-rather-than-assumed
    state: SHIPPED
    commit: zeocore@ae1e36e9
    check: "Operator directive required verifying, not assuming, that a fallback is needed. Confirmed: (1) every documented install path (make install/setup, pip install zeocore, and a bare `pip install -e . --no-deps`) registers importlib.metadata; (2) `import zeo_core` cannot itself succeed without an install having happened, because __init__.py unconditionally imports pydantic-backed submodules a raw sys.path insertion cannot satisfy (reproduced: ModuleNotFoundError: No module named 'pydantic' on a sys.path-only import attempt). Given no real workflow reaches PackageNotFoundError, the except branch raises RuntimeError naming the fix rather than returning a silent placeholder version string, so a genuinely broken environment cannot be mistaken for a real version."
    gate: "none -- direct reproduction of both claims (install-path metadata registration; import-without-install failure), not a project gate"
  - claim: self-consistency-guards-for-the-python-floor-authored-and-a-live-defect-found-and-fixed
    state: SHIPPED
    commit: zeocore@ae1e36e9
    check: "tests/test_release_consistency.py added: 6 tests cross-checking pyproject.toml requires-python against the CI matrix (agreement + floor-is-tested-directly), Makefile's PYTHON_VERSION default, and the stated floor in CONTRIBUTING.md/QUICKSTART.md/README.md. Building test_contributing_guide_states_the_current_floor found a LIVE defect on first run: CONTRIBUTING.md said 'Python 3.13 by default ... the package itself requires 3.13+' while pyproject.toml was already >=3.14 -- pytest failed with `AssertionError: CONTRIBUTING.md does not state the current floor (3.14+) anywhere findable` before the one-line fix. Each of the other three guards independently proven red: CI matrix desynced to [\"3.13\"] -> `AssertionError: assert (3, 13) >= (3, 14)` and `requires-python floor is 3.14, but the CI matrix ['3.13'] never runs it directly`; Makefile PYTHON_VERSION desynced to 3.13 -> `AssertionError: Makefile's PYTHON_VERSION default is '3.13', but pyproject.toml's requires-python floor is '3.14'`. All four restored and reconfirmed green (6 passed) after each break."
    gate: "make verify; targeted pytest runs during each break/restore cycle"
  - claim: make-doctor-keep-going-readiness-check-authored-and-proven
    state: SHIPPED
    commit: zeocore@ae1e36e9
    check: "tools/doctor.sh + `make doctor` target added: 9 checks (Python floor vs pyproject, uv present, venv present, zeo_core importable, dev/lint extras, 6 optional integration extras individually reported, credentials dir, .env) that ALL run regardless of earlier failures (KEEP_GOING by construction -- no check short-circuits the rest) and print each finding's fix beside it. First real run found dev/lint extras genuinely missing in the fresh worktree -- `make doctor` correctly reported 3 real failures (dev tools, mypy, import-linter all missing) and exited 3, alongside a real bug in the import-linter check itself (`python -m importlinter --help` errors because importlinter is a package, not a __main__-runnable module -- caught by dogfooding, fixed to `python -c 'import importlinter'`). After `make install-dev install-lint`, doctor reports all 9 checks passing, exit 0. Independently proven red twice more: a synthetic requires-python of >=3.99 -> `python version too old, checked: python3 --version -> 3.14, floor is 3.99+` while all 8 other checks still ran and reported (not short-circuited); a nonexistent venv path -> `no virtual environment` plus every downstream check correctly cascading to a skipped-with-guidance state rather than crashing. All restored to the real, current, all-green state."
    gate: "make doctor (direct invocation, both broken and restored states)"
  - claim: make-release-check-pretag-gate-authored-and-proven-including-two-operator-amendments
    state: SHIPPED
    commit: zeocore@ae1e36e9
    check: "tools/release-check.sh + `make release-check` target added: version agreement, floor agreement (reuses test_release_consistency.py), a CHANGELOG entry for pyproject.toml's current version, and index availability on real PyPI + TestPyPI. On the CURRENT live trunk state this check HONESTLY reports 1 of 5 failing: `TestPyPI: 0.6.0 is ALREADY PUBLISHED` -- the exact RULING-414 collision, reproduced by the tool itself rather than by hand. The index probe was revised twice against live operator/Master corrections (RULING-415 s3b amendments 1 and 2) and each amendment proven red with FRESH output pasted below, not merely described:\n\n  AMENDMENT 1 (per-index control, asserted not assumed) -- broke by pointing the TestPyPI control at 0.5.0 (never published there, confirmed 404 live): `TestPyPI: cannot verify availability of 0.6.0 (control failed) / checked: control probe: GET https://test.pypi.org/pypi/zeocore/0.5.0/json -> 404 after 3 attempts (expected 200 ...) / fix: ... that is a bug in this script (wrong control per-index) -- fix the control, don't bypass the check.` The check FAILED on the bad control rather than proceeding to a cheerful free/taken answer.\n\n  AMENDMENT 2 (retry-with-backoff, fail-closed INCONCLUSIVE, never silently free/taken) -- broke by pointing the real-PyPI base URL at an unresolvable host: `real PyPI: cannot verify availability of 0.6.0 (control failed) / checked: control probe: GET https://pypi-this-host-does-not-resolve-anywhere.invalid/pypi/zeocore/0.5.0/json -> 000000 after 3 attempts ...`. Wall-clock time for this run was ~6.9s (vs ~1.5s on a clean run), confirming the 3-attempt/2s-4s backoff actually executed rather than failing fast. The check FAILED (exit 2) -- never reported the target as free.\n\n  Both breaks restored; release-check.sh is byte-identical (diffed) to the committed/pushed state after every break/restore cycle."
    gate: "make release-check (direct invocation against live PyPI/TestPyPI, both broken and restored states)"
  - claim: pr-opened-scope-held-version-not-bumped-not-tagged
    state: SHIPPED
    commit: zeocore@ae1e36e9
    check: "git diff --stat zeocore@6f271337..zeocore@ae1e36e9 (= vs origin/main, unchanged throughout): 7 files changed (CONTRIBUTING.md, Makefile, src/zeo_core/__init__.py, tests/test_package_init.py, tests/test_release_consistency.py [new], tools/doctor.sh [new], tools/release-check.sh [new]), 745 insertions, 3 deletions -- no touch to pyproject.toml's version field, no git tag created (`git tag --list` on the worktree shows none added). make verify green (2961 passed, 4 skipped, 90.14% coverage, all 8 gate stages) run in full FOUR times across the session: after the initial four-item build, after the tomllib version-conditional cleanup a live ruff UP036 finding forced, after all release-check.sh index-probe amendments landed, and after the final identity-guard rename/messaging correction. Pass count and coverage identical (2961/4/90.14%) across every run. make verify-full (clean caches + fresh install) was NOT run -- stated, not silently skipped. PR opened: https://github.com/zeroemployeeorg/zeocore/pull/22 (two commits: 9a845fa6 the four-item build, ae1e36e9 the pre-fix-red-evidence + naming correction, both pushed)."
    gate: "make verify; gh pr create; git diff --stat / git tag --list as the scope-boundary check"
open_questions: []
---

# SOW — zcs-release-guards-20260901 · release-identity guards (version agreement, floor self-consistency, doctor, release-check) · Rev 1 (genesis, shipped)

## Why this stream exists

RULING-414 (zeocore org corpus) found, the same evening, that the published
package **misreports its own version**: real PyPI 0.4.0 ships
`zeo_core.__version__ == "0.3.0"`; TestPyPI 0.6.0 shipped `__version__ ==
"0.5.0"`. `src/zeo_core/__init__.py` hardcoded the literal; `pyproject.toml`
disagreed; `grep -rl __version__ tests/` returned zero files. `make verify`'s
eight stages passed over both facts every time, because nothing was watching
the one fact that matters most: does the package know what it is.

The operator's directive, reaffirmed and sharpened twice more mid-session as
RULING-415 landed and was amended: build the version-agreement test (deriving
`__version__` rather than testing a literal beside it), the floor
self-consistency tests, `make doctor`, and `make release-check` -- and **prove
every guard by breaking it and watching it go red**, per RULING-357 §6, which
this stream's own brief called "not optional."

This SOW's stream id predates RULING-415's filing; RULING-415 §2 names the
sequence this PR sits inside ("Guards land -> zcs1 reviews at release depth ->
bump to 0.6.1 -> ..."). This stream is step 1 of that sequence. It does not
perform steps 3-6 (bump, TestPyPI dispatch, install-test, tag) -- those are
explicitly withheld per the operator's hard constraint and RULING-414 §4/§5.

## What shipped (all four items from the brief, in priority order)

**1. The version-agreement test, and the derivation (RULING-415's decision,
not just the brief's preference).** `src/zeo_core/__init__.py` no longer
hardcodes `__version__`; it derives via
`importlib.metadata.version("zeocore")`. The `PackageNotFoundError` branch was
built, then re-examined against the operator's specific instruction not to
paper over a genuinely missing distribution: I verified (not assumed) that
every documented install path registers metadata and that `import zeo_core`
cannot itself succeed without an install having happened (the module
unconditionally imports pydantic-backed submodules). So the branch raises a
`RuntimeError` naming the fix rather than returning a silent version string.
`tests/test_package_init.py::test_package_identity_the_shipped_artifact_must_agree_with_its_own_metadata`
asserts `zeo_core.__version__ == importlib.metadata.version("zeocore")`. Named
deliberately without "version" in it: `pytest -k version` collects 62 OTHER
passing tests on this trunk that exercise version *handling*, and the
original name would have been indistinguishable from that population. Its
red state was captured against genuinely unmodified pre-fix trunk
(`zeocore@6f271337`, throwaway worktree, never committed) rather than only
against a re-broken copy of the fix, per a mid-session correction that a
guard never observed failing on the real defect is not known to be a guard.

**2. Self-consistency tests.** `tests/test_release_consistency.py` checks the
Python floor agrees across `pyproject.toml`'s `requires-python`, the CI
matrix, the Makefile's `PYTHON_VERSION` default, and the floor as stated in
CONTRIBUTING.md/QUICKSTART.md/README.md. Building the CONTRIBUTING.md check
found a real, live instance of exactly the defect class this item targets:
CONTRIBUTING.md was stranded on "Python 3.13... requires 3.13+" after trunk's
floor had already moved to 3.14 (landed in PR #20 earlier the same day). Fixed
as a one-line factual correction alongside the guard that caught it, not
absorbed silently -- called out here and in the PR description as a
found-and-fixed item, distinct from the guard's own authorship.

**3. `make doctor`.** `tools/doctor.sh`, invoked via `make doctor`, runs 9
readiness checks and reports every one regardless of earlier failures
(KEEP_GOING by construction, not a flag) -- Python floor, `uv`, the venv,
`zeo_core` importability, dev/lint tooling, six optional integration extras
(reported individually, absence is informational not fatal), the
platformdirs-computed credentials directory, and `.env`. Each finding prints
its check and its fix side by side, written for a reader who has never
debugged a Python environment. Dogfooding this against the stream's own fresh
worktree found a real bug in the tool itself (the import-linter check invoked
`python -m importlinter --help`, which errors because `importlinter` is a
package, not a `__main__`-runnable module) -- fixed before this counted as
"proven."

**4. `make release-check`.** `tools/release-check.sh`, invoked via `make
release-check`, is the pre-tag gate: version agreement, floor agreement
(reusing item 2's suite rather than re-implementing the parsing), a CHANGELOG
entry for the current `pyproject.toml` version, and whether that version is
already published on real PyPI or TestPyPI. Run against the actual current
trunk state, it **honestly reports today's real blocker** --
`TestPyPI: 0.6.0 is ALREADY PUBLISHED` -- reproducing RULING-414's finding
mechanically rather than by hand. This will read differently once RULING-415's
sequence bumps to 0.6.1 and dispatches cleanly; I did not force it green by
touching the version, per the hard constraint.

## The index-probe design, and why it changed shape twice mid-session

The first version of the index-availability check used a single positive
control per index and a plain two-way branch. Two live corrections arrived
from the operator/Master while I was building (both are now RULING-415 §3b,
amendments 1 and 2):

- **Amendment 1**: a control's *own* status must be asserted (== 200), not
  assumed. A wrongly-chosen control (0.5.0 against TestPyPI, which never
  published it) returns 404 -- indistinguishable in form from a correct "the
  target is free" answer.
- **Amendment 2**: an unexpected, non-{200,404} status must retry with
  backoff before being treated as fatal, and even after retries exhaust it
  must fail **closed** as INCONCLUSIVE -- never silently mapped to either FREE
  or TAKEN. The warrant is a deterministic demonstration (an unresolvable host
  returns curl's `000`; a naive two-way branch types that as a confident wrong
  answer in whichever direction the code happens to be written), not a claim
  about network reliability, which the operator was explicit I should not
  over-build against (no health checks, no connectivity preflights).

Both amendments are implemented in `tools/release-check.sh`'s `probe_with_retry`
and `check_index` functions and both are proven red with **freshly re-run**
output (not merely described) in the ledger entry above and in the session
report. A passing run against a healthy network was explicitly NOT accepted
as evidence for either amendment, per the operator's own framing: it is
consistent with a probe that would also misreport under the failure the
amendment defends against. Only the breakage test distinguishes them, so only
breakage tests are cited as proof.

## Discipline ledger — every gap a gate (or a correction) caught

- **Own worktree, not the shared checkout.** Cut `/private/tmp/zeocore-release-guards-20260901`
  fresh from `origin/main` (`zeocore@6f271337`) via `git worktree add`, per the
  brief's explicit warning that the shared checkout carries another seat's
  local commits.
- **A live ruff finding forced a design correction, not a workaround.**
  `tests/test_release_consistency.py`'s first draft used a
  `sys.version_info >= (3, 11)` guard around `import tomllib` "for tooling
  that might run under an older interpreter" -- `make verify`'s ruff stage
  correctly flagged this as `UP036 Version block is outdated for minimum
  Python version` (repo floor is 3.14, so `tomllib` is unconditionally
  available). Removed the dead branch rather than suppressing the lint --
  a small, free proof-point of item 2's own thesis.
- **Stray `.bak` files from sed-based breakage tests leaked into the
  worktree once** (`cp file file.bak` implied by `sed -i.bak`) and were caught
  by `git status --short` before committing -- moved out via the scratchpad
  rather than `rm`, since `rm` is mechanically denied under this session's
  bypass permissions (confirmed: the deny list holds even in bypass mode, as
  BOOT-SUBAGENT's RUN BYPASSED section states). Paid lesson: prefer `mv` to a
  scratch dir over `rm` for cleanup under this permission model.
- **The operator's PackageNotFoundError instruction was checked, not
  assumed.** Verified directly (raw `sys.path` import attempt fails on
  pydantic before reaching the version line; a bare `pip install -e .
  --no-deps` still registers metadata) before deciding the fallback should
  raise rather than default.
- **Every guard's "proof" is a fresh red, pasted, not a claim of having
  seen one earlier.** Per the operator's explicit correction mid-session: a
  green run against a healthy network is not evidence for a fail-closed
  design, so this SOW and the session report cite only actual breakage
  output, re-run at the point of citing it where the operator asked for
  fresh text.

## Carried forward, found but explicitly not fixed (circle of control)

- **`[tool.ruff.lint]`/`[tool.black]` `target-version = "py313"` vs
  `pyproject.toml`'s `requires-python = ">=3.14"` and `[tool.mypy]
  python_version = "3.14"`.** A live self-consistency gap in the same family
  RULING-413/414 name, found during recon. Not touched: the brief scoped item
  2 to "requires-python vs CI matrix vs README/QUICKSTART," not the
  ruff/black tool config, and `pyproject.toml`'s own comment block documents
  that bumping `target-version` activates four new pyupgrade findings (UP040/
  042/046/047) deliberately deferred to a dedicated follow-up. Reporting only.
- **A global, stray `zeocore==0.5.0` dist-info** was found on this machine's
  pyenv 3.14.3 site-packages, pointing at the SHARED checkout's `src/` via an
  editable install (`/Users/rodbot/code/zeroemployeeorg/zeocore/src` on
  `sys.path`) -- outside any venv, on bare `python3`. Not this stream's to
  fix (environmental, not repo state); flagged because it is exactly the kind
  of confusion a `__version__` disagreement bug thrives in, and a future
  debugging session may otherwise mistake this for a second repo defect.
- **The empty `integrations/database/*` modules** (RULING-414 §6, already
  dispositioned there as carried-not-introduced, a claiming-blocker not a tag
  blocker) -- untouched, out of this stream's scope.
- **zeocore's branch-protection ruleset still names a version-bearing
  required context (`verify (py3.14)`)**, per RULING-413/415 §5 -- still open,
  unassigned, not this stream's scope (repo settings, not code).

## Channel audit

All decisions and ruling-requests this session are filed in the SOW chain and
the PR description: yes. Three live operator/Master corrections arrived as
chat messages mid-session (the version-derivation ruling, the index-probe
amendment 1, the index-probe amendment 2) and are recorded here, in the PR
description, and reflected in `tools/release-check.sh`'s own inline
commentary citing RULING-415 §3b by name -- no decision was actioned without
a durable trace beyond the chat transcript.

## Resume pointer

Scope is closed pending review. `done_when` above names the merge of PR #22
as the stopping condition. If review requests changes: push a follow-up
commit to `stream/release-guards-20260901` (do not open a second PR). If a
fresh self-consistency gap is found (e.g. the ruff/black `target-version`
item above), file it as its own stream -- this SOW's `work_repo` is
single-scoped to the four items in the original brief and should stay that
way (one work_repo, one falsifiable scope, per BOOT-SUBAGENT §4).
