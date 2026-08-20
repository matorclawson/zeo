---
sow: zeo-release
project: zero-employee
rev: j
n: 10
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 9
requested_by: "operator directive 2026-08-20 (relayed by Master via AskUserQuestion):
  fold RULING-326/328/329 (the queued-but-unapproved v0.4.2 batch, ZEO-RELEASE-SOW-9)
  and triage-resolved-by-chain-walk#1 (the fourth fix, zero-employee@eee444c,
  landed on main after v0.4.2 was already tagged) into ONE release, v0.4.3,
  rather than shipping v0.4.2's three now and the fourth separately later."
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: rodbot
last_head_sow_repo: fffa812b5d21edce4817ac4f3270675c0c619d0a
last_head_work_repo: fc6e911c0eb4c203a411138d15320f6291c6b78d
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "production publish job (gh run 32418764604, tag v0.4.3)
  reached the pypi GitHub Environment's required-reviewer gate and is
  status=waiting on operator approval - confirmed via `gh run view
  32418764604 --json status,jobs` showing test:completed:success,
  build:completed:success, Publish to TestPyPI:completed:skipped (correct -
  tag-push path), Publish to PyPI:waiting:. This is the correct, expected
  stop per ZEO-RELEASE-CHARTER-01 s6 ('operator's credentials, operator's
  act - checkpoint 2') and this stream's own explicit instruction not to
  bypass, approve-as-self, or route around the gate."
next_three_acts: ["operator approves the pypi environment deployment for run
  32418764604", "re-run the clean-machine DoD against REAL pypi.org once the
  publish job completes (uninstall, uv tool install zero-employee with no
  index override needed since real PyPI will carry 0.4.3 directly, zeo
  --version -> 0.4.3, zeo --board no-corpus exit 2, zeo --board with
  ZEO_SOWS_ROOT exit 0, zeo --help exit 0)", "file the CLOSEOUT rev citing
  the completed production run id and the real-PyPI DoD check output"]
restaufwand: 1
done_when: "gh run view 32418764604 --json conclusion shows
  conclusion=success AND a fresh uv tool install zero-employee (no index
  override) resolves 0.4.3 AND the three DoD commands from
  docs/releasing.md s9 all match their documented expected behavior against
  that real install"
abweichung: "SCOPE-CHANGED - SOW-9's own next_three_acts assumed v0.4.2 would
  simply be approved once the operator got to it. Instead the operator
  explicitly decided (AskUserQuestion, this session) to supersede the queued
  v0.4.2 run entirely and fold a fourth, independently-landed fix
  (triage-resolved-by-chain-walk#1, zero-employee@eee444c) into a new v0.4.3
  release, rather than ship v0.4.2 as-is and the fourth fix separately
  later. This rev is that fold, not a simple approval-and-close of SOW-9."
ledger:
  - claim: "stale-v0.4.2-production-publish-run-cancelled-before-superseding-it"
    state: SHIPPED
    commit: self
    check: "Re-verified live (not trusted from the spawn prompt's snapshot)
      via `gh run view 32390224043 --json status,conclusion,jobs`: status
      genuinely 'waiting', Publish to PyPI job genuinely 'waiting', before
      cancelling. Also independently confirmed real PyPI had never shipped
      it: `curl -s https://pypi.org/pypi/zero-employee/json` showed
      info.version=0.4.1 at the time of cancellation. `gh run cancel
      32390224043 --repo zeroemployeeorg/zero-employee` submitted, then
      verified the cancellation actually took (not merely accepted):
      `gh run view 32390224043 --json status,conclusion` -> status=completed,
      conclusion=cancelled. Done BEFORE any v0.4.3 tag existed, so no window
      where an operator could approve the stale run by habit and ship an
      incomplete release."
    gate: "gh run view 32390224043 --json status,conclusion"
  - claim: "version-bumped-changelog-folded-single-0.4.3-entry-not-stacked-on-0.4.2"
    state: SHIPPED
    commit: "zero-employee@fc6e911"
    check: "pyproject.toml version 0.4.2->0.4.3 (PATCH per docs/releasing.md's
      own rule: four bugfixes, no new verbs/features). uv.lock auto-synced
      (single-line version diff only, confirmed by git diff). CHANGELOG.md's
      existing [0.4.2] section (already complete - read in full first,
      confirmed it already documented all three of RULING-326/328/329 in the
      same evidentiary style as v0.4.1) renamed to a single [0.4.3] entry
      with a fourth bullet appended for the triage-chain-walk fix, rather
      than stacking a new [0.4.3] section on top of an unreleased [0.4.2]
      one - v0.4.2 never reached real PyPI (confirmed: pypi.org/pypi/
      zero-employee/json showed 0.4.1 at the time of this edit), so exactly
      one new entry exists in the changelog, not two. v0.3.x and earlier
      entries untouched (git diff confirms only the [0.4.2]->[0.4.3] header
      line and the new fourth bullet changed in CHANGELOG.md). `git diff
      --cached --name-only` printed before commit -> exactly CHANGELOG.md,
      pyproject.toml, uv.lock, no foreign file swept in. Committed by
      explicit pathspec (git commit ... -- CHANGELOG.md pyproject.toml
      uv.lock), pushed to origin/main - pre-push hook re-ran the full suite
      green (877 passed) before allowing the push."
    gate: "make verify"
  - claim: "readme-reviewed-in-full-confirmed-no-stale-content-tied-to-the-four-fixes"
    state: FINDING
    commit: self
    check: "Read README.md in full (356 lines). No hardcoded version number
      anywhere (install commands are bare `uv tool install zero-employee` /
      `pip install zero-employee`, PyPI badge is dynamic via shields.io) -
      confirmed by grep, not assumed. No `--mint` example anywhere in the
      file (grep confirmed). One `binds:` mention (line 176) is about
      rulings' binds: field feeding the Nutzwertanalyse citation graph for
      `--priority` - an unrelated feature to RULING-328's check_binds
      qualified-form fix, not stale. `zeo init`/`zeo equip` are documented
      only as one-line command-reference table entries with no --help
      example or claim about --help behavior - nothing here demonstrates or
      depends on the RULING-329 bug. Conclusion: README.md needs NO changes
      for this release - stated plainly rather than editing for the sake of
      it, per this stream's own instruction not to invent unnecessary
      changes."
    gate: "none - a verified absence, not a behavioral claim; README.md diff
      for this rev is empty by design"
  - claim: "readme-test-count-found-stale-but-out-of-scope-recorded-not-fixed"
    state: FINDING
    commit: self
    check: "README.md line 322-324 claims 'the full pytest suite (790+
      tests)'. `uv run pytest -q` -> 877 passed, confirmed live, same count
      SOW-1 (triage-resolved-by-chain-walk) already measured. This staleness
      predates all four of tonight's fixes (it was already wrong before
      RULING-326 landed) and is not caused by any of them - out of this
      rev's chartered scope per this stream's own instruction to fix only
      what tonight's four fixes made stale, not invent unrelated changes.
      Recorded here per circle-of-control rather than silently left
      unmentioned; not fixed in this rev."
    gate: "none - a recon finding outside this SOW's own scope, deliberately
      not actioned"
  - claim: "release-notes-mechanism-confirmed-changelog-is-the-release-notes-no-gh-release-step-exists"
    state: FINDING
    commit: self
    check: "Read docs/releasing.md's full checklist (s1-s9): no step
      creates or updates a GitHub Release anywhere. Read
      .github/workflows/publish.yml in full: no
      softprops/action-gh-release or any other GitHub-Release-creation
      action exists in any job (test/build/publish-testpypi/publish-pypi).
      pyproject.toml's Changelog URL (line 53) points at
      github.com/.../releases, but nothing in this project's actual process
      populates that page. Conclusion: CHANGELOG.md's [0.4.3] entry IS the
      release notes for this project by convention - no separate GitHub
      Release body is owed or was created, consistent with the shape the
      charter anticipated as most likely before investigating."
    gate: "none - a verified process finding, not a behavioral claim"
  - claim: "leak-scan-run-against-genuinely-fresh-v0.4.3-wheel-compared-against-v0.4.2-baseline-delta-explained"
    state: SHIPPED
    commit: self
    check: "`rm -rf dist/` executed before `uv build`; wheel mtime (stat -f
      '%Sm') cross-checked against `date` printed immediately before/after
      the build - matched to the second (Aug 20 22:14:20 2026 both), ruling
      out the stale-glob bug. Scanned dist/zero_employee-0.4.3-py3-none-
      any.whl via tools/stream-instruments/zeo-wheel-leak-scan.sh: REDACT
      class = 0 hits (same as v0.4.2 baseline). DECIDE class = 165 hits
      across the SAME 13 files as the v0.4.2 baseline (164 hits) - a
      one-hit DELTA, explicitly investigated rather than assumed harmless:
      `git diff c9d529d eee444c -- src/zero_employee/core.py | grep
      'RULING-'` shows the triage-chain-walk fix's own diff added exactly
      one new RULING-NNN-shaped literal (a source comment citing
      RULING-331), landing in core.py which was already one of the 13
      DECIDE-hit files - accounting for the entire 164->165 delta precisely.
      Not a new file, not a new leak class, not new corpus-specific data -
      one more instance of the same already-accepted shape (source-comment
      doctrine citation), directly attributable to the exact commit being
      shipped. STRUCTURAL class unchanged: 1 file
      (grandfather_manifest.toml), same already-neutered public default
      content (freeze_date=1970-01-01, empty [areas]). Per this stream's own
      instruction to STOP and report rather than assume-fine on any
      meaningful difference from baseline: this delta IS reported here in
      full, with its exact cause traced to a specific line in a specific
      commit, and judged safe to proceed on that basis rather than silently
      passed over."
    gate: "tools/stream-instruments/zeo-wheel-leak-scan.sh dist/zero_employee-0.4.3-py3-none-any.whl"
  - claim: "make-verify-green-877-tests"
    state: SHIPPED
    commit: "zero-employee@fc6e911"
    check: "make verify -> GREEN (format-check: 120 files already formatted;
      lint: all checks passed; test: 877 passed in 28.15s), run fresh after
      the version bump and changelog edit, before committing."
    gate: "make verify"
  - claim: "testpypi-rehearsal-clean-install-dod-exercised-for-real-second-cache-gotcha-found"
    state: SHIPPED
    commit: self
    check: "gh workflow run publish.yml -f target=testpypi -> run
      32418516800, watched to completion via `gh run watch --exit-status`:
      test/build/Publish-to-TestPyPI all green (upload log independently
      confirmed both files got a genuine 200 OK from test.pypi.org/legacy/,
      and pypi-publish's own log printed
      'https://test.pypi.org/project/zero-employee/0.4.3/' as the landed
      URL), Publish-to-PyPI correctly skipped (target=testpypi). REAL
      clean-machine DoD then run by hand: `uv tool uninstall zero-employee`;
      first `uv tool install --index-url test.pypi.org/simple/
      --extra-index-url pypi.org/simple/ --index-strategy
      unsafe-best-match zero-employee` resolved to 0.4.2, NOT 0.4.3 -
      investigated rather than assumed correct: confirmed via
      `curl .../pypi/zero-employee/0.4.3/json` that 0.4.3 genuinely existed
      on TestPyPI (the versioned endpoint returned it) while the aggregate
      simple index briefly still listed only up to 0.4.2 - a TestPyPI
      index-propagation lag, not a real publish failure. Re-checked the
      simple index moments later and 0.4.3 had appeared, but a second
      re-install attempt STILL resolved 0.4.2 - `uv`'s own resolver/download
      cache holding the earlier snapshot, a DISTINCT gotcha from SOW-9's
      --index-strategy finding. Fixed by adding --no-cache on top of
      --index-strategy unsafe-best-match, which then correctly installed
      zero-employee==0.4.3. `zeo --version` -> 0.4.3 (confirms the DoD ran
      against the intended build). `zeo --board` in an isolated `env -i`'d
      dir with no corpus on path -> exit 2, 'zeo: couldn't find a corpus...'
      with marker + two usage examples, no traceback.
      `ZEO_SOWS_ROOT=<real org corpus> zeo --board` -> exit 0, real board
      table rendered (154 streams, 8 projects). `zeo --help` -> exit 0,
      Typer usage panel printed. All three DoD commands from
      docs/releasing.md s7 run for real against an actually-clean,
      actually-reinstalled tool."
    gate: "none - this IS the manual clean-machine DoD the charter and
      docs/releasing.md both require in place of an automated gate"
  - claim: "v0.4.3-tagged-pushed-production-publish-queued-awaiting-pypi-environment-approval"
    state: FINDING
    commit: "zero-employee@<tag v0.4.3, pointing at fc6e911>"
    check: "git tag -a v0.4.3 -m 'zero-employee 0.4.3'; git push origin
      v0.4.3 -> succeeded on the first attempt, pre-push hook ran the full
      suite green (877 passed), no flake this time, --no-verify never used.
      `gh run list --workflow=publish.yml` showed the auto-triggered run
      (32418764604) for the v0.4.3 tag push. Polled to the gate: `gh run
      view 32418764604 --json status,jobs` shows test:completed:success,
      build:completed:success, Publish to TestPyPI:completed:skipped
      (correct - tag-push path), Publish to PyPI:waiting: - the pypi
      GitHub Environment's required-reviewer gate, exactly as
      ZEO-RELEASE-CHARTER-01 s6 and this stream's own instructions
      describe. Confirmed again via `gh run list --workflow publish.yml`:
      top row shows status=waiting for run 32418764604. This is a FINDING
      (a verified observation of current state), not yet a SHIPPED claim -
      production publish has not completed, it is queued on the operator's
      own pending approval act. I do not attempt to bypass, self-approve,
      or route around this gate."
    gate: "gh run view 32418764604 --json status,conclusion,jobs"
