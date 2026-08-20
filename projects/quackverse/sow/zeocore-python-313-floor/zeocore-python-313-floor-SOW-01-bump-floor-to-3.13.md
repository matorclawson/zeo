---
sow: zeocore-python-313-floor
n: 1
schema_rev: 17
incarnation: c532ecbd
project: quackverse
created: 2026-08-20
updated: 2026-08-20
status: SHIPPED
lifecycle: DECISION-RECORD
resolved_by: null
issue_first: true
requested_by: "operator directive, this session: bump zeocore's Python floor
  to 3.13, citing RULING-323 (projects/quackverse/ruling/RULING-323-*.md) SS3
  Defect B as the concrete motivating gap -- the `ffmpeg` extra (wrapping the
  org's own ffmpeg-zeo package) requires Python>=3.12 and cannot install at
  all on zeocore's then-current >=3.10 floor. Operator also directed
  independent verification of Python 3.10's real EOL status rather than a
  stated date, and a report (not a fix) on RULING-323's own un-decided
  zeocore-extraction-DESIGN-01-python-version-floor.md fork, which this
  filing effectively decides (see SS2 below) by going further than either of
  that design doc's two options."
work_repo: zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore
branch: main
last_host: rodbot
last_head_work_repo: 7adb864b
done_when: |
  requires-python = ">=3.13" in pyproject.toml; classifiers/ruff/black
  target-version/mypy python_version all agree at 3.13; CI matrix, README,
  CONTRIBUTING.md, GET-STARTED.md consistent with the new floor; `make
  verify` run against .venv313 with every extra (including mcp/mcp-dev,
  confirmed still absent from `all`) installed explicitly, real pass/fail
  reported. ACHIEVED this session -- see ledger. NOT achieved: origin/main's
  own CI (the real, un-doctored environment) still red on the single
  remaining leg, for a distinct, already-ruled-on, out-of-scope reason (SS4).
restaufwand: |
  0 for the chartered scope (floor bump, every doctrine-file consistency
  point, full local gate run, compat-break survey). 1 unit of real,
  identified, deliberately NOT-fixed work carried forward: RULING-323 SS3
  Defect B's second half (`install-all`'s extras list omitting mcp/mcp-dev)
  is now, after this bump, CI's ONLY remaining red cause on origin/main --
  confirmed live in run 32360348613 (SS4). Explicitly named for Master to
  decide whether to fold into a fast-follow or spin a dedicated pickup citing
  RULING-323 SS3 directly; not absorbed here because RULING-323 SS5 states
  plainly "Does not charter a fix for Defect A or Defect B -- naming only,"
  and this stream's own charter is the floor bump, not Defect B's Makefile
  half.
