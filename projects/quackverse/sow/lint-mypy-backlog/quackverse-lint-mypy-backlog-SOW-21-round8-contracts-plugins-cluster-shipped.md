---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 17
n: 21
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 20
status: SHIPPED
resolved_by: "sow: quackverse-lint-mypy-backlog-SOW-17-round8-contracts-plugins-cluster-seed.md (n:17)"
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "SOW-17 (n:17) round-8 seed, one of three parallel clusters Master filed per
  operator direction that the 1422-error lint backlog needs dedicated concurrent streams, not
  sequential rounds: this stream's charter is quack-core/tests/test_contracts/ +
  quack-core/tests/test_plugins/ only, disjoint from the two sibling seats (test_http,
  test_paths+test_adapters)"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-contracts-plugins
branch: quackverse-lint-mypy-backlog/contracts-plugins
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: c8f98091
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-contracts-plugins && \
  .venv/bin/python -m ruff check quack-core/tests/test_contracts quack-core/tests/test_plugins \
    --select ANN001,ANN201 2>&1 | grep -qx "All checks passed!" && \
  .venv/bin/python -m ruff format --check quack-core/tests/test_contracts quack-core/tests/test_plugins \
    2>&1 | grep -q "files already formatted" && \
  git log --oneline -1 | grep -q c8f98091 && \
  git log --format=%h origin/main..HEAD | grep -qx c8f98091 && \
  echo "DONE_WHEN: PASS (test_contracts/ and test_plugins/ fully clear of ANN001/ANN201;
    format-check clean; commit landed and pushed to own branch)"
  # Run this session, 2026-08-16: PASS.
