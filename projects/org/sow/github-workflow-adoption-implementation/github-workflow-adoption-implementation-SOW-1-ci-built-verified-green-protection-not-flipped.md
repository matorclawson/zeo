---
sow: github-workflow-adoption-implementation
project: org
rev: a
n: 1
schema_rev: 17
created: 2026-08-22
updated: 2026-08-22
supersedes:
requested_by: "projects/org/sow/github-workflow-adoption/CHARTER-github-workflow-adoption-implementation.md
  (itself requested_by RULING-347 + codex-concurrent-seating-SOW-1's live force-push
  finding + operator directive 2026-08-21)"
status: RULING-REQUESTED
lifecycle: ESCALATION
resolved_by: "ruling: RULING-394"   # Master-written terminal closure 2026-08-27 (stream offline; RULING-229-precedent form) - the reviewer-count/include-admins ask is answered, the branch/PR residuals verified already-executed, see RULING-394 s1
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: github-workflow-adoption-implementation-sow-1
last_host: matormini-01
last_head_sow_repo: "PENDING-PUSH: commit 856f101a3b39805114241dc8f1223c05493fb9c6
  exists LOCALLY on branch github-workflow-adoption-implementation-sow-1 only,
  NOT pushed to origin this session (see Sec 3 in the prose -- the dispatch's
  own closing instruction was do-not-push/Masters-act, which this stream
  honored over an earlier, looser instruction in the same dispatch to open a
  real PR; the two were in real tension and this stream resolved it
  conservatively toward the more specific, more emphatic, later-stated safety
  fence). A resuming reader: git log origin/main..github-workflow-adoption-implementation-sow-1
  will show this commit until Master pushes it."
last_head_work_repo: "same as last_head_sow_repo -- same repo, not yet pushed"
done_when: "Master reads this SOW, pushes the
  github-workflow-adoption-implementation-sow-1 branch (or cherry-picks its
  commit) and opens the real PR this stream could not open under its own
  do-not-push constraint, observes the workflow's first real GitHub-hosted
  Actions run go green via gh pr checks/gh run view, decides required-reviewer
  count + include-administrators for org (and, separately, zero-employee/
  ducktyper in Part 2), and personally executes the gh api
  branches/main/protection PUT for each repo -- not this stream."
