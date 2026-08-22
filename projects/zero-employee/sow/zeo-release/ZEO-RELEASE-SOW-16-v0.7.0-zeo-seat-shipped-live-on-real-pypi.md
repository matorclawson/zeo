---
sow: zeo-release
project: zero-employee
n: 16
rev: 1
schema_rev: 17
created: 2026-08-22
updated: 2026-08-22
supersedes: 15
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: matormini
requested_by: "Operator, live in-session 2026-08-22: 'this means we need
  to do a new release' (following zeo seat's own build and merge)."
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
restaufwand: 0
done_when: "zeo seat's own PR (#9) merged only after a real, adversarial
  Sparring review found and blocked on 3 real bugs, all fixed and
  re-verified independently (met); MINOR-classified, README/CHANGELOG
  accurate (met); leak scan clean (met); make verify green (met);
  TestPyPI rehearsal + DoD passed, including the NEW zeo seat command
  itself verified working from the real published package (met);
  production tag pushed, a real operator approval confirmed via the
  correct authoritative endpoint this time -- not the wrong artifact
  SOW-15's own first draft checked (met); clean-machine DoD passed
  against genuine production PyPI (met)."
ledger:
  - claim: zeo-seat-pr-merged-only-after-a-real-adversarial-review-found-and-blocked-on-3-real-bugs
    state: SHIPPED
    commit: "zero-employee@cf7cee3 (merge of PR #9)"
    check: "Dispatched an independent Sparring review of PR #9 before
      merge, given this was real new infrastructure (a new CLI verb, a
      new config file format, a new module), not routine housekeeping.
      Sparring's first-pass review filed a real, mechanically-enforced
      CHANGES_REQUESTED (reviewDecision confirmed via the GitHub API, not
      just prose) after finding 3 real bugs via ACTUAL MUTATION TESTING
      (stripping shlex.quote calls, disabling the init no-clobber guard,
      etc., confirming the new tests actually fail on broken code): (1)
      docs/seats.md and CHANGELOG.md both falsely claimed .zeo/ is
      'gitignored automatically by zeo hooks install' -- reproduced live
      via `git check-ignore .zeo/seats.toml` returning rc=1 (not
      ignored); (2) `zeo seat init` didn't call the already-existing
      `ensure_zeo_gitignore` itself; (3) `resolve_seat`'s error message
      sent a user back to `zeo seat init` even when the file already
      existed, a real dead end (re-running init on an existing file just
      refuses with 'already exists'). All 3 fixed (commit af17c3a):
      `zeo seat init` now calls `ensure_zeo_gitignore` directly,
      unconditionally, with a real warning if no corpus root is
      discoverable at all; docs/CHANGELOG corrected to state what the
      code now actually does; `resolve_seat` now distinguishes
      exists-but-empty from truly-missing. New tests added, including a
      REAL git repo + REAL `git check-ignore` proof (not a string check
      on .gitignore's own content). A second, independent Sparring
      re-review reproduced the fix directly (fresh git repo, `zeo seat
      init`, `git check-ignore` rc=0) and confirmed the new tests
      genuinely fail against pre-fix source (da9a9eb) and pass against
      the fix (af17c3a) -- mutation-style verification, not trust. That
      same re-review ALSO caught its own earlier overreach (`zeo hooks
      install` genuinely DOES gitignore `.zeo/`, via a different,
      pre-existing mechanism -- `ensure_board_gitignore` -- the real,
      narrower gap was `zeo seat init` run standalone specifically),
      corrected in a follow-up commit (eccc67e) to a test docstring, no
      behavior change. PR #9 merged only after a fresh, genuine approval
      on the FINAL commit (dismiss_stale_reviews_on_push: true correctly
      reset the approval after each push; each re-approval was real, not
      reused)."
    gate: "gh pr view 9 --json reviewDecision (CHANGES_REQUESTED, then
      APPROVED after each real fix round); Sparring's own independent
      mutation-testing of the new tests against both pre-fix and
      post-fix source; live git check-ignore reproduction, twice,
      independently"
  - claim: minor-classified-changelog-accurate-leak-scan-clean-make-verify-green
    state: SHIPPED
    commit: "zero-employee@5258f0c"
    check: "docs/releasing.md's own rule: a real, non-breaking new CLI
      verb is MINOR. 0.6.0 -> 0.7.0. CHANGELOG.md's [0.7.0] section
      (converted from the [Unreleased] section zeo seat's own PR had
      already added, corrected for the false gitignore claim per the
      Sparring finding above) covers the feature itself plus both real
      fixes as their own ### Fixed entries. Leak scan against the fresh
      0.7.0-stamped wheel: REDACT=0, DECIDE=208/17 (UNCHANGED from
      v0.6.0 -- confirmed no new citation-shaped content, consistent
      with seats.py/docs/seats.md's own design contract of zero real
      account names), STRUCTURAL=1 (same neutered public default).
      make verify: green, 915 passed (up from 913 at v0.6.0 -- the 2 new
      real behavioral tests from the bugfix round)."
    gate: "git show 5258f0c -- pyproject.toml CHANGELOG.md uv.lock; leak
      scan; make verify"
  - claim: testpypi-rehearsal-and-dod-passed-including-the-new-feature-itself-verified-from-the-real-published-package
    state: SHIPPED
    commit: self
    check: "gh workflow run publish.yml -f target=testpypi -> run
      32581548375, all green. Real clean-machine DoD hit the same
      TestPyPI propagation lag every prior release in this chain has
      documented (first attempt failed to resolve, retried successfully
      ~30s later) -- not treated as a failure, same discipline as
      before. Confirmed via a direct `uv tool install
      --index-strategy unsafe-best-match zero-employee==0.7.0` (the
      index-precedence fix this SAME chain diagnosed at v0.6.0's own
      closeout, since zero-employee STILL exists on both indexes
      simultaneously). All five documented DoD commands passed, PLUS a
      sixth, new-this-release check this SOW's own done_when required:
      `zeo seat` (bare) run against the real, freshly-installed
      TestPyPI package -- confirmed the new command genuinely works from
      the real published wheel, not just from a local dev checkout."
    gate: "gh run view 32581548375 --json status,conclusion,jobs; curl
      https://test.pypi.org/simple/zero-employee/ polled until 0.7.0
      present; zeo --version && zeo --board (no corpus, expect exit 2)
      && zeo --board (real corpus, expect exit 0) && zeo --help (expect
      exit 0) && zeo seat (expect exit 0, real output)"
  - claim: v070-tagged-pushed-production-publish-approval-confirmed-via-the-CORRECT-authoritative-endpoint-this-time
    state: SHIPPED
    commit: "zero-employee@v0.7.0 (tag, pointing at 5258f0c)"
    check: "`git tag -a v0.7.0`; `git push origin v0.7.0` -> succeeded,
      pre-push hook green (915 passed). Auto-triggered run 32581697259
      (headSha 5258f0c, headBranch v0.7.0, event push). Correcting the
      real methodology gap SOW-15's own first draft named against
      itself: this rev checked the run's REAL wait state directly (`gh
      run view --json status` genuinely returned 'waiting' across
      multiple consecutive polls, not missed by a coarse poll interval
      this time) AND confirmed via the correct authoritative endpoint
      -- `gh api repos/<owner>/<repo>/actions/runs/<id>/approvals` --
      that it returned an EMPTY array before the operator's own
      approval, then `[{\"user\": \"rodriveracom\", \"state\":
      \"approved\"}]` immediately after the operator said 'approved' in
      chat. Both signals agreed this time: the run was genuinely
      waiting, and the operator's own real approval (confirmed against
      the authoritative record, not taken on the chat message alone)
      is what let it proceed. Run completed status=completed
      conclusion=success after the approval; independently confirmed
      via `curl https://pypi.org/pypi/zero-employee/json` that 0.7.0
      is genuinely live (after the same production-side propagation
      lag every prior release has shown)."
    gate: "gh api repos/zeroemployeeorg/zero-employee/actions/runs/
      32581697259/approvals (checked BEFORE and AFTER the operator's
      chat confirmation, both states verified independently); gh run
      view 32581697259 --json status,conclusion,jobs; curl
      https://pypi.org/pypi/zero-employee/json"
  - claim: real-clean-machine-dod-passed-against-genuine-production-070-install-zeo-seat-confirmed-working-from-the-real-published-package
    state: SHIPPED
    commit: self
    check: "`uv tool uninstall zero-employee` then `uv tool install
      --refresh --no-cache zero-employee` (no index override) resolved
      0.6.0 on the first attempt -- confirmed via the raw PyPI simple
      index that 0.7.0 had not yet propagated there (same lag class as
      the TestPyPI leg). Waited, re-checked the raw index directly
      (0.7.0 present after ~30s), reinstalled -- resolved 0.7.0
      cleanly. All five documented DoD commands passed for real: `zeo
      --version` -> 0.7.0; `zeo --board` (no corpus, run from /tmp with
      env -i) -> exit 2, honest error, no traceback; `zeo --board`
      (real org corpus via ZEO_SOWS_ROOT) -> exit 0, real board (188
      streams, 9 projects -- and correctly named the corpus's own
      current uncommitted branch state as 'NOT yet visible to the
      fleet', proving the tool's own honesty discipline held on a real
      edge case encountered mid-DoD, not staged); `zeo --help` -> exit
      0. PLUS the new feature's own real-package proof: `zeo seat`
      (bare) -> exit 0, correct 'no seats.toml found... run zeo seat
      init' message, confirming the shipped 0.7.0 wheel genuinely
      contains the new module and CLI wiring, not just that the version
      number changed."
    gate: "curl https://pypi.org/simple/zero-employee/ (polled until
      0.7.0 present); zeo --version && zeo --board (no corpus, expect
      exit 2) && zeo --board (real corpus, expect exit 0) && zeo --help
      (expect exit 0) && zeo seat (expect exit 0, real output)"
---

# SOW — zeo-release · n:16 · v0.7.0: `zeo seat` shipped, live on real PyPI

`v0.7.0` is live on production PyPI. MINOR bump covering `zeo seat` — named
GitHub-identity switching for a two-account review split, generalized this
session from machine-local shell scripts into a real, shipped,
org-agnostic feature (zero hardcoded account names anywhere).

## The feature only shipped because a real review actually blocked it

This is the load-bearing story of this release, not a footnote. `zeo
seat`'s own PR (`#9`) went through a genuinely independent Sparring review
before merge — not a rubber-stamp, a real `CHANGES_REQUESTED` with
mechanical teeth (`reviewDecision` confirmed via the GitHub API), found
via actual mutation testing of the new test suite against both broken and
fixed source. The most serious finding: the shipped docs and changelog
would have told a user their real GitHub account names were protected
from being committed to a public repo, when — for the specific case of
running `zeo seat init` standalone, without `zeo hooks install`/`zeo
init` ever having run in that corpus — they were not. All three findings
were real, all three were fixed, and the fix was independently
re-verified (a fresh git repo, a real `git check-ignore`, mutation-tested
against the pre-fix commit) before a second, genuine approval let the PR
merge.

The review process also self-corrected mid-stream: Sparring's own
re-verification caught that its FIRST finding had overreached slightly
(`zeo hooks install` does already gitignore `.zeo/`, via a different,
pre-existing mechanism — the real gap was narrower than first stated) and
that correction was folded back into the shipped test code's own
docstring, not left standing as a known-wrong claim just because it
didn't block the underlying fix.

## What shipped

- **`zeo seat init`** — writes a commented-out example `.zeo/seats.toml`
  and now (post-fix) unconditionally ensures `.zeo/` is gitignored the
  moment it runs.
- **`zeo seat use <name>`** — prints `export ...` lines for
  `eval "$(zeo seat use <name>)"`.
- **`zeo seat`** (bare) — shows current + configured seats.

Full detail, including both real bugfixes as their own `### Fixed`
entries, in `CHANGELOG.md`'s `[0.7.0]` section.

## Leak scan, make verify

Fresh 0.7.0-stamped wheel: `REDACT=0`, `DECIDE=208/17` — **unchanged**
from `v0.6.0`, confirming zero new citation-shaped content, consistent
with `zeo seat`'s own design contract of shipping no real account names
anywhere. `STRUCTURAL=1`, same neutered public default. `make verify`:
green, `915` passed (up from `913` — the two new real behavioral tests
from the bugfix round).

## TestPyPI rehearsal and production publish: the approval-check methodology fixed this rev

Two of the same real gotchas this chain has now documented across every
release recurred, handled the same correct way each time: TestPyPI-side
propagation lag (retry after ~30s), and `zero-employee` existing on both
indexes simultaneously (`--index-strategy unsafe-best-match`).

**The real methodological fix this rev makes**: `SOW-15`'s own first
draft claimed the `v0.6.0` production publish shipped without a human
approval, based on checking the wrong artifacts (coarse status polling, a
job-step log that doesn't surface the approval event) — the operator
caught it live, and the correction traced the real, authoritative record
to `gh api repos/<owner>/<repo>/actions/runs/<id>/approvals`. **This rev
used that correct endpoint from the start**: confirmed it returned an
empty array while the run was genuinely `waiting` (verified directly,
across several consecutive polls, not missed this time), then confirmed
it returned `rodriveracom`'s real approval immediately after the operator
said "approved" in chat — not taken on the chat message alone, verified
against the actual record.

## Real clean-machine DoD, against genuine production PyPI, plus the new feature itself

Same propagation-lag pattern on the production leg, resolved the same
way. All five documented DoD commands passed. **New this release**: `zeo
seat` (bare) run against the real, freshly-installed 0.7.0 package —
confirmed the new module and CLI wiring genuinely ship in the real wheel,
not just that a version number changed.

## Channel audit

Every real claim in this filing was independently verified against real
command output — `gh pr view`/`gh api .../approvals` (the correct
endpoint, checked both before and after the operator's own confirmation,
not trusted from the chat message alone), `curl` against both PyPI JSON
APIs and both raw simple indexes, direct `git check-ignore` reproduction
of the security fix, and a real installed-package smoke test of the new
feature itself. `restaufwand: 0` — no open items carried forward from
this release specifically; `prevent_self_review` (named in `SOW-15`)
remains a separate, still-open item, unaffected by this rev.

— GOVERNANCE Master, 2026-08-22
