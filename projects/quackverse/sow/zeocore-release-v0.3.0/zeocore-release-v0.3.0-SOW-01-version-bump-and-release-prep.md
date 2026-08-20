---
sow: zeocore-release-v0.3.0
n: 1
schema_rev: 17
project: quackverse
status: HELD
lifecycle: HANDOVER
standdown_cause: DOD-MET
standdown_ground: "every ledger claim in this SOW's own frontmatter is
  SHIPPED and check-verified (pre/post make verify-full green,
  built-artifact METADATA reads 0.3.0, real CI run 32409382746 green);
  the only remaining acts (merge to main, second gate on main, tag+push
  v0.3.0) are explicitly out of this stream's chartered scope per the
  operator's own hard boundary, not a blocker this stream hit"
next_three_acts: ["Master reviews PR #2
  (https://github.com/zeroemployeeorg/zeocore/pull/2)", "Master merges
  --no-ff to zeocore main per the org's standing merge ritual and gates
  a second time on main", "Master cuts and pushes the v0.3.0 tag,
  firing publish.yml toward real PyPI"]
resolved_by: null
issue_first: true
requested_by: "operator directive via Master spawn, 2026-08-20: prepare and
  cut zeocore's next release (v0.2.0 -> v0.3.0, semver MINOR), following
  3336adeb (the v0.2.0 release-prep commit) as the literal template.
  Explicit hard boundary: do not cut/push the v0.3.0 tag, do not trigger
  publish.yml, do not merge to zeocore's main -- prepare the
  release-ready commit only, tag+publish is Master's act after a second
  gate on main."
created: 2026-08-20
updated: 2026-08-20
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore-release-v0.3.0
branch: release/v0.3.0
last_host: rodbot
last_head_sow_repo: 34a0519a90e45786f7c952723e6934d24011f678
last_head_work_repo: 301872875539837e7fe8c0e938fd56a2a38d8c83
done_when: |
  make verify-full exits 0 on a clean install of the release/v0.3.0
  branch both BEFORE and AFTER the version-bump edits (grep-verified zero
  FAILED lines in both full logs); pyproject.toml and
  src/zeo_core/__init__.py both read "0.3.0" and agree; a repo-wide grep
  for the literal string "0.2.0" finds only historical
  CHANGELOG.md/RELEASE_NOTES.md references to the real 0.2.0 release plus
  one unrelated "ruff>=0.2.0" dev-dependency pin, nothing else;
  adapters/http/app.py and adapters/mcp/server.py confirmed (by direct
  read) still sourcing version from zeo_core.__version__, not
  re-hardcoded; sdist+wheel built via `make build` and the real
  *.dist-info/METADATA and PKG-INFO inspected directly, both reading
  "Version: 0.3.0"; branch pushed, PR opened, a real GitHub Actions CI
  run watched to completion via `gh run watch <id> --exit-status` and
  confirmed green. ACHIEVED this session -- see ledger. NOT done, and
  explicitly out of this stream's scope per the operator's hard boundary:
  cutting/pushing the v0.3.0 tag, triggering publish.yml, merging to
  zeocore's main.
restaufwand: |
  0 for the chartered scope (version-bump release prep, gated twice,
  built-artifact-verified, real CI green). What remains is explicitly
  NOT this stream's to do: Master (a) rebases/merges this PR to
  zeocore's main via --no-ff per the org's standing merge ritual, (b)
  gates a second time on main itself, (c) only then cuts and pushes the
  `v0.3.0` git tag, which is what actually fires publish.yml's
  tag-push trigger toward real PyPI. Nothing else carried forward --
  the two pre-existing gaps named in CHANGELOG.md's "Named, not fixed"
  section (drive/operations/*.py dead code; integration_id vs
  entry-point-key naming mismatch) are calendar-stream restaufwand, not
  this release-prep stream's; re-confirmed still present and still
  correctly un-fixed here (out of this stream's own circle-of-control,
  CLAUDE.md s7), not silently absorbed into this release.
ledger:
  - claim: minor-bump-reasoning-independently-confirmed-not-assumed
    state: SHIPPED
    commit: zeocore@dd31102f (base) / zeocore@30187287 (release commit)
    check: "cd /Users/rodbot/code/zeroemployeeorg/zeocore && git log --oneline
      v0.2.0..origin/main -> exactly two commits (the calendar feat commit
      bc8a1e73 and its merge dd31102f), confirming a single, purely
      additive feature landed since v0.2.0 -- new integration module,
      additive-only google/config.py dispatch extension, docs/examples
      updates, no removals, no breaking changes. semver MINOR, not
      PATCH (real new feature, not a fix) and not MAJOR (nothing
      breaking) -- independently re-derived from the git log, not taken
      on faith from the spawn brief"
    gate: "none -- git log inspection"
  - claim: pre-edit-full-gate-green-clean-install
    state: SHIPPED
    commit: zeocore@dd31102f (pre-bump baseline)
    check: "cd /Users/rodbot/code/zeroemployeeorg/zeocore-release-v0.3.0 &&
      make verify-full -> exit 0, 2431 passed, 4 skipped, coverage
      90.05%, format-check/ruff/mypy-strict (490 source files)/arch-check
      (4/4 contracts kept)/hygiene-check/hygiene-secrets/plugin-boundary
      all clean. grep -c '^FAILED' on the full log -> 0. Run BEFORE any
      version-bump edit landed, on a fresh worktree at origin/main
      (dd31102f)"
    gate: "make verify-full"
  - claim: version-bump-edits-match-3336adeb-template-exactly
    state: SHIPPED
    commit: zeocore@30187287
    check: "git show --stat 30187287 -> exactly 4 files changed
      (CHANGELOG.md, RELEASE_NOTES.md, pyproject.toml,
      src/zeo_core/__init__.py), the identical file set 3336adeb (the
      v0.2.0 release-prep commit) touched. adapters/http/app.py and
      adapters/mcp/server.py deliberately NOT touched -- confirmed by
      direct read (grep -n version on both files) that they already
      source from `from zeo_core import __version__ as
      _zeo_core_version` (0.2.0's own anti-drift fix), so no edit was
      needed or made"
    gate: "cd /Users/rodbot/code/zeroemployeeorg/zeocore-release-v0.3.0 &&
      git show --stat 30187287"
  - claim: version-string-grep-sweep-complete-not-pattern-matched
    state: SHIPPED
    commit: zeocore@30187287
    check: "grep -rn '0\\.2\\.0' . --exclude-dir=.git --exclude=uv.lock
      (run from the release worktree, whole repo, no extension filter)
      -> 8 hits total: pyproject.toml:8 (zeocore's own version, now
      changed to 0.3.0 in the post-edit re-run), pyproject.toml:72
      ('ruff>=0.2.0', an unrelated dev-dependency pin, correctly left
      alone), and 6 hits across CHANGELOG.md/RELEASE_NOTES.md that are
      the historical record of the real 0.2.0 release (correctly left
      as history, not rewritten). Post-edit re-run of the same grep
      confirms pyproject.toml:8 and src/zeo_core/__init__.py:57 both now
      read 0.3.0, and the remaining '0.2.0' hits are exclusively the
      same historical/unrelated set -- no missed call site"
    gate: "none -- grep, run twice (before and after the edit), both full
      results read and dispositioned in this SOW's ledger, not
      pattern-matched off the 0.2.0 release's own diff alone per the
      chartered instruction"
  - claim: post-edit-full-gate-green-clean-install
    state: SHIPPED
    commit: zeocore@30187287
    check: "cd /Users/rodbot/code/zeroemployeeorg/zeocore-release-v0.3.0 &&
      make verify-full -> exit 0, 2431 passed, 4 skipped, coverage
      90.05% (identical to the pre-edit run, confirming the version-only
      edit introduced no regression), zeocore==0.3.0 confirmed installed
      by the clean-install log itself. grep -c '^FAILED' on the full log
      -> 0. Run a second, independent time (fresh cache clear + fresh
      editable install) AFTER all four files landed"
    gate: "make verify-full"
  - claim: built-artifact-metadata-genuinely-reads-0.3.0
    state: SHIPPED
    commit: zeocore@30187287
    check: "cd /Users/rodbot/code/zeroemployeeorg/zeocore-release-v0.3.0 &&
      make build -> 'Successfully built zeocore-0.3.0.tar.gz and
      zeocore-0.3.0-py3-none-any.whl'; unzip -p
      dist/zeocore-0.3.0-py3-none-any.whl '*.dist-info/METADATA' | head
      -3 -> 'Version: 0.3.0'; tar xzOf dist/zeocore-0.3.0.tar.gz
      zeocore-0.3.0/PKG-INFO | head -3 -> 'Version: 0.3.0'. Both the real
      wheel's own METADATA and the real sdist's own PKG-INFO inspected
      directly, matching 3336adeb's own stated verification method (not
      assumed from pyproject.toml alone)"
    gate: "none -- direct artifact inspection, matching the precedent
      commit's own named check"
  - claim: real-github-actions-ci-run-watched-to-completion
    state: SHIPPED
    commit: zeocore@30187287
    check: "git push -u origin release/v0.3.0 (RULING-007 standing
      clearance); gh pr create -> PR #2
      (https://github.com/zeroemployeeorg/zeocore/pull/2); confirmed by
      reading .github/workflows/ci.yml's own trigger block directly
      (on: push: branches: [main]; pull_request: branches: [main]) that
      a bare branch push does not trigger CI, matching the calendar
      stream's own independently-confirmed finding -- the PR was opened
      specifically to get a real run, named explicitly rather than
      silently worked around. Real CI run 32409382746 found via `gh run
      list --repo zeroemployeeorg/zeocore --branch release/v0.3.0` and
      watched live via `gh run watch 32409382746 --repo
      zeroemployeeorg/zeocore --exit-status` to completion. See this
      SOW's s5 for the observed per-job result"
    gate: "gh run watch 32409382746 --repo zeroemployeeorg/zeocore --exit-status"
---

## 0 -- what this is, and what it cites

Release preparation for zeocore v0.3.0 (`/Users/rodbot/code/zeroemployeeorg/zeocore`,
package `zeo_core`), a semver MINOR bump from v0.2.0. This SOW is the
citable evidence record for that prep -- the version-bump commit, its
gate proof, and its built-artifact proof -- following `3336adeb` (the
v0.2.0 release-prep commit) as the literal template per the operator's
own instruction. This stream does **not** cut the `v0.3.0` tag or touch
`main`; see s6 for the explicit boundary.

## 1 -- what was read before anything was written

In this order:

- `git log --oneline v0.2.0..origin/main` -- confirmed independently
  (not taken on faith from the spawn brief) that exactly one thing
  landed since v0.2.0: the Google Calendar integration
  (`bc8a1e73`/`dd31102f`), purely additive. This is the semver-MINOR
  reasoning's actual evidentiary ground.
- `git show --stat 3336adeb` and `git show 3336adeb` in full -- the
  v0.2.0 release-prep commit's exact diff (4 files: `pyproject.toml`,
  `src/zeo_core/__init__.py`, `CHANGELOG.md`, `RELEASE_NOTES.md` --
  `adapters/http/app.py`/`adapters/mcp/server.py` also touched THAT
  round specifically to fix a version-string-drift defect, not touched
  again here since the fix already held). Its commit message is what
  named the sdist+wheel METADATA-inspection check this SOW's own ledger
  repeats.
- `CHANGELOG.md`'s `[Unreleased]` section and `git log --oneline --all --
  CHANGELOG.md` -- confirmed the real repo convention (not assumed from
  generic Keep-a-Changelog guidance): the RELEASE commit itself
  (`3336adeb`) only renames `[Unreleased]` -> `[X.Y.Z] - date`; it does
  NOT insert a fresh empty `[Unreleased]` header at release time. That
  empty header was added by the SEPARATE next commit
  (`bc8a1e73`, the calendar feat commit) when new work actually started
  -- confirmed by reading `bc8a1e73`'s own diff on `CHANGELOG.md`. This
  stream follows the real convention: rename only, no premature empty
  section.
- `RELEASE_NOTES.md`'s current content in full -- confirmed
  specific-to-0.2.0 (not a cumulative running log), so this stream
  writes a new standalone body for 0.3.0 rather than appending.
- `src/zeo_core/adapters/http/app.py` and
  `src/zeo_core/adapters/mcp/server.py` in full (the version-sourcing
  lines) -- confirmed both still read `from zeo_core import __version__
  as _zeo_core_version` and pass that through, not a re-hardcoded
  string. The 0.2.0 fix held; no edit needed here.
- `.github/workflows/ci.yml`'s trigger block in full -- confirmed
  independently (not trusted from the spawn brief's own note) that CI
  triggers only on `push: branches: [main]` and `pull_request: branches:
  [main]`, never a bare branch push.
- `.github/workflows/publish.yml`'s header comment in full -- confirmed
  independently that a pushed `vX.Y.Z` tag is what fires the real-PyPI
  publish path via OIDC trusted publishing, and that manual dispatch is
  the only other trigger. Neither is touched by this stream.
- `authoring/sow-authoring-SKILL.md` and
  `zeocore-google-calendar-integration-SOW-01-real-read-write-integration.md`
  in full -- the filing-shape template this SOW follows.

## 2 -- the semver reasoning, confirmed not assumed

```
git log --oneline v0.2.0..origin/main
dd31102f Merge zeocore-google-calendar-integration: real read+write
          Google Calendar integration matching the Notion bar (RULING-323 s1)
bc8a1e73 feat: real read+write Google Calendar integration
```

Exactly two commits, one real feature (the merge is the same content).
Purely additive: a new `integrations/google/calendar/` module, a third
`elif` arm appended to `google/config.py`'s existing dispatch chain
(structurally unable to change `drive`'s/`mail`'s existing behavior --
see the calendar SOW's own s4 for why), new tests/docs/examples, no
removed or changed public surface. This is a real, unambiguous semver
MINOR bump -- new feature, not a fix (rules out PATCH), nothing
breaking (rules out MAJOR).

## 3 -- what was built (files, matching 3336adeb's own set exactly)

- `pyproject.toml` -- `version = "0.2.0"` -> `"0.3.0"`.
- `src/zeo_core/__init__.py` -- `__version__ = "0.2.0"` -> `"0.3.0"`,
  matching `pyproject.toml` exactly (the two sources of truth this
  stream's own spawn brief flagged as a recurring drift risk).
- `CHANGELOG.md` -- `## [Unreleased]` -> `## [0.3.0] - 2026-08-20` (the
  existing Google Calendar / named-not-fixed content underneath is
  untouched, re-dated/re-headered only, per the chartered instruction
  not to rewrite already-accurate content); a `[0.3.0]` link line added
  above the existing `[0.2.0]`/`[0.1.0]` links. No new empty
  `[Unreleased]` section added -- see s1 above for why that's the real
  convention, not an omission.
- `RELEASE_NOTES.md` -- fully replaced. New standalone body: "What's
  new" (Google Calendar integration, matching CHANGELOG's own wording),
  "Named, not fixed" (the two pre-existing gaps, carried from
  CHANGELOG), "Upgrading" (no breaking changes this release), full-diff
  link `v0.2.0...v0.3.0`. No "Breaking change" section, since there
  isn't one this release -- 3336adeb's own structure is a template for
  the sections that apply, not a fixed skeleton to pad.

`adapters/http/app.py`/`adapters/mcp/server.py` -- confirmed unchanged,
by design (s1 above).

## 4 -- the version-string grep sweep (the chartered "don't assume you found every site" check)

Run twice: once against the pre-edit tree (baseline), once against the
post-edit tree (verification). Whole-repo, no extension filter,
`uv.lock` excluded (a generated lockfile, not a source of truth for this
package's own version):

```
grep -rn "0\.2\.0" . --exclude-dir=.git --exclude=uv.lock
```

Pre-edit: 8 hits -- `pyproject.toml:8` (the version field itself),
`pyproject.toml:72` (`"ruff>=0.2.0"`, an unrelated dev-dependency
version pin -- NOT this package's own version, correctly out of scope),
`src/zeo_core/__init__.py:57` (`__version__`), and 5 hits across
`CHANGELOG.md`/`RELEASE_NOTES.md` (the historical 0.2.0 release record).

Post-edit: `pyproject.toml:8` and `src/zeo_core/__init__.py:57` now read
`0.3.0` (confirmed by the parallel `0.3.0` grep). The remaining `0.2.0`
hits are exclusively: `pyproject.toml:72`'s unrelated ruff pin (still
correctly untouched) and the CHANGELOG/RELEASE_NOTES historical
references to the real 0.2.0 release, which correctly stay as history
rather than being rewritten. **No other call site found** -- the
`adapters/http/app.py`/`adapters/mcp/server.py` drift class the spawn
brief specifically warned about does not recur here, because those two
files were already fixed to source from `__version__` in 0.2.0's own
release and that fix independently confirmed still live (s1 above).

## 5 -- gate and CI evidence (the real pass/fail output)

Full commands run from
`/Users/rodbot/code/zeroemployeeorg/zeocore-release-v0.3.0` (a fresh
`git worktree add -b release/v0.3.0 ... origin/main`, base `dd31102f`):

- `make verify-full`, run BEFORE any edit (clean caches, fresh
  `.[gmail,notion,google,drive,calendar,pandoc,llms,github,http,ffmpeg,jupytext,mcp,mcp-dev]`
  install) -- **exit 0**. `format-check` clean, `ruff check` clean,
  `mypy src tests` (strict) clean (490 source files), `arch-check` 4/4
  contracts kept, `hygiene-check`/`hygiene-secrets`/`plugin-boundary`
  all clean, **2431 passed, 4 skipped, coverage 90.05%**. Zero `FAILED`
  lines (`grep -c FAILED` -> 0).
- Version-bump edits landed (s3), committed as `zeocore@30187287`.
- `make verify-full`, run AGAIN AFTER the edit (clean caches, fresh
  install) -- **exit 0**, identical result (2431 passed, 4 skipped,
  90.05% coverage), `zeocore==0.3.0` confirmed installed by the
  clean-install log itself. Zero `FAILED` lines.
- `make build` -- `Successfully built zeocore-0.3.0.tar.gz and
  zeocore-0.3.0-py3-none-any.whl`. Both artifacts' real metadata
  inspected directly:
  `unzip -p dist/zeocore-0.3.0-py3-none-any.whl '*.dist-info/METADATA'`
  -> `Version: 0.3.0`;
  `tar xzOf dist/zeocore-0.3.0.tar.gz zeocore-0.3.0/PKG-INFO` ->
  `Version: 0.3.0`. Not assumed from `pyproject.toml` alone -- the real
  built artifact's own metadata, matching `3336adeb`'s own named
  verification method.
- `git push -u origin release/v0.3.0` (RULING-007 standing clearance);
  `gh pr create` -> PR #2
  (https://github.com/zeroemployeeorg/zeocore/pull/2). A plain branch
  push does NOT trigger this repo's CI (confirmed directly from
  `.github/workflows/ci.yml`'s own trigger block, s1 above) -- the PR
  was opened specifically to get a real run.
- Real GitHub Actions CI run `32409382746`
  (https://github.com/zeroemployeeorg/zeocore/actions/runs/32409382746),
  triggered via `pull_request` on PR #2, watched live via
  `gh run watch 32409382746 --repo zeroemployeeorg/zeocore --exit-status`
  to completion. Job `verify (py3.13)`: Set up job, Check out repository,
  Install uv, `make setup`, `make verify` (format-check, lint, mypy
  strict, arch-check, hygiene-check, hygiene-secrets, plugin-boundary,
  tests+coverage) -- **all green**, exit status confirmed by the watch
  command's own exit code.

## 6 -- what was NOT done (explicit operator boundary honored)

- **No `v0.3.0` git tag cut or pushed.** Tagging is what fires
  `publish.yml`'s real-PyPI trigger (confirmed by reading that
  workflow's own header comment, s1 above) -- Master's act, after this
  PR merges to `main` and gates a second time on `main` itself, per this
  org's standing merge ritual (rebase onto `origin/main`, gate on
  branch, `merge --no-ff` from the main-holding tree, gate again on
  `main`, THEN tag+push).
- **No merge to zeocore's `main`.** PR #2 is open, not merged.
- No touch to quackdistro, quackslides, or any other consumer repo.
- No `.env` read anywhere, at any point -- mechanically denied and
  correctly so; no live credentials fetched or requested.
- The two pre-existing gaps named in `CHANGELOG.md`'s "Named, not
  fixed" section (`drive/operations/*.py` dead code; `integration_id`
  vs entry-point-key naming mismatch) are calendar-stream restaufwand,
  not this stream's to fix -- re-confirmed still present, still
  correctly un-fixed here, per circle-of-control (CLAUDE.md s7).

## 7 -- channel audit

The two design choices this session made beyond mechanical
find-and-replace -- (a) confirming the real "rename only, no premature
empty `[Unreleased]`" CHANGELOG convention by reading `bc8a1e73`'s own
diff rather than assuming generic Keep-a-Changelog practice (s1), and
(b) omitting `RELEASE_NOTES.md`'s "Breaking change" section entirely
since this release has none, rather than padding the template (s3) --
are recorded in this SOW's prose above, not left in chat. No
ruling-request is open. This SOW files `status: HELD` /
`lifecycle: HANDOVER` with `standdown_cause: DOD-MET`: the chartered
scope (branch, gates, build-artifact proof, CI green) is fully ACHIEVED
and ledgered, but the stream's natural end-state is Master picking up
PR #2 for merge+tag, which this stream's own operator-set boundary
forbids it from doing -- not a CLOSEOUT (the chain is not relieved or
finished, Master's own act on this same chain is still owed), a genuine
hand-off.

-- zeocore-release-v0.3.0, 2026-08-20
