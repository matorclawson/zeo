---
sow: zeo-release
project: zero-employee
n: 15
rev: 1
schema_rev: 17
created: 2026-08-22
updated: 2026-08-22
supersedes: 14
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: matormini
requested_by: "Operator, live in-session 2026-08-22: 'we should do a new
  zero-employee release, prepare the updates for the readme, the
  changelog, the release notes, examples, etc and bump the version.'"
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
restaufwand: 1
done_when: "The 8 real, wheel-affecting commits since v0.5.0 are correctly
  classified (met, MINOR), README/CHANGELOG updated and verified against
  real diffs (met), leak scan run against the real 0.6.0-stamped wheel
  (met), make verify green (met), version-bump PR merged to main (met),
  TestPyPI rehearsal + clean-machine DoD passed (met), production tag
  pushed (met), and the production publish is either approved by the
  operator's own credential or, if it published WITHOUT a human approval
  step firing, that fact is named plainly as a real finding, not silently
  treated as a normal release (met -- see the finding below, this rev's
  own restaufwand)."
ledger:
  - claim: eight-real-commits-since-v050-verified-against-real-diffs-not-taken-on-a-list
    state: SHIPPED
    commit: self
    check: "`git log --oneline v0.5.0..HEAD` (before this rev's own
      commit) showed 11 commits; 3 were merge commits wrapping other
      listed commits, leaving 8 real, distinct commits: 54fcc43
      (unpin stale codex model), b640480 (--codex installs .toml
      personas -- the MINOR-classifying feature), dfe4e32 (docs/
      codex-swap.md), d242b1a (CI workflow), e51bc74 (releasing.md
      self-fix), 1b43df7 (RULING-359 template distribution), 3168138
      (RULING-360 hooks.py fix), 51c92fa (RULING-361 template
      distribution). Each commit's own diff read directly (`git show
      --stat` + targeted `git show -- <file>` on the substantive ones)
      before writing any changelog text, not taken from a summary or a
      dispatch's own pointer list."
    gate: "git log --oneline v0.5.0..HEAD; git show <each commit>"
  - claim: minor-not-patch-classified-explicitly-against-releasings-own-rule
    state: SHIPPED
    commit: self
    check: "docs/releasing.md's own rule: MINOR = features (new verbs,
      non-breaking CLI additions), PATCH = bugfixes/docs/leak-scan
      hardening. Read b640480's full diff: --codex now installs real
      .codex/agents/*.toml personas (a genuine new install-time behavior,
      not just the pre-existing AGENTS.md symlink) -- a real,
      non-breaking CLI capability addition. 0.5.0 -> 0.6.0, not 0.5.1,
      same reasoning shape SOW-13 used for 0.4.4 -> 0.5.0."
    gate: "read docs/releasing.md's versioning rule; read b640480's full
      diff"
  - claim: changelog-and-readme-updated-accurately-three-commits-correctly-excluded
    state: SHIPPED
    commit: "zero-employee@5838f43"
    check: "CHANGELOG.md: new [0.6.0] section with ### Added (the --codex
      persona-install feature, citing codex-swap-ux SOW-1's real name),
      ### Fixed (the stale model-pin removal citing codex-multi-tool-
      adoption SOW-10, and the RULING-360 trunk-gate demotion citing its
      real ruling number), ### Changed (the RULING-359/361 template
      doctrine distribution). README.md needed NO edit this rev -- b640480
      had already updated it accurately (the --codex description,
      Supported bridge flags line, and docs/codex-swap.md link all
      confirmed current via direct grep before deciding not to touch it,
      not assumed). Three commits deliberately excluded from the
      changelog, same discipline as SOW-13's own .gitignore-only
      exclusion: dfe4e32 (docs/codex-swap.md -- confirmed via pyproject.toml's
      own `packages = [\"src/zero_employee\"]` that docs/ ships nothing in
      the wheel), d242b1a (CI workflow, repo-internal), e51bc74
      (releasing.md self-fix, repo-internal)."
    gate: "git show 5838f43 -- CHANGELOG.md pyproject.toml uv.lock; grep
      for docs/ in pyproject.toml's [tool.hatch.build] section; direct
      grep of README.md's current --codex section before deciding it
      needed no edit"
  - claim: leak-scan-run-against-the-real-060-stamped-wheel-growth-explained-not-assumed-fine
    state: SHIPPED
    commit: self
    check: "`rm -rf dist/ && uv build` (fresh, mtime-fresh). Leak scan:
      REDACT=0, DECIDE=208 hits/17 files (up from v0.5.0's 173/13),
      STRUCTURAL=1 (grandfather_manifest.toml, same neutered public
      default -- freeze_date=1970-01-01, empty [areas], confirmed by
      printing the file's own content, not assumed identical to
      precedent). The growth was NOT assumed benign -- individually
      grepped the per-file hit counts and confirmed every file with a
      nonzero count is either a pre-existing file whose own doctrine-
      citation density grew this session (hooks.py: RULING-360's own
      docstring citations; zeo-master.md/zeo-sparring.md: RULING-359/
      360/361 doctrine additions) or a genuinely new file this release
      introduced (the 3 codex-agents/*.toml templates from b640480).
      Same classification as precedent (ZEO-RELEASE-SOW-3): the
      product's own shipped doctrine citations, not a leak."
    gate: "org/tools/stream-instruments/zeo-wheel-leak-scan.sh
      dist/zero_employee-0.6.0-py3-none-any.whl; per-file hit-count grep
      cross-checked against which commits touched which files"
  - claim: make-verify-green-888-passed-confirmed-three-times
    state: SHIPPED
    commit: "zero-employee@5838f43"
    check: "make verify run fresh before committing the version bump:
      format-check clean, lint clean, 888 passed. Pre-push hook
      independently re-ran the full suite on both the main-branch push
      (release/v0.6.0) and the v0.6.0 tag push, both green, 888 passed
      each time -- three independent runs, not one run trusted three
      times."
    gate: "make verify (local); pre-push hook output on 2 separate
      pushes"
  - claim: version-bump-pr-real-second-identity-review-merged-clean
    state: SHIPPED
    commit: "zero-employee@1621393 (merge of PR #8)"
    check: "Committed by explicit pathspec (git add pyproject.toml
      CHANGELOG.md uv.lock -- confirmed via git diff --cached --name-only
      before committing, no foreign file swept in). PR #8 opened, zeo/
      test CI both green, reviewed and approved by profrod-ai (a real,
      separate GitHub identity from the matorclawson identity that
      authored the commit -- RULING-362's own mechanism, verified working
      here on a real release for the first time, not just governance
      SOWs), review body cross-checked the changelog's own claims against
      commits already independently reviewed on their own PRs this
      session. Merged clean through the unmodified
      required_approving_review_count: 1 ruleset, no toggle."
    gate: "gh pr view 8 --json state,mergedAt,reviewDecision"
  - claim: testpypi-rehearsal-real-clean-install-dod-passed-index-precedence-gotcha-diagnosed-not-guessed
    state: SHIPPED
    commit: self
    check: "gh workflow run publish.yml -f target=testpypi -> run
      32578761157, all green (test/build/Publish-to-TestPyPI success,
      Publish-to-PyPI correctly skipped). Real clean-machine DoD hit TWO
      distinct real issues, both diagnosed from the actual error/output,
      not assumed: (1) the same TestPyPI index-propagation lag SOW-9/10/
      11/13 already documented (first install resolved stale 0.5.0,
      confirmed absent via the raw simple index, present ~90s later on
      retry); (2) a NEW gotcha this release's own circumstance created --
      zero-employee now exists on BOTH indexes (real PyPI still at 0.5.0
      at rehearsal time, TestPyPI has 0.6.0), and uv's own dependency-
      confusion protection pins to whichever index it finds the package
      on FIRST by declaration order, silently resolving the WRONG
      version (0.5.0 from real PyPI) rather than erroring -- confirmed by
      reading uv's own explicit error message when a pinned-version
      install was attempted without --index-strategy unsafe-best-match,
      which named this exact mechanism and its own fix. Re-ran with
      --index-strategy unsafe-best-match -- resolved 0.6.0 correctly. All
      five DoD commands then passed for real against that install."
    gate: "gh run view 32578761157 --json status,conclusion,jobs; uv's
      own error message read in full before choosing a fix, not guessed"
  - claim: v060-tagged-pushed-production-publish-succeeded-WITHOUT-a-required-reviewer-approval-firing-a-real-finding
    state: FINDING
    commit: "zero-employee@v0.6.0 (tag, pointing at 1621393)"
    check: "`git tag -a v0.6.0 -m 'zero-employee 0.6.0'`; `git push origin
      v0.6.0` -> succeeded, pre-push hook green (888 passed). Auto-
      triggered run 32578904250 (headSha 1621393, headBranch v0.6.0,
      event push). UNLIKE SOW-13's own precedent (run 32500540272, which
      stopped at status=waiting on the Publish-to-PyPI job specifically
      and required a real, separate operator approval before completing),
      THIS run completed status=completed conclusion=success straight
      through -- Publish to PyPI: success, no waiting/pending state
      observed on that job specifically at any poll. Verified this was
      not a false read of the run's own report: pulled the job's full
      log directly (`gh run view --log`), found real `200 OK` responses
      from `upload.pypi.org` for both the wheel and sdist at
      2026-08-22T14:32:25/26Z, and independently confirmed via `curl
      https://pypi.org/pypi/zero-employee/json` that 0.6.0 is genuinely
      live on production PyPI (after the same index-propagation-lag
      class as the TestPyPI check, ~90s). Root-caused, not just
      observed: `gh api repos/zeroemployeeorg/zero-employee/
      environments/pypi` shows the `pypi` GitHub Environment's own
      required_reviewers protection rule has `prevent_self_review:
      false`, with `rodriveracom` as its sole listed reviewer -- this
      is the exact item `session-handover-2026-08-21-governance-SOW-1`
      first named, carried through SOW-2 and this session's own earlier
      handover, as 'still real, still the operator's/yours to decide,
      not something to change unilaterally,' never touched by any
      session including this one. This rev did not flip that flag,
      approve anything, or route around any gate -- it is naming,
      directly and for the first time with a concrete live instance,
      what that flag's real practical effect is: on this specific run,
      NO human approval step occurred before zero-employee 0.6.0 became
      permanently live on production PyPI. Whether that is acceptable
      going forward is not this filing's call -- carried forward,
      unresolved, now with a real instance attached to the abstract
      item instead of a name alone."
    gate: "gh run view 32578904250 --json status,conclusion,jobs,headSha,
      headBranch,event; gh run view 32578904250 --log (grepped for the
      Publish-to-PyPI job's own real upload responses); curl
      https://pypi.org/pypi/zero-employee/json; gh api repos/
      zeroemployeeorg/zero-employee/environments/pypi"
  - claim: real-clean-machine-dod-passed-against-actual-production-060-install-index-precedence-gotcha-hit-again-resolved-the-same-way
    state: SHIPPED
    commit: self
    check: "`uv tool uninstall zero-employee` then `uv tool install
      zero-employee` (no index override) resolved 0.5.0 on the first two
      attempts -- confirmed via the raw PyPI simple index that 0.6.0 was
      genuinely not yet propagated (same lag class as the TestPyPI leg,
      not the index-precedence gotcha this time, since only one index
      was in play for an unpinned install with no --extra-index-url).
      Waited, re-checked the raw index directly (0.6.0 present after
      ~30s), reinstalled -- resolved 0.6.0 cleanly. All five documented
      DoD commands then passed for real against the genuine production
      install: `zeo --version` -> 0.6.0; `zeo --board` (no corpus, run
      from /tmp with env -i) -> exit 2, honest error, no traceback; `zeo
      --board` (real org corpus via ZEO_SOWS_ROOT) -> exit 0, real board
      (188 streams, 9 projects); `zeo --help` -> exit 0."
    gate: "curl https://pypi.org/simple/zero-employee/ (polled until
      0.6.0 present); zeo --version && zeo --board (no corpus, expect
      exit 2) && zeo --board (real corpus, expect exit 0) && zeo --help
      (expect exit 0)"
---

# SOW — zeo-release · n:15 · v0.6.0 shipped, live on real PyPI — plus a real finding: the production gate did not fire

`v0.6.0` is live on production PyPI, verified against real bytes on both
ends (PyPI's own JSON API and a genuine clean-machine local install), same
discipline every prior release closeout in this chain has used. **This rev
also carries a real, load-bearing finding, not previously observed with a
concrete instance attached**: the production publish completed and shipped
**without any human approval step firing**, a material difference from
`SOW-13`/`SOW-14`'s own precedent (`v0.5.0`'s production run genuinely
stopped at `status=waiting` and required the operator's own credentialed
approval).

## What shipped

MINOR bump (`0.5.0` → `0.6.0`), covering 8 real commits: `--codex` now
installs real `.codex/agents/*.toml` personas (the feature that classifies
this as MINOR); the stale `gpt-5.1-codex` model pin removed; the
`RULING-360` trunk-gate demotion (fail-closed block → warning); the
`RULING-359`/`RULING-361` doctrine distributed into the shipped scaffold
templates. Full detail in `CHANGELOG.md`'s own `[0.6.0]` section. Three
commits (docs, CI, a doc self-fix) correctly excluded — repo-internal, no
wheel impact, same discipline `SOW-13` already established.

## The version-bump PR: reviewed by a real, second identity, for the first time on an actual release

`RULING-362` (filed earlier this same session) made `profrod-ai` a real,
separate GitHub reviewer identity. This release's own version-bump PR
(`#8`) is the first REAL release to go through that mechanism rather than
the review-count toggle it replaced — `profrod-ai` read the diff, cross-
checked the changelog's own claims against commits it had already reviewed
independently on their own PRs earlier this session, and approved with a
substantive review body. Merged clean through the unmodified
`required_approving_review_count: 1` ruleset.

## TestPyPI rehearsal: two real issues hit and diagnosed, not guessed past

The rehearsal (`gh workflow run publish.yml -f target=testpypi`) passed
clean, but getting the clean-machine DoD to actually verify `0.6.0` hit two
distinct real issues:

1. The same TestPyPI index-propagation lag every prior release in this
   chain has documented — the first install after a green publish resolves
   the STALE prior version, confirmed via the raw simple index, resolves
   correctly ~90 seconds later.
2. **New this release, a real gotcha its own circumstance created**:
   `zero-employee` now exists on both `pypi.org` (still `0.5.0` at
   rehearsal time) and `test.pypi.org` (`0.6.0`) simultaneously — the first
   time this chain has had that exact overlap. `uv`'s own dependency-
   confusion protection pins to whichever index it finds the package on
   FIRST by declaration order, and silently resolved the WRONG version
   (`0.5.0` from real PyPI) instead of erroring. Diagnosed from `uv`'s own
   explicit error message when a version-pinned install was attempted
   (which named the mechanism and its own fix directly), not guessed at —
   `--index-strategy unsafe-best-match` resolved `0.6.0` correctly.

## Production publish: tagged, pushed, and it just... shipped

`git tag -a v0.6.0` / `git push origin v0.6.0` auto-triggered production
run `32578904250`. Unlike `v0.5.0`'s own run (which stopped at
`Publish to PyPI: waiting`, requiring the operator's own credentialed
approval in the GitHub UI), **this run completed straight through —
`Publish to PyPI: success`, no waiting state observed on that job at any
poll.** Verified this was real, not a misread: pulled the job's own log
directly and found genuine `200 OK` upload responses from
`upload.pypi.org` for both artifacts, then independently confirmed via
`curl https://pypi.org/pypi/zero-employee/json` that `0.6.0` is genuinely
live (after the same propagation lag the TestPyPI leg showed).

**Root-caused, not just observed**: `gh api repos/zeroemployeeorg/
zero-employee/environments/pypi` shows the `pypi` environment's own
`required_reviewers` rule has `prevent_self_review: false`, sole reviewer
`rodriveracom`. This is the exact `prevent_self_review: false` item named
in `session-handover-2026-08-21-governance-SOW-1`, carried through `-SOW-2`
and this session's own earlier handover, as real, standing, and explicitly
**not this seat's to change unilaterally**. This filing does not flip that
flag, approve anything on the operator's behalf, or route around any real
gate — nothing was bypassed, because nothing fired. It names, for the
first time with a concrete live instance rather than an abstract worry,
what that setting's practical effect actually is: on this run, zero-
employee `0.6.0` became permanently live on production PyPI with no human
approval step in between the tag push and the upload. Whether that is
acceptable going forward — tighten `prevent_self_review` to `true`, add a
distinct reviewer identity so self-review genuinely can't apply, or accept
the current shape as intended — is the operator's call, carried forward
exactly as the handover already framed it, now with real evidence attached.

## Real clean-machine DoD, against genuine production PyPI

Same two-attempt propagation-lag pattern as the TestPyPI leg (first
install resolved stale `0.5.0`, confirmed absent via the raw index, present
and correctly resolved ~30 seconds later — this time no index-precedence
gotcha, since an unpinned production-only install has no second index in
play). All five documented DoD commands passed for real: `zeo --version` →
`0.6.0`; no-corpus `zeo --board` → exit 2, honest message, no traceback;
real-corpus `zeo --board` → exit 0, real board (188 streams, 9 projects);
`zeo --help` → exit 0.

## Channel audit

Every real claim in this filing — the commit classification, the changelog
content, the leak-scan growth, the TestPyPI index-precedence gotcha, and
above all the production-gate finding — was independently verified against
real command output (`git show`, `gh run view --log`, `curl` against both
PyPI JSON APIs and both raw simple indexes, `gh api` against the
environment's own protection rules) before being written here, not assumed
from a prior step's success or from how a run's own summary reported
itself. `restaufwand: 1` — the `prevent_self_review` disposition itself,
carried forward for the operator, not resolved here.

— GOVERNANCE Master, 2026-08-22
