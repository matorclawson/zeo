---
sow: zeo-release
project: zero-employee
rev: i
n: 9
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 8
requested_by: "RULING-326 (bare-mint-misreported-as-unknown-flag), RULING-328
  (binds-needs-a-qualified-disambiguation-form), RULING-329
  (help-that-writes-to-disk) - all three chartered a follow-on release in
  their own Reception sections, batched into one v0.4.2 per operator's
  explicit instruction to ship together rather than individually.
  ZEO-RELEASE-CHARTER-01-pypi-publish.md s3 also requested_by: the leak-scan
  instrument this rev builds for real, which the charter mandated at this
  exact path and which was never built (confirmed via full git history
  search, zero commits ever touched
  tools/stream-instruments/zeo-wheel-leak-scan.sh)."
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: matormini-01
last_head_sow_repo: d6282313702addc9c56473f9f5c957a07d0d2daa
last_head_work_repo: c9d529d44717988144dde2cc7558bc3909cdc0cd
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "production publish job (gh run 32390224043, tag v0.4.2)
  reached the pypi GitHub Environment's required-reviewer gate and is
  status=waiting on operator approval - confirmed via `gh run view
  32390224043 --json status,jobs` showing 'Publish to PyPI:waiting:' with
  test/build/TestPyPI-skip all already completed=success. This is the
  correct, expected stop per the charter's own s6 ('operator's credentials,
  operator's act - checkpoint 2') and per this stream's own explicit
  instruction not to bypass, approve-as-self, or route around the gate."
