---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 7
n: 9
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 8
status: HELD
lifecycle: HANDOVER
issue_first: true
requested_by: "Master (quackverse), seeding round 5 for a fresh session -- executes the
  file-cluster slice quackverse-lint-mypy-backlog-SOW-08 (n:8) itself proposed"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 126a2a66
standdown_cause: RELIEVED
standdown_ground: "SOW-08 (Slice A/B, ANN204/205 + ANN002/003) shipped clean, merged --no-ff
  to main by Master, independently re-verified (rebase, mypy/ruff/pytest gates re-run fresh
  in a clean worktree, one bugfix claim spot-checked against source) before merging. This is
  a deliberate next-round seed executing SOW-08's own closing proposal, not a stall."
next_three_acts:
  - "zeo --locate quackverse-lint-mypy-backlog . && zeo --inbox quackverse-lint-mypy-backlog .
    -- confirm no ruling landed since this seed was filed, and re-measure the github cluster
    count fresh (it should be stable -- annotation-gap-driven, not content-driven -- but every
    round in this chain has found the prior round's numbers stale, don't skip this)"
  - "cut a fresh worktree off current origin/main, build a fresh venv (make setup), re-run
    ruff check quack-core/tests/test_integrations/github --select ANN001,ANN201 --statistics
    to confirm this seed's count (122 ANN001 + 119 ANN201 = 241, confirmed fresh 2026-08-16
    against 126a2a66) before trusting it"
  - "read quackverse-lint-mypy-backlog-SOW-08 (n:8) in full, specifically its closing
    'NEXT FILE-CLUSTER SLICE PROPOSAL' section -- it already did the file-distribution
    analysis that justifies this cluster over the alternatives, and names two smaller
    fallback clusters (test_paths/, test_contracts/) if github proves too large for one round"
done_when: |
  # This is a HANDOVER rev, not a build rev. done_when for the picked-up slice is whatever
  # that slice's own SOW states once it lands.
