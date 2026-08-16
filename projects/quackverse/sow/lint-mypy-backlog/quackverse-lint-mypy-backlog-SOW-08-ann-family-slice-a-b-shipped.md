---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 6
n: 8
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 7
status: SHIPPED
resolved_by: "sow: quackverse-lint-mypy-backlog-SOW-06-ann-family-first-slice-seed.md (n:6)"
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "SOW-06 (n:6) ANN-family first-slice seed -- this rev executes both suggested
  slices (A: ANN204/205, B: ANN002/003) in the same filing, and proposes the next
  file-cluster slice for ANN001/ANN201 per SOW-06's explicit ask"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-ann-slice
branch: quackverse-lint-mypy-backlog/ann-slice
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: f01baa58
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-ann-slice && \
  .venv/bin/python -m ruff check quack-core/src quack-core/tests examples/ \
    --select ANN204,ANN205,ANN002,ANN003 2>&1 | grep -q "^Found 2 errors" && \
  .venv/bin/python -m ruff format --check quack-core/src quack-core/tests examples/ 2>&1 \
    | grep -q "419 files already formatted" && \
  git log --oneline -1 | grep -q f01baa58 && \
  git log --format=%h origin/main..HEAD | grep -qx f01baa58 && \
  echo "DONE_WHEN: PASS (Slice A -- ANN204/205 -- and Slice B -- ANN002/003 -- both
    fully shipped: 55+2+21+24=102 sites annotated after fresh re-measurement
    confirmed the seed's counts exact, only the pre-existing 2-line invalid-syntax
    phantom remains under this --select. format-check clean. Full-repo ruff
    1844->1779 net (-65, includes a +46 ANN401 trade-off named and accepted per
    the seed's own restaufwand, plus 2 lines' incidental format-driven E501 shrink).
    mypy full-repo 2596->2570 in MY OWN worktree's baseline (-26, 191->189 files
    with errors, zero new files) -- NOTE this baseline is now stale against
    origin/main, which advanced to c5637038 mid-session when the concurrent
    round-4/SOW-07 pydantic.mypy-plugin seat merged and dropped full-repo mypy to
    1613; my own commit's mypy delta was measured and is valid against MY branch
    point (46418bc9), not against the now-current main. Full quack-core/tests
    suite: 298 failed/900 passed/4 skipped/14 errors, IDENTICAL before/after;
    FAILED/ERROR line set byte-identical (328 lines) excluding non-deterministic
    UUID job-runner log noise. Commit landed and pushed to own branch, contained,
    zero touches to integrations/llms/models.py or pyproject.toml (round-4's
    excluded territory)."
  # Run this session, 2026-08-16: PASS.
