---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 41
n: 45
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 44
status: HELD
resolved_by: null
lifecycle: HANDOVER
issue_first: true
requested_by: "RULING-249 s3, spawning round18 fresh off origin/main toward
  the deferred github/utils/api.py cluster named at SOW-42 s2/SOW-43,
  standing instructions to rebase every round and check make test's
  coverage number every round, not just at merge time"
standdown_cause: GATE-CLOSED
standdown_ground: "session pausing at a clean, gate-green commit
  (eb60ab52) with no obstruction: no ruling-request is open, no
  chartered floor is unmet, coverage confirmed above the 90% floor per
  the now-binding every-round check, two full clusters shipped this
  round with room to keep going but a natural two-cluster stopping
  point reached."
next_three_acts: ["re-verify git merge-base origin/main HEAD fresh
  (every round, not just once)", "check all four gates fresh (lint,
  typecheck, test-fast, AND test/coverage) before any work", "continue
  mechanical clustering on the current 368 error list -- the
  import-untyped cluster (14 findings across the whole google
  integration surface, googleapiclient.*/google_auth_oauthlib.* missing
  stubs, named but deliberately not chased this round, s3 below) or the
  next-highest single-file cluster by fresh recon are both plausible
  next targets"]
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round18-strict
branch: quackverse-lint-mypy-backlog/round18-strict
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: eb60ab52
done_when: |
  N/A -- this is a HELD/HANDOVER record. A continuing session's own SOW
  states its own done_when. The chain's own eventual target (0 mypy
  errors, coverage floor held) is unchanged.
restaufwand: |
  368 mypy strict errors remain (down from 391 at this round's start --
  23 cleared this round across two commits, zero regressions, coverage
  held at/above the 90.06% floor throughout). Trend: FALLING every
  round/session since round 10
  (842->619->532->507->496->445->444->414->401->391->368). Both
  landed clusters were the deferred/highest-value targets named by the
  prior round's own handover (SOW-42 s2/SOW-43 for the first; fresh
  recon for the second).
