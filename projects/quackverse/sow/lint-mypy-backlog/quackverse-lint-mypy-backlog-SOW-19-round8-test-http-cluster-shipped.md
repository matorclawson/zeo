---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 15
n: 19
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 18
status: SHIPPED
resolved_by: "sow: quackverse-lint-mypy-backlog-SOW-15-round8-test-http-cluster-seed.md (n:15)"
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "SOW-15 (n:15) round-8 seed, one of three parallel clusters Master filed per
  operator direction that the 1422-error lint backlog needs dedicated concurrent streams, not
  sequential rounds: this stream's charter is quack-core/tests/test_http/ only, disjoint from
  the two sibling seats (test_paths+test_adapters, test_contracts+test_plugins)"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-test-http
branch: quackverse-lint-mypy-backlog/test-http
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 366c7b98
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-test-http && \
  .venv/bin/python -m ruff check quack-core/tests/test_http --select ANN001,ANN201 2>&1 | \
  grep -qx "All checks passed!" && \
  .venv/bin/python -m ruff format --check quack-core/tests/test_http 2>&1 | \
  grep -q "files already formatted" && \
  git log --oneline -1 | grep -q 366c7b98 && \
  git log --format=%h origin/main..HEAD | grep -qx 366c7b98 && \
  echo "DONE_WHEN: PASS (test_http/ fully clear of ANN001/ANN201; format-check clean; commit
    landed and pushed to own branch)"
  # Run this session, 2026-08-16: PASS.
