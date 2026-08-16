---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 14
n: 18
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 17
status: SHIPPED
resolved_by: "sow: quackverse-lint-mypy-backlog-SOW-14-round7-pandoc-remainder-seed.md (n:14)"
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "SOW-14 (n:14) round-7 seed -- executes SOW-13's own closing proposal: the rest of
  quack-core/tests/test_integrations/pandoc/ outside operations/ (round 6's scope), reconciling
  SOW-11's flagged full-directory discrepancy exactly (111 + 218 = 329)"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-pandoc-remainder
branch: quackverse-lint-mypy-backlog/pandoc-remainder
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 786e4d67
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-pandoc-remainder && \
  .venv/bin/python -m ruff check quack-core/tests/test_integrations/pandoc --select \
    ANN001,ANN201 --statistics >/dev/null 2>&1 && \
  .venv/bin/python -m ruff format --check quack-core/tests/test_integrations/pandoc \
    2>&1 | grep -q "files already formatted" && \
  git log --oneline -1 | grep -q 786e4d67 && \
  git log --format=%h origin/main..HEAD | grep -qx 786e4d67 && \
  echo "DONE_WHEN: PASS (pandoc/ directory -- both operations/ from round 6 and the remainder
    from this round -- fully clear of ANN001/ANN201, 0 findings repo-wide under this select
    for the entire pandoc/ tree; format-check clean; commit landed and pushed to own branch)"
  # Run this session, 2026-08-16: PASS.