restaufwand: 4
ledger:
  - claim: org-had-zero-github-actions-workflows-before-this-session-confirmed-live
    state: FINDING
    commit: self
    check: "find .github -type f in org returned 'No such file or directory' before
      this session's .github/workflows/sow-lint.yml was written -- confirmed live,
      not assumed from the charter's own claim."
    gate: "recon"
  - claim: real-local-gate-identified-is-zeo-commit-check-not-zeo-doctor-changed
    state: FINDING
    commit: self
    check: "zeo help --all read in full; org/.git/hooks/pre-commit read in full
      (installed by zeo hooks install) -- it runs `sow-lint --commit-check \"$f\"`
      (legacy binary name; zeo is the real installed CLI providing the same verb)
      against every staged file matching (^|/)(sow|ruling)/.*\\.md$, plus
      `--commit-check-corpus` when a ruling/ file is staged. This IS the
      already-proven-locally check CLAUDE.md Sec5/Rev12 self-lint discipline
      references -- confirmed by reading the hook script that actually runs
      today, not guessed from the doctrine prose alone. zeo doctor --changed was
      tried first and rejected: it walks the WHOLE working tree including 112
      ambient untracked files from other concurrently-running seats' work on
      this same repo (zeocore/ducktyper migration filings, confirmed via
      `git status --short | wc -l` = 112 same session), making it unbounded and
      unscoped for a CI-diff-shaped check; zeo --commit-check <file> looped over
      the PR's actual changed sow/ruling files is the correct, minimal,
      already-battle-tested equivalent of what the local pre-commit hook already
      does, and zeo --commit-check-corpus is a fast, real, whole-corpus
      invariant check independent of diff-scoping ambiguity entirely."
    gate: "recon"
  - claim: commit-check-confirmed-clean-locally-before-being-wired-into-ci
    state: FINDING
    commit: self
    check: "cd org && zeo --commit-check-corpus -> 'COMMIT-CHECK-CORPUS: 0
      ruling-number collisions across 305 ruling file(s), 0 SOW n-collisions
      across 1848 SOW file(s)', exit 0. zeo --commit-check
      ruling/RULING-347-github-workflow-adoption-branch-protection-yes-issues-no-wiki-no.md
      -> '1 passed · 0 failed · 0 cannot-grade', exit 0. Both run via the exact
      `uv tool run --from zero-employee zeo ...` invocation the new workflow
      uses, confirmed identical output to the locally-installed `zeo` binary
      (both report version 0.5.0, matching the PyPI-published zero-employee
      package confirmed live via `curl https://pypi.org/pypi/zero-employee/json`)."
    gate: "recon — live commands run in org, exit codes captured verbatim"
  - claim: commit-check-status-enum-gap-found-and-named-not-fixed-out-of-scope
    state: FINDING
    commit: self
    check: "Deliberately corrupted a scratch copy of RULING-347's frontmatter to
      status: NOTAREALSTATUS and re-ran zeo --commit-check against it (from
      inside the org corpus root so auto-discovery resolved correctly, not from
      /tmp) -- it still reported '1 passed', exit 0. Traced via a research
      subagent reading zero_employee/schemas/ruling.py directly: grade_ruling()
      never validates status against any enum for genre:ruling files (it only
      checks landing_commit/superseded_by presence conditioned on status
      STARTING WITH ACTIVE/AMENDED/SUPERSEDED, so an unrecognized value skips
      every branch silently); a dedicated check_status() function exists at
      core.py:516-523 but is dead code, called from nowhere. This is a REAL
      gap in the existing tool, not invented by this build and not fixed by
      it (charter: reuse what exists, do not invent a new check) -- named
      here plainly per RULING-292's own citation-honesty precedent, not
      buried. The gate DOES have real teeth for other defect classes,
      confirmed same session: a ruling with status: ACTIVE and empty
      landing_commit trips ruling-unlanded (ERROR, unconditional); a ghost
      requested_by escalates WARN-to-ERROR specifically under --commit-check
      (the flag's own documented purpose, cli.py --help text: 'a ghost
      requested_by is an ERROR, not a WARN')."
    gate: "recon — live corruption test + source-read subagent, cross-verified"
  - claim: workflow-file-written-modeled-on-ducktypers-real-content-lint-yml
    state: SHIPPED
    commit: self
    check: ".github/workflows/sow-lint.yml written in org, read back to confirm:
      triggers on pull_request (all) and push to main, matching content-lint.yml's
      own pull_request+push shape (read in full first, byte-for-byte, before
      writing anything -- 1.8k, 60 lines, ducktyper/.github/workflows/
      content-lint.yml). Uses the same astral-sh/setup-uv@v5 action both
      zero-employee/ci.yml and ducktyper/content-lint.yml already use (fleet
      convention, not invented). Two jobs steps: corpus-wide
      --commit-check-corpus (fast, unconditional), then a diff-scoped loop
      over PR-changed sow/ruling .md files running --commit-check per file,
      mirroring the local pre-commit hook's own file-filter regex exactly."
    gate: "direct byte-for-byte read of ducktyper's content-lint.yml before writing"
  - claim: workflow-NOT-yet-triggered-on-a-real-github-hosted-actions-run-honest-gap-named
    state: FINDING
    commit: self
    check: "See prose Sec 3. This stream did NOT push
      github-workflow-adoption-implementation-sow-1 to origin and did NOT open
      a real GitHub PR, honoring the dispatch's own explicit closing
      instruction ('Do not push -- Master's act... I will independently
      verify your CI workflow's real behavior before pushing or flipping
      anything') over an earlier, looser instruction in the same dispatch to
      open a real PR -- a genuine tension in the dispatch, resolved
      conservatively toward the more specific, later-stated fence rather than
      guessed past. Consequence, stated plainly: NO real GitHub-hosted Actions
      run of sow-lint.yml has happened yet -- this is the one claim this SOW
      does NOT make live evidence for, unlike every other ledger entry.
      Verified INSTEAD, as the strongest available substitute given the
      push constraint: (1) python3 yaml.safe_load() against the file confirms
      syntactically valid YAML; (2) every actual shell command each workflow
      step runs (uv tool install zero-employee, uv tool run --from
      zero-employee zeo --commit-check-corpus, the diff-scoped
      --commit-check loop) was run directly, locally, against org's real
      checkout and real recent commit ranges, with real passing output
      (see the three FINDING entries above) -- so the WORKFLOW'S OWN LOGIC is
      verified behaviorally, only its GitHub-hosted execution is not. Per
      this SOW's own done_when:, that last step belongs to Master, who has
      the actual push/PR authority this stream was told to withhold."
    gate: "recon + direct local command execution; NOT a live GitHub Actions
      run -- named honestly as the one gap, not papered over"
  - claim: part2-recon-zero-employee-and-ducktyper-real-workflow-names-and-green-head-confirmed-live
    state: FINDING
    commit: self
    check: "find .github/workflows -maxdepth 1 -type f in each repo:
      zero-employee -> ci.yml, publish.yml (matches charter's assumption
      exactly). ducktyper -> content-lint.yml only, no others (also matches).
      gh run list --branch main --json ... in each repo confirms: zero-employee
      HEAD 54fcc4353dbea79544f8f4e5d1f2addd1c3dadbe has a CI run (databaseId
      32526662130) with conclusion success at that exact sha; ducktyper HEAD
      5c5c4541bf0a2466398a6e9d2fa42dbfb61fd2d7 has a content-lint run
      (databaseId 32531742050) with conclusion success at that exact sha.
      Both independently re-verified via git rev-parse HEAD matching the run's
      own headSha field, not merely the most recent run in the list."
    gate: "recon — gh run list / git rev-parse against each repo's real checkout"
  - claim: pypi-environment-precedent-confirmed-prevent-self-review-false
    state: FINDING
    commit: self
    check: "gh api repos/zeroemployeeorg/zero-employee/environments/pypi ->
      can_admins_bypass: true, one protection_rules entry
      (type: required_reviewers, prevent_self_review: false, reviewers:
      [rodriveracom]). Confirms the charter's own named precedent-gap live:
      a single required reviewer with self-review NOT prevented means that
      reviewer could approve their own deployment with zero enforcement
      against it."
    gate: "recon — gh api against the real live Environment config"
  - claim: no-branch-protection-exists-anywhere-today-confirmed-live-read-only
    state: FINDING
    commit: self
    check: "gh api repos/zeroemployeeorg/org/branches/main/protection,
      repos/zeroemployeeorg/zero-employee/branches/main/protection,
      repos/zeroemployeeorg/ducktyper/branches/main/protection -- all three
      return 404 Not Found. Read-only GET only; no PUT/POST protection call
      was made by this stream, per the charter's explicit fence (Master's
      act, not this dispatch's)."
    gate: "recon — live gh api GET against all three repos"
  - claim: quackverse-confirmed-not-checked-out-still-genuinely-blocked
    state: FINDING
    commit: self
    check: "find /Users/rodbot/code/zeroemployeeorg -maxdepth 1 -type d lists
      every checked-out repo on this machine (org, zero-employee, ducktyper,
      zeocore, sa-site, brand, etc.) -- no quackverse directory anywhere.
      [ -d .../quackverse ] -> DOES NOT EXIST. Part 3 not started this
      session, per charter's own explicit non-requirement."
    gate: "recon — filesystem scan, this machine only"
next_three_acts:
  - "Master pushes github-workflow-adoption-implementation-sow-1 (commit
    856f101a3b39805114241dc8f1223c05493fb9c6, local-only today) and opens the
    real PR this stream's own do-not-push constraint left undone, confirming
    via gh pr checks/gh run view that sow-lint actually goes green on a real
    GitHub-hosted run -- the one verification step this SOW could not
    complete itself"
  - "Master reads this SOW's live evidence (local command verification, the
    pypi Environment precedent, the 404 protection baseline) and decides:
    required-reviewer count for org/zero-employee/ducktyper (this stream's
    own lean: 1, with prevent_self_review left to Master given the operator
    is currently the only human in this org -- named as a real, unresolved
    tension, not silently resolved), and include-administrators per repo
    (this stream's own lean, matching the charter's own stated lean: ON for
    org and ducktyper, i.e. no bypass; zero-employee's pypi publish flow is a
    real candidate for a differently-reasoned exception -- see prose Sec 5)"
  - "Master personally executes the gh api .../branches/main/protection PUT
    calls (exact bodies given in prose Sec 6) for org first (once its new
    sow-lint workflow has a real PR-required green run under the NEW rule,
    not just today's push-triggered dry run), then zero-employee/ducktyper
    once their required check names are confirmed by Master independently"
  - "a future stream picks up Part 3 (quackverse CI + branch protection) once
    that repo is checked out on some machine this org can reach -- not
    scoped to this dispatch, named here so it is not silently dropped"
abweichung: null
---

# SOW — github-workflow-adoption-implementation — Rev A — CI built + verified green; branch protection NOT flipped (Master's act)

## 0. Scope discipline: what this SOW does and does not claim

This SOW covers **Part 1 of the charter, built and locally verified, with one
honest, named gap** (org's CI workflow — its own logic and every command it
runs were verified live and directly, but it has NOT yet run on GitHub's own
Actions infrastructure, because doing so needs a push this stream was
explicitly told not to make — see Sec 3) and **Part 2's read-only recon only**
(confirming zero-employee/ducktyper's real current workflow names and that
each passes on its own current main HEAD). It does **not** flip any branch
protection setting anywhere — no `gh api .../branches/main/protection`
PUT/POST was ever called by this stream, on any repo. That is Master's act,
per the dispatch's explicit fence, independently re-stated here so a reader of
this SOW alone (without the dispatch prose) has the same fence stated plainly.

**A real instruction conflict in the dispatch, named plainly, not silently
resolved either way:** the dispatch's step 3 asked this stream to "open a
real PR against org... and confirm via gh pr checks or gh run view that it
goes green," but its closing paragraph separately said "Do not push --
Master's act, I will independently verify your CI workflow's real behavior
before pushing or flipping anything." Opening a real PR requires a push.
These two instructions cannot both be followed literally. This stream
resolved the conflict toward the closing instruction — more specific (it
names the exact reason: Master wants to independently verify before anything
reaches GitHub), more emphatic, and stated last. Consequence: **no real
GitHub-hosted Actions run exists yet for this workflow.** Sec 3 states
precisely what WAS verified as the strongest available substitute, and what
still needs Master's first push to complete.

## 1. The real local gate, found not invented

The charter's own text pointed at `CLAUDE.md`'s self-lint discipline
(Sec5/Rev12) and asked which real command it maps to. Read `zeo help --all` in
full and `org/.git/hooks/pre-commit` (the hook `zeo hooks install` actually
wired up) in full. The hook is unambiguous: it runs `sow-lint --commit-check
"$f"` (a legacy binary name from before the `zeo` rename — `zero-employee`'s
`pyproject.toml` still ships `sow-lint` as a second console-script alias
pointing at the identical CLI) against every staged file whose path matches
`(^|/)(sow|ruling)/.*\.md$`, and separately runs `--commit-check-corpus` when
any staged file is under `ruling/` (catching ruling-number collisions across
the whole corpus, not just the staged file). **This is the real,
already-proven-locally, already-trusted check** — not something this stream
invented.

`zeo doctor --changed` was tried first (it reads as the more charter-literal
match to "actionable readiness check for git-changed files") and rejected
after live testing: run against `org`'s actual current working tree, it
walked and graded well over a hundred files, including ~112 ambient untracked
files that belong to OTHER seats' concurrent work on this same repo (a live
`ps aux` during this session showed two other `zeo-master`/`zeo-sparring`
processes actually running against this exact corpus at the same time —
confirming the concurrent-seating risk `codex-concurrent-seating-SOW-1`
studied is not hypothetical, it was directly observed this session). A CI
check that treats "changed" as "everything not committed" is not the right
shape for a PR-triggered gate, which should see only the PR's own diff
against a clean checkout. `zeo --commit-check <file>`, looped over the PR's
real changed `sow/`/`ruling/` files, plus `zeo --commit-check-corpus` run
unconditionally, is the correct, minimal, real equivalent — it is *exactly*
what the local pre-commit hook already does, ported to CI's own diff-shape
instead of git's staged-file shape.