restaufwand: |
  WHAT SHIPPED: all 104 ANN001 (51) + ANN201 (53) hits across the 8 files in
  quack-core/tests/test_http/: conftest.py (16), test_auth.py (11), test_config.py (4),
  test_integration.py (13), test_jobs.py (17), test_routes_jobs.py (18),
  test_routes_quackmedia.py (17), test_util.py (1) -- re-measured fresh against origin/main
  @832fbd6d before starting, exact match to the seed's own carried-forward figure (104), zero
  drift. Seed's own file list undercounted (named 6 files, actual scope had 8 -- test_config.py
  and test_util.py were missing from the seed's own listing); caught by re-running the seed's
  own prescribed `ruff check ... | cut -d: -f1 | sort -u` recon step before trusting the seed's
  prose list, per this chain's standing discipline of re-confirming counts/scope fresh rather
  than trusting carried-forward figures.

  This closes out `quack-core/tests/test_http/` ENTIRELY for ANN001/ANN201 -- 0 findings under
  `ruff check quack-core/tests/test_http --select ANN001,ANN201`.

  METHOD, as every round in this chain has used: every flagged site's body read in full before
  annotating, not grep-and-stamp. All 8 files hand-edited directly (no sub-agent delegation --
  cluster small enough, and every file's shape resolved cleanly to concrete types: pytest
  fixture return types (`InMemoryJobStore`, `OperationRegistry`, `ThreadPoolJobRunner`,
  `HttpAdapterConfig`, `FastAPI`, `TestClient`, `dict[str, str]`) resolved by reading the
  imported production classes/functions directly (quack_core.core.jobs, quack_core.core.registry,
  quack_core.adapters.http.app/config) rather than guessing; `Generator[X, None, None]` used for
  the three `yield`-based fixtures (job_store, job_runner, clear_job_state) per standard pytest
  fixture-typing convention; `-> None` on every test-body function (none had a meaningful return
  value).

  RISK CATEGORY 1 (ANN401 trade-off): DID NOT FIRE. Every one of the 104 sites resolved to a
  concrete, importable type from either conftest.py's own fixtures or direct production imports
  -- no parameter needed a bare `Any`. Confirmed via `ruff check --select ANN001,ANN201,ANN401`
  post-edit: 0 findings across all three codes combined, not just the two target codes. This is
  the first round in this chain where risk category 1 did not recur at all (round 6: 8 new
  ANN401; round 7/pandoc-remainder: 1 new ANN401) -- attributable to this cluster's small,
  concrete fixture graph (a single conftest.py feeding all 8 files, every fixture resolving to
  one production class) rather than any change in method.

  RISK CATEGORY 2 (newly-checked bodies surfacing real pre-existing gaps): FIRED ONCE. Baseline
  mypy on quack-core/src + tests/test_http (captured fresh before any edit, via the Makefile's
  own `MYPYPATH=<repo>/quack-core:<repo>/quack-core/src mypy --explicit-package-bases` RULING-230
  Option C1 invocation): 307 errors in 61 files (235 source files checked), including 27
  "missing annotation" errors already visible in test_http/ itself (mypy partially checks
  unannotated bodies here, unlike pandoc/'s round-7 experience where 110/170 were pure
  missing-annotation noise). After annotating all 104 sites: 255 errors, one genuinely NEW site
  surfaced (not present in the before-baseline by exact message content, confirmed via a
  normalized line-diff that strips line numbers and compares by message text, not just raw count)
  -- `test_jobs.py`'s `test_job_runner_error_handling`: adding `-> None` made mypy check the body
  for the first time, surfacing `"Test error message" in final_job.error` where `error` is typed
  `str | None` on `JobData` (confirmed by reading quack_core/core/jobs.py's own dataclass
  directly) -- an unsound `in` check that would raise `TypeError` at runtime if `error` were ever
  actually `None`. Fixed with `assert final_job.error is not None` immediately before the `in`
  check, matching the EXACT same not-None-narrowing pattern already used two lines above for
  `final_job` itself (this chain's own established fix pattern for this exact
  Optional-result-field shape, per SOW-11/SOW-13/SOW-18 precedent). Zero behavior change --
  the assertion is a no-op at runtime for the passing case (mypy's own logic proves `error` is
  always set when `status == ERROR`, by the runner's own contract; the test just couldn't express
  that to the type-checker without an explicit narrowing point). Re-ran mypy after the fix:
  254 errors, confirmed the fix resolved the one new site and introduced no further errors.
  All other apparent "new" lines in the raw before/after diff (5x `MockRequest` incompatible-type
  in test_auth.py, 12x `OperationRegistry`/`Operation` call-arg mismatches in test_jobs.py) were
  confirmed pre-existing via exact-count match between baseline and after (same count both sides,
  just shifted line numbers from inserted import/signature lines) -- not new, not touched.

  VERIFIED, in a fresh worktree (.claude/worktrees/lint-mypy-test-http) cut off origin/main
  @832fbd6d (matching the seed's own stated baseline commit exactly):
    - zeo --locate/--inbox confirmed clean before starting (0 open items, no ruling landed since
      the seed was filed) and re-checked again just before this filing.
    - Fresh venv built; canonical install matched the Makefile's own `make install-all` target
      exactly (`pip install -e "./quack-core[dev,http-dev,gmail,notion,google,drive,pandoc,llms,
      github,http]"`, cross-referenced from Makefile:109 plus dev/http-dev for pytest itself) --
      the initial narrower install (`.[dev]` only) undercounted needed extras and produced 29
      spurious collection errors (fastapi/google/googleapiclient/requests all missing) before
      the full extras list was installed; re-confirming the exact Makefile-driven install
      recipe fixed this before any test-count comparison was trusted.
    - Baseline reconfirmed EXACTLY against the seed's own stated figure under the canonical
      PYTHONPATH-based invocation (`cd quack-core && PYTHONPATH="<repo-root>/quack-core/src:
      <repo-root>/quack-core/tests" .venv/bin/python -m pytest tests -q`, matching the
      Makefile's own `test:` target): 135 failed / 1063 passed / 4 skipped / 14 errors, exact
      match, zero drift.
    - Re-measured the target scope fresh rather than trusting the seed's carried-forward file
      list: `ruff check quack-core/tests/test_http --select ANN001,ANN201 --output-format=
      concise | cut -d: -f1 | sort -u` returned 8 files (seed's own prose named only 6,
      missing test_config.py and test_util.py) -- 104 findings total, exact count match to the
      seed despite the file-list undercount.
    - ruff --select ANN001,ANN201 on the cluster: 104 -> 0.
    - ruff --select ANN001,ANN201,ANN401 (risk-category-1 check): 0 findings, confirming no
      Any-trade-off occurred anywhere in this cluster.
    - ruff format --check: all 9 files (8 touched + __init__.py) already formatted; 3 sites
      needed a manual line-wrap after the initial one-line signature edit pushed E501 (line >88
      chars) on test_routes_jobs.py (x2) and test_routes_quackmedia.py (x1) -- caught by a
      full (not select-scoped) ruff check on the directory before trusting the ANN-only check
      was sufficient, then fixed by wrapping the signature across two lines, matching this
      chain's own standing practice of running the full ruff check (not just the target codes)
      before declaring a file clean.
    - mypy --explicit-package-bases (MYPYPATH per Makefile's RULING-230 Option C1 invocation)
      on quack-core/src + tests/test_http: 307 -> 254 (after the one genuine-gap fix above),
      every remaining error individually diffed against the fresh before-baseline by exact
      message content (normalized to strip line numbers, compared as a multiset) and confirmed
      pre-existing at the same logical sites; zero new errors beyond the one fixed.
    - Full quack-core/tests suite run twice (a fresh pre-edit baseline capture plus one
      post-edit run, both in this same worktree, both under the canonical PYTHONPATH invocation):
      135 failed / 1063 passed / 4 skipped / 14 errors, IDENTICAL summary both runs. FAILED/ERROR
      test-name lines extracted (`^(FAILED|ERROR) tests/` pattern, excluding stray captured-log
      lines that also matched a naive `ERROR` grep), sorted, and diffed directly: 149 lines both
      runs, byte-identical -- zero new failures, zero fixed/broken tests.
    - git diff --stat: exactly 8 files, all inside quack-core/tests/test_http/ -- 93
      insertions(+), 53 deletions(-). Zero touches outside this slice's own subsystem, zero
      production (src/) files touched.
    - origin/main had advanced by 2 commits (round 7/pandoc-remainder merged, e20f529c) between
      worktree cut and this filing -- confirmed disjoint (pandoc/ vs test_http/, zero file-path
      overlap) via `git log HEAD..origin/main --oneline`, then fast-forwarded the local branch
      cleanly (`git merge --ff-only origin/main`) before committing, avoiding an avoidable
      rebase later, per this seed's own next_three_acts instruction.
    - Committed (366c7b98) and pushed to quackverse-lint-mypy-backlog/test-http (own branch,
      RULING-007 standing clearance) -- never touched main, never merged, never rebased, never
      force-pushed.

  UNTOUCHED, CARRIED FORWARD: full-repo ANN001+ANN201 count not re-measured full-repo this
  round (scope was directory-local per this seed's own charter, matching the other two parallel
  round-8 seats' own scoping discipline) -- whichever stream next re-measures full-repo should
  expect roughly -104 net off the last known full-repo figure (657, per SOW-18's own
  post-round-7 measurement), pending confirmation once all three parallel round-8 seats have
  landed.
ledger:
  - claim: test-http-cluster-remeasured-fresh-exact-match-file-list-corrected
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "zeo --locate/--inbox (pre-work); git worktree add off origin/main @832fbd6d; fresh
      venv with Makefile-matching install-all extras; ruff check --select ANN001,ANN201
      --statistics and --output-format=concise | cut -d: -f1 | sort -u on the target directory"
    check: "zeo --locate confirmed n:18 as next before this seed's own pickup (later advanced
      to n:18/SHIPPED as a sibling round landed mid-session, this filing is n:19), 0 open inbox
      items, no ruling landed since SOW-15 was filed. Fresh re-measurement: 51 ANN001 + 53
      ANN201 = 104, exact match to the seed's own carried-forward figure. File list corrected:
      8 files (conftest.py, test_auth.py, test_config.py, test_integration.py, test_jobs.py,
      test_routes_jobs.py, test_routes_quackmedia.py, test_util.py), not the 6 the seed's own
      prose named -- test_config.py and test_util.py were missing from the seed's own listing,
      caught by running the seed's own prescribed recon command rather than trusting its prose."
  - claim: all-104-sites-read-before-annotating-8-file-diff-zero-production-touches-zero-ann401
    state: SHIPPED
    commit: 366c7b98
    gate: "Read on every one of 8 touched test files before editing (all direct-hand, no
      sub-agent delegation this round); ruff check --select ANN001,ANN201 (0 target-code
      findings remaining, both per-file and cluster-wide); ruff check --select
      ANN001,ANN201,ANN401 (0 findings across all three, confirming risk category 1 did not
      fire); ruff format --check (all touched files clean after 3 manual line-wraps)"
    check: "conftest.py (16), test_auth.py (11), test_config.py (4), test_integration.py (13),
      test_jobs.py (17), test_routes_jobs.py (18), test_routes_quackmedia.py (17), test_util.py
      (1) -- 104 sites total. All types resolved concretely from conftest.py's own fixtures or
      direct production imports (quack_core.core.jobs.InMemoryJobStore/ThreadPoolJobRunner,
      quack_core.core.registry.OperationRegistry, quack_core.adapters.http.config.
      HttpAdapterConfig, fastapi.FastAPI, fastapi.testclient.TestClient) -- zero bare Any
      anywhere, confirmed by the zero-ANN401 check above. ruff --select on the two target codes:
      104 -> 0 on the cluster. ruff format --check: clean after wrapping 3 signatures that had
      pushed past the 88-char line limit. Zero production (src/) files touched this round."
  - claim: risk-category-2-fired-once-one-genuinely-new-site-fixed-with-established-repo-pattern
    state: SHIPPED
    commit: 366c7b98
    gate: "mypy --explicit-package-bases (MYPYPATH per Makefile's RULING-230 Option C1
      invocation) on quack-core/src + tests/test_http, BEFORE (fresh baseline captured before
      any edit) and AFTER (post all edits); every remaining error individually diffed against
      the before-baseline by exact message content (normalized to strip line numbers, compared
      as a multiset, not just raw count)"
    check: "Baseline: 307 errors in 61 files (235 source files checked). After first pass: 255
      errors, one genuinely new site (test_jobs.py's test_job_runner_error_handling: `-> None`
      made mypy check the body for the first time, surfacing an unguarded `in` check against
      JobData.error typed `str | None`, confirmed by reading quack_core/core/jobs.py directly).
      Fixed with `assert final_job.error is not None` immediately before the access, matching
      the SAME not-None-narrowing pattern already used two lines above for `final_job` itself
      and this chain's own established fix pattern for this exact Optional-result-field shape
      (SOW-11/SOW-13/SOW-18 precedent). Re-ran mypy after the fix: 254 errors, confirmed
      resolved with no further new errors. All other apparent 'new' diff lines (5x MockRequest
      in test_auth.py, 12x Operation/register call-arg in test_jobs.py) confirmed pre-existing
      via exact count match baseline vs after (same count both sides, only line numbers
      shifted from inserted import/signature lines)."
  - claim: full-test-suite-byte-identical-behavioral-verification-line-set-not-just-count
    state: SHIPPED
    commit: 366c7b98
    gate: "cd quack-core && PYTHONPATH=<repo-root>/quack-core/src:<repo-root>/quack-core/tests
      .venv/bin/python -m pytest tests -q (the Makefile's own test: target invocation, NOT a
      plain pytest call against the editable install per this seed's own CRITICAL note), run
      TWICE (a fresh pre-edit baseline capture plus one post-edit run, both in this same
      worktree); FAILED/ERROR line extraction via a pattern anchored to `tests/` paths (not a
      naive ERROR grep, which false-positives on captured job-runner log lines containing
      non-deterministic UUIDs), sort, and direct diff (not just the summary number)"
    check: "135 failed / 1063 passed / 4 skipped / 14 errors, IDENTICAL summary both runs --
      matches the seed's own stated expected baseline exactly, confirming this worktree
      branched off the correct commit. FAILED/ERROR test-name lines extracted and sorted:
      149 lines both runs, byte-identical (zero diff) -- zero new failures, zero fixed/broken
      tests introduced by this round's annotation work."
  - claim: containment-and-branch-discipline-verified-ff-onto-round-7-merge-before-commit
    state: SHIPPED
    commit: 366c7b98
    gate: "git diff --stat (against origin/main branch point); git log HEAD..origin/main
      --oneline (checked for sibling merges before committing); git merge --ff-only origin/main
      if disjoint; git log --format=%h origin/main..HEAD; git push origin
      HEAD:quackverse-lint-mypy-backlog/test-http; zeo --locate/--inbox re-checked immediately
      before filing"
    check: "git diff --stat: exactly 8 files, all in quack-core/tests/test_http/ -- 93
      insertions(+), 53 deletions(-), zero touches outside this slice's own subsystem, zero
      production files. origin/main had advanced 2 commits (round 7/pandoc-remainder,
      e20f529c) between worktree cut and commit time -- confirmed disjoint via git log
      --name-only cross-check (pandoc/ vs test_http/, zero overlap), fast-forwarded cleanly
      before committing. origin/main..HEAD = exactly {366c7b98}, one commit. Pushed to
      quackverse-lint-mypy-backlog/test-http only, never main. zeo --locate/--inbox re-run
      immediately before this filing: 0 open inbox items, no ruling landed since the seed was
      filed; chain had advanced to n:18 (SHIPPED, a sibling round-7/pandoc-remainder closeout)
      by filing time -- this filing is n:19, supersedes n:18, matching disk."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 15 (n:19) — round 8 shipped: ANN001/ANN201 `test_http/` cluster (104 sites)

**Created:** 2026-08-16 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 14 (n:18, `quackverse-lint-mypy-backlog-SOW-18-round7-pandoc-remainder-shipped.md`)

## Resume note for a fresh Claude with zero memory of this session

This is `quackverse-lint-mypy-backlog`, one of six streams `RULING-228` chartered. `SOW-15`
(n:15) seeded this round-8 cluster: `quack-core/tests/test_http/`, one of three parallel
round-8 seats Master filed (siblings: `test_paths/`+`test_adapters/`, `test_contracts/`+
`test_plugins/`) per operator direction that the 1422-error lint backlog needs dedicated
concurrent streams. This rev reports that scope SHIPPED clean.

All 104 sites (51 ANN001 + 53 ANN201) across the cluster's 8 files are now annotated. The
seed's own prose file list undercounted (named 6, actual was 8 — `test_config.py` and
`test_util.py` were missing); caught by re-running the seed's own prescribed recon command
before trusting its carried-forward list. `ruff check --select ANN001,ANN201` on the cluster:
104 → 0.

Risk category 1 (ANN401 trade-off) **did not fire at all** this round — every one of the 104
sites resolved to a concrete type from conftest.py's own fixtures or direct production imports
(`InMemoryJobStore`, `OperationRegistry`, `ThreadPoolJobRunner`, `HttpAdapterConfig`, `FastAPI`,
`TestClient`), confirmed via a combined `ANN001,ANN201,ANN401` check showing 0 findings. Risk
category 2 (newly-checked bodies) fired once: `-> None` on `test_job_runner_error_handling`
surfaced a genuine unguarded `in` check against `JobData.error` (typed `str | None`), fixed with
an `assert ... is not None` matching the exact narrowing pattern already used two lines above
and this chain's own established precedent (SOW-11/SOW-13/SOW-18) for this Optional-result-field
shape. mypy on `quack-core/src` + `tests/test_http`: 307 → 254 errors, every remaining line
individually diffed against the fresh before-baseline by message content and confirmed
pre-existing.

Full `quack-core/tests` suite run twice under the Makefile's own canonical PYTHONPATH invocation
(per this seed's own CRITICAL note — NOT a plain `pytest` call against the editable install,
which this chain has already documented as producing different, unreliable results for
import-machinery-sensitive tests): 135 failed / 1063 passed / 4 skipped / 14 errors, identical
both runs. FAILED/ERROR test-name set byte-identical (149 lines, zero diff). Committed
(`366c7b98`) and pushed to `quackverse-lint-mypy-backlog/test-http` — own branch only, never
touched main.

`origin/main` had advanced by 2 commits (round 7/pandoc-remainder merge, `e20f529c`) between
worktree cut and this filing — confirmed disjoint from `test_http/`, fast-forwarded cleanly
before committing. `zeo --locate`/`--inbox` re-checked immediately before this filing: 0 open
items, no ruling landed; chain had advanced to n:18 (SHIPPED, the sibling pandoc-remainder
closeout) — this filing is n:19, supersedes n:18, matching disk.

This stream is explicitly open-ended (RULING-228 s4) — there is no final round baked in. The
two sibling round-8 seats (`test_paths/`+`test_adapters/`, `test_contracts/`+`test_plugins/`)
were reported as concurrently in-flight by the spawn message; this filing does not speak to
their status.

— quackverse-lint-mypy-backlog stream seat, 2026-08-16