ledger:
  - claim: python-310-eol-verified-not-assumed
    state: SHIPPED
    commit: n/a (verification only, no code)
    check: "WebFetch on https://devguide.python.org/versions/ (the canonical
      source, not a stale training-data date): Python 3.10 has been in
      security-only status since October 2023 and reaches full end-of-life
      October 2026 -- about two months from this filing's own date
      (2026-08-20). 3.11 EOL 2027-10, 3.12 EOL 2028-10, 3.13 EOL 2029-10
      (bugfix status). The operator's loose framing (\"nearing EOL\") is
      accurate, not hyperbole: 3.10 is inside its final support window, not
      merely aging."
    gate: "none -- real-source lookup, not a code gate"
  - claim: requires-python-and-every-declared-floor-consistent-at-3.13
    state: SHIPPED
    commit: zeocore@7adb864b
    check: "grep -n 'requires-python\\|Programming Language :: Python\\|target-version\\|python_version' pyproject.toml -> requires-python='>=3.13',
      single classifier 'Python :: 3.13', ruff target-version='py313', black
      target-version=['py313'], mypy python_version='3.13'. CI matrix
      (.github/workflows/ci.yml) trimmed from
      [\"3.10\",\"3.11\",\"3.12\",\"3.13\"] to [\"3.13\"]. README.md/
      CONTRIBUTING.md/GET-STARTED.md prose all say 3.13, not 3.10, checked by
      direct grep after edit."
    gate: "grep across pyproject.toml, ci.yml, README.md, CONTRIBUTING.md,
      GET-STARTED.md -- zero remaining '3.10'/'3.11'/'3.12' floor statements"
  - claim: no-version-conditional-shims-existed-to-remove
    state: SHIPPED
    commit: n/a (negative finding, no code to remove)
    check: "grep -rn 'sys.version_info\\|typing_extensions' src/ -> EMPTY,
      both patterns, confirmed before touching any src file. Every
      TYPE_CHECKING usage found (10 files) is the standard circular-import
      guard pattern (type-only imports), unrelated to Python-version
      compatibility -- left untouched per the explicit instruction not to do
      a speculative wide cleanup."
    gate: "grep -rn 'sys.version_info' src/ && grep -rln 'typing_extensions'
      src/ -> both empty"
  - claim: ffmpeg-and-mcp-extras-install-and-gate-clean-on-.venv313
    state: SHIPPED
    commit: zeocore@7adb864b
    check: "uv pip install -e '.[gmail,notion,google,drive,pandoc,llms,
      github,http,ffmpeg,jupytext,mcp,mcp-dev,dev,lint]' --python
      .venv313/bin/python3 -> 'Resolved 117 packages', zero conflicts,
      confirming mcp/mcp-dev remain OUTSIDE the `all` extra (RULING-323 SS3
      re-verified, not assumed). make verify (PYTHON=.venv313/bin/python)
      then run to completion: [1/8] format-check PASS, [2/8] ruff lint PASS
      (after the pyupgrade-ignore addition, see next ledger entry), [3/8]
      mypy --strict PASS (481 source files, zero errors -- this is the exact
      leg that fails in CI without mcp/mcp-dev installed, SS4), [4/8]
      arch-check PASS, [5/8] hygiene-check PASS, [6/8] hygiene-secrets PASS,
      [7/8] plugin-boundary PASS, [8/8] tests: 2344 passed, 4 skipped, 1
      FAILED (test_configure_logger_attaches_real_file_handler --
      RULING-323 Defect A, reproduced a fifth time, passes in isolation
      0.09s, confirmed pre-existing and out of this stream's scope).
      Coverage 90.19% (floor 90%, required-coverage check itself PASSED)."
    gate: "make verify (full doctrine gate, PYTHON=.venv313/bin/python)"
  - claim: py313-ruff-modernization-rules-scoped-out-not-silently-dropped
    state: SHIPPED
    commit: zeocore@7adb864b
    check: "target-version=py313 activated UP040/042/046/047 (PEP 695 type
      aliases, StrEnum, PEP 695 generic syntax) across 10 files, 25 findings,
      none --fix-safe (semantic rewrites). The two genuinely no-op-safe
      categories (UP017 datetime.UTC, UP043 Generator default-arg removal)
      were applied via ruff --fix, 13 files. The 4 semantic-rewrite rule
      codes are explicitly ignored in pyproject.toml's [tool.ruff.lint] with
      a dated rationale comment naming them as deferred modernization, not a
      compatibility shim and not silently uncaught -- grep for 'UP040' in
      pyproject.toml finds the ignore line and its comment."
    gate: "ruff check src tests (0 errors after the ignore addition, verified
      as part of the full make verify run above)"
  - claim: compat-break-survey-of-consuming-repos-reported-not-fixed
    state: SHIPPED
    commit: n/a (survey only, no consumer repo touched)
    check: "grep requires-python across every zeocore-examples* sibling and
      every ducktyper-ai app -- see SS5 below for the full table. Six
      zeocore-examples apps (metrics_tracker + data_cleaning x3 repos) at
      >=3.10, quackresearch at >=3.10, quackvideo and quackdistro at >=3.12:
      all now incompatible with zeocore's new >=3.13 floor once they
      actually pin/upgrade to a post-bump zeocore release. quackimage,
      quacktutorial, quackslides already >=3.13, unaffected. None of these
      repos were modified -- reported for Master/operator to decide whether
      a compat-break ruling is needed."
    gate: "none -- grep survey, no code gate applicable"
  - claim: venv311-venv312-left-in-place-decision-justified
    state: SHIPPED
    commit: n/a (no-op decision, no code)
    check: "git status --porcelain --ignored=matching -- .venv311 .venv312 ->
      both '!!' (git-ignored via each venv's own generated .gitignore, not
      the repo's top-level one, per the sdist-exclude comment already in
      pyproject.toml). Not referenced by Makefile, README, CONTRIBUTING, or
      GET-STARTED (grepped, confirmed empty before this session's edits).
      CI matrix no longer exercises 3.11/3.12 (trimmed to 3.13-only above),
      so no live CI-compat-testing reason to keep them either. Kept anyway:
      deleting local untracked directories is outside git's scope and this
      stream's tool access (rm is denied under bypass per the run's own
      permission mechanism) -- an operator housekeeping call, not a
      CI-policy judgment call this stream should make by proxy."
    gate: "none -- filesystem/permission-boundary finding, not a code gate"
  - claim: ci-red-for-a-distinct-already-ruled-on-reason-confirmed-live-not-caused-by-this-bump
    state: FINDING
    commit: zeocore@7adb864b
    check: "gh run view 32360348613 (origin/main's real CI, triggered by
      this commit's push, not a local approximation): conclusion=failure.
      Job log: [1/8] format-check PASS, [2/8] ruff lint PASS, [3/8] mypy
      FAILS -- 'Cannot find implementation or library stub for module named
      mcp.server' / 'mcp' -- because Makefile's install-all target (line
      108) still reads 'gmail,notion,google,drive,pandoc,llms,github,http,
      ffmpeg,jupytext' with no mcp/mcp-dev, exactly RULING-323 SS3's own
      second Defect-B finding, re-confirmed live and unchanged by this
      commit. Pre-bump CI (runs 32358817053 etc, checked before this
      session's push) was ALSO red on all four legs for the SAME underlying
      Defect B (3.10/3.11 unsatisfiable ffmpeg-zeo resolution; 3.12/3.13
      missing mcp stubs) -- this bump fixes the 3.10/3.11 half (floor now
      matches ffmpeg-zeo's own >=3.12 requirement) and removes the
      no-longer-relevant 3.11/3.12 legs from the matrix entirely, but does
      NOT touch install-all's extras list, so the one remaining 3.13 leg
      inherits the half of Defect B this stream was not chartered to fix
      (RULING-323 SS5: 'Does not charter a fix for Defect A or Defect B --
      naming only')."
    gate: "gh run view 32360348613 --repo zeroemployeeorg/zeocore (real CI,
      not a local proxy)"
---

# zeocore-python-313-floor-SOW-01 — floor bumped to 3.13, RULING-323 Defect B's ffmpeg half closed, its install-all half surfaced live and left for Master

## 0 — why this filing exists, and what it closes

The operator directed a Python-floor bump on zeocore from `>=3.10` to `>=3.13`, citing
RULING-323 SS3 Defect B directly: the `ffmpeg` extra (wrapping the org's own `ffmpeg-zeo`
package) requires Python>=3.12 and cannot install on zeocore's own declared minimum-supported
interpreter. This filing closes that half of Defect B and, as a side effect, effectively
DECIDES `zeocore-extraction-DESIGN-01-python-version-floor.md` (status `OPEN`, `decided_into:
null` as of this session) -- that design doc forked between keeping `>=3.10` and moving to
`>=3.11`, explicitly declining to evaluate `>=3.12` as "more aggressive... not evidenced
here." This filing goes further still, to `>=3.13`, on different and stronger grounds than
either of that doc's two options considered: not CI-cost or EOL timing alone, but a concrete,
already-shipped integration (`ffmpeg`) that is structurally unusable below 3.12, plus
`mcp`'s own real floor also effectively requiring the newest available interpreter for a
clean gate. I am not marking that DESIGN doc `DECIDED` myself -- that is Master's call, not
a stream's -- but naming here that this filing is the fact pattern that would decide it, so
Master can close it with a one-line `decided_into:` pointing at this SOW rather than
rediscovering the connection.

## 1 — the EOL verification (operator explicitly required a real source, not a memory)

Checked directly against `devguide.python.org/versions/`, not recalled: **Python 3.10 has
been in security-only support since October 2023 and reaches its own full end-of-life in
October 2026** -- about two months from this filing's date (2026-08-20). 3.11 EOL is
2027-10, 3.12 is 2028-10, 3.13 is 2029-10 (currently bugfix status, the youngest of the
four). The operator's loose "nearing EOL" framing holds up under a real check: 3.10 is not
merely aging, it is inside its own final two-year support window as stated.

## 2 — what changed, file by file (`zeocore@7adb864b`, pushed to `origin/main`)

- **`pyproject.toml`**: `requires-python` `>=3.10` -> `>=3.13`; classifiers trimmed to the
  single `Python :: 3.13` line; `[tool.ruff] target-version` `py310` -> `py313`;
  `[tool.black] target-version` `["py310","py311","py312","py313"]` -> `["py313"]`;
  `[tool.mypy] python_version` `"3.10"` -> `"3.13"`.
- **`.github/workflows/ci.yml`**: matrix `["3.10","3.11","3.12","3.13"]` -> `["3.13"]`. Not a
  cost-cutting choice made lightly -- see SS4, the dropped legs could not pass regardless of
  this bump (3.10/3.11 fail `install-all`'s ffmpeg-zeo resolution outright; keeping them past
  the floor bump would test versions the package no longer claims to support).
- **`README.md` / `CONTRIBUTING.md` / `GET-STARTED.md`**: prose updated to state 3.13, not
  3.10, consistently. The PyPI-versions shield badge in README.md was left untouched
  deliberately -- it is a dynamic `img.shields.io/pypi/pyversions` badge sourced from PyPI's
  own published metadata, not static text, and will self-update once a 3.13-floor release
  publishes.
- **13 source/test files**: two purely mechanical, zero-semantic-risk `ruff --fix` categories
  now newly available at `target-version=py313` -- `UP017` (`datetime.timezone.utc` ->
  `datetime.UTC` alias) and `UP043` (`Generator[X, None, None]` -> `Generator[X]`, a pure
  syntax no-op). Applied directly, verified by the full gate re-run afterward.
- **`pyproject.toml`'s `[tool.ruff.lint]`**: added `ignore = ["UP040", "UP042", "UP046",
  "UP047"]` with a dated, named-rationale comment. These four rules also newly activated at
  `py313` but recommend semantic rewrites (StrEnum in place of `class X(str, Enum)`, PEP 695
  `type`/generic-parameter syntax) across 10 files -- real modernization opportunities, not
  compatibility debt, and explicitly the *opposite* direction of what a floor bump removes.
  None are `--fix`-safe. Applying 25 findings across 10 files unreviewed would have been the
  "speculative wide cleanup" the task explicitly told me not to do; ignoring them silently
  without a comment would have hidden real, findable follow-up work. This is the narrow
  middle: named, scoped out, grep-discoverable, not applied.
- **Step 3 (version-conditional shims) was a verified no-op**: `grep -rn
  'sys.version_info' src/` and `grep -rln 'typing_extensions' src/` both returned empty
  before I touched anything. Every `TYPE_CHECKING` usage in `src/` (10 files) is the ordinary
  circular-import-avoidance pattern, unrelated to Python-version support, and left alone.

## 3 — the full local gate, `.venv313`, every extra installed explicitly

Installed via `uv pip install -e ".[gmail,notion,google,drive,pandoc,llms,github,http,ffmpeg,
jupytext,mcp,mcp-dev,dev,lint]"` against `.venv313/bin/python3` (Python 3.13.7) -- not
`make install-all` alone, because RULING-323 SS3 already found, and this session
re-confirmed, that `mcp`/`mcp-dev` are folded into neither the `all` extra nor
`install-all`'s explicit extras list. Resolved 117 packages, zero conflicts -- `ffmpeg-zeo`
(>=3.12 floor) and `mcp` both installed cleanly at 3.13, the exact combination that was
structurally impossible at the old 3.10 floor.