restaufwand: |
  WHY THIS SEED EXISTS: SOW-08 shipped the two smallest ANN-family sub-codes (ANN204/205,
  ANN002/003) as a proof-of-method first slice, and closed by proposing the next step per its
  own charter (SOW-06/RULING-228 s4 required it to propose the next file-cluster slice from
  what it learned about the codebase, rather than Master guessing blind from outside the
  code). This seed executes that proposal.

  THE PROPOSAL, AS SOW-08 MADE IT: ANN001 (missing function-argument types) + ANN201 (missing
  return types on undocumented public functions) are the two dominant remaining ruff codes,
  551+555=1106 hits combined as of SOW-08's own measurement (RE-CONFIRMED fresh this session,
  2026-08-16, against current main @126a2a66: 555 ANN001 + 551 ANN201 = 1106, unchanged).
  SOW-08's own file-distribution analysis found this mass is NOT evenly spread -- it
  concentrates overwhelmingly in quack-core/tests/ (the test suite predates the mypy/ANN gate
  almost entirely; src/ is already mostly clean of these two codes). The single largest
  cluster by a wide margin:

    241  quack-core/tests/test_integrations/github    (RE-CONFIRMED fresh: 122 ANN001 + 119
                                                         ANN201 = 241, unchanged from SOW-08)
    218  quack-core/tests/test_integrations/pandoc     (111 of which are .../operations)
    104  quack-core/tests/test_http
     66  quack-core/tests/test_contracts               (RE-CONFIRMED fresh: 60 ANN201 + 6
                                                         ANN001 = 66, unchanged)
     60  quack-core/tests/test_paths                   (RE-CONFIRMED fresh: 42 ANN001 + 18
                                                         ANN201 = 60, unchanged)

  PROPOSED SLICE: quack-core/tests/test_integrations/github/ (241 hits, one coherent
  subsystem). SOW-08's own read of the adjacent github test files this past round (via its
  Slice A/B work touching test_auth.py, test_service.py, test_integration.py in the SAME
  subtree) found this is almost entirely `def test_*(self, ...)` method signatures and their
  local mock/fixture helper functions missing return types -- trivially `-> None` for test
  methods (pytest convention: a test method returns nothing) and parameter types on fixtures
  (mostly pytest built-in fixture types resolvable from conftest.py, e.g. `mocker`, or local
  MagicMock-typed helpers). HIGH mechanical-fix ratio expected, but SOW-08's own explicit
  caution still applies: read every site before stamping, because a `test_*` method is USUALLY
  `-> None` but not guaranteed -- a generator-based parametrize helper or a fixture that yields
  a value breaks the pattern, and this stream's own standing discipline (every round since
  SOW-01) is read-the-body, not grep-and-stamp.

  FALLBACK, IF GITHUB PROVES TOO LARGE FOR ONE ROUND (SOW-08's own suggestion, both
  reconfirmed fresh this session, smaller, both already partially read by SOW-08):
  - quack-core/tests/test_paths/ (60 hits, test_paths/test_utils.py already read once)
  - quack-core/tests/test_contracts/ (66 hits, test_contracts/test_dependency_boundaries.py
    already read once)

  METHOD -- same discipline every round in this chain has used, restated because it keeps
  mattering: read each flagged file/site in full before annotating, not grep-and-stamp.
  Attribute every mypy/ruff red as mine/pre-existing/foreign before touching anything outside
  scope. Watch for SOW-08's own two documented risk categories recurring here: (1) typing a
  bare `Any` parameter trades an ANN001 finding for a new ANN401 finding -- expected and
  correct if it happens, name it, don't treat it as a regression; (2) adding a return-type
  annotation to a previously-fully-unannotated function can make mypy check that BODY for the
  first time and surface a real pre-existing gap that was silently invisible before -- check
  for this specifically via a before/after mypy diff on just the touched files, not just a
  formality. Verify behaviorally: full `quack-core/tests` suite run twice (before/after edits,
  same worktree), FAILED/ERROR line set byte-identical or the delta explained. Gate with a
  scoped ruff/mypy check plus the full test suite -- whole-repo `make verify` will still fail
  on the remaining ANN-family mass and other pre-existing debt this slice doesn't touch; that
  is expected, not this slice's blocker, per this chain's own established precedent (round
  3/round 4 both hit and correctly worked around the same shape).

  UNTOUCHED, CARRIED FORWARD (unchanged as of this seed, re-measured fresh 2026-08-16 against
  main @126a2a66):
    266  E501    -- resolved to 6 residual noqa exceptions (RULING-231/SOW-66); the rest is
                    ordinary pre-existing line-length debt, not this stream's charter
    188  ANN401  -- explicit Any usage, correctly deferred as its own future per-site design-
                    review charter (SOW-06's own framing); now partly seeded with SOW-08's 46
                    freshly-created *args/**kwargs: Any sites as an initial worked-example set
     95  N999    -- structural (quack-core hyphenated-directory), routed to RULING-111's
                    repo-restructure lane, NOT this stream's to fix
     51  ANN202  -- missing return types on PRIVATE functions, not yet sliced, smaller than
                    ANN001/ANN201, a plausible future round after this one
     24  C901    -- cyclomatic-complexity refactors, needs test coverage first, declined every
                    prior session
     18  N803    -- invalid argument names, correctly declined three times running (real
                    Google Drive API names)
     12  A002    -- builtin-argument-shadowing, declined every prior session
      7  E402    -- module-import-not-at-top-of-file, an examples-file content-restructure
                    candidate, unchanged
      4  S110    -- try-except-pass, unchanged
      2         -- the pre-existing 2-line invalid-syntax phantom at
                    prompt/strategies/core.py:497, unchanged across every round in this chain,
                    STILL not investigated -- flagging again per SOW-08's own note: nobody has
                    yet confirmed whether this is a real dead-code syntax error worth fixing
                    or a ruff/Python-version parsing quirk. Small enough that whoever next
                    touches prompt/strategies/ should just look, but it is not this seed's
                    charter either.
ledger:
  - claim: ann001-201-github-cluster-remeasured-fresh-matches-sow-08-exactly
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "ruff check quack-core/src quack-core/tests examples/ --statistics (full, against
      origin/main @126a2a66, post both SOW-07/round-4 and SOW-08/ann-slice merges); ruff
      check quack-core/tests/test_integrations/github --select ANN001,ANN201 --statistics;
      same for test_paths/ and test_contracts/ as fallback candidates"
    check: "Full repo: 555 ANN001 + 551 ANN201 = 1106 (unchanged from SOW-08's own count,
      confirmed the two merges that landed since -- SOW-07's pydantic plugin, SOW-08's own
      Slice A/B -- touched zero ANN001/ANN201 sites, as expected since neither charter
      targeted those codes). test_integrations/github: 122 ANN001 + 119 ANN201 = 241, exact
      match. test_paths: 42 ANN001 + 18 ANN201 = 60, exact match. test_contracts: 6 ANN001 +
      60 ANN201 = 66, exact match. All three candidate clusters stable, zero drift since
      SOW-08 measured them."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 7 (n:9) — round 5 seed: ANN001/ANN201 file-cluster slice, `test_integrations/github/` (241 hits)

**Created:** 2026-08-16 — **Status:** HELD — **Lifecycle:** HANDOVER — **Supersedes:** Rev 6 (n:8, `quackverse-lint-mypy-backlog-SOW-08-ann-family-slice-a-b-shipped.md`)

## Resume note for a fresh Claude with zero memory of this session

This is `quackverse-lint-mypy-backlog`, one of six streams `RULING-228` chartered, now on its
fifth round. Round 4 (two sibling seats working the `SOW-05`/`SOW-06` seeds in parallel) both
shipped and merged clean: the `pydantic.mypy` plugin config fix (`SOW-07`, call-arg 890→64,
mypy 2596→1613) and the ANN-family first slice (`SOW-08`, Slices A+B, 102 sites, ruff
1844→1773 net). Both were independently re-verified by Master — rebased onto a moved main,
gates re-run fresh in clean worktrees, one behavioral claim from each spot-checked directly
against source — before merging `--no-ff` to `main`. Current `main` sits at `555 ANN001 + 551
ANN201 = 1106` combined, still by far the dominant remaining ruff mass.

`SOW-08` closed by proposing exactly this next step, from what it learned reading the adjacent
github test files during its own Slice A/B work: `quack-core/tests/test_integrations/github/`
(241 hits) is the single largest file cluster, overwhelmingly `test_*` method signatures and
local mock/fixture helpers missing return types — a high mechanical-fix ratio expected, same
read-before-stamp discipline required. Full reasoning, the exact counts (re-confirmed fresh
this session, zero drift), the method, and two smaller fallback clusters if github proves too
large for one round are all in `restaufwand` above — read it in full before starting.

This stream is explicitly open-ended (RULING-228 s4) — there is no final round baked in. Stop
when the backlog is genuinely at a sane baseline, not when you run out of things to list, and
say so explicitly in whatever rev calls it done.

— MASTER (quackverse), 2026-08-16
