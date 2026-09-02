---
sow: release-smoke-verifies-nothing
n: 1
schema_rev: 17
project: zeocore
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-09-01'
updated: '2026-09-01'
genre: sow
sow_repo: zeroemployeeorg/org
work_repo: zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore
requested_by: "MASTER zcm4 charter, live in-session 2026-09-01, citing RULING-412 s2 step 4 and RULING-415 s2 step 5 for the install-test-from-the-index requirement, and RULING-415 s3b Amendment 1 for the release-check.sh control requirement"
branch: fix/release-smoke-verifies-nothing
last_head_sow_repo: 201dfedf46dfd358858804a78184042f1c4fd868
last_head_work_repo: 542b5f6b9e98171eab4bd076f75b4e571ef587a2
last_host: rodbot-local
issue_first: true
resume_cost: 1
done_when: "PR https://github.com/profrodai/zeocore/pull/36 is reviewed by Sparring (profrod-ai) and merges to main -- no further act owed by this stream unless review comments land"
next_three_acts: ["none owed by this stream -- scope is closed pending Sparring review", "if review requests changes, push a follow-up commit to fix/release-smoke-verifies-nothing", "when RULING-415 s2's sequence reaches step 4 (TestPyPI dispatch for 0.6.1), this PR's smoke-test job is what will actually exercise the fix live for the first time -- watch that run"]
ledger:
  - claim: repo-moved-off-the-charted-remote-noted
    state: FINDING
    commit: "none -- observation, not a code change"
    check: "gh repo view zeroemployeeorg/zeocore --json owner -> profrodai (parent: null, not a fork). git push to git@github.com:zeroemployeeorg/zeocore.git succeeded but printed 'This repository moved. Please use the new location: git@github.com:profrodai/zeocore.git'. gh pr create against zeroemployeeorg/zeocore failed with a head/base resolution error until --repo profrodai/zeocore plus explicit --base/--head were passed. PR opened at https://github.com/profrodai/zeocore/pull/36. Recorded for Master; not this stream's to fix or rule on."
    gate: "none -- direct gh/git observation"
  - claim: smoke-test-defect-reproduced-locally-before-any-fix-was-written
    state: FINDING
    commit: "none -- reproduction, not a code change"
    check: "uv venv --python 3.12 <scratch> && uv pip install --python <scratch>/bin/python --no-cache zeocore -> zeocore==0.1.0, exit 0. Matches the charter's own reproduction and the three real CI runs named in RULING-412/415 (v0.5.0 run 32610576564, v0.6.0 run 33506483910, 2026-08-31 TestPyPI run 33448352855), all of which installed 0.1.0 on Python 3.12 and reported SUCCESS."
    gate: "none -- direct uv reproduction against the real PyPI index"
  - claim: publish-yml-smoke-test-pinned-to-published-version-and-published-floor-with-agreement-assertion
    state: SHIPPED
    commit: zeocore@15521fc
    check: "RED BEFORE GREEN, per RULING-415 s3c(a): the actual broken installed state from the reproduction above (zeocore==0.1.0, installed on Python 3.12) was replayed through the NEW job's exact assertion logic with EXPECTED_VERSION set to what that run really published (0.6.0) -- output: 'expected version: 0.6.0 / installed version: 0.1.0 / MISMATCH: this run published 0.6.0 but the index installed 0.1.0 -- DO NOT trust this release', exit code 1. That is what the historical CI runs should have reported and did not. Separately verified the happy path: uv venv --python 3.14 (the real floor) plus a pinned install of zeocore==0.6.0 correctly installs 0.6.0 and the agreement assertion passes, exit 0. The build job now emits `version` (parsed from the built sdist filename, e.g. zeocore-0.6.1.tar.gz -> 0.6.1, verified against a synthetic single-sdist and a synthetic multi-sdist dist/ to confirm the exactly-one guard fires) and `python-floor` (parsed from pyproject.toml's requires-python using the same >=X.Y shape tests/test_release_consistency.py already assumes, verified against the real pyproject.toml: >=3.14 -> 3.14) as job outputs, so the smoke-test job needs no ref-parsing and works identically for a tag push or a workflow_dispatch on main."
    gate: "YAML validated with python -c \"import yaml; yaml.safe_load(...)\" (no actionlint available on this machine); make verify green on the branch (2971 passed, 4 skipped, 90.14% coverage, identical to baseline); the workflow itself was NOT dispatched for real per the operator's hard constraint against publishing -- verification is local reproduction plus YAML validation, named as a limitation, not silently passed off as a live CI run"
  - claim: release-check-index-control-derived-from-changelog-instead-of-hardcoded
    state: SHIPPED
    commit: zeocore@542b5f6
    check: "RED BEFORE GREEN: ran the UNMODIFIED pre-fix tools/release-check.sh (git show HEAD:tools/release-check.sh) live against the real indexes -- output: 'TestPyPI: 0.6.0 is ALREADY PUBLISHED / checked: GET .../0.6.0/json -> 200 (control 0.6.0 also 200, so this probe is trustworthy)' -- the control IS the target, live, today, not hypothetically. Ran the FIXED script the same way immediately after: 'TestPyPI: 0.6.0 is ALREADY PUBLISHED / checked: GET .../0.6.0/json -> 200 (control 0.2.0 also 200, so this probe is trustworthy)' -- same correct verdict (0.6.0 really is taken on both indexes today), but the control is now dynamically picked from CHANGELOG.md's ordered version history (walk newest-first, skip the target, probe candidates until one is confirmed live on that specific index) and is provably distinct from the target rather than coincidentally equal to it. Live per-index probe table recorded confirming real PyPI and TestPyPI genuinely differ in publish history (0.3.0/0.4.0/0.5.0 are 404 on TestPyPI, 200 on real PyPI), which is why a single shared control cannot work and each index must pick its own. A second, independent RED/GREEN pair proves the defensive belt: fed control==target=='0.6.0' directly into check_index (bypassing pick_control_version entirely, simulating a future picker regression), it refuses with 'control version equals target version' rather than silently running a degenerate check -- this is the guard that makes future drift self-detecting even if the picker itself has a bug."
    gate: "make release-check (direct invocation via the Makefile target, against the live PyPI/TestPyPI indexes); make verify green on the branch (2971 passed, identical to baseline); bash -n syntax check; portability note -- mapfile (bash 4+) was replaced with a while-read loop because macOS ships bash 3.2 by default and this script must still run under a developer's local `make release-check`"
  - claim: pr-opened-scope-held-two-commits-one-concern-each
    state: SHIPPED
    commit: zeocore@542b5f6
    check: "git diff --stat 7403cb31..542b5f6 (= vs origin/main at charter time): 2 files changed (.github/workflows/publish.yml, tools/release-check.sh), 189 insertions, 24 deletions -- no touch to .github/workflows/ci.yml (the sibling stream ci-context-deversion's scope), no ruleset/branch-protection/repo-config touched, no tag created, no publish or dispatch issued, no Google-Doc-to-Bluesky demo run. Two commits, one concern each, explicit pathspec on both (`git commit ... -- .github/workflows/publish.yml` and `... -- tools/release-check.sh`), flat prose messages with no parens/arrows/exclamation marks. PR opened at https://github.com/profrodai/zeocore/pull/36 against profrodai/zeocore (the repo's real current location, see the repo-moved finding above), confirmed MERGEABLE with only the two intended files changed. Cannot self-approve; Sparring (profrod-ai) review is the done_when condition."
    gate: "git diff --stat; git log --oneline -- <each path>; gh pr view 36 --repo profrodai/zeocore --json mergeable,files"