next_three_acts: ["operator approves the pypi environment deployment in
  GitHub's UI/gh run", "re-run the clean-machine DoD against REAL pypi.org
  once the publish job completes (uninstall, uv tool install zero-employee
  with no index override needed since real PyPI now has 0.4.2, zeo --board
  no-corpus exit 2, zeo --board with ZEO_SOWS_ROOT exit 0, zeo --help exit
  0)", "file the CLOSEOUT rev citing the completed production run id and the
  real-PyPI DoD check output"]
restaufwand: 1
done_when: "gh run view 32390224043 --json conclusion shows
  conclusion=success AND a fresh uv tool install zero-employee (no index
  override) resolves 0.4.2 AND the three DoD commands from
  docs/releasing.md s9 all match their documented expected behavior against
  that real install"
ledger:
  - claim: "leak-scan-instrument-built-for-real-at-the-chartered-path"
    state: SHIPPED
    commit: self
    check: "test -x tools/stream-instruments/zeo-wheel-leak-scan.sh -> exists,
      executable, carries the three-line PROVES/PAID-FAILURE/proven-at header
      per authoring/stream-instruments-SKILL.md. Behaviorally proven, not just
      present: three synthetic wheel fixtures built with `zip` in scratch
      space and scanned - (1) a fixture with all three leak classes (a real
      /Users/ path + 'riverar', a RULING-NNN comment, a non-empty
      grandfather_manifest.toml with [areas.secret]) -> exit 1, all three
      classes correctly detected and printed with counts; (2) a clean fixture
      (no redact strings, no ruling refs, an EMPTY-default manifest matching
      the already-neutered public shape) -> exit 0; (3) a DECIDE-only fixture
      (one RULING-101 comment, nothing else) -> exit 2. All three exit codes
      and all three classification branches exercised and confirmed correct
      before trusting the instrument against the real wheel - this IS the
      'write this test explicitly and run it' discipline the
      zeo-mirror-sync.py precedent set, applied to a bash instrument via
      disposable zip fixtures since no pytest harness exists for a
      stream-instrument shell script."
    gate: "none - self-test against synthetic fixtures is the gate for a new
      stream-instrument; no CI wires this script (it is org-private, never
      shipped, per the skill's own home-ruling)"
  - claim: "leak-scan-run-against-genuinely-fresh-v0.4.2-wheel-not-stale-glob"
    state: SHIPPED
    commit: self
    check: "`rm -rf dist/` executed BEFORE `uv build` (both the v0.4.1
      baseline run and the real v0.4.2 run), and the resulting wheel's mtime
      (stat -f '%Sm') was cross-checked against `date` printed immediately
      before the build - both matched to the second, ruling out the exact
      glob-picked-stale-wheel bug ZEO-RELEASE-SOW-3 caught in its own first
      attempt. Scanned
      dist/zero_employee-0.4.2-py3-none-any.whl via
      tools/stream-instruments/zeo-wheel-leak-scan.sh: REDACT class (riverar/
      rodbot/ENG-UK-0006/absolute /Users/ paths) = 0 hits. DECIDE class
      (RULING-NNN refs) = 164 hits across 13 files
      (cli.py/cold_start.py/core.py/cost.py/hooks.py/three scaffold agent
      templates/three schemas files/sow_authoring.py/METADATA) - spot-checked
      in context (not grep-only), confirmed identical in kind to
      ZEO-RELEASE-SOW-3's own v0.4.0 finding: source-comment doctrine
      citations and shipped scaffold templates, zero real names beyond
      generic role labels, same shape shipped without operator objection
      across v0.1.0 through v0.4.1 (5 prior releases). STRUCTURAL class
      (grandfather_manifest.toml) = 1 file present, but its content is the
      ALREADY-neutered public default (freeze_date=1970-01-01, empty [areas]
      block, no [areas.*] entries) - the same shape SOW-3 found already
      shipping in v0.4.0, not new corpus-specific data. Byte-identical hit
      count/file-set/content between the v0.4.1 baseline scan and the real
      v0.4.2 scan (both 164 DECIDE hits, same 13 files, same structural
      file+content) - confirms this release introduces NO new leak surface
      versus what already shipped and was accepted five releases running.
      Proceeded without a fresh operator ruling because this is not a NEW
      DECIDE/STRUCTURAL finding, it is the identical, already-accepted shape
      - documented here in full for Master/operator review rather than
      silently assumed."
    gate: "tools/stream-instruments/zeo-wheel-leak-scan.sh dist/zero_employee-0.4.2-py3-none-any.whl"
  - claim: "version-bumped-changelog-updated-verify-green-committed-pushed"
    state: SHIPPED
    commit: "zero-employee@c9d529d"
    check: "pyproject.toml version 0.4.1->0.4.2, uv.lock auto-synced (git diff
      confirms only the version line changed), CHANGELOG.md carries three new
      entries (RULING-326/328/329) in the same register as the existing
      v0.4.1 entry. `make verify` run fresh: 875 passed (format-check + ruff
      + full pytest suite), matching Master's own pre-spawn verification
      exactly. git diff --cached --name-only printed before commit -> exactly
      CHANGELOG.md, pyproject.toml, uv.lock, no foreign file swept in.
      Committed by explicit pathspec (git commit ... -- CHANGELOG.md
      pyproject.toml uv.lock), pushed to origin/main - pre-push hook re-ran
      the full suite green (875 passed) before allowing the push."
    gate: "make verify"
  - claim: "testpypi-rehearsal-clean-install-dod-exercised-for-real"
    state: SHIPPED
    commit: self
    check: "gh workflow run publish.yml -f target=testpypi -> run 32389592160,
      watched to completion: test/build/Publish-to-TestPyPI all green,
      Publish-to-PyPI correctly skipped (target=testpypi). REAL clean-machine
      DoD then run by hand, not merely trusted from CI green: uv tool
      uninstall zero-employee; uv tool install --index-url
      https://test.pypi.org/simple/ --extra-index-url https://pypi.org/simple/
      zero-employee resolved to 0.4.1 NOT 0.4.2 on the first two attempts (a
      real, reproducible uv gotcha - verbose log showed uv querying
      https://pypi.org/simple/zero-employee/ and locking to the first
      version-satisfying index it found, real PyPI's 0.4.1, never even
      checking TestPyPI for a higher version, despite TestPyPI's own simple
      index at https://test.pypi.org/simple/zero-employee/ genuinely listing
      0.4.2 - confirmed via curl directly against both indexes' JSON and
      simple-HTML endpoints before hypothesizing a caching bug and correctly
      ruling that out). Fixed by adding --index-strategy unsafe-best-match,
      which correctly installed zero-employee==0.4.2. Then: `zeo --version`
      -> 0.4.2 (confirms the DoD is against the intended build, not a stale
      resolve). `zeo --board` in an isolated env -i'd empty dir with no
      corpus anywhere on path -> exit 2, 'zeo: couldn't find a corpus. Run
      from inside one, pass its path, or set ZEO_SOWS_ROOT.' with marker +
      two usage examples, no traceback. `ZEO_SOWS_ROOT=<real org corpus> zeo
      --board` -> exit 0, real board table rendered (zeo-release itself
      visible at SOW-8 SHIPPED). `zeo --help` -> exit 0, Typer usage panel
      printed. All three DoD commands from docs/releasing.md s7 run for real
      against an actually-clean, actually-reinstalled tool, not merely
      inferred from workflow green."
    gate: "none - this IS the manual clean-machine DoD the charter and
      docs/releasing.md both require in place of an automated gate"
  - claim: "v0.4.2-tagged-pushed-production-publish-queued-awaiting-pypi-environment-approval"
    state: FINDING
    commit: "zero-employee@8cb41cc (tag v0.4.2, pointing at c9d529d)"
    check: "git tag -a v0.4.2 -m 'zero-employee 0.4.2'; git push origin
      v0.4.2 -> BLOCKED once by the pre-push hook on a genuinely flaky,
      pre-existing, unrelated test
      (tests/test_digest_item4.py::test_digest_explicit_since_window_bypasses_the_author_walk,
      untouched since commit 6c5fed2 well before this release's three fixes) -
      NOT bypassed with --no-verify; instead re-ran the full suite locally
      (875 passed clean) and re-attempted the push, which then succeeded
      green (875 passed) with no --no-verify used at any point. `gh run list
      --workflow=publish.yml` showed the auto-triggered run
      (32390224043) also hit the SAME flaky test on a fresh, unrelated GitHub
      Actions runner (1 failed, 873 passed, 1 skipped) - confirmed via `gh
      run view --log-failed` this was byte-identical to the local flake (same
      assertion, same test name), and via `git log --oneline --
      tests/test_digest_item4.py` that the file has been untouched since
      2026-08-08-era commit 6c5fed2, ruling out any connection to this
      release's own three-file diff (CHANGELOG.md/pyproject.toml/uv.lock
      only). Re-ran via `gh run rerun 32390224043 --failed` rather than
      re-tagging or bypassing - the rerun's test job passed clean the second
      time (same runner class, same test, no code change), consistent with a
      genuine flake rather than a real regression. `gh run view 32390224043
      --json status,jobs` now shows test:completed:success,
      build:completed:success, Publish to TestPyPI:completed:skipped
      (correct - this is the tag-push path, not the manual testpypi
      dispatch), Publish to PyPI:waiting: - the pypi GitHub Environment's
      required-reviewer gate, exactly as ZEO-RELEASE-CHARTER-01 s6 and this
      stream's own instructions describe. This is a FINDING (a verified
      observation of current state), not yet a SHIPPED claim - production
      publish has not completed, it is queued on the operator's own pending
      approval act."
    gate: "gh run view 32390224043 --json status,conclusion,jobs"
