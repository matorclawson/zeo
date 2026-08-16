---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 37
n: 41
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 40
status: SHIPPED
resolved_by: null
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "master, held back the prior github/service.py merge
  because it dropped repo-wide coverage below the newly-live 90% floor
  (coverage-90 round7 landed on main at cabe4a76 in between), directed
  this stream to add tests covering its own 10 new guard branches"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round17-strict
branch: quackverse-lint-mypy-backlog/round17-strict
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: b5d24cdb
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round17-strict && \
  make lint && \
  make test-fast 2>&1 | grep -q "1968 passed" && \
  make test 2>&1 | grep -q "Required test coverage of 90% reached. Total coverage: 90.06%" && \
  make typecheck 2>&1 | tail -1 | grep -qx "Found 401 errors in 98 files (checked 442 source files)" && \
  echo "DONE_WHEN: PASS (coverage floor restored, mypy fix preserved, zero regressions)"
  # Run this session, 2026-08-16: PASS.
restaufwand: |
  401 mypy strict errors remain, unchanged from before this SOW (this
  SOW's own charter was coverage repair, not further mypy clustering --
  the count is reported for completeness/continuity, not because
  anything moved). Coverage restored to 90.06% (was 89.97% immediately
  after this stream's own github/service.py fix landed alongside
  coverage-90's own round7 merge). Trend: the coverage floor is now a
  live, binding gate on trunk going forward -- every future
  lint-mypy-backlog merge must hold it, not just clear mypy.
ledger:
  - claim: rebase-onto-coverage90-round7-merge
    state: SHIPPED
    commit: cabe4a76
    gate: "git merge-base origin/main HEAD, work_repo, before any fix work"
    check: "origin/main had moved to cabe4a76 (Master reset local main
      back to this commit after holding back the prior merge -- confirmed
      origin/main itself was never touched per Master's own report,
      re-verified live via git fetch + git rev-parse). git diff against
      my prior branch tip showed a real divergence this time (unlike
      every prior rebase this session) -- coverage-90's round7 merge
      landed 25 files' worth of new/changed test coverage plus its own
      RULING-243/246 fixes to drive/service.py and mail/operations/
      email.py (confirming those sites -- SOW-39/40's own carried-forward
      finding -- are now resolved by the owning stream, no longer this
      chain's concern to re-verify). git rebase origin/main: 'Successfully
      rebased (1/1)', zero conflicts (my github/service.py fix and
      coverage-90's own changes never touched the same file). Post-rebase:
      HEAD == merge-base == origin/main == cabe4a76 before this SOW's own
      new commit, confirmed live, not assumed from Master's account alone."
  - claim: ten-guard-branches-covered-floor-restored
    state: SHIPPED
    commit: b5d24cdb
    gate: "make lint + make typecheck + make test-fast + make test
      (coverage), full depth, this session"
    check: "make test BEFORE this SOW's own new tests (immediately
      post-rebase, confirming Master's own reported number independently):
      FAIL Required test coverage of 90% not reached. Total coverage:
      89.97%. github/service.py itself: 88%, 25 missed lines (103-106,
      124, 129-134, 166, 181-184, 202, 235, 293-299, 330, 363, 397, 430,
      479, 522, 574) -- cross-referenced against grep 'if self.client is
      None\\|if self.config is None' output (lines 98, 201, 234, 329,
      362, 396, 429, 478, 521, 573) to separate the 9 NEW branches from
      this chain's own round17 fix (line 98's own guard, inside
      _check_config_available, PRE-DATES this fix and is a different,
      already-existing gap, confirmed by reading its own already-covered
      call path via test_initialize_no_config). Added 9 new tests to
      quack-core/tests/test_integrations/github/test_service.py, matching
      the file's own established test-naming/construction convention
      exactly (test_X_not_initialized already tests _ensure_initialized's
      guard; the new test_X_client_none_after_initialized /
      test_X_config_none tests force _initialized=True with client/config
      set to None directly -- Master's own suggested
      attribute-set-then-call approach for an otherwise-unreachable
      state -- for 7 public methods plus 2 private helpers
      (_resolve_auth_token, _create_github_client) called directly since
      initialize()'s own public entry point never reaches them once
      _check_config_available's earlier guard fires first). AFTER: all
      159 tests in quack-core/tests/test_integrations/github/ (150
      existing + 9 new) individually confirmed passing. github/service.py
      alone: 88%->92% (10/10 guard-branch lines now covered; remaining 16
      missed lines are the SAME pre-existing gaps as before, unrelated to
      this fix, not chased). Full repo: make lint 0 (unchanged), make
      typecheck 401 in 98 files checked 442 source files (unchanged from
      immediately post-rebase -- this SOW's own charter was coverage
      repair only, no new mypy work attempted), make test-fast 1968
      passed/4 skipped/0 failed (1959+9), make test (coverage) PASS --
      'Required test coverage of 90% reached. Total coverage: 90.06%'
      (1968 passed/4 skipped/0 failed). Pushed via
      --force-with-lease (own branch, RULING-007 standing clearance --
      the rebase diverged local history from the previously-pushed
      remote tip, a plain push was correctly rejected as non-fast-forward,
      force-with-lease is the correct and safe resolution for a stream's
      own feature branch after an instructed rebase)."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 37 (n:41) — coverage-90 floor restored, 9 new guard-branch tests shipped, 89.97% to 90.06%

**Created:** 2026-08-16 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 36 (n:40, the github service.py null-guard fix, held back by Master)

## 0 — what happened, in order

Master held back the merge of SOW-40's `github/service.py` null-guard fix
(commit `13f5ce53` at merge time) because `coverage-90` round 7 had just
landed on `main` (`cabe4a76`) in between — the 90% coverage floor is now a
real, live, binding gate on trunk, and merging this stream's own fix on
top dropped total coverage to **89.97%**, just under it. The 9 new
defensive `self.client`/`self.config` None guards this stream added are
genuinely correct (SOW-40 already verified the invariant they protect is
safe by construction), but "unreachable by any test that existed before
this round" is exactly "uncovered" the moment 90% became a real gate, not
an aspiration.

Master reset local `main` back to `cabe4a76` (confirmed `origin/main`
itself was untouched) and asked this stream to add coverage for its own
10 new guard branches, rebase onto the true current tip, and confirm the
floor holds — reporting exact before/after numbers.

## 1 — rebase, and what it revealed

`git diff` against my prior branch tip showed a genuine divergence this
time (every prior rebase this session was pure content-identical — this
one was not): `coverage-90`'s round 7 merge brought in 25 files' worth of
new/changed test coverage plus its OWN fixes to `RULING-243` (`drive/
service.py`'s `.parent` crash) and `RULING-246` (`mail/operations/
email.py`'s `download_email` unwrap bug) — the exact two sites this
chain's own SOW-39/SOW-40 correctly stayed off of, now confirmed resolved
by the owning stream. `git rebase origin/main` succeeded cleanly with zero
conflicts (my `github/service.py` fix and `coverage-90`'s own changes
never touched the same file).

## 2 — the coverage repair itself

Cross-referenced `make test`'s own missed-line report against `grep 'if
self.client is None\|if self.config is None'`'s output to separate this
round's 9 NEW guard branches from one PRE-EXISTING guard (line 98, inside
`_check_config_available`, already covered by an existing test) that
happens to share the identical shape. Added 9 new tests, matching the
file's own established convention exactly: 7 for the public methods
(`get_current_user`, `get_repo`, `star_repo`, `fork_repo`,
`create_pull_request`, `list_pull_requests`, `get_pull_request`) using the
`test_X_client_none_after_initialized` naming pattern (sibling to the
existing `test_X_not_initialized`), forcing `_initialized = True` with
`client = None` directly; 2 for private helpers (`_resolve_auth_token`,
`_create_github_client`) not reachable through `initialize()`'s own public
entry point once its earlier `_check_config_available()` guard fires
first, called directly with `self.config` forced to `None`.

## 3 — numbers, before and after

| gate | before this SOW | after this SOW |
|---|---|---|
| `make test` (coverage) | **FAIL**, 89.97% | **PASS**, 90.06% |
| `github/service.py` coverage | 88%, 25 missed lines | 92%, 16 missed lines (all pre-existing, unrelated) |
| `make test-fast` | 1959 passed/4 skipped/0 failed | 1968 passed/4 skipped/0 failed |
| `make lint` | 0 errors | 0 errors (unchanged) |
| `make typecheck` | 401 errors in 98 files | 401 errors in 98 files (unchanged — no mypy work attempted this SOW) |

## 4 — discipline ledger

- `git stash`: zero uses (mechanically blocked; never attempted).
- No `quack-core` directory/package/import-path changes.
- No new production behavior added — every new test forces an
  already-analyzed, already-justified unreachable state; no guard logic
  itself was touched.
- `--force-with-lease` used to push this stream's own branch after the
  rebase diverged local history from the previously-pushed remote tip —
  own branch, `RULING-007` standing clearance, a plain push was correctly
  rejected as non-fast-forward first (confirmed the rejection was the
  expected mechanical consequence of an instructed rebase, not a
  surprise).
- `sow-lint`: still not locatable in this environment. YAML frontmatter
  validated locally with `python3 -c "import yaml; ..."` before filing
  (per the lesson from this same chain's own SOW-39 filing, which the
  `zeo` commit gate itself caught and blocked once already this
  session).
- Channel audit: all decisions and this SOW are filed in the chain, not
  chat prose. No exceptions.

## 5 — carry-forward

- **401 mypy errors remain**, unchanged (this SOW's own scope was
  coverage repair, not further mypy clustering).
- **Coverage floor is now live and binding on trunk.** Every future merge
  from this chain (and every sibling stream's) must hold 90%, not just
  clear its own gate in isolation — a fix that adds new, currently-dead
  defensive branches (even when fully justified, as this one was) now
  needs its own coverage alongside it, in the SAME commit/round, not as
  an afterthought.
- Named debt carried forward, unchanged: `repo-restructure` (RULING-111
  s1/RULING-232/RULING-234 s1), the duplicate `LLMIntegration` class in
  `quack_core.integrations.llms.service` (SOW-35), `examples/
  toolkit_usage.py`'s confirmed-needs-full-rewrite status (SOW-30),
  `test_plugins/test_protocols.py`'s uncollected-pytest-class gap
  (likely `quackverse-coverage-90`'s lane), the shared
  `BaseIntegrationService.__init__`'s `log_level: int | str` vs `int`
  mismatch (seen in both `github/auth.py` and `github/service.py`, left
  alone both times).

## 6 — resume pointer

Branch `quackverse-lint-mypy-backlog/round17-strict` @ `b5d24cdb`, pushed
to origin (force-with-lease, own branch). Worktree
`/Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round17-strict`
clean. A continuing session should re-verify `git merge-base origin/main
HEAD` fresh (every round, not just once), then continue mechanical
clustering on the current 401 mypy errors — and, from this round forward,
verify `make test`'s own coverage number alongside `make lint`/`make
typecheck`/`make test-fast` before landing ANY fix that adds new code
paths, not just at merge time when Master catches it.

— quackverse-lint-mypy-backlog, round 17 continuation, 2026-08-16
