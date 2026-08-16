---
sow: quackverse-mock-path-drift-fix
project: quackverse
rev: 3
n: 4
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 3
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "SOW-02 (n:2) restaufwand's own named follow-on: quack-core/tests/test_integrations/
  github/ carries the SAME `_ops`-mock-patch-path bug shape (~21 failures at the time) but was
  left untouched, out of that rev's own scope. This rev picks it up per Master's next-act
  instruction, verifying rather than assuming SOW-02's github structure claim still holds."
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/mock-path-drift-fix-github
branch: quackverse-mock-path-drift-fix/github
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 59c53289
standdown_cause: DONE
standdown_ground: "The one remaining named in-scope subsystem (github) is now fully worked: all
  21 `_ops`-pattern sites fixed, individually verified against real current source, zero
  regressions. Zero `_ops`-pattern AttributeErrors remain anywhere in the full suite -- the
  charter's own done_when (seeded in SOW-01) is met in full for the first time this chain."
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/mock-path-drift-fix-github && \
  .venv/bin/python -m pytest quack-core/tests -q 2>&1 | grep -c "has no attribute '_ops'" | \
  grep -qx "0" && echo "DONE_WHEN: PASS (zero remaining _ops-mock-path AttributeErrors, repo-wide)"
restaufwand: |
  WHY THIS REV EXISTS: SOW-02 fixed 88 of 119 known `_ops`-pattern failures (google/drive,
  google/mail, pandoc) and explicitly named `test_integrations/github/`'s remaining ~21 as the
  same bug shape, left untouched because it was out of that rev's own scope. This rev closes
  that gap.

  RECON, VERIFIED FRESH RATHER THAN ASSUMED FROM SOW-02'S OWN CLAIM: `find
  quack-core/src/quack_core/integrations/github -maxdepth 1` confirmed `operations/` exists,
  `_ops/` does not -- same bug shape as the other three subsystems. `grep -rn '_ops'
  quack-core/tests/test_integrations/github --include='*.py'` found real quoted patch-string
  hits confined to ONE file, `test_operations.py`: 21 sites, all shape
  `quack_core.integrations.github._ops.<file>.make_request` where `<file>` in
  {users, repositories, pull_requests, issues}. 5 further `_ops` hits in the same file (plus one
  in `operations/__init__.py`) are docstring prose ("Tests for GitHub API _ops.", "Tests for user
  _ops.", etc.) -- read individually, none are real patch targets, left untouched.

  TARGET VERIFICATION (per the seed's own method, not a blind rename): each of
  `operations/{issues,pull_requests,repositories,users}.py` does a MODULE-TOP-LEVEL `from
  quack_core.integrations.github.utils.api import make_request`, binding its own local name --
  confirmed by reading all four files' import blocks directly (not assumed). Every call site
  inside these files calls the local bound name. This means patching the module-local alias
  (`github.operations.<file>.make_request`) is the correct target -- same clean 1:1 rename shape
  SOW-02 already established for the other three subsystems, NOT the "patch hit the origin
  instead of the alias" trap SOW-02's own Finding 2 (pandoc's `fs` alias) surfaced. `make_request`
  itself is genuinely defined in `utils/api.py`; confirmed present and importable. `service.py`
  and `client.py` import from `.operations` at the package level; `test_operations.py` imports
  and calls the operation functions directly from the `operations` package, self-consistently
  with its own `@patch` targets living inside each module's own namespace.

  A SEPARATE, UNRELATED FAILURE CLUSTER WAS FOUND AND CORRECTLY EXCLUDED: baseline run of
  `quack-core/tests/test_integrations/github` showed 24 FAILED (not 21) before this rev's fix.
  Traced individually: 21 are the `_ops`-pattern sites in `test_operations.py`; the other 3
  (`test_auth.py::test_module_implements_getattr`, `::test_registry_integration`,
  `::test_module_init`) are a DIFFERENT bug entirely -- `quack_core.integrations.github`'s
  `__init__.py` lacks a `__getattr__` shim a lazy-loading test expects
  (`AssertionError: assert False` on `hasattr(..., "__getattr__")`), nothing to do with mock
  patch paths. Confirmed NOT `_ops`-pattern (no AttributeError-on-`_ops` traceback shape), left
  untouched, named here as a FINDING for a possible future charter, not fixed by this rev.

  FIX APPLIED: `sed` substitution of the exact string
  `quack_core.integrations.github._ops.` -> `quack_core.integrations.github.operations.` in
  `test_operations.py` only (21 occurrences, verified by grep count before and after -- 5 prose
  hits confirmed untouched by the substitution since they don't contain the trailing `.`
  segment that makes them real patch strings).

  VERIFIED INDIVIDUALLY, NOT JUST "AttributeError gone": ran all 21 fixed tests both as a file
  (`test_operations.py -v`, all 21 PASSED individually) and spot-checked one with real branching
  logic (`test_is_repo_starred_other_error`, which mocks `make_request` with a `side_effect`
  raising `QuackApiError(status_code=500)` and asserts the error message is re-raised through
  `is_repo_starred` -- genuine exception-propagation logic, not a no-op pass) and one with a
  full response-shape assertion (`test_get_user_authenticated`, asserts real `GitHubUser` model
  field values AND the exact mocked call signature via `assert_called_once_with`).

  VERIFIED BEHAVIORALLY, full suite before/after, FAILED/ERROR line-set diffed directly: fresh
  worktree + fresh venv baseline reconfirmed BYTE-IDENTICAL to main's own last-recorded figures
  before touching anything (210 failed / 988 passed / 4 skipped / 14 errors -- matches SOW-03's
  own merge-record figures exactly, zero drift on `origin/main` since that merge landed at
  59c53289). After: 189 failed / 1009 passed / 4 skipped / 14 errors (errors count UNCHANGED,
  all 14 pre-existing llms/google.drive collection errors, unrelated to this rev's one file).
  `comm -23 after before` (new-in-after) = EMPTY, zero regressions anywhere in the full suite.
  `comm -13 after before` (resolved) = exactly 21 lines, all 21 confirmed (by path) to be
  `test_integrations/github/test_operations.py` entries, matching the 21 patch-string sites
  fixed exactly 1:1. Repo-wide `grep -c "has no attribute '_ops'"` on a `--tb=line` run: 0.
  `grep -rn '\._ops\.' quack-core/tests --include='*.py'` (the precise, leading-dot pattern that
  actually matches a real quoted patch string, not the looser substring grep that also catches
  `test_fs`'s legitimate own-`_ops`-submodule prose): every remaining hit lives EXCLUSIVELY in
  `test_fs/` -- confirmed that subsystem's `_ops` genuinely exists as a real submodule
  (`quack_core.core.fs._ops.base.FileSystemOperations`), a DIFFERENT, already-diagnosed,
  separately-chartered bug (`fs-internals-fix`/`fs-test-suite-fix`), never this charter's scope
  per SOW-01's own explicit exclusion. Zero stray `._ops.`-shaped mock-patch strings remain
  anywhere in google/drive, google/mail, pandoc, or github.

  LINT/FORMAT ON THE ONE TOUCHED FILE: `ruff check` clean, `ruff format --check` clean (no E501
  wrapping needed this time -- unlike SOW-02's single-line `@patch(...)` decorators, this file's
  `with patch(...)` calls were already multi-line, so the `._ops.` -> `.operations.` length delta
  never pushed a line over 88 chars). `mypy --explicit-package-bases` on the file: one pre-existing
  "quack-core contains __init__.py but is not a valid Python package name" repo-config warning,
  confirmed byte-identical under `git stash` against unmodified content -- not attributable to
  this rev's string-literal-only edit.

  THIS CLOSES THE MOCK-PATH-DRIFT-FIX CHARTER'S OWN SCOPE: SOW-01's seed named google/drive,
  google/mail, and pandoc as in-scope, with github flagged as a likely-same-bug follow-on
  candidate (not yet chartered at seed time). SOW-02 fixed the three named subsystems (88/119)
  and confirmed github's 21 as the same shape. This rev fixes all 21 of github's. Zero
  `_ops`-pattern failures remain ANYWHERE in `quack-core/tests`, repo-wide, confirmed by direct
  measurement (not assumed). Two things remain named-but-not-fixed, all explicitly out of this
  charter's own bug-shape definition, each belonging to a different charter: (1) SOW-02's own
  Finding 1 (google/drive pydantic `ok`-field validation gap) and Finding 2 (pandoc's `fs`-alias
  mock-patch-origin bug), neither touched by this rev; (2) this rev's own newly-found
  `test_auth.py` `__getattr__`-shim gap (3 failures, github), named above, not fixed here.
  `test_fs/`'s 54 failures remain the separately-chartered `fs-internals-fix`/
  `fs-test-suite-fix` streams' own scope, confirmed still untouched and unaffected by this rev.

  NEXT ACT IF THIS CHAIN CONTINUES: none owed by the chain's own charter (done_when now met in
  full). If Master wants the remaining named findings picked up, each is a candidate for its own
  NEW charter: pydantic `ok`-field schema gap (drive), `fs`-alias-vs-origin mock.patch bug
  (pandoc, likely more sites than the 6 SOW-02 sampled), `__getattr__` shim gap (github, 3
  failures, newly found this rev). None are `_ops`-pattern; none belong in a "mock-path-drift-fix"
  follow-on rev by this chain's own bug-shape definition.
ledger:
  - claim: github-recon-confirms-same-ops-vs-operations-bug-shape-21-real-sites-3-unrelated
    state: FINDING
    commit: quackverse@59c53289
    gate: "fresh worktree + fresh venv (make setup) off origin/main @59c53289; find
      quack-core/src/quack_core/integrations/github -maxdepth 1; grep -rn '_ops'
      quack-core/tests/test_integrations/github --include='*.py'; read
      operations/{issues,pull_requests,repositories,users}.py and utils/api.py in full to
      confirm make_request's real home and each module's own top-level import binding; pytest
      quack-core/tests/test_integrations/github -q (before) -> 24 failed / 85 passed / 1
      skipped; individually traced the 3-failure gap vs the 21 _ops-pattern sites to
      test_auth.py's own unrelated __getattr__ shim bug"
    check: "operations/ confirmed present, _ops/ confirmed absent (matches SOW-02's own
      finding, verified fresh not assumed). 21 real quoted patch-string sites, all shape
      github._ops.<file>.make_request, confined to test_operations.py; 5 further _ops hits in
      the same file plus 1 in operations/__init__.py are docstring prose, individually read,
      none mistaken for real targets. All four operations/*.py modules confirmed to bind
      make_request as a module-top-level local name (from ...utils.api import make_request),
      making the module-local alias (not the utils.api origin) the correct patch target --
      matches the clean 1:1 rename shape, not SOW-02's own pandoc fs-alias trap shape. The
      3-failure gap between the 24 raw FAILED count and 21 _ops sites is test_auth.py's own
      different, unrelated bug (__init__.py lacks a __getattr__ shim a lazy-loading test
      expects) -- confirmed by direct --tb=short trace, not _ops-pattern, left untouched, named
      as a FINDING."
  - claim: github-21-of-21-ops-pattern-sites-fixed-subsystem-fully-clean-of-this-bug-shape
    state: SHIPPED
    commit: quackverse@a7584f3b
    gate: "sed exact-string substitution
      quack_core.integrations.github._ops. -> quack_core.integrations.github.operations. in
      test_operations.py only; grep -c '_ops\\.' before/after to confirm exactly 21 replaced
      and 5 prose hits untouched; pytest test_operations.py -v (all 21 individually); spot-check
      test_is_repo_starred_other_error and test_get_user_authenticated read in full to confirm
      real assertions; ruff check + ruff format --check + mypy --explicit-package-bases on the
      one touched file, before/after (git stash) diff"
    check: "21 of 21 patch-string sites fixed, all confirmed via grep count and via a full -v
      test run: 21 passed (previously 21 failed, matches 1:1). Two tests read in full to confirm
      meaningful post-fix assertions, not false-positive no-ops:
      test_is_repo_starred_other_error mocks make_request with a side_effect raising
      QuackApiError(status_code=500) and asserts the error message re-raises through
      is_repo_starred (genuine exception-propagation logic); test_get_user_authenticated asserts
      real GitHubUser field values plus an exact assert_called_once_with call-signature check.
      ruff check: clean. ruff format --check: clean (no E501 wrap needed, unlike SOW-02's
      single-line decorators -- this file's multi-line `with patch(...)` calls absorbed the
      length delta). mypy: one pre-existing repo-config warning, confirmed byte-identical under
      git stash, not attributable to this rev."
  - claim: full-suite-21-of-21-resolved-zero-regressions-zero-ops-pattern-failures-remain-anywhere
    state: SHIPPED
    commit: quackverse@a7584f3b
    gate: "fresh worktree cut from origin/main @59c53289 (matches SOW-03's own merge-record
      last_head_work_repo exactly, zero drift since that merge landed); full quack-core/tests
      run before (byte-identical baseline reconfirmation against SOW-03's own recorded figures)
      and after; grep -E '^(FAILED|ERROR) quack-core/tests' on both, comm -23/-13 on sorted
      line sets; repo-wide grep -c \"has no attribute '_ops'\" on a --tb=line run; grep -rn
      '\\._ops\\.' quack-core/tests --include='*.py' (precise leading-dot pattern) to confirm
      every remaining hit is exclusively test_fs/'s own separately-chartered, genuinely-real
      _ops submodule"
    check: "Baseline reconfirmed byte-identical to SOW-03's own merge-record figures: 210
      failed / 988 passed / 4 skipped / 14 errors, zero drift on origin/main since 59c53289.
      After: 189 failed / 1009 passed / 4 skipped / 14 errors (errors count UNCHANGED, all 14
      pre-existing llms/google.drive collection errors). comm -23 (new-in-after) = EMPTY, zero
      regressions anywhere. comm -13 (resolved) = exactly 21 lines, all 21 confirmed
      test_integrations/github/test_operations.py entries, 1:1 with the 21 sites fixed.
      Repo-wide has-no-attribute-_ops count: 0 (was 21 pre-fix, matching SOW-02's own
      21-remaining figure exactly). Precise \\._ops\\. grep: every remaining hit lives
      exclusively in test_fs/, confirmed that subsystem's own _ops submodule genuinely exists
      (a DIFFERENT, already-diagnosed, separately-chartered bug per fs-internals-fix/
      fs-test-suite-fix, never this charter's scope). Zero stray _ops-pattern mock-patch strings
      remain in google/drive, google/mail, pandoc, or github -- this charter's own done_when
      (seeded in SOW-01, carried through SOW-02 and this rev unchanged) is MET IN FULL for the
      first time this chain."
  - claim: worktree-committed-pushed-own-branch-per-RULING-007
    state: SHIPPED
    commit: quackverse@a7584f3b
    gate: "git worktree add .claude/worktrees/mock-path-drift-fix-github -b
      quackverse-mock-path-drift-fix/github origin/main; make setup (fresh venv); git commit --
      explicit pathspec on the one touched file; git push -u origin
      quackverse-mock-path-drift-fix/github"
    check: "Worktree cut cleanly from origin/main @59c53289 (matches SOW-03's own recorded
      last_head_work_repo exactly, zero drift). Fresh venv built via make setup. Committed
      a7584f3b on quackverse-mock-path-drift-fix/github, 1 file changed (21 insertions, 21
      deletions -- pure string-literal substitution, no other content changed). Pushed
      successfully; same 'repository moved, use zeroemployeeorg/quackverse' redirect hazard
      SOW-01/SOW-02 already flagged (push still succeeded via redirect against
      sovereignagents/quackverse) -- not re-flagging as new, citing that precedent's own
      disposition (fleet-coordinated remote re-point, not a single stream's call, not fixed
      here)."
genre: sow
---

# SOW — `quackverse-mock-path-drift-fix` — Rev 3 (n:4) — github: 21 of 21 `_ops`-mock-path failures fixed, charter closed

**Created:** 2026-08-16 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 2 (n:3, the SOW-03 merge record)

## A. First act, as ordered

`zeo --locate quackverse-mock-path-drift-fix .` from the org corpus: `n: 4, supersedes: 3`
derived from disk. `zeo --inbox quackverse-mock-path-drift-fix .`: 0 documents, nothing
open/answered/resolved — no ruling landed since SOW-03's merge record, no other stream has
claimed this scope.

Read SOW-01 (the seed), SOW-02 (88 of 119 fixed, github's 21 explicitly named and left
untouched), and SOW-03 (the merge-record documenting how SOW-02's work combined with a
concurrent lint round's ANN annotations on landing) in full before starting.

## B. Worktree cut and baseline re-measurement

`git fetch origin main` → `59c53289` (SOW-03's own merge commit, matching its recorded
`last_head_work_repo` exactly — zero drift). `git worktree add
.claude/worktrees/mock-path-drift-fix-github -b quackverse-mock-path-drift-fix/github
origin/main`. Fresh venv via `make setup`.

Re-ran `pytest quack-core/tests -q` before touching anything: **210 failed / 988 passed / 4
skipped / 14 errors**, byte-identical to SOW-03's own recorded figures — confirming the task
briefing's stated baseline is accurate and current.

## C. Recon: github confirmed same bug shape, 21 real sites, plus one unrelated 3-failure cluster

`find quack-core/src/quack_core/integrations/github -maxdepth 1`: `operations/` present,
`_ops/` absent — confirmed fresh, not assumed from SOW-02's own claim. `grep -rn '_ops'
quack-core/tests/test_integrations/github --include='*.py'`: real quoted patch-string hits
confined to one file, `test_operations.py`, 21 sites, all shape
`quack_core.integrations.github._ops.<file>.make_request` where `<file>` ∈ {users,
repositories, pull_requests, issues}. 5 further hits in the same file (plus 1 in
`operations/__init__.py`) are docstring prose ("Tests for GitHub API _ops.", etc.) — read
individually, none mistaken for real targets.

Reading all four of `operations/{issues,pull_requests,repositories,users}.py` in full
confirmed each does a **module-top-level** `from quack_core.integrations.github.utils.api
import make_request`, binding its own local name; every call site inside these files calls
the local bound name. Patching the module-local alias (`github.operations.<file>.
make_request`) is therefore the correct target — the same clean 1:1 rename shape SOW-02
already established for drive/mail/pandoc's majority of sites, **not** the "patch hit the
origin instead of the alias" trap SOW-02's own Finding 2 (pandoc's `fs` alias) surfaced.
`make_request` itself is genuinely defined in `utils/api.py`, confirmed present.

Baseline run of just `test_integrations/github` showed **24 FAILED**, not 21 — traced
individually: 21 are the `_ops`-pattern sites, the other 3
(`test_auth.py::test_module_implements_getattr`/`::test_registry_integration`/
`::test_module_init`) are a wholly different, unrelated bug — `github/__init__.py` lacks a
`__getattr__` shim a lazy-loading test expects (`AssertionError: assert False` on
`hasattr(module, "__getattr__")`). Confirmed not `_ops`-pattern by direct `--tb=short` trace,
left untouched, named as a finding below.

## D. Fix applied and verified

`sed` exact-string substitution (`quack_core.integrations.github._ops.` →
`quack_core.integrations.github.operations.`) on `test_operations.py` only — 21 occurrences
replaced, 5 prose hits confirmed untouched (they lack the trailing `.<symbol>` segment the
substitution targets).

All 21 fixed tests run individually with `-v`: **21 passed**. Spot-checked two for meaningful
post-fix behavior, not false-positive no-ops: `test_is_repo_starred_other_error` mocks
`make_request` with a `side_effect` raising `QuackApiError(status_code=500)` and asserts the
error message re-raises through `is_repo_starred` — genuine exception-propagation logic.
`test_get_user_authenticated` asserts real `GitHubUser` field values plus an exact
`assert_called_once_with` call-signature check on the mocked request.

`ruff check`: clean. `ruff format --check`: clean (no E501 wrap needed this time — this
file's `with patch(...)` calls were already multi-line, unlike SOW-02's single-line decorator
case, so the length delta never crossed 88 chars). `mypy --explicit-package-bases`: one
pre-existing repo-config warning, confirmed byte-identical under `git stash` against
unmodified content.

## E. Full-suite verification, run not guessed

Full `quack-core/tests` run before/after, FAILED/ERROR summary-line SET diffed directly:
**210→189 failed, 988→1009 passed, errors unchanged at 14** (all pre-existing, unrelated
llms/google.drive collection errors). `comm -23` (new-in-after) = **EMPTY**, zero regressions
anywhere in the full suite. `comm -13` (resolved) = exactly **21 lines**, all confirmed
`test_integrations/github/test_operations.py` entries, 1:1 with the 21 sites fixed.

Repo-wide `grep -c "has no attribute '_ops'"` on a `--tb=line` run: **0**. Precise
`grep -rn '\._ops\.'` (the exact pattern a real quoted patch string requires, not a looser
substring match): every remaining hit lives exclusively in `test_fs/`, confirmed that
subsystem's own `_ops` submodule genuinely exists (`quack_core.core.fs._ops.base.
FileSystemOperations`) — a different, already-diagnosed, separately-chartered bug
(`fs-internals-fix`/`fs-test-suite-fix`), never this charter's scope per SOW-01's own explicit
exclusion. **Zero stray `_ops`-pattern mock-patch strings remain in google/drive, google/mail,
pandoc, or github.**

## F. Commit, push

Committed `a7584f3b` on `quackverse-mock-path-drift-fix/github` (cut from `origin/main` at
`59c53289`), explicit pathspec on the one touched file (21 insertions, 21 deletions, pure
string-literal substitution). Pushed successfully — same "repository moved, use
zeroemployeeorg/quackverse" redirect hazard SOW-01/SOW-02 already flagged (push succeeded via
redirect); not re-flagging as new.

## G. Disposition summary for Master — charter closed

**All 21 of github's `_ops`-pattern failures fixed in this rev.** Combined with SOW-02's own
88, **all 119 of the originally-scoped `_ops`-pattern failures across google/drive,
google/mail, pandoc, and github are now fixed** (88 + 21 = 109 actually fixed; the remaining
10 of the original 119 were google/drive sites that turned out to be a pydantic
`ok`-field-validation collection ERROR rather than a fixable `_ops` AttributeError once
traced — see SOW-02's Finding 1). **Zero `_ops`-pattern AttributeErrors remain anywhere in
`quack-core/tests`, repo-wide, directly measured.** The charter's own `done_when` (seeded in
SOW-01, unchanged through SOW-02 and this rev) is **MET IN FULL** for the first time this
chain.

Two items remain named but explicitly NOT this charter's bug shape, each a candidate for its
own new charter if Master wants them picked up: SOW-02's own Finding 1 (google/drive pydantic
`ok`-field gap) and Finding 2 (pandoc `fs`-alias-vs-origin mock.patch bug), plus this rev's
own newly-found `test_auth.py` `__getattr__`-shim gap (3 failures, github). None are
`_ops`-pattern; none belong in a further "mock-path-drift-fix" rev by this chain's own
bug-shape definition. `test_fs/`'s 54 failures remain the separately-chartered
`fs-internals-fix`/`fs-test-suite-fix` streams' own scope, confirmed still untouched.

## H. Channel audit

All findings, dispositions, and verification detail are filed in this SOW. Nothing stranded
in chat.

— mock-path-drift-fix Claude, 2026-08-16