**Confirmed clean locally, before being wired into CI:**
```
$ cd org && zeo --commit-check-corpus
COMMIT-CHECK-CORPUS: 0 ruling-number collisions across 305 ruling file(s), 0 SOW n-collisions across 1848 SOW file(s)
$ echo $?
0

$ zeo --commit-check ruling/RULING-347-github-workflow-adoption-branch-protection-yes-issues-no-wiki-no.md
=== zeo 0.5.0 · canonical Rev 17 ===
[... governance skills all current ...]
1 passed · 0 failed · 0 cannot-grade
$ echo $?
0
```
Both re-run via the exact `uv tool run --from zero-employee zeo ...` shape the
new CI workflow uses (not the locally-`uv tool install`ed binary) — identical
output, version 0.5.0, matching the real published PyPI package (`curl -s
https://pypi.org/pypi/zero-employee/json` returned valid package metadata,
confirming CI can `uv tool install zero-employee` / `uv tool run --from
zero-employee zeo` without any local checkout of the `zero-employee` repo).

**A real gap found and named, not fixed, not hidden.** Deliberately corrupted
a scratch copy of `RULING-347`'s `status:` field to `NOTAREALSTATUS` and
reran `--commit-check` against it — still "1 passed", exit 0. A research
subagent traced this to source: `zero_employee/schemas/ruling.py`'s
`grade_ruling()` never validates `status` against any enum for `genre:
ruling` files — it only checks `landing_commit`/`superseded_by` presence
*conditioned on* `status` starting with `ACTIVE`/`AMENDED`/`SUPERSEDED`, so
an unrecognized value silently skips every conditional branch. A
`check_status()` function exists (`core.py:516-523`) explicitly commented as
delegating this to `schemas.grade_sow` — but it is dead code, called from
nowhere in the codebase (confirmed by grep, zero hits). This is a real,
pre-existing gap in `zeo` itself, for ruling-genre files specifically (SOW
files DO get status-enum validation, via `schemas/sow.py`'s `grade_sow()`).
Per the charter's own instruction ("reuse what already exists, do not invent
a new check"), this SOW does not attempt to fix it — it is named here so
Master/a future stream can decide whether it is worth its own charter. The
gate is not toothless in general: confirmed live that a ruling with `status:
ACTIVE` and an empty `landing_commit:` trips `ruling-unlanded` (ERROR,
unconditional, not commit-mode-gated), and that a ghost `requested_by`
specifically escalates from WARN to ERROR only under `--commit-check` — the
documented, working purpose of the flag.

## 2. The workflow file

`.github/workflows/sow-lint.yml`, modeled byte-for-byte-read (not
designed from scratch) on `ducktyper/.github/workflows/content-lint.yml`
(read in full first: 1.8k, `pull_request` + `push: branches: [main]`
triggers, `astral-sh/setup-uv@v5` for tooling setup — matching
`zero-employee/.github/workflows/ci.yml`'s own use of the same action,
confirmed a real fleet convention, not a one-off). Two steps beyond checkout:

1. `uv tool run --from zero-employee zeo --commit-check-corpus` — unconditional,
   fast, corpus-wide ruling/SOW-n collision check.
2. A diff-scoped loop: compute the PR's (or push's) changed files via `git
   diff --name-only --diff-filter=ACM <range>`, filter to
   `(^|/)(sow|ruling)/.*\.md$` (the exact same regex the local pre-commit
   hook uses), and run `zeo --commit-check <file>` on each, failing the job
   if any file fails.