`make verify` (`PYTHON=.venv313/bin/python`) then ran to completion:

| step | result |
|---|---|
| 1/8 format-check | PASS |
| 2/8 ruff lint | PASS (after the SS2 ignore addition) |
| 3/8 mypy --strict | PASS -- 481 source files, zero errors. This is the exact check that fails in real CI without mcp/mcp-dev installed (SS4) -- passing here proves the floor bump plus the right extras is a real fix at the layer this stream owns. |
| 4/8 arch-check | PASS |
| 5/8 hygiene-check | PASS |
| 6/8 hygiene-secrets | PASS |
| 7/8 plugin-boundary | PASS |
| 8/8 tests+coverage | 2344 passed, 4 skipped, 1 FAILED, coverage 90.19% (floor 90%, itself passed) |

The one test failure, `test_core/test_logging/test_config.py::TestConfigureLoggerFileHandler
::test_configure_logger_attaches_real_file_handler`, is RULING-323 Defect A verbatim --
independently re-reproduced here on Python 3.13.7 in full-suite context, and independently
re-confirmed to PASS in complete isolation (`pytest <nodeid>` alone -> `1 passed in 0.09s`).
This is now the fifth independent reproduction of this exact defect across this and prior
sessions (RULING-323 counted four). Not fixed here -- outside this stream's charter, and
RULING-323 SS5 states plainly it was named, not chartered, for a fix.

