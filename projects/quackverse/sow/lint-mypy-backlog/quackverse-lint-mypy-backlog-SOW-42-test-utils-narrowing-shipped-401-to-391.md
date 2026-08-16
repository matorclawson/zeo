---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 38
n: 42
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 41
status: HELD
resolved_by: null
lifecycle: HANDOVER
issue_first: true
requested_by: "self, continuing round17 after Master confirmed the
  coverage-90 floor held under its first real merge pressure, directed
  continued mechanical clustering on 391 with the coverage check now
  binding every round alongside lint/typecheck/test-fast"
standdown_cause: GATE-CLOSED
standdown_ground: "session pausing at a clean, gate-green commit
  (859903ea) with no obstruction: no ruling-request is open, no
  chartered floor is unmet, coverage confirmed unchanged and still above
  the 90% floor per the now-binding every-round check."
next_three_acts: ["re-verify git merge-base origin/main HEAD fresh
  (every round, not just once)", "check all four gates fresh (lint,
  typecheck, test-fast, AND test/coverage -- the coverage check is now
  binding every round per Master's own instruction, not just at merge
  time)", "continue mechanical clustering on the current 391 error list
  -- github/utils/api.py's Response | None cluster (named but
  deliberately not chased this round, s2 below) is a plausible next
  target if a fresh session is willing to add the retry-loop/coverage
  work it needs"]
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round17-strict
branch: quackverse-lint-mypy-backlog/round17-strict
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 859903ea
done_when: |
  N/A -- this is a HELD/HANDOVER record. A continuing session's own SOW
  states its own done_when. The chain's own eventual target (0 mypy
  errors, coverage floor held) is unchanged.
restaufwand: |
  391 mypy strict errors remain (down from 401 at this SOW's start -- 10
  cleared this session, one commit, zero regressions, coverage unchanged
  at 90.06%). Trend: FALLING every round/session since round 10
  (842->619->532->507->496->445->444->414->401->391). Coverage floor
  held through this round's own work (no new source lines added, only
  test assertions -- the lowest-risk category of change under the new
  binding coverage-check rule).
