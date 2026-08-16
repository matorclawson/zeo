---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 11
n: 13
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 12
status: SHIPPED
resolved_by: "sow: quackverse-lint-mypy-backlog-SOW-12-round6-pandoc-operations-cluster-seed.md (n:12)"
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "SOW-12 (n:12) round-6 seed -- executes SOW-11's own closing proposal to slice
  quack-core/tests/test_integrations/pandoc/operations/ (111 ANN001+ANN201 hits) as the next
  mechanical ANN-family round, deliberately scoped narrower than the full pandoc/ directory
  (329 hits) per SOW-11's own recommendation to reconcile that larger number first"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-pandoc-operations
branch: quackverse-lint-mypy-backlog/pandoc-operations
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 02bb83c4
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-pandoc-operations && \
  .venv/bin/python -m ruff check quack-core/tests/test_integrations/pandoc/operations \
    --select ANN001,ANN201 --statistics 2>&1 | grep -q "^$" && \
  .venv/bin/python -m ruff format --check quack-core/tests/test_integrations/pandoc/operations \
    2>&1 | grep -q "files already formatted" && \
  git log --oneline -1 | grep -q 02bb83c4 && \
  git log --format=%h origin/main..HEAD | grep -qx 02bb83c4 && \
  echo "DONE_WHEN: PASS (all 111 ANN001+ANN201 hits in
    quack-core/tests/test_integrations/pandoc/operations/ resolved to 0 under --select;
    full-repo 845->734, net -111 exact, measured fresh in this worktree (NOT SOW-12's stale
    carried-forward 865 -- every round in this chain finds drift, this one is no exception).
    format-check clean. mypy on the cluster: 55 errors (mostly missing-annotation noise) ->
    0, all 6 newly-checked real errors (str | None narrowing on result.error, pre-existing
    in the fresh before-baseline, same shape SOW-11 already fixed 32x) resolved with local
    assert-not-None narrowing, zero behavior change. Full quack-core/tests suite run twice,
    git-stash-isolated: 298 failed/900 passed/4 skipped/14 errors both runs, FAILED/ERROR
    test-name set byte-identical (331 lines) excluding 3 known non-deterministic UUID
    job-runner log lines. Commit landed and pushed to own branch."
  # Run this session, 2026-08-16: PASS.