## 4 — real CI is still red, for a DIFFERENT, already-named reason (read before assuming this SOW is incomplete)

`git push origin main` landed `7adb864b` and triggered CI run
`32360348613` (https://github.com/zeroemployeeorg/zeocore/actions/runs/32360348613).
**Conclusion: failure.** This is not a regression from this stream's work -- it is the other
half of RULING-323 SS3 Defect B, confirmed live both before and after this commit:

- **Before this commit** (runs `32358817053`/`32358632189`/`32358326214`, checked directly
  via `gh run view --log-failed`, not assumed): all four matrix legs were already red.
  3.10/3.11 failed at `make setup` -- `uv` resolver: "Because ffmpeg-zeo==0.1.0 depends on
  Python>=3.12 ... your requirements are unsatisfiable." 3.12/3.13 failed at `make verify`'s
  mypy step -- "Cannot find implementation or library stub for module named mcp.server" /
  "mcp" -- because `Makefile`'s `install-all` target (line 108) never lists `mcp`/`mcp-dev`.
- **After this commit**: the 3.10/3.11/3.12 legs are gone from the matrix (this stream's own
  change, justified in SS2 -- they could not pass regardless, and are now below the declared
  floor besides). The single remaining 3.13 leg is red for exactly the second half of Defect
  B above, unchanged by anything in this commit: `make setup PYTHON_VERSION=3.13` runs
  `install-all`, which still does not install `mcp`/`mcp-dev`, so CI's mypy step hits the
  same two `import-not-found` errors my own `.venv313` run does NOT hit, because I installed
  those extras by hand rather than via `make install-all`.

**This was not fixed here, deliberately.** RULING-323 SS5 states in its own "what this
ruling does not do" section: "Does not charter a fix for Defect A or Defect B — naming
only." This stream's charter, per the operator's directive, was the floor bump specifically
(the `ffmpeg`/3.12 half of Defect B) -- not Defect B's `install-all` half, which is a
one-line, low-risk, well-understood Makefile fix (`uv pip install -e
".[gmail,notion,google,drive,pandoc,llms,github,http,ffmpeg,jupytext,mcp,mcp-dev]"`) that I
am naming precisely rather than taking unilaterally, since expanding a stream's own charter
past what it was spawned for is the same shape of overreach RULING-292 named for citations --
except here it would be scope, not a citation. **Flagging for Master:** this is now the ONLY
thing standing between zeocore's `origin/main` and a fully green gate. A one-line Makefile
fix would very likely close it; whether that lands as a fast-follow inside this stream's own
chain (a rev-b) or as a freshly spawned pickup citing RULING-323 SS3 directly is a
sequencing call this stream is not making unilaterally.

## 5 — compat-break survey (report only, per the operator's own explicit instruction not to fix)

Grepped `requires-python` directly, no repo modified:

| repo | app/package | `requires-python` | compatible with new `>=3.13` floor? |
|---|---|---|---|
| zeocore-examples | `apps/metrics_tracker`, `apps/data_cleaning` | `>=3.10` | NO |
| zeocore-examples-verify-clone | `apps/metrics_tracker`, `apps/data_cleaning` | `>=3.10` | NO |
| zeocore-examples-verify-r2 | `apps/metrics_tracker`, `apps/data_cleaning` | `>=3.10` | NO |
| ducktyper-ai | `quackresearch` | `>=3.10`, depends on `zeocore[gmail,pandoc,llms,google]>=0.1.0` | NO |
| ducktyper-ai | `quackvideo` | `>=3.12`, depends on `zeocore>=0.1.0` | NO |
| ducktyper-ai | `quackdistro` | `>=3.12` (no direct zeocore dep found in this grep) | NO (if it later depends on zeocore) |
| ducktyper-ai | `quackimage` | `>=3.13`, `zeocore>=0.1.0,<0.2` | yes, already at floor |
| ducktyper-ai | `quacktutorial` | `>=3.13` | yes, already at floor |
| ducktyper-ai | `quackslides` | `>=3.13` | yes, already at floor |

Six of nine surveyed manifests are below the new floor. None were touched -- this is a real,
broad compat-break surface for Master/operator to weigh: the zeocore-examples repos have no
version pin on `zeocore` itself in what I could grep (worth Master confirming directly, since
I did not open every file's full dependency block), so they would only break on a future
`pip install --upgrade zeocore`, not immediately; `quackresearch` and `quackvideo` are real
consuming apps whose next `zeocore` bump would hard-fail to install without their own floor
moving first.

## 6 — `.venv311`/`.venv312`: kept, not deleted, and why that's not evasion

Both are git-ignored (via their own `uv venv`-generated internal `.gitignore`, not the
repo's top-level one -- confirmed via `git status --porcelain --ignored=matching`), untracked,
and referenced nowhere in `Makefile`, `README.md`, `CONTRIBUTING.md`, or `GET-STARTED.md`
(grepped before any edits). CI no longer exercises 3.11/3.12 after this bump, so there is no
live CI-compat-testing reason to keep them, matching the removal case. They were kept anyway,
for a reason distinct from that policy question: **deleting a local directory is a filesystem
operation outside both git's scope and this stream's own tool access** -- `rm` is a
denied-under-bypass operation per this run's own permission mechanism, not a judgment call
available to route around. This is named explicitly rather than silently declining the
step: the CI-policy question (drop the legs) is answered YES and executed; the
local-filesystem-cleanup question (delete the venv dirs) is a different, operator-level
action this stream correctly does not reach for.

## 7 — channel audit

All decisions and findings this session are filed in this SOW; no ruling-request was opened
(none of the forks here required one -- the floor-bump decision itself was the operator's own
directive, not a judgment call needing escalation, and Defect B's install-all half is named
for Master's sequencing call, not filed as a `RULING-REQUESTED`).

## 8 — resume pointer

Nothing left in THIS stream's own chartered scope (`restaufwand: 0` for the floor bump
itself). The one open thread is Defect B's `install-all` half (SS4), explicitly Master's to
sequence, not this stream's to grab. A future rev of this chain, or a fresh pickup citing
`RULING-323` SS3 directly, closes it with: add `mcp,mcp-dev` to `Makefile` line 108's extras
list, re-run `make verify-full` on a clean `.venv`, confirm CI goes green on the single
remaining 3.13 leg.

— zeocore-python-313-floor stream (AGENT, RULING-206), 2026-08-20