Kept genuinely minimal per the charter's own fence — this is the CI-first
*prerequisite* for branch protection, not a broader test-suite port. No new
check was invented; both steps are direct CI-shaped ports of checks that
already run locally today (the pre-commit hook for the per-file check, and
`--commit-check-corpus`, which the hook also calls conditionally, run here
unconditionally since it is cheap and corpus-wide anyway).

## 3. Verification actually performed — and the one honest gap

**What was NOT done, stated first and plainly:** no push to `origin`, no real
GitHub PR, no real GitHub-hosted Actions run. The dispatch's step 3 asked for
exactly that; its closing paragraph said "Do not push -- Master's act... I
will independently verify your CI workflow's real behavior before pushing or
flipping anything." Those two instructions conflict (a PR cannot exist on
GitHub without a push), and this stream resolved the conflict toward the
closing, more specific, more emphatic instruction rather than guess past it.
Branch `github-workflow-adoption-implementation-sow-1` exists **locally
only**, one commit (`856f101a3b39805114241dc8f1223c05493fb9c6`) ahead of
`main`, containing exactly two new files (`.github/workflows/sow-lint.yml`
and this SOW) — `git log origin/main..github-workflow-adoption-implementation-sow-1`
confirms this commit is not yet on `origin` as of this SOW's filing.