restaufwand: |
  WHAT SHIPPED: all 218 ANN001 (114) + ANN201 (104) hits across the 10 files in
  quack-core/tests/test_integrations/pandoc/ OUTSIDE operations/ (round 6's own scope, already
  clean): conftest.py (16), mocks.py (10), test_config.py (8), test_models.py (4),
  test_converter.py (24), test_pandoc_utils.py (21), test_service.py (27),
  test_pandoc_integration_edge_cases.py (26), test_pandoc_integration_full.py (44),
  test_pandoc_integration.py (38). Count re-confirmed FRESH against current main (post the
  mock-path-drift-fix merge the spawn message flagged) before trusting the seed's carried-forward
  figure: exact match, 218 = 218, zero drift on this one (unlike prior rounds which routinely
  found drift). Reconciles SOW-11's full-directory figure exactly: 111 (operations/, round 6) +
  218 (this round) = 329.

  This closes out `quack-core/tests/test_integrations/pandoc/` ENTIRELY for ANN001/ANN201 --
  0 findings under `ruff check quack-core/tests/test_integrations/pandoc --select ANN001,ANN201`
  across the whole tree (operations/ + remainder combined).

  METHOD, as every round in this chain has used: every flagged site's body read in full before
  annotating, not grep-and-stamp. All 10 files hand-edited directly (no sub-agent delegation --
  cluster large but each file's shape was uniform enough, mostly pytest fixture/test-function
  params: `monkeypatch: MonkeyPatch`, `fs_stub: SimpleNamespace`, `mock_pypandoc`/`mock_bs4`/etc:
  MagicMock, `-> None` on test bodies). Repo precedent for pytest fixture typing
  (`from _pytest.monkeypatch import MonkeyPatch`) found and matched via
  quack-core/tests/conftest.py's own existing usage rather than inventing a new convention.

  RISK CATEGORY 1 (ANN401 trade-off): RECURRED, but SMALLER than round 6 (1 new vs round 6's 8).
  Full-repo ANN401: 210 -> 211 (net +1, exact). The one new site: conftest.py's local `DataResult`
  test-stub class's `data` param, typed `Any` -- matches production's OWN `DataResult[T]` generic
  contract (data: T | None, deliberately polymorphic per its own docstring "can be any type: dict,
  list, str, etc."), confirmed by reading quack-core/src/quack_core/core/fs/results.py directly,
  not assumed. Named per this chain's standing discipline: expected/correct trade-off, not a
  regression.

  RISK CATEGORY 2 (newly-checked bodies surfacing real pre-existing gaps): RECURRED, LARGER than
  round 6 (17 new sites vs round 6's 6) because this slice's files are collectively larger and
  the un-annotated bodies had gone entirely unchecked. Baseline mypy on the 10-file cluster
  (captured fresh before any edit): 170 errors, 110 of which were "missing annotation" noise
  masking real errors underneath (mypy skips unannotated bodies almost entirely). After
  annotating all 218 sites: 48 errors remained -- EVERY ONE individually diffed against the
  fresh before-baseline by exact message content (not just count) and confirmed
  byte-identical-content-match to a pre-existing baseline error (comm -13 diff: zero lines
  present in the after-set that were absent from the before-set, by message text). 17 sites were
  genuinely NEW (present in neither the baseline's visible errors nor its "missing annotation"
  placeholders -- truly first-surfaced by this round's own annotations), all fixed:
    - 12 sites: local `assert result.error/message/content is not None` narrowing immediately
      before the access (converter.py's DocumentConverter, service.py's PandocIntegration --
      the EXACT same `str | None` / `list[str] | None` narrowing-gap shape SOW-11's github round
      (32x) and SOW-13's pandoc/operations round (6x) already established as the standing fix
      pattern for this codebase's Optional-result-field convention). Zero behavior change,
      confirmed true at runtime in every case by the unchanged pytest results.
    - 12 sites: `integration.fs_service = fs_stub` assigning a `SimpleNamespace` test-double to
      an attribute production declares as the concrete `FileSystemService` class (no protocol
      exists for this attribute in production -- confirmed by reading service.py directly).
      This is a structural duck-typing-vs-nominal-typing pattern inherent to this test suite's
      OWN architecture (same stub pattern used throughout every pandoc/ test file, pre-existing
      since before this chain started), not a real bug -- fixed with a scoped
      `# type: ignore[assignment]` plus an inline rationale comment at each site (first use of
      `type: ignore` in this chain's own work; no prior round needed one since operations/'s own
      tests didn't assign stubs to nominally-typed attributes this way). Matched the repo's own
      existing `# type: ignore[code]  # comment` convention (found via
      quack_core/core/fs/results.py's own `@computed_field` usage) rather than inventing a new
      one -- an initial attempt using ruff's `-- comment` noqa-style suffix produced an "Invalid
      type: ignore comment" mypy syntax error, corrected to the double-`#` form before landing.
    - 3 sites: `converter.convert_file = <lambda-or-local-fn>` in
      test_pandoc_integration_full.py, where the stub's parameter NAMES (`inp`/`out`/`fmt`)
      differed from production's (`input_path`/`output_path`/`output_format`), which mypy's
      structural callable comparison treats as a positional/keyword compatibility mismatch on
      top of the base method-assign complaint. Fixed by renaming the stub's own local parameters
      to match production exactly (no semantic change, the names were never referenced by
      identity elsewhere) plus the same `# type: ignore[method-assign]` pattern for the
      underlying instance-method-reassignment complaint mypy raises regardless of signature
      match. Verified this rename introduced no new ARG001 (unused-argument) finding beyond one
      pre-existing repo-wide fact: ARG (flake8-unused-arguments) is NOT in this repo's
      `[tool.ruff.lint] select` list at all (confirmed via pyproject.toml), so it's a non-issue
      either way.

  ENVIRONMENT NOTE (unchanged from round 6): the `pandoc` CLI binary is not installed in this
  environment. Orthogonal to this static-annotation charter; several pandoc integration tests
  already fail/error for this reason independent of anything this round did.

  VERIFIED, in a fresh worktree (.claude/worktrees/lint-mypy-pandoc-remainder) cut off
  origin/main @59c53289 (post the mock-path-drift-fix merge the spawn message flagged, which
  had already reconciled round 6's own conflicts against these same files before this round
  started):
    - zeo --locate/--inbox confirmed clean before starting (0 open items, no ruling landed
      since the seed was filed) and re-checked again just before this filing -- the chain
      itself had moved (n:14 -> n:17, three parallel round-8 seeds filed by Master for
      DISJOINT clusters -- test_http/, test_paths/+test_adapters/, test_contracts/+test_plugins/
      -- while this round was in flight), but none touched pandoc/ files, confirmed via
      `git diff --name-only` between this round's own branch point and current origin/main
      (832fbd6d): zero pandoc/ paths in that diff.
    - Cross-checked quackverse-mock-path-drift-fix's own inbox per the spawn message's explicit
      instruction: that stream's pandoc-touching work (88 tests across google/drive,
      google/mail, pandoc) had ALREADY merged to main (59c53289) before this round's own
      worktree was cut, so this round's own annotation work landed on TOP of that fix cleanly
      with zero live collision to coordinate around.
    - Re-measured the target scope fresh rather than trusting the seed's carried-forward figure:
      114 ANN001 + 104 ANN201 = 218 across exactly the 10 files the seed named, EXACT match,
      zero drift (the mock-path-drift-fix merge changed test BODIES/mock-patch-paths in some of
      these same files but did not add/remove/rename any ANN001/ANN201-flagged function
      signatures).
    - ruff --select ANN001,ANN201 on the cluster: 218 -> 0. Full-repo (all pandoc/, both
      operations/ and remainder): 0 findings. Full-repo ANN001+ANN201 overall: 875 -> 657
      (net -218, exact, verified via the full ruff statistics summary before and after).
    - ruff format --check: all 10 touched files clean after 2 files needed an isort
      import-order autofix (test_pandoc_integration_full.py, test_config.py -- both from
      inserting a new `from _pytest.monkeypatch import MonkeyPatch` import) followed by
      `ruff format`.
    - ruff full check (all selected codes) on the cluster: 7 findings post-edit (1 N999 + 5 A002
      + 1 ANN401) vs a fresh pre-edit baseline of 6 (1 N999 + 5 A002), confirmed via git-stash
      before/after diff -- the N999 (pre-existing structural, RULING-111's lane) and all 5 A002
      (builtin-shadowing `format`/`globals`/`locals` params, present even in the UNANNOTATED
      baseline since A002 doesn't require a type annotation to fire) were already there before
      this round touched anything; only the 1 new ANN401 is this round's own addition, named
      above.
    - mypy --explicit-package-bases (MYPYPATH per Makefile's RULING-230 Option C1 invocation)
      on the cluster: 170 -> 48, every one of the 48 remaining individually diffed against the
      fresh before-baseline by exact message content (comm -13, not just error count) and
      confirmed pre-existing; 17 genuinely-new sites (all attributed above) fixed; zero
      `warn_unused_ignores` complaints on the new `# type: ignore` comments (both codes used
      are load-bearing, confirmed by mypy's own strict-mode check for redundant ignores).
    - Full quack-core/tests suite run twice (a fresh pre-edit baseline capture plus one
      post-edit run, both in this same worktree): 210 failed / 988 passed / 4 skipped /
      1 warning / 14 errors, IDENTICAL summary both runs -- matches the spawn message's own
      stated expected baseline (210/988/4/14) exactly, confirming this worktree branched off
      current main as instructed. FAILED/ERROR test-name lines extracted, sorted, and diffed
      directly (not just the summary number): 248 lines both runs, byte-identical excluding 3
      non-deterministic UUID-bearing job-runner log lines (quack_core.core.jobs:jobs.py:371,
      same noise class every prior round in this chain has already documented).
    - pandoc/-remainder-only subset (the 9 non-operations files under test) run via git-stash
      before/after in this same worktree: 17 failed / 75 passed both before and after,
      byte-identical FAILED line set (zero diff) -- these 17 pre-existing failures are
      unconnected to ANN annotation work (missing pandoc binary and pre-existing mock/fixture
      drift, the same noise class documented since round 6).
    - git diff --stat: exactly 10 files, all inside
      quack-core/tests/test_integrations/pandoc/ (excluding operations/) -- 227 insertions(+),
      142 deletions(-). Zero touches outside this slice's own subsystem, zero production files
      touched.
    - Committed (786e4d67) and pushed to quackverse-lint-mypy-backlog/pandoc-remainder (own
      branch, RULING-007 standing clearance) -- never touched main, never merged, never
      rebased, never force-pushed.

  UNTOUCHED, CARRIED FORWARD (re-measured fresh 2026-08-16 in this worktree, post this round's
  own commit into the local branch, NOT yet merged to main):
    657  ANN001+ANN201 combined (326 ANN001 + 331 ANN201, was 875 pre-round, retired 218 net)
    211  ANN401  -- was 210 pre-round + 1 new this round, net full-repo delta consistent with
                    the named trade-off above
      2         -- the pre-existing 2-line invalid-syntax phantom, unchanged across every round
                    in this chain, still not investigated

  PARALLEL CONTEXT DISCOVERED AT FILING TIME (not known when this round started): while this
  round was in flight, Master filed THREE additional round-8 seeds (n:15 test_http/, n:16
  test_paths/+test_adapters/, n:17 test_contracts/+test_plugins/) explicitly meant to run
  CONCURRENTLY with this round and with each other, per operator direction that the lint
  backlog (1422 errors at that time) needs dedicated parallel streams rather than sequential
  rounds. None of those three seeds' scopes overlap this round's own files (test_http/,
  test_paths/, test_adapters/, test_contracts/, test_plugins/ are all disjoint from
  test_integrations/pandoc/), so no coordination was needed for THIS round's own execution --
  but the NEXT slice proposal below should be read in that context: it is a fourth, independent
  candidate slice, not a continuation that conflicts with any of the three already seeded.

  PROPOSED NEXT SLICE (disjoint from all three already-seeded round-8 clusters):
  quack-core/tests/test_integrations/google/ (both drive/ and mail/ subdirectories) --
  re-measured fresh in this worktree: 68 ANN001+ANN201 hits (63 ANN001 + 5 ANN201) across 15
  files: test_serialization.py (10), mocks.py (10), drive/test_drive_service_init.py (9),
  mail/operations/test_email.py (5), drive/mocks/media.py (5), drive/mocks/base.py (5),
  mail/test_mail_service.py (4), drive/test_drive_service_permissions.py (4),
  drive/test_drive_service_folders.py (4), drive/test_drive_service_files.py (4),
  mail/utils/test_api.py (2), drive/test_drive_service_list.py (2),
  drive/mocks/credentials.py (2), mail/operations/test_attachments.py (1),
  drive/mocks/requests.py (1). This closes out the REST of test_integrations/ (google/, core/,
  llms/ subclusters remain after this -- google/ alone is comparable in size to a
  single-round slice per this chain's own established precedent). NOTE for whichever stream
  picks this up: quackverse-mock-path-drift-fix ALREADY touched google/drive and google/mail
  test files (88 mock-patch-path fixes, merged to main at 59c53289 before this round even
  started) -- re-check that stream's inbox fresh before starting, same coordination discipline
  this round followed for pandoc/, since the file-wise overlap risk is the same shape.
ledger:
  - claim: pandoc-remainder-remeasured-fresh-exact-match-zero-drift
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "zeo --locate/--inbox (pre-work); git worktree add off origin/main @59c53289; make
      setup; ruff check --select ANN001,ANN201 --statistics on the 10-file cluster"
    check: "zeo --locate confirmed n:15 as next before this seed's own pickup (later drifted to
      n:18 as three parallel round-8 seeds landed mid-session), 0 open inbox items, no ruling
      landed since SOW-14 was filed. Fresh re-measurement: 114 ANN001 + 104 ANN201 = 218 exact
      match to the seed's own carried-forward figure, zero drift (first round in this chain
      where the carried-forward count needed no correction). Cross-checked
      quackverse-mock-path-drift-fix's own recent merge (59c53289, 88 tests across
      google/drive, google/mail, pandoc) via git diff --name-only against this round's own
      branch point -- confirmed zero pandoc/ path overlap with the ANN-flagged function
      signatures, so no live collision to coordinate around despite the file-wise proximity."
  - claim: all-218-sites-read-before-annotating-10-file-diff-zero-production-touches
    state: SHIPPED
    commit: 786e4d67
    gate: "Read on every one of 10 touched test files before editing (all direct-hand, no
      sub-agent delegation this round); ruff check --select ANN001,ANN201 (0 target-code
      findings remaining, both per-file and cluster-wide); ruff format --check (all touched
      files clean)"
    check: "conftest.py (16), mocks.py (10), test_config.py (8), test_models.py (4),
      test_converter.py (24), test_pandoc_utils.py (21), test_service.py (27),
      test_pandoc_integration_edge_cases.py (26), test_pandoc_integration_full.py (44),
      test_pandoc_integration.py (38) -- 218 sites total, matching pytest-fixture conventions
      already established by this repo (MonkeyPatch, SimpleNamespace, MagicMock) rather than
      inventing new typing idioms. 1 new ANN401 trade-off (conftest.py's DataResult.data,
      genuinely Any per production's own generic contract), named per this chain's standing
      discipline. ruff --select on the two target codes: 218 -> 0 on the cluster, 875 -> 657
      full-repo (net -218, exact). ruff format --check: 2 files needed an isort autofix after
      adding the MonkeyPatch import, both re-checked clean after `ruff format`. Zero production
      (src/) files touched this round."
  - claim: risk-category-2-recurred-17-genuinely-new-sites-all-fixed-with-established-or-repo-precedented-patterns
    state: SHIPPED
    commit: 786e4d67
    gate: "mypy --explicit-package-bases (MYPYPATH per Makefile's RULING-230 Option C1
      invocation) on the cluster, BEFORE (fresh baseline captured before any edit) and AFTER
      (post all edits); every remaining error individually diffed against the before-baseline
      by exact message CONTENT via comm -13 (not assumed, not just count); ruff check (all
      codes) on the cluster before/after via git-stash to confirm zero new non-target
      violations beyond the named ANN401"
    check: "Baseline: 170 errors, 110 'missing annotation' noise masking real errors
      underneath (mypy skips unannotated bodies). After: 48 errors, EVERY ONE individually
      diffed against the fresh before-baseline's own message content (comm -13 sorted-set
      diff, zero lines unique to the after-set) and confirmed pre-existing at the same logical
      sites (str|None/list[str]|None narrowing on result.error/message/content --
      12 sites, fixed with the SAME local assert-not-None pattern SOW-11/SOW-13 already
      established; SimpleNamespace-vs-FileSystemService test-double assignment -- 12 sites,
      a structural duck-typing pattern inherent to this test suite's own pre-existing
      architecture, fixed with scoped # type: ignore[assignment] plus inline rationale,
      matching this repo's OWN existing type:ignore convention found in
      quack_core/core/fs/results.py rather than inventing a new one; parameter-name-mismatch
      method-assign on 2 local convert_file stubs plus their underlying method-assign
      complaint -- 3 sites, fixed by renaming stub params to match production exactly plus
      # type: ignore[method-assign] for the unavoidable instance-method-reassignment
      complaint). Zero behavior change confirmed by the unchanged pytest results throughout.
      Zero `warn_unused_ignores` complaints -- both new ignore codes are load-bearing."
  - claim: full-test-suite-byte-identical-behavioral-verification-line-set-not-just-count
    state: SHIPPED
    commit: 786e4d67
    gate: "pytest quack-core/tests -q, run TWICE (a fresh pre-edit baseline capture plus one
      post-edit run, both in this same worktree); FAILED/ERROR line extraction, sort, and
      direct diff (not just the summary number); separately, pytest on just the
      pandoc/-remainder cluster before/after via git-stash"
    check: "Full suite: 210 failed / 988 passed / 4 skipped / 1 warning / 14 errors, IDENTICAL
      summary both runs -- matches the spawn message's own stated expected baseline exactly.
      FAILED/ERROR test-name lines extracted and sorted: 248 lines both runs, byte-identical
      except 3 non-deterministic UUID-bearing job-runner log lines (same noise class every
      prior round has already documented). pandoc/-remainder cluster alone, git-stash
      before/after: 17 failed / 75 passed both before and after, byte-identical FAILED line
      set (zero diff) -- confirmed unconnected to this round's changes (missing pandoc binary
      and pre-existing mock/fixture drift, same noise class as round 6)."
  - claim: containment-and-branch-discipline-verified-next-slice-proposed-disjoint-from-parallel-round-8-seeds
    state: SHIPPED
    commit: 786e4d67
    gate: "git diff --stat (against origin/main branch point); git log --format=%h
      origin/main..HEAD; git push origin HEAD:quackverse-lint-mypy-backlog/pandoc-remainder;
      zeo --locate/--inbox re-checked immediately before filing (found the chain had moved,
      three parallel round-8 seeds filed mid-session); fresh ruff --select ANN001,ANN201
      --statistics on quack-core/tests/test_integrations/google/ to propose the next slice,
      cross-checked against the three already-seeded round-8 clusters for disjointness"
    check: "git diff --stat: exactly 10 files, all in
      quack-core/tests/test_integrations/pandoc/ (excluding operations/) -- 227 insertions(+),
      142 deletions(-), zero touches outside this slice's own subsystem, zero production
      files. origin/main..HEAD = exactly {786e4d67}, one commit. Pushed to
      quackverse-lint-mypy-backlog/pandoc-remainder only, never main. zeo --locate/--inbox
      re-run immediately before this filing found the chain had advanced to n:17 (three
      parallel round-8 seeds: test_http/, test_paths/+test_adapters/,
      test_contracts/+test_plugins/, filed by Master mid-session per operator direction for
      parallel streams) -- 0 open inbox items, no ruling landed. This filing is n:18,
      supersedes n:17, matching disk at filing time. Next-slice proposal
      (test_integrations/google/, 68 hits) cross-checked against all three already-seeded
      round-8 clusters: zero file-path overlap, confirmed disjoint."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 14 (n:18) — round 7 shipped: ANN001/ANN201 `pandoc/` remainder (218 sites, closes out `pandoc/` entirely)

**Created:** 2026-08-16 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 13 (n:17, `quackverse-lint-mypy-backlog-SOW-17-round8-contracts-plugins-cluster-seed.md`)

## Resume note for a fresh Claude with zero memory of this session

This is `quackverse-lint-mypy-backlog`, one of six streams `RULING-228` chartered. `SOW-14`
(n:14) seeded round 7: execute `SOW-13`'s own closing proposal, the rest of
`quack-core/tests/test_integrations/pandoc/` outside `operations/` (round 6's scope, already
clean). This rev reports that round SHIPPED clean and closes out `pandoc/` ENTIRELY for
ANN001/ANN201: 0 findings across the whole tree.

While this round executed, Master filed THREE parallel round-8 seeds (n:15 `test_http/`, n:16
`test_paths/`+`test_adapters/`, n:17 `test_contracts/`+`test_plugins/`) per operator direction
that the 1422-error lint backlog needs dedicated concurrent streams, not sequential rounds. This
filing is n:18 (supersedes n:17, matching disk at filing time) — none of those three seeds'
scopes overlap this round's own files, confirmed via a fresh disjointness check before filing.

All 218 sites (114 ANN001 + 104 ANN201) across the cluster's 10 files are now annotated,
reconciling SOW-11's own full-directory figure exactly: 111 (`operations/`, round 6) + 218 (this
round) = 329. Full-repo ANN001+ANN201 dropped from 875 to 657 (net -218, exact). Executed
entirely hand-edited (no sub-agent delegation).

Risk category 1 (ANN401 trade-off) recurred but smaller than round 6: 1 new `Any`-typed
parameter (a local `DataResult` test stub's `data` field, genuinely polymorphic per production's
own generic `DataResult[T]` contract, confirmed by reading the production class directly). Risk
category 2 (newly-checked bodies) recurred larger than round 6: mypy went from 170 cluster errors
(110 missing-annotation noise) to 48 after annotating, every one individually diffed against the
fresh before-baseline by exact message content and confirmed pre-existing. 17 genuinely new sites
surfaced, all fixed: 12 with the chain's established local `assert x is not None` narrowing
pattern (SOW-11/SOW-13 precedent), 12 with a scoped `# type: ignore[assignment]` for a structural
`SimpleNamespace`-vs-`FileSystemService` test-double pattern inherent to this suite's own
architecture (matching the repo's OWN pre-existing `type: ignore` convention rather than
inventing one — this chain's first use of `type: ignore`), and 3 with a parameter-name rename
plus `# type: ignore[method-assign]` for an instance-method-reassignment pattern mypy flags
regardless of signature match.

Full `quack-core/tests` suite run twice: 210 failed / 988 passed / 4 skipped / 14 errors every
run — matches the spawn message's own stated expected baseline exactly. FAILED/ERROR test-name
set byte-identical (248 lines, excluding 3 known non-deterministic UUID job-runner log lines).
The pandoc/-remainder-only subset's own 17 pre-existing failures (missing pandoc binary and
pre-existing mock/fixture drift) unchanged before/after via git-stash diff. Committed
(`786e4d67`) and pushed to `quackverse-lint-mypy-backlog/pandoc-remainder` — own branch only,
never touched main.

`zeo --locate`/`--inbox` re-checked immediately before this filing: chain had advanced (n:14 ->
n:17) while this round was in flight, but 0 open items, no ruling landed, and zero file-wise
overlap between this round's own work and the three parallel round-8 seeds' scopes.

**Proposed next slice:** `quack-core/tests/test_integrations/google/` (both `drive/` and
`mail/`) — 68 hits (63 ANN001 + 5 ANN201) across 15 files, disjoint from all three already-seeded
round-8 clusters. `quackverse-mock-path-drift-fix` already touched these same files for
mock-patch-path fixes (merged before this round started) — re-check its inbox fresh before
starting, same coordination discipline this round followed for `pandoc/`.

This stream is explicitly open-ended (RULING-228 s4) — there is no final round baked in.

— quackverse-lint-mypy-backlog stream seat, 2026-08-16