ledger:
  - claim: fresh-worktree-off-origin-main-round18
    state: SHIPPED
    commit: 1010e9ee
    gate: "git merge-base --is-ancestor 1010e9ee HEAD; git fetch origin;
      make setup (fresh venv, since a new worktree carries no .venv);
      make lint; make typecheck; make test, all run fresh before any
      work"
    check: "Created .claude/worktrees/lint-mypy-round18-strict via git
      worktree add off origin/main (branch
      quackverse-lint-mypy-backlog/round18-strict), confirmed containing
      1010e9ee. make setup completed clean (uv venv + install-all +
      install-dev). Fresh gates matched RULING-249's own live-measured
      numbers exactly before any local change: make lint 0 errors, make
      typecheck 391 errors/97 files, make test-fast (implicit via
      coverage run) 1968 passed/4 skipped/0 failed, make test (coverage)
      90.06% PASS."
  - claim: github-utils-api-cluster-shipped
    state: SHIPPED
    commit: 293e9539
    gate: "make lint + make typecheck + make test-fast + make test
      (coverage), full depth, all four checked before considering this
      landing-ready"
    check: "Cleared all 8 findings named at SOW-42 s2/SOW-43 (7
      Response | None union-attr errors across _is_rate_limited_response
      and _handle_http_error, plus 1 [return] missing-return-statement
      in make_request's retry loop). Added a single shared
      _require_response(e) guard used by both call sites (the design
      decision SOW-42 s2 flagged as needed), raising QuackApiError if
      HTTPError.response is ever None rather than asserting past the
      type checker -- confirmed via requests' own source
      (RequestException.__init__, Response.raise_for_status) that the
      one real call path in this codebase always sets response, so this
      is a defensive backstop, not an expected runtime path. Also added
      a max_retries < 1 guard ahead of make_request's retry loop (a
      genuine, if narrow, structural gap: range(1, max_retries + 1)
      executes zero iterations when max_retries <= 0, previously falling
      off the end of the function with no return and no raise) plus a
      structurally-unreachable fallback raise after the loop to close
      the same [return] finding, since mypy does not reason about
      range()'s bounds. 6 new tests added in the same commit (file
      coverage 79%->80%, the same file SOW-42/43 flagged as needing new
      coverage in the same pass, not left as debt). make lint 0, make
      typecheck 391->383 (97->96 files), make test-fast
      1968->1974 passed/4 skipped/0 failed, make test (coverage) 90.06%
      held exactly unchanged."
  - claim: google-auth-cluster-shipped
    state: SHIPPED
    commit: eb60ab52
    gate: "make lint + make typecheck + make test-fast + make test
      (coverage), full depth, run TWICE this cluster -- once
      immediately after the source fix (caught a real coverage dip,
      see below), once after the fix"
    check: "Fresh recon after the first cluster (grep make typecheck
      output, cluster by file) found google/auth.py as the single
      highest-count remaining file (16 findings). File was at 100%
      coverage before any change (checked live, not assumed) -- lower
      risk than github/utils/api.py's 79% start. Cleared 15 of 16
      findings: DataResult.data (T | None) narrowed before indexing in
      _extract_redirect_uri_from_secrets and _load_existing_credentials;
      self.credentials_file (str | None, genuinely optional per
      BaseAuthProvider's own constructor contract) guarded before
      get_file_info/read_json; _save_credentials_to_file's
      split_path/join_path DataResult.data narrowed the same way, and a
      dead hasattr(join_result, 'success') branch dropped after
      confirming join_path's signature guarantees DataResult[str] at
      both the standalone and service-layer definitions (unreachable,
      not defensive); _build_auth_result's creds.expiry read into a
      local before the ternary so mypy sees the same None-check already
      performed via getattr; get_credentials() given an explicit
      narrow-or-raise after authenticate(), since authenticate() sets
      self.auth as a side effect on every success path but nothing in
      get_credentials's own body told mypy that. The 16th finding
      (import-untyped on google_auth_oauthlib.flow) deliberately NOT
      folded in -- confirmed via grep it is 1 of 14 identical
      import-untyped findings spanning the whole google integration
      surface (googleapiclient.*/google_auth_oauthlib.* missing stubs),
      a separate config-level cluster (named s3 below). First full-gate
      run after the source fix alone caught aggregate coverage dip
      90.06%->90.04% (file-level 100%->98%, 3 new lines added to the
      denominator via the fix). Root-caused live: NOT the 3 new
      genuinely-covered guard branches (those were covered by 3 new
      tests added in the same pass) but a PRE-EXISTING test
      (test_extract_redirect_uri_exception_returns_none) whose
      data=None mock input got intercepted by this commit's own new
      data-is-None guard before ever reaching the except-block it meant
      to exercise -- the guard silently absorbed the case the test was
      built to hit. Fixed by changing that test's mock to data=42 (still
      not None, still raises TypeError on \"web\" in data) and adding a
      new dedicated test for the data-is-None guard itself. Re-ran full
      suite: file coverage restored to 100%, aggregate 90.07% (above the
      90.06% baseline, not below). make lint 0, make typecheck
      383->368 (96 files unchanged), make test-fast
      1974->1978 passed/4 skipped/0 failed, make test (coverage)
      90.07% PASS."
  - claim: branch-pushed-clean
    state: SHIPPED
    commit: eb60ab52
    gate: "git push -u origin quackverse-lint-mypy-backlog/round18-strict;
      git status --short; git merge-base --is-ancestor origin/main HEAD"
    check: "Pushed cleanly (new branch, plain push, not a force-push --
      nothing to override). Working tree clean at handover. origin/main
      re-fetched immediately before filing this SOW: still at 1010e9ee,
      confirmed an ancestor of this branch's HEAD (no new merges landed
      on main mid-round; nothing to rebase onto)."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 41 (n:45) — round18: github/utils/api.py and google/auth.py clusters shipped, 391 to 368 mypy

**Created:** 2026-08-16 — **Status:** HELD — **Lifecycle:** HANDOVER — **Supersedes:** Rev 40 (n:44, an archaeology recon that touched no code and did not advance `status:` on SOW-43)

## 0 — session arc

RULING-249 spawned this round fresh off `origin/main` (`1010e9ee`), directing the deferred
`github/utils/api.py` 8-finding cluster (SOW-42 s2/SOW-43) as first target, with the two
standing binding rules from round 17 carried forward: rebase onto `origin/main` at the start,
and check `make test`'s coverage number every round, not only at merge time.

