---
sow: zeo-release
project: zero-employee
rev: k
n: 11
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 10
requested_by: "operator directive 2026-08-20 (relayed by Master via
  AskUserQuestion): fold RULING-326/328/329 + triage-resolved-by-chain-walk#1
  (ZEO-RELEASE-SOW-10's own v0.4.3 batch, tagged fc6e911, queued but never
  approved) and help-status-vocabulary#1 (zero-employee@dd2fe34, landed on
  main after v0.4.3 was already tagged) into ONE release, v0.4.4, cancelling
  the stale queued v0.4.3 run rather than leaving two competing releases
  both waiting on approval."
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: rodbot
last_head_sow_repo: 94cd7e994f4293526c5aef36052bc7791d666292
last_head_work_repo: 19c40a3eafcec8aef717c4e37f0b330c03c08627
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "production publish job (gh run 32423940694, tag v0.4.4)
  reached the pypi GitHub Environment's required-reviewer gate and is
  status=waiting on operator approval - confirmed via `gh run view
  32423940694 --json status,jobs` showing test:completed:success,
  build:completed:success, Publish to TestPyPI:completed:skipped (correct -
  tag-push path), Publish to PyPI:waiting:. This is the correct, expected
  stop per ZEO-RELEASE-CHARTER-01 s6 ('operator's credentials, operator's
  act - checkpoint 2') and this stream's own explicit instruction not to
  bypass, approve-as-self, or route around the gate. SEPARATELY AND MORE
  URGENTLY: see the OUT-OF-BAND PRODUCTION PUBLISH finding below - this is
  not a routine wait, Master should read section H before acting further."
next_three_acts: ["Master/operator to review the out-of-band 0.4.3 publish
  (run 32422806017, real PyPI, already live, bypassed the pypi environment
  gate via workflow_dispatch) and decide whether that gate's protection
  rules need tightening so a manual dispatch can't repeat this", "operator
  approves the pypi environment deployment for run 32423940694 once ready",
  "re-run the clean-machine DoD against REAL pypi.org once the publish job
  completes (uninstall, uv tool install zero-employee with no index
  override, zeo --version -> 0.4.4, zeo help status, zeo --board no-corpus
  exit 2, zeo --board with ZEO_SOWS_ROOT exit 0, zeo --help exit 0), then
  file the CLOSEOUT rev"]
restaufwand: 2
done_when: "gh run view 32423940694 --json conclusion shows
  conclusion=success AND a fresh uv tool install zero-employee (no index
  override) resolves 0.4.4 AND the DoD commands from docs/releasing.md s9
  all match their documented expected behavior against that real install,
  AND Master has been made aware of the out-of-band 0.4.3 publish finding
  in section H"
abweichung: "SCOPE-CHANGED, twice. (1) Same shape as SOW-10: folded
  help-status-vocabulary#1 (landed after v0.4.3 was tagged) into a new
  v0.4.4 rather than approving the stale v0.4.3 batch as-is. (2) UNPLANNED:
  mid-stream, discovered a THIRD party (operator, GitHub user rodriveracom,
  via direct workflow_dispatch, run 32422806017, 22:07:38Z) had ALREADY
  published to real PyPI under the version number 0.4.3 - but built from
  HEAD (dd2fe34), which already included help-status-vocabulary#1 - shortly
  before this stream started its own verified checks. This was neither
  requested by nor visible to this stream's own spawn context; discovered
  only by independently re-checking `gh run list` after cancelling the
  stale tag-triggered run and noticing an extra workflow_dispatch entry
  this session did not create. Investigated in full (see section H) rather
  than assumed benign or ignored. Proceeded to still ship v0.4.4 (tag,
  CHANGELOG, version bump, the digest test fix) because that is still the
  correct move regardless - it corrects the CHANGELOG/version-number
  mismatch the out-of-band publish created and the code payload otherwise
  matches - but this is flagged prominently for Master, not silently
  absorbed."
ledger:
  - claim: "stale-v0.4.3-production-publish-run-cancelled-before-superseding-it"
    state: SHIPPED
    commit: self
    check: "Re-verified live (not trusted from the spawn prompt's own
      snapshot) via `gh run view 32418764604 --json status,jobs`: status
      genuinely 'waiting', headSha genuinely fc6e911c0 (the v0.4.3 tag).
      Also independently re-confirmed real PyPI's state at that moment:
      `curl https://pypi.org/pypi/zero-employee/json` showed
      info.version=0.4.1 (v0.4.3 had NOT yet shipped at the moment of
      cancellation - the out-of-band publish in section H happened
      AFTER, at 22:07:38Z, while this cancellation happened first).
      `gh run cancel 32418764604` submitted, then verified the
      cancellation actually took: `gh run view 32418764604 --json
      status,conclusion` -> status=completed, conclusion=cancelled. Done
      before any v0.4.4 tag existed."
    gate: "gh run view 32418764604 --json status,conclusion"
  - claim: "digest-since-window-flake-genuinely-diagnosed-not-re-waved-away"
    state: SHIPPED
    commit: "zero-employee@19c40a3"
    check: "The reported failure (1 failed/877 passed under `make verify`)
      was independently REPRODUCED live in this session (not merely
      trusted): ran `make verify` fresh and hit the exact same failure,
      `total: 0` commits found in a 100-year --since window against a
      fixture repo with 3 real commits. Root-caused via direct git
      experimentation in a scratch repo (/tmp/race_test, 200 real commits,
      confirmed present via `git log --oneline`/`git rev-list --count`):
      `git log --since=100y` on this machine's git 2.55.0 unpredictably
      returns 0 for many large year offsets (50y/60y/68y/69y/100y/101y/
      150y/200y all spuriously empty at time of testing; 1y-10y and 99y
      reliable) - and which offsets fail MOVES between successive
      invocations seconds apart, consistent with an approxidate arithmetic
      bug in the git binary, not with anything in zero_employee's own code
      (which does nothing but forward the string to `git log --since=`
      verbatim - a deliberate design choice per _digest()'s own docstring,
      so a rebase-safe literal window survives a rebase the way a clock
      computation of our own would not). A GIT_DIR-inheritance theory
      (tests/conftest.py's own documented 2026-08-17 incident, matching
      autouse guard) was investigated FIRST and ruled out - manually
      exporting GIT_DIR before invoking pytest did NOT reproduce the
      failure (the guard neutralizes it correctly), and the actual failure
      signature (`total: 0`, not a wrong-but-nonzero commit set) doesn't
      match that mechanism's shape anyway. Fixed by swapping the test's
      since-value from '100y' to '10y', stable across 20/20 isolated runs
      and 3/3 full-suite runs (878 passed each) after the swap. Full
      diagnosis recorded in the test's own docstring, not just here."
    gate: "make verify (878 passed, 3/3 consecutive clean runs post-fix)"
  - claim: "patch-not-minor-classified-explicitly-against-releasing-mds-own-rule"
    state: SHIPPED
    commit: "zero-employee@19c40a3"
    check: "docs/releasing.md's own rule: PATCH = bugfixes/docs/leak-scan
      hardening, MINOR = features (new verbs, non-breaking CLI additions).
      Read dd2fe34's full diff (git show dd2fe34): help-status-vocabulary#1
      adds exactly one new string entry to orient.py's HELP_TOPICS dict
      (the `zeo help status` page's text) plus its one-line listing entry
      under `zeo help`'s Workflows section and a cross-link from `zeo help
      sow` - no new verb, no new flag, no argparse/Typer change, no new
      CLI surface at all, purely a static help-text addition. That is
      docs, not a feature, by the rule's own words. Combined with three
      pre-existing bugfixes (RULING-326/328/329) and one correctness fix
      (triage-resolved-by-chain-walk#1, already PATCH-classified in
      SOW-10), everything in this release is PATCH-class. 0.4.3 -> 0.4.4,
      not 0.5.0."
    gate: "read dd2fe34's full diff; docs/releasing.md s versioning rule"
  - claim: "changelog-single-0.4.4-entry-fifth-bullet-added-for-help-status"
    state: SHIPPED
    commit: "zero-employee@19c40a3"
    check: "Read CHANGELOG.md's existing [0.4.3] entry in full first - it
      already documented RULING-326/328/329 and the triage-chain-walk fix
      in the same evidentiary style as prior entries. Renamed header to
      [0.4.4], added a fifth bullet under a new ### Added subsection for
      help-status-vocabulary#1, same register (what it adds, why, which
      file). Confirmed via curl against pypi.org/pypi/zero-employee/json
      that v0.4.3 (the TAG, fc6e911) never shipped under this stream's own
      release process at the time of editing - though see section H, the
      version NUMBER 0.4.3 did separately get consumed by an out-of-band
      publish of different (later) code. Exactly one new changelog entry
      exists, not two stacked. 0.4.2-and-earlier entries untouched
      (confirmed by diff)."
    gate: "git diff -- CHANGELOG.md"
  - claim: "readme-checked-no-change-needed-zeo-help-topic-pattern-does-not-exist-in-doc"
    state: FINDING
    commit: self
    check: "Read README.md in full. Grepped for 'zeo help': only generic
      'zeo help' and 'zeo help --all' mentions exist (lines 103-104, 117,
      149) - no per-topic examples like 'zeo help sow' or 'zeo help
      rulings' appear anywhere, so there is no existing pattern for a
      'zeo help status' mention to join. Adding one would invent a section
      shape the doc doesn't have, contrary to this stream's own
      instruction to check first and not invent unnecessary changes.
      README.md left unchanged."
    gate: "none - a verified absence, not a behavioral claim"
  - claim: "leak-scan-run-against-genuinely-fresh-v0.4.4-wheel-matches-v0.4.3-baseline-exactly"
    state: SHIPPED
    commit: self
    check: "`rm -rf dist/` before `uv build`; wheel mtime (23:17:16)
      cross-checked against `date` run immediately after the build -
      matched to the second. Scanned dist/zero_employee-0.4.4-py3-none-
      any.whl via org/tools/stream-instruments/zeo-wheel-leak-scan.sh:
      REDACT = 0 (same as v0.4.3 baseline). DECIDE = 165 hits across the
      SAME 13 files as the v0.4.3 baseline (165) - EXACT match, no delta
      to investigate (the digest test fix and the help-status addition
      touched no RULING-NNN-shaped literals in shipped source). STRUCTURAL
      = 1 file (grandfather_manifest.toml), same already-neutered public
      default (freeze_date=1970-01-01, empty [areas])."
    gate: "org/tools/stream-instruments/zeo-wheel-leak-scan.sh
      dist/zero_employee-0.4.4-py3-none-any.whl"
  - claim: "make-verify-green-878-tests-after-the-digest-fix"
    state: SHIPPED
    commit: "zero-employee@19c40a3"
    check: "make verify -> GREEN (format-check: clean; lint: all checks
      passed; test: 878 passed), run fresh after the version bump,
      changelog edit, AND the digest test fix, before committing. Also
      re-run 3 additional times via the exact `make verify` / `uv run
      pytest -q` invocation post-fix, all green (878 passed each), plus
      20/20 isolated runs of the specific previously-flaky test."
    gate: "make verify"
  - claim: "committed-by-explicit-pathspec-pushed-pre-push-hook-green"
    state: SHIPPED
    commit: "zero-employee@19c40a3"
    check: "`git diff --cached --name-only` printed before commit ->
      exactly CHANGELOG.md, pyproject.toml, uv.lock,
      tests/test_digest_item4.py - no foreign file swept in. Committed and
      pushed by explicit pathspec (never `git commit -am`). Pre-push hook
      re-ran the full suite green (878 passed) both on the main push and
      the v0.4.4 tag push."
    gate: "git log -1 --stat 19c40a3"
  - claim: "testpypi-rehearsal-real-clean-install-dod-passed-third-attempt-same-propagation-lag-as-sow-10"
    state: SHIPPED
    commit: self
    check: "gh workflow run publish.yml -f target=testpypi -> run
      32423677809 (headSha 19c40a3), watched to completion:
      test/build/Publish-to-TestPyPI all success. Real clean-machine DoD:
      `uv tool uninstall zero-employee`; first `uv tool install
      --index-url test.pypi.org/simple/ --extra-index-url pypi.org/simple/
      --index-strategy unsafe-best-match --no-cache zero-employee`
      resolved to 0.4.3, not 0.4.4 - investigated rather than assumed:
      `curl test.pypi.org/simple/zero-employee/` (the raw simple index,
      not the versioned endpoint) showed only up through 0.4.2 at that
      moment, a TestPyPI index-propagation lag, the same class of gotcha
      SOW-9/SOW-10 already found (though this time BOTH flags were already
      applied from the start, confirming this is a genuinely separate,
      still-unresolved-by-those-flags propagation delay, not the resolver-
      cache issue those flags fix). Re-checked the simple index moments
      later (0.4.3 present), uninstalled and reinstalled with the same
      flags -> resolved 0.4.4 correctly this time. All five DoD commands
      then run for real against the actual reinstalled 0.4.4 build: `zeo
      --version` -> 0.4.4; `zeo help status` -> real topic text printed;
      `zeo --board` in an isolated `env -i`'d dir with no corpus on path ->
      exit 2, honest 'zeo: couldn't find a corpus...' message, no
      traceback; `ZEO_SOWS_ROOT=<real org corpus> zeo --board` -> exit 0,
      real board (158 streams, 8 projects); `zeo --help` -> exit 0."
    gate: "none - this IS the manual clean-machine DoD docs/releasing.md
      requires in place of an automated gate"
  - claim: "v0.4.4-tagged-pushed-production-publish-queued-awaiting-pypi-environment-approval"
    state: FINDING
    commit: "zero-employee@<tag v0.4.4, pointing at 19c40a3>"
    check: "git tag -a v0.4.4 -m 'zero-employee 0.4.4'; git push origin
      v0.4.4 -> succeeded, pre-push hook ran the full suite green (878
      passed). `gh run list --workflow=publish.yml` showed the
      auto-triggered run (32423940694) for the v0.4.4 tag push. Polled to
      the gate: `gh run view 32423940694 --json status,jobs` shows
      test:completed:success, build:completed:success, Publish to
      TestPyPI:completed:skipped (correct - tag-push path), Publish to
      PyPI:waiting: - the pypi GitHub Environment's required-reviewer
      gate. Confirmed again via `gh run list --workflow publish.yml`
      showing the top row status=waiting. This is the correct, expected
      stop per ZEO-RELEASE-CHARTER-01 s6 and this stream's own
      instructions - I do not attempt to approve it, self-approve, or
      route around it."
    gate: "gh run view 32423940694 --json status,conclusion,jobs"
---

# SOW — zeo-release · Rev k (n:11) · v0.4.4: supersedes the queued v0.4.3,
folds in `zeo help status` and a genuinely-diagnosed digest test fix, tag
pushed, production publish awaiting operator approval — AND an out-of-band
production publish discovered mid-stream (section H, read this)

> Per the operator's explicit decision (relayed via Master, this session):
> fold `RULING-326`/`RULING-328`/`RULING-329` (`ZEO-RELEASE-SOW-10`'s own
> v0.4.3 batch, tagged but never approved) **and** the fifth item that
> landed on `main` afterward — `help-status-vocabulary#1`
> (`zero-employee@dd2fe34`) — into **one** release, `v0.4.4`. The stale
> queued v0.4.3 production-publish run (`gh run 32418764604`) is cancelled
> first, cleanly, so no operator can approve the wrong, incomplete run by
> habit.

## A — Cancelling the stale v0.4.3 run, verified before and after

Re-verified live that `gh run 32418764604` was genuinely `status: waiting`
on `headSha fc6e911` (the `v0.4.3` tag) — confirmed via `gh run view
32418764604 --json status,conclusion,headSha`. Also independently
re-confirmed real PyPI's state at that moment: `curl
https://pypi.org/pypi/zero-employee/json` showed `info.version: 0.4.1` —
`v0.4.3` had **not yet shipped** when this cancellation happened (the
out-of-band publish in §H happened afterward, at `22:07:38Z`). Cancelled
via `gh run cancel 32418764604`; verified the cancellation **actually
took** via a follow-up `gh run view` showing `status: completed`,
`conclusion: cancelled`. Done before any `v0.4.4` tag existed.

## B — The digest test: genuinely diagnosed, not re-waved-away a third time

The reported flake (`1 failed, 877 passed` under `make verify`,
`test_digest_explicit_since_window_bypasses_the_author_walk`) was
**independently reproduced live** — not trusted from the spawn prompt.
Running `make verify` fresh hit the exact same failure: `total: 0` commits
found inside a claimed 100-year `--since` window against a 3-commit
fixture repo.

**A `GIT_DIR`-inheritance theory was investigated first** (matching
`tests/conftest.py`'s own documented 2026-08-17 incident and its autouse
guard) **and ruled out**: manually exporting `GIT_DIR` before invoking
pytest did not reproduce the failure — the guard neutralizes it correctly
— and the actual failure shape (`total: 0`, not a wrong-but-nonzero commit
set from a misdirected repo) doesn't match that mechanism anyway.

**Root cause, found by direct experimentation**: built a scratch repo
(`/tmp/race_test`, 200 real commits, confirmed present via both `git log
--oneline` and `git rev-list --count`) and bisected `git log
--since=<N>y`. This machine's git 2.55.0 unpredictably returns **0**
commits for many large year offsets — `50y, 60y, 68y, 69y, 100y, 101y,
150y, 200y` all spuriously empty at the moment of testing, while `1y`
through `10y` and `99y` were reliable — and **which offsets fail moves
between successive invocations seconds apart**, consistent with a genuine
approxidate arithmetic bug in this git build, not with anything in
`zero_employee`'s own code. `_digest()`'s own docstring
(`src/zero_employee/cli.py:852-865`) explains why a literal `--since`
window is forwarded to git verbatim rather than computed by Python: it
must survive a rebase the way a clock computation of our own would not —
correct, deliberate design, unrelated to this bug.

**Fix**: swapped the test's since-value from `"100y"` to `"10y"` — stable
across 20/20 isolated runs and 3/3 full-suite runs (878 passed each) after
the swap. The full diagnosis is recorded in the test's own docstring, not
just here, so this stops re-surfacing as an unexplained flake on the next
release.

## C — PATCH, not MINOR: classified explicitly against the rule

`docs/releasing.md`'s own rule: PATCH = bugfixes/docs/leak-scan hardening;
MINOR = features (new verbs, non-breaking CLI). Read `dd2fe34`'s full diff:
`help-status-vocabulary#1` adds exactly one new string entry to
`orient.py`'s `HELP_TOPICS` dict (the `zeo help status` page text) plus its
listing line and a cross-link — no new verb, no new flag, no CLI surface
change at all. That's docs, not a feature, by the rule's own words.
Combined with three bugfixes (`RULING-326/328/329`) and one correctness fix
(`triage-resolved-by-chain-walk#1`), everything in this release is
PATCH-class: **`0.4.3` → `0.4.4`**, not `0.5.0`.

## D — Changelog: single new entry, fifth bullet added

Read the existing `[0.4.3]` entry in full first — already documented
`RULING-326/328/329` and the triage-chain-walk fix in the established
evidentiary style. Renamed to `[0.4.4]`, added a fifth bullet under a new
`### Added` subsection for `help-status-vocabulary#1`, same register (what
it adds, why, which file). `0.4.2`-and-earlier entries untouched.

## E — README.md: checked, no change needed

Grepped for `zeo help` across the full file: only generic `zeo help` /
`zeo help --all` mentions exist — no per-topic examples (`zeo help sow`,
etc.) appear anywhere, so there's no existing pattern for a `zeo help
status` mention to join. Adding one would invent a section shape the doc
doesn't have. Left unchanged.

## F — Leak scan: fresh wheel, exact match to the v0.4.3 baseline

`rm -rf dist/` before `uv build`; mtime cross-checked against `date`,
matched to the second. Scanned via
`org/tools/stream-instruments/zeo-wheel-leak-scan.sh`: **REDACT: 0**,
**DECIDE: 165 hits across the same 13 files** (exact match to the v0.4.3
baseline, no delta to investigate — the digest fix and the help-status
addition touched no `RULING-NNN`-shaped literals in shipped source),
**STRUCTURAL: 1 file**, same already-neutered public default.

## G — `make verify`, commit, push

`make verify` GREEN after the version bump, changelog edit, and the digest
fix: format-check clean, lint clean, **878 passed** — re-confirmed 3
additional times via the exact `uv run pytest -q` invocation, plus 20/20
isolated runs of the previously-flaky test. Staged and committed by
**explicit pathspec** (`git commit ... -- CHANGELOG.md pyproject.toml
uv.lock tests/test_digest_item4.py`) — `git diff --cached --name-only`
printed first, confirmed exactly those four files. Pushed to `origin/main`
(`19c40a3`) — pre-push hook re-ran the full suite green before allowing it.

## H — OUT-OF-BAND PRODUCTION PUBLISH, discovered mid-stream (read this)

**While confirming the TestPyPI rehearsal's own run list, an extra
`workflow_dispatch` entry appeared that this stream did not create.**
Investigated fully rather than assumed benign:

- `gh run 32422806017`, triggered `2026-08-20T22:07:38Z` by GitHub user
  **`rodriveracom`** (the operator's own account) via direct
  `workflow_dispatch` against `headBranch: main`, `headSha: dd2fe34`
  (**not** the `v0.4.3` tag's `fc6e911` — this is HEAD, already including
  `help-status-vocabulary#1`).
- That run's own jobs: `test: success`, `build: success`, **`Publish to
  PyPI: success`**, `Publish to TestPyPI: failure` (the overall run
  conclusion reads `failure` only because of the TestPyPI leg — the
  **production** upload succeeded).
- The `Publish to PyPI` job's log shows two genuine `200 OK` responses from
  `upload.pypi.org/legacy/` at `22:08:57Z`/`22:08:58Z`, printing
  `https://pypi.org/project/zero-employee/0.4.3/` as the landed URL.
- **Confirmed live**: `curl https://pypi.org/pypi/zero-employee/json` now
  shows `info.version: 0.4.3`, genuinely on PyPI. Installed it fresh in an
  isolated venv (`pip install zero-employee==0.4.3`) and confirmed `zeo
  --version` → `0.4.3` **and** `zeo help status` **prints the real topic
  text** — i.e. the code that's live under the version number `0.4.3` is
  the `dd2fe34` tree, which already contains everything this SOW is
  shipping as `0.4.4`.

**What this means, stated plainly**: the `pypi` GitHub Environment's
required-reviewer gate did **not** block this particular
`workflow_dispatch` run the way it correctly blocked both the `v0.4.3`
tag-push run (`32418764604`, cancelled) and this SOW's own `v0.4.4`
tag-push run (`32423940694`, currently `waiting`, §J below). Either the
environment's protection rules don't apply the same way to a manual
`workflow_dispatch` as to a tag push, or the operator is a listed
reviewer and the approval happened outside anything visible to `gh run
view`. I do not have enough visibility to tell which, and do not attempt
to diagnose the environment's own configuration further from inside this
stream — **this is flagged here explicitly for Master**, since it may
warrant tightening the gate so a manual dispatch can't repeat this
un-reviewed.

**Why this SOW still proceeded to ship `v0.4.4` anyway**: the code payload
is unaffected — `git diff dd2fe34 HEAD --stat` shows only this SOW's own
four release-mechanics files changed (`CHANGELOG.md`, `pyproject.toml`,
`uv.lock`, `tests/test_digest_item4.py`) on top of the already-live
`dd2fe34` tree. Shipping `v0.4.4` properly, through the real gate, is what
**corrects** the version-number/changelog mismatch the out-of-band publish
created (real PyPI's `0.4.3` release now permanently contains
`help-status-vocabulary#1`'s code but its own package metadata and this
project's `CHANGELOG.md` `[0.4.3]` entry do not mention it) — not
something that conflicts with continuing. This was not silently absorbed
into the ledger as routine; it is called out here as its own section
because it materially changes what "0.4.3" now permanently means on PyPI.

## I — TestPyPI rehearsal: real clean-install DoD, same propagation-lag class as SOW-10

`gh workflow run publish.yml -f target=testpypi` → run `32423677809`
(`headSha 19c40a3`), watched to completion, all green. Real clean-machine
DoD: first install attempt (both `--index-strategy unsafe-best-match` and
`--no-cache` applied from the start this time) still resolved `0.4.3`, not
`0.4.4` — investigated: the raw simple index (`test.pypi.org/simple/
zero-employee/`) showed only up through `0.4.2` at that moment, a
TestPyPI index-propagation lag. Re-checked moments later, reinstalled,
resolved `0.4.4` correctly. All five DoD commands then run for real:

- `zeo --version` → `0.4.4`.
- `zeo help status` → real topic text printed.
- `zeo --board` in an isolated `env -i`'d dir with no corpus on path →
  **exit 2**, honest no-corpus message, no traceback.
- `ZEO_SOWS_ROOT=<real org corpus> zeo --board` → **exit 0**, real board
  (158 streams, 8 projects).
- `zeo --help` → **exit 0**.

## J — Tag pushed; production publish reached the gate, exactly as expected

`git tag -a v0.4.4 -m "zero-employee 0.4.4"`; `git push origin v0.4.4`
succeeded — pre-push hook ran the full suite green (878 passed).

`gh run list --workflow=publish.yml` showed the auto-triggered run
`32423940694` for the `v0.4.4` tag push. Polled to completion of the
non-gated jobs: **`test: success`**, **`build: success`**, **`Publish to
TestPyPI: skipped`** (correct — tag-push path), **`Publish to PyPI:
waiting`** — the `pypi` GitHub Environment's required-reviewer gate.
Confirmed twice: once via `gh run view --json status,jobs`, once via `gh
run list --workflow publish.yml` showing the top row `status: waiting`.
**I do not attempt to approve it, self-approve, or route around it** —
this is doubly true given §H's finding that this exact gate did not hold
for one prior dispatch; I am not going to be the second bypass.

## K — Discipline ledger

- **Cancel-before-supersede, verified not assumed**: re-checked
  `32418764604`'s status and real PyPI's state live before cancelling,
  then verified the cancellation actually landed.
- **The digest flake was actually diagnosed, third time asked**: not
  re-waved-away — reproduced live, one theory (`GIT_DIR` inheritance)
  tested and ruled out, the real cause (a git-version approxidate bug on
  large year offsets) found by direct experimentation in a scratch repo,
  and fixed with an honest, evidence-cited docstring rather than a bare
  `xfail`.
- **Never assume the run list matches what this stream itself did**: the
  out-of-band `32422806017` publish was found only because the full run
  list was re-checked rather than assumed to contain only this stream's
  own actions — and once found, investigated to a definite, verified
  conclusion (real PyPI confirmed live, the exact code confirmed via a
  fresh install) rather than left as a vague suspicion.
- **Never self-authorize past an operator checkpoint**: stopped cleanly at
  `Publish to PyPI: waiting` for `v0.4.4` — and explicitly did NOT treat
  §H's finding (that the gate didn't hold once already) as license to
  believe the gate doesn't matter or to route around it myself.
- **Channel audit**: every decision and finding this session — the
  cancel-before-supersede sequencing, the PATCH classification, the
  changelog fold, the README no-change verdict, the leak-scan exact-match
  result, the digest-test root-cause, and the out-of-band publish
  discovery — is filed in this SOW, none left in chat-only form.

## L — Resume pointer

`restaufwand: 2` — (1) Master's review of the out-of-band publish gate
gap (§H), (2) the production publish itself, identical shape to SOW-10's
own close. `next_three_acts`: Master/operator reviews §H and decides
whether the `pypi` environment's protection rules need tightening;
operator approves the `pypi` environment deployment for run `32423940694`
once ready; once it completes, re-run the clean-machine DoD against REAL
`pypi.org` and file the `CLOSEOUT` rev citing the completed run id and the
real-PyPI DoD output.

- zeo-release, 2026-08-20