ledger:
  - claim: rebase-onto-master-merge-before-continuing
    state: SHIPPED
    commit: fddba12e
    gate: "git merge-base origin/main HEAD, work_repo, before any further
      work this session"
    check: "Confirmed origin/main had moved to fddba12e (Master's own
      merge of the prior coverage-90-floor-restoration commit). git diff
      b5d24cdb origin/main --stat returned EMPTY (content-identical, just
      the merge commit on top). git rebase origin/main: 'Successfully
      rebased', zero conflicts. Post-rebase: HEAD == merge-base ==
      origin/main == fddba12e, all three identical. Ran ALL FOUR gates
      fresh before any work this round (lint, typecheck, test-fast, AND
      test/coverage), per Master's now-binding instruction to check
      coverage every round, not just at merge time: lint 0, typecheck 401
      in 98 files, test-fast implicitly confirmed via the coverage run's
      own 1968/4/0 count, test (coverage) 90.06% PASS -- all four
      matched Master's own fresh-verified numbers exactly before any
      local change was made."
  - claim: test-utils-narrowing-shipped
    state: SHIPPED
    commit: 859903ea
    gate: "make lint + make typecheck + make test-fast + make test
      (coverage), full depth, all four checked this round per the new
      binding rule"
    check: "make lint 0, make typecheck 401->391 (10 findings cleared),
      make test-fast 1968 passed/4 skipped/0 failed UNCHANGED (no new
      tests added, only assertions inserted into existing ones), make
      test (coverage) 90.06% PASS UNCHANGED (no source lines touched --
      test_paths/test_utils.py is itself a test file, so this fix adds
      zero new lines to the coverage denominator's source-code side).
      PathResult/StringResult's .data/.value fields are Optional on
      these generic result models; 10 assertions in test_split_path and
      test_infer_module_from_path subscripted/tested-in/substring-checked
      them without narrowing first -- added `assert X is not None`
      immediately before each flagged line, the same established pattern
      used throughout this session (test_service_mixins_cluster.py,
      test_init_module.py, test_auth_provider.py, test_operations_list_files.py
      all used the identical shape). All 8 tests in the file individually
      confirmed passing post-fix, byte-identical behavior."
  - claim: github-utils-api-cluster-scoped-and-deferred
    state: FINDING
    commit: 859903ea
    gate: "live investigation (grep + read + a live requests-library
      source-code check), not make verify -- recon, not a code landing"
    check: "github/utils/api.py has 8 mypy findings: 7 Response | None
      union-attr errors (3 in _is_rate_limited_response, 4 in
      _handle_http_error) plus 1 [return] 'missing return statement' in
      make_request's own retry loop. Confirmed live via
      inspect.getsource(requests.exceptions.RequestException.__init__)
      that e.response genuinely defaults to None at the requests-library
      level (not a quack_core-internal invariant this stream can fully
      verify the way github/service.py's self.client/self.config guards
      were) -- though the ONE real call path in this codebase
      (response.raise_for_status(), confirmed via
      inspect.getsource(requests.Response.raise_for_status)) always sets
      response=self on the raised HTTPError, so the invariant likely
      holds in practice, just on a harder-to-fully-verify external
      dependency. Checked existing coverage of this file first (79%,
      lines 101-102/113-121 already uncovered, near the target lines) --
      adding new guard branches here without new tests would risk the
      exact same coverage trap RULING SOW-41 s0/s5 just paid for.
      Deliberately deferred rather than chased opportunistically this
      round: the fix would need careful design (a shared guard shape
      across 2 functions, not 1), a genuine behavioral read of the
      make_request retry loop's fall-through case, AND its own new test
      coverage in the same commit per the now-binding rule -- a heavier
      lift than this round's remaining budget, picked
      test_paths/test_utils.py instead as a lower-risk, self-contained
      cluster. Named here for a future round's own deliberate pass, not
      lost."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 38 (n:42) — test_utils.py narrowing shipped, 401 to 391 mypy, coverage floor held unchanged

**Created:** 2026-08-16 — **Status:** HELD — **Lifecycle:** HANDOVER — **Supersedes:** Rev 37 (n:41, the coverage-90 floor restoration)

## 0 — session arc

Master merged SOW-41's coverage-floor restoration to `main` at `fddba12e`
(both gates re-verified live, byte-identical: lint 0, coverage 90.06%
PASS, typecheck 401/98), confirmed the coverage floor held under its first
real merge-time pressure test, and made the coverage-check-every-round
lesson explicitly binding going forward — not just at merge time, the same
way lint/typecheck/test-fast are already checked every round.

Continuing from that merge, this session:

1. **Rebase-verified** onto the fresh `origin/main` tip (`fddba12e`) —
   content-identical to the prior branch tip, clean rebase, zero
   conflicts. Ran **all four gates fresh** before any local change, per
   the new binding rule — confirmed lint/typecheck/test-fast/coverage all
   matched Master's own numbers exactly at session start, not assumed.
2. **Investigated `github/utils/api.py`'s `Response | None` cluster**
   (8 findings) as a candidate — found it carries meaningfully higher
   design and coverage risk than an opportunistic pick should accept
   under the new binding rule, and deliberately deferred it (s2 below)
   rather than chase it hastily.
3. **Shipped a lower-risk cluster instead**: `test_paths/test_utils.py`'s
   `Optional`-field narrowing (10 findings, zero regressions, coverage
   unaffected).

## 1 — the shipped cluster