1. **Verified fresh ground truth** before any work: `git fetch origin` confirmed `origin/main`
   unchanged at `1010e9ee`. Created a fresh worktree/branch off it (round18 needs its own, per
   spawn instructions, distinct from round17's leftover worktree). `make setup` (fresh venv —
   worktrees don't share `.venv`). All four gates re-run fresh, matched RULING-249's own
   live-measured numbers exactly: lint 0, typecheck 391/97, test-fast 1968/4/0, coverage 90.06%.
2. **Shipped the `github/utils/api.py` cluster** (s1 below) — the exact target named, design
   decision made (a single shared `_require_response` guard), its own coverage added in the
   same commit.
3. **Fresh recon** on the remaining 383 errors (grep + cluster by file, same method as prior
   rounds) surfaced `google/auth.py` as the single highest-count file (16 findings) with the
   file already at 100% coverage — lower risk than the first cluster's 79% start.
4. **Shipped the `google/auth.py` cluster** (s2 below) — 15 of 16 findings cleared (the 16th
   named as a separate cluster, s3). Caught and fixed a real coverage dip mid-round (a
   pre-existing test's mock got silently intercepted by a new guard branch) before considering
   the commit landing-ready — exactly the trap the binding coverage-check rule exists to catch.
5. **Pushed the branch**, confirmed clean, filed this handover.

## 1 — cluster 1: `github/utils/api.py` (391 → 383)

8 findings: 7 `Response | None` union-attr errors (3 in `_is_rate_limited_response`, 4 in
`_handle_http_error`) plus 1 `[return]` missing-return-statement in `make_request`'s retry loop
— exactly as characterized at SOW-42 s2/SOW-43.

**Design decision** (the piece SOW-42 flagged as needing a round with budget for it): a single
shared `_require_response(e: HTTPError) -> Response` function, used by both call sites, narrows
`HTTPError.response` from `Response | None` to `Response`, raising `QuackApiError` if the
invariant is ever violated. Confirmed live via `requests`' own source
(`RequestException.__init__`, `Response.raise_for_status`) that the one real call path in this
codebase always sets `response` before either function sees it — the guard is a defensive
backstop, not an expected runtime path, same posture as the rest of the module's error handling.

**The `[return]` finding**: a genuine, if narrow, structural gap — `range(1, max_retries + 1)`
executes zero iterations when `max_retries <= 0`, which previously fell off the end of the
function with no `return` and no `raise`. Fixed with an explicit `max_retries < 1` guard ahead
of the loop (also a real defensive improvement, not just type-checker-satisfying — no current
caller passes `max_retries <= 0`, but nothing previously stopped one from doing so silently) plus
a structurally-unreachable fallback `raise` after the loop, since mypy does not reason about
`range()`'s bounds or about whether a called function always raises.

**Coverage**: file was at 79% before this fix (SOW-42/43's own characterization, re-confirmed
live). 6 new tests added in the same commit covering `_require_response` directly and both call
sites' None-guard branches plus both `max_retries` validation branches — file coverage rose to
80%. Commit `293e9539`.

## 2 — cluster 2: `google/auth.py` (383 → 368)

Fresh recon after cluster 1 (`make typecheck` output clustered by file) found `google/auth.py`
as the single highest remaining count (16 findings), already at 100% coverage — a lower-risk
target than cluster 1's 79% start.

15 of 16 findings cleared, all the same mechanical `Optional`-narrowing idiom established across
this whole chain (SOW-42's `PathResult`/`StringResult` fix, this round's own cluster 1): guard
`DataResult.data` (`T | None`) before indexing in `_extract_redirect_uri_from_secrets` and
`_load_existing_credentials`; guard `self.credentials_file` (`str | None`, genuinely optional per
`BaseAuthProvider`'s own constructor) before passing it to `get_file_info`/`read_json`; same
`DataResult.data` narrowing in `_save_credentials_to_file`'s `split_path`/`join_path` calls, with
a dead `hasattr(join_result, "success")` branch dropped after confirming `join_path`'s own
signature guarantees `DataResult[str]` at both the standalone and service-layer definitions (the
branch handled an API shape that no longer exists, not a defensive path); `_build_auth_result`'s
`creds.expiry` read into a local variable before the ternary so mypy can see the same `None`
check already performed via `getattr`; `get_credentials()` given an explicit narrow-or-raise
after its own `authenticate()` call, since `authenticate()` sets `self.auth` as a side effect on
every success path (confirmed by reading both its branches) but nothing in `get_credentials`'s
own body told mypy that.

The 16th finding (`import-untyped` on `google_auth_oauthlib.flow`) was deliberately **not**
folded in — confirmed via grep it is 1 of 14 identical `import-untyped` findings spanning the
whole `google` integration surface (`googleapiclient.*`/`google_auth_oauthlib.*` missing library
stubs), a config-level fix (a `[[tool.mypy.overrides]]` block, or installing stub packages if
available) with a different risk shape than per-file narrowing. Named as its own cluster, s3
below, not lost.

**The coverage catch**: the first full-gate run after the source fix alone (before adding new
tests) showed the aggregate coverage number move, 90.06% → 90.04% — still above the floor but a
real movement, not imagined. Investigated live rather than dismissed: file-level coverage had
dropped 100% → 98% (3 new uncovered lines). Traced to a **pre-existing test**
(`test_extract_redirect_uri_exception_returns_none`) whose `data=None` mock input was, before
this fix, reaching a `"web" in data` line that raised `TypeError` (its intended exercise of the
`except Exception` block) — but this fix's own new `if data is None: return None` guard now
intercepts that exact input first, so the test's mock no longer reached the code it was written
to cover. Root-caused and fixed in the same pass, not left as debt: changed the pre-existing
test's mock to `data=42` (still not `None`, still raises `TypeError` on `"web" in data`) and
added a new dedicated test for the `data is None` guard itself. Full suite re-run after the fix:
file coverage restored to 100%, aggregate coverage **90.07%** — at or above the 90.06% baseline,
not below. This is the exact failure mode the now-binding "check coverage every round, not just
at merge time" rule exists to catch, and it was caught within this same round's own work, not
carried forward as debt or merged unnoticed.

3 new tests added (net; one pre-existing test's mock was also fixed). Commit `eb60ab52`.

## 3 — carry-forward, named debt

- **368 mypy errors remain.** Trend across the whole chain: FALLING every round
  (842→619→532→507→496→445→444→414→401→391→368).
- **`import-untyped` cluster, 14 findings across the whole `google` integration surface**
  (`googleapiclient.*`/`google_auth_oauthlib.*` missing library stubs or `py.typed` markers) —
  newly named this round (s2 above), a config-level fix distinct from the per-file narrowing
  this round's two clusters both were. A plausible next target, or a candidate for its own
  focused ruling if the fix (stub install vs. `mypy.overrides` ignore) needs a design call.
- Named debt carried forward, unchanged from prior rounds: `repo-restructure` (RULING-111
  s1/RULING-232/RULING-234 s1), the duplicate `LLMIntegration` class in
  `quack_core.integrations.llms.service` (SOW-35), `examples/toolkit_usage.py`'s
  confirmed-needs-full-rewrite status (SOW-30), `test_plugins/test_protocols.py`'s
  uncollected-pytest-class gap (likely `quackverse-coverage-90`'s lane), the shared
  `BaseIntegrationService.__init__`'s `log_level: int | str` vs `int` mismatch (seen in both
  `github/auth.py` and `github/service.py`, left alone both times).
- **The coverage-check-every-round rule earned its keep again this round** — caught a real
  (if small, still-above-floor) dip mid-round, root-caused, and fixed before landing, not after.

## 4 — discipline ledger

- `git stash`: zero uses (mechanically blocked; never attempted — used `git worktree add` for
  every before/after comparison, per this chain's own standing instruction).
- No `quack-core` directory/package/import-path changes.
- No blanket `# type: ignore` — none added, in either cluster.
- All four gates (lint/typecheck/test-fast/coverage) checked fresh at round start, after each
  cluster's source fix, and again after each cluster's own coverage work — not deferred to the
  end.
- `sow-lint`/self-lint: ran `zeo doctor` on this file before filing (see commit note below) —
  the chain's own repeated "not locatable" finding (SOW-44 s3c) did not recur this round; the
  tool was reachable.
- Channel audit: all decisions, the deferred-cluster naming, and this handover are filed in the
  SOW chain, not chat prose. No exceptions.

## 5 — resume pointer

Branch `quackverse-lint-mypy-backlog/round18-strict` @ `eb60ab52`, pushed to origin (plain push,
new branch, not a force-push). Worktree
`/Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round18-strict` clean.
`origin/main` re-confirmed unchanged at `1010e9ee` immediately before filing — nothing to rebase
onto yet; Master's merge of this branch is what will move it next. A continuing session should
re-verify `git merge-base origin/main HEAD` fresh (main may have moved by the time this is read),
run all four gates fresh, then pick up either the `import-untyped` cluster (s2/s3 above) or a
fresh mechanical-clustering pass on whatever the current true error count's own recon surfaces as
highest-value.

**Recommendation to Master**: ready for merge-ritual review. Two clean commits
(`293e9539`, `eb60ab52`), zero regressions, typecheck strictly decreased both times
(391→383→368), coverage held at or above the 90.06% floor throughout (confirmed at every
checkpoint, including a mid-round dip that was caught and repaired before this SOW was filed).

— quackverse-lint-mypy-backlog, round 18, 2026-08-16