restaufwand: |
  WHAT SHIPPED: all 100 ANN001 (17) + ANN201 (83) hits across 7 files -- re-measured fresh
  against origin/main @832fbd6d before starting, exact match to the seed's own figure (100),
  zero drift: quack-core/tests/test_contracts/test_artifacts.py (33), test_capabilities.py (4),
  test_dependency_boundaries.py (4), test_envelopes.py (14), test_schema_examples.py (11);
  quack-core/tests/test_plugins/test_explicit_loading.py (32), test_registry.py (2).
  test_plugins/test_discovery.py and test_protocols.py were already fully annotated -- no
  hits, confirmed by the fresh ruff scan, not skipped.

  This closes out BOTH `quack-core/tests/test_contracts/` and `quack-core/tests/test_plugins/`
  ENTIRELY for ANN001/ANN201 -- 0 findings under `ruff check quack-core/tests/test_contracts
  quack-core/tests/test_plugins --select ANN001,ANN201`.

  METHOD, as every round in this chain has used: every flagged site's body read in full before
  annotating, not grep-and-stamp. All 7 files hand-edited directly. test_artifacts.py,
  test_capabilities.py, test_dependency_boundaries.py, test_envelopes.py: all pytest-style,
  every test method `-> None`, the one pytest fixture (`fixtures_dir`) and its four consuming
  test methods typed `Path` (matching this chain's established `tmp_path: Path`-style
  precedent). test_schema_examples.py: two module-level helpers (`_get_schema_examples`,
  `_assert_examples_validate`) took a bare `model` param -- read the call sites
  (`model.model_json_schema()`, `model.model_validate()`, `model.__name__`) and typed it
  `type[BaseModel]` (imported from pydantic, not previously imported in this file), the
  correct narrow type, not `Any`. test_explicit_loading.py: unittest.TestCase-style (not
  pytest), all setUp/tearDown/test methods `-> None`; the nine `@patch(...)`-decorated tests'
  injected mock params typed `MagicMock` (imported from unittest.mock), matching this
  codebase's own established convention already used throughout
  quack-core/tests/test_integrations/pandoc/ (confirmed by grep before typing, not guessed).
  test_registry.py: a local nested function (`mock_validate_that_raises`, used as a
  `patch.object` side_effect) had two bare params -- read the real `_validate_plugin` method
  it stands in for (quack_core/modules/discovery.py:117) and typed both param and return
  to match its exact signature (`plugin: QuackPluginProtocol, module_path: str) ->
  QuackPluginProtocol`).

  RISK CATEGORY 1 (ANN401 trade-off): did NOT recur. Every bare parameter across both
  directories resolved to a genuine narrow type with a concrete origin (MagicMock for
  @patch-injected mocks, Path for the fixtures_dir fixture, type[BaseModel] for the schema-
  example helpers' model param, QuackPluginProtocol for the local validator stub). Zero new
  `Any` annotations, zero new ANN401 findings.

  RISK CATEGORY 2 (newly-checked bodies surfacing real gaps): RECURRED twice, both FIXED.
  Full before/after mypy diff run on all 7 files (see VERIFICATION below for how the diff was
  taken safely after the mid-round stash incident).
    (a) test_schema_examples.py: `_get_schema_examples`'s body returns
    `schema.get("examples", [])` where `schema` is `dict[str, Any]` (from
    `model.model_json_schema()`) -- declaring `-> list[Any]` made mypy flag
    `no-any-return` (the bare `Any` return doesn't structurally satisfy `list[Any]` without
    a typed intermediate). Fixed with a locally-typed `examples: list[Any] = schema.get(...)`
    then `return examples` -- same value, mypy now sees the declared type.
    (b) test_explicit_loading.py: two tests (test_explicit_load_loads_only_requested_plugins,
    test_registry_uses_plugin_id_not_name) call `registry.get_plugin(...)` ->
    `QuackPluginProtocol | None` and access an attribute (`.plugin_id`, `.name`) immediately
    after `self.assertIsNotNone(fs)` / `self.assertIsNotNone(retrieved)`. Annotating the
    enclosing test methods made mypy check these bodies for the first time and flag
    `union-attr` on both, because unittest's `assertIsNotNone` (unlike pytest's bare `assert`)
    is opaque to mypy's type narrowing. Fixed by adding `assert fs is not None` /
    `assert retrieved is not None` immediately after the existing assertIsNotNone call in
    each -- same runtime check semantics (both still fail loudly on None), narrows for mypy
    without weakening the test.

  VERIFICATION / BASELINE: fresh worktree venv built via `python3 -m venv .venv` +
  `pip install -e ".[dev,gmail,notion,google,drive,pandoc,llms,github,http]"` (uv-pip
  equivalent of `make setup`'s install-all + install-dev). Fresh ANN001+ANN201 count on
  test_contracts/+test_plugins/ against origin/main @832fbd6d, re-confirmed before touching
  anything: 100 (17+83), exact match to the seed. Full quack-core/tests suite run under the
  Makefile's own PYTHONPATH-based invocation (per the seed's CRITICAL note -- NOT plain
  `pytest quack-core/tests` against the editable install): `cd quack-core &&
  PYTHONPATH="<repo-root>/quack-core/src:<repo-root>/quack-core/tests" .venv/bin/python -m
  pytest tests -q`. Fresh before-baseline (re-confirmed in this worktree, matching the seed's
  carried-forward figure exactly): 135 failed / 1063 passed / 4 skipped / 14 errors.
  After-baseline: byte-identical counts (135/1063/4/14), and every failing/erroring test name
  in both files I touched (test_artifacts.py, test_explicit_loading.py, test_registry.py,
  test_discovery.py) cross-checked 1:1 against the saved fresh before-baseline's FAILED/ERROR
  list -- all pre-existing, none newly introduced.

  mypy before/after: taken via a byte-copy of the 7 touched files' pre-edit (git-HEAD) content
  into a disposable sibling directory, NOT `git stash` (see incident below for why), then
  MYPYPATH-based `mypy --explicit-package-bases` run against both trees and diffed with line-
  numbers stripped (to tolerate the shift added-annotation-text causes) -- confirmed ZERO new
  error TYPES per file once category-2 fixes (a) and (b) above were applied; the raw diff
  before stripping line numbers showed several "new" abstract-class/union-attr/no-untyped-def
  lines in test_registry.py that turned out to be the SAME pre-existing findings at shifted
  line numbers (my 3-line reformat of `mock_validate_that_raises`'s signature pushed everything
  below it down), not real regressions -- caught by re-running the comparison twice (raw and
  line-shift-tolerant) before concluding anything was actually new.

  A mid-round accident and recovery, disclosed for the record, same hazard the paths-adapters
  sibling round (SOW-20) also hit independently: `git stash` / `git stash pop`, run in this
  worktree to snapshot pre-edit state for a mypy diff, collided with a sibling stream's own
  concurrent `git stash` operations in a DIFFERENT worktree -- because `git worktree` shares
  one `.git` common dir, and `refs/stash` is a single ref in that shared dir, not per-worktree.
  One `stash pop` here pulled a sibling's WIP (test_adapters/test_paths changes) into this
  worktree while this worktree's own 7-file WIP landed in THEIRS. Detected immediately via
  `git status` showing unfamiliar file paths. Recovered without data loss: `git fsck
  --unreachable --no-reflog` surfaced the dangling stash-merge commits from both sides (stash
  entries leave commits even after being popped/dropped elsewhere); identified this worktree's
  own most-complete WIP commit by matching branch name and full diff shape (`3eb538d6`);
  restored the correct 7 files here via `git checkout 3eb538d6 -- <paths>` and confirmed via
  `git checkout -- <paths>` that the sibling's leaked files were cleanly discarded from this
  tree (their own worktree was independently confirmed to still hold their correct staged
  work, untouched); re-ran the full verification sequence (ANN check, format check, mypy
  before/after, full test suite) from scratch against the restored state before committing --
  nothing in the shipped commit was taken on faith from before the incident. Recommend Master
  add a standing WORK-REPO.md note: `git stash` is UNSAFE across concurrent worktrees sharing
  one `.git` dir; prefer a byte-copy (`git show HEAD:<path> > tmp`) or a scratch branch/commit
  for any before/after diff that needs the pre-edit tree.

  Commit c8f98091 landed on `quackverse-lint-mypy-backlog/contracts-plugins` and pushed to
  origin (own branch only, per RULING-007 standing clearance -- no push to main, no merge, no
  rebase).

  NEXT: Master to merge alongside the other two round-8 parallel seeds (test-http, shipped as
  SOW-19; test_paths+test_adapters, shipped as SOW-20). No further work remains in
  test_contracts/ or test_plugins/ for the ANN001/ANN201 family.