open_questions: []
---

# SOW — release-smoke-verifies-nothing · the one install-test in the release pipeline never verified anything · Rev 1 (guard lands, PR open)

## Why this stream exists

RULING-412 s2 step 4 and RULING-415 s2 step 5 both name "install-test from the
index" as the safety step of zeocore's entire release sequence -- the last
mechanical check between a publish and an irreversible tag. It had never once
performed that job. From the real CI run of the v0.6.0 tag publish
(33506483910):

    smoke-test the published package: + zeocore==0.1.0
    smoke-test the published package: installed version: 0.1.0

It published 0.6.0 and verified 0.1.0, on Python 3.12, and reported SUCCESS.
Not a one-off: the same result recurs on the v0.5.0 run (32610576564) and the
2026-08-31 TestPyPI run (33448352855). Three green runs, zero verification,
verified by two seats independently before this stream was chartered.

The mechanism, at `.github/workflows/publish.yml`'s old smoke-test job: a bare
`uv venv` with no `--python` takes the runner's default (3.12 on
`ubuntu-latest`), and the install was unpinned (`uv pip install ... zeocore`).
`0.1.0` is the only zeocore release declaring `>=3.10`; every later release
(0.2.0-0.5.0 at `>=3.13`, 0.6.0 at `>=3.14`) is unreachable from a 3.12
resolver, so `uv` silently backsolved to the oldest release that still
satisfied the interpreter instead of failing. The old job's own comment
explicitly justified the unpinned install as "more reliable than parsing the
git ref" -- correct that ref-parsing is unreliable (this job runs from either a
tag push or a `workflow_dispatch` on `main`, and only the former has a version
in the ref), but the fix it chose optimised for the job never erroring, which
is exactly how it became incapable of failing.

A second, smaller defect was found in the same sweep: `tools/release-check.sh`'s
TestPyPI index-availability control was a hardcoded literal, `"0.6.0"`. The
moment `pyproject.toml`'s own version reached `0.6.0`, the control silently
became identical to the target it exists to independently verify against --
the script's own output already names the tell (`control 0.6.0 also 200`).
RULING-415 s3b Amendment 1 requires a control whose 200 status is asserted, not
assumed; a control that is also the target satisfies that requirement in form
while proving nothing, which is worse than an unasserted control because it
looks correct.

## What shipped