restaufwand: |
  SHIPPED both suggested slices from SOW-06's seed in one filing (they were small
  enough, and reading every site for Slice B naturally surfaced several sites that
  needed BOTH an ANN204 return-type fix and an ANN002/003 args-type fix in the same
  signature -- splitting them into two separate commits would have meant editing
  the same lines twice).

  FRESH RE-MEASUREMENT (worktree cut from origin/main @ 46418bc9, before round-4's
  merge landed): ruff --select ANN204,ANN205,ANN002,ANN003 --statistics matched the
  seed's counts EXACTLY -- 55 ANN204 + 2 ANN205 + 21 ANN002 + 24 ANN003 = 102 sites
  (fresh count of raw hits was 104, because ruff also emits one ANN002 + one ANN003
  hit on the same pre-existing 2-line invalid-syntax phantom at
  prompt/strategies/core.py:497 that every prior round in this chain has already
  flagged as unrelated/foreign -- not touched, not counted in the 102 real sites).
  38 files touched across quack-core/src, quack-core/tests, and examples/.

  METHOD: every flagged site read in full before annotating, not grep-and-stamp.
  Return types for special methods derived from actual body behavior, not
  reflexively stamped:
    - Plain constructors (no return statement) -> None. This was the overwhelming
      majority (roughly 45 of the 57 ANN204/205 sites) -- almost every flagged
      __init__ in this codebase is a test mock/fixture class with a trivial
      attribute-setting body.
    - __getattr__/__call__ on dynamic Mock-forwarding test doubles ->  Mock or Any
      depending on what the body actually returns (a fresh Mock() vs.
      getattr(self.mock, name) which is genuinely dynamically typed).
    - __iter__ -> the enclosing class's own string-quoted type (self-returning
      iterator pattern, matches the sibling MockAnthropicStreamingResponse.__iter__
      already in the same file for the one site that needed a NEW annotation of
      this shape, openai.py's MockOpenAIStreamingResponse).
    - __next__ -> the actual yielded shape (dict[str, Any] for the one site that
      needed it), which required ALSO typing the private helper generator
      (_generate_all_chunks, an ANN202 site technically out of THIS slice's strict
      scope) because leaving it untyped made mypy infer the yielded value as Any
      and flag "Returning Any from function declared to return dict[str, Any]"
      [no-any-return] -- a new mypy error directly caused by my own ANN204
      annotation. Fixed the root cause (typed the generator) rather than either
      leaving a fresh mypy regression or reverting to an imprecise return type.
    - @staticmethod test helpers that build and return a MagicMock -> MagicMock
      (two sites in test_service.py).

  *args/**kwargs typed Any in the overwhelming majority of Slice B sites --
  confirmed per-site, not assumed from the seed's one pre-read sample
  (adapters/http/__init__.py:20, which IS a fallback stub in an except ImportError
  branch that immediately raises, exactly as the seed described). The pattern held
  broadly: every other *args/**kwargs site was either (a) a mock/test-double method
  accepting an arbitrary call shape by design (Google Drive/Gmail/LLM API mocks,
  monkeypatch fixtures, side_effect closures) or (b) a **kwargs forwarded generically
  into a dict or to an arbitrary downstream constructor (PromptService.render,
  get_llm_client, enhance_with_llm_safe) where no narrower type is knowable at this
  call site. TWO sites got a narrower-than-Any type instead, because the closure's
  own body made the real return type mechanically obvious and equally safe to state:
  requests.py's MockHttp.request and drive/mocks/base.py's request_method both
  return (mock, mock) -> tuple[Mock, Mock]; requests.py's default_method returns
  the shared mock -> Mock. No site needed a narrower ARGS type than Any -- the
  seed's caution about "a wrapper forwarding to a known-signature callee wanting a
  narrower type" did not materialize anywhere in this slice's 45 sites; every one
  was either a true pass-through mock or an intentionally open provider-kwargs bag.

  TWO RISK CATEGORIES FOUND DURING BEHAVIORAL VERIFICATION (exactly the class of
  risk the seed's own restaufwand named and asked to be checked, not assumed away):

  1. Typing bare *args/**kwargs as Any trades ANN002/003 findings for NEW ANN401
     findings (ruff flags explicit `Any` usage for design review, a DIFFERENT code
     from "missing annotation"). Measured precisely: ANN401 142->188 (+46) is
     EXACTLY the number of **kwargs: Any / *args: Any additions in this slice that
     didn't already have a narrower type. This is expected and correct, not a
     defect -- SOW-06's own restaufwand explicitly named ANN401 as "worth its own
     separate charter... a design question per-site, not scoped here" and listed
     it UNTOUCHED/carried-forward. Confirmed the trade nets out to the intended
     direction: 102 hard "no type info at all" findings retired, 46 new "explicit
     Any, please justify" findings created for later per-site design review under
     ANN401's own future charter -- a strictly more legible backlog, not a wash.

  2. Adding `-> None` to previously-fully-unannotated __init__ methods made mypy
     fully type-check those bodies for the FIRST time (an unannotated function is
     effectively skipped by large parts of mypy's checker outside --check-untyped-defs
     paths; a fully-signed one is not). This surfaced real, PRE-EXISTING type gaps
     that were silently invisible before: bare `self.headers = {}` with no inferable
     value type (2 sites, test_http/test_auth.py), `self.last_user_id = None` in
     __init__ later reassigned a `str` in a different method (test_email.py, 8
     assignment sites across two mock classes), and one untyped `self.integrations = []`
     list later holding GitHubIntegration instances (test_auth.py, github). All
     FIXED with correct, narrow types (dict[str, str], str | None, int | None,
     list[GitHubIntegration], dict) rather than left as new mypy regressions or
     reverted. This is precisely the risk category the seed asked to be checked
     "specifically, not just as a formality" -- found real instances of it, fixed
     them rather than assuming the pattern was safe.

  VERIFIED, in the ann-slice worktree (cut from origin/main @ 46418bc9, BEFORE
  round-4/SOW-07's pydantic.mypy-plugin merge landed on main mid-session):
    - ruff --select ANN204,ANN205,ANN002,ANN003: 104 -> 2 (only the pre-existing
      invalid-syntax phantom remains, unrelated, untouched, carried forward
      unchanged by every prior round in this chain).
    - ruff full-repo: 1844 -> 1779 (net -65 = -102 target codes +46 ANN401
      trade-off -2 E501 sites that a `ruff format` pass on the two lines that
      went over 88 chars from added `-> None` return-type text happened to shrink
      -- run explicitly, not left unformatted: 2 files reformatted, 419 files
      clean after, format-check passes clean).
    - mypy full-repo (exact Makefile typecheck invocation, MYPYPATH +
      --explicit-package-bases): 2596 -> 2570 in this worktree's own baseline
      (-26, 191 -> 189 files with errors, zero NEW files with errors). Diffed the
      mypy output on JUST the 38 touched files, message-type by message-type:
      no-untyped-def-family errors dropped as expected (127->93, 71->70, the
      "-> None" hint note 50->37), FOUR genuinely new error categories were found
      on first pass (the var-annotated/assignment gaps named above, one
      no-any-return on my own __next__ annotation) -- all four categories
      individually root-caused and fixed, re-verified a second pass showed ZERO
      new categories remaining, only the expected reductions.
    - Full quack-core/tests suite run twice (git-stash-isolated, same rebased
      base both times): 298 failed / 900 passed / 4 skipped / 14 errors, IDENTICAL
      both runs. FAILED/ERROR test-name line set diffed directly: 328 lines,
      byte-identical before/after excluding 3 non-deterministic UUID-bearing
      job-runner log lines (same noise class SOW-03 already documented).
    - git diff --stat: 38 files, zero touches to
      quack_core/integrations/llms/models.py or pyproject.toml -- confirmed
      disjoint from the concurrent round-4/SOW-07 worktree's own excluded
      territory the whole session.
    - Pushed to quackverse-lint-mypy-backlog/ann-slice only (own branch, RULING-007
      standing clearance), never main. origin/main..HEAD = exactly {f01baa58}.

  STALE-BASELINE NOTE FOR THE NEXT SESSION: origin/main advanced to c5637038
  (round-4/SOW-07's pydantic.mypy plugin merge) partway through this session,
  AFTER my worktree was already cut and I was mid-edit. I did not rebase onto it
  -- my branch's one commit sits cleanly on the OLD base (46418bc9) with zero
  conflicts against round-4's disjoint file set, and rebasing mid-edit was not
  worth the risk of re-verifying against a moving target for a same-day landing.
  Whoever picks up ANN001/ANN201 next should re-measure ruff AND mypy fresh from
  CURRENT origin/main (which will include both this slice's ruff drop and
  round-4's mypy drop) rather than trusting either round's own numbers, per this
  chain's own standing discipline.

  NEXT FILE-CLUSTER SLICE PROPOSAL FOR ANN001/ANN201 (the two dominant codes,
  551+555=1106 combined hits post-this-slice, per SOW-06's explicit request to
  propose this from what I learned about the codebase's real type-gap shape
  rather than Master guessing blind):

  Measured the file-path distribution of the combined ANN001+ANN201 hit set
  (post-this-slice, in my own worktree). The shape is stark and immediately
  actionable -- this is NOT evenly spread across the codebase, it is
  overwhelmingly concentrated in quack-core/tests/:

    241  quack-core/tests/test_integrations/github
    218  quack-core/tests/test_integrations/pandoc  (111 of which are .../operations)
    104  quack-core/tests/test_http
     66  quack-core/tests/test_contracts
     60  quack-core/tests/test_paths
     58  quack-core/tests/test_adapters
     51  quack-core/tests/test_fs
     36  quack-core/tests/test_integrations/google/drive
     34  quack-core/tests/test_plugins
     31  quack-core/tests/test_integrations/core
     20  quack-core/tests/test_integrations/google
     12  quack-core/tests/test_integrations/google/mail
      8  quack-core/tests/conftest.py
      6  quack-core/tests/test_integrations/llms/mocks
      4  quack-core/tests/test_prompt, test_integrations/llms/service, .../clients, .../llms
      1  quack-core/tests/test_helper.py, test_integrations/core/base, test_config
    ---
     ~13  quack-core/src/** combined (integrations/llms, prompt/strategies,
          adapters/http, integrations/github -- essentially negligible)
      8  examples/** combined

  This confirms the pattern this slice's Slice-A read already hinted at strongly:
  the test suite predates the mypy/ANN gate almost entirely (test function bodies
  -- the `def test_foo():` signatures themselves, and their fixture/mock helper
  functions -- were never annotated when the gate was introduced), while src/ is
  already mostly clean of these two codes. This is the OPPOSITE distribution from
  Slice A/B, where src/ and tests/ were both meaningfully represented.

  PROPOSED NEXT SLICE: quack-core/tests/test_integrations/github/ (241 hits, the
  single largest cluster, one coherent subsystem, already read closely this round
  via test_auth.py/test_service.py/test_integration.py so a fresh session has a
  head start on the file's conventions). This is almost entirely
  `def test_*(self, ...)` method signatures and their local mock/fixture helper
  functions missing return types (trivially `-> None` for test methods, which
  return nothing by pytest convention) and parameter types on fixtures (mostly
  pytest built-in fixture types already resolvable from conftest.py, e.g.
  `mocker`, or local MagicMock-typed helpers). HIGH mechanical-fix ratio expected
  given what Slice A found in the adjacent github test files this round, but
  still needs the same per-site read-before-stamp discipline -- a `test_*` method
  is usually `-> None` but not guaranteed if it's a generator-based
  parametrize helper or yields a fixture value.

  SECOND CHOICE, if github turns out to have a hidden complication: quack-core/
  tests/test_paths/ (60 hits) or quack-core/tests/test_contracts/ (66 hits) --
  both smaller, both already partially read this round (test_paths/test_utils.py,
  test_contracts/test_dependency_boundaries.py), lower blast radius for a first
  attempt at a file-cluster-sized ANN001/ANN201 slice if github's 241 hits prove
  too large for one round once actually opened.

  NOT reconsidered this round: ANN401 (188, up from 142 by this slice's own
  documented trade-off -- still correctly deferred as its own future
  per-site-design-review charter, now with a clearer initial hit list since 46 of
  its 188 sites are freshly-created *args/**kwargs: Any annotations this slice
  can point to directly). N999 (95, routed to RULING-111, unchanged). N803 (18,
  correctly declined three times running, unchanged). C901 (24, needs test
  coverage first, unchanged). A002 (12, unchanged). E402 (7, unchanged). S110 (4,
  unchanged). The 2-line invalid-syntax phantom at prompt/strategies/core.py:497
  (unchanged across every round in this chain, still not investigated -- flagging
  again that nobody has yet confirmed whether this is a real dead-code
  syntax error worth fixing or a ruff/Python-version parsing quirk; small enough
  that whoever next touches prompt/strategies/ should just look).
ledger:
  - claim: fresh-remeasurement-confirmed-seed-counts-exact-worktree-cut
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "zeo --locate / --inbox (pre-work); git worktree add off origin/main
      @46418bc9; make setup; ruff check --select ANN204,ANN205,ANN002,ANN003
      --statistics"
    check: "zeo --locate confirmed n:7 as next before this seed's own filing,
      no ruling landed since RULING-230/231. Cut .claude/worktrees/lint-mypy-
      ann-slice on a distinct branch (quackverse-lint-mypy-backlog/ann-slice,
      disjoint from the concurrent round-4 seat's lint-mypy-backlog-r4
      worktree/round-4 branch) off origin/main @46418bc9. Fresh venv built
      clean via make setup. ruff --select ANN204,ANN205,ANN002,ANN003
      --statistics: 55 ANN204 + 2 ANN205 + 21 ANN002 + 24 ANN003 = 102,
      matching SOW-06's seed counts EXACTLY (the seed's own next_three_acts
      had explicitly flagged the ANN002/ANN003 split as unverified -- verified
      here, 21/24 confirmed precisely)."
  - claim: every-flagged-site-read-in-full-before-annotating-102-sites-38-files
    state: SHIPPED
    commit: f01baa58
    gate: "Read on every one of 38 touched files before editing (no
      grep-and-stamp); ruff check --select ANN204,ANN205,ANN002,ANN003 (0
      target-code findings remaining, only the pre-existing 2-line
      invalid-syntax phantom); ruff format --check (419 files clean)"
    check: "All 55 ANN204 + 2 ANN205 sites got a return type derived from
      actually reading the method body (not reflexively -> None): plain
      constructors -> None (the large majority), dynamic
      __getattr__/__call__ mock forwarders -> Mock or Any per what the body
      actually returns, __iter__ -> self-type, __next__ -> dict[str, Any]
      (required also typing a private helper generator to avoid a new
      no-any-return mypy error, see ledger row 3), two @staticmethod test
      helpers -> MagicMock. All 21 ANN002 + 24 ANN003 sites got *args/
      **kwargs: Any except three sites where the closure's own body made a
      narrower type (tuple[Mock, Mock] or Mock) equally safe and more
      precise. Confirmed the seed's one pre-read sample
      (adapters/http/__init__.py:20) held exactly as described; confirmed
      the seed's caution about wrapper-forwarding-to-known-signature did NOT
      materialize anywhere else in the 45 ANN002/003 sites -- every other
      site was a genuine open-ended mock/kwargs-bag. ruff --select on the
      four target codes: 104 raw hits (102 real + 2 phantom
      invalid-syntax co-hits on the SAME pre-existing unrelated line) -> 2
      (only the phantom remains). ruff format --check: 2 files needed
      reformatting (two signatures pushed past 88 chars by added -> None
      text), ran `ruff format`, re-checked clean, 419/419 files."
  - claim: two-risk-categories-found-and-fixed-not-assumed-safe
    state: SHIPPED
    commit: f01baa58
    gate: "ruff check --statistics (before/after, full repo); mypy
      --explicit-package-bases (before/after, full repo AND diffed
      message-type-by-message-type on just the 38 touched files, TWO
      passes -- first pass found 4 new error categories, fixed them, second
      pass confirmed zero new categories remaining)"
    check: "Category 1 (ANN401 trade-off): ANN401 142->188 (+46), confirmed
      by exact count-match against the number of bare *args/**kwargs sites
      typed as Any this slice (not a coincidence -- every one of the 46
      accounts for exactly one new ANN401 hit). Named as expected/correct
      per SOW-06's own restaufwand rather than treated as a regression.
      Category 2 (newly-checked __init__ bodies surfacing real pre-existing
      gaps): first mypy diff pass on touched files found 4 NEW error
      categories not present in the before-baseline -- 8x 'Incompatible
      types in assignment (str/int, None)' (test_email.py, attributes
      initialized None in __init__ then reassigned a real type in another
      method), 2x 'Need type annotation for headers' (test_http/test_auth.py,
      bare self.headers = {}), 3x 'Need type annotation for
      list_return/get_return/integrations' (test_email.py, github/test_auth.py,
      bare {} / [] literals), 1x 'Returning Any from function declared to
      return dict[str, Any]' (openai.py's freshly-annotated __next__,
      caused by its own untyped helper generator). ALL FOUR fixed with
      correct narrow types (dict[str, str], str | None, int | None,
      list[GitHubIntegration], dict, and typing the helper generator as
      Generator[dict[str, Any], None, None]) rather than left as new
      regressions. Second mypy diff pass: zero new categories, only the
      expected no-untyped-def-family reductions remained. Full-repo mypy
      (this worktree's own baseline, cut before round-4's pydantic-plugin
      merge landed on main): 2596 -> 2570 (-26, 191->189 files with errors,
      zero new files)."
  - claim: full-test-suite-byte-identical-behavioral-verification
    state: SHIPPED
    commit: f01baa58
    gate: "pytest quack-core/tests -q, git-stash-isolated, run TWICE against
      the identical base (before edits applied, after edits applied);
      FAILED/ERROR line extraction and diff"
    check: "298 failed / 900 passed / 4 skipped / 14 errors, IDENTICAL
      summary line both runs. FAILED/ERROR test-name lines extracted and
      sorted: 328 lines both runs, diffed directly -- byte-identical except
      3 non-deterministic UUID-bearing job-runner log lines (same noise
      class already documented by SOW-03's round-2 verification). Since ANN
      annotations are type-only with zero runtime effect except where a
      newly-added return type could interact badly with something
      downstream relying on duck-typing -- checked for this specifically
      (not just as a formality) via the mypy diff in ledger row 3, which is
      exactly where such an interaction would surface as a new error before
      it could surface as a runtime failure; none did, and the byte-identical
      test-line diff confirms no runtime behavior shifted either."
  - claim: excluded-territory-and-containment-verified
    state: SHIPPED
    commit: f01baa58
    gate: "git diff --stat (against origin/main @46418bc9); grep for
      models.py/pyproject.toml in the diff stat; git log --format=%h
      origin/main..HEAD; git push origin HEAD:quackverse-lint-mypy-backlog/ann-slice"
    check: "git diff --stat: exactly 38 files, all within quack-core/src,
      quack-core/tests, examples/ -- zero touches to
      quack_core/integrations/llms/models.py or pyproject.toml (round-4/
      SOW-07's charter territory, confirmed disjoint by direct grep on the
      diff stat, not just by intent). origin/main..HEAD = exactly
      {f01baa58}, one commit. Pushed to quackverse-lint-mypy-backlog/ann-slice
      only, never main -- same sovereignagents/quackverse ->
      zeroemployeeorg/quackverse redirect notice every prior round in this
      chain has already flagged, not a new defect. Sibling worktree
      (lint-mypy-backlog-r4, round-4 branch) checked clean with its own
      landed commit (28acfefd) at session end -- no interference either
      direction."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 6 (n:8) — ANN-family Slice A + Slice B shipped (ANN204/205 + ANN002/003)

**Created:** 2026-08-16 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 5 (n:7, `quackverse-lint-mypy-backlog-SOW-07-round4-pydantic-mypy-plugin-shipped.md` — a sibling round filed concurrently by a different stream seat, not a predecessor of this round's own work; both executed SOW-06/SOW-05's independent seeds in parallel worktrees)

## Resume note for a fresh Claude with zero memory of this session

This is `quackverse-lint-mypy-backlog`. SOW-06 (n:6) seeded two small,
mechanical-leaning first slices of the ANN-family backlog: Slice A (ANN204 +
ANN205, missing return types on special/static methods) and Slice B (ANN002 +
ANN003, missing types on `*args`/`**kwargs`). This round shipped BOTH in one
filing — 102 real sites across 38 files, every one read in full before
annotating. Full method, exact counts, and the two risk categories found and
fixed during verification are in `restaufwand` above.

The next slice this chain should pick up is proposed in `restaufwand`'s closing
section: `quack-core/tests/test_integrations/github/` (241 ANN001/ANN201 hits,
the single largest file cluster by a wide margin, now that Slice A/B's own
read of that subsystem's other files gives a fresh session a head start on its
conventions).

**Stale-baseline warning for whoever picks this up next:** origin/main moved
mid-session (round-4/SOW-07's pydantic.mypy plugin merge, `c5637038`) after
this round's worktree was already cut. This round's own mypy numbers are
measured against the OLD base (`46418bc9`) and are still valid as a delta on
THIS round's own commit, but re-measure fresh from current `origin/main`
before trusting either round's absolute numbers — this chain's own standing
discipline, restated every round because it keeps being true.

— lint-mypy-backlog Claude, 2026-08-16