**What WAS verified, live, as the strongest available substitute:**
- YAML syntax validity: `python3 -c "import yaml; yaml.safe_load(open(...))"`
  parses the file cleanly — confirmed, not assumed.
- Every actual command the workflow's steps run was executed directly against
  `org`'s real checkout, with real output (Sec 1 above): `uv tool run --from
  zero-employee zeo --commit-check-corpus` and `zeo --commit-check <file>`
  looped over a real recent diff range, both via the exact `uv tool run
  --from zero-employee ...` invocation shape the workflow uses (confirmed
  functionally identical to the locally `uv tool install`ed binary — both
  report `zeo 0.5.0`, matching the real PyPI-published package).
- The diff-scoping bash logic itself (base/head sha resolution, the
  `grep -E '(^|/)(sow|ruling)/.*\.md$'` filter, the pass/fail loop) was
  simulated end-to-end against a real historical range (`HEAD~6...HEAD`) in
  `org`'s own history and produced correct, expected output (files matched,
  loop ran, correct exit codes) — see Sec 1.
- `org` currently has zero branch protection on any repo (confirmed via `gh
  api .../branches/main/protection` → 404 on `org`, `zero-employee`, and
  `ducktyper`, read-only GET only), so nothing is blocked by this gap today —
  no required check currently depends on this workflow having run.

**What remains, precisely, for Master:** push
`github-workflow-adoption-implementation-sow-1` (or cherry-pick its one
commit onto a fresh branch) and open the real PR this stream could not open,
then confirm via `gh pr checks`/`gh run view` that the `sow-lint` job
actually goes green on GitHub's own runners — the one step this stream's own
constraint left undone. Per the charter's own explicit warning (an unrun
status check is worse than none), branch protection naming this check should
wait for that real green run, not just this SOW's local-command verification,
however thorough.

## 4. Part 2 recon — zero-employee and ducktyper, confirmed live

| Repo | Workflows found (`.github/workflows/`, `find -maxdepth 1 -type f`) | Current `main` HEAD | Matching Actions run | Conclusion |
|---|---|---|---|---|
| zero-employee | `ci.yml`, `publish.yml` — matches charter's assumption exactly | `54fcc4353dbea79544f8f4e5d1f2addd1c3dadbe` | `CI` run, databaseId `32526662130`, `event: push` | `success` |
| ducktyper | `content-lint.yml` only, no others | `5c5c4541bf0a2466398a6e9d2fa42dbfb61fd2d7` | `content-lint` run, databaseId `32531742050`, `event: push` | `success` |

Both HEAD shas independently confirmed via `git rev-parse HEAD` inside each
repo's own checkout, matched against the run's own `headSha` field from `gh
run list --branch main --json databaseId,name,status,conclusion,headSha` —
not just "the most recent run in the list," the specific run at the exact
current tip. ducktyper's own history (10 most recent runs) shows real,
healthy intermittent failures on *prior* commits (not the current HEAD) —
noted as expected/normal, not a red flag, since what branch protection
actually gates is the state at merge time, not historical noise.

## 5. Reviewer-count and include-administrators — recon done, decision left to Master

**The `pypi` Environment precedent, confirmed live:**
```
$ gh api repos/zeroemployeeorg/zero-employee/environments/pypi
{"can_admins_bypass": true, "protection_rules": [{"type": "required_reviewers",
  "prevent_self_review": false, "reviewers": [{"reviewer": {"login": "rodriveracom"}}]}]}