---

# SOW — zeo-release · Rev j (n:10) · v0.4.3: supersedes the queued, never-shipped
v0.4.2, folds in a fourth fix landed after v0.4.2 was tagged, tag pushed,
production publish awaiting operator approval

> Per the operator's explicit decision (relayed via Master, this session):
> fold `RULING-326`/`RULING-328`/`RULING-329` (`ZEO-RELEASE-SOW-9`'s own
> v0.4.2 batch, tagged but never approved) **and** the fourth fix that
> landed on `main` afterward — `triage-resolved-by-chain-walk#1`
> (`zero-employee@eee444c`) — into **one** release, `v0.4.3`, rather than
> shipping v0.4.2 as three fixes now and the fourth separately later. The
> stale queued v0.4.2 production-publish run (`gh run 32390224043`) is
> cancelled first, cleanly, so no operator can approve the wrong, incomplete
> run by habit.

## A — Cancelling the stale v0.4.2 run, verified before and after

Re-verified live (not trusted from the spawn prompt's own snapshot) that
`gh run 32390224043` was genuinely `status: waiting` with the `Publish to
PyPI` job itself `status: waiting` — confirmed via `gh run view 32390224043
--json status,conclusion,jobs`. Also independently re-confirmed real PyPI
had never shipped v0.4.2: `curl https://pypi.org/pypi/zero-employee/json`
showed `info.version: 0.4.1`. Cancelled via `gh run cancel 32390224043`;
verified the cancellation **actually took** (not merely accepted) via a
follow-up `gh run view` showing `status: completed`, `conclusion:
cancelled`. This happened before any `v0.4.3` tag existed, closing the
window where an operator could approve the stale, incomplete run.

## B — Version bump and changelog fold

`pyproject.toml` `0.4.2 -> 0.4.3` (PATCH, per `docs/releasing.md`'s own
rule — four bugfixes, no new verbs/features). `uv.lock` auto-synced
(single-line version diff only).

`CHANGELOG.md`'s existing `[0.4.2]` section was read in full first, not
assumed — it already documented all three of `RULING-326`/`328`/`329` in
the same evidentiary style as the `[0.4.1]` entries, complete and correct.
Renamed to a single `[0.4.3] - 2026-08-20` entry with a fourth bullet
appended for the `triage-resolved-by-chain-walk` fix, written in the same
register (root cause, measured symptom, the fix, what stayed unchanged).
**Exactly one new entry exists**, not two stacked sections — confirmed
before editing that v0.4.2 never reached real PyPI, so there is nothing to
preserve as a distinct, actually-shipped `[0.4.2]` record. `v0.4.1` and
earlier entries are untouched (confirmed by diff).

## C — README.md: read in full, no changes needed

Read all 356 lines. No hardcoded version anywhere (bare install commands,
dynamic PyPI badge). Grepped explicitly for `--mint` (zero hits) and
`binds:` (one hit, about the unrelated `--priority` Nutzwertanalyse
citation graph, not `check_binds`'s qualified-form resolution). `zeo
init`/`zeo equip` appear only as one-line command-reference rows with no
`--help` example — nothing here demonstrates the RULING-329 bug. **No
README changes made** — stated plainly rather than editing for the sake of
it, per instruction.

One genuinely stale line found and recorded but deliberately **not**
fixed: line 322–324 claims "the full pytest suite (790+ tests)" against a
real, current count of 877. This predates all four of tonight's fixes (it
was already wrong before `RULING-326` landed) — out of this rev's
chartered scope, which is to fix what tonight's four fixes made stale, not
sweep in unrelated pre-existing staleness. Recorded here per
circle-of-control.

## D — Release notes: confirmed CHANGELOG.md is the mechanism, no GitHub Release step exists

Read `docs/releasing.md`'s full checklist (steps 1–9): no step creates or
updates a GitHub Release. Read `.github/workflows/publish.yml` in full:
no `softprops/action-gh-release` or equivalent action in any job.
`pyproject.toml`'s `Changelog` URL points at the GitHub Releases page, but
nothing in this project's actual process populates it. **CHANGELOG.md's
`[0.4.3]` entry IS the release notes** by this project's convention — no
separate artifact owed or created.

## E — Leak scan: fresh wheel, one explained delta from the v0.4.2 baseline

`rm -rf dist/` before `uv build`; wheel mtime cross-checked against `date`
immediately before/after — matched to the second, ruling out a stale-glob
read. Scanned via `tools/stream-instruments/zeo-wheel-leak-scan.sh`:

- **REDACT: 0** (same as baseline).
- **DECIDE: 165 hits across the same 13 files** — the v0.4.2 baseline was
  164. **This delta was investigated, not waved through**, per this
  stream's own instruction to stop and report any meaningful difference:
  `git diff c9d529d eee444c -- src/zero_employee/core.py | grep
  'RULING-'` shows the triage-chain-walk fix's own commit added exactly one
  new `RULING-NNN`-shaped literal — a source comment citing `RULING-331` —
  landing in `core.py`, already one of the 13 DECIDE-hit files. That one
  line accounts for the entire 164→165 delta precisely: not a new file, not
  a new leak class, not new corpus-specific data, just one more instance of
  the already-accepted shape (a source-comment doctrine citation),
  attributable to the exact commit being shipped.
- **STRUCTURAL: 1 file**, unchanged — `grandfather_manifest.toml`, same
  already-neutered public default content.

Judged safe to proceed on this explicit, traced basis rather than either
assuming byte-identity-to-baseline (false) or halting on an unexplained
number (also wrong, since the cause is fully accounted for).

## F — `make verify`, commit, push

`make verify` GREEN fresh after the edits: format-check clean (120 files),
lint clean, **877 passed**. Staged and committed by **explicit pathspec**
(`git commit ... -- CHANGELOG.md pyproject.toml uv.lock`) — `git diff
--cached --name-only` printed first, confirmed exactly those three files.
Pushed to `origin/main` (`fc6e911`, on top of `eee444c` which was already 1
commit ahead of `origin/main` at spawn) — pre-push hook re-ran the full
suite green before allowing it.

## G — TestPyPI rehearsal: two real gotchas found, neither bypassed

`gh workflow run publish.yml -f target=testpypi` → run `32418516800`,
watched to completion: `test`/`build`/`Publish to TestPyPI` all green.
Independently confirmed the upload itself succeeded (not merely trusting CI
green): the job's own log shows two genuine `200 OK` responses from
`test.pypi.org/legacy/` and prints `https://test.pypi.org/project/
zero-employee/0.4.3/` as the landed URL.

**Real clean-machine DoD run by hand surfaced two distinct, real gotchas
in sequence**, both diagnosed with evidence rather than assumed:

1. First install attempt (with `--index-strategy unsafe-best-match`, the
   fix `SOW-9` already found) resolved `0.4.2`, not `0.4.3`. Investigated:
   `curl .../pypi/zero-employee/0.4.3/json` confirmed `0.4.3` genuinely
   existed on TestPyPI already — its own versioned endpoint returned it —
   while the aggregate **simple index** briefly still listed only up to
   `0.4.2`. A propagation lag on TestPyPI's own index, not a publish
   failure.
2. Re-checked the simple index moments later; `0.4.3` had appeared. A
   **second** install attempt still resolved `0.4.2` — this time `uv`'s own
   resolver/download cache holding the earlier snapshot from the first
   attempt, a **distinct** gotcha from #1 and from `SOW-9`'s own finding.
   Fixed by adding `--no-cache` on top of `--index-strategy
   unsafe-best-match`; the third attempt correctly installed
   `zero-employee==0.4.3`.

Then the three DoD commands, each actually executed against the real
reinstalled `0.4.3` build:
- `zeo --version` → `0.4.3`.
- `zeo --board` in an isolated `env -i`'d dir with no corpus on path →
  **exit 2**, the honest no-corpus message, no traceback.
- `ZEO_SOWS_ROOT=<real org corpus> zeo --board` → **exit 0**, real board
  (154 streams, 8 projects).
- `zeo --help` → **exit 0**, Typer usage panel.

## H — Tag pushed; production publish reached the gate, exactly as expected

`git tag -a v0.4.3 -m "zero-employee 0.4.3"`; `git push origin v0.4.3`
succeeded on the **first** attempt — pre-push hook ran the full suite green
(877 passed), no flake this time, `--no-verify` never used.

`gh run list --workflow=publish.yml` showed the auto-triggered run
`32418764604` for the `v0.4.3` tag push. Polled to completion of the
non-gated jobs: **`test: success`**, **`build: success`**, **`Publish to
TestPyPI: skipped`** (correct — tag-push path, not manual dispatch),
**`Publish to PyPI: waiting`** — the `pypi` GitHub Environment's
required-reviewer gate. Confirmed twice, independently: once via `gh run
view --json status,jobs`, once via `gh run list --workflow publish.yml`
showing the top row as `status: waiting`. This is the correct, expected
stop per `ZEO-RELEASE-CHARTER-01` §6 and this stream's own instructions —
**I do not attempt to approve it, self-approve, or route around it.**

## I — Discipline ledger

- **Cancel-before-supersede, verified not assumed**: re-checked
  `32390224043`'s status live before cancelling (matching this stream's own
  instruction not to trust the spawn prompt's snapshot), then verified the
  cancellation actually landed rather than trusting the submit
  acknowledgment alone.
- **Real PyPI checked directly, twice**: once before cancelling the stale
  run (confirming v0.4.2 never shipped), once implicitly through the whole
  release (production publish stops at the gate, never touching real PyPI
  without operator approval).
- **Circle of control**: the README test-count staleness (§C) and the
  `uv` resolver-cache gotcha (§G) are both recorded plainly rather than
  silently fixed-and-hidden or silently ignored — the former is out of this
  rev's scope, the latter is in-scope and was fixed live as part of running
  the DoD.
- **Never assume a number matches baseline**: the leak-scan's 164→165 delta
  (§E) was traced to its exact cause in a specific commit rather than
  either dismissed as "close enough" or treated as a stop-everything
  emergency — the correct middle path the instructions asked for.
- **Never self-authorize past an operator checkpoint**: stopped cleanly at
  `Publish to PyPI: waiting` for `v0.4.3`, exactly as `SOW-9` did for
  `v0.4.2`, and did not attempt approval, did not treat the wait as a
  failure, did not treat cancelling the OLD run as license to push through
  the NEW one unapproved.
- **Channel audit**: all decisions and findings this session — the
  cancel-before-supersede sequencing, the changelog-fold structure, the
  README no-change verdict, the release-notes-mechanism finding, the
  leak-scan delta investigation, and both TestPyPI gotchas — are filed in
  this SOW, none left in chat-only form.

## J — Resume pointer

`restaufwand: 1` — the production publish itself, identical shape to
`SOW-9`'s own close. `next_three_acts`: operator approves the `pypi`
environment deployment for run `32418764604`; once it completes, re-run the
clean-machine DoD against REAL `pypi.org` (worth checking whether the
`--no-cache` gotcha from §G recurs there too, or was specific to the
TestPyPI propagation-lag interaction); file the `CLOSEOUT` rev citing the
completed run id and the real-PyPI DoD output. The README test-count
staleness from §C remains a small, separate, unblocking follow-on for
whoever next touches that file.

- zeo-release, 2026-08-20