`test_paths/test_utils.py`'s `test_split_path` and
`test_infer_module_from_path` subscript/`in`-test/substring-check
`PathResult.data` and `StringResult.value` (both `Optional` on their
generic result models) without narrowing first — the exact same mechanical
pattern fixed repeatedly throughout this session in other test files.
Added `assert X is not None` at each of the 10 flagged lines. Pure
test-file change: adds zero new lines to the coverage denominator's
source-code side, so the fix is coverage-neutral by construction — the
lowest-risk category of change under the new binding rule.

## 2 — the deferred cluster, and why

`github/utils/api.py` has 8 findings: 7 `Response | None` union-attr
errors across two functions (`_is_rate_limited_response`,
`_handle_http_error`) plus one genuine "missing return statement" in
`make_request`'s own retry loop. Investigated live: confirmed via the
`requests` library's own source
(`RequestException.__init__`/`Response.raise_for_status`) that
`e.response` genuinely defaults to `None` at the library level, though the
one real call path in this codebase always sets it via
`raise_for_status()`. Unlike `github/service.py`'s guards (a fully
internal, fully-verifiable `quack_core` invariant), this one rests partly
on an external library's behavior — a harder invariant to certify with
the same confidence.

Checked the file's existing coverage first (79%, with gaps already near
the target lines) — adding new guard branches here without simultaneously
adding their own tests would risk repeating exactly the coverage trap
SOW-41 just paid for. The fix also needs a design decision this round
didn't have budget for: whether one shared guard covers both functions,
and how to correctly reason about the retry loop's fall-through case
(a real, if narrow, control-flow gap, not just a typing annotation).
Deliberately deferred rather than force it through hastily — named here,
not lost, for a future round with the budget to do both the fix and its
coverage properly in one pass.

## 3 — discipline ledger

- `git stash`: zero uses (mechanically blocked; never attempted).
- No `quack-core` directory/package/import-path changes.
- No blanket `# type: ignore` — none added.
- Coverage check run at BOTH session start (baseline) and after the
  shipped fix (confirmation), per the new binding rule — not just at the
  end, and not skipped because the change "looked coverage-neutral";
  verified rather than assumed.
- `sow-lint`: still not locatable in this environment.
- Channel audit: all decisions, the deferred-cluster finding, and this
  handover are filed in the SOW chain, not chat prose. No exceptions.

## 4 — carry-forward

- **391 mypy errors remain.** Trend: FALLING every round/session since
  round 10 (842→619→532→507→496→445→444→414→401→391).
- **`github/utils/api.py`'s 8-finding cluster**, deferred (s2 above) —
  a plausible next target for a session with the budget to design the
  guard shape correctly and add its own coverage in the same pass.
- Named debt carried forward, unchanged: `repo-restructure` (RULING-111
  s1/RULING-232/RULING-234 s1), the duplicate `LLMIntegration` class in
  `quack_core.integrations.llms.service` (SOW-35), `examples/
  toolkit_usage.py`'s confirmed-needs-full-rewrite status (SOW-30),
  `test_plugins/test_protocols.py`'s uncollected-pytest-class gap
  (likely `quackverse-coverage-90`'s lane), the shared
  `BaseIntegrationService.__init__`'s `log_level: int | str` vs `int`
  mismatch (seen in both `github/auth.py` and `github/service.py`, left
  alone both times).
- **The coverage-check-every-round rule is now standing practice for
  this chain**, not just a one-time correction — this SOW's own ledger
  demonstrates checking it both before and after the round's work.

## 5 — resume pointer

Branch `quackverse-lint-mypy-backlog/round17-strict` @ `859903ea`, pushed
to origin (plain fast-forward, no rebase divergence this time). Worktree
`/Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round17-strict`
clean. A continuing session should re-verify `git merge-base origin/main
HEAD` fresh (every round, not just once), run all four gates fresh
(lint/typecheck/test-fast/coverage) before any work, then continue
mechanical clustering on the current 391 — `github/utils/api.py`'s
deferred cluster (s2) is a reasonable next target if the session has
budget for both the fix and its own coverage.

— quackverse-lint-mypy-backlog, round 17 continuation, 2026-08-16
