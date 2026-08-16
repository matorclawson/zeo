---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 13
n: 16
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 14
status: HELD
lifecycle: HANDOVER
issue_first: true
requested_by: "Master (quackverse), seeding a parallel round -- sibling of SOW-15
  (test_http) and SOW-17 (test_contracts+test_plugins), all three filed together to run
  concurrently on disjoint files, alongside the live pandoc-remainder round"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 832fbd6d
standdown_cause: RELIEVED
standdown_ground: "Fresh parallel seed, not a resumption."
next_three_acts:
  - "zeo --locate quackverse-lint-mypy-backlog . && zeo --inbox quackverse-lint-mypy-backlog .
    -- confirm no ruling landed since this seed was filed, and check whether round 7 (pandoc
    remainder) or sibling round 8 seeds (test_http, test_contracts+test_plugins) have already
    merged -- branch off the latest main, not a stale one"
  - "cut a fresh worktree off current origin/main on a NEW, DISTINCTLY NAMED branch (e.g.
    quackverse-lint-mypy-backlog/paths-adapters) -- multiple stream seats work this chain
    concurrently, avoid any name collision"
  - "cut a fresh venv, re-run ruff check quack-core/tests/test_paths quack-core/tests/test_adapters
    --select ANN001,ANN201 --statistics to confirm this seed's counts (60 + 58 = 118, confirmed
    fresh 2026-08-16 against main @832fbd6d) before trusting it"
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse && \
  .venv/bin/python -m ruff check quack-core/tests/test_paths quack-core/tests/test_adapters \
    --select ANN001,ANN201 2>&1 | grep -qx "All checks passed!" && \
  echo "DONE_WHEN: PASS (test_paths/ and test_adapters/ fully clear of ANN001/ANN201)"
restaufwand: |
  WHY THIS SEED EXISTS: same as SOW-15 -- the operator asked for dedicated, PARALLEL lint
  streams rather than sequential rounds. This seed covers two smaller, unrelated directories
  bundled together since each is individually small.

  SCOPE: `quack-core/tests/test_paths/` (60 hits, dominated by test_service.py per earlier
  measurement -- re-confirm) and `quack-core/tests/test_adapters/` (58 hits, dominated by
  test_http_adapter.py per earlier measurement -- re-confirm). These are UNRELATED directories
  bundled for stream efficiency, not because they share a root cause -- treat each file on its
  own merits.

  METHOD -- same discipline every round in this chain has used: read each flagged site's body
  in full before annotating, not grep-and-stamp. Watch for the two well-established risk
  categories: (1) typing a bare parameter as `Any` trades an ANN001 finding for an ANN401
  finding -- expected/correct, name it; (2) adding a return-type annotation to a previously-
  unannotated function can make mypy check that body for the FIRST time and surface a real
  pre-existing gap -- check via a before/after mypy diff on touched files, fix genuine gaps
  with correct narrow types.

  CRITICAL -- USE THE CORRECT TEST INVOCATION: this repo's canonical `make test` sets
  PYTHONPATH explicitly (see Makefile's own `test:` target,
  `PYTHONPATH="$(REPO_ROOT)/quack-core/src:$(REPO_ROOT)/quack-core/tests"`). A plain
  `pytest quack-core/tests` against the editable install can give DIFFERENT results for
  import-machinery-sensitive tests (Master hit this directly this session). Verify your
  before/after counts using the SAME PYTHONPATH-based invocation the Makefile uses.

  BASELINE (re-measure fresh in your own worktree): current main's test suite, under the
  correct invocation, is 135 failed / 1063 passed / 4 skipped / 14 errors. Prove you introduce
  ZERO new failures against your worktree's own fresh baseline.

  CONCURRENCY: two sibling seeds (test_http, test_contracts+test_plugins) run in PARALLEL
  stream seats on disjoint files, alongside the live pandoc-remainder round. Use a distinctly
  named branch to avoid any push collision.

  If test_paths/ or test_adapters/ proves too large combined, split -- ship one directory as
  its own rev, then the other, rather than forcing both into one pass.
ledger:
  - claim: paths-adapters-clusters-remeasured-fresh
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "ruff check quack-core/tests/test_paths quack-core/tests/test_adapters --select
      ANN001,ANN201, against origin/main @832fbd6d"
    check: "test_paths: 60 hits. test_adapters: 58 hits. Combined 118, confirmed fresh
      2026-08-16."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 13 (n:16) — round 8 seed (parallel): ANN001/ANN201 test_paths/ + test_adapters/ (118 hits)

**Created:** 2026-08-16 — **Status:** HELD — **Lifecycle:** HANDOVER — **Supersedes:** Rev 12 (n:14, `quackverse-lint-mypy-backlog-SOW-14-round7-pandoc-remainder-seed.md`)

## Resume note for a fresh Claude with zero memory of this session

Sibling of SOW-15 (test_http) and SOW-17 (test_contracts+test_plugins), all filed together to
run CONCURRENTLY on disjoint files, alongside the live pandoc-remainder round.

**Scope:** `quack-core/tests/test_paths/` (60 hits) + `quack-core/tests/test_adapters/` (58
hits) — two unrelated directories bundled for efficiency. Full method and a CRITICAL note about
test invocation (use the Makefile's PYTHONPATH-based method, not plain `pytest`) are in
`restaufwand` above.

— MASTER (quackverse), 2026-08-16