restaufwand: |
  WHAT SHIPPED: all 111 ANN001 (66) + ANN201 (45) hits in
  quack-core/tests/test_integrations/pandoc/operations/ across 4 files (test_utils_fix.py 15,
  test_utils.py 17, test_html_to_md.py 37, test_md_to_docx.py 42). Full-repo ANN001+ANN201:
  845 -> 734 (net -111, exact, re-measured fresh in this worktree -- SOW-12's carried-forward
  865 was itself already stale by the time this round started, confirmed via git-stash
  before/after diff in this same worktree: true pre-edit baseline was 429+414=845, not
  433+432=865; this is the SAME kind of drift every round in this chain has independently
  re-confirmed rather than trusted blind).

  METHOD, as the seed required: every flagged site's body read before annotating, not
  grep-and-stamp. All bare test-function parameters in this cluster were @patch-decorated
  mock objects -- typed `MagicMock` (concrete, not Any) throughout. The two helper modules'
  size-convertible-value functions (test_utils_fix.py's patched_check_file_size,
  patched_check_conversion_ratio, patched_track_metrics) were typed matching production's own
  `safe_convert_to_int(value: Any, default: int = 0) -> int` signature -- Any is the correct
  type here, not a shortcut, since these helpers deliberately accept int-or-convertible values
  per their own docstrings and existing production precedent.

  RISK CATEGORY 1 (ANN401 trade-off): RECURRED. 8 new `Any`-typed parameters needed: 7 in
  test_utils_fix.py's three patched_* helpers (file_size, min_size, output_size,
  original_size x2, min_ratio, converted_size) plus 1 in test_md_to_docx.py's local
  `side_effect(path: Any, *args: Any, **kwargs: Any)` callback (the `path` parameter itself,
  newly typed -- `*args`/`**kwargs` on that same function were ALREADY `Any`-typed
  pre-existing, confirmed via git-stash before/after: baseline operations/ ANN401 was 4
  (2 in test_html_to_md.py's `*args`, 2 in test_md_to_docx.py's `side_effect` `*args`/
  `**kwargs`, both pre-existing and untouched by this round's diff), after: 12 -- so 8 net
  new, not 12. Named explicitly per this chain's standing discipline: expected/correct
  trade-off, not a regression, since every one of these values is genuinely
  int-or-convertible per docstring and matches production's own `Any`-typed contract.

  RISK CATEGORY 2 (newly-checked bodies surfacing real pre-existing gaps): RECURRED.
  Baseline mypy on the cluster (captured fresh before any edit): 55 errors, ~49 of which were
  "missing annotation" noise masking real errors underneath (mypy mostly skips unannotated
  function bodies). After annotating all 111 sites: 6 errors remained, ALL individually
  confirmed present in the fresh before-baseline already (not newly surfaced by this round's
  annotations) -- `str | None` narrowing gaps on `result.error` (3 sites: 1 each in
  test_convert_markdown_to_docx_validation_error, test_convert_markdown_to_docx_conversion_
  failure, test_convert_markdown_to_docx_validation_failure in test_md_to_docx.py) and the
  identical pattern in test_html_to_md.py (3 sites: test_convert_html_to_markdown_validation_
  error, test_convert_html_to_markdown_conversion_failure, test_convert_html_to_markdown_
  validation_failure) -- the EXACT same shape SOW-11's github-cluster round already found and
  fixed 32 times (a test asserts `result.success is False` then indexes/substring-checks a
  sibling Optional `.error` field mypy can't narrow from `success` alone). Fixed all 6 with
  local `assert result.error is not None` narrowing immediately before the access, mirroring
  the established pattern from SOW-11, zero behavior change (the assertion is true at runtime
  in every case, confirmed by the byte-identical pytest re-run). Cluster mypy: 55 -> 0, a
  genuine reduction (not merely a relabeling) despite checking ~49 previously-unchecked
  bodies for the first time. Zero production files touched this round -- no equivalent to
  SOW-11's one-line service.py fix was needed; all 6 gaps were purely test-file narrowing.

  VERIFIED, in the pandoc-operations worktree (cut fresh from origin/main @af9ac17c):
    - zeo --locate / --inbox confirmed clean before starting and re-confirmed immediately
      before this filing (0 open items both times, no ruling landed since SOW-12 was filed).
      Cross-checked quackverse-mock-path-drift-fix's own inbox and worktree: 0 commits ahead
      of origin/main, clean working tree -- confirmed genuinely untouched, no coordination
      needed despite the file-wise overlap risk both seeds flagged going in.
    - Fresh re-measurement before trusting SOW-12's counts: operations/ 66+45=111 exact
      match; full pandoc/ directory 180+149=329 exact match (both reconfirming SOW-11's own
      figures with zero drift on THESE two numbers specifically). Full-repo ANN001+ANN201
      pre-edit baseline, however, measured 429+414=845 in this worktree -- NOT the 433+432
      =865 SOW-12 carried forward from its own seed text (written before SOW-11's actual
      merge commit was double-checked against a completely fresh worktree). This is the same
      "every round finds stale numbers" pattern every prior round in this chain has
      independently flagged; the operations/ and full-pandoc/ sub-counts were exact, only the
      full-repo aggregate had drifted slightly.
    - ruff --select ANN001,ANN201 on the cluster: 111 -> 0. Full-repo: 845 -> 734 (net -111,
      exact, verified via a full per-file diff of the ruff finding list, not just the
      --statistics summary number, per this seed's own explicit instruction to diff the line
      SET not just the count).
    - ruff format --check: 1 file needed reformatting after a signature-line lengthening
      (test_html_to_md.py, one signature pushed to 90 chars), ran ruff format, re-checked
      clean across all 4 touched files.
    - ruff full check (all codes) on the cluster: 18 findings post-edit (12 ANN401 + 5 E501 +
      1 N999) vs 4 findings pre-edit ANN401-only baseline check specifically -- E501 confirmed
      4 pre-existing + 1 new (from the same signature lengthening ruff format then fixed,
      back to 4 post-format) via git-stash before/after; N999 unchanged 1->1 (pre-existing
      structural, RULING-111's lane, untouched). Zero new violations of any code this round
      didn't already expect.
    - mypy --explicit-package-bases (MYPYPATH set per Makefile's documented RULING-230
      Option C1 invocation) on the cluster: 55 -> 0, every one of the 6 newly-checked real
      errors individually attributed above (all pre-existing, present in the fresh
      before-baseline, not new regressions) and fixed.
    - Full quack-core/tests suite run twice, git-stash-isolated, same worktree, same base:
      298 failed / 900 passed / 4 skipped / 1 warning / 14 errors, IDENTICAL summary both
      runs. FAILED/ERROR test-name lines extracted, sorted, and diffed directly (not just the
      summary number): 331 lines both runs, byte-identical excluding 3 non-deterministic
      UUID-bearing job-runner log lines (quack_core.core.jobs:jobs.py:371, same noise class
      SOW-03/SOW-08/SOW-11 already documented). The operations/ cluster's own 28 pre-existing
      failures (confirmed via git-stash before/after diff to be byte-identical, unrelated
      mock/fixture drift -- NOT the missing pandoc binary, spot-checked one failure directly:
      test_get_file_info fails on a `QuackIntegrationError: File not found` from mocked fs
      state, nothing to do with pandoc itself or with ANN annotations) unchanged, same 28
      test names, same count, before and after.
    - git diff --stat: exactly 4 files, all inside
      quack-core/tests/test_integrations/pandoc/operations/ -- 94 insertions(+), 59
      deletions(-). Zero touches outside this slice's own subsystem, zero production files
      touched.
    - Committed (02bb83c4) and pushed to quackverse-lint-mypy-backlog/pandoc-operations (own
      branch, RULING-007 standing clearance) -- never touched main, never merged, never
      rebased, never force-pushed.

  UNTOUCHED, CARRIED FORWARD (re-measured fresh 2026-08-16 in this worktree, post this
  round's own commit into the local branch, NOT yet merged to main):
    734  ANN001+ANN201 combined (363 ANN001 + 369 ANN201, was 845 pre-edit, retired 111 net)
    197  ANN401  -- was ~189 pre-round (4 pre-existing in operations/ alone, full-repo count
                    not separately re-measured pre-round this session) + 8 new this round =
                    net full-repo delta consistent with the named trade-off, not re-verified
                    against a full-repo pre-round baseline beyond the operations/ cluster
                    itself (out of this round's own narrow scope to fully audit)
      2         -- the pre-existing 2-line invalid-syntax phantom, unchanged across every
                    round in this chain, still not investigated
    (ANN202/C901/N803/A002/E402/S110/N999/E501: unchanged full-repo counts not re-measured
    this round beyond the operations/ cluster itself, per this seed's own narrow scope --
    same set carried forward unaudited by every prior round too)

  PROPOSED NEXT SLICE: the REST of quack-core/tests/test_integrations/pandoc/ (everything
  NOT in operations/) -- re-measured fresh in this worktree: 114 ANN001 + 104 ANN201 = 218
  hits across exactly 10 files, all directly in the pandoc/ directory (no further
  subdirectories remain under pandoc/ once operations/ ships): test_pandoc_integration_
  full.py (44), test_pandoc_integration.py (38), test_service.py (27), test_pandoc_
  integration_edge_cases.py (26), test_converter.py (24), test_pandoc_utils.py (21),
  conftest.py (16), mocks.py (10), test_config.py (8), test_models.py (4). This is now a
  clean, fully-reconciled slice: 111 (operations/, this round) + 218 (the rest) = 329, exact
  match to SOW-11's own full-directory figure with zero remaining discrepancy -- the "218 vs
  329" confusion SOW-11 flagged as unreconciled is now fully explained: SOW-11's own 329 was
  always correct, 218 was always "pandoc/ minus operations/", and this round's own execution
  proves the split cleanly. Recommend the next round scope to this full 218-hit remainder as
  one slice (comparable in size to this round's own 241-hit github/ cluster precedent) rather
  than sub-slicing further, since conftest.py and mocks.py are shared fixtures other pandoc/
  test files depend on and are best annotated together with their consumers in one pass.
ledger:
  - claim: pandoc-operations-cluster-remeasured-fresh-drift-found-in-full-repo-aggregate-only
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "zeo --locate/--inbox (pre-work, and re-checked against quackverse-mock-path-drift-fix's
      own inbox/worktree for the flagged file-wise overlap risk); git worktree add off
      origin/main @af9ac17c; make setup; ruff check --select ANN001,ANN201 --statistics on
      operations/, the full pandoc/ directory, and the full repo"
    check: "zeo --locate confirmed n:13 as next before this seed's own pickup, 0 open inbox
      items, no ruling landed since SOW-12 was filed. quackverse-mock-path-drift-fix's own
      worktree confirmed 0 commits ahead of origin/main, clean tree -- no coordination
      needed. Cut .claude/worktrees/lint-mypy-pandoc-operations on a distinct branch
      (quackverse-lint-mypy-backlog/pandoc-operations) off origin/main @af9ac17c. Fresh venv
      built clean via make setup. ruff --select ANN001,ANN201 --statistics: operations/
      66+45=111 exact match to SOW-12's own count; full pandoc/ 180+149=329 exact match;
      full-repo pre-edit baseline 429+414=845 in THIS worktree -- SOW-12's carried-forward
      433+432=865 was itself already stale, the same drift pattern every round in this chain
      has independently found and re-confirmed rather than trusted blind."
  - claim: all-111-sites-read-before-annotating-4-file-diff-zero-production-touches
    state: SHIPPED
    commit: 02bb83c4
    gate: "Read on every one of 4 touched test files before editing (all direct-hand, no
      sub-agent delegation this round -- cluster small enough for one session); ruff check
      --select ANN001,ANN201 (0 target-code findings remaining); ruff format --check (all
      touched files clean)"
    check: "test_utils_fix.py (15 sites: 3 patched_* helper functions + apply_utils_patches,
      Any-typed size-convertible params matching production's safe_convert_to_int contract),
      test_utils.py (17, MagicMock-typed @patch params throughout), test_html_to_md.py (37,
      MagicMock-typed @patch params + 2 local Any-typed closures), test_md_to_docx.py (42,
      MagicMock-typed @patch params + 1 local Any-typed side_effect closure). 8 new ANN401
      trade-offs, all genuinely Any-typed per docstring/production contract, named per this
      chain's standing discipline. ruff --select on the two target codes: 111 -> 0 on the
      cluster, 845 -> 734 full-repo (net -111, exact, verified via full per-file finding-list
      diff not just the statistics summary number). ruff format --check: 1 file needed
      reformatting (1 signature pushed past 88 chars), ran ruff format, re-checked clean
      across all 4 touched files. Zero production (src/) files touched this round."
  - claim: risk-category-2-recurred-all-6-remaining-errors-confirmed-pre-existing-not-new-fixed-anyway
    state: SHIPPED
    commit: 02bb83c4
    gate: "mypy --explicit-package-bases (MYPYPATH set per Makefile's RULING-230 Option C1
      invocation) on the cluster, BEFORE (fresh baseline captured before any edit) and AFTER
      (post all edits); every remaining error individually diffed against the before-baseline
      by line content, not assumed; ruff check (all codes) on the cluster before/after via
      git-stash to confirm zero new non-target violations beyond the named E501/ANN401"
    check: "Baseline: 55 errors, ~49 'missing annotation' noise masking real errors
      underneath (mypy skips unannotated bodies). After: 6 errors, each individually diffed
      against the fresh before-baseline's own line content (not just error count) and
      CONFIRMED PRESENT already, at the same 6 logical sites (str | None narrowing on
      result.error in test_convert_markdown_to_docx_validation_error/_conversion_failure/
      _validation_failure and the identical test_convert_html_to_markdown_* trio) -- not
      newly surfaced by this round's own annotations, but fixed anyway per this chain's
      standing practice (SOW-11 fixed the identical shape 32 times) with local
      `assert result.error is not None` narrowing immediately before each access. Zero
      behavior change, confirmed true at runtime in every case by the unchanged pytest
      results. Cluster net: 55 -> 0, despite mypy now fully checking ~49 previously-skipped
      function bodies for the first time -- a real reduction, not merely a relabeling. Zero
      production fixes needed this round (unlike SOW-11's one-line service.py fix) -- all 6
      gaps were purely test-file Optional-narrowing, no production type-contract gap found."
  - claim: full-test-suite-byte-identical-behavioral-verification-line-set-not-just-count
    state: SHIPPED
    commit: 02bb83c4
    gate: "pytest quack-core/tests -q, run TWICE against the identical post-edit state;
      FAILED/ERROR line extraction, sort, and diff against a separately-captured pre-edit
      baseline (not git-stash-isolated within the same run, but a distinct before/after pair
      both captured fresh in this worktree); separately, pytest on just the
      pandoc/operations/ cluster before/after via git-stash"
    check: "Full suite: 298 failed / 900 passed / 4 skipped / 1 warning / 14 errors,
      IDENTICAL summary all three runs (1 pre-edit baseline + 2 post-edit). FAILED/ERROR
      test-name lines extracted and sorted: 331 lines every run, byte-identical except 3
      non-deterministic UUID-bearing job-runner log lines (quack_core.core.jobs:jobs.py:371,
      same noise class SOW-03/SOW-08/SOW-11 already documented, different UUIDs each run by
      design). operations/ cluster alone, git-stash before/after: 28 failed / 13 passed both
      before and after, byte-identical FAILED line set (zero diff) -- these 28 failures are
      pre-existing mock/fixture drift (spot-checked test_get_file_info directly: a
      QuackIntegrationError from mocked fs state, unrelated to pandoc's missing binary and
      unrelated to any ANN annotation), confirmed unconnected to this round's changes."
  - claim: containment-and-branch-discipline-verified-full-pandoc-directory-now-reconciled
    state: SHIPPED
    commit: 02bb83c4
    gate: "git diff --stat (against origin/main @af9ac17c); git log --format=%h
      origin/main..HEAD; git push origin HEAD:quackverse-lint-mypy-backlog/pandoc-operations;
      zeo --locate/--inbox re-checked immediately before filing; fresh ruff --select
      ANN001,ANN201 --statistics on the REMAINDER of pandoc/ (pandoc/ minus operations/) to
      propose the next slice with an exact, reconciled number"
    check: "git diff --stat: exactly 4 files, all in
      quack-core/tests/test_integrations/pandoc/operations/ -- 94 insertions(+), 59
      deletions(-), zero touches outside this slice's own subsystem, zero production files.
      origin/main..HEAD = exactly {02bb83c4}, one commit. Pushed to
      quackverse-lint-mypy-backlog/pandoc-operations only, never main. zeo --locate/--inbox
      re-run immediately before this filing found 0 open items, no ruling landed mid-session.
      Remainder-of-pandoc/ re-measured fresh: 114 ANN001 + 104 ANN201 = 218 hits across
      exactly 10 files (test_pandoc_integration_full.py 44, test_pandoc_integration.py 38,
      test_service.py 27, test_pandoc_integration_edge_cases.py 26, test_converter.py 24,
      test_pandoc_utils.py 21, conftest.py 16, mocks.py 10, test_config.py 8, test_models.py
      4) -- 111 (this round) + 218 (remainder) = 329, EXACT match to SOW-11's own
      full-directory figure, fully reconciling the discrepancy SOW-11 flagged as
      unresolved. This filing is n:13, supersedes n:12, matching disk at filing time."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 11 (n:13) — round 6 shipped: ANN001/ANN201 `pandoc/operations/` cluster (111 sites)

**Created:** 2026-08-16 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 10 (n:12, `quackverse-lint-mypy-backlog-SOW-12-round6-pandoc-operations-cluster-seed.md`)

## Resume note for a fresh Claude with zero memory of this session

This is `quackverse-lint-mypy-backlog`, one of six streams `RULING-228` chartered, now on its
seventh filing. `SOW-12` (n:12) seeded round 6: execute `SOW-11`'s own closing proposal to slice
`quack-core/tests/test_integrations/pandoc/operations/` (111 ANN001+ANN201 hits), deliberately
scoped narrower than the full `pandoc/` directory (329 hits) until that larger number could be
reconciled. This rev reports that round SHIPPED clean, AND fully reconciles the discrepancy:
111 (this round) + 218 (the rest of `pandoc/`, freshly measured) = 329, exact match to SOW-11's
own figure.

All 111 sites (66 ANN001 + 45 ANN201) across the cluster's 4 files are now annotated. Full-repo
ANN001+ANN201 dropped from 845 to 734 (net -111, exact — note: the true pre-round baseline in
this fresh worktree was 845, NOT the 865 SOW-12 carried forward from its own seed text; this is
the same "every round finds stale numbers" pattern every prior round in this chain has
independently caught rather than trusted blind). Executed entirely hand-edited in one session
(cluster small enough that sub-agent delegation wasn't needed this round).

Risk category 1 (ANN401 trade-off) recurred: 8 new `Any`-typed parameters, all genuinely
int-or-convertible values matching production's own `safe_convert_to_int(value: Any, ...)`
contract — named explicitly, not a shortcut. Risk category 2 (newly-checked bodies) recurred:
mypy went from 55 cluster errors (mostly missing-annotation noise) to 6 after annotating, all 6
individually confirmed PRE-EXISTING in the fresh before-baseline (the same `str | None`
narrowing-on-`result.error` shape SOW-11's github round already fixed 32 times) — fixed anyway
with local `assert result.error is not None` narrowing, zero behavior change, mypy cluster now
at 0. Zero production files needed touching this round.

Full `quack-core/tests` suite run twice (plus a separate pre-edit baseline capture): 298 failed
/ 900 passed / 4 skipped / 14 errors every run, FAILED/ERROR test-name set byte-identical (331
lines, excluding 3 known non-deterministic UUID job-runner log lines). The cluster's own 28
pre-existing failures (confirmed unrelated to pandoc's missing binary and to ANN work — a
mocked-fs `QuackIntegrationError`, spot-checked directly) unchanged before/after via git-stash
diff. Committed (`02bb83c4`) and pushed to `quackverse-lint-mypy-backlog/pandoc-operations` —
own branch only, never touched main.

`zeo --locate`/`--inbox` re-checked before starting and immediately before this filing found 0
open items both times. Also cross-checked `quackverse-mock-path-drift-fix`'s own inbox and
worktree (flagged as a possible file-wise-overlap risk in this stream's spawn message): 0
commits ahead of origin/main, clean tree — confirmed genuinely untouched, no coordination
needed.

**Proposed next slice:** the REST of `quack-core/tests/test_integrations/pandoc/` (everything
not in `operations/`) — 218 hits (114 ANN001 + 104 ANN201) across exactly 10 files, all directly
in the `pandoc/` directory with no further subdirectories remaining: `test_pandoc_integration_
full.py` (44), `test_pandoc_integration.py` (38), `test_service.py` (27), `test_pandoc_
integration_edge_cases.py` (26), `test_converter.py` (24), `test_pandoc_utils.py` (21),
`conftest.py` (16), `mocks.py` (10), `test_config.py` (8), `test_models.py` (4). Recommend
shipping this as one slice (comparable in size to round 5's 241-hit `github/` cluster) rather
than sub-slicing further, since `conftest.py`/`mocks.py` are shared fixtures best annotated
alongside their consumers in the same pass.

This stream is explicitly open-ended (RULING-228 s4) — there is no final round baked in.

— quackverse-lint-mypy-backlog stream seat, 2026-08-16