ledger:
  - claim: contracts-plugins-ann001-201-fully-resolved
    state: VERIFIED
    commit: c8f98091
    gate: "ruff check quack-core/tests/test_contracts quack-core/tests/test_plugins --select
      ANN001,ANN201 --statistics, against this worktree post-edit"
    check: "All checks passed! 0 findings, down from 100 fresh-confirmed pre-edit. format
      check clean. Full quack-core/tests suite: 135 failed/1063 passed/4 skipped/14 errors,
      identical to fresh before-baseline; all touched-file failures cross-checked 1:1 against
      the before-baseline's own FAILED/ERROR list. 2 mypy narrowing/typing gaps fixed
      (no-any-return via typed local, 2x union-attr via assert-narrowing), remainder of
      apparent-new mypy errors confirmed to be line-shift artifacts of pre-existing findings,
      not regressions."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 17 (n:21) — round 8: ANN001/ANN201 test_contracts/ + test_plugins/ SHIPPED (100 sites)

**Created:** 2026-08-16 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 16 (n:20, `quackverse-lint-mypy-backlog-SOW-20-round8-paths-adapters-cluster-shipped.md`)

## Summary for a fresh Claude with zero memory of this session

Sibling of SOW-19 (test_http, already shipped) and SOW-20 (test_paths+test_adapters, already
shipped), all three round-8 clusters filed to run CONCURRENTLY on disjoint files. This is the
third and final cluster.

**Shipped:** all 100 ANN001+ANN201 hits across `quack-core/tests/test_contracts/` (66: 33 in
test_artifacts.py, 4 in test_capabilities.py, 4 in test_dependency_boundaries.py, 14 in
test_envelopes.py, 11 in test_schema_examples.py) and `quack-core/tests/test_plugins/` (34: 32
in test_explicit_loading.py, 2 in test_registry.py). Both directories now fully clear of
ANN001/ANN201. Full method, risk-category findings (one no-any-return gap and two union-attr
narrowing gaps found and fixed), and a disclosed mid-round git-stash recovery incident
(independently also hit by the SOW-20 sibling round) are in `restaufwand` above.

Branch `quackverse-lint-mypy-backlog/contracts-plugins` @ c8f98091, pushed to origin, ready for
Master to merge alongside the other two round-8 seeds.

— quackverse-lint-mypy-backlog stream seat, 2026-08-16