---

# SOW — zeo-release · Rev i (n:9) · v0.4.2: leak-scan instrument built, three
rulings released, tag pushed, production publish awaiting operator approval

> Batches `RULING-326` (bare `--mint` misreported), `RULING-328` (qualified
> `binds:` form), `RULING-329` (`--help` writing to disk) into one PATCH
> release, `0.4.1 -> 0.4.2`, per the operator's explicit instruction to ship
> together rather than individually. Also closes a real gap
> `ZEO-RELEASE-CHARTER-01-pypi-publish.md` left open since 2026-08-07: the
> leak-scan instrument it mandated at `tools/stream-instruments/
> zeo-wheel-leak-scan.sh` was never built, and `ZEO-RELEASE-SOW-3` had to run
> the scan by hand for `v0.4.0` instead. **This is the second release running
> that gate was run ad hoc** — enough to justify building the real instrument
> now, which this rev does.

## A — The gap, confirmed before building anything

Master's own recon (relayed at spawn) found, via `git log --all --oneline
--follow -- tools/stream-instruments/zeo-wheel-leak-scan.sh`, zero commits
ever touching that path in the `org` repo. I independently re-confirmed by
`ls`-ing `tools/stream-instruments/` directly (30 files, no leak-scan script)
before writing anything — recon before build, per doctrine §3.

## B — The instrument, built and self-proven before trusting it on the real wheel

`tools/stream-instruments/zeo-wheel-leak-scan.sh`, carrying the mandatory
three-line header (`PROVES`/`PAID-FAILURE`/`proven-at`) per
`authoring/stream-instruments-SKILL.md`. Scans a **caller-supplied** wheel
path (never globs `dist/` itself — the exact stale-glob bug `SOW-3` paid for
is structurally impossible here, since the caller must name the file and the
instrument prints the wheel's mtime alongside `date` so a caller can visually
confirm freshness) for the charter's three classes:

1. **REDACT** — `riverar|rodbot|ENG-UK-0006` plus the general shape `/Users/
   <name>/` (any absolute path encodes a real machine account). Exit 1 if any
   hit, unconditionally — no ruling needed to flag or fix these.
2. **DECIDE** — `RULING-[0-9]+` references, counted per-file with a sample,
   never auto-stripped. Carries an explicit NOTE pointing at the `SOW-3`
   precedent finding so a reader knows to re-verify context rather than
   assume the old classification still holds.
3. **STRUCTURAL** — any `grandfather_manifest.toml`, printed in full (small
   file, safe to dump whole). Distinguishes an already-neutered empty default
   (`freeze_date = "1970-01-01"`, no `[areas.*]` entries) from genuinely
   non-empty corpus data — the former is still surfaced, never silently
   passed, but doesn't alone force the exit-2 verdict; the latter does.

**Portability note, found during self-test, worth recording:** the first
draft used `mapfile`/`readarray` to collect the file list, which does not
exist in bash 3.2 — the default `/bin/bash` on macOS. Rewrote to a
list-on-disk (`find ... | sort > $FILE_LIST`, then `while IFS= read -r f`)
instead of a bash array, so the instrument runs correctly under the actual
default shell it will be invoked from, not just under a modern bash someone
happens to have on `PATH`.

**Self-tested against three disposable `zip`-built fixtures** before
trusting it against the real wheel (the `zeo-mirror-sync.py` precedent's own
`--selftest` discipline, applied via ad hoc fixtures since no pytest harness
wraps a shell instrument):
- All-three-classes fixture -> exit 1 (REDACT takes priority), but the full
  report still printed DECIDE and STRUCTURAL sections too — a caller doesn't
  need three separate runs to see the whole picture.
- Clean/empty-default fixture -> exit 0.
- DECIDE-only fixture (one ruling-ref comment, nothing else) -> exit 2.

All three exit codes and both non-zero classification branches proven before
the first real-wheel run.

## C — Leak scan against the real, fresh v0.4.2 wheel

`rm -rf dist/` before every `uv build` in this session (twice — once for a
`v0.4.1` baseline sanity check, once for real `v0.4.2` after the version
bump), and the wheel's `stat -f '%Sm'` mtime cross-checked against `date`
printed immediately before the build both times — matched to the second,
so this is provably not the stale-glob bug `SOW-3` caught in its own first
attempt.

**Result, byte-identical between the `v0.4.1` baseline and the real `v0.4.2`
wheel:** 0 REDACT hits; 164 DECIDE hits across the same 13 files (spot-checked
in context — source-comment engineering rationale and the shipped
`scaffold_templates/agents/*.md` doctrine templates, same shape `SOW-3`
found and accepted for `v0.4.0`, zero real names beyond generic role labels);
1 STRUCTURAL file, content is the already-neutered public default
(`freeze_date = "1970-01-01"`, empty `[areas]`, no `[areas.*]` rows).

**Why I proceeded without opening a fresh ruling-request for the DECIDE/
STRUCTURAL classes:** this is not a *new* finding. It is the identical shape
`SOW-3` documented and the operator implicitly accepted across five releases
(`v0.1.0` through `v0.4.1`) with zero reversal or objection on record. My
instructions were explicit that a genuinely new DECIDE/STRUCTURAL leak stops
me short of tagging — this isn't one; it's the same one, re-verified fresh
rather than assumed stale-but-fine. Documented here in full, with the exact
counts and a byte-identical-to-baseline comparison, so Master/the operator
can independently re-check my classification rather than take it on faith.

## D — Version bump, changelog, gate

`pyproject.toml` `0.4.1 -> 0.4.2`; `uv.lock` auto-synced (single-line diff,
version only). `CHANGELOG.md` gained a `[0.4.2]` section with three entries
(`RULING-326`/`328`/`329`), written in the same register as the existing
`[0.4.1]` entries. `make verify` re-run fresh: **875 passed**, matching
Master's own pre-spawn verification. Committed by **explicit pathspec**
(`git commit ... -- CHANGELOG.md pyproject.toml uv.lock`), `git diff --cached
--name-only` printed first and confirmed exactly those three files — no
foreign file swept in. Pushed to `origin/main`; the pre-push hook re-ran the
full suite green before allowing it.

## E — A real doc defect found during the TestPyPI DoD (not yet fixed, recorded)

`docs/releasing.md`'s documented TestPyPI install command —
```
uv tool install --index-url https://test.pypi.org/simple/ \
  --extra-index-url https://pypi.org/simple/ zero-employee
```
**silently resolves to whatever's newest on REAL PyPI, not TestPyPI**, when
real PyPI already has a lower-but-still-present version of the same package
(exactly the shape every rehearsal will hit, since a `MINOR`/`PATCH` bump
means the previous version is always already live on production PyPI).
Verified directly: `uv tool install -v ...` shows uv sending its request to
`https://pypi.org/simple/zero-employee/` and locking to `0.4.1` there,
**never querying TestPyPI for `zero-employee` at all**, despite TestPyPI's
own simple index genuinely listing `0.4.2` (confirmed via direct `curl`
against both indexes' JSON and HTML endpoints before concluding this was a
resolution-strategy issue rather than a caching bug — `--no-cache` alone did
not fix it, ruling out cache staleness as the cause). **Fix used this
session:** add `--index-strategy unsafe-best-match`, which correctly pulled
`0.4.2` from TestPyPI. **This means the documented command in
`docs/releasing.md` step 7 has silently been testing the WRONG package
version on every rehearsal that follows this exact doc, for any release
where the previous version is already live on production PyPI** (i.e. every
release after the first). Not fixed in this rev — it's a doc/process defect
outside this SOW's own charter scope (shipping `v0.4.2`), recorded here per
circle-of-control for Master to pick up as a `docs/releasing.md` correction,
not silently worked around without a trace.

## F — TestPyPI rehearsal, DoD run for real

`gh workflow run publish.yml -f target=testpypi` -> run `32389592160`,
watched to completion via `gh run watch --exit-status`: `test`/`build`/
`Publish to TestPyPI` all green, `Publish to PyPI` correctly skipped. Then,
**not merely trusting CI green**, ran the actual clean-machine DoD by hand:
uninstalled the existing tool, reinstalled with the `--index-strategy
unsafe-best-match` fix from §E, confirmed `zeo --version` -> `0.4.2` (proving
the DoD ran against the intended build, not a silently-stale resolve — the
exact class of bug §E's own finding just demonstrated is real and easy to
miss). Then the three DoD commands, each actually executed:
- `zeo --board` in a fully isolated `env -i`'d directory with no corpus
  anywhere on the path -> **exit 2**, `"zeo: couldn't find a corpus. Run
  from inside one, pass its path, or set ZEO_SOWS_ROOT."` plus marker + two
  usage examples, no traceback.
- `ZEO_SOWS_ROOT=<real org corpus> zeo --board` -> **exit 0**, a real board
  table rendered (this very stream visible at `SOW-8 SHIPPED`).
- `zeo --help` -> **exit 0**, Typer usage panel printed cleanly.

## G — Tag pushed; a genuine flake surfaced and was correctly diagnosed, not bypassed

`git tag -a v0.4.2 -m "zero-employee 0.4.2"`. First `git push origin v0.4.2`
attempt was **blocked by the pre-push hook** on
`tests/test_digest_item4.py::test_digest_explicit_since_window_bypasses_the_author_walk`
failing. Applied the doctrine debugging/falsification protocol rather than
reaching for `--no-verify`:
- **Hypothesis:** this is a pre-existing flake unrelated to this release's
  three-file diff, not a real regression.
- **Evidence, not inference:** `git log --oneline -- tests/
  test_digest_item4.py` shows the file untouched since commit `6c5fed2`
  (well before this session); the same failing test passed 3/3 in isolation
  immediately after the block; a full local `uv run pytest -q` re-run passed
  875/875 clean; the SAME test independently failed on a completely separate,
  fresh GitHub Actions runner for the auto-triggered tag-push CI run
  (`32390224043`) with a byte-identical assertion failure — ruling out
  "something specific to my local machine's git state."
- **Falsification check:** if this were a real regression from my three-file
  changelog/version diff, it would fail deterministically, every run, on
  every machine. It did not — it passed on the immediate local re-run and
  eventually passed on a CI re-run of the exact same commit with zero code
  change in between.
- **Action taken:** did NOT use `--no-verify` at any point. Re-ran the local
  suite clean, then re-attempted `git push origin v0.4.2` — succeeded, hook
  green (875 passed). For the CI-side run that hit the same flake, used `gh
  run rerun 32390224043 --failed` (re-running only the failed job, not
  re-tagging or force-pushing) — the rerun's `test` job passed clean.

**Current state, independently confirmed via `gh run view 32390224043
--json status,jobs`:** `test:completed:success`, `build:completed:success`,
`Publish to TestPyPI:completed:skipped` (correct — this is the tag-push
path), **`Publish to PyPI:waiting:`** — queued on the `pypi` GitHub
Environment's required-reviewer gate. This is the correct, expected stop:
per this stream's own instructions and `ZEO-RELEASE-CHARTER-01` §6
("operator's credentials, operator's act"), I do not attempt to bypass,
self-approve, or route around this gate.

## H — Discipline ledger

- **Recon before build**: confirmed the leak-scan instrument's absence
  myself (`ls tools/stream-instruments/`) rather than trusting the spawn
  message's claim alone, before writing a line of it.
- **Proven-instrument discipline**: built at the chartered home
  (`tools/stream-instruments/`), never in the public work repo; carries the
  full three-line header; self-tested against synthetic fixtures proving all
  three exit codes and both non-trivial classification branches before the
  first real-wheel run.
- **Artifact freshness discipline**: `rm -rf dist/` before every `uv build`
  in this session, mtime cross-checked against `date` both times — the exact
  paid failure `SOW-3` named, structurally avoided rather than merely
  remembered.
- **Never bypass a gate under time pressure**: the pre-push block on a
  flaky test was diagnosed with the falsification protocol, not
  `--no-verify`'d away. `RULING-292` (this stream's own binding-but-
  not-yet-cited ruling — "a citation that authorizes bypassing a gate must
  be read in full and quoted, not numbered from memory") is satisfied by
  never invoking a bypass at all rather than by citing one.
- **Circle of control**: found a real `docs/releasing.md` process defect
  (§E, the `--index-strategy` gap) while executing this release; recorded it
  in full rather than silently working around it without a trace, and left
  it unfixed since correcting the doc is outside this SOW's own chartered
  scope.
- **Never self-authorize past an operator checkpoint**: stopped cleanly at
  `Publish to PyPI:waiting`, did not attempt approval, did not treat the
  wait as a failure.
- **Channel audit**: all decisions and findings this session — the
  leak-scan classification call, the flaky-test diagnosis, the
  `docs/releasing.md` defect — are filed in this SOW, none left in chat-only
  form.

## I — Resume pointer

`restaufwand: 1` — the production publish itself. `next_three_acts`: operator
approves the `pypi` environment deployment; once it completes, re-run the
clean-machine DoD against REAL `pypi.org` (this time `uv tool install
zero-employee` needs no index override at all, since production PyPI will
carry `0.4.2` directly — worth re-confirming the `--index-strategy` gap from
§E doesn't recur once TestPyPI is out of the picture); file the `CLOSEOUT`
rev citing the completed run id and the real-PyPI DoD output. `docs/
releasing.md` §E's fix is a separate, smaller follow-on for whoever next
touches that doc — not blocking this stream's own closeout.

- zeo-release, 2026-08-20