**1. `publish.yml`'s `build` job now emits two outputs the `smoke-test` job
consumes**, derived from the artifact this run actually produced rather than
the git ref: `version`, read from the built sdist's filename
(`zeocore-0.6.1.tar.gz` -> `0.6.1`), and `python-floor`, read from
`pyproject.toml`'s `requires-python` using the same `>=X.Y` parse shape
`tests/test_release_consistency.py` already assumes elsewhere in this repo (one
shape, not a second one invented here). Both work identically whether the
triggering event was a tag push or a `workflow_dispatch` on `main`, because
neither depends on the ref at all.

**2. The `smoke-test` job's install is now pinned on both axes it was loose
on.** `uv venv --python "${PYTHON_FLOOR}"` replaces the bare `uv venv` --
structurally, the interpreter that let the backsolve happen can no longer be
selected. `uv pip install ... "zeocore==${EXPECTED_VERSION}"` replaces the
unpinned install -- the job installs the version it just published, not
whatever the index resolves to. The Python one-liner that used to only print
the installed version now asserts it equals the expected one and exits 1 with
an explicit MISMATCH message if not, so a human never has to read the log to
notice a wrong version -- the job itself refuses.

**3. `tools/release-check.sh`'s index control is now derived, not
hardcoded.** A new `pick_control_version` helper reads `CHANGELOG.md`'s
version history (already newest-first, the same file and order check 3 of
this script already depends on), excludes the current target version, and
probes each older release in turn until one is confirmed live (200) on that
specific index. Real PyPI and TestPyPI genuinely differ in publish history
(0.3.0-0.5.0 never reached TestPyPI, verified live) so each index picks its own
control rather than sharing one value. A second, independent defensive check
inside `check_index` refuses to run at all if control and target are ever
equal, regardless of how they got that way -- this is the guard against a
future regression in the picker itself, not just against today's hardcoded
literal.

## The RED-before-GREEN evidence, per RULING-415 s3c(a)

That ruling is explicit: "Evidence of 'passes after the fix' alone is a
REJECT -- a test never observed failing is not known to be a test." Both fixes
in this stream carry a direct replay of the real broken state through the new
logic, not merely a fresh green run:

- **Smoke-test:** the actual installed state from a fresh local reproduction
  of the historical defect (`uv venv --python 3.12` + unpinned install ->
  `zeocore==0.1.0`, exit 0) was fed into the new job's assertion logic with
  `EXPECTED_VERSION` set to what that real CI run actually published
  (`0.6.0`). Result: `MISMATCH: this run published 0.6.0 but the index
  installed 0.1.0 -- DO NOT trust this release`, exit code 1. That is the
  exact sentence the historical runs should have printed and silently did not.
- **release-check.sh control:** the unmodified pre-fix script was run live
  against the real indexes immediately before the fixed script, same
  machine, same session, so the comparison is apples to apples: old prints
  `control 0.6.0 also 200` (degenerate, control equals target); new prints
  `control 0.2.0 also 200` (control dynamically picked, provably distinct).
  Both correctly conclude 0.6.0 is taken today -- the fix changes *why* the
  conclusion is trustworthy, not the conclusion itself, since the underlying
  fact (0.6.0 really is on both indexes) has not changed.

## What this stream did not do, on purpose

Did not touch `.github/workflows/ci.yml` -- that is `ci-context-deversion`'s
scope, named as off-limits in the charter, and confirmed untouched by
`git diff --stat`. Did not touch any ruleset, branch protection, or repo
config. Did not push to `main`, merge, or use `--admin`. Did not publish, tag,
or dispatch `publish.yml` for real -- the fix is verified by local
reproduction (`uv venv --python 3.12` against the real PyPI index, exactly as
the charter's own reproduction did) and YAML validation, not a live workflow
run; that limitation is stated here rather than glossed over. Did not run the
Google-Doc-to-Bluesky demo or post to Bluesky. Did not approve my own PR --
Sparring (`profrod-ai`) review is the `done_when` condition.

## A finding outside this stream's scope, recorded for Master

`git@github.com:zeroemployeeorg/zeocore.git` still accepts pushes but reports
"This repository moved. Please use the new location:
git@github.com:profrodai/zeocore.git" -- confirmed via `gh repo view`, which
shows the canonical repo is now `profrodai/zeocore` (not a fork; `parent:
null`). `gh pr create --repo zeroemployeeorg/zeocore` failed outright with a
head/base resolution error until pointed at `profrodai/zeocore` with explicit
`--base`/`--head`. This did not block this stream's work (the push succeeded,
the PR opened once pointed at the right slug) but every future stream working
this repo from a checkout whose `origin` still says `zeroemployeeorg/zeocore`
will hit the same confusion. Recorded as a FINDING, not fixed here -- remote
URLs and any doctrine naming the repo's org are outside this stream's charter.

## Resume pointer

Scope is closed pending review. `done_when` names PR #36's merge as the
stopping condition. If review requests changes: push a follow-up commit to
`fix/release-smoke-verifies-nothing` (do not open a second PR). The next real
exercise of this fix is live: when RULING-415 s2's sequence reaches step 4 (the
TestPyPI dispatch for 0.6.1), this PR's `smoke-test` job runs for real for the
first time against a genuine publish -- worth watching that specific run
rather than assuming the local reproduction generalises perfectly to the
hosted runner.

— stream `release-smoke-verifies-nothing`, zeocore, 2026-09-01
