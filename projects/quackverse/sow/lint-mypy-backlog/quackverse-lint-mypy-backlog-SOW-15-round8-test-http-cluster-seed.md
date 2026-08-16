---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 13
n: 15
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 14
status: HELD
lifecycle: HANDOVER
issue_first: true
requested_by: "Master (quackverse), seeding a parallel round -- operator flagged the lint
  backlog (1422 errors) as still far from zero and asked for dedicated streams, not
  sequential rounds. This runs CONCURRENTLY with the live pandoc-remainder round (a sibling
  seed, disjoint files) rather than waiting for it to finish."
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 832fbd6d
standdown_cause: RELIEVED
standdown_ground: "Fresh parallel seed, not a resumption. quackverse-lint-mypy-backlog's own
  round 7 (pandoc remainder) is live in a different worktree/branch on disjoint files -- this
  seed's own next_three_acts tells the picking-up stream to confirm that disjointness fresh
  before starting."
next_three_acts:
  - "zeo --locate quackverse-lint-mypy-backlog . && zeo --inbox quackverse-lint-mypy-backlog .
    -- confirm no ruling landed since this seed was filed. CHECK WHETHER ROUND 7 (pandoc
    remainder) HAS ALREADY MERGED before you start -- if it has, your own worktree should
    branch off ITS result, not a stale main, to avoid an avoidable rebase later"
  - "cut a fresh worktree off current origin/main on a NEW, DISTINCTLY NAMED branch (e.g.
    quackverse-lint-mypy-backlog/test-http, NOT round-7's own branch name) -- multiple stream
    seats may be working this chain concurrently, pick a name that cannot collide"
  - "cut a fresh venv, re-run ruff check quack-core/tests/test_http --select ANN001,ANN201
    --statistics to confirm this seed's count (104, confirmed fresh 2026-08-16 against main
    @832fbd6d) before trusting it"
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse && \
  .venv/bin/python -m ruff check quack-core/tests/test_http --select ANN001,ANN201 2>&1 | \
  grep -qx "All checks passed!" && \
  echo "DONE_WHEN: PASS (test_http/ fully clear of ANN001/ANN201)"
restaufwand: |
  WHY THIS SEED EXISTS: the operator explicitly flagged 1422 lint errors as "still a
  disaster" and asked for dedicated, PARALLEL streams rather than one-at-a-time rounds. This
  seed and two siblings (test_paths+test_adapters, test_contracts+test_plugins) are filed
  together to run concurrently, each on disjoint files, alongside the already-live
  pandoc-remainder round.

  SCOPE: quack-core/tests/test_http/ -- 104 ANN001+ANN201 hits (confirmed fresh 2026-08-16).
  Files in this directory (re-confirm the exact list fresh, do not trust this seed's own
  count if it drifts): test_routes_jobs.py, test_routes_quackmedia.py, test_jobs.py,
  conftest.py, test_integration.py, test_auth.py, and possibly others -- run
  `ruff check quack-core/tests/test_http --select ANN001,ANN201 --output-format=concise |
  cut -d: -f1 | sort -u` to get the real current file list before starting.

  METHOD -- same discipline every round in this chain has used: read each flagged site's body
  in full before annotating, not grep-and-stamp. Watch for the two well-established risk
  categories: (1) typing a bare parameter as `Any` trades an ANN001 finding for an ANN401
  finding -- expected/correct, name it, do not treat as regression; (2) adding a return-type
  annotation to a previously-unannotated function can make mypy check that body for the FIRST
  time and surface a real pre-existing gap -- check via a before/after mypy diff on your
  touched files, fix genuine gaps with correct narrow types rather than leaving them as new
  regressions.

  CRITICAL -- USE THE CORRECT TEST INVOCATION: this repo's canonical `make test` sets
  PYTHONPATH explicitly (`PYTHONPATH="$(REPO_ROOT)/quack-core/src:$(REPO_ROOT)/quack-core/tests"`,
  see Makefile's own `test:` target). A DIFFERENT invocation method (plain
  `pytest quack-core/tests` against the editable-installed package, without that PYTHONPATH)
  can produce DIFFERENT results for import-machinery-sensitive tests -- Master found this the
  hard way this session (a false-alarm test failure that only reproduced under the wrong
  invocation). Verify your before/after test counts using the SAME PYTHONPATH-based invocation
  the Makefile uses, not a plain `pytest` call, or your own verification may be unreliable.

  BASELINE (re-measure fresh in your own worktree, do not assume): current main's test suite,
  under the correct invocation, is 135 failed / 1063 passed / 4 skipped / 14 errors. Your own
  before/after verification should prove you introduce ZERO new failures against your
  worktree's fresh baseline.

  CONCURRENCY: two sibling seeds (test_paths+test_adapters cluster, test_contracts+test_plugins
  cluster) are filed alongside this one, meant to run in PARALLEL stream seats on disjoint
  files. Also check whether round 7 (pandoc remainder, a DIFFERENT chain rev, disjoint files)
  has landed on main by the time you start -- if so, branch off its result. Use a distinctly
  named branch (not shared with any sibling) to avoid any push collision.

  Gate with a scoped ruff/mypy check plus the full test suite comparison above -- whole-repo
  `make verify` will still fail on other pre-existing debt this slice doesn't touch; that's
  expected, not your blocker, per this chain's own established precedent.
ledger:
  - claim: test-http-cluster-remeasured-fresh
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "ruff check quack-core/tests/test_http --select ANN001,ANN201, against origin/main
      @832fbd6d"
    check: "104 ANN001+ANN201 hits confirmed fresh 2026-08-16."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 13 (n:15) — round 8 seed (parallel): ANN001/ANN201 test_http/ cluster (104 hits)

**Created:** 2026-08-16 — **Status:** HELD — **Lifecycle:** HANDOVER — **Supersedes:** Rev 12 (n:14, `quackverse-lint-mypy-backlog-SOW-14-round7-pandoc-remainder-seed.md`)

## Resume note for a fresh Claude with zero memory of this session

The operator flagged 1422 lint errors as still far from zero and asked for dedicated PARALLEL
streams. This seed (and two siblings filed alongside it — test_paths+test_adapters,
test_contracts+test_plugins) are meant to run CONCURRENTLY with each other and with the
already-live pandoc-remainder round, each on disjoint files.

**Scope:** `quack-core/tests/test_http/`, 104 ANN001+ANN201 hits. Full method, risk categories,
and a CRITICAL note about test invocation (use the Makefile's own PYTHONPATH-based method, not
plain `pytest`, or your verification may be unreliable) are in `restaufwand` above — read it in
full before starting.

— MASTER (quackverse), 2026-08-16