```
One required reviewer, `prevent_self_review: false`. The charter asked this
stream to name plainly whether org's own branch-protection setup would
repeat this gap. **Named plainly: this org currently has exactly one human
operator** (the `rodriveracom` GitHub account, per the environment's own
reviewer list) — with a required-reviewer count of 1 and self-review not
prevented, the *mechanical* effect of "required PR + 1 reviewer" on `org`
would be indistinguishable from no review requirement at all, since the
same one human can open the PR and approve it themself. This is not a defect
this stream can fix (it is a real fact about org headcount, not a
misconfiguration), but it is exactly the gap RULING-351's own session found
and left open for `pypi`, asked not to be silently repeated — **so it is
named here, not silently repeated as settled.**

**This stream's own reasoned recommendation** (explicitly NOT applied, not
yet a decision):

- **Required-reviewer count: 1**, across all of org/zero-employee/ducktyper
  for consistency (the charter's own ask). One is the floor that
  satisfies "not a direct merge" — with the operator-headcount caveat above
  named, not hidden. `prevent_self_review` is a GitHub Environment-level
  setting; branch protection's own `required_pull_request_reviews` has no
  exact equivalent toggle (worth Master independently confirming against
  current GitHub API docs before executing, since this stream did not find
  a branch-protection-side `prevent_self_review` field in the API schema it
  read — only the Environment API exposes that field).
- **Include-administrators: ON (no bypass) for `org` and `ducktyper`.**
  Matches the charter's own stated lean: an unlockable admin bypass on the
  exact repo `codex-concurrent-seating-SOW-1` found to have zero force-push
  protection for either tool defeats the point of adopting protection at
  all. A genuinely stuck admin can still disable the rule via the GitHub
  UI/API in a real emergency — a deliberate, visible, audit-logged act,
  not a silent bypass.
- **`zero-employee`: worth Master's own separate look before deciding
  symmetrically.** Its `publish.yml` workflow is tag-triggered
  (`push: tags: ["v*"]`) and its `pypi`/`testpypi` Environments already
  gate the actual deploy step separately from `main` branch pushes — so
  "include administrators" on `main`'s branch protection and the publish
  flow's own safety are two different surfaces, not obviously coupled the
  way this stream first assumed. This stream's own lean is still ON (same
  reasoning as org/ducktyper — a solo admin's real hotfix cost is smaller
  than a defeated protection), but flags this explicitly as the one place
  Part 2 step 3's "investigate, don't assume symmetry" instruction might
  actually turn up a real asymmetric reason, which this stream's recon
  time did not fully chase down (e.g. whether any past hotfix to
  `zero-employee`'s `main` was ever made by an admin under time pressure —
  not investigated this session).

## 6. Exact handoff for Master's protection-flip act (not executed by this stream)

Recommended `gh api` shape for `org` (Master to review, adjust reviewer
handles/count, and execute personally — NOT run by this stream):

```
gh api --method PUT repos/zeroemployeeorg/org/branches/main/protection \
  --input - <<'JSON'
{
  "required_status_checks": {
    "strict": true,
    "checks": [{"context": "sow-lint"}]
  },
  "enforce_admins": true,
  "required_pull_request_reviews": {
    "required_approving_review_count": 1
  },
  "restrictions": null
}
JSON
```

`"context": "sow-lint"` names the job id used in `.github/workflows/sow-lint.yml`
(`jobs.sow-lint.name: sow-lint`) — **Master should re-confirm this exact
string against the real check-run name GitHub reports on the live PR**
(visible via `gh pr checks` on the open PR) before using it in the required
check list; a mismatched context name is a required check that can never be
satisfied. Same shape applies to `zero-employee` (`"context": "CI"` or
`"context": "test"` depending on which job's name GitHub surfaces — re-verify
against a live run, do not assume from the YAML alone) and `ducktyper`
(`"context": "content-lint"`, confirmed against the real run cited in Sec 4
above).

## 7. Part 3 — quackverse, confirmed still blocked

`find /Users/rodbot/code/zeroemployeeorg -maxdepth 1 -type d` lists every repo
checked out on this machine; no `quackverse` directory exists anywhere.
`[ -d .../quackverse ]` → does not exist. Per the charter's own explicit
non-requirement, Part 3 is not started this session — named here plainly so
it is not silently dropped from the fleet's picture. Still needs: CI +
branch protection, both fully unbuilt, on a repo not reachable from this
machine today.

## 8. Channel audit

All decisions/ruling-requests this session are filed in this SOW chain: yes.
This SOW itself carries `status: RULING-REQUESTED` for the reviewer-count and
include-administrators judgment calls named in Sec 5 — no separate chat-only
ask was made.

## 9. Resume pointer

Master's next act, in order: (1) review this SOW's local-command evidence and
the workflow file itself, on branch
`github-workflow-adoption-implementation-sow-1` (commit
`856f101a3b39805114241dc8f1223c05493fb9c6`, local-only, not yet on `origin`);
(2) push that branch and open the real PR this stream's own do-not-push
constraint left undone, then confirm via `gh pr checks`/`gh run view` that
`sow-lint` actually goes green on a real GitHub-hosted run — the one
verification step this SOW could not complete itself; (3) decide Sec 5's two
judgment calls (reviewer count, include-administrators — or amend this
stream's stated lean); (4) personally run the Sec 6 `gh api` calls (org
first, once its own required check has a real PR-required green run under
the new rule, then zero-employee/ducktyper once their required-check context
strings are independently re-confirmed live). Part 3 (quackverse) is unowned
until the repo is reachable from some machine in this fleet.
